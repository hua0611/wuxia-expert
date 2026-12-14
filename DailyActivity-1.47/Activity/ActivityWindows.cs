using System;
using System.Collections.Generic;

namespace Activity147
{
    // Type 8728 的時間欄位節選。輸入順序與重複類型都會影響查詢。
    public sealed class Window
    {
        public int ActivityID, ActivityType;
        public uint OpenTime, EndTime, DelayTime, ActPreviewID;
    }

    // 依 Type 357 的控制流程推演。呼叫者提供有序清單、暫停類型與伺服器秒數。
    public sealed class ActivityWindows
    {
        readonly List<Window> entries;
        readonly HashSet<int> temporarilyClosed;
        readonly Func<int> seconds;

        public ActivityWindows(IEnumerable<Window> list, IEnumerable<int> closed, Func<int> clock)
        {
            entries = new List<Window>(list);
            temporarilyClosed = new HashSet<int>(closed);
            seconds = clock;
        }

        // M2701、M2702、M2710 均使用兩次取時。短路次序影響邊界。
        bool Open(Window entry, bool withDelay)
        {
            if (entry.OpenTime == 0) return true;
            if (seconds() < entry.OpenTime) return false;
            uint until = withDelay ? unchecked(entry.EndTime + entry.DelayTime) : entry.EndTime;
            return seconds() <= until;
        }

        // M2701 與 M2710 依類型，取第一個符合類型的記錄就回傳。
        public bool IsActivtyOpen(int type, bool withDelay = false)
        {
            if (temporarilyClosed.Contains(type)) return false;
            foreach (var e in entries)
                if (e.ActivityType == type) return Open(e, withDelay);
            return false;
        }

        // M2702 按 ID 查詢後，以活動類型查臨時關閉狀態。
        public bool IsActivityOpenByActivityID(int id)
        {
            var e = entries.Find(item => item.ActivityID == id);
            return e != null && !temporarilyClosed.Contains(e.ActivityType) && Open(e, false);
        }

        // M2704 會略過尚未啟動或已過期的同類型活動。
        public Window GetActivityEntry(int type)
        {
            if (temporarilyClosed.Contains(type)) return null;
            foreach (var e in entries)
                if (e.ActivityType == type && Open(e, false)) return e;
            return null;
        }

        // M2708 只找已結束且延遲非零者。不要把查到資料當成能領獎。
        public Window GetDelayActivityEntry(int type)
        {
            if (temporarilyClosed.Contains(type)) return null;
            foreach (var e in entries)
                if (e.ActivityType == type && seconds() > e.EndTime && e.DelayTime != 0) return e;
            return null;
        }

        // M2711、M2712 有相同方法名，但按 ID 的版本不套用時間與暫停篩選。
        public int SecondsLeftByType(int type) => Remaining(GetActivityEntry(type));
        public int SecondsLeftById(int id) => Remaining(entries.Find(e => e.ActivityID == id));
        int Remaining(Window entry) => entry == null ? 0 : unchecked((int)entry.EndTime - seconds());

        // M2469。null 表示沒有設定或動態進度，不等於進度為零。
        public static bool CheckTaskIsComplete(uint? maxProgress, uint? progressValue)
            => maxProgress.HasValue && progressValue.HasValue && progressValue.Value >= maxProgress.Value;

        // M12795。groupType 為 null 代表找不到對應組別。傳入已載入的陣列。
        public static bool CanGetFlipAward(uint? groupType, IEnumerable<uint> taskIds,
            IEnumerable<uint> achievementIds, IDictionary<uint,uint> completeTimes, bool groupRecorded)
        {
            if (!groupType.HasValue) return false;
            bool complete = true;
            if (groupType == 1 || groupType == 2)
            {
                var selected = groupType == 1 ? taskIds : achievementIds;
                foreach (var id in selected)
                    complete &= completeTimes.TryGetValue(id, out uint time) && time != 0;
            }
            // 其他 Type 及空集合不經上述完成檢查，此處保留原分支。
            return complete && !groupRecorded;
        }

        // M12773。只示範週年活動已兌換次數上限判斷。
        public static bool ExchangedAll(uint exchangeID, uint limit, IDictionary<uint, uint> received)
            => received != null && received.TryGetValue(exchangeID, out uint count) && count >= limit;
    }

