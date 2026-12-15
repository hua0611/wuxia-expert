// Generated from Evidence/Presentation/Calls.tsv by Tools/reward_flags.py.
namespace SixFlows.State
{
    public static class Presentation
    {
        // M16686 slot 14. The other two presentation flags are true throughout this sample.
        public static bool? ShowExp(int method)
        {
            switch (method)
            {
                case 8841: // HandleDailyMissionActiveAward
                case 8856: // HandleChallengeMissionActiveAward
                case 8863: // DrawnWeekActiveAwardRes
                case 11880: // DrawQuickTourBootyRes
                case 11882: // DrawHangTourBootyRes
                    return true;
                case 3282: // GuildDungeonClaimProgressRewardRes
                case 3303: // AssociationSalaryReceiveRes
                case 3330: // GuildGainTaskPrizeRes
                case 3332: // GuildGainActivePrizeRes
                case 3351: // GuildDonatedRes
                case 3712: // ResSLGTaskReward
                case 3714: // ResSLGTaskActiveReward
                case 7636: // HandleReceiveReward
                case 7833: // UpdateFarmCollectData
                case 8136: // HomeGetCultvationIdleAwardRes
                case 8176: // ShowHomeFarmGetRewardUI
                case 8206: // HomeFishShopBuyRes
                case 8226: // HandleModTaskGetBootyRes
                case 8228: // ModTaskCompleteByCurrencyRes
                case 8843: // HandleDailyAllAward
                case 8845: // HandleDrawnAchieveAward
                case 8858: // HandleChallengeAllAward
                case 8861: // DrawnWeekMissionAllAwardRes
                case 10673: // SevenDaySignInGetBootyRes
                case 10675: // NoviceSevenDaySignInGetBootyRes
                case 11565: // TeamNightmareGetWaveAwardRes
                case 11591: // DrawnTeamActiveAwardRes
                case 11918: // TeQuanActAwardRes
                case 11958: // TreasureHandBookSignAwardRes
                case 52555: // AnimOverShowAward
                case 52983: // AnimOverShowAward
                case 55419: // <AnimOverShowAward>b__97_0
                    return false;
                default: return null;
            }
        }
        public static Feedback? Resolve(int method, bool error, int result)
        {
            bool? flag=ShowExp(method);
            return flag.HasValue ? InventoryMirror.AwardResult(error,result,flag.Value) : (Feedback?)null;
        }
    }
}
