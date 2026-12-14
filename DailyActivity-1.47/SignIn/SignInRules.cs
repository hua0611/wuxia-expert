using System;
using System.Collections.Generic;
using System.Linq;

namespace Activity147
{
    // 1.47 客戶端的四種畫面判定。只讀取呼叫端提供的資料，沒有網路或發獎功能。
    public static class SignInRules
    {
        // M48044 L0023–L0058。日索引由資料通知提供，過去的格子顯示為已領。
        public static (bool Received, bool CanReceive) Seven(int day, int currentDay, bool isTodaySign)
        {
            bool received = day < currentDay || (day == currentDay && isTodaySign);
            return (received, day == currentDay && !isTodaySign);
        }

        // M10664 L0030–L0087。只走過設定已有的格子。
        public static bool SevenRed(int day, int dayCount, int currentDay, bool isTodaySign,
                                    bool functionOpen, bool activityOpen) =>
            functionOpen && activityOpen && day >= 1 && day <= dayCount &&
            Seven(day, currentDay, isTodaySign).CanReceive;

        // M48042 L0035–L0068。createSpanDays 由呼叫端以 M2640 的日差傳入。
        // M10663 的泛型方法名稱未解析。依 List<int> 與傳入日號推定為 Contains。
        public static (bool Received, bool CanReceive) Novice(
            int day, int createSpanDays, IEnumerable<int> signTimeList)
        {
            bool received = signTimeList.Contains(day);
            return (received, !received && day <= createSpanDays + 1);
        }

        // M10665 L0033–L0107。角色尚未載入時原程式沒有逐格更新，這裡由呼叫端跳過。
        public static bool NoviceRed(int day, int createSpanDays, IEnumerable<int> signTimeList,
                                     bool functionOpen, bool activityOpen) =>
            functionOpen && activityOpen && day >= 1 && day <= 7 &&
            Novice(day, createSpanDays, signTimeList).CanReceive;

        // M14208 L0014–L0039。原方法的兩個閘門需同時通過。
        public static bool IsSignInEnd(int signDay, int dailyCount, int refreshTime, int serverSeconds) =>
            signDay >= dailyCount && unchecked(refreshTime - serverSeconds) < 1;

        // M14209 L0017–L0058。false 表示每日加累積，不只檢查累積。
        public static bool CanSignIn(bool dailyOnly, bool ended, IEnumerable<byte> daily,
                                     IEnumerable<byte> total) =>
            !ended && (daily.Contains((byte)2) || (!dailyOnly && total.Contains((byte)2)));

        // M14301、M14302。狀態 2 為可領，3 為已領。取登入天數時兩種均計入。
        public static bool LoginRed(IReadOnlyDictionary<int,byte> statuses) =>
            statuses.Values.Any(state => state == 2);

        public static int LoginCount(IReadOnlyDictionary<int,byte> statuses) =>
            statuses.Values.Count(state => (state & 0xfe) == 2);

        // M14300、M14303。空清單和未收到設定的結果不同。
        public static bool LoginOver(IEnumerable<int> configuredDays, IReadOnlyDictionary<int,byte> statuses) =>
            configuredDays != null && configuredDays.All(day => statuses.TryGetValue(day, out var s) && s == 3);
    }
}