    public static class ActivityChecks
    {
        public static void Run(Action<string> log)
        {
            int tests = 0;
            void Check(bool ok, string reason)
            {
                if (!ok) throw new InvalidOperationException("Activity " + reason);
                tests++;
            }

            // 以下為合成事件。沒有真實活動排程或領獎操作。
            int now = 99;
            var first = new Window { ActivityID = 12, ActivityType = 7, OpenTime = 100, EndTime = 200, DelayTime = 10 };
            var later = new Window { ActivityID = 13, ActivityType = 7, OpenTime = 250, EndTime = 300 };
            var always = new Window { ActivityID = 99, ActivityType = 9, OpenTime = 0, EndTime = 1 };
            var all = new[] { first, later, always };
            var a = new ActivityWindows(all, Array.Empty<int>(), () => now);
            Check(!a.IsActivtyOpen(7) && !a.IsActivityOpenByActivityID(12), "before");
            Check(a.IsActivtyOpen(9) && a.SecondsLeftByType(9) == -98, "zero start");
            Check(a.SecondsLeftByType(7) == 0 && a.SecondsLeftById(12) == 101, "early ID");
            now = 100;
            Check(a.IsActivtyOpen(7) && a.IsActivityOpenByActivityID(12), "start");
            var paused = new ActivityWindows(all, new[]{7}, () => now);
            Check(!paused.IsActivtyOpen(7) && !paused.IsActivityOpenByActivityID(12), "suspended");
            Check(paused.SecondsLeftByType(7) == 0 && paused.SecondsLeftById(12) == 100, "ID bypasses filter");
            now = 200;
            Check(a.IsActivtyOpen(7) && a.SecondsLeftByType(7) == 0, "end inclusive");
            Check(a.GetDelayActivityEntry(7) == null, "delay excludes end");
            now = 201;
            Check(!a.IsActivtyOpen(7) && a.IsActivtyOpen(7, true), "delay");
            Check(a.SecondsLeftByType(7) == 0 && a.SecondsLeftById(12) == -1, "late ID");
            now = 210;
            Check(a.IsActivtyOpen(7, true), "delay inclusive");
            now = 211;
            Check(!a.IsActivtyOpen(7, true) && a.GetDelayActivityEntry(7) == first, "lookup without delay cap");
            now = 250;
            Check(!a.IsActivtyOpen(7) && a.GetActivityEntry(7) == later && a.IsActivityOpenByActivityID(13), "same type");
            Check(a.SecondsLeftById(1111) == 0 && !a.IsActivtyOpen(-1), "missing");
            int calls = 0;
            var evolving = new ActivityWindows(all, Array.Empty<int>(), () => 200 + calls++);
            Check(!evolving.IsActivtyOpen(7) && calls == 2, "two reads straddling end");
            Check(evolving.IsActivtyOpen(9) && calls == 2, "zero start skips clock");
            Check(!ActivityWindows.CheckTaskIsComplete(10, 9) && ActivityWindows.CheckTaskIsComplete(10, 10), "task");
            Check(!ActivityWindows.CheckTaskIsComplete(0, null) && ActivityWindows.CheckTaskIsComplete(0, 0), "absent");
            var ledger = new Dictionary<uint, uint> { [88] = 1 };
            Check(ActivityWindows.ExchangedAll(88, 1, ledger) && !ActivityWindows.ExchangedAll(88, 2, ledger), "exchange count");
            Check(!ActivityWindows.ExchangedAll(87, 0, ledger), "no exchange data");
            var tasks = new uint[]{ 11, 12 };
            var achievements = new uint[]{ 15 };
            var stamps = new Dictionary<uint,uint>{ [11] = 9, [12] = 0, [15] = 9 };
            bool Flip(uint? type, bool received = false)
                => ActivityWindows.CanGetFlipAward(type, tasks, achievements, stamps, received);
            Check(!Flip(null) && !Flip(1), "missing group and unfinished task");
            Check(Flip(2) && !Flip(2,true), "achievement list and claimed group");
            stamps[12] = 45;
            Check(Flip(1) && !Flip(1,true), "all tasks complete");
            stamps.Remove(15);
            Check(!Flip(2) && Flip(1), "missing task");
            Check(Flip(3) && !Flip(3,true), "unrecognized group type");
            log($"限時活動通過 {tests} 組合成測試，含開關邊界、同類型活動、任務與兌換上限。");
        }
    }
}
