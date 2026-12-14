namespace BattleCore
{
    public class WaveFuncByWaveState : WaveFuncBase
    {
        private bool m_isTrigger;
        private LevelWaveConfig m_needkillAllMonsterWaveCfg;
        private bool CheckkillAllMonsterWave;
        private LevelWaveConfig m_needStartWaveCfg;
        private bool CheckWaitStartWave;

        // M102090 L0000-L0067
        protected override void Init()
        {
            m_isTrigger = false;
            CheckkillAllMonsterWave = false;
            CheckWaitStartWave = false;
            if (m_cfg == null) return;

            // 兩個參數各指定一波，查詢順序與 L0016、L0030 相同。
            m_needkillAllMonsterWaveCfg = m_ownerCtr.m_ownerMgr.GetWaveConfigByID(
                unchecked((uint)m_cfg.TriggerParams[0]));
            m_needStartWaveCfg = m_ownerCtr.m_ownerMgr.GetWaveConfigByID(
                unchecked((uint)m_cfg.TriggerParams[1]));

            var first = m_needkillAllMonsterWaveCfg;
            if (first != null && first.IsReplenishMonster == 0 && first.EndType == 2)
            {
                if (m_ownerCtr.m_ownerMgr.isWaveFinish(first.WaveID))
                    m_isTrigger = true;
                else
                    CheckkillAllMonsterWave = true;
            }

            // 初始化會獨立查看第二波，即使第一個條件已成立。
            if (m_needStartWaveCfg != null)
            {
                if (m_ownerCtr.m_ownerMgr.isWaveCreate(m_needStartWaveCfg.WaveID))
                    m_isTrigger = true;
                else
                    CheckWaitStartWave = true;
            }
        }

        // M102091 L0000-L0034
        public override bool Trigger(FP time)
        {
            if (m_isTrigger) return true;

            // L0019 直接跳到 L0031，第一項成立時省去第二次查詢。
            if (CheckkillAllMonsterWave &&
                m_ownerCtr.m_ownerMgr.isWaveFinish(m_needkillAllMonsterWaveCfg.WaveID))
            {
                m_isTrigger = true;
            }
            else if (CheckWaitStartWave &&
                     m_ownerCtr.m_ownerMgr.isWaveCreate(m_needStartWaveCfg.WaveID))
            {
                m_isTrigger = true;
            }
            return m_isTrigger;
        }

        // M102092 L0000-L0001
        public WaveFuncByWaveState() { }
    }
}
