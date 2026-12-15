using System;
using System.Collections.Generic;

namespace Actions147
{
    // 本機介面邏輯推演。假設角色已載入。所有次數、特權與餘額都由外部傳入。
    public static class TravelRules
    {
        public enum Choice { NoTourLeft, QuickTour, OfferStamina, NoPurchaseLeft }

        // M9477 L0033–0049。保留輸入順序，找最後一個比解鎖關卡小的 ID。
        public static uint PreviousLevel(IReadOnlyList<uint> orderedLevels, int unlocked)
        {
            for (int j = orderedLevels.Count-1; j >= 0; --j)
                if (orderedLevels[j] < (long)unlocked) return orderedLevels[j];
            return 0;
        }

        // M49163 的 234 號參數基數為 3。傳入的 privilege9 是加成值。
        public static int ToursLeft(int privilege9, int used, int extra)
            => unchecked(3 + privilege9 - used + extra);

        // M49151 呼叫 M12326，這版正常返回值固定為 0。介面槽 0 的實際畫面屬推定。
        public static Choice ClickTour(int toursLeft, uint stamina, int levelCost, int buys)
        {
            if (toursLeft <= 0) return Choice.NoTourLeft;
            if (stamina >= (long)levelCost) return Choice.QuickTour;
            return unchecked(3 - buys) < 1 ? Choice.NoPurchaseLeft : Choice.OfferStamina;
        }

        // M49580 的特權類別 5 和遊歷不足分支的 VIP 加成分開讀取。
        public static int PurchasePageRemaining(int privilege5, int buys) => unchecked(3 + privilege5 - buys);

        // M5222、M30392。假設等級表查詢成功。原畫面未對逾時的負數作截斷。
        public static int RecoverySeconds(uint stamina, uint baseMax, uint privilege6, uint last, int now)
            => stamina >= unchecked(baseMax + privilege6) ? -1 : unchecked((int)last + 1200 - now);
    }

    public static class TravelChecks
    {
        public static int Run()
        {
            int n = 0;
            void Check(bool test)
            {
                if (!test) throw new InvalidOperationException("Travel check " + (n + 1));
                n++;
            }
            uint[] levels = { 100101, 100201, 100301 };
            Check(TravelRules.PreviousLevel(levels,100301) == 100201);
            Check(TravelRules.PreviousLevel(levels,100101) == 0);
            Check(TravelRules.PreviousLevel(Array.Empty<uint>(),100101) == 0);
            Check(TravelRules.PreviousLevel(new uint[]{99,51},100) == 51);
            Check(TravelRules.ToursLeft(0,0,0) == 3);
            Check(TravelRules.ToursLeft(1,4,1) == 1);
            Check(TravelRules.ToursLeft(0,4,0) == -1);
            Check(TravelRules.ClickTour(0,30,15,0) == TravelRules.Choice.NoTourLeft);
            Check(TravelRules.ClickTour(1,15,15,3) == TravelRules.Choice.QuickTour);
            Check(TravelRules.ClickTour(1,14,15,2) == TravelRules.Choice.OfferStamina);
            Check(TravelRules.ClickTour(1,14,15,3) == TravelRules.Choice.NoPurchaseLeft);
            Check(TravelRules.ClickTour(1,15,15,4) == TravelRules.Choice.QuickTour);
            Check(TravelRules.PurchasePageRemaining(0,3) == 0);
            Check(TravelRules.PurchasePageRemaining(1,3) == 1);
            Check(TravelRules.RecoverySeconds(30,30,0,100,105) == -1);
            Check(TravelRules.RecoverySeconds(30,30,1,100,105) == 1195);
            Check(TravelRules.RecoverySeconds(29,30,0,100,1300) == 0);
            Check(TravelRules.RecoverySeconds(29,30,0,100,1302) == -2);
            return n;
        }
    }
}
