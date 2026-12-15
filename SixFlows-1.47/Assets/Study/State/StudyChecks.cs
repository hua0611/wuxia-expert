using System;
namespace SixFlows.State
{
    public static class StudyChecks
    {
        public static int Run()
        {
            int n=0;
            void Check(bool b) { n++; if (!b) throw new InvalidOperationException("State case "+n); }
            var m=new MissionBook();
            Check(Rules.Behavior(2001,false)==29 && Rules.Behavior(3004,true)==58);
            Check(Rules.Target(2001,false)==2 && Rules.Active(2001,false)==40 && Rules.Target(3004,true)==20);
            Check(Rules.Target(2001,true)==null && Rules.Band(0)==null);
            Check(Rules.Band(8)==1 && Rules.Band(9)==2 && Rules.WeekGroup(8,30)==34011);
            int daily=0,weekly=0;
            for(int id=2001;id<=2011;id++) daily+=Rules.Active(id,false)??0;
            for(int id=3001;id<=3010;id++) weekly+=Rules.Active(id,true)??0;
            Check(daily==320 && weekly==300);
            for (int level=1;level<=200;level++)
                foreach (int t in new[]{30,50,100,150,200})
                    if (!Rules.WeekGroup(level,t).HasValue) throw new InvalidOperationException("band map gap");
            Check(Rules.Band(201)==null && Rules.WeekGroup(1,40)==null);
            m.NotifyDaily(1,new Day(2001,2,2,0),new Day(2002,1,1,1,1));
            Check(!m.HasReadyDay);
            m.NotifyDaily(2,new Day(2003,1,1,12));
            Check(m.Daily.Count==3 && m.Daily[0].Id==2003 && m.Daily[2].Id==2002);
            m.NotifyDaily(0,new Day(2003,1,1,12,1));
            Check(!m.HasReadyDay && m.FindDay(2001).Value.Progress==2);
            m.NotifyDaily(1);
            Check(m.Daily.Count==0);
            m.NotifyWeekly(0,new[]{new Week(3004,-1)});
            Check(m.WeeklyRed(true,8)==false && m.WeeklyRed(true,0)==null);
            m.NotifyWeekly(0,new[]{new Week(3002,3)});
            Check(m.FindWeek(3004).HasValue && m.WeeklyRed(true,8)==true && m.WeeklyRed(false,8)==false);
            m.NotifyWeekly(30,Array.Empty<Week>(),30);
            Check(!m.FindWeek(3004).HasValue && m.WeeklyRed(true,8)==false);
            m.NotifyWeekly(30,Array.Empty<Week>());
            Check(m.WeeklyRed(true,8)==true);
            var bag=new InventoryMirror();
            Check(!bag.HasBag && !bag.Wallet(3).HasValue);
            var row=new StackValue(12,900,4);
            bag.NotifyBag(row,row,new StackValue(13,900,1));
            Check(bag.Count(900)==5);
            bag.NotifyBag(new StackValue(12,900,1));
            Check(bag.Count(900)==2);
            bag.NotifyBag(new StackValue(12,900,0));
            Check(bag.Count(900)==1 && bag.FarmRefreshes==3);
            bag.NotifyWallet(3,1UL<<40);bag.NotifyWallet(4,0);
            Check(bag.Wallet(3)==1UL<<40 && bag.Wallet(4)==0);
            Check(InventoryMirror.AwardResult(true,0,true)==Feedback.Ignore);
            Check(InventoryMirror.AwardResult(false,1,true)==Feedback.Error);
            Check(InventoryMirror.AwardResult(false,0,true)==Feedback.RewardsAndExperience);
            Check(InventoryMirror.AwardResult(false,0,false)==Feedback.Rewards);
            return n;
        }
    }
}
