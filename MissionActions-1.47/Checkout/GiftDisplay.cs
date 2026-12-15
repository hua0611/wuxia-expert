using System;
using System.Collections.Generic;

namespace Actions147
{
    // 教學用顯示模型。沒有建立訂單、改變儲值狀態或認列任務的功能。
    public static class GiftDisplay
    {
        public enum Category { Free, Paid, Currency, Unknown }
        public readonly record struct History(int GoodID, int BuyNum, int TodayBuyNum);
        public readonly record struct Flags(bool HasRecord, bool FirstBuy);

        // M12032 對途徑的第二個參數進行檢查。外部傳入當下功能和活動清單。
        public static int? GiftTab(int arg, ISet<int> functions, ISet<int> activities)
        {
            var (func,act) = arg switch { 1 => (357,8), 2 => (371,41), 3 => (372,42), _ => (0,0) };
            return func != 0 && functions.Contains(func) && activities.Contains(act) ? arg : null;
        }

        // M31598 將收到的 GoodType 存至卡片，M31587 依卡片類別分流。
        public static Category Classify(int value) => value switch
        {
            0 => Category.Free, 1 => Category.Paid, 2 => Category.Currency, _ => Category.Unknown
        };

        // M10745–10747。只處理已載入、已按 DataNum 裁切的快照與正整數商品 ID。
        // M10745 回傳第一筆命中。M10746 讀 BuyNum，M10747 只比對 GoodID。
        public static Flags Show(int goodID, IReadOnlyList<History> data)
        {
            if (goodID <= 0) throw new ArgumentOutOfRangeException(nameof(goodID));
            foreach (var row in data)
                if (row.GoodID == goodID) return new Flags(true, row.BuyNum == 0);
            return new Flags(false,true);
        }
    }

    public static class CheckoutChecks
    {
        public static int Run()
        {
            int n=0;
            void Test(bool ok)
            {
                if (!ok) throw new InvalidOperationException($"Checkout check {n+1} failed");
                n++;
            }
            var f=new HashSet<int>{357,371,372};
            var a=new HashSet<int>{8,41,42};
            Test(GiftDisplay.GiftTab(1,f,a)==1);
            Test(GiftDisplay.GiftTab(2,f,a)==2);
            Test(GiftDisplay.GiftTab(3,f,a)==3);
            Test(GiftDisplay.GiftTab(4,f,a)==null);
            f.Remove(357);
            Test(GiftDisplay.GiftTab(1,f,a)==null);
            f.Add(357); a.Remove(8);
            Test(GiftDisplay.GiftTab(1,f,a)==null);
            Test(GiftDisplay.GiftTab(2,f,a)==2);
            Test(GiftDisplay.Classify(0)==GiftDisplay.Category.Free);
            Test(GiftDisplay.Classify(1)==GiftDisplay.Category.Paid);
            Test(GiftDisplay.Classify(2)==GiftDisplay.Category.Currency);
            Test(GiftDisplay.Classify(3)==GiftDisplay.Category.Unknown);
            var data=new GiftDisplay.History[]{new(7,0,0),new(8,1,0),new(7,3,1)};
            Test(GiftDisplay.Show(6,data)==new GiftDisplay.Flags(false,true));
            Test(GiftDisplay.Show(7,data)==new GiftDisplay.Flags(true,true));
            Test(GiftDisplay.Show(8,data)==new GiftDisplay.Flags(true,false));
            Test(GiftDisplay.Show(8,Array.Empty<GiftDisplay.History>())==new GiftDisplay.Flags(false,true));
            return n;
        }
    }
}
