using System;
using System.Collections.Generic;

namespace Actions147
{
    public static class RewardsChecks
    {
        // M22361 L0018–L0056。保留原本的單精度順序，未自行補入門檻。
        public static float Progress(int current, IReadOnlyList<int> levels)
        {
            if (levels == null || levels.Count == 0) return 0f;
            int previous = 0;
            for (int i = 0; i < levels.Count; ++i)
            {
                int next = levels[i];
                if (next >= current)
                    return (1f / levels.Count) * (i + (float)(current - previous) / (next - previous));
                previous = next;
            }
            return 1f;
        }

        // M48030 新手分支。已由呼叫方裁切至有效長度的獎品列。
        // 只推演畫面挑選哪個英雄，未模擬付款、發獎或登入。
        public static int? FeaturedHero(IEnumerable<(int Type, int ID)[]> days)
        {
            foreach (var items in days)
                if (items != null && items.Length > 0 && items[0].Type == 5) return items[0].ID;
            return null;
        }

        public static int Run()
        {
            int count = 0;
            void Test(bool ok)
            {
                if (!ok) throw new InvalidOperationException("Award projection failed at " + count);
                count++;
            }
            // 這些點數和獎勵全為合成輸入。
            int[] points = { 10, 70, 80, 100 };
            Test(Progress(1, Array.Empty<int>()) == 0f);
            Test(Progress(0, points) == 0f);
            Test(Progress(10, points) == .25f);
            Test(Progress(40, points) == .375f);
            Test(Progress(70, points) == .5f);
            Test(Progress(100, points) == 1f);
            Test(Progress(200, points) == 1f);
            var a = new[] { (2, 77), (5, 42) };
            var b = new[] { (5, 123) };
            var c = new[] { (5, 456) };
            Test(FeaturedHero(new[] { a }) == null);
            Test(FeaturedHero(new[] { a,b,c }) == 123);
            Test(FeaturedHero(new[] { c,b,a }) == 456);
            return count;
        }
    }
}
