#nullable enable
// 1.47 客戶端任務清單推演。僅重播已解讀的通知與使用者介面判斷，沒有送出請求。
// 所有陣列均由呼叫者裁到實際筆數。外部 Copy 操作用複製值型別表示。
using System;
using System.Collections.Generic;

namespace Activity147
{
    public sealed class MissionView
    {
        // 保留比較與排序需要的欄位。實際型別還包含獎勵清單等資料，見 fields.tsv。
        public readonly record struct Day(uint MissionID, int Progress, int ProgressMax,
            uint CompleteTime, byte HaveDrawn, uint ActiveDegree = 0);
        public readonly record struct Box(uint ActiveDegree, byte HaveDrawn);
        public readonly record struct Week(uint MissionID, int Progress, byte HaveDrawn);
        public readonly record struct Band(uint DangWei, uint MinLevel, uint MaxLevel);
        public enum Click { None, Preview, DailyAll, WeeklyAll, DailyBox, WeeklyBox }
        public enum Reply { IgnoreError, ShowTip, ShowRewards, ShowRewardsWithExp }

        readonly List<Day> days = new List<Day>();
        readonly List<Box> dayBoxes = new List<Box>();
        readonly Dictionary<uint, Week> weeks = new Dictionary<uint, Week>();
        readonly HashSet<int> weeklyRecord = new HashSet<int>();
        public IReadOnlyList<Day> Daily => days;
        public IReadOnlyList<Box> DailyBoxes => dayBoxes;
        public IReadOnlyDictionary<uint, Week> Weekly => weeks;
        public uint DailyMissionActiveDegree { get; private set; }
        public uint WeeklyMissionActiveDegree { get; private set; }

        // M8790 L0039–L0176。FullList 只有 1 表示整份重建，其他旗標按 ID 更新第一筆。
        public void UpdateMissionData(byte fullList, IReadOnlyList<Day> entries)
        {
            if (fullList == 1) days.Clear();
            foreach (var entry in entries)
            {
                int index = fullList == 1 ? -1 : days.FindIndex(d => d.MissionID == entry.MissionID);
                if (index < 0) days.Add(entry);
                else days[index] = entry;
            }

            // M8833。排序檢查 HaveDrawn == 1，紅點則檢查 HaveDrawn == 0。
            days.Sort((a, b) => {
                int diff = (a.HaveDrawn == 1).CompareTo(b.HaveDrawn == 1);
                if (diff != 0) return diff;
                diff = (b.CompleteTime != 0).CompareTo(a.CompleteTime != 0);
                return diff != 0 ? diff : a.MissionID.CompareTo(b.MissionID);
            });
        }

        // M8793 L0039–L0111。當日活躍度與寶箱都從這份獨立通知取得。
        public void UpdateMissionActiveData(uint degree, IReadOnlyList<Box?> entries)
        {
            DailyMissionActiveDegree = degree;
            dayBoxes.Clear();
            foreach (Box? entry in entries)
                if (entry.HasValue) dayBoxes.Add(entry.Value);
        }

        // M8825。非空任務清單按鍵覆寫。領過的門檻集合則永遠先清空再重建。
        public void UpdateWeeklyMissionData(uint degree, IReadOnlyList<Week> entries, IReadOnlyList<int> records)
        {
            WeeklyMissionActiveDegree = degree;
            if (entries.Count == 0) weeks.Clear();
            else foreach (var entry in entries) weeks[entry.MissionID] = entry;
            weeklyRecord.Clear();
            foreach (int value in records) weeklyRecord.Add(value);
        }

        // M5187 L0034–L0058。傳入設定檔的排列順序，回傳第一個符合的檔位。
        public static uint GetDangWei(uint level, IReadOnlyList<Band> bands)
        {
            foreach (var band in bands)
                if (level >= band.MinLevel && level <= band.MaxLevel) return band.DangWei;
            return 0;
        }

        // M8789、M8796。Progress 和 ProgressMax 是顯示值。
        public static bool Ready(Day item) => item.CompleteTime != 0 && item.HaveDrawn == 0;
        public bool IsQuickGetDailyAward() => days.Exists(Ready);
        bool DayBoxReady(Box box) => DailyMissionActiveDegree >= box.ActiveDegree && box.HaveDrawn == 0;

