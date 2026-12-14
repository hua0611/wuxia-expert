using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;

namespace BattleStudy
{
    // One offline snapshot. The caller explicitly supplies every outcome or recorded delta.
    public sealed class LedgerBook
    {
        public enum Track { Enhance, Refine }
        public enum GoalKind { Mission, Achievement }

        public sealed class Step
        {
            public int Level { get; internal set; }
            public int RequiredGrade { get; internal set; }
            public decimal Bonus { get; internal set; }
            public bool Breakthrough { get; internal set; }
            public decimal? SuccessRatio { get; internal set; }
            public decimal? FailAddRatio { get; internal set; }
            public int? SuccessAfterFailures { get; internal set; }
            internal readonly Dictionary<int,long> Cost = new Dictionary<int,long>();
        }

        public sealed class Goal
        {
            public int BehaviorId { get; internal set; }
            public int BehaviorType { get; internal set; }
            public int[] Parameters { get; internal set; }
            public int[] RewardIds { get; internal set; }
            public int Target { get; internal set; }
            public int Progress { get; internal set; }
            public bool Complete => Progress >= Target;
            public bool Claimed { get; internal set; }
        }

        public readonly struct DisplayRate
        {
            public readonly int Group, Scope;
            public readonly decimal Percent;
            public readonly bool IncludesPity;
            internal DisplayRate(int group, int scope, decimal percent, bool pity)
            {
                Group = group; Scope = scope; Percent = percent; IncludesPity = pity;
            }
        }

        public sealed class Pool
        {
            public int Id { get; internal set; }
            public int EnsureId { get; internal set; }
            public int EnsureCount { get; internal set; }
            public int EnsureHero { get; internal set; }
            public int CostItem { get; internal set; }
            public int BatchSize { get; internal set; }
            public int MinimumSuperior { get; internal set; }
            public int ResetOn { get; internal set; }
            public int NextGuarantee { get; internal set; }
            public int RewardCategory { get; internal set; }
            internal readonly List<DisplayRate> Lines = new List<DisplayRate>();
            internal readonly SortedDictionary<int,int> Awards = new SortedDictionary<int,int>();
            public IReadOnlyList<DisplayRate> Rates => Lines.AsReadOnly();
            public decimal? MarginalTotal => Lines.Any(x=>x.Scope==0) ?
                (decimal?)Lines.Where(x=>x.Scope==0).Sum(x=>x.Percent) : null;
            public int Total { get; private set; }
            public int SinceReset { get; private set; }
            public bool? PendingGuarantee { get; private set; }
            public int? Remaining => EnsureCount > 0 ? (int?)Math.Max(0,EnsureCount-SinceReset) : null;

            // No automatic reset at EnsureCnt. Reset and next guarantee are observed inputs.
            public void SetSnapshot(int total, int sinceReset, bool? pending)
            {
                if (total < 0 || sinceReset < 0) throw new ArgumentOutOfRangeException();
                Total = total; SinceReset = sinceReset; PendingGuarantee = pending;
            }
            public int? ObserveDraw(bool confirmedReset, bool? pendingAfter)
            {
                SetSnapshot(checked(Total+1), confirmedReset ? 0 : checked(SinceReset+1), pendingAfter);
                return Awards.TryGetValue(Total,out int award) ? (int?)award : null;
            }
        }

        readonly Dictionary<(Track,int),Step> steps = new Dictionary<(Track,int),Step>();
        readonly Dictionary<(GoalKind,int),Goal> goals = new Dictionary<(GoalKind,int),Goal>();
        readonly Dictionary<int,Pool> pools = new Dictionary<int,Pool>();
        readonly Dictionary<int,int> maxStack = new Dictionary<int,int>();
        readonly Dictionary<int,long> wallet = new Dictionary<int,long>();
        readonly Dictionary<int,long> inventory = new Dictionary<int,long>();
        readonly Dictionary<(int,Track),(int Level,int Failures)> positions =
            new Dictionary<(int,Track),(int,int)>();

