using System;

namespace BattleCore.AiStudy
{
    // 以下是教學用的輸入介面。每個角色持有一份，子任務共用同一個時鐘。
    public sealed class Actor : ActorEntity
    {
        public override uint ActorConfigId => 0;
        public FP Time;
        public FP IdleTimeRate;
        public Func<FP, FP, FP> Next = (min, max) => min;
        public Actor Target;
        public bool IsDied;
        public Func<Actor, FP, Actor> GetNearestTarget = (owner, range) => null;
        public Action<Actor> SendActorAITaskExit = owner => { };

        // 以回呼代替技能系統。未接上 PlaySkill 等同沒有 SkillCaster。
        public int State;
        public Func<uint, uint> GetSkillByIdx = index => 0;
        public Action<uint, Actor, bool, bool, FP> PlaySkill;
    }

    // 已經組裝好的子任務及條件由示範程式傳入，省略設定檔解析和物件池。
    public sealed class TaskConfig
    {
        public uint ID, Type;
        public FP[] Param = Array.Empty<FP>();
        public Func<Actor, Actor, bool>[] Conditions = Array.Empty<Func<Actor, Actor, bool>>();
    }
}
