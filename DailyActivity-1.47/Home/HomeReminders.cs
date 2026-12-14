using System.Collections.Generic;
using System.Linq;

namespace Activity147
{
    // 教學用首頁。外部提供最新的功能清單和子節點關係。
    // 僅重播已知的頁籤及紅點，沒有模擬登入、發送請求或顯示 Unity 視窗。
    public sealed class HomeReminders
    {
        readonly Dictionary<int, int[]> children;
        readonly HashSet<int> enabled = new();
        readonly HashSet<int> alerts = new();

        public HomeReminders(IEnumerable<(int Parent, int Child)> links) =>
            children = links.ToLookup(p => p.Parent, p => p.Child)
                            .ToDictionary(group => group.Key, group => group.ToArray());

        // M18491 查詢功能清單。更新後由外部呼叫刷新，模擬 M35789、M35823。
        public void LoadOpenFunctions(IEnumerable<int> functions)
        {
            enabled.Clear();
            enabled.UnionWith(functions);
        }

        // M35804 成功時傳入每日頁籤值 0。未開放時沒有跳轉。
        public int? ClickTasks() => enabled.Contains(301) ? 0 : null;

        public void Set(int node, bool value)
        {
            if (value) alerts.Add(node);
            else alerts.Remove(node);
        }

        // M19519 的兩層關係節選。其他子節點的值可透過 Set 傳入。
        public bool Lit(int node) =>
            alerts.Contains(node) || (children.TryGetValue(node, out var ids) && ids.Any(alerts.Contains));

        public void RefreshTasks(MissionView state, IReadOnlyDictionary<uint,uint> targets,
                                 IReadOnlyList<uint> thresholds)
        {
            bool open = enabled.Contains(301);
            Set(41, state.CheckDailyMissionRedPoint(open));
            bool? week = state.CheckWeeklyMissionRedPoint(open, targets, thresholds);
            if (week.HasValue) Set(45, week.Value);
        }

        // M10664、M10665。呼叫者先確認角色與兩份簽到設定都已載入。
        public void RefreshSign(ActivityWindows acts, int days, int current, bool signedToday,
                                int ageDays, IEnumerable<int> received)
        {
            bool seven = enabled.Contains(631) && acts.IsActivtyOpen(83);
            bool novice = enabled.Contains(632) && acts.IsActivtyOpen(85);
            Set(29, seven && Enumerable.Range(1, days).Any(day =>
                SignInRules.SevenRed(day, days, current, signedToday, true, true)));
            Set(30, novice && Enumerable.Range(1, 7).Any(day =>
                SignInRules.NoviceRed(day, ageDays, received, true, true)));
        }
    }
}
