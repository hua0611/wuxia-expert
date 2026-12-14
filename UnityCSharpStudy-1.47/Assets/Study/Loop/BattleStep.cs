using System;

namespace BattleCore
{
    // 每次畫面更新決定要推進幾個邏輯幀。外部時鐘使用 float，戰鬥時間使用 FP。
    public class BattleStep
    {
        protected Battle m_ownBattle;
        protected float m_lastFrameTime;
        protected uint m_currFrame;
        protected FP m_visitPlaySpeed;
        private Action<uint> m_lateStep;

        // M101836 L0000-L0006
        public virtual BattleContext Context => m_ownBattle.Context;

        // M101837 L0000-L0001
        public virtual int RealFps => 0;

        // M101838 L0000-L0001
        public void SetLateStepAction(Action<uint> action) => m_lateStep = action;

        // M101839 L0000-L0001
        public uint CurrFrameId => m_currFrame;

        // M101840 L0000-L0003
        public void Init(Battle battle)
        {
            m_ownBattle = battle;
            OnInit();
        }

        // M101841 L0000-L0000
        protected virtual void OnInit() { }

        // M101842 L0000-L0114
        public virtual void UpdateStep()
        {
            if (!m_ownBattle.IsStartBattle()) return;

            // 同一次更新只讀一次時鐘。FP.AsFloat 先轉為單精度，再乘以 2^-32。
            float now = m_ownBattle.GetUnityTime();
            float dt = (float)m_ownBattle.Context.deltaTime.Raw * (1f / 4294967296f);

            // L0079 的單精度常數是 0x3c23d70a。首幀或極短步長僅走一步。
            if (dt <= 0.01f || m_currFrame == 0)
            {
                Simulate(unchecked(++m_currFrame));
                m_lastFrameTime = now;
                return;
            }

            float next = m_lastFrameTime + dt;
            while (next <= now && !m_ownBattle.Context.IsBattleFinish)
            {
                // 教學保護。極大 float 值相加後可能完全不動，原迴圈沒有這個檢查。
                if (next == m_lastFrameTime)
                    throw new InvalidOperationException("時鐘精度不足，無法推進邏輯幀。");

                Simulate(unchecked(++m_currFrame));
                m_lastFrameTime = next;
                next += dt;
            }
        }

        // M101843 L0000-L0003
        public void StepNext()
        {
            // 手動步進不查開始／結束旗標，也不改變 m_lastFrameTime。
            Simulate(unchecked(++m_currFrame));
        }

        // M101844 L0000-L0040
        private void Simulate(uint frameId)
        {
            UpdateContextTime(frameId);
            BattleInput input = m_ownBattle.Context.input;
            input.BeginFrame(frameId);
            input.RunCmd(frameId);
            m_ownBattle.FixedUpdate(frameId);
            input.EndFrame(frameId);
            m_lateStep?.Invoke(frameId);
        }

        // M101845 L0000-L0034
        private void UpdateContextTime(uint frameId)
        {
            BattleContext context = m_ownBattle.Context;
            context.time = context.deltaTime * FP.FromInt(unchecked((int)frameId));
        }

        // M101846 L0000-L0054
        public void RecoverFrameTime()
        {
            m_lastFrameTime = m_ownBattle.GetUnityTime();
        }

        // M101847 L0000-L0025
        public BattleStep()
        {
            m_visitPlaySpeed = FP.One;
        }
    }
}
