using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using static BattleStudy.CombatMath;

namespace BattleStudy
{
    // Only the six validated, flat numeric/name CSVs in Resources/Study. Other
    // tables (including quoted multiline CSVs) are handled by the editor tools.
    public sealed class StudyData
    {
        public sealed class Row
        {
            public readonly int Id, Star, Level, Main, Display, Magazine;
            public readonly string Name;
            public readonly long Cd, Reload;
            public Row(string[] x)
            {
                Id = I(x[0]); Name = x[1]; Star = I(x[2]); Level = I(x[3]);
                Main = I(x[5]); Display = I(x[6]); Cd = Q(x[7]); Magazine = I(x[9]); Reload = Q(x[10]);
            }
        }
        public sealed class Branch
        {
            public readonly long Duration;
            public readonly int EarlySkill, FullSkill, EarlyDisplay, FullDisplay;
            public Branch(string[] x)
            {
                Duration=Q(x[1]); EarlySkill=I(x[2]); EarlyDisplay=I(x[3]);
                FullSkill=I(x[4]); FullDisplay=I(x[5]);
            }
        }
        public sealed class Element
        {
            public readonly int Skill, Display, Index;
            public readonly string[] Fly, Damage, Point;
            public Element(int skill, int disp, int index, string[] fly, string[] damage, string[] point)
            {
                Skill=skill; Display=disp; Index=index; Fly=fly; Damage=damage; Point=point;
            }
            public string Mode => Point!=null ? "範圍判定" :
                Fly[7]=="HitThrough" ? "穿透 "+Fly[25] : Fly[7]=="HitReflect" ? "反射 "+Fly[26] : "普通";
            public bool HasBase => Damage!=null && Fly[34]!="IMPACT_NONE";
            public long Param(bool pvp) => Q(Damage[pvp ? 9 : 5]);
            public long LaunchDelay => Q(Fly[17]);
        }

        public readonly List<Row> All = new List<Row>();
        public readonly Dictionary<int,Branch> Routes = new Dictionary<int,Branch>();
        public readonly List<string[]> Arts = new List<string[]>();
        public readonly SortedDictionary<int,List<Row>> Heroes = new SortedDictionary<int,List<Row>>();
        readonly Dictionary<int,List<string[]>> flight = new Dictionary<int,List<string[]>>();
        readonly Dictionary<int,List<string[]>> points = new Dictionary<int,List<string[]>>();
        readonly Dictionary<(int,int),string[]> damage = new Dictionary<(int,int),string[]>();
        public static int I(string x) => int.Parse(x,CultureInfo.InvariantCulture);
        public static long Q(string x) => long.Parse(x,CultureInfo.InvariantCulture);
        static IEnumerable<string[]> Read(string data, int width, string name)
        {
            using (var input=new StringReader(data))
            {
                int n=0;
                for(string line;(line=input.ReadLine())!=null;)
                {
                    n++;
                    if(line.Length==0)continue;
                    var x=line.Split(',');
                    if(line.Contains("\"") || x.Length!=width)throw new FormatException(name+" row "+n);
                    if(n>1)yield return x;
                }
            }
        }
        static void Append<T>(Dictionary<int,List<T>> dict,int id,T item)
        {
            if(!dict.TryGetValue(id,out var entries))dict.Add(id,entries=new List<T>());
            entries.Add(item);
        }
        public StudyData(Func<string,string> load)
        {
            foreach(var x in Read(load("heroes"),14,"heroes"))
            {
                var row=new Row(x);
                All.Add(row);
                if(!Heroes.TryGetValue(row.Id,out var group)) Heroes.Add(row.Id,group=new List<Row>());
                group.Add(row);
            }
            foreach(var x in Read(load("charge"),8,"charge")) Routes.Add(I(x[0]),new Branch(x));
            foreach(var x in Read(load("flight"),41,"flight")) Append(flight,I(x[0]),x);
            foreach(var x in Read(load("damage-slots"),12,"damage-slots")) damage.Add((I(x[0]),I(x[2])),x);
            foreach(var x in Read(load("points"),16,"points")) Append(points,I(x[0]),x);
            Arts.AddRange(Read(load("arts"),7,"arts"));
        }

