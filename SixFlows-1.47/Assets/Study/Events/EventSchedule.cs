using System;
using System.Collections.Generic;

namespace SixFlows.Events
{
    public readonly struct Activity
    {
        public readonly int Id, Type;
        public readonly uint Open, End, Delay;
        public Activity(int id, int type, uint open, uint end, uint delay)
        {
            Id=id; Type=type; Open=open; End=end; Delay=delay;
        }
    }

    // Snapshot replay. Explicit server seconds keep all tests deterministic.
    public sealed class EventSchedule
    {
        Activity[] rows=Array.Empty<Activity>();
        HashSet<int> paused=new HashSet<int>();

        public void Replace(Activity[] list, int[] closedTypes)
        {
            if (list==null || closedTypes==null) throw new ArgumentNullException();
            rows=(Activity[])list.Clone();
            SetPaused(closedTypes);
        }
        public void SetPaused(int[] closedTypes) => paused=new HashSet<int>(closedTypes);

        // M2701 / M2710 stop at the first row of the type. In M2704 a closed row is skipped.
        static bool InTime(Activity a, uint now, bool delay)
            => a.Open==0 || (now>=a.Open && now<=unchecked(a.End+(delay?a.Delay:0u)));
        public bool IsOpen(int type,uint now,bool withDelay=false)
        {
            if (!paused.Contains(type))
                foreach(var a in rows)
                    if(a.Type==type) return InTime(a,now,withDelay);
            return false;
        }
        public Activity? FindRunning(int type,uint now)
        {
            if (!paused.Contains(type))
                foreach(var a in rows)
                    if(a.Type==type && InTime(a,now,false)) return a;
            return null;
        }
        public bool IsOpenById(int id,uint now)
        {
            foreach (var a in rows) if(a.Id==id) return !paused.Contains(a.Type) && InTime(a,now,false);
            return false;
        }
        // M41892 (visibility also needs the bound function), M41893 (click).
        public bool TreasureVisible(bool boundFunction,bool function936,uint now)
            => boundFunction && TreasureClickable(function936,now);
        public bool TreasureClickable(bool function936,uint now) => function936 && IsOpen(311,now);
        // M21330; bonus-time logic M5334 / M5335 is distinct from button visibility.
        public bool ConvoyVisible(bool boundFunction,uint now) => boundFunction && IsOpen(338,now);
        public static bool ConvoyBonus(uint now,uint serverMidnight)
        {
            long dt=(long)now-serverMidnight;
            return (dt>=43200 && dt<=50400) || (dt>=64800 && dt<=72000);
        }

        // M3569, M3578. Caller supplies the actual current SLG guild state, season stage and record.
        public bool BossReminder(uint now, bool function903, bool joined, int guildState,
            int seasonStage, int? battleCount, BossTime clock)
            => function903 && joined && guildState==2 && (seasonStage==3 || seasonStage==4)
               && IsOpen(234,now) && clock.Remaining!=0 && battleCount.HasValue && battleCount.Value<1;
    }

    public readonly struct BossTime
    {
        public readonly uint Remaining, Next;
        public readonly bool Settling;
        BossTime(uint remaining,uint next,bool settling)
        {
            Remaining=remaining; Next=next; Settling=settling;
        }
        // M2752. These are offsets from separate data sources. Do not merge them into one date.
        public static BossTime At(uint now,uint midnight,uint seasonBegin,uint seasonEnd,
            uint? openStageOffset,uint? closeStageOffset,uint? bossBegin,uint? bossEnd,
            uint open=25200, ulong settle=82800, uint close=82800)
        {
            if(!openStageOffset.HasValue || !closeStageOffset.HasValue || !bossBegin.HasValue ||
               !bossEnd.HasValue || now<seasonBegin || now>=seasonEnd) return default;
            unchecked
            {
                uint from=seasonBegin+openStageOffset.Value, until=seasonBegin+closeStageOffset.Value;
                if(now<from || now<from+bossBegin.Value || now>=until || now>=until+bossEnd.Value) return default;
                uint start=midnight+open,end=midnight+close;
                if(now>=start && now<end) return new BossTime(end-now,0,now>=midnight+settle);
                return new BossTime(0,(now<end ? start : start+86400u)-now,false);
            }
        }
    }

    public static class Treasure
    {
        // 311001, configured item 80053. Zero denotes no matching cost record in this projection.
        static readonly int[] prices={1,1,1,1,2,2,3,3,5,5,8,8,10,15,15};
        static readonly int[] points={20,50,80,120,180};
        public static int CostAt(int drawNo) => drawNo>=1 && drawNo<=prices.Length?prices[drawNo-1]:0;
        // M14947 L0114-L0128 compares DrawAllCnt, despite the configuration name CumulativeConsume.
        public static int FirstPending(uint drawAllCount,uint claimedIndex)
        {
            for(int i=0;i<points.Length;i++)
                if(drawAllCount>=points[i] && claimedIndex<=i) return i;
            return -1;
        }
        public static bool GiftHint(bool hasGiftConfig,uint cumulativeLotteryRewardClaimed)
            => hasGiftConfig && cumulativeLotteryRewardClaimed!=0;
        public static bool DrawHint(uint drawn,int owned,int selectedCount)
        {
            int next=CostAt(unchecked((int)drawn+1));
            return next>0 && owned>=next && selectedCount>0;
        }
    }
}
