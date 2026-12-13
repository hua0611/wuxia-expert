// Readable reconstruction of selected BattleCore operations, build 47.
// Standalone C# for Unity 2022.3 or .NET. Not original game source.
using System;

namespace WuxiaExpert
{
    public static class CombatMath
    {
        // FP values are signed Q32.32 raw integers, including input ratios.
        public const long One = 1L << 32;

        // DodFixMinLib.FP.op_Multiply keeps bits 32..95 of the product.
        public static long Multiply(long a, long b)
        {
            unchecked
            {
                long lowA = (uint)a;
                long lowB = (uint)b;
                long carry = (long)(((ulong)lowA * (ulong)lowB) >> 32);
                return (a >> 32) * b + (b >> 32) * lowA + carry;
            }
        }

        // 99838: supply the four already evaluated BattleGlobalAttrData terms.
        public static long GlobalRatio(long target, long hp, long distance, long near)
        {
            unchecked
            {
                long ratio = Multiply(One + target, One + hp);
                return Multiply(Multiply(ratio, One + distance), One + near);
            }
        }

        // 99842, 99843: boolean arguments stand for completed target checks.
        // The second is the monster test AND its additional virtual predicate.
        public static long ExtraDamage(bool bossEligible, bool monsterEligible,
                                       long bossBonus, long monsterBonus)
        {
            if (bossEligible && bossBonus != 0) return unchecked(One + bossBonus);
            if (monsterEligible && monsterBonus != 0) return unchecked(One + monsterBonus);
            return One;
        }

        public static long ExtraReduction(bool bossEligible, bool monsterEligible,
                                          long bossReduction, long monsterReduction)
        {
            if (bossEligible && bossReduction != 0 && bossReduction <= One)
                return unchecked(One - bossReduction);
            if (monsterEligible && monsterReduction != 0 && monsterReduction <= One)
                return unchecked(One - monsterReduction);
            return One;
        }

        // 99839 L0735..L0774. The target's reduction is AFTER buff processing.
        // This is an intermediate multiplier, not the complete damage pipeline.
        public static long DamageStage(long damageRatio, long processedDamageReduce,
                                       long extraDamageFactor, long extraReduceFactor)
        {
            long factor = unchecked(One + damageRatio - processedDamageReduce);
            return Multiply(Multiply(factor, extraDamageFactor), extraReduceFactor);
        }

        // 101138: per-target value and ceiling taken from the first active entry.
        public static long PierceRatio(bool hasEntry, int actorCount, long perActor, long cap)
        {
            return hasEntry ? Math.Min(unchecked(perActor * actorCount), cap) : 0;
        }
    }
}
