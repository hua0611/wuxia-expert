using System;
using System.Collections.Generic;
using System.Linq;

namespace Atlas147
{
    // 推演單次介面分支。已取得的材料數與角色狀態由呼叫者提供。
    public static class GrowthRules
    {
        public readonly record struct Cost(int Id, uint Required, int Held);
        public readonly record struct Candidate(uint Library, uint FirstPre, uint Bind);

        // M49960。每一筆有效的貨幣需求都要符合。
        public static bool PartnerLevel(bool tempFull, bool full, params Cost[] costs) =>
            !tempFull && !full && costs.All(c => c.Id < 1 || (long)c.Held >= c.Required);

        // M49977。找到任一筆滿足的非空材料時就會跳往 L0072。
        public static bool PartnerQuality(bool active, bool full, params Cost[] costs) =>
            active && !full && costs.Any(c => c.Id != 0 && c.Required != 0 && (long)c.Held >= c.Required);

        // M25506。外部已按星級取得上限，並嘗試讀取等級加一的設定。
        public static bool SacredLevel(bool hasEntry, uint level, uint? cap, bool hasNext, Cost item, Cost money) =>
            hasEntry && cap.HasValue && level < cap.Value && hasNext &&
            (item.Id == 0 || (long)item.Held >= item.Required) &&
            (money.Id == 0 || (long)money.Held >= money.Required);

        // M8097。僅重現提示判斷。M39139 先呼叫操作，才執行這項檢查。
        public static bool FarmHint(bool active, bool full, int primary, int alternative) =>
            active && !full && (primary > 0 || alternative > 0);

        // M5925。只判斷收到回覆後是否顯示「淬煉失敗」。
        public static bool RefineFailed(bool hasError, int ret, int before, int after) =>
            !hasError && ret == 0 && before == after;

        // M4957、M4955、M4968、M28287。只示範前置群組不為零的功法百鑒查詢。
        public static uint? FirstBook(uint group, params Candidate[] config)
        {
            if (group == 0) return null;
            return config.Where(c => c.Library == 1 && c.FirstPre == group)
                .Select(c => (uint?)c.Bind).Min();
        }
    }

    public static class GrowthChecks
    {
        public static int Run()
        {
            int n = 0;
            void Check(bool ok)
            {
                if (!ok) throw new InvalidOperationException("Growth check " + (n+1));
                n++;
            }
            var coin = new GrowthRules.Cost(2,300000,300000);
            var beast = new GrowthRules.Cost(60,5000,5000);
            Check(GrowthRules.PartnerLevel(false,false,coin,beast));
            Check(!GrowthRules.PartnerLevel(true,false,coin,beast));
            Check(!GrowthRules.PartnerLevel(false,true,coin,beast));
            Check(!GrowthRules.PartnerLevel(false,false,coin,beast with { Held=4999 }));
            Check(!GrowthRules.PartnerLevel(false,false,coin with { Held=299999 },beast));
            var a = new GrowthRules.Cost(30011,50,49);
            var b = new GrowthRules.Cost(30112,50,50);
            Check(GrowthRules.PartnerQuality(true,false,a,b));
            Check(GrowthRules.PartnerQuality(true,false,b,a));
            Check(!GrowthRules.PartnerQuality(true,false,a,b with { Held=1 }));
            Check(!GrowthRules.PartnerQuality(true,false,a,default));
            Check(!GrowthRules.PartnerQuality(true,false,b with { Required=0 }));
            Check(!GrowthRules.PartnerQuality(false,false,b));
            Check(!GrowthRules.PartnerQuality(true,true,b));
            var mat = new GrowthRules.Cost(180001,20,20);
            var gold = new GrowthRules.Cost(2,2000000,2000000);
            Check(GrowthRules.SacredLevel(true,0,10,true,mat,gold));
            Check(!GrowthRules.SacredLevel(false,0,10,true,mat,gold));
            Check(!GrowthRules.SacredLevel(true,10,10,true,mat,gold));
            Check(!GrowthRules.SacredLevel(true,9,null,true,mat,gold));
            Check(!GrowthRules.SacredLevel(true,9,10,false,mat,gold));
            Check(!GrowthRules.SacredLevel(true,0,10,true,mat with { Held=19 },gold));
            Check(!GrowthRules.SacredLevel(true,0,10,true,mat,gold with { Held=1999999 }));
            Check(GrowthRules.FarmHint(true,false,0,1));
            Check(!GrowthRules.FarmHint(true,true,1,1));
            Check(!GrowthRules.FarmHint(true,false,0,0));
            Check(!GrowthRules.FarmHint(false,false,1,1));
            Check(GrowthRules.RefineFailed(false,0,11,11));
            Check(!GrowthRules.RefineFailed(false,1,11,11));
            Check(!GrowthRules.RefineFailed(true,0,11,11));
            Check(!GrowthRules.RefineFailed(false,0,11,12));
            GrowthRules.Candidate[] config = { new(1,111,13012), new(2,111,11001),
                new(1,111,13011), new(1,121,13111) };
            Check(GrowthRules.FirstBook(111,config)==13011);
            Check(GrowthRules.FirstBook(121,config)==13111);
            Check(GrowthRules.FirstBook(999,config)==null);
            return n;
        }
    }
}
