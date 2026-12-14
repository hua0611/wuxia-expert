namespace C4Game
{
    // TypeID 1805。介面定義了每個系統的共同入口，右邊標註方法 ID 和介面槽位。
    public interface ILogicSys
    {
        bool OnInit();                       // 18449 · 0
        void OnDestroy();                    // 18450 · 1
        void OnStart();                      // 18451 · 2
        void OnUpdate();                     // 18452 · 3
        void OnLateUpdate();                 // 18453 · 4
        void OnFixedUpdate();                // 18454 · 5
        void OnRoleLogout();                 // 18455 · 6
        void OnRoleLogin();                  // 18456 · 7
        void OnApplicationPause(bool pause); // 18457 · 8
    }
}
