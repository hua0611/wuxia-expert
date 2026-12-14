namespace BattleCore
{
    public class AISkillAttackTask : AIBaseTask
    {
        private bool m_inRandomSkill;
        private uint m_skillNum;
        private uint[] m_skillsindex;

        // M98371 L0000-L0095
        // 依序讀取隨機旗標、候選數、各候選技能槽。示範表的參數均為非負整數。
        protected override void OnInit()
        {
            FP[] p = m_cfg.Param;
            m_inRandomSkill = (p[0].Raw >> 32) == 1;
            m_skillNum = (uint)(p[1].Raw >> 32);
            m_skillsindex = new uint[m_skillNum];
            for (int i = 0; i < m_skillsindex.Length; i++)
                m_skillsindex[i] = (uint)(p[i + 2].Raw >> 32);
        }

        // M98372 L0000-L0082
        // 先選候選項，再將從 1 起算的技能槽換成陣列索引。
        protected override void OnEnter()
        {
            var play = m_owner.PlaySkill;
            if (play == null) return;

            int choice = 0;
            if (m_inRandomSkill)
            {
                FP sample = m_owner.Next(FP.Zero, FP.FromInt((int)m_skillNum));
                choice = (int)(sample.Raw >> 32);
            }

            uint skillId = m_owner.GetSkillByIdx(m_skillsindex[choice] - 1);
            if (skillId != 0)
                play(skillId, null, true, false, FP.Zero);
        }

        // M98373 L0000-L0017
        // ActorStateID.Skill 的值是 3。播放何時結束由角色狀態決定。
        protected override void OnUpdate()
        {
            if (m_owner.State != 3) Exit();
        }
    }
}