        public IEnumerable<Pool> Pools => pools.Values;
        public int ItemCount => maxStack.Count;
        public int GoalCount(GoalKind kind) => goals.Keys.Count(k=>k.Item1==kind);
        public Goal GetGoal(GoalKind kind, int id) => goals[(kind,id)];
        public Pool GetPool(int id) => pools[id];
        public Step GetStep(Track track, int level) => steps[(track,level)];

        // Tab-separated numeric projection only. Map by field name to keep source joins explicit.
        sealed class Row
        {
            internal readonly Dictionary<string,string> Fields;
            internal Row(string[] names, string line)
            {
                var cells = line.Split('\t');
                if (cells.Length != names.Length) throw new InvalidDataException("TSV row width");
                Fields = new Dictionary<string,string>(names.Length);
                for (int i=0; i<names.Length; i++) Fields.Add(names[i],cells[i]);
            }
            internal int I(string name) => int.Parse(Fields[name],CultureInfo.InvariantCulture);
            internal decimal D(string name) => decimal.Parse(Fields[name],NumberStyles.Float,CultureInfo.InvariantCulture);
        }

        public LedgerBook(string repoRoot)
        {
            string dir = Path.Combine(repoRoot,"Unity","Reference","Client","Progression");
            IEnumerable<Row> Read(string name)
            {
                using var file = File.OpenText(Path.Combine(dir,name+".tsv"));
                var names = (file.ReadLine() ?? throw new InvalidDataException(name)).Split('\t');
                for (string line; (line=file.ReadLine())!=null; )
                    if (line.Length!=0) yield return new Row(names,line);
            }
            foreach (var r in Read("CurrencyTypeConfig")) wallet.Add(r.I("CurrencyType"),0);
            foreach (var r in Read("GoodsConfig")) maxStack.Add(r.I("ItemID"),r.I("MaxStack"));
            foreach (var r in Read("BootyPoolConfig"))
            {
                int id = r.I("BootyPoolID");
                pools.Add(id,new Pool {
                    Id=id, EnsureId=r.I("EnsureID"), EnsureCount=r.I("EnsureCnt"),
                    EnsureHero=r.I("EnsureHeroID"), CostItem=r.I("CostItemID")
                });
            }
            foreach (var r in Read("PoolRates"))
                pools[r.I("BootyPoolID")].Lines.Add(new DisplayRate(
                    r.I("CardGroupID"),r.I("Scope"),r.D("DisplayPercent"),r.I("IncludesPity")==1));
            foreach (var r in Read("PoolRules"))
            {
                var p = pools[r.I("BootyPoolID")];
                p.BatchSize=r.I("BatchSize"); p.MinimumSuperior=r.I("MinSuperior");
                p.RewardCategory=r.I("RewardCategory"); p.ResetOn=r.I("ResetOn");
                p.NextGuarantee=r.I("NextGuarantee");
            }
            foreach (var r in Read("ChouKaAccumulativeAwardConfig"))
                pools[r.I("DrawCardPoolID")].Awards.Add(r.I("AccumulativeCnt"),r.I("AccumulativeBootyID"));

            foreach (var track in new[]{Track.Enhance,Track.Refine})
            {
                bool refine = track==Track.Refine;
                foreach(var r in Read(refine ? "EquipPosCuiLianConfig" : "EquipPosLevelConfig"))
                {
                    var step = new Step {
                        Level=r.I(refine ? "PosCuiLianLevel" : "PosLevel"),
                        RequiredGrade=r.I("EquipLevelLimit"), Bonus=r.D("UpAttrRatio")
                    };
                    if (refine)
                    {
                        step.Breakthrough=r.I("IsBreakThrough")==1;
                        step.SuccessRatio=r.D("SuccessRatio"); step.FailAddRatio=r.D("FailAddRatio");
                        step.SuccessAfterFailures=r.I("SuccessAfterFailCnt");
                    }
                    for(int i=0;i<2;i++)
                    {
                        string key = (refine ? "CostList." : "CurrencyList.") + i + ".";
                        int id = r.I(key+"CurrencyType"), count=r.I(key+"CurrencyCnt");
                        if (count==0 && id==0) continue;
                        if (!wallet.ContainsKey(id) || count <= 0) throw new InvalidDataException(key);
                        step.Cost.TryGetValue(id,out long prev);
                        step.Cost[id]=prev+count;
                    }
                    steps.Add((track,step.Level),step);
                }
            }
            foreach (var kind in new[]{GoalKind.Mission,GoalKind.Achievement})
            {
                bool mission = kind==GoalKind.Mission;
                foreach (var r in Read(mission ? "MissionConfig" : "AchieveBaseConfig"))
                {
                    int id = r.I(mission ? "MissionID" : "ID");
                    var rewards = mission ? new[]{r.I("RewardID")} :
                        Enumerable.Range(0,3).Select(i=>r.I("BootyIDList."+i)).ToArray();
                    goals.Add((kind,id),new Goal {
                        Target=r.I("MaxProgress"), BehaviorId=r.I("Behavior.ID"), BehaviorType=r.I("Behavior.Type"),
                        Parameters=Enumerable.Range(0,3).Select(i=>r.I("Behavior.Param."+i)).ToArray(),
                        RewardIds=rewards.Where(v=>v!=0).ToArray()
                    });
                }
            }
        }

