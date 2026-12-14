namespace BattleCore
{
    public class WaveFuncBase
    {
        protected LevelWaveConfig m_cfg;
        protected WaveFuncCtr m_ownerCtr;
        internal int m_triggerType;

        // M102079 L0000-L0003
        public void OnCreate(WaveFuncCtr owner, LevelWaveConfig cfg)
        {
            m_cfg = cfg;
            m_ownerCtr = owner;
            // 先存參考，子類別的初始化才讀得到設定。
            Init();
        }

        // M102080 L0000-L0000
        protected virtual void Init() { }

        // M102081 L0000-L0001
        public virtual bool TriggerSkillEvent(ActorEntity actror, uint skill)
        {
            return false;
        }

        // M102082 L0000-L0001
        public virtual bool Trigger(FP time)
        {
            return false;
        }

        // M102083 L0000-L0001
        public WaveFuncBase() { }
    }
}