        public Element[] Resolve(Row r,bool full)
        {
            int skill=r.Main,disp=r.Display;
            if(Routes.TryGetValue(disp,out var route))
            {
                skill=full?route.FullSkill:route.EarlySkill;
                disp=full?route.FullDisplay:route.EarlyDisplay;
            }
            if(points.TryGetValue(disp,out var area))
                return area.Select(x=>new Element(skill,disp,I(x[1]),null,null,x)).ToArray();
            return flight[disp].Select(x=>{
                int index=I(x[1]);
                var slot=damage[(skill,index)];
                if(I(slot[1])!=disp || I(slot[3])!=I(x[33]))throw new InvalidDataException("slot "+skill);
                return new Element(skill,disp,index,x,slot,null);
            }).ToArray();
        }

        public string Validate()
        {
            var links=new HashSet<(int,int)>();
            var keys=new HashSet<(int,int,int)>();
            foreach(var r in All)
            {
                if(!keys.Add((r.Id,r.Star,r.Level)) || r.Cd<=0 || r.Magazine<=0) throw new InvalidDataException("Hero "+r.Id);
                foreach(bool full in new[]{false,true})
                {
                    var result=Resolve(r,full);
                    if(result.Length==0)throw new InvalidDataException("Missing element "+r.Main);
                    foreach(var e in result)
                    {
                        if(e.Point!=null)continue;
                        links.Add((e.Skill,e.Index));
                        if(e.HasBase){e.Param(true); e.Param(false);}
                    }
                }
            }
            if(keys.Count!=15983 || Heroes.Count!=59 || Routes.Count!=210 || links.Count!=6411 ||
               links.Count!=damage.Count || points.Count!=12 || flight.Values.Sum(x=>x.Count)!=13097 || Arts.Count!=560)
                throw new InvalidDataException("Unexpected 1.47 table counts");
            return $"通過  {keys.Count} 組俠客設定  •  {links.Count} 組傷害索引  •  {Arts.Count} 組絕學";
        }
    }

    // One ordinary magazine, starting immediately after a successful shot.
    // Inputs model what happens between two release events, not a full client.
    public sealed class Trial
    {
        public readonly StudyData.Row Hero;
        public readonly StudyData.Branch Branch;
        public readonly long Interval,Reduction,Dt,Reload;
        public readonly int Fps;
        public readonly Charge Gauge = new Charge();
        public int StepId {get; private set;}
        public int Fired {get; private set;}
        public bool FullLast {get; private set;}
        public string Status {get; private set;} = "從成功施放後開始";
        public int ActualSkill {get; private set;}
        public readonly List<string> Log = new List<string>();
        public PlayRules.Shot State {get; private set;}
        public long Now => (StepId+1L)*Dt;
        public long Due => State.Last + Interval;
        public bool Empty => State.Ammo==0;
        public bool Stunned, NoTarget;
        public Trial(StudyData data,StudyData.Row row,int fps,int speed,int reduction,int reloadReduction)
        {
            Hero=row; Fps=fps; Dt=FrameTime(1,fps);
            data.Routes.TryGetValue(row.Display,out var route); Branch=route;
            Reduction=Divide(reduction,100); Interval=PlayRules.Interval(row.Cd,Divide(speed,100));
            Reload=PlayRules.Reload(row.Reload,Divide(reloadReduction,100));
            State=new PlayRules.Shot(Dt,row.Magazine-1);
            ActualSkill=Branch==null?row.Main:Branch.EarlySkill;
        }
        public void Step()
        {
            StepId++;
            Frame.Simulate(StepId+1,Fps,Update);
        }
        void Update(string stage,long now)
        {
            if(stage=="FTimerMgr" && Branch!=null) Gauge.Tick(Dt,Branch.Duration,Reduction);
            if(stage!="ActorEntityMgr")return;
            // Demonstration assumption: reload begins as soon as the magazine is empty.
            if(Empty && PlayRules.ReloadDone(now,State.Last,Reload))
                State=new PlayRules.Shot(State.Last,Hero.Magazine);
            var attempt=PlayRules.Attempt(State,now,Interval,Stunned?5:0,false,false,!Empty,!NoTarget,Hero.Magazine);
            Status=attempt.Reason;
            if(attempt.Result.Last==State.Last)return;
            State=attempt.Result;
            FullLast=Gauge.Full;
            ActualSkill=Branch==null ? Hero.Main : Gauge.Release(Branch.EarlySkill,Branch.FullSkill,0).Skill;
            Fired++;
            Log.Insert(0,$"+{StepId} 幀   #{Fired}   技能 {ActualSkill}   "+(Branch==null?"直接":FullLast?"蓄滿":"未滿")+$"   剩餘 {State.Ammo}");
            if(Log.Count>12)Log.RemoveAt(Log.Count-1);
        }
    }
}
