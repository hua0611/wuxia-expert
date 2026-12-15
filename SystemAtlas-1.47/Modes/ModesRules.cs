using System;
using System.Collections.Generic;

namespace Atlas147
{
    // 僅重算畫面條件。各參數為已取得的設定與狀態，沒有連線或實際發獎。
    public static class ModesRules
    {
        // M14868、M14876。缺少活動時間或挑戰設定時分開處理。
        public static bool WorldBossOpen(bool hasTime, int open, int end, int now)
            => hasTime && open <= now && now <= end;

        public static int WorldBossRemaining(int? free, int bought, int played)
            => free.HasValue ? Math.Max(0, free.Value + bought - played) : 0;

        // M44626 僅重算通過前置檢查後的次數分支。
        public static bool ReplicaHasSweep(int free, int bought, int swept)
            => free + bought > swept;

        // M4809。只求開服日數允許的最高層。
        public static int TowerCeiling(int day, IEnumerable<(int openDay, int floor)> rows)
        {
            int limit = 0;
            foreach (var row in rows)
                if (row.openDay <= day) limit = Math.Max(limit, row.floor);
            return limit;
        }

        // M4413。昨日已有正值但查不到設定時不再回退。
        public static bool TowerDailyNote(int yesterday, int maxPass, bool claimed, ISet<int> known)
            => known.Contains(yesterday > 0 ? yesterday : maxPass) && !claimed;

        // M5531。前提為功能已開、兩張設定皆存在。節點 7 的附加獎勵參數另算。
        public static (bool node7, bool node8) DailyNotes(bool enough, int max, int current,
            int sweepCount, int best, int free, int bought, int played)
        {
            int left = max - current;
            bool sweep = enough && sweepCount > 0 && left > 0 && best >= left / sweepCount;
            return (enough && !sweep && left > 0 && free + bought > played, sweep);
        }

        public static bool DailyPrizeNote(int point, int threshold, bool claimed)
            => point >= threshold && !claimed;

        // M11513 與 M11514 為不同測試。僅檢查已存在的名單。
        public static (bool two, bool allReady) Room(IList<bool> members)
        {
            foreach (bool ready in members)
                if (!ready) return (members.Count == 2, false);
            return (members.Count == 2, true);
        }

        // M48677。基礎消耗由呼叫者提供，夢魘模式的額外查表交給外部。
        public static (int tickets, int stamina) TeamCost(int multiplier, int tickets, int stamina)
        {
            int n = multiplier == 0 ? 1 : multiplier;
            return (tickets * n, stamina * n);
        }

        // M10511。需已找到目前地圖和對應格子。
        public static bool SeasonEndPassed(bool isEndGrid, bool isPass) => isEndGrid && isPass;
    }

    public static class ModesChecks
    {
        public static int Run()
        {
            int count = 0;
            void Check(bool ok)
            {
                if (!ok) throw new InvalidOperationException("Modes case " + (count + 1));
                count++;
            }

            Check(!ModesRules.WorldBossOpen(false, 10, 20, 15));
            Check(!ModesRules.WorldBossOpen(true, 10, 20, 9));
            Check(ModesRules.WorldBossOpen(true, 10, 20, 10));
            Check(ModesRules.WorldBossOpen(true, 10, 20, 20));
            Check(!ModesRules.WorldBossOpen(true, 10, 20, 21));
            Check(ModesRules.WorldBossRemaining(null, 2, 1) == 0);
            Check(ModesRules.WorldBossRemaining(2, 1, 4) == 0);
            Check(ModesRules.WorldBossRemaining(2, 1, 1) == 2);
            Check(ModesRules.ReplicaHasSweep(1, 1, 1));
            Check(!ModesRules.ReplicaHasSweep(1, 1, 2));

            var rows = new[] { (9, 10), (7, 5), (7, 1), (13, 20) };
            Check(ModesRules.TowerCeiling(6, rows) == 0);
            Check(ModesRules.TowerCeiling(7, rows) == 5);
            Check(ModesRules.TowerCeiling(9, rows) == 10);
            Check(ModesRules.TowerCeiling(13, rows) == 20);
            var known = new HashSet<int> { 3000101, 3000102 };
            Check(ModesRules.TowerDailyNote(0, 3000102, false, known));
            Check(!ModesRules.TowerDailyNote(1, 3000102, false, known));
            Check(!ModesRules.TowerDailyNote(3000101, 3000102, true, known));

            Check(ModesRules.DailyNotes(true, 10000, 2499, 2, 3750, 0, 0, 0) == (false, true));
            Check(ModesRules.DailyNotes(true, 10000, 2499, 2, 3749, 1, 0, 0) == (true, false));
            Check(ModesRules.DailyNotes(false, 10000, 2500, 2, 4000, 1, 0, 0) == (false, false));
            Check(ModesRules.DailyNotes(true, 10000, 2500, 0, 9000, 1, 1, 2) == (false, false));
            Check(ModesRules.DailyNotes(true, 10000, 10000, 1, 9000, 1, 1, 0) == (false, false));
            Check(ModesRules.DailyPrizeNote(2500, 2500, false));
            Check(!ModesRules.DailyPrizeNote(2500, 2500, true));
            Check(!ModesRules.DailyPrizeNote(2499, 2500, false));
            Check(ModesRules.Room(Array.Empty<bool>()) == (false, true));
            Check(ModesRules.Room(new[] { true, false }) == (true, false));
            Check(ModesRules.Room(new[] { true, true }) == (true, true));
            Check(ModesRules.TeamCost(0, 1, 10) == (1, 10));
            Check(ModesRules.TeamCost(3, 1, 10) == (3, 30));
            Check(!ModesRules.SeasonEndPassed(false, true));
            Check(!ModesRules.SeasonEndPassed(true, false));
            Check(ModesRules.SeasonEndPassed(true, true));
            return count;
        }
    }
}
