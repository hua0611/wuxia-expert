using System;
using System.Collections.Generic;
using BattleCore;

public static class LoopCheck
{
    private sealed class Probe : BattleStep
    {
        public int Initializations;
        public FP VisitSpeed => m_visitPlaySpeed;
        public float Last => m_lastFrameTime;
        protected override void OnInit() { Initializations++; }
    }

    public static void Run(Action<string> log)
    {
        int checks = 0;
        void Check(bool valid, string detail)
        {
            ++checks;
            if (!valid) throw new Exception("BattleStep 檢查失敗：" + detail);
        }

        // 使用能由單精度精確表示的 0.125 秒，測試剛好等於下一幀的邊界。
        float now = 10f;
        int reads = 0;
        var battle = new Battle(FP.FromRatio(1, 8), () => { ++reads; return now; });
        var step = new Probe();
        step.Init(battle);
        Check(step.Initializations == 1 && step.Context == battle.Context, "初始化");
        Check(step.RealFps == 0 && step.VisitSpeed.Raw == FP.One.Raw, "預設值");
        var trace = new List<string>();
        step.Context.input.OnBeginFrame = frame =>
        {
            Check(step.CurrFrameId == frame, "幀號先遞增");
            Check(step.Context.time.Raw == frame * 536870912L, "先寫入時間");
            trace.Add("BeginFrame " + frame);
        };
        step.Context.input.OnRunCmd = frame => trace.Add("RunCmd " + frame);
        battle.OnFixedUpdate = frame => trace.Add("FixedUpdate " + frame);
        step.Context.input.OnEndFrame = frame => trace.Add("EndFrame " + frame);
        step.SetLateStepAction(frame => trace.Add("Late " + frame));

        battle.Started = false;
        step.UpdateStep();
        Check(reads == 0 && trace.Count == 0, "未開始不讀時鐘");
        battle.Started = true;
        step.UpdateStep();
        string first = string.Join(" → ", trace);
        Check(first == "BeginFrame 1 → RunCmd 1 → FixedUpdate 1 → EndFrame 1 → Late 1", "回呼順序");
        Check(step.Last == 10f, "首幀對準時鐘");
        log("BattleStep 1/8 秒　" + first);

        now = 10.0625f;
        step.UpdateStep();
        Check(step.CurrFrameId == 1, "時間不足不推進");
        now = 10.375f;
        step.UpdateStep();
        Check(step.CurrFrameId == 4 && step.Last == now && reads == 3, "一次讀取，追三幀");
        Check(trace.Count == 20, "每幀都有五個回呼");
        log("BattleStep 外部時鐘 10.375 秒，邏輯幀 4，邏輯時間 0.5 秒");

        battle.OnFixedUpdate = frame => step.Context.IsBattleFinish = true;
        now = 11f;
        step.UpdateStep();
        Check(step.CurrFrameId == 5 && step.Last == 10.5f, "追幀途中結束");
        Check(trace[trace.Count-1] == "Late 5", "當前幀正常收尾");
        step.UpdateStep();
        Check(step.CurrFrameId == 5, "結束後不追幀");
        step.SetLateStepAction(null);
        battle.Started = false;
        int before = reads;
        step.StepNext();
        Check(step.CurrFrameId == 6 && step.Last == 10.5f && reads == before, "手動步進獨立");
        Check(trace[trace.Count-1] == "EndFrame 6", "解除晚期回呼");
        battle.Started = true;
        battle.OnFixedUpdate = null;
        step.Context.IsBattleFinish = false;
        now = 40f;
        step.RecoverFrameTime();
        step.UpdateStep();
        Check(step.CurrFrameId == 6 && step.Last == now, "恢復時捨棄舊積欠");
        now += 0.125f;
        step.UpdateStep();
        Check(step.CurrFrameId == 7, "恢復後的新一步");
        step.Init(battle);
        Check(step.Initializations == 2 && step.CurrFrameId == 7, "重新 Init 不清零");

        var fast = new BattleStep();
        fast.Init(new Battle(FP.FromRatio(1, 100), () => now));
        fast.Context.IsBattleFinish = true;
        fast.UpdateStep();
        fast.UpdateStep();
        Check(fast.CurrFrameId == 2, "短步長分支直接推進");

        foreach (int fps in new[] { 15, 30 })
        {
            var exact = new BattleStep();
            exact.Init(new Battle(FP.FromRatio(1, fps), () => 0f));
            for (int i = 0; i < fps; i++) exact.StepNext();
            Check(exact.Context.time.Raw == (fps == 15 ? 4294967295L : 4294967310L), "定點時間");
            log($"BattleStep {fps} Hz　{fps} 幀後 time.Raw = {exact.Context.time.Raw}");
        }
        log($"BattleStep 通過 {checks} 次檢查");
    }
}
