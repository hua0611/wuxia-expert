using System;
using System.Collections.Generic;

namespace Actions147
{
    // 這些是畫面、材料檢查與費用提示的離線示範。輸入由呼叫者提供。
    public static class BookRules
    {
        public record struct Cost(int Item, int Count);
        public record struct Lot(int Count, float Discount);

        // M34677、M34700。0 表示不需要上限提示。
        public static bool CanShowStudy(bool hasData, byte active) => hasData && active != 0;
        public static int LevelHint(int stars, int? nextNeedStar) =>
            !nextNeedStar.HasValue ? 21042976 : stars < nextNeedStar.Value ? 21042977 : 0;

        // M34690 按鈕邏輯。ID 為 0 的格子看已選數，與 M6817 紅點檢查全部碎片不同。
        public static bool HasMaterials(byte active, int money, int currency, int expense,
            IReadOnlyDictionary<int,int> bag, int selected, params Cost[] costs)
        {
            if (active != 1) return false;
            foreach (Cost cost in costs)
            {
                int available = cost.Item == 0 ? selected :
                    (bag.TryGetValue(cost.Item, out int amount) ? amount : 0);
                if (available < cost.Count) return false;
            }
            return currency == 0 || money >= expense;
        }

        // M5647。時間比較值由呼叫者傳入，保留原本的 32 位加法。
        public static bool Free(bool hasPool, uint interval, uint last, long now) =>
            hasPool && interval != 0 && now >= unchecked(last + interval);

        // M46439 L0123–L0186。此處只算有道具又可補差價的池，無法代表實際扣款。
        // 百抽時，數量取第三檔，折扣仍取第二檔。
        public static (int Count, int ShortfallValue) Quote(
            Lot[] table, bool multi, bool hundred, int held, int unit, bool free)
        {
            int n = table[multi ? (hundred ? 2 : 1) : 0].Count;
            if (n <= 0 || unit <= 0 || held < 0) throw new ArgumentOutOfRangeException();
            if (!multi && free || held >= n) return (n, 0);
            float missing = held == 0 ? n * table[multi ? 1 : 0].Discount : n - held;
            return (n, (int)(missing * unit));
        }
    }

    public static class BooksChecks
    {
        public static int Run()
        {
            int n = 0;
            void Check(bool ok)
            {
                if (!ok) throw new InvalidOperationException("Books " + (n+1));
                n++;
            }
            Check(!BookRules.CanShowStudy(false, 1));
            Check(!BookRules.CanShowStudy(true, 0));
            Check(BookRules.CanShowStudy(true, 1));
            Check(BookRules.LevelHint(1, null) == 21042976);
            Check(BookRules.LevelHint(1, 2) == 21042977);
            Check(BookRules.LevelHint(2, 2) == 0);
            var bag = new Dictionary<int,int> { [24001]=4 };
            var pen = new BookRules.Cost(24001,4);
            Check(BookRules.HasMaterials(1,30000,2,30000,bag,0,pen));
            Check(!BookRules.HasMaterials(0,30000,2,30000,bag,0,pen));
            Check(!BookRules.HasMaterials(1,29999,2,30000,bag,0,pen));
            Check(!BookRules.HasMaterials(1,30000,2,30000,bag,0,new BookRules.Cost(24001,5)));
            var any = new BookRules.Cost(0,5);
            Check(!BookRules.HasMaterials(1,563000,2,563000,bag,4,any));
            Check(BookRules.HasMaterials(1,563000,2,563000,bag,5,any));
            Check(!BookRules.Free(true,0,100,1000));
            Check(!BookRules.Free(true,10,100,109));
            Check(BookRules.Free(true,10,100,110));
            BookRules.Lot[] pool = { new(1,1), new(10,1), new(100,1) };
            Check(BookRules.Quote(pool,false,false,0,350,false) == (1,350));
            Check(BookRules.Quote(pool,true,false,3,350,false) == (10,2450));
            Check(BookRules.Quote(pool,true,false,10,350,false) == (10,0));
            Check(BookRules.Quote(pool,true,true,0,350,false) == (100,35000));
            // 合成折扣，藉此區分單抽、多抽與百抽的欄位。
            pool[1] = new(10,0.5f);
            Check(BookRules.Quote(pool,true,true,0,350,false) == (100,17500));
            Check(BookRules.Quote(pool,true,false,1,350,false) == (10,3150));
            Check(BookRules.Quote(pool,false,false,0,350,true) == (1,0));
            return n;
        }
    }
}
