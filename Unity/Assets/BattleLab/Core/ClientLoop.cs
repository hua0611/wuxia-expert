using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.IO.Compression;
using System.Linq;

namespace BattleStudy
{
    // 1.47 TypeID 247. Lobby, local session and result panel are the lab's own UI phases.
    public enum ClientBattleState { None=0, Loading=1, LoadingErr=2, InBattle=3, WaitFinStage=4, EndBattle=5 }
    public enum LabScreen { Boot, Profile, Lobby, Stage, Result }

    public sealed class ClientWave
    {
        public readonly int Level, Id, Monster, Area, Goal, Batch, EndType, RefillBatch;
        public readonly long Trigger, Duration, Interval, RefillInterval;
        public readonly bool Refill, Clear, Last;

        internal ClientWave(string[] fields)
        {
            int I(int index) => int.Parse(fields[index],CultureInfo.InvariantCulture);
            long Q(int index) => long.Parse(fields[index],CultureInfo.InvariantCulture);
            if (fields.Length!=30 || I(12)!=1) throw new InvalidDataException("Expected a mainline time trigger");
            Level=I(0); Id=I(2); Monster=I(19); Area=I(20); Goal=I(24); Batch=I(25);
            EndType=I(15); RefillBatch=I(23); Trigger=Q(4); Duration=Q(5); Interval=Q(26);
            RefillInterval=Q(22); Refill=I(21)==1; Clear=I(11)==1; Last=I(18)==1;
            if (Goal<0 || (Goal>0 && Batch<=0) || Duration<0 || Interval<0 || (EndType!=1 && EndType!=2))
                throw new InvalidDataException("Invalid mainline wave "+Level+"/"+Id);
        }

        public static Dictionary<int,ClientWave[]> Load(string repoRoot)
        {
            using var f=File.OpenRead(Path.Combine(repoRoot,"Unity","Assets","BattleLab","Resources","ClientMain.bytes"));
            return Read(f);
        }

        public static Dictionary<int,ClientWave[]> Read(Stream input)
        {
            var groups=new Dictionary<int,List<ClientWave>>();
            using var stream=new GZipStream(input,CompressionMode.Decompress,true);
            using var reader=new StreamReader(stream);
            if (reader.ReadLine()?.StartsWith("LevelID\tShowWaveID\tWaveID\t")!=true)
                throw new InvalidDataException("ClientMain header");
            for(string s;(s=reader.ReadLine())!=null;)
            {
                var item=new ClientWave(s.Split('\t'));
                if(!groups.TryGetValue(item.Level,out var list)) groups.Add(item.Level,list=new List<ClientWave>());
                if(list.Count>0 && (list[list.Count-1].Id>=item.Id || list[list.Count-1].Trigger>item.Trigger))
                    throw new InvalidDataException("Wave order");
                list.Add(item);
            }
            if(groups.Count!=574 || groups.Sum(g=>g.Value.Count)!=105177 ||
               groups.Any(g=>g.Value.Count(w=>w.Last)!=1 || !g.Value.Last().Last))
                throw new InvalidDataException("Mainline 1.47 coverage");
            return groups.ToDictionary(k=>k.Key,k=>k.Value.ToArray());
        }
    }

    // Read-only mainline model. Deaths are explicit inputs, not predictions of combat power.
    public sealed class ClientLoop
    {
        // FuncParamConfig 543, 246 and 243. WaveRefresh.Init and LevelMonsterMgr.Init/.ctor.
        const int MaxBatch=100, StopRefill=200;
        const long ClearDelayQ=3006477107L;
        sealed class LiveWave
        {
            internal readonly ClientWave Data;
            internal readonly long Start;
            internal long Since, Interval;
            internal int Batch, Made, Deaths, Alive;
            internal LiveWave(ClientWave data,long now)
            {
                Start=now; Data=data;
                // 102102 starts with the accumulator already at the interval.
                Since=Interval=data.Interval;
                Batch=Math.Min(MaxBatch,data.Batch);
            }
        }

        public readonly int Fps;
        readonly long dt;
        readonly Dictionary<int,ClientWave[]> levels;
        readonly Dictionary<int,LiveWave> actors=new Dictionary<int,LiveWave>();
        readonly List<LiveWave> running=new List<LiveWave>();
        readonly List<LiveWave> pendingClear=new List<LiveWave>();
        readonly List<string> log=new List<string>();
        public IReadOnlyList<string> Events => log;
        ClientWave[] waves;
        LiveWave wait;
        bool releasePending;
        long clearAt;
        int next;
        public int LevelId {get;private set;}
        public int Frame {get;private set;}
        public long ClockQ {get;private set;}
        public int Spawned {get;private set;}
        public int Replaced {get;private set;}
        public int Killed {get;private set;}
        public int Despawned {get;private set;}
        public int Alive => Spawned-Killed-Despawned;
        public int WaitingFor => releasePending ? 0 : (wait?.Data.Id ?? 0);
        public int Opened => next;
        public int Total => waves?.Length ?? 0;
        public int Completed {get;private set;}
        public ClientWave Latest {get;private set;}
        public LabScreen Screen {get;private set;}
        public ClientBattleState State {get;private set;}

