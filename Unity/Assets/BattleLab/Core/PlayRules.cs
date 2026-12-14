// 1.47 判讀版。方法 ID 可查 battle/methods.tsv。輸入時間與比例均為 Q32.32。
using System;
using System.Collections.Generic;
using static BattleStudy.CombatMath;

namespace BattleStudy
{
    public static class PlayRules
    {
        // 98408, 99253。限非連擊、CanChangeSkillAttackCD 為 0 的普通分支。
        public static long Interval(long baseCd, long speed, int initSpeed = 0)
        {
            long en2 = Divide(1, 100);
            long inverse(long x) => Divide(One, Math.Max(en2, One + x));
            speed = Math.Clamp(speed, -8 * Divide(1, 10), 5 * One);
            return Multiply(baseCd, Multiply(inverse(speed), inverse(initSpeed * One)));
        }
        // 99224, 99249, 99243。換彈與攻擊各自有起算點。
        public static long Reload(long duration, long reduction) =>
            Multiply(duration, Math.Max(Divide(1, 10), One - reduction));
        public static bool ReloadDone(long now, long start, long duration) => now - start > duration;
        public static bool AttackReady(long now, long last, long interval) => last == 0 || now - last >= interval;

        // 推算工具。假設計時已開始、每幀可檢查，傳回間隔後首次符合的幀差。
        public static long Frames(long duration, int fps, bool strict = false)
        {
            long dt = FrameTime(1, fps);
            return strict ? duration / dt + 1 : (duration + dt - 1) / dt;
        }
        // 98108。候選已按原順序列出，且經原本陣營及可選中檢查。
        public sealed class Target
        {
            public int Id { get; }
            public long DistanceSquared { get; }
            public long Radius { get; }

            public Target(int Id, long DistanceSquared, long Radius)
            {
                this.Id = Id;
                this.DistanceSquared = DistanceSquared;
                this.Radius = Radius;
            }
        }
        public static int? Choose(IEnumerable<Target> candidates, long limit)
        {
            long best = Multiply(limit, limit);
            int? id = null;
            foreach (var t in candidates)
                if (t.DistanceSquared - Multiply(t.Radius, t.Radius) < best)
                {
                    id = t.Id;
                    best = t.DistanceSquared; // 保留未扣半徑平方的值
                }
            return id;
        }
        // 99239, 99240, 99232。把外部狀態與技能播放結果作為參數。
        public sealed class Shot
        {
            public long Last { get; }
            public int Ammo { get; }

            public Shot(long Last, int Ammo)
            {
                this.Last = Last;
                this.Ammo = Ammo;
            }
        }
        public static (Shot Result, string Reason) Attempt(Shot before, long now, long interval,
            int actorState, bool banned, bool muted, bool reloadGatePassed, bool played,
            int baseCapacity, bool exempt = false)
        {
            if (banned || muted || actorState is 5 or 6 or 7 or 8 or 10) return (before, "狀態限制");
            if (!reloadGatePassed) return (before, "換彈檢查未通過");
            if (!AttackReady(now, before.Last, interval)) return (before, "間隔未到");
            if (!played) return (before, "未成功施放");
            return (new Shot(now, before.Ammo - (baseCapacity >= 1 && !exempt ? 1 : 0)), "已施放");
        }
        // 101770。已由外層判定為絕學。每個前置群組可分別由已選或已學滿足。
        public static bool Eligible(int[] prerequisites, int count, bool alreadyLearned,
            ISet<int> selected, ISet<int> learned)
        {
            if (prerequisites == null || count > 5 || alreadyLearned) return false;
            foreach (int g in prerequisites)
                if (g != 0 && !selected.Contains(g) && !learned.Contains(g)) return false;
            return true;
        }
        // 99507, 99511, 99031, 99039。單血條、正常敵對命中，已完成建立，
        // 正傷害、shieldVal=0、無其他被動，免疫僅來自 1104，清除次數無修正。
        public sealed class Health
        {
            public long HP { get; }
            public long Temp { get; }
            public long Shield { get; }
            public int Charges { get; }

            public Health(long HP, long Temp, long Shield, int Charges)
            {
                this.HP = HP;
                this.Temp = Temp;
                this.Shield = Shield;
                this.Charges = Charges;
            }

            public override string ToString() =>
                $"Health {{ HP = {HP}, Temp = {Temp}, Shield = {Shield}, Charges = {Charges} }}";
        }
        public static Health Impact(Health h, long amount, bool sourceBuffer)
        {
            if (amount <= 0 || h.HP <= 0) throw new ArgumentOutOfRangeException();
            long left = h.Charges > 0 ? 0 : amount;
            long absorb = sourceBuffer ? 0 : Math.Min(left, h.Shield);
            left -= absorb;
            long tempLoss = Math.Min(left, h.Temp);  // 假設有臨時生命時上限也大於零
            left -= tempLoss;
            int clear = !sourceBuffer && h.Charges > 0 ? 1 : 0; // 事件 25 在傷害之後
            return new Health(Math.Max(0, h.HP - left), h.Temp - tempLoss, h.Shield - absorb, h.Charges - clear);
        }
    }
}
