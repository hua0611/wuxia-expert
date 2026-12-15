using System;

namespace Actions147
{
    // M14047 與 M14069 以相同邏輯讀取各自的目前日號和領取紀錄。
    public static class Carnival
    {
        public readonly record struct State(uint GiftID, byte HaveDrawn, uint CompleteTime);
        public readonly record struct Gift(int Items, int Price, int Limit, uint Bought, int ShopType);

        // 只重播有效輸入。子設定或禮包清單缺失的外部錯誤分支未還原。
        public static bool Red(int? days, uint groupDay, State? state, Gift? gift)
        {
            if (!days.HasValue) return false;
            if (state is State s && s.GiftID == 0)
            {
                if (s.HaveDrawn != 0) return false;
                if (s.CompleteTime != 0 && days.Value <= groupDay) return true;
            }
            return gift is Gift g && g.Items > 0 && g.Price == 0 && g.Bought < g.Limit
                && days.Value <= groupDay && g.ShopType == 0;
        }

        // M14050、M14072。結束秒和超過結束秒都回傳 0。
        public static uint SecondsLeft(uint end, int now) =>
            now > end ? 0u : unchecked(end - (uint)now);
    }

    public static class TimedChecks
    {
        public static int Run()
        {
            int n = 0;
            void Check(bool ok) { if (!ok) throw new InvalidOperationException("Carnival " + n); n++; }
            var done = new Carnival.State(0, 0, 9);
            var free = new Carnival.Gift(1, 0, 1, 0, 0);
            Check(!Carnival.Red(null, 1, done, free));
            Check(!Carnival.Red(2, 1, done, free));
            Check(Carnival.Red(1, 1, done, null));
            Check(!Carnival.Red(1, 1, done with { HaveDrawn = 1 }, free));
            Check(Carnival.Red(1, 1, done with { CompleteTime = 0 }, free));
            Check(!Carnival.Red(1, 1, done with { GiftID = 4 }, null));
            Check(Carnival.Red(1, 2, null, free));
            Check(!Carnival.Red(1, 2, null, free with { Items = 0 }));
            Check(!Carnival.Red(1, 2, null, free with { Price = 1 }));
            Check(!Carnival.Red(1, 2, null, free with { ShopType = 1 }));
            Check(!Carnival.Red(1, 2, null, free with { Bought = 1 }));
            Check(Carnival.SecondsLeft(200, 199) == 1);
            Check(Carnival.SecondsLeft(200, 200) == 0);
            Check(Carnival.SecondsLeft(200, 201) == 0);
            return n;
        }
    }
}
