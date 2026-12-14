using System;
using System.Linq;
using System.Collections.Generic;
using static BattleStudy.Flight;
using static BattleStudy.CombatMath;

namespace BattleStudy
{
    public static class FlightTests
    {
        public static void Run() => Run(Console.WriteLine);

        public static void Run(Action<string> log)
        {
            int tests = 0;
            void Expect(bool value, string name)
            {
                if (!value) throw new Exception(name);
                tests++;
            }
            // 403001，從建立時刻計數，不包含施法和技能事件等待。
            long delay = 429496736L;
            Expect(FirstEligibleStep(delay, 30) == 4 && FirstEligibleStep(delay, 15) == 2, "delay");
            Expect(FirstEligibleStep(delay, 30, true, Divide(1, 10)) == 3, "speed flag");
            Expect(FirstEligibleStep(0, 30) == 0, "instant");
            Expect(AutoAngles(2, 5 * One).SequenceEqual(new[] { -5 * One / 2, 5 * One / 2 }), "two directions");
            Expect(AutoAngles(3, 5 * One).SequenceEqual(new[] { -5 * One, 0, 5 * One }), "three directions");
            Expect(AutoAngles(1, 0, 0, One, (_, _) => One / 4)[0] == One / 4, "random draw");
            Expect(AutoWaves(3, true, 0).SequenceEqual(new[] { (0, 1), (1, 1), (2, 1) }), "sequential");
            Expect(AutoWaves(3, false, 2).Count() == 3, "whole groups");
            var step = new Line(0, 18 * One, 0);
            for (int n = 1; n <= 42; n++)
            {
                var r = Step(step, FrameTime(1, 30), 0, 25 * One);
                Expect(r.AtRange == (n == 42), "range " + n);
                step = r.Next;
            }
            log($"403001 delay Q32 = {delay}, dt x 3 = {FrameTime(3, 30)}, first eligible step = 4, range reached on movement 42");
            // 人工幾何資料。半徑恰為四分之一，等號邊界可精確表達。
            Expect(AxialOverlap(0, One, One / 4, One / 2 - 1, One, One / 4, One), "inside");
            Expect(!AxialOverlap(0, One, One / 4, One / 2, One, One / 4, One), "edge");
            Expect(!AxialOverlap(0, One, One / 4, 0, One, One / 4, One, 7), "appearing");
            Expect(!AxialOverlap(0, One, One / 4, 0, One, One / 4, One, 0, true), "barrier");
            var seen = new HashSet<int> { 1 };
            var batch = NewContacts(new[] { 1, 2, 3, 2, 4, 5 }, seen);
            Expect(batch.SequenceEqual(new[] { 2, 3, 4 }) && !seen.Contains(5), "order and limit");
            var multi = new Chain(One, One);
            bool keep = ContinueAfterBatch(batch, id => multi.Finish(Mode.Through, 1, One));
            Expect(keep && multi.Contacts == 3, "batch OR");
            log($"101002 three new contacts in one batch: processed {multi.Contacts}, keep = {keep}");
            var a = new Chain(One, One);
            Expect(!a.Finish(Mode.Normal, 5, One), "unused field 101001");
            var b = new Chain(One, One);
            Expect(b.Finish(Mode.Through, 1, One) && !b.Finish(Mode.Through, 1, One), "separate contacts 101002");
            var c = new Chain(One, One);
            Expect(c.Finish(Mode.Through, 0, One, 1), "extra through");
            Expect(!new Chain(One, One).Finish(Mode.Through, -1, One, 5), "minus one branch");
            var candidates = new[] { new Candidate(1, 0), new Candidate(2, One), new Candidate(3, 9 * One), new Candidate(4, 9 * One) };
            seen = new HashSet<int> { 1, 2 };
            Expect(NextReflect(1, candidates, seen, -One, false) == 3, "fresh beats closer and ties");
            Expect(NextReflect(1, candidates, seen, 3 * One, false) == 3, "limit inclusive");
            Expect(NextReflect(1, candidates, seen, One, false) == 2, "fallback to previous");
            Expect(NextReflect(1, candidates, seen, One / 2, false) == null, "too far");
            Expect(NextReflect(1, new[] { new Candidate(1, 0) }, seen, -One, false) == null, "solo");
            seen.UnionWith(new[] { 3, 4 });
            Expect(NextReflect(1, candidates, seen, 0, true, 2) == 3 && seen.SetEquals(new[] { 2 }), "reset");
            var reflect = new Chain(One, One);
            Expect(!reflect.Finish(Mode.Reflect, 1, One, choose: () => null) && reflect.UsedReflect == 1, "no next");
            reflect = new Chain(One, One);
            Expect(reflect.Finish(Mode.Reflect, 1, One / 2, choose: () => 3) && reflect.Ratio == One, "reflect clamp");
            Expect(!reflect.Finish(Mode.Reflect, 1, One, choose: () => 4), "limit");
            var share = new SharedLimit();
            Expect(share.Allow(1, 0, One) && share.Allow(2, 0, One) && !share.Allow(1, One - 1, One) && share.Allow(1, One, One), "share");
            Expect(c.Enter(1, 0, One) && !c.Enter(1, One - 1, One) && c.Enter(1, One, One), "last actor");
            Expect(c.Enter(2, One, One) && c.Enter(1, One, One), "alternation");
            var slow = new Slowdown();
            slow.Contact(0, true, One);
            Expect(slow.Adjust(0, 5 * One, 5 * One, 6 * One, One, One) == One, "floor");
            Expect(slow.Adjust(One - 1, One, 5 * One, 6 * One, One, One) == One, "still slow");
            Expect(slow.Adjust(One, One, 5 * One, 6 * One, One, One) == 5 * One, "restore");
            // 比較參數，不預測畫面數字。其餘參數取 CombatMath.Hit 的中性預設。
            Slot[] normal = { new(1, 5927054868L) }, pvp = { new(1, 4939212390L) };
            foreach (bool isPvp in new[] { false, true })
            {
                var slot = Select(isPvp, 0, normal, pvp);
                var result = DoCalcWeaponDamage(new Hit { Attack = 10000, Param1 = slot.Param1 }, () => One / 2);
                Expect(result.Damage == (isPvp ? 11499 : 13799), "Param1");
                log($"403001 | PVP={isPvp} | Param1={slot.Param1} | isolated result={result.Damage}");
            }
            var pierce = new Chain(One, One);
            Expect(pierce.BeforeDamage(Mode.Through, 0, One / 2, One / 4, One) == One + One / 2, "first only");
            pierce.Finish(Mode.Through, 99, 3006477107L);
            Expect(pierce.BeforeDamage(Mode.Through, 0, One / 2, One / 4, One) == Multiply(3006477107L, One + One / 4), "prior count");
            var charge = new Charge();
            const long base6 = 9448928256L;
            for (int i = 1; i <= 66; i++) charge.Tick(FrameTime(1, 30), base6, 0);
            Expect(!charge.Full, "403011 before completion");
            charge.Tick(FrameTime(1, 30), base6, 0);
            Expect(charge.Full, "403011 complete");
            Expect(charge.Release(403111, 403211, One / 2) == (403211, One / 2), "charged skill");
            Expect(charge.Elapsed == 0 && !charge.Full, "reset");
            Expect(charge.Release(403111, 403211, One / 2, true).Skill == 403211, "double");
            Expect(charge.Release(403111, 403211, One / 2) == (403111, 0L), "early release");
            charge.Tick(One, One, 0);
            Expect(!charge.Full, "strict boundary");
            Expect(Charge.Threshold(5 * One / 2, One) == 3 * Divide(1, 10), "floor");
            var timer = new PointTimer { Next = One };
            Expect(timer.TryFire(One - 1, One, 1, () => 0) == (false, true), "not due");
            Expect(timer.TryFire(One, One, 1, () => 0) == (true, false) && timer.Next == 2 * One, "due");
            timer = new PointTimer();
            Expect(timer.TryFire(One, One, 0, () => 3, true, 3) == (true, false), "hit limit");
            log("403011 | 30 Hz | step 66 -> 403111, step 67 -> 403211");
            foreach (var (speed, minimum) in new[] { (0, 41), (30, 55) })
            {
                long attack = PlayRules.Frames(PlayRules.Interval(5583457484, Divide(speed, 100)), 30);
                long elapsed = attack * FrameTime(1, 30);
                Expect(Charge.Threshold(base6, Divide(minimum - 1, 100)) >= elapsed, "too early");
                Expect(Charge.Threshold(base6, Divide(minimum, 100)) < elapsed, "just ready");
                log($"403011 +{speed}% | interval {attack} steps | minimum whole reduction {minimum}%");
            }
            log($"Flight checks passed: {tests}");
        }
    }
}
