using System;
using System.Collections.Generic;
using System.Linq;

namespace Atlas147
{
    // 以已載入資料模擬局部判斷。沒有帳號、請求、領取或實際刪除郵件的動作。
    public static class CommunityRules
    {
        // M3068、M3069、M3071。免費檔數和每日次數上限可有不同數值。
        public static int FreeLeft(IEnumerable<int> ladder, int used) =>
            Math.Max(0, ladder.Count(v => v < 1) - used);
        public static int DonationLimit(int baseCount, bool hasPrivilege28, int extra) =>
            baseCount + (hasPrivilege28 ? extra : 0);

        // M3085 只有旗標恰為 1 才跳過。M3087 的領取集合使用 ActiveDegreeID。
        public static bool GuildTask(int? progress, int target, byte haveDrawn) =>
            progress.HasValue && haveDrawn != 1 && progress.Value >= target;
        public static bool GuildBox(int active, int threshold, uint id, IEnumerable<uint> taken) =>
            active >= threshold && !taken.Contains(id);
        public static bool CanEnterWar(bool function109, int stage) => function109 && stage > 0;
        public static bool SlotsMatch(int heroes, int unlockedHeroes, int skills, int unlockedSkills) =>
            heroes == unlockedHeroes && skills == unlockedSkills; // M3774
        public static bool Dungeon(bool event358, bool function952, bool function713,
                                   bool isMember, uint actID) =>
            event358 && function952 && function713 && isMember && actID != 0; // M3229

        // M8422、M8436。已讀不保證可被清理，未領附件或尚未輸入的連結仍會擋下。
        public static int Unread(IEnumerable<uint> readTimes) => readTimes.Count(t => t == 0);
        public static bool CleanupBranch(uint readTime, byte hasAttach, byte fetched, uint link, uint input) =>
            readTime != 0 && (hasAttach != 1 || fetched != 0) && (link != 1 || input != 0);

        // M10039、M10041、M10042。保留原位元篩選的邊界。
        static bool InMask(int rank, int start, int lastOffset, int mask)
        {
            uint offset = unchecked((uint)(rank - start));
            return offset <= lastOffset && ((1 << (int)offset) & mask) != 0;
        }
        public static bool GuildBoard(int id) => InMask(id,401,8,0x153) || id is 233 or 451 or 457;
        public static bool ZoneOnly(int id) => InMask(id,451,5,0x23) || id is 457 or 460;
        public static bool LocalOnly(int id) => id == 458;

        // M11508、M11512、M11514、M11525。null 表示這次沒有寫入提醒。
        public static bool CanUrge(int now, int last, int interval) =>
            last == 0 || unchecked(now - last) > interval;
        public static bool TwoReady(params byte[] ready) =>
            ready.Length == 2 && ready.All(x => x != 0);
        public static bool? TeamInvite(bool open, bool flagAt28, int count) =>
            open ? flagAt28 && count > 0 : null;
        public static bool Inviter(uint completed, byte drawn) => completed != 0 && drawn == 0;
        public static bool Invitee(uint? goal, uint? progress, uint awardTime, bool isBound) =>
            goal.HasValue && progress.HasValue && progress.Value >= goal.Value && awardTime == 0 && isBound;
    }

    public static class CommunityChecks
    {
        public static int Run()
        {
            int n=0;
            void Check(bool ok) {
                if (!ok) throw new InvalidOperationException($"Community #{n+1}");
                n++;
            }
            int[] price = {0,0,20,20,20,20};
            Check(CommunityRules.FreeLeft(price,0) == 2);
            Check(CommunityRules.FreeLeft(price,3) == 0);
            Check(CommunityRules.DonationLimit(1,false,2) == 1);
            Check(CommunityRules.DonationLimit(1,true,2) == 3);
            Check(!CommunityRules.GuildTask(null,2,0));
            Check(!CommunityRules.GuildTask(1,2,0));
            Check(CommunityRules.GuildTask(2,2,0));
            Check(!CommunityRules.GuildTask(3,2,1));
            Check(CommunityRules.GuildTask(2,2,2));
            Check(CommunityRules.GuildBox(100,100,1,new uint[]{100}));
            Check(!CommunityRules.GuildBox(100,100,1,new uint[]{1}));
            Check(!CommunityRules.CanEnterWar(false,3));
            Check(!CommunityRules.CanEnterWar(true,0));
            Check(CommunityRules.CanEnterWar(true,1));
            Check(CommunityRules.SlotsMatch(3,3,1,1));
            Check(!CommunityRules.SlotsMatch(3,3,2,1));
            Check(CommunityRules.Dungeon(true,true,true,true,17));
            Check(!CommunityRules.Dungeon(true,true,true,true,0));
            Check(!CommunityRules.Dungeon(true,true,true,false,17));
            Check(CommunityRules.Unread(new uint[]{0,5,0}) == 2);
            Check(!CommunityRules.CleanupBranch(0,0,0,0,0));
            Check(!CommunityRules.CleanupBranch(1,1,0,0,0));
            Check(!CommunityRules.CleanupBranch(1,1,1,1,0));
            Check(CommunityRules.CleanupBranch(1,1,1,1,1));
            Check(CommunityRules.CleanupBranch(1,0,0,0,0));
            var range=Enumerable.Range(0,501);
            Check(range.Where(CommunityRules.GuildBoard).SequenceEqual(new[]{233,401,402,405,407,409,451,457}));
            Check(range.Where(CommunityRules.ZoneOnly).SequenceEqual(new[]{451,452,456,457,460}));
            Check(range.Where(CommunityRules.LocalOnly).SequenceEqual(new[]{458}));
            Check(CommunityRules.CanUrge(1,0,5));
            Check(!CommunityRules.CanUrge(105,100,5));
            Check(CommunityRules.CanUrge(106,100,5));
            Check(!CommunityRules.TwoReady(1));
            Check(!CommunityRules.TwoReady(1,0));
            Check(CommunityRules.TwoReady(1,1));
            Check(CommunityRules.TeamInvite(false,true,1)==null);
            Check(CommunityRules.TeamInvite(true,false,1)==false);
            Check(CommunityRules.TeamInvite(true,true,1)==true);
            Check(CommunityRules.Inviter(1,0) && !CommunityRules.Inviter(0,0));
            Check(!CommunityRules.Invitee(null,2,0,true) && !CommunityRules.Invitee(2,2,0,false));
            Check(CommunityRules.Invitee(2,2,0,true) && !CommunityRules.Invitee(2,2,1,true));
            return n;
        }
    }
}
