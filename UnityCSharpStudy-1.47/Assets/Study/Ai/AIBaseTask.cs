using System;
using System.Collections.Generic;
using BattleCore.AiStudy;

namespace BattleCore
{
    public enum AITaskStatus { InvalidStatus = 0, RunningStatus = 1 }

    public class AIBaseTask
    {
        protected List<AIBaseTask> m_taskList;
        protected TaskConfig m_cfg;
        protected Actor m_owner;
        private Func<Actor, Actor, bool>[] m_conditionList;
        private uint m_parentAiId;
        public AITaskStatus TaskStatus;

        // 教學用接線。子任務請依表中順序逐個建立，重複的 ID 也保留。
        public void Configure(Actor owner, TaskConfig config, params AIBaseTask[] children)
        {
            m_owner = owner;
            m_cfg = config;
            m_taskList = new List<AIBaseTask>(children);
            m_conditionList = config.Conditions;
            OnInit();
        }

        // 教學用觀察點，方便在偵錯器確認子任務從哪一個節點進入。
        public uint ParentId => m_parentAiId;

        // M98278 L0000-L0005
        // 尚未綁定設定時，類型回傳 0。
        public uint AIType => m_cfg?.Type ?? 0;

        // M98284 L0000-L0080
        // == null 也包含已銷毀的物件。目標死亡另外判定。找不到仍交給條件判斷。
        internal bool CheckCondition()
        {
            if (m_owner.Target == null || m_owner.Target.IsDied)
                m_owner.Target = m_owner.GetNearestTarget(m_owner, FP.FromInt(1000));

            Actor target = m_owner.Target;
            foreach (var condition in m_conditionList)
            {
                if (condition == null) return false; // L0062 跳到 L0076，x0 仍為 0。
                if (!condition(m_owner, target)) return false;
            }
            return true;
        }

        // M98285 L0000-L0016
        // 先標成執行中，OnEnter 才能在同一幀直接結束。
        public void Enter(uint parentId)
        {
            if (!CheckCondition()) return;
            m_parentAiId = parentId;
            TaskStatus = AITaskStatus.RunningStatus;
            OnEnter();
        }

        // M98286 L0000-L0003
        // 只有狀態值 1 表示執行中。
        internal bool IsRunningStatus() => TaskStatus == AITaskStatus.RunningStatus;

        // M98287 L0000-L0002
        // 是否仍在執行，由呼叫端先判斷。
        public void Update() => OnUpdate();

        // M98288 L0000-L0009
        // 事件接收端會看到已經清除的狀態。
        public void Exit()
        {
            TaskStatus = AITaskStatus.InvalidStatus;
            OnExit();
            m_owner.SendActorAITaskExit(m_owner);
        }

        // M98291 L0000-L0000
        // 基底初始化為空，由子類別讀取參數。
        protected virtual void OnInit() { }

        // M98292 L0000-L0009
        // 沒有覆寫進入邏輯的節點會立即退出。
        protected virtual void OnEnter() => Exit();

        // M98293 L0000-L0000
        // 基底沒有每幀動作。
        protected virtual void OnUpdate() { }

        // M98294 L0000-L0000
        // 留給子類別在送出事件之前清理狀態。
        protected virtual void OnExit() { }
    }
}
