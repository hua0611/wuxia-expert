using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Text;
using static BattleStudy.LedgerBook;

namespace BattleStudy
{
    public static class LedgerLab
    {
        static string Number(decimal v) => v.ToString("0.####",CultureInfo.InvariantCulture);
        static string Cost(Dictionary<int,long> list)
            => string.Join("、",list.OrderBy(x=>x.Key).Select(x=>"貨幣 "+x.Key+" × "+x.Value));

        static readonly string[] Reset = {"未明示","大獎","極品俠客","絕品俠客","指定俠客","宗師俠客"};
        static readonly string[] Next = {
            "未明示","未中 UP 時，下次極品為 UP","未中限定時，下次極品或絕品為限定",
            "保底未中指定時，下次保底為指定","極品未中宗師時，下次極品為宗師"
        };
        static readonly string[] Scope = {"整體","極品之中","極品或絕品之中"};

        public static string Replay(string repoRoot, int poolId=500)
        {
            var book = new LedgerBook(repoRoot);
            var b = new StringBuilder();
            b.AppendLine("1.47 抽卡展示設定　／　每次重播均從空白帳本開始");
            if (!book.Pools.Any(p=>p.Id==poolId))
                return "無此卡池。可用編號為 "+string.Join("、",book.Pools.Select(p=>p.Id).OrderBy(i=>i));
            var p = book.GetPool(poolId);
            b.AppendLine($"池 {p.Id}　保底欄 EnsureCnt={p.EnsureCount}　EnsureID={p.EnsureId}　指定俠客欄={p.EnsureHero}");
            if(p.BatchSize>0)
                b.AppendLine($"說明列出每 {p.BatchSize} 抽至少 {p.MinimumSuperior} 個優品以上"+(p.RewardCategory==1?"俠客":"秘笈"));
            b.AppendLine($"重置條件欄　{Reset[p.ResetOn]}　／　下次保證欄　{Next[p.NextGuarantee]}");
            foreach (var rate in p.Rates)
                b.AppendLine($"組 {rate.Group}　{Scope[rate.Scope]}　{Number(rate.Percent)}%"+
                             (rate.IncludesPity ? "　含保底" : ""));
            b.AppendLine(p.MarginalTotal.HasValue ?
                "整體展示合計 "+Number(p.MarginalTotal.Value)+"%。條件機率另列。"
                : "本版沒有這個池的機率預覽。");
            b.AppendLine("以下皆為合成輸入。沒有實際抽卡、判定成功率或發獎。");
            if(p.EnsureCount>0)
            {
                p.SetSnapshot(p.EnsureCount-1,p.EnsureCount-1,null);
                int? award = p.ObserveDraw(false,null);
                b.AppendLine($"假設累計 {p.Total} 抽，未收到重置，距欄位門檻 {p.Remaining} 抽。"+
                    (award.HasValue ? $"累計獎勵索引 {award}。" : ""));
                p.ObserveDraw(true,null);
                b.AppendLine($"下一抽輸入已重置，距欄位門檻 {p.Remaining} 抽。");
            }
            var refine=book.GetStep(Track.Refine,6);
            b.AppendLine("部位強化 0 → 2，逐級成功費用　"+Cost(book.Quote(Track.Enhance,0,2)));
            b.AppendLine("淬鍊 6 → 7，單次費用　"+Cost(book.Quote(Track.Refine,6,7)));
            b.AppendLine("成功欄約 "+Number(100*refine.SuccessRatio.Value)+"%　失敗次數欄 "+refine.SuccessAfterFailures);
            book.SetPosition(1,Track.Refine,6,0);
            book.ObserveCurrency(2,314000); book.ObserveCurrency(18,12);
            book.ObserveAttempt(1,Track.Refine,8,false,true);
            book.ObserveAttempt(1,Track.Refine,8,true,true);
            b.AppendLine($"輸入失敗、成功各一次，均扣款。部位 1 淬鍊等級 {book.Position(1,Track.Refine).Level}，貨幣 2 結餘 {book.Currency(2)}。");
            book.ObserveItems(32005,3); book.ObserveItems(32005,-1);
            book.ObserveProgress(GoalKind.Mission,2001,1,false);
            book.ObserveProgress(GoalKind.Achievement,40101,1,false);
            b.AppendLine($"背包 32005 結餘 {book.Items(32005)}，任務 2001 進度 1/{book.GetGoal(GoalKind.Mission,2001).Target}，成就 40101 進度 1/{book.GetGoal(GoalKind.Achievement,40101).Target}，均未領取。");
            b.AppendLine("資料及限制見 Unity/Reference/Client/Progression 與 Ledger/README.md。");
            return b.ToString();
        }
    }
}
