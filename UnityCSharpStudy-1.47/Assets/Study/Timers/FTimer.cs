using System;

namespace BattleCore
{
    // 型別 14902。數字也是 DestroyTimer 選擇串列的依據。
    public enum FTimerType
    {
        TimerTime = 0,
        TimerDelayTime = 1,
        TimerFrameUpdate = 2,
        TimerFrameOnceUpdate = 3
    }

    // 型別 14903。一個計時器同時也是雙向串列的一個節點。
    public class FTimer
    {
        public FTimer m_next;
        public FTimer m_prev;
        public string m_sourceName;
        public Action m_callAction;
        public bool m_destroyed;
        public bool m_isFree;
        public bool m_loop;
        public FP m_interval;
        public FP m_triggerTime;
        public bool m_inExeQueue;
        public FTimerType m_type;
        public FTimerList m_ownList;

        // M100492 L0000-L0006
        public static bool IsNull(FTimer timer)
        {
            // 變數仍然指向物件，也可能已經失效。
            return timer == null || timer.m_destroyed;
        }

        // M100493 L0000-L0033
        public virtual void InitFromPool()
        {
            m_next = m_prev = null;
            m_sourceName = null;
            m_callAction = null;
            m_destroyed = m_isFree = m_loop = false;
            m_interval = m_triggerTime = FP.Zero;
            m_inExeQueue = false;
            m_type = FTimerType.TimerTime;
            m_ownList = null;
        }

        // M100494 L0000-L0035
        public virtual void Destroy()
        {
            m_next = m_prev = null;
            m_sourceName = null;
            m_callAction = null;
            m_destroyed = m_isFree = true;
            m_loop = false;
            m_interval = m_triggerTime = FP.Zero;
            m_inExeQueue = false;
            m_type = FTimerType.TimerTime;
            m_ownList = null;
        }

        // M100495 L0000-L0001
        public FTimer() { }
    }
}
