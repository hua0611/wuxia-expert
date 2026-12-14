// 教學範例。這個類別把不同模組放在同一條時間軸上，方便比較邊界條件。
using System;
using System.Collections.Generic;
using C4Game;
using BattleCore;
using BattleCore.AiStudy;

namespace Study
{
    public sealed class FrameExperiment : ILogicSys
    {
        public readonly int Rate;
        public readonly BattleStep Step = new BattleStep();
        public readonly List<string> Trace = new List<string>();
        public uint TimerFrame { get; private set; }
        public uint WaveFrame { get; private set; }
        public uint AiFrame { get; private set; }
        public bool Running;
        readonly FTimerMgr timers = new FTimerMgr();
        readonly WaveFuncByTime wave = new WaveFuncByTime();
        readonly Actor actor = new Actor();
        readonly AIWaitTask wait = new AIWaitTask();

        public FrameExperiment(int rate, Func<float> clock)
        {
            if (rate != 15 && rate != 30) throw new ArgumentOutOfRangeException(nameof(rate));
            Rate = rate;
            var battle = new Battle(FP.FromRatio(1, rate), clock);
            battle.OnFixedUpdate = Tick;
            Step.Init(battle);
        }

        public bool OnInit()
        {
            // 相同的門檻，三種不同的程式寫法。
            wave.OnCreate(null, new LevelWaveConfig { TriggerType = 1, TriggerTime = FP.One });
            timers.CreateOnceTimer("one", FP.One, () => TimerFrame = Step.CurrFrameId);
            wait.Configure(actor, new TaskConfig { Type = 2, Param = new[] { FP.One, FP.One } });
            actor.SendActorAITaskExit = _ => AiFrame = Step.CurrFrameId;
            wait.Enter(1);
            return true;
        }

        void Tick(uint frame)
        {
            FP time = Step.Context.time;
            timers.AdvanceTo(time);
            if (WaveFrame == 0 && wave.Trigger(time)) WaveFrame = frame;
            actor.Time = time;
            if (wait.TaskStatus == AITaskStatus.RunningStatus) wait.Update();

            if (frame >= Rate - 1 && frame <= Rate + 1)
                Trace.Add($"#{frame}   raw {time.Raw}   >= 1s   {time >= FP.One}");
            if (frame >= Rate + 1)
            {
                Step.Context.IsBattleFinish = true;
                Running = false;
            }
        }

        public void Next() { if (!Step.Context.IsBattleFinish) Step.StepNext(); }
        public void OnUpdate() { if (Running && !Step.Context.IsBattleFinish) Step.UpdateStep(); }
        public void OnApplicationPause(bool pause) { if (pause) Running = false; }
        public void OnStart() { }
        public void OnFixedUpdate() { }
        public void OnLateUpdate() { }
        public void OnDestroy() { Running = false; }
        public void OnRoleLogout() { }
        public void OnRoleLogin() { }
    }
}
