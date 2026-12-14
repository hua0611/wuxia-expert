using System;
using System.Linq;
using static BattleStudy.LedgerBook;

namespace BattleStudy
{
    public static class LedgerChecks
    {
        public static void Run(string repoRoot, Action<string> log)
        {
            int n=0;
            void Require(bool condition,string label)
            {
                if (!condition) throw new Exception("Ledger: "+label);
                n++;
            }
            void Reject(Action action)
            {
                try { action(); }
                catch(InvalidOperationException){ n++; return; }
                catch(ArgumentOutOfRangeException){ n++; return; }
                throw new Exception("Ledger: invalid transition accepted");
            }
            var b = new LedgerBook(repoRoot);
            Require(b.Pools.Count()==61 && b.Pools.Count(p=>p.Rates.Count>0)==54,"pool coverage");
            Require(b.Pools.Sum(p=>p.Rates.Count)==212,"preview count");
            Require(b.Pools.Count(p=>p.Rates.Any(x=>x.Scope!=0))==22,"conditional count");
            foreach(var pool in b.Pools)
                Require(pool.Rates.Count==0 ? !pool.MarginalTotal.HasValue : pool.MarginalTotal==100,"pool "+pool.Id);
            var p=b.GetPool(500);
            Require(p.EnsureCount==100 && p.EnsureId==20802 && p.ResetOn==1,"pool 500");
            p.SetSnapshot(9,9,null);
            Require(p.ObserveDraw(false,null)==300010101 && p.Remaining==90,"milestone");
            p.SetSnapshot(99,99,false);
            Require(p.ObserveDraw(false,true)==300010104 && p.Remaining==0 && p.SinceReset==100 && p.PendingGuarantee==true,"no inferred reset");
            p.ObserveDraw(true,null);
            Require(p.SinceReset==0 && p.Remaining==100 && p.Total==101 && p.PendingGuarantee==null,"observed reset");
            Require(b.GetPool(503).Rates.Sum(x=>x.Percent)==150 && b.GetPool(503).MarginalTotal==100,"nested preview");
            Require(b.GetPool(901).MarginalTotal==null && b.GetPool(100).Remaining==null,"unknown fields");
            Require(b.ItemCount==2017 && b.GoalCount(GoalKind.Mission)==20 && b.GoalCount(GoalKind.Achievement)==345,"definitions");
            b.ObserveItems(32005,100000);
            Require(b.Stacks(32005)==2 && b.Currency(2)==0,"stacks");
            Reject(()=>b.ObserveItems(32005,-100001));
            Require(b.Items(32005)==100000,"rollback");
            b.ObserveItems(32005,-100000);
            Require(b.Stacks(32005)==0,"empty");
            var costs=b.Quote(Track.Enhance,0,2);
            Require(costs[17]==3 && costs[2]==7500,"enhance");
            Require(b.Quote(Track.Refine,5,6)[19]==5 && b.GetStep(Track.Refine,5).Breakthrough,"breakthrough");
            Reject(()=>b.Quote(Track.Enhance,0,501));
            foreach(var track in new[]{Track.Enhance,Track.Refine})
            {
                int cap=track==Track.Enhance?500:50;
                var all=b.Quote(track,0,cap);
                foreach(var pair in all) b.ObserveCurrency(pair.Key,pair.Value);
                b.SetPosition(3,track,0,0);
                for(int i=0;i<cap;i++)
                {
                    b.ObserveAttempt(3,track,b.GetStep(track,i).RequiredGrade,true,true);
                    Require(b.Position(3,track).Level==i+1,"step "+i);
                }
                Require(all.Keys.All(k=>b.Currency(k)==0),"quote balance");
                Reject(()=>b.ObserveAttempt(3,track,100,true,true));
            }
            b.SetPosition(1,Track.Refine,6,0);
            b.ObserveCurrency(18,12);
            Reject(()=>b.ObserveAttempt(1,Track.Refine,8,true,true));
            Require(b.Currency(18)==12 && b.Position(1,Track.Refine)==(6,0),"atomic debit");
            b.ObserveCurrency(2,314000);
            Reject(()=>b.ObserveAttempt(1,Track.Refine,7,true,true));
            b.ObserveAttempt(1,Track.Refine,8,false,true);
            b.ObserveAttempt(1,Track.Refine,8,false,false);
            Require(b.Currency(18)==6 && b.Currency(2)==157000 && b.Position(1,Track.Refine)==(6,2),"observed failure");
            b.ObserveAttempt(1,Track.Refine,8,true,true);
            Require(b.Currency(18)==0 && b.Currency(2)==0 && b.Position(1,Track.Refine)==(7,0),"observed success");
            b.ObserveProgress(GoalKind.Mission,2001,1,false);
            Reject(()=>b.ObserveProgress(GoalKind.Mission,2001,1,true));
            Require(!b.GetGoal(GoalKind.Mission,2001).Complete,"mission incomplete");
            b.ObserveProgress(GoalKind.Mission,2001,2,true);
            b.ObserveProgress(GoalKind.Achievement,40101,1,false);
            var achievement=b.GetGoal(GoalKind.Achievement,40101);
            Require(achievement.Complete && !achievement.Claimed && achievement.RewardIds.Single()==33001,"claim separate");
            Require(b.GetGoal(GoalKind.Mission,2001).Claimed && b.Items(32005)==0,"no auto grant");
            Require(LedgerLab.Replay(repoRoot,503).Contains("5035") && LedgerLab.Replay(repoRoot,901).Contains("沒有"),"demo");
            log($"Ledger passed {n} checks, 61 pools, 550 upgrades, synthetic outcomes only.");
        }
    }
}
