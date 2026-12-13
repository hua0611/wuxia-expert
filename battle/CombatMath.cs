// Readable reconstruction of selected BattleCore operations, build 47.
// Standalone C# for Unity 2022.3 or .NET. Not original game source.
using System;
using System.Numerics;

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

        // FP division for ordinary finite, in-range inputs. Round magnitude to nearest.
        public static long Divide(long a, long b)
        {
            if (b == 0) throw new DivideByZeroException();
            var d = BigInteger.Abs(b);
            long magnitude = (long)(((BigInteger.Abs(a) << 32) + d / 2) / d);
            return (a ^ b) < 0 ? -magnitude : magnitude;
        }

        // Int128 * FP, method 100540. AsLong shifts right by 32. The fractional
        // part is reduced to millionths BEFORE multiplying the integer damage.
        public static BigInteger Scale(BigInteger amount, long factor)
        {
            long micros = ((long)(uint)factor * 1000000) >> 32;
            return amount * (factor >> 32) + amount * micros / 1000000;
        }

        // BattleCoreSys.InitBattle, then 101068 and 101845. Null means absent.
        public static int LogicFps(bool? relaySlow = null, int? visitFps = null)
            => (relaySlow ?? (visitFps < 16)) ? 15 : 30;

        public static long FrameTime(int frameId, int fps)
        {
            if (fps <= 0) throw new ArgumentOutOfRangeException(nameof(fps));
            return checked(frameId * Divide(1, fps));
        }

        private static long Clamp(long x, long lo, long hi) => Math.Min(hi, Math.Max(lo, x));
        private static readonly long FiveTenths = 5 * Divide(1, 10);

        // 99846: the tiny-rate check also skips a draw from the random stream.
        public static bool TestRate(long chance, Func<long> draw)
            => chance > Divide(1, 1000) && draw() < chance;

        public static long CritChance(int points, int resistance, long baseChance)
            => baseChance + Math.Min(FiveTenths, Divide(Math.Max(0L, (long)points - resistance),
                                                        (long)points + resistance + 25000));

        public static long ArmorFactor(BigInteger attack, BigInteger armor, long poFang, int penetration)
        {
            BigInteger effective = Scale(armor, One - poFang) - penetration;
            BigInteger denominator = effective + attack / 2 + 10000;
            if (denominator.IsZero) return 0; // 100543 returns One
            if (effective.Sign <= 0) return One;
            // 100544, regular positive denominator with numerator < denominator.
            return One - Divide((long)(effective * 10000 / denominator), 10000);
        }

        // 99135 BuffManger: apply the active entries in list order. No final clamp.
        public static long ProcessDamageReduceRatio(long ratio, params Func<long,long>[] entries)
        {
            foreach (var entry in entries) ratio = entry(ratio);
            return ratio;
        }

        public static long FixReduction(int type, long ratio, long evaluatedFixValue)
            => type == 4 ? ratio + evaluatedFixValue : ratio;

        // 99845. Healing and shield gains use a negative sign.
        public static BigInteger CalcBuffDamage(int impactType, BigInteger amount, bool canBeDamaged)
        {
            if (impactType == 4) return -amount;
            if (impactType == 9) return -BigInteger.Max(0, amount);
            return canBeDamaged ? BigInteger.Max(0, amount) : 0;
        }

        // 98527 after caster and owner have modified the same interval ratio.
        public static long DotInterval(long tickTime, long adjustment)
        {
            long revised = Multiply(One + adjustment, tickTime);
            return revised > 0 ? revised : tickTime;
        }

        // 98521 L0034..L0112: supplied dotVal is the output of UpdateDotVal.
        public static BigInteger DotSubtotal(BigInteger dotVal, int count, int impactType,
            bool canTrigger, bool haveDefend, bool canBeDamaged, long dotFactor)
        {
            if (!canTrigger) return 0;
            var total = dotVal * count;
            if (haveDefend) total = CalcBuffDamage(impactType, total, canBeDamaged);
            return Scale(total, dotFactor);
        }

        // 98881/98883. Invoke only on eligible hits. Supply the integer draw
        // and the evaluated second-branch GetExtraRate, both from the same hit.
        public static BigInteger RandomDamage(BigInteger damage, int draw, int weightA,
            int deltaA, int deltaB, long extraRate)
        {
            bool second = draw >= weightA;
            var factor = One + Divide(second ? deltaB : deltaA, 10000);
            return Scale(Scale(damage, factor), second ? extraRate : One);
        }

        // Snapshot after attribute evaluation. Ratios are Q32.32, stats are integers.
        // Runtime hooks allow replay with measured inputs. Null means no correction.
        public sealed class Hit
        {
            public BigInteger Attack, Armor, RealHp;
            public int Penetration, CritPoints, Resistance, ChapterType, SkillPosition;
            public bool CanBeDamaged = true, Pvp, BothHeroes, MustMeaning;
            public long HitRate, DodgeRate, Param1, CritRatio, CritMulti, CritReduce;
            public long MeaningRate, MeaningDM, Lv2, Lv2DM, Lv3, Lv3DM;
            public long Block, PoFang, Additive, ReduceRate, PvpAdd, PvpReduce;
            public long AddRatio = One, DamageRatio, DamageReduce;
            public long ExtraDamageFactor = One, ExtraReductionFactor = One;
            public long SfeAdd, SfeReduce, SpecAdd, SpecReduce;
            public long QingLoong, WhiteTiger, Rosefinch, BlackTortoise;
            public long UpProf, ResistProf, Attr26, Attr27, Attr35, Rebound = One;
            public Func<long,long> ProcessCritRatio, ProcessCritDamage, ProcessMeaningRatio;
            public Func<long,long> ProcessAdditive, CollectionDamage;
            public Func<long,long>[] Reductions = Array.Empty<Func<long,long>>();
            public Action OnCrit, OnMeaning;
            public Func<BigInteger,BigInteger> ProcessDamage, Precision, BeDamage, SaveDamage;
        }

        public sealed class Result
        {
            public BigInteger Damage;
            public bool Miss, Critical, Dead;
            public int MeaningLevel;
        }

        // 99839. Caller provides a deterministic stream of raw FP draws.
        public static Result DoCalcWeaponDamage(Hit h, Func<long> draw)
        {
            var r = new Result();
            if (!h.CanBeDamaged) return r;
            if (!TestRate(Clamp(One + h.HitRate - h.DodgeRate, 0, 2*One), draw))
            {
                r.Miss = true;
                return r;
            }
            var d = h.Param1 == 0 ? h.Attack : Scale(h.Attack, h.Param1);
            long crit = CritChance(h.CritPoints, h.Resistance, h.CritRatio);
            if (TestRate(h.ProcessCritRatio?.Invoke(crit) ?? crit, draw))
            {
                long bonus = One/2 + h.CritMulti;
                bonus = h.ProcessCritDamage?.Invoke(bonus) ?? bonus;
                d = Scale(d, Math.Max(One, One + bonus - h.CritReduce));
                r.Critical = true;
                h.OnCrit?.Invoke();
            }
            long rate = h.ProcessMeaningRatio?.Invoke(h.MeaningRate) ?? h.MeaningRate;
            if (TestRate(rate, draw) || h.MustMeaning)
            {
                d = Scale(d, One + One/2 + h.MeaningDM);
                r.MeaningLevel = 1;
                h.OnMeaning?.Invoke();
                if (h.Lv3 > 0 && rate > 2*One && TestRate(rate - 2*One, draw))
                {
                    d = Scale(d, One + h.Lv2DM + h.Lv3DM);
                    r.MeaningLevel = 3;
                }
                else if (h.Lv2 > 0 && rate > One && TestRate(rate - One, draw))
                {
                    d = Scale(d, One + h.Lv2DM);
                    r.MeaningLevel = 2;
                }
            }
            d = Scale(d, One - Clamp(h.Block, 0, Divide(7,10)));
            d = Scale(d, ArmorFactor(h.Attack, h.Armor, h.PoFang, h.Penetration));
            long add = h.Additive + (h.Pvp ? h.PvpAdd : 0);
            add = h.ProcessAdditive?.Invoke(add) ?? add;
            d = Scale(d, Clamp(One + add - h.ReduceRate - (h.Pvp ? h.PvpReduce : 0),
                               FiveTenths, 10*One));
            d = Scale(d, Clamp(h.AddRatio, 0, 10*One));
            long reduction = ProcessDamageReduceRatio(h.DamageReduce, h.Reductions);
            d = Scale(d, DamageStage(h.DamageRatio, reduction,
                                     h.ExtraDamageFactor, h.ExtraReductionFactor));
            if (h.ChapterType == 23 || h.ChapterType == 24)
                d = Scale(d, One + h.SfeAdd - h.SfeReduce);
            d = Scale(d, One + h.SpecAdd - h.SpecReduce);
            long four = Divide(h.QingLoong + h.WhiteTiger + h.Rosefinch + h.BlackTortoise, 4*One);
            long prof = h.BothHeroes ? Clamp(One + h.UpProf - h.ResistProf, One/2, 3*One/2) : One;
            long skill = One;
            if (h.SkillPosition == 1) skill += h.Attr26;
            if (h.SkillPosition == 2)
            {
                skill += h.Attr27;
                skill = h.CollectionDamage?.Invoke(skill) ?? skill;
            }
            if (h.SkillPosition == 3) skill += h.Attr35;
            d = Scale(Scale(Scale(d, One + four), prof), skill);
            d = h.ProcessDamage?.Invoke(d) ?? d;
            d = h.Precision?.Invoke(d) ?? d;
            d = h.BeDamage?.Invoke(d) ?? d;
            d = Scale(BigInteger.Max(1, d), h.Rebound);
            r.Damage = h.SaveDamage?.Invoke(d) ?? d;
            r.Dead = h.RealHp > 0 && h.RealHp <= r.Damage;
            return r;
        }
    }
}