        public ClientLoop(Dictionary<int,ClientWave[]> levels,int fps)
        {
            if (fps!=15 && fps!=30) throw new ArgumentOutOfRangeException(nameof(fps));
            this.levels=levels ?? throw new ArgumentNullException(nameof(levels));
            dt=CombatMath.FrameTime(1,fps); Fps=fps;
        }
        void Record(string text)
        {
            if(log.Count==18)log.RemoveAt(0);
            log.Add("+"+Frame+"  "+text);
        }
        void Need(LabScreen screen,ClientBattleState state=ClientBattleState.None)
        {
            if(Screen!=screen || State!=state)throw new InvalidOperationException(Screen+" / "+State);
        }
        public void Start()
        {
            Need(LabScreen.Boot); Screen=LabScreen.Profile; Record("啟動 → 本機檔案選擇");
        }
        public void UseLocalProfile()
        {
            Need(LabScreen.Profile); Screen=LabScreen.Lobby; Record("離線身分 → 大廳");
        }
        public void Enter(int level)
        {
            Need(LabScreen.Lobby); LevelId=level;
            Screen=LabScreen.Stage; State=ClientBattleState.Loading;
            log.Clear(); Frame=next=Killed=Despawned=Spawned=Replaced=0; ClockQ=clearAt=0;
            actors.Clear(); running.Clear(); pendingClear.Clear(); wait=null; releasePending=false; Latest=null;
            Record("進入關卡 "+level);
            if(!levels.TryGetValue(level,out waves))
            {
                State=ClientBattleState.LoadingErr;
                Record("查不到關卡，請返回大廳");
            }
        }
        public void Begin()
        {
            Need(LabScreen.Stage,ClientBattleState.Loading);
            State=ClientBattleState.InBattle; Record("建立戰鬥上下文 → 開始");
        }

        public int Defeat(int waveId,int count)
        {
            Need(LabScreen.Stage,ClientBattleState.InBattle);
            if(count<0)throw new ArgumentOutOfRangeException(nameof(count));
            if(!actors.TryGetValue(waveId,out var w))return 0;
            int n=Math.Min(w.Alive,count);
            w.Alive-=n; w.Deaths+=n; Killed+=n;
            return n;
        }
        // External input for a controlled test. Never grants items or modifies a real profile.
        public void DefeatAll()
        {
            Need(LabScreen.Stage,ClientBattleState.InBattle);
            foreach(var w in actors.Values)
                if(w.Alive>0)Defeat(w.Data.Id,w.Alive);
        }

        // 102046 checks at most one new entry per update. EndType 2 pauses the wave clock.
        public void Step()
        {
            Need(LabScreen.Stage,ClientBattleState.InBattle);
            Frame++;
            if(wait==null)
            {
                ClockQ+=dt;
                if(next<waves.Length && ClockQ>=waves[next].Trigger)
                {
                    var data=waves[next++];
                    if(data.Clear)
                    {
                        running.Clear();
                        pendingClear.Clear();
                        pendingClear.AddRange(actors.Values.Where(v=>v.Alive>0));
                        clearAt=Frame*dt+ClearDelayQ;
                    }
                    var w=new LiveWave(data,ClockQ);
                    running.Add(w); actors.Add(data.Id,w); Latest=data;
                    if(data.EndType==2)wait=w;
                    Record("波次 "+data.Id+"  敵人 "+data.Monster+"  出生區域 "+data.Area);
                }
            }
            // 102066 L0065 marks the wave done. 102046 L0190-L0199 releases
            // it on the following update, after that update's clock check.
            if(releasePending)
            {
                wait=null;
                releasePending=false;
            }
            if(clearAt!=0 && Frame*dt>=clearAt)
            {
                foreach(var old in pendingClear) {Despawned+=old.Alive; old.Alive=0;}
                pendingClear.Clear(); clearAt=0;
            }
            bool final=false;
            for(int i=0;i<running.Count;)
            {
                var w=running[i]; var d=w.Data;
                // 102103, 102104. Check before spawning, including the last lifetime tick.
                bool finished=d.EndType==2 ? w.Deaths>=d.Goal :
                    d.Duration==0 ? w.Made>=d.Goal : ClockQ-w.Start>=d.Duration;
                if(finished)
                {
                    if(w==wait)releasePending=true;
                    if(d.Last)final=true;
                    running.RemoveAt(i);continue;
                }
                Refresh(w); i++;
            }
            if(final)
            {
                State=ClientBattleState.WaitFinStage;
                Record("到達 EndWin，等待本機結果");
            }
        }

        void Refresh(LiveWave w)
        {
            ClientWave d=w.Data;
            bool refill=w.Made>=d.Goal;
            if(refill && !d.Refill)return;
            w.Since+=dt;
            if(refill && w.Alive<d.Goal)
            {
                w.Interval=d.RefillInterval;
                if(d.RefillBatch>0)w.Batch=Math.Min(d.RefillBatch,MaxBatch);
            }
            if(w.Since<w.Interval || (refill && Alive>=StopRefill))return;
            int count=Math.Min(w.Batch,d.Goal-(refill?w.Alive:w.Made));
            w.Since=0; // 102105 resets the accumulator, discarding any overshoot.
            if(count<=0)return;
            w.Made+=count; w.Alive+=count; Spawned+=count;
            if(refill)Replaced+=count;
            Record("波次 "+d.Id+(refill?"  補充 ":"  生成 ")+count+"  在場 "+Alive);
        }

        public void SettleLocally()
        {
            Need(LabScreen.Stage,ClientBattleState.WaitFinStage);
            State=ClientBattleState.EndBattle; Screen=LabScreen.Result; Completed++;
            Record("本機結算 "+LevelId+"  不發放獎勵");
        }
        public void ReturnHome()
        {
            if(State!=ClientBattleState.LoadingErr)Need(LabScreen.Result,ClientBattleState.EndBattle);
            Screen=LabScreen.Lobby; State=ClientBattleState.None;
            Record("離開戰鬥 → 大廳");
        }
    }
}
