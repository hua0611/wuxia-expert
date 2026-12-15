using System;
using System.Collections.Generic;

namespace Actions147
{
    // 只預測本機顯示。已經取得有效的輸入與狀態，無任何網路操作。
    public static class SocialRules
    {
        // M29596 L0031–0035 與 M29438 L0063–0071。measured 是未解析函式的回傳值。
        public static int SelectChannel(int requested) => requested == 0 ? 4 : requested;
        public enum Input { Empty, TooLong, AcceptedLocally }
        public static Input Inspect(int length, int measured) =>
            length < 1 ? Input.Empty : measured >= 512 ? Input.TooLong : Input.AcceptedLocally;

        // M2324、M2335 和 M2333。只模擬世界倒數顯示，預設讀值來自 chat.tsv 第 20 號。
        public static int OnReply(int previous, int currentChannel, bool error, int ret, int interval = 5) =>
            !error && ret == 0 && currentChannel == 4 && interval > 0 ? interval : previous;
        public static int Tick(int remaining) => remaining > 0 ? remaining - 1 : 0;
        public static bool ShowSendEnabled(int shownSeconds) => shownSeconds <= 0;

        // M7093 只算單人未滿額的筆數，與今日總次數分開。M35517 只在正值時走一鍵分支。
        public static int Candidates(IEnumerable<ushort> sent, uint perFriend = 1)
        {
            int count = 0;
            foreach (ushort n in sent) if (n < perFriend) count++;
            return count;
        }

        // M35542 單人贈送按鈕。回傳亮色圖示、文字 ID、已贈圖層是否顯示。
        public static (bool Bright, int Text, bool Overlay) Gift(uint daily, ushort sent,
                                                               uint dailyCap = 20, uint perFriend = 1)
        {
            if (daily == dailyCap) return (false, 21042844, false);
            return sent < perFriend ? (true, 21042844, false) : (false, 21042845, true);
        }

        // M7141 的成功提示不更新好友資料或任務進度。
        public static int? SuccessHint(bool error, int result) =>
            !error && result == 0 ? 20190029 : null;
    }

    public static class SocialChecks
    {
        public static int Run()
        {
            int n = 0;
            void Test(bool condition, string name)
            {
                if (!condition) throw new InvalidOperationException(name);
                n++;
            }
            Test(SocialRules.SelectChannel(0) == 4, "implicit local world");
            Test(SocialRules.SelectChannel(2) == 2, "explicit world");
            Test(SocialRules.Inspect(0, 0) == SocialRules.Input.Empty, "empty");
            Test(SocialRules.Inspect(1, 511) == SocialRules.Input.AcceptedLocally, "below limit");
            Test(SocialRules.Inspect(1, 512) == SocialRules.Input.TooLong, "limit");
            Test(SocialRules.OnReply(0, 2, false, 0) == 0, "channel 2");
            Test(SocialRules.OnReply(0, 4, true, 0) == 0, "error");
            Test(SocialRules.OnReply(2, 4, false, 1) == 2, "unsuccessful");
            int left = SocialRules.OnReply(0, 4, false, 0);
            Test(left == 5 && !SocialRules.ShowSendEnabled(left), "timer starts");
            for (int i = 0; i < 5; i++) left = SocialRules.Tick(left);
            Test(left == 0 && SocialRules.ShowSendEnabled(left), "timer ends");
            Test(SocialRules.Candidates(new ushort[]{0, 1, 2, 0}) == 2, "two candidates");
            Test(SocialRules.Candidates(new ushort[]{1, 1}) == 0, "no candidate");
            Test(SocialRules.Gift(19, 0) == (true, 21042844, false), "bright");
            Test(SocialRules.Gift(19, 1) == (false, 21042845, true), "already given");
            Test(SocialRules.Gift(20, 0) == (false, 21042844, false), "at daily total");
            Test(SocialRules.Gift(20, 1) == (false, 21042844, false), "daily branch first");
            Test(SocialRules.SuccessHint(false, 0) == 20190029, "success prompt");
            Test(SocialRules.SuccessHint(false, 1) == null && SocialRules.SuccessHint(true, 0) == null, "no success");
            return n;
        }
    }
}
