using System;

namespace SixFlows.Events
{
    public static class StudyChecks
    {
        public static int Run()
        {
            int count=0;
            void Check(bool test)
            {
                if(!test) throw new InvalidOperationException("Event sample "+(count+1));
                count++;
            }
            var s=new EventSchedule();
            var list=new[]{new Activity(311001,311,100,200,10),new Activity(99,311,205,300,0),
                new Activity(42,338,0,0,0),new Activity(77,234,1,5000000,0)};
            s.Replace(list,Array.Empty<int>());
            list[0]=default;
            Check(!s.IsOpen(311,99)); Check(s.IsOpen(311,100)); Check(s.IsOpen(311,200));
            Check(!s.IsOpen(311,201)); Check(s.IsOpen(311,210,true)); Check(!s.IsOpen(311,211,true));
            Check(s.FindRunning(311,211)?.Id==99); Check(s.IsOpenById(99,211));
            Check(!s.TreasureVisible(false,true,110)); Check(s.TreasureClickable(true,110));
            Check(!s.TreasureClickable(false,110)); Check(s.TreasureVisible(true,true,110));
            s.SetPaused(new[]{311}); Check(!s.IsOpenById(311001,110)); Check(!s.IsOpen(311,210,true));
            Check(s.ConvoyVisible(true,333333)); Check(!s.ConvoyVisible(false,333333));
            foreach(uint t in new uint[]{43200,50400,64800,72000}) Check(EventSchedule.ConvoyBonus(t+86400,86400));
            foreach(uint t in new uint[]{43199,50401,64799,72001}) Check(!EventSchedule.ConvoyBonus(t,0));
            // Season 1, module 4, boss 1. Synthetic season origin at second 0.
            const uint day=12*86400;
            BossTime Clock(uint offset)=>BossTime.At(day+offset,day,0,5000000,259201,4665600,777600,863999);
            Check(Clock(0).Next==0); Check(Clock(1).Next==25199); Check(Clock(25199).Next==1);
            Check(Clock(25200).Remaining==57600); Check(Clock(82799).Remaining==1 && !Clock(82799).Settling);
            Check(Clock(82800).Remaining==0 && Clock(82800).Next==28800);
            Check(BossTime.At(26200,0,0,50000,0,50000,0,50000,25200,26200,30000).Settling);
            Check(BossTime.At(26200,0,0,50000,0,26200,0,50000).Remaining==0);
            Check(BossTime.At(26200,0,0,50000,null,30000,0,50000).Remaining==0);
            bool Reminder(int? played,int stage=3,int guild=2)
                => s.BossReminder(day+25200,true,true,guild,stage,played,Clock(25200));
            Check(Reminder(0)); Check(Reminder(0,4)); Check(!Reminder(null)); Check(!Reminder(1));
            Check(!Reminder(0,2)); Check(!Reminder(0,3,1));
            s.SetPaused(new[]{234}); Check(!Reminder(0));
            Check(Treasure.GiftHint(true,1)); Check(!Treasure.GiftHint(true,0));
            Check(Treasure.CostAt(10)==5); Check(!Treasure.DrawHint(9,4,1)); Check(Treasure.DrawHint(9,5,1));
            Check(!Treasure.DrawHint(9,10,0)); Check(!Treasure.DrawHint(15,99,1));
            Check(Treasure.FirstPending(19,0)==-1); Check(Treasure.FirstPending(20,0)==0);
            Check(Treasure.FirstPending(49,1)==-1); Check(Treasure.FirstPending(50,1)==1);
            Check(Treasure.FirstPending(180,5)==-1);
            return count;
        }
    }
}