        // M8796，功能 301，提醒 41。分享任務單獨查詢，不參與普通任務一鍵領取。
        public bool CheckDailyMissionRedPoint(bool func301Open, Day? share = null) =>
            func301Open && (IsQuickGetDailyAward() || dayBoxes.Exists(DayBoxReady) ||
                             (share.HasValue && Ready(share.Value)));

        // M8827、M8828。先把進度延伸至帶符號 64 位，避免負進度被當成很大的正數。
        public bool IsRecordWeeklyMissionLivenessBox(int degree) => weeklyRecord.Contains(degree);
        public static bool Ready(Week item, uint maxProgress) =>
            (long)item.Progress >= maxProgress && item.HaveDrawn == 0;
        bool WeekBoxReady(uint threshold) => WeeklyMissionActiveDegree >= threshold &&
            !IsRecordWeeklyMissionLivenessBox(unchecked((int)threshold));

        // 由呼叫者依 M5187–M5188 選出本級別的門檻。null 表示沒有取得可用的清單。
        // M8828 L0128 跳至清理並返回，本分支不呼叫 SetNotifyValue，因此傳回 null。
        public bool? CheckWeeklyMissionRedPoint(bool func301Open,
            IReadOnlyDictionary<uint,uint> targets, IReadOnlyList<uint>? levelThresholds)
        {
            if (!func301Open) return false;
            foreach (var item in weeks.Values)
                if (targets.TryGetValue(item.MissionID, out var max) && Ready(item, max)) return true;
            if (levelThresholds == null) return null;
            foreach (var value in levelThresholds)
                if (WeekBoxReady(value)) return true;
            return false;
        }

        // M42565、M42620。普通任務的按鈕會請求整批領取。
        public Click NormalDailyClick() => IsQuickGetDailyAward() ? Click.DailyAll : Click.None;
        public Click WeeklyClick(uint id, uint max) =>
            weeks.TryGetValue(id, out var item) && Ready(item, max) ? Click.WeeklyAll : Click.None;

        // M42591、M42630。這裡只決定按鈕行為，不會在點擊時先把寶箱標成已領。
        public Click DailyBoxClick(int index) => DayBoxReady(dayBoxes[index]) ? Click.DailyBox : Click.Preview;
        public Click WeeklyBoxClick(uint threshold) => WeekBoxReady(threshold) ? Click.WeeklyBox : Click.Preview;

        // M8841、M8843、M8861、M8863。用列舉表示通知 UI 的行為，不改動資產。
        public static Reply ResolveReply(bool checkHaveError, int ret, bool activeAward)
        {
            if (checkHaveError) return Reply.IgnoreError;
            if (ret != 0) return Reply.ShowTip;
            return activeAward ? Reply.ShowRewardsWithExp : Reply.ShowRewards;
        }
    }
}

