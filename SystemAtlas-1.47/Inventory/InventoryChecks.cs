using System;
using System.Collections.Generic;
using System.Linq;

namespace Atlas147
{
    // 只重演接到的顯示狀態。所有輸入皆來自本機，沒有扣款或派獎功能。
    public static class InventoryChecks
    {
        public sealed class Bag
        {
            readonly Dictionary<uint,(uint Item, uint Count)> stacks = new();

            // M9453 / M7204。只處理同一 GID 對應同一 ItemID 的一般堆疊。
            // 回傳是否走新物品增加提示分支，略過額外分類及畫面事件。
            public bool Apply(uint gid, uint item, uint count, bool old)
            {
                bool known = stacks.TryGetValue(gid, out var before);
                if (count == 0)
                {
                    stacks.Remove(gid);
                    return false;
                }
                stacks[gid] = (item, count);
                return !old && (!known || before.Count < count);
            }

            // M9472 的逐堆疊 32 位元加總。
            public int Count(uint item) => stacks.Values.Where(x => x.Item == item)
                .Aggregate(0, (sum, stack) => unchecked(sum + (int)stack.Count));
        }

        // M8379 與 M7206 的 UseComposeNeedCnt 正數分支。
        public static uint Uses(uint count, uint need) =>
            need == 0 ? count : (uint)MathF.Floor((float)count / need);
        public static bool ComposeHint(uint count, uint need, int function) =>
            need > 0 && count >= need && (function == 2 || function == 4 || function == 8 || function == 37);

        // M30250。請求超過剩餘數，且仍有庫存時，維持舊值並顯示提示。
        public static int BuyNumber(int old, int requested, int left, int max)
        {
            if (requested <= 0) return left > 0 ? 1 : 0;
            if (requested > left) return left > 0 ? old : 0;
            return Math.Min(requested, max);
        }

        // M30240 L0030–L0039，只涵蓋 m_isShopNumBuy 分支。
        public static uint Price(int units, int scale, int price) => unchecked((uint)(units * scale * price));

        // M5647 使用 LastFreeTime + FreeRefreshInterval 的 32 位元和。
        public static bool Free(uint? last, uint? interval, long clock) =>
            last.HasValue && interval.HasValue && interval.Value != 0 &&
            clock >= unchecked(last.Value + interval.Value);

        // M46439 讀取數量選項後，在非負、正常範圍的輸入下計算待確認數額。
        // 不含最終資格、提示與貨幣不足分支。回傳 0 不足以證明可以抽取。
        public static uint DrawCost(int quantity, int tickets, bool multiple, float discount,
                                    int price, bool free)
        {
            if ((!multiple && free) || tickets >= quantity) return 0;
            float missing = tickets == 0 ? quantity * discount : quantity - tickets;
            return (uint)(missing * price);
        }

        // M8779、M8816、M8817、M8819。假設任務存在時有對應設定。
        public static bool Achievement(uint completed, byte claimed) => completed != 0 && claimed == 0;
        public static bool Send(uint? start) => !start.HasValue || start.Value == 0;
        public static bool Going(int clock, uint start, uint duration) =>
            start != 0 && (long)clock - start < duration;
        public static bool Ready(int clock, uint start, uint duration, byte claimed) =>
            claimed != 1 && start != 0 && (long)clock - start >= duration;

        // M8807 的完整狀態例。資料已按有效筆數裁切，每筆任務編號唯一。
        public static int Refreshable(int slots, int cap, params (uint Start, byte Claimed)[] jobs)
        {
            int available = jobs.Count(job => job.Start == 0 || job.Claimed == 1);
            return Math.Min(cap, slots - jobs.Length + available);
        }

        public static int Run()
        {
            int n = 0;
            void Expect(bool ok)
            {
                ++n;
                if (!ok) throw new InvalidOperationException("Inventory " + n);
            }
            var bag = new Bag();
            Expect(!bag.Apply(8,11102,29,true));
            Expect(bag.Apply(9,11102,1,false));
            Expect(bag.Count(11102)==30);
            Expect(!bag.Apply(9,11102,1,false) && bag.Count(11102)==30);
            Expect(bag.Apply(8,11102,31,false) && bag.Count(11102)==32);
            Expect(!bag.Apply(8,11102,15,false) && bag.Count(11102)==16);
            Expect(!bag.Apply(9,11102,0,false) && bag.Count(11102)==15);
            Expect(!bag.Apply(10,11102,0,false) && bag.Count(11102)==15);
            Expect(Uses(17,0)==17 && Uses(59,30)==1 && Uses(60,30)==2);
            Expect(!ComposeHint(29,30,2) && ComposeHint(30,30,2));
            Expect(ComposeHint(99,30,37) && !ComposeHint(99,30,3));
            Expect(BuyNumber(2,0,7,3)==1 && BuyNumber(2,4,0,3)==0);
            Expect(BuyNumber(2,8,7,3)==2 && BuyNumber(2,7,7,3)==3);
            Expect(Price(3,2,20)==120);
            Expect(!Free(null,120,120) && !Free(0,0,120));
            Expect(!Free(1,120,120) && Free(1,120,121));
            Expect(DrawCost(10,0,true,1,100,false)==1000);
            Expect(DrawCost(10,4,true,1,100,false)==600);
            Expect(DrawCost(1,0,false,1,100,true)==0);
            Expect(DrawCost(10,0,true,.75f,100,true)==750);
            Expect(DrawCost(10,3,true,.75f,100,true)==700);
            Expect(!Achievement(0,0) && Achievement(1,0) && !Achievement(1,1));
            Expect(Send(null) && Send(0) && !Send(1));
            Expect(Going(109,100,10) && !Ready(109,100,10,0));
            Expect(!Going(110,100,10) && Ready(110,100,10,0));
            Expect(!Ready(111,100,10,1) && !Ready(111,0,10,0));
            Expect(Refreshable(10,10,(0,0),(50,0),(10,1))==9);
            Expect(Refreshable(10,5,(0,0),(50,0),(10,1))==5);
            return n;
        }
    }
}
