using System;
using System.Collections.Generic;
using BattleCore;

public static class TimersCheck
{
    private static void Check(bool condition, string reason)
    {
        if (!condition) throw new InvalidOperationException("計時器檢查失敗，" + reason);
    }

    public static void Run(Action<string> log)
    {
        var mgr = new FTimerMgr();
        var events = new List<string>();
        FTimer loop = null, frame = null;
        mgr.CreateLoopTimer(ref loop, "每秒", FP.One, () => events.Add("週期"));
        mgr.CreateLoopFrameTimer(ref frame, "每幀", () => events.Add("每幀"));
        mgr.CreateOnceFrameTimer("收尾", () => events.Add("收尾"));
        FTimer first = mgr.CreateOnceTimer("甲", FP.One, () => events.Add("甲"));
        mgr.CreateOnceTimer("乙", FP.One, () => events.Add("乙"));
        mgr.CreateOnceTimer("丙", FP.FromInt(3), () => events.Add("丙"));
        FTimerList delays = first.m_ownList;

        mgr.AdvanceTo(FP.One);
        Check(string.Join(",", events) == "乙,甲,週期,每幀,收尾", "同時到期的順序");
        Check(delays.m_count == 1 && delays.m_head == delays.m_tail &&
              delays.m_head.m_prev == null, "只切下到期的前半段");
        Check(FTimer.IsNull(first) && first.m_callAction == null && !first.m_isFree,
              "自然到期會失效，但不會主動要求回收");
        log("第 1 秒　" + string.Join(" → ", events));

        events.Clear();
        mgr.DestroyTimer(ref frame);
        mgr.CreateLoopTimer(ref loop, "重複建立", FP.One, () => events.Add("不應執行"));
        mgr.AdvanceTo(FP.FromInt(4));
        Check(string.Join(",", events) == "丙,週期" && loop.m_triggerTime.Raw == FP.FromInt(5).Raw,
              "跳到第 4 秒，週期只執行一次");
        log("第 4 秒　" + string.Join(" → ", events) + "，下次排在第 5 秒");
        mgr.DestroyTimer(ref loop);
        Check(loop == null && frame == null, "ref 參數清空");

        // 即使兩者已一起進入執行佇列，排在前面的仍能取消後面的。
        events.Clear();
        FTimer skip = mgr.CreateOnceTimer("略過", FP.Zero, () => events.Add("錯誤"));
        mgr.CreateOnceTimer("取消", FP.Zero, () =>
        {
            mgr.DestroyTimer(ref skip);
            mgr.CreateOnceTimer("稍後", FP.Zero, () => events.Add("稍後"));
            mgr.CreateOnceFrameTimer("本幀", () =>
            {
                events.Add("本幀");
                mgr.CreateOnceFrameTimer("下一幀", () => events.Add("下一幀"));
            });
        });
        mgr.AdvanceTo(mgr.Now);
        Check(skip == null && string.Join(",", events) == "本幀", "批次內取消與新增");
        mgr.AdvanceTo(mgr.Now);
        Check(string.Join(",", events) == "本幀,稍後,下一幀", "新增的同類回呼留到下一幀");
        log("保持時鐘不動再更新兩幀　" + string.Join(" → ", events));

        int calls = 0;
        mgr.CreateLoopTimer(ref loop, "最短間隔", FP.Zero, () =>
        {
            calls++;
            mgr.DestroyTimer(ref loop);
        });
        Check(loop.m_interval.Raw == FP.FromRatio(1, 1000).Raw, "週期下限");
        mgr.AdvanceTo(mgr.Now + FP.FromRaw(FP.EN3.Raw - 1));
        Check(calls == 0, "差一個定點單位尚未到期");
        mgr.AdvanceTo(mgr.Now + FP.FromRaw(1));
        mgr.AdvanceTo(mgr.Now + FP.One);
        Check(calls == 1 && loop == null, "回呼取消自己");

        FTimer extra = null;
        mgr.CreateLoopFrameTimer(ref frame, "追加", () =>
        {
            mgr.CreateLoopFrameTimer(ref extra, "同幀加入", () => calls++);
            mgr.DestroyTimer(ref frame);
        });
        mgr.AdvanceTo(mgr.Now);
        Check(calls == 2 && frame == null, "每幀串列會立即走到新節點");
        mgr.DestroyTimer(ref extra);
    }
}