        public long Currency(int id) => wallet[id];
        public long Items(int id)
        {
            if (!maxStack.ContainsKey(id)) throw new ArgumentOutOfRangeException(nameof(id));
            return inventory.TryGetValue(id,out var n) ? n : 0;
        }
        public long Stacks(int id)
        {
            long n = Items(id);
            return n==0 ? 0 : 1+(n-1)/maxStack[id];
        }
        public void ObserveItems(int id, long delta)
        {
            long n = checked(Items(id)+delta);
            if (n<0) throw new InvalidOperationException("Insufficient items");
            inventory[id]=n;
        }
        public void ObserveCurrency(int id,long delta)
        {
            long n = checked(wallet[id]+delta);
            if (n<0) throw new InvalidOperationException("Insufficient currency");
            wallet[id]=n;
        }

        public Dictionary<int,long> Quote(Track track, int from, int to)
        {
            if (from>to || !steps.ContainsKey((track,from)) || !steps.ContainsKey((track,to)))
                throw new ArgumentOutOfRangeException();
            var totals = new Dictionary<int,long>();
            for(int level=from;level<to;level++)
                foreach(var cost in GetStep(track,level).Cost)
                {
                    totals.TryGetValue(cost.Key,out long prev);
                    totals[cost.Key]=checked(prev+cost.Value);
                }
            return totals;
        }

        public void SetPosition(int slot, Track track, int level, int failures)
        {
            if(slot<=0 || !steps.ContainsKey((track,level)) || failures<0) throw new ArgumentOutOfRangeException();
            positions[(slot,track)]=(level,failures);
        }
        public (int Level,int Failures) Position(int slot, Track track) => positions[(slot,track)];

        public void ObserveAttempt(int slot, Track track, int grade, bool success, bool charged)
        {
            var pos = Position(slot,track);
            var step = GetStep(track,pos.Level);
            if(!steps.ContainsKey((track,pos.Level+1))) throw new InvalidOperationException("Max level");
            if(grade<step.RequiredGrade) throw new InvalidOperationException("Below EquipLevelLimit");
            int failed = success ? 0 : checked(pos.Failures+1);
            if (charged)
            {
                // Check both currency balances before committing either.
                foreach(var cost in step.Cost)
                    if(wallet[cost.Key]<cost.Value) throw new InvalidOperationException("Insufficient currency");
                foreach(var cost in step.Cost) wallet[cost.Key]-=cost.Value;
            }
            SetPosition(slot,track,pos.Level+(success?1:0),failed);
        }

        public void ObserveProgress(GoalKind kind, int id, int absoluteProgress, bool claimed)
        {
            var goal=GetGoal(kind,id);
            if (absoluteProgress<0 || (claimed && absoluteProgress<goal.Target))
                throw new ArgumentOutOfRangeException(nameof(absoluteProgress));
            goal.Progress=absoluteProgress;
            goal.Claimed=claimed;
        }
    }
}
