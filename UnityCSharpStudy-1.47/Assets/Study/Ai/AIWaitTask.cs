namespace BattleCore
{
    public class AIWaitTask : AIBaseTask
    {
        private FP m_minTime, m_maxTime, m_endTime;

        // M98396 L0000-L0040
        // 初始化只記錄上下限，進入任務才決定這次要等多久。
        protected override void OnInit()
        {
            m_minTime = m_cfg.Param[0];
            m_maxTime = m_cfg.Param[1];
            m_endTime = FP.Zero;
        }

        // M98397 L0000-L0055
        // Next 代替 TSRandom.Next，IdleTimeRate 代替 BuffManger.GetRevertIdleAITimeRate。
        protected override void OnEnter()
        {
            FP seconds = m_owner.Next(m_minTime, m_maxTime);
            FP duration = seconds + seconds * m_owner.IdleTimeRate;
            m_endTime = m_owner.Time + duration;
        }

        // M98398 L0000-L0041
        // 比對絕對時間，恰好到期也會退出。
        protected override void OnUpdate()
        {
            if (m_owner.Time >= m_endTime) Exit();
        }
    }
}
