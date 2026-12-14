using System;
using System.Collections.Generic;

namespace BattleCore
{
    // 型別 14905。教學版把 BattleSystem 的時間來源換成可手動控制的時鐘。
    public class FTimerMgr
    {
        private FTimerList m_runningList;
        private FTimerList m_delayRunningList;
        private FTimerList m_frameUpdateList;
        private FTimerList m_frameOnceUpdateList;
        private FTimer m_timer;

        // 教學用替代服務。物件池與時鐘的範圍限於當前管理器。
        private readonly Stack<FTimer> pool = new Stack<FTimer>();
        public FP Now { get; private set; } = FP.Zero;

        // 傳入累計時間。每呼叫一次就跑一個邏輯幀，即使時間沒有前進。
        public void AdvanceTo(FP time)
        {
            if (time < Now) throw new ArgumentOutOfRangeException(nameof(time));
            Now = time;
            FixedUpdate();
        }

        // M100502 L0000-L0001
        protected virtual bool OnInit() => true;

        // M100503 L0000-L0001
        protected virtual void OnDestroy() => DestroyTimer(ref m_timer);

        // M100504 L0000-L0117
        public void CreateLoopTimer(ref FTimer timer, string source, FP interval, Action timerAction)
        {
            // 活著的計時器不會被覆蓋。省略原本未解析的外部通知。
            if (!FTimer.IsNull(timer)) return;
            if (interval < FP.EN3) interval = FP.EN3;
            timer = AllocTimer(source, timerAction);
            timer.m_type = FTimerType.TimerTime;
            timer.m_loop = true;
            timer.m_interval = interval;
            m_runningList.AddSorted(timer, Now + interval);
        }

        // M100505 L0000-L0049
        public FTimer CreateOnceTimer(string source, FP elapse, Action timerAction)
        {
            FTimer timer = AllocTimer(source, timerAction);
            timer.m_type = FTimerType.TimerDelayTime;
            m_delayRunningList.AddSorted(timer, Now + elapse);
            return timer;
        }

        // M100506 L0000-L0074
        public void CreateLoopFrameTimer(ref FTimer timer, string source, Action timerAction)
        {
            if (!FTimer.IsNull(timer)) return;
            timer = AllocTimer(source, timerAction);
            timer.m_type = FTimerType.TimerFrameUpdate;
            // 每幀執行靠的是留在串列內，不需要設定 m_loop。
            m_frameUpdateList.AddTail(timer);
        }

        // M100507 L0000-L0016
        public FTimer CreateOnceFrameTimer(string source, Action timerAction)
        {
            FTimer timer = AllocTimer(source, timerAction);
            timer.m_type = FTimerType.TimerFrameOnceUpdate;
            m_frameOnceUpdateList.AddTail(timer);
            return timer;
        }

        // M100508 L0000-L0038
        public void DestroyTimer(ref FTimer timer)
        {
            if (FTimer.IsNull(timer)) return;
            timer.m_destroyed = timer.m_isFree = true;
            timer.m_callAction = null;
            // 如果已進入執行佇列，讓走訪該佇列的程式處理，避免中途切斷連結。
            if (!timer.m_inExeQueue)
            {
                switch (timer.m_type)
                {
                    case FTimerType.TimerTime: m_runningList.Remove(timer); break;
                    case FTimerType.TimerDelayTime: m_delayRunningList.Remove(timer); break;
                    case FTimerType.TimerFrameUpdate: m_frameUpdateList.Remove(timer); break;
                    case FTimerType.TimerFrameOnceUpdate: m_frameOnceUpdateList.Remove(timer); break;
                }
                TryFreeTimer(timer);
            }
            timer = null;
        }

        // M100509 L0000-L0011
        protected virtual void FixedUpdate()
        {
            UpdateTickTimer(m_delayRunningList);
            UpdateTickTimer(m_runningList);
            UpdateFrameTimer(m_frameUpdateList);
            UpdateOnceFrameTimer(m_frameOnceUpdateList);
        }

        // M100510 L0000-L0105
        private void UpdateTickTimer(FTimerList list)
        {
            FTimer ready = list.m_head;
            if (ready == null) return;
            FP now = Now;
            FTimer pending = ready;
            int dueCount = 0;
            while (pending != null && pending.m_triggerTime <= now)
            {
                pending.m_inExeQueue = true;
                pending = pending.m_next;
                dueCount++;
            }
            if (dueCount == 0) return;

            // 將到期的前半段整批切下來。回呼新增的計時器不會混入這一批。
            if (pending == null)
                list.Clear();
            else
            {
                pending.m_prev.m_next = null;
                pending.m_prev = null;
                list.m_head = pending;
                list.m_count -= dueCount;
            }

            while (ready != null)
            {
                FTimer timer = ready;
                ready = timer.m_next;
                timer.m_ownList = null;
                timer.m_next = timer.m_prev = null;
                if (!timer.m_destroyed)
                {
                    timer.m_callAction();
                    if (timer.m_loop && !timer.m_destroyed)
                    {
                        // 從本幀時間重新起算，跳幀時只觸發一次。
                        timer.m_inExeQueue = false;
                        list.AddSorted(timer, timer.m_interval + now);
                        continue;
                    }
                    DoDestroy(timer);
                }
                TryFreeTimer(timer);
            }
        }

        // M100511 L0000-L0030
        private void UpdateFrameTimer(FTimerList list)
        {
            FTimer timer = list.m_head;
            while (timer != null)
            {
                timer.m_inExeQueue = true;
                timer.m_callAction();
                // 回呼結束後才讀取下一個節點。所以本幀追加的節點也可能執行。
                FTimer next = timer.m_next;
                timer.m_inExeQueue = false;
                if (timer.m_destroyed)
                {
                    list.Remove(timer);
                    TryFreeTimer(timer);
                }
                timer = next;
            }
        }

        // M100512 L0000-L0040
        private void UpdateOnceFrameTimer(FTimerList list)
        {
            for (FTimer node = list.m_head; node != null; node = node.m_next)
            {
                node.m_inExeQueue = true;
                node.m_ownList = null;
            }
            FTimer timer = list.m_head;
            list.Clear();
            while (timer != null)
            {
                if (timer.m_destroyed)
                {
                    // 保留這個分支的原始行為。被前一個回呼取消的節點直接跳過。
                    timer = timer.m_next;
                    continue;
                }
                timer.m_callAction();
                FTimer next = timer.m_next;
                timer.m_inExeQueue = false;
                DoDestroy(timer);
                TryFreeTimer(timer);
                timer = next;
            }
        }

        // M100513 L0000-L0007
        private void DoDestroy(FTimer timer)
        {
            timer.m_destroyed = true;
            timer.m_callAction = null;
        }

        // M100514 L0000-L0031
        private FTimer AllocTimer(string source, Action timerAction)
        {
            FTimer timer = pool.Count == 0 ? new FTimer() : pool.Pop();
            timer.InitFromPool();
            timer.m_sourceName = source;
            timer.m_callAction = timerAction;
            return timer;
        }

        // M100515 L0000-L0032
        private void TryFreeTimer(FTimer timer)
        {
            if (!timer.m_isFree) return;
            timer.Destroy();
            pool.Push(timer);
        }

        // M100516 L0000-L0041
        public FTimerMgr()
        {
            m_runningList = new FTimerList();
            m_delayRunningList = new FTimerList();
            m_frameUpdateList = new FTimerList();
            m_frameOnceUpdateList = new FTimerList();
        }
    }
}
