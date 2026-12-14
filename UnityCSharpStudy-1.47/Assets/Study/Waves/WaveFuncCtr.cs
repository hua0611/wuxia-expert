namespace BattleCore
{
    public class WaveFuncCtr
    {
        internal BattleLevelLogic m_logic;
        internal LevelMonsterMgr m_ownerMgr;

        // M102093 L0000-L0010
        public WaveFuncCtr(BattleLevelLogic logic, LevelMonsterMgr mgr)
        {
            m_logic = logic;
            m_ownerMgr = mgr;
        }

        // M102094 L0000-L0019
        public WaveFuncBase CreateWaveFunc(LevelWaveConfig cfg)
        {
            if (cfg == null) return null;
            var func = CreteFunc((WaveEventFuncType)cfg.TriggerType);
            // L0008–L0012 直接寫入欄位並呼叫虛擬槽 4，這裡重用相同行為的 OnCreate。
            func.OnCreate(this, cfg);
            return func;
        }

        // M102095 L0000-L0037
        private WaveFuncBase CreteFunc(WaveEventFuncType type)
        {
            // 保留原拼字 CreteFunc。依列舉值、類名與分支範圍推定各跳表目標。
            switch (type)
            {
                case WaveEventFuncType.WAVE_TIME_TRIGGER:
                    return new WaveFuncByTime();
                case WaveEventFuncType.WAVE_MONSTER_PLAY_SKILL:
                    return new WaveFuncByMonsterPlaySkill();
                case WaveEventFuncType.ACCORDANCE_OTHER_WAVE_STATE:
                    return new WaveFuncByWaveState();
                default:
                    return new WaveFuncBase();
            }
        }

        // M102096 L0000-L0001
        public void OnDestroy()
        {
            m_logic = null;
            m_ownerMgr = null;
        }
    }
}
