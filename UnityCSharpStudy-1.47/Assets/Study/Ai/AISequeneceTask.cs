namespace BattleCore
{
    // 保留型別表中的 Sequenece 拼字，方便反查。
    public class AISequeneceTask : AIBaseTask
    {
        private int m_index;
        private bool m_isLoop;

        // M98364 L0000-L0038
        // 任何非零值都代表循環，包括負值。
        protected override void OnInit()
        {
            m_index = 0;
            m_isLoop = m_cfg.Param[0].Raw != 0;
        }

        // M98366 L0000-L0001
        // 同一個序列再次進入時，從第一個子項開始。
        protected override void OnEnter() => m_index = 0;

        // M98365 L0000-L0073
        // 每幀最多更新一個子項。進入、更新和結束可以發生在同一幀。
        protected override void OnUpdate()
        {
            if (m_index >= m_taskList.Count && m_isLoop) m_index = 0;
            if (m_index >= m_taskList.Count)
            {
                Exit();
                return;
            }

            AIBaseTask child = m_taskList[m_index];
            if (!child.IsRunningStatus()) child.Enter(m_cfg.ID);
            if (child.IsRunningStatus()) child.Update();

            // 條件未通過或子項已退出，下一幀才處理下一個子項。
            if (!child.IsRunningStatus()) m_index++;
        }
    }
}