namespace Activity147
{
    // 測試中 CompleteTime、玩家狀態、每日寶箱門檻都是人工輸入。
    public static class ProgressChecks
    {
        public static void Run(Action<string> log)
        {
            int checkedCases = 0;
            void Test(bool ok, string name)
            {
                if (!ok) throw new InvalidOperationException("MissionView " + name);
                checkedCases++;
            }
            var view = new MissionView();
            var d1 = new MissionView.Day(2001, 2, 2, 0, 0);
            var d2 = new MissionView.Day(2002, 1, 1, 123, 1);
            var d3 = new MissionView.Day(2003, 1, 1, 456, 0);
            view.UpdateMissionData(1, new[] {d2, d1});
            Test(!view.CheckDailyMissionRedPoint(true), "滿進度仍須 CompleteTime");
            view.UpdateMissionData(0, new[] {d3});
            Test(view.Daily.Count == 3 && view.Daily[0] == d3 && view.Daily[2] == d2, "新增排序");
            Test(view.CheckDailyMissionRedPoint(true) && !view.CheckDailyMissionRedPoint(false), "任務入口");
            Test(view.NormalDailyClick() == MissionView.Click.DailyAll, "普通任務整批領取");
            view.UpdateMissionData(0, new[] {d3});
            Test(view.Daily.Count == 3 && view.Daily[0].Progress == 1, "同一通知重播");
            view.UpdateMissionData(1, new[] {d1});
            Test(view.Daily.Count == 1 && !view.IsQuickGetDailyAward(), "整份替換");
            view.UpdateMissionData(2, new[] {d1 with { CompleteTime = 300 }});
            Test(view.IsQuickGetDailyAward() && view.Daily.Count == 1, "非一旗標");
            view.UpdateMissionData(0, new[] {d1 with { CompleteTime = 300, HaveDrawn = 2 }});
            Test(!view.IsQuickGetDailyAward() && view.CheckDailyMissionRedPoint(true, d3), "分享獨立");
            var sample = new MissionView.Box(77,0);
            var boxes = new MissionView.Box?[] {null,sample};
            view.UpdateMissionActiveData(76, boxes);
            Test(view.DailyBoxes.Count==1 && view.DailyBoxClick(0)==MissionView.Click.Preview, "未達門檻");
            view.UpdateMissionActiveData(77, boxes);
            Test(view.DailyBoxClick(0)==MissionView.Click.DailyBox && view.CheckDailyMissionRedPoint(true), "等於門檻");
            Test(view.DailyBoxClick(0)==MissionView.Click.DailyBox, "連點並非已入帳");
            view.UpdateMissionActiveData(90, new MissionView.Box?[] {sample with {HaveDrawn=1}});
            Test(view.DailyBoxClick(0)==MissionView.Click.Preview && !view.CheckDailyMissionRedPoint(true), "已領");
            var bands = new[] {new MissionView.Band(1,1,8), new MissionView.Band(2,9,13)};
            Test(MissionView.GetDangWei(1,bands)==1 && MissionView.GetDangWei(8,bands)==1, "閉區間");
            Test(MissionView.GetDangWei(9,bands)==2 && MissionView.GetDangWei(0,bands)==0, "換檔");
            var goals = new Dictionary<uint,uint>{{3001,10},{3002,3}};
            var levels = new uint[]{30,50,100,150,200};
            var w1 = new MissionView.Week(3001,10,0);
            var w2 = new MissionView.Week(3002,-1,0);
            view.UpdateWeeklyMissionData(0, new[] {w1}, Array.Empty<int>());
            view.UpdateWeeklyMissionData(0, new[] {w2}, Array.Empty<int>());
            Test(view.Weekly.Count==2 && view.CheckWeeklyMissionRedPoint(true,goals,levels)==true, "保留舊週任務");
            Test(view.WeeklyClick(3001,10)==MissionView.Click.WeeklyAll && view.WeeklyClick(3002,3)==MissionView.Click.None, "週按鈕");
            view.UpdateWeeklyMissionData(30,new[] {w1 with {HaveDrawn=1}},new[]{30,30});
            Test(view.CheckWeeklyMissionRedPoint(true,goals,levels)==false, "已領門檻去重");
            Test(view.CheckWeeklyMissionRedPoint(true,goals,null)==null, "週門檻未到");
            view.UpdateWeeklyMissionData(30, Array.Empty<MissionView.Week>(), Array.Empty<int>());
            Test(view.Weekly.Count==0 && !view.IsRecordWeeklyMissionLivenessBox(30), "空清單與獨立領取紀錄");
            Test(view.CheckWeeklyMissionRedPoint(true,goals,levels)==true && view.CheckWeeklyMissionRedPoint(false,goals,levels)==false, "週任務入口");
            Test(view.WeeklyBoxClick(30)==MissionView.Click.WeeklyBox && view.WeeklyBoxClick(50)==MissionView.Click.Preview, "週門檻");
            Test(MissionView.ResolveReply(true,0,true)==MissionView.Reply.IgnoreError, "通知錯誤");
            Test(MissionView.ResolveReply(false,1,true)==MissionView.Reply.ShowTip, "顯示錯誤");
            Test(MissionView.ResolveReply(false,0,false)==MissionView.Reply.ShowRewards, "顯示領取");
            Test(MissionView.ResolveReply(false,0,true)==MissionView.Reply.ShowRewardsWithExp, "寶箱經驗顯示");
            log($"MissionView  {checkedCases} 項檢查通過，使用合成通知與按鈕事件，未發獎。");
        }
    }
}
