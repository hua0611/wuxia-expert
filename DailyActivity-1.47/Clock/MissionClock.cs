using System;
using System.Globalization;

namespace Activity147
{
    // 單次同步後的時鐘。realtime 由外部傳入，對應 Unity 的 Time.realtimeSinceStartup。
    // 跨程序重開須等候新的同步，不能重用上一次的即時時鐘基準。
    public sealed class MissionClock
    {
        private readonly long serverTime;
        private readonly int offset;
        private readonly float atSync;

        // M5600 L0059–0070，M2621 L0017、L0026–0028。
        public MissionClock(long serverSeconds, int serverOffsetSeconds, float realtimeAtSync)
        {
            serverTime = serverSeconds;
            offset = serverOffsetSeconds;
            atSync = realtimeAtSync;
        }

        // M2622 L0019–0035。先各自截去小數再相減，和直接截取差值不同。
        // 此教學版用 long 存放 UNIX 秒數，避免原 int 在 2038 年附近的溢位。
        public long GetServerSeconds(float realtimeNow)
        {
            if (realtimeNow < atSync || !Finite(realtimeNow) || !Finite(atSync) || atSync < 0)
                throw new ArgumentOutOfRangeException(nameof(realtimeNow), "需要重新同步時間");
            return checked(serverTime + (long)realtimeNow - (long)atSync);
        }

        static bool Finite(float n) => !float.IsNaN(n) && !float.IsInfinity(n);

        // M2624 L0016–0021、M2625 L0034–0052。AddSeconds 後只是牆上時間，
        // 不代表目前裝置所在時區。避免再做一次手機或電腦時區轉換。
        public DateTime ServerWallTime(float realtimeNow) => WallTime(GetServerSeconds(realtimeNow), offset);

        static DateTime WallTime(long utcSeconds, int serverOffsetSeconds) =>
            DateTimeOffset.FromUnixTimeSeconds(checked(utcSeconds + serverOffsetSeconds)).DateTime;

        // M2632 L0032–0037，查表結果為 7,1,2,3,4,5,6。
        static int WeekDay(DateTime wall) => wall.DayOfWeek == DayOfWeek.Sunday ? 7 : (int)wall.DayOfWeek;

        // M42608 每週任務介面倒數。原方法分別取時與取星期，
        // 此處使用一致的輸入時間，避免兩次讀取正好跨日。
        public static long SecondsUntilWeekReset(long utcSeconds, int serverOffsetSeconds)
        {
            DateTime now = WallTime(utcSeconds, serverOffsetSeconds);
            DateTime next = now.Date.AddHours(5);
            int weekday = WeekDay(now);
            if (weekday != 1 || now.Hour >= 5)
                next = next.AddDays(8 - weekday);
            return (long)(next - now).TotalSeconds;
        }

        static string DateKey(DateTime d) => d.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);

        // 教學推演。日界取自設定 101，週界依每週任務倒數推得。
        // 兩個鍵分開比對。只用於判斷需重新載入哪些進度，並不直接發獎或清空存檔。
        public static (string Day, string Week) PeriodKeys(long utcSeconds, int serverOffsetSeconds)
        {
            DateTime adjusted = WallTime(utcSeconds, serverOffsetSeconds).AddSeconds(-18000);
            return (DateKey(adjusted), DateKey(adjusted.AddDays(1 - WeekDay(adjusted))));
        }
    }

    public static class ClockChecks
    {
        public static void Run(Action<string> log)
        {
            int count = 0;
            void Check(bool ok, string label)
            {
                if (!ok) throw new InvalidOperationException("Clock " + label);
                count++;
            }

            // 以人造時區偏移做驗證。此處沒有預設實際伺服器為任何區域。
            const int east = 8 * 3600;
            long monday = new DateTimeOffset(2026, 12, 14, 5, 0, 0, TimeSpan.FromHours(8)).ToUnixTimeSeconds();
            var sync = new MissionClock(monday - 1, east, 10.75f);
            Check(sync.GetServerSeconds(11.125f) == monday, "separate truncations");
            Check(sync.ServerWallTime(11.125f).Hour == 5, "server offset");
            bool rejected = false;
            try { sync.GetServerSeconds(0); } catch (ArgumentOutOfRangeException) { rejected = true; }
            Check(rejected, "old process clock");
            Check(MissionClock.SecondsUntilWeekReset(monday - 1, east) == 1, "one second left");
            Check(MissionClock.SecondsUntilWeekReset(monday, east) == 604800, "at boundary");
            Check(MissionClock.SecondsUntilWeekReset(monday - 1, east + 3600) == 601201, "other zone");
            var before = MissionClock.PeriodKeys(monday - 1, east);
            var after = MissionClock.PeriodKeys(monday, east);
            Check(before == ("2026-12-13", "2026-12-07"), "prior week");
            Check(after == ("2026-12-14", "2026-12-14"), "new week");
            Check(MissionClock.PeriodKeys(monday + 86400 - 1, east) == after, "before Tuesday");
            Check(MissionClock.PeriodKeys(monday + 86400, east) == ("2026-12-15", after.Week), "daily only");
            Check(MissionClock.PeriodKeys(monday + 86400 * 20, east) == ("2027-01-03", "2026-12-28"), "offline interval");
            for (int i = 0; i < 7; ++i)
                Check(MissionClock.SecondsUntilWeekReset(monday + 86400 * i, east) == (7 - i) * 86400, "week day " + i);
            log("Clock  " + count + " checks passed. Monday 04:59:59 -> 05:00:00, countdown 1 -> 604800.");
        }
    }
}
