using System;
using System.Collections.Generic;

namespace Actions147
{
    // 離線教學用。只比較已收到的值，沒有扣券或異動任務的功能。
    public static class ArenaRules
    {
        public enum Entry { WaitForData, NeedTicket, Closed, InvalidLineup, Ready }

        // M9863。假定玩家已在本服對手清單。lineupOK 由呼叫者傳入 M9865 的判斷。
        public static Entry Check(uint? today, int tickets, int? status, bool lineupOK)
        {
            if (!today.HasValue) return Entry.WaitForData;
            if (today.Value >= 5 && tickets <= 0) return Entry.NeedTicket;
            if (!status.HasValue) return Entry.WaitForData; // 教學程式略過缺少狀態的異常路徑
            if (status.Value != 1) return Entry.Closed;
            return lineupOK ? Entry.Ready : Entry.InvalidLineup;
        }

        // M9857。紅點只檢查剩餘免費次數等條件。
        public static bool Red(bool functionOpen, uint? today, int? status) =>
            functionOpen && today.HasValue && today.Value < 5 && status != 2;

        // 直接使用 32.32 格式的原始整數。本服參數 4、5、17 分別為 90、50、2。
        public const long Second = 1L << 32;
        public static bool EnterBerserk(long clock, bool already) => !already && clock > (90-50)*Second;
        public static bool LearnDue(long clock, int initSeconds, int offset) =>
            clock > ((long)initSeconds + offset)*Second;
        public static bool FinishDue(long clock, long? pendingAt) =>
            pendingAt.HasValue ? clock >= pendingAt.Value : clock >= 90*Second;
        public static long? FinishAt(long clock, bool heroesGone, bool partnersGone) =>
            heroesGone && partnersGone ? clock + 2*Second : null;

        // M9855 及 M9820。以 PvpScoreConfig.tsv 欄順序代入，沿用輸入順序。
        // 範例分數為非負 long，原始的運算使用 BattleCore.Int128。
        public static int Preview(long self, long enemy, uint roundCount, IEnumerable<int[]> rows)
        {
            int type = self > enemy ? 1 : self < enemy ? 2 : 3;
            long diff = Math.Abs(self-enemy);
            uint battle = unchecked(roundCount+1u);
            foreach (var r in rows)
                if (r[0]==1 && r[1]==type && r[3]<=battle && battle<=r[4] &&
                    r[5]<=diff && diff<=r[6]) return r[7];
            return 0;
        }
    }

    public static class ArenaChecks
    {
        public static int Run()
        {
            int n=0;
            void Test(bool ok) { if (!ok) throw new InvalidOperationException("Arena "+(n+1)); n++; }
            Test(ArenaRules.Check(null,0,1,true)==ArenaRules.Entry.WaitForData);
            Test(ArenaRules.Check(4,0,1,true)==ArenaRules.Entry.Ready);
            Test(ArenaRules.Check(5,0,1,true)==ArenaRules.Entry.NeedTicket);
            Test(ArenaRules.Check(5,1,1,true)==ArenaRules.Entry.Ready);
            Test(ArenaRules.Check(5,1,2,true)==ArenaRules.Entry.Closed);
            Test(ArenaRules.Check(2,0,1,false)==ArenaRules.Entry.InvalidLineup);
            Test(ArenaRules.Red(true,4,1));
            Test(!ArenaRules.Red(true,5,1));
            Test(!ArenaRules.Red(true,4,2));
            Test(!ArenaRules.Red(false,4,1));
            const long S=ArenaRules.Second;
            Test(!ArenaRules.EnterBerserk(40*S,false));
            Test(ArenaRules.EnterBerserk(40*S+1,false));
            Test(!ArenaRules.EnterBerserk(41*S,true));
            Test(!ArenaRules.LearnDue(6*S,0,6) && ArenaRules.LearnDue(6*S+1,0,6));
            Test(ArenaRules.FinishAt(88*S,true,false)==null);
            var pending=ArenaRules.FinishAt(89*S,true,true);
            Test(pending==91*S);
            Test(!ArenaRules.FinishDue(90*S,pending));
            Test(ArenaRules.FinishDue(91*S,pending));
            Test(ArenaRules.FinishDue(90*S,null));
            // 兩個閉區間均包含 151。測試以表格順序選第一筆。
            var bands=new[]{new[]{1,1,1,0,5,101,151,80,-50},new[]{1,1,1,0,5,151,250,70,-50},
                            new[]{1,3,1,6,10,0,0,50,-50}};
            Test(ArenaRules.Preview(1151,1000,4,bands)==80);
            Test(ArenaRules.Preview(1152,1000,4,bands)==70);
            Test(ArenaRules.Preview(1000,1000,5,bands)==50);
            return n;
        }
    }
}
