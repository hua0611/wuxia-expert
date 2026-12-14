namespace BattleCore
{
    public class WaveFuncByMonsterPlaySkill : WaveFuncBase
    {
        private bool m_isTrigger;

        // M102084 L0000-L0001
        protected override void Init()
        {
            m_isTrigger = false;
        }

        // M102085 L0000-L0001
        public override bool Trigger(FP time)
        {
            return m_isTrigger;
        }

        // M102086 L0000-L0038
        public override bool TriggerSkillEvent(ActorEntity actror, uint skill)
        {
            if (m_cfg == null) return false;

            // actror 是簽名中的原有拼字。虛擬槽 7 對應 ActorConfigId。
            // 設定為 int，事件為 uint。比較前擴成 long，避免把 -1 當 uint.MaxValue。
            uint actorId = actror.ActorConfigId;
            if ((long)actorId != m_cfg.TriggerParams[0]) return false;
            if ((long)skill != m_cfg.TriggerParams[1]) return false;

            m_isTrigger = true;
            m_triggerType = 2;
            return true;
        }

        // M102087 L0000-L0001
        public WaveFuncByMonsterPlaySkill() { }
    }
}
