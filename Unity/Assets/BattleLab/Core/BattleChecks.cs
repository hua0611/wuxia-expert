using System.Collections.Generic;
using static BattleStudy.PlayRules;
using System;
using System.Numerics;
using static BattleStudy.CombatMath;

namespace BattleStudy
{
    public static class BattleChecks
    {
        // Unity 與命令列共用同一組驗證。任何不符預期的結果會擲出例外。
        public static void Run(Action<string> log)
        {
            if (log == null) throw new ArgumentNullException(nameof(log));
            int checks = 0;
            void Check(long actual, long expected)
            {
                checks++;
                if (actual != expected) throw new Exception($"Check {checks} expected {expected}, got {actual}");
            }

            // Unity 的 .NET Standard 2.1 不含 Random.NextInt64，用完整八位元組測有號乘法。
            var rng = new Random(47);
            var bytes = new byte[8];
            long DrawRaw()
            {
                rng.NextBytes(bytes);
                return BitConverter.ToInt64(bytes, 0);
            }

            for (int i = 0; i < 10000; ++i)
            {
                long a = DrawRaw();
                long b = DrawRaw();
                BigInteger product = (BigInteger)a * b;
                Check(Multiply(a, b), unchecked((long)(ulong)((product >> 32) & ulong.MaxValue)));
            }
            Check(GlobalRatio(0, 0, 0, 0), One);
            Check(GlobalRatio(One / 2, One / 4, 0, -One / 2), One * 15 / 16);
            Check(ExtraDamage(true, true, One / 4, One / 2), One * 5 / 4);
            Check(ExtraDamage(true, true, 0, One / 2), One * 3 / 2);
            Check(ExtraReduction(true, true, One, One / 4), 0);
            Check(ExtraReduction(true, true, One + 1, One / 4), One * 3 / 4);
            Check(ExtraReduction(false, false, One, One), One);
            Check(DamageStage(One / 2, One / 4, One * 3 / 2, One / 2), One * 15 / 16);
            Check(PierceRatio(false, 3, One / 4, One / 2), 0);
            Check(PierceRatio(true, 3, One / 4, One / 2), One / 2);
            Check(PierceRatio(true, 1, One / 4, One / 2), One / 4);

            Check(LogicFps(), 30);
            Check(LogicFps(true, 30), 15);
            Check(LogicFps(false, 1), 30);
            Check(LogicFps(null, 15), 15);
            Check(LogicFps(null, 16), 30);
            Check(FrameTime(1, 30), 143165577);
            Check(FrameTime(1, 15), 286331153);
            Check(FrameTime(30, 30), One + 14);
            Check(Divide(-1, 10), -429496730);
            Check((long)Scale(1000000, Divide(7, 10)), 699999);
            Check((long)Scale(101, One / 2), 50);
            Check(CritChance(800, 1000, One / 4), One / 4);
            Check(CritChance(25000, 0, 0), One / 2);
            Check(CritChance(50000, 0, 0), 2147483650);
            Check(ArmorFactor(20000, 20000, 0, 0), One / 2);
            Check(ArmorFactor(20000, 100, 0, 200), One);
            Check(ArmorFactor(20000, 0, 0, 20000), 0);
            Check(ArmorFactor(20000, 40000, One / 2, 0), One / 2);
            Check(ArmorFactor(20000, 10000, 0, 0), One - Divide(3333, 10000));
            Check(ProcessDamageReduceRatio(One, x => FixReduction(4, x, One / 2), x => FixReduction(2, x, One)), 3 * One / 2);
            Check((long)CalcBuffDamage(4, -10, false), 10);
            Check((long)CalcBuffDamage(9, -10, false), 0);
            Check((long)CalcBuffDamage(9, 10, false), -10);
            Check((long)CalcBuffDamage(1, 10, false), 0);
            Check(DotInterval(One, -One), One);
            Check(DotInterval(One, -One / 4), 3 * One / 4);
            Check((long)DotSubtotal(13, 3, 1, true, true, true, One / 2), 19);
            Check((long)DotSubtotal(13, 3, 1, true, false, false, One), 39);
            Check((long)DotSubtotal(13, 3, 1, false, false, true, One), 0);
            Check((long)RandomDamage(100, 4999, 5000, -2000, 3000, One), 80);
            Check((long)RandomDamage(100, 5000, 5000, -2000, 3000, One), 130);
            Check(TestRate(Divide(1, 1000), () => throw new Exception("unexpected draw")) ? 1 : 0, 0);
            Check(TestRate(One / 2, () => One / 2) ? 1 : 0, 0);
            static long Low() => 0;
            var hit = new Hit { Attack = 20000, Armor = 20000, CritPoints = 25000, RealHp = 15000 };
            var result = DoCalcWeaponDamage(hit, Low);
            Check(result.Critical && result.Dead ? 1 : 0, 1);
            Check((long)result.Damage, 15000);
            Check((long)DoCalcWeaponDamage(hit, () => One / 2).Damage, 10000);
            Check((long)DoCalcWeaponDamage(new Hit { Attack = 100, CanBeDamaged = false }, Low).Damage, 0);
            Check(DoCalcWeaponDamage(new Hit { DodgeRate = One }, Low).Miss ? 1 : 0, 1);
            Check((long)DoCalcWeaponDamage(new Hit { Attack = 100, DamageReduce = 2 * One }, Low).Damage, 1);
            Check((long)DoCalcWeaponDamage(new Hit { Attack = 100, DamageReduce = 2 * One, Rebound = One / 2 }, Low).Damage, 0);
            Check((long)DoCalcWeaponDamage(new Hit { Attack = 100, ReduceRate = 2 * One }, Low).Damage, 50);
            Check((long)DoCalcWeaponDamage(new Hit
            {
                Attack = 100,
                Pvp = true,
                PvpAdd = One / 2,
                ChapterType = 23,
                SfeAdd = One,
                SkillPosition = 2,
                Attr27 = One / 2,
                CollectionDamage = x => x + One / 2
            }, Low).Damage, 600);
            Check((long)DoCalcWeaponDamage(new Hit
            {
                Attack = 10,
                ProcessDamage = x => x + 1,
                Precision = x => x * 2,
                BeDamage = x => x + 2,
                Rebound = One / 2,
                SaveDamage = x => x - 1
            }, Low).Damage, 11);
            Check((long)DoCalcWeaponDamage(new Hit
            {
                Attack = 100,
                MeaningRate = 3 * One,
                Lv3 = One,
                Lv2DM = One / 2,
                Lv3DM = One / 2
            }, Low).Damage, 300);
            log("Passed 10,000 products, formula, timing and hit pipeline checks.");
            const long cd = 5583457484L;
            foreach (var (speed, frames) in new[] { (0, 39), (1, 39), (3, 38), (30, 30) })
            {
                long t = Interval(cd, Divide(speed, 100));
                Check(Frames(t, 30), frames);
                log($"403001 +{speed}%  30Hz {frames} frames / 15Hz {Frames(t, 15)} frames");
            }
            Check(Frames(Reload(5 * One, 0), 30, true), 150);
            Check(Frames(Reload(5 * One, 0), 15, true), 76);
            Check(ReloadDone(6 * One, One, 5 * One) ? 1 : 0, 0);
            Check(AttackReady(6 * One, One, 5 * One) ? 1 : 0, 1);
            var first = new Shot(0, 11);
            var shot = Attempt(first, One, cd, 0, false, false, true, true, 11).Result;
            Check(shot.Ammo, 10);
            Check(Attempt(shot, One + cd - 1, cd, 0, false, false, true, true, 11).Result.Ammo, 10);
            Check(Attempt(shot, One + cd, cd, 0, false, false, true, true, 11).Result.Ammo, 9);
            Check(Attempt(shot, One + cd, cd, 5, false, false, true, true, 11).Result.Last, One);
            var x = new Target(1, 9 * One, Divide(6, 10));
            var y = new Target(2, 9 * One + One / 4, Divide(6, 10));
            Check(Choose(new[] { x, y }, 99 * One) ?? 0, 2);
            Check(Choose(new[] { y, x }, 99 * One) ?? 0, 1);
            var picked = new HashSet<int> { 131 };
            var owned = new HashSet<int> { 132 };
            int[] groups = { 131, 132, 0, 0 };
            Check(Eligible(groups, 5, false, picked, owned) ? 1 : 0, 1);
            Check(Eligible(groups, 6, false, picked, owned) ? 1 : 0, 0);
            Check(Eligible(groups, 0, false, picked, picked) ? 1 : 0, 0);
            Check(Eligible(groups, 0, true, picked, owned) ? 1 : 0, 0);
            var hp = new Health(1000, 30, 50, 3);
            Check(Impact(hp, 100, true).Charges, 3);
            for (int i = 1; i <= 4; i++)
            {
                hp = Impact(hp, 100, false);
                Check(hp.HP, i < 4 ? 1000 : 980);
                log($"Hit {i}  {hp}");
            }
            Check(Impact(new Health(1000, 30, 50, 0), 100, true).HP, 930);
            log("PlayRules checks passed.");
            // 計時器延誤後從目前時間重新排程
            int calls = 0;
            var timers = new List<Frame.Tick> { new Frame.Tick { Due = One, Interval = One, Loop = true, Fire = () => calls++ } };
            Frame.RunTimers(timers, 3 * One);
            Check(calls, 1);
            Check(timers[0].Due, 4 * One);
            Check(Frame.SkipCheck(5, 1, 2, One).Dt, 4 * One);
            Check(Frame.SkipCheck(5, 2, 2, One).Skip ? 1 : 0, 1);
            Check(Frame.SkipCheck(5, 1, 1, One).Skip ? 1 : 0, 1);
            // 示範假設第 1 幀射擊成功，第 40 幀剛好暈眩，第 41 幀解除。省略外部技能行為。
            var state = first;
            for (int id = 1; id <= 41; id++)
            {
                Frame.Simulate(id, 30, (system, now) =>
                {
                    if (system != "ActorEntityMgr") return;
                    var step = Attempt(state, now, cd, id == 40 ? 5 : 0, false, false, true, true, 11);
                    state = step.Result;
                    if (id == 1 || id >= 39) log($"Frame {id}  {step.Reason}  彈藥 {state.Ammo}");
                });
                if (id == 40) Check(state.Ammo, 10);
            }
            Check(state.Ammo, 9);
            Check(state.Last, FrameTime(41, 30));
            log($"Core checks passed: {checks}");
            FlightTests.Run(log);
            log("All checks passed.");
        }
    }
}
