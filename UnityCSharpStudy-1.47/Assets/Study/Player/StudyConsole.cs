using C4Game;
using UnityEngine;

namespace Study
{
    // 新寫的 Unity 示範元件。場景只需要一個實例。
    // 將 Unity 的畫面更新轉交給靜態入口。遊戲的邏輯幀由 BattleStep 管理。
    public sealed class StudyConsole : MonoBehaviour
    {
        private GameApp app;
        private FrameExperiment example;

        void Awake() => Load(15);
        void Start() => GameLogicMain.Start();
        void Update() => GameLogicMain.Update();
        void LateUpdate() => GameLogicMain.LateUpdate();
        void FixedUpdate() => GameLogicMain.FixedUpdate();
        void OnApplicationPause(bool pause) => app?.OnApplicationPause(pause);

        void OnDestroy()
        {
            app?.Destroy();
            GameLogicMain.Attach(null);
        }

        void Load(int rate)
        {
            bool restarting = example != null;
            app?.Destroy();
            app = new GameApp();
            example = new FrameExperiment(rate, () => Time.time);
            app.Register(example);
            GameLogicMain.Attach(app);
            if (restarting) GameLogicMain.Start();
        }

        static string Frame(uint id) => id == 0 ? "waiting" : "frame " + id;
        static void Label(float x, float y, string text, int size, Color color)
        {
            var style = new GUIStyle(GUI.skin.label) { fontSize = size, alignment = TextAnchor.MiddleLeft };
            style.normal.textColor = color;
            GUI.Label(new Rect(x, y, 710, size + 14), text, style);
        }

        void OnGUI()
        {
            if (example == null) return;
            var before = GUI.matrix;
            float scale = Mathf.Min(Screen.width / 800f, Screen.height / 548f);
            Vector3 margin = new Vector3((Screen.width - 800*scale)/2, (Screen.height - 548*scale)/2, 0);
            GUI.matrix = Matrix4x4.TRS(margin, Quaternion.identity, Vector3.one * scale);
            var mint = new Color(.39f,.91f,.76f);
            var muted = new Color(.66f,.76f,.84f);
            var step = example.Step;
            bool done = step.Context.IsBattleFinish;
            Label(38, 20, "C#   /   01     •     Q32.32     •     " + example.Rate + " Hz", 16, mint);
            Label(38, 54, "When does one second pass?", 32, Color.white);
            Label(38, 110, "Frame " + step.CurrFrameId + "      time.Raw = " + step.Context.time.Raw, 22, Color.white);
            Label(38, 147, "Threshold   4,294,967,296      /      difference   " +
                (step.Context.time.Raw - BattleCore.FP.One.Raw), 17, muted);
            var b = new GUIStyle(GUI.skin.button) { fontSize = 17 };
            if (GUI.Button(new Rect(38,205,125,42), "Reset 15 Hz", b)) Load(15);
            if (GUI.Button(new Rect(171,205,125,42), "Reset 30 Hz", b)) Load(30);
            bool prev = GUI.enabled;
            GUI.enabled = !done;
            if (GUI.Button(new Rect(304,205,119,42), "Step +1", b))
            {
                example.Running = false;
                example.Next();
            }
            if (GUI.Button(new Rect(431,205,173,42), "To 15 / 30", b))
            {
                example.Running = false;
                while (example.Step.CurrFrameId < example.Rate) example.Next();
            }
            if (GUI.Button(new Rect(612,205,139,42), example.Running ? "Pause" : "Run", b))
            {
                example.Step.RecoverFrameTime();
                example.Running = !example.Running;
            }
            GUI.enabled = prev;
            Label(38, 271, "WAVE", 15, muted);
            Label(285, 271, "ONCE TIMER", 15, muted);
            Label(532, 271, "AI WAIT", 15, muted);
            Label(38, 304, Frame(example.WaveFrame), 24, mint);
            Label(285, 304, Frame(example.TimerFrame), 24, mint);
            Label(532, 304, Frame(example.AiFrame), 24, mint);
            Label(38, 368, "LAST THREE SAMPLES", 14, muted);
            for (int i = 0; i < example.Trace.Count; i++)
                Label(38, 402 + i*31, example.Trace[i], 17, Color.white);
            if (example.Trace.Count == 0) Label(38, 402, "Use Step +1 or Run. Try both frame rates.", 17, muted);
            GUI.matrix = before;
        }
    }
}
