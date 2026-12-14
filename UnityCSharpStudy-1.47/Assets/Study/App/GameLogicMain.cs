using C4Game;

// TypeID 23。這四個入口是靜態方法，不會自行收到 Unity 的訊息。
public static class GameLogicMain
{
    // 教學注入。四個方法 L0013 至 L0016 中的外部呼叫及取實例程序尚未還原。
    static GameApp app;
    public static void Attach(GameApp instance) => app = instance;

    // M193 L0000-L0021
    public static void Start() => app.Start();
    // M194 L0000-L0021
    public static void Update() => app.Update();
    // M195 L0000-L0021
    public static void LateUpdate() => app.LateUpdate();
    // M196 L0000-L0021
    public static void FixedUpdate() => app.FixedUpdate();
}
