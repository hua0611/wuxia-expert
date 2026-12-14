using System;
using System.Collections.Generic;

namespace C4Game
{
    // TypeID 1802。省略 Singleton<GameApp>，讓兩次實驗能各自建立獨立的清單。
    public class GameApp
    {
        // F10822 在這版的實例偏移 0x10。M18439 L0028 寫入，這裡改在建構時初始化。
        private List<ILogicSys> m_listLogicMgr = new List<ILogicSys>();

        // M18430 L0000-L0170
        protected bool AddLogicSys(ILogicSys logicSys)
        {
            // L0041 的函式名未解出。依傳入的清單、物件和傳回布林值推測為 Contains。
            if (m_listLogicMgr.Contains(logicSys)) return false;
            // L0101 經介面第 0 槽呼叫。失敗不加入。兩個失敗分支的外部訊息均省略。
            if (!logicSys.OnInit()) return false;
            m_listLogicMgr.Add(logicSys);
            return true;
        }

        // M18431 L0000-L0066
        public void Start()
        {
            int count = m_listLogicMgr.Count;
            for (int i = 0; i < count; i++) m_listLogicMgr[i].OnStart();
        }

        // M18432 L0000-L0066
        public void Update()
        {
            // L0021 只讀取一次長度。這一輪中新加入的系統，下次 Update 才有機會執行。
            int count = m_listLogicMgr.Count;
            for (int i = 0; i < count; i++)
            {
                // L0047 / L0052 的 3 對應 ILogicSys.OnUpdate，L0057 才真正呼叫。
                m_listLogicMgr[i].OnUpdate();
            }
        }

        // M18433 L0000-L0066
        public void LateUpdate()
        {
            int count = m_listLogicMgr.Count;
            for (int i = 0; i < count; i++) m_listLogicMgr[i].OnLateUpdate();
        }

        // M18434 L0000-L0066
        public void FixedUpdate()
        {
            int count = m_listLogicMgr.Count;
            for (int i = 0; i < count; i++) m_listLogicMgr[i].OnFixedUpdate();
        }

        // M18437 L0000-L0066
        public void Destroy()
        {
            int count = m_listLogicMgr.Count;
            for (int i = 0; i < count; i++) m_listLogicMgr[i].OnDestroy();
        }

        // M18438 L0000-L0079
        public void OnApplicationPause(bool pause)
        {
            int count = m_listLogicMgr.Count;
            for (int i = 0; i < count; i++) m_listLogicMgr[i].OnApplicationPause(pause);
            // L0067 起還有一次外部轉呼叫，名稱和副作用未知，這裡不實作。
        }

        // 教學入口。取代原本由 RegistAllSystem 組裝系統的工作。
        public bool Register(ILogicSys system) => AddLogicSys(system ?? throw new ArgumentNullException(nameof(system)));
    }
}
