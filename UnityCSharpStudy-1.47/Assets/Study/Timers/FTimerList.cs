namespace BattleCore
{
    // 型別 14904。加入前節點必須已經脫離其他串列。
    public class FTimerList
    {
        public FTimer m_head;
        public FTimer m_tail;
        public int m_count;

        // M100496 L0000-L0015
        public void AddTail(FTimer node)
        {
            node.m_ownList = this;
            if (m_tail == null)
                m_head = node;
            else
            {
                m_tail.m_next = node;
                node.m_prev = m_tail;
            }
            m_tail = node;
            m_count++;
        }

        // M100497 L0000-L0015
        public void AddToHead(FTimer node)
        {
            node.m_ownList = this;
            if (m_head == null)
                m_tail = node;
            else
            {
                m_head.m_prev = node;
                node.m_next = m_head;
            }
            m_head = node;
            m_count++;
        }

        // M100498 L0000-L0060
        public void AddSorted(FTimer node, FP triggerTime)
        {
            node.m_triggerTime = triggerTime;
            // 從尾端找嚴格較早的節點。因此同一時刻到期的計時器，後加入的先執行。
            FTimer before = m_tail;
            while (before != null && !(before.m_triggerTime < triggerTime))
                before = before.m_prev;

            if (before == null)
            {
                AddToHead(node);
                return;
            }

            node.m_ownList = this;
            node.m_prev = before;
            node.m_next = before.m_next;
            if (node.m_next == null)
                m_tail = node;
            else
                node.m_next.m_prev = node;
            before.m_next = node;
            m_count++;
        }

        // M100499 L0000-L0024
        public void Remove(FTimer node)
        {
            FTimer next = node.m_next;
            FTimer prev = node.m_prev;
            node.m_ownList = null;
            if (prev != null) prev.m_next = next;
            if (next != null) next.m_prev = prev;
            node.m_next = node.m_prev = null;
            if (m_head == node) m_head = next;
            if (m_tail == node) m_tail = prev;
            m_count--;
        }

        // M100500 L0000-L0002
        public void Clear()
        {
            // 保留節點之間的連結，讓管理器可以從原本的第一個節點繼續走訪。
            m_head = m_tail = null;
            m_count = 0;
        }

        // M100501 L0000-L0001
        public FTimerList() { }
    }
}
