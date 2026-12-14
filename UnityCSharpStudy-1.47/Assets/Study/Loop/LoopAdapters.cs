using System;

namespace BattleCore
{
    // 教學用接線。保留 BattleStep 需要的介面，讓讀者能替換時鐘、輸入與系統更新。
    // 此處不建立原遊戲的系統清單、指令佇列或連線。
    public sealed class Battle
    {
        public BattleContext Context { get; }
        public bool Started = true;
        public Action<uint> OnFixedUpdate;
        private readonly Func<float> clock;

        public Battle(FP deltaTime, Func<float> clock)
        {
            this.clock = clock ?? throw new ArgumentNullException(nameof(clock));
            Context = new BattleContext(deltaTime);
        }

        public bool IsStartBattle() => Started;
        public void FixedUpdate(uint frameId) => OnFixedUpdate?.Invoke(frameId);

        // 原服務由 BattleContext.Driver 提供。這裡每場有自己的時鐘，便於重播。
        public float GetUnityTime() => clock();
    }

    public sealed class BattleContext
    {
        public FP deltaTime { get; }
        public FP time { get; internal set; }
        public readonly BattleInput input = new BattleInput();
        public bool IsBattleFinish;

        public BattleContext(FP stepDuration)
        {
            deltaTime = stepDuration;
            time = FP.Zero;
        }
    }

    public sealed class BattleInput
    {
        public Action<uint> OnBeginFrame;
        public Action<uint> OnRunCmd;
        public Action<uint> OnEndFrame;

        public void BeginFrame(uint frameId) => OnBeginFrame?.Invoke(frameId);
        public void RunCmd(uint frameId) => OnRunCmd?.Invoke(frameId);
        public void EndFrame(uint frameId) => OnEndFrame?.Invoke(frameId);
    }
}
