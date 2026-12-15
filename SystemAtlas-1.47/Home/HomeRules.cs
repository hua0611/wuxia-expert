using System;

namespace Atlas147
{
    // 教學推演。方法編號對應 1.47。呼叫端負責提供已載入的狀態、設定與伺服器時間。
    public static class HomeRules
    {
        // M7787 + M7800。只在 HaveAward 非零時比較時間。
        public static int IdleAnchor(int syncSecond, uint cumulative)
            => unchecked(syncSecond - (int)cumulative);

        public static bool IdleClaimable(byte haveAward, int serverSecond, int anchor, int minSeconds = 10800)
            => haveAward != 0 && unchecked(serverSecond - anchor) >= minSeconds;

        // M8118。這一條快速種植分支合計貨幣 44 到 46，不讀 47。
        public static bool HasQuickSeed(uint seed44, uint seed45, uint seed46)
            => unchecked(seed44 + seed45 + seed46) != 0;

        // M39258 限定 1 至 9 的地塊，缺少該地塊的資料時跳過。
        public static bool QuickCollectCandidate(int plot, byte? status)
            => plot >= 1 && plot <= 9 && status == 4;

        // M7841、M7842。基礎 20 取自本版 FarmConstantConfig 第 19 號。
        public static int HelpLeft(int extraByLevel, int extraByAttribute, int used)
            => Math.Max(0,unchecked(20 + extraByLevel + extraByAttribute - used));

        // M24944。只檢查貨幣 50 的存量。
        public static bool BlessFunds(uint owned, int cost) => (long)owned >= cost;

        // M39948、M39978、M39979。其他 UI 狀態由外部處理。
        public static bool PassManualCastChecks(bool auto, bool connected, bool rodLoaded, uint? bait)
            => !auto && connected && rodLoaded && bait.GetValueOrDefault() != 0;

        public static bool IsAutoFish(int state) => state == 5 || state == 8; // M7982
        public static bool IsAutoFishEnd(int state) => state == 6; // M7983

        // M8819 的局部判斷，不包含入口開放與英雄資格。
        public static bool CanSend(uint? start) => start.GetValueOrDefault() == 0;
        // M8816 使用本機設定查詢結果。未知時保持不可領。
        public static bool DispatchClaimable(int now, uint? start, uint? required, byte received)
            => start.GetValueOrDefault() > 0 && received != 1 && required.HasValue
                && (long)now - start.GetValueOrDefault() >= required.Value;
        // M42522 只涵蓋品質和星級檢查，另有屬性與位置檢查。
        public static bool HeroMatches(uint quality, uint stars, ushort minQuality, ushort minStars)
            => quality >= minQuality && stars >= minStars;

        // M19240 與 M10947 分屬兩個管理器。
        public static bool MiniGameUnlocked(int level, int maxLevel)
            => level < 2 || maxLevel >= unchecked(level - 1);
        public static bool SmallGamePrize(bool passed, bool claimed) => passed && !claimed;
    }

    public static class HomeChecks
    {
        public static int Run()
        {
            int n = 0;
            void Check(bool ok)
            {
                if (!ok) throw new InvalidOperationException($"Home check {n+1}");
                n++;
            }
            int anchor = HomeRules.IdleAnchor(20000,10799);
            Check(anchor == 9201);
            Check(!HomeRules.IdleClaimable(1,20000,anchor));
            Check(HomeRules.IdleClaimable(1,20001,anchor));
            Check(!HomeRules.IdleClaimable(0,20002,anchor));
            Check(!HomeRules.HasQuickSeed(0,0,0));
            Check(HomeRules.HasQuickSeed(0,0,1));
            Check(HomeRules.QuickCollectCandidate(1,4));
            Check(HomeRules.QuickCollectCandidate(9,4));
            Check(!HomeRules.QuickCollectCandidate(10,4));
            Check(!HomeRules.QuickCollectCandidate(1,null));
            Check(!HomeRules.QuickCollectCandidate(1,3));
            Check(HomeRules.HelpLeft(10,2,4)==28);
            Check(HomeRules.HelpLeft(0,0,21)==0);
            Check(HomeRules.BlessFunds(100,100));
            Check(!HomeRules.BlessFunds(99,100));
            Check(HomeRules.PassManualCastChecks(false,true,true,1));
            Check(!HomeRules.PassManualCastChecks(true,true,true,1));
            Check(!HomeRules.PassManualCastChecks(false,true,true,0));
            Check(!HomeRules.PassManualCastChecks(false,true,true,null));
            Check(!HomeRules.PassManualCastChecks(false,false,true,1));
            Check(!HomeRules.PassManualCastChecks(false,true,false,1));
            Check(HomeRules.IsAutoFish(5) && HomeRules.IsAutoFish(8));
            Check(!HomeRules.IsAutoFish(6) && HomeRules.IsAutoFishEnd(6));
            Check(!HomeRules.IsAutoFishEnd(7));
            Check(HomeRules.CanSend(null) && HomeRules.CanSend(0));
            Check(!HomeRules.CanSend(100));
            Check(!HomeRules.DispatchClaimable(159,100,60,0));
            Check(HomeRules.DispatchClaimable(160,100,60,0));
            Check(!HomeRules.DispatchClaimable(160,100,60,1));
            Check(!HomeRules.DispatchClaimable(160,0,60,0));
            Check(!HomeRules.DispatchClaimable(160,null,60,0));
            Check(!HomeRules.DispatchClaimable(160,100,null,0));
            Check(HomeRules.HeroMatches(3,2,3,2));
            Check(!HomeRules.HeroMatches(3,1,3,2));
            Check(!HomeRules.HeroMatches(2,2,3,2));
            Check(HomeRules.MiniGameUnlocked(1,0));
            Check(HomeRules.MiniGameUnlocked(3,2));
            Check(!HomeRules.MiniGameUnlocked(3,1));
            Check(!HomeRules.SmallGamePrize(false,false));
            Check(HomeRules.SmallGamePrize(true,false));
            Check(!HomeRules.SmallGamePrize(true,true));
            return n;
        }
    }
}
