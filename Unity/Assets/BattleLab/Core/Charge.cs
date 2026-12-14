using System;
using static BattleStudy.CombatMath;

namespace BattleStudy
{
    // 97714–97720。只計真正收到的計時回呼。呼叫者決定何時觸發施放。
    public sealed class Charge
    {
        public long Elapsed { get; private set; }
        public bool Full { get; private set; }
        public bool PreviousFull { get; private set; }
        public static long Threshold(long duration, long chargedEnergySpeed)
            => Math.Max(3 * Divide(1, 10), Multiply(duration, One - chargedEnergySpeed));

        public void Tick(long dt, long duration, long chargedEnergySpeed)
        {
            if (Full) return;
            Elapsed += dt;
            Full = Elapsed > Threshold(duration, chargedEnergySpeed);
        }
        // 連擊複製時 97718 可沿用上一次的已蓄滿狀態。未模擬其他事件覆寫。
        public (int Skill, long ExtraRatio) Release(int normal, int charged, long extra, bool copy = false)
        {
            bool useFull = Full || (copy && PreviousFull);
            PreviousFull = useFull;
            Elapsed = 0;
            Full = false;
            return useFull ? (charged, extra) : (normal, 0L);
        }
    }

    // 99728–99729。這裡只回傳計時與繼續旗標，實際命中交由 trigger 回報累積次數。
    public sealed class PointTimer
    {
        public long Next;
        public int Fires;
        public (bool Fired, bool Keep) TryFire(long now, long interval, int maxFires,
            Func<int> trigger, bool useHitLimit = false, int maxHits = 0)
        {
            if (now < Next) return (false, true);
            Next = now + interval;
            Fires++;
            int hits = trigger();
            bool stop = (maxFires > 0 && Fires >= maxFires) || (useHitLimit && maxHits > 0 && hits >= maxHits);
            return (true, !stop);
        }
    }
}
