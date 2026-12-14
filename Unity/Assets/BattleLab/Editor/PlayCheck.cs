// Editor-only smoke test. Run from Battle Lab > Verify Play Mode.
using System;
using System.Reflection;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace BattleStudy.EditorTools
{
    [InitializeOnLoad]
    public static class PlayCheck
    {
        const string Key = "BattleLab147.Smoke.";
        const BindingFlags Private = BindingFlags.Instance | BindingFlags.NonPublic;
        static bool Active => SessionState.GetBool(Key + "active", false);

        static PlayCheck()
        {
            EditorApplication.update += Poll;
            Application.logMessageReceived += Log;
        }

        static void Log(string text, string trace, LogType kind)
        {
            if (Active && kind != LogType.Log && kind != LogType.Warning &&
                SessionState.GetString(Key + "error","") == "")
                SessionState.SetString(Key + "error", text);
        }

        [MenuItem("Battle Lab/Verify Play Mode")]
        public static void Run()
        {
            if (Active || EditorApplication.isPlayingOrWillChangePlaymode)
                throw new InvalidOperationException("Stop Play Mode before starting.");
            if (!Application.isBatchMode && !EditorSceneManager.SaveCurrentModifiedScenesIfUserWantsTo()) return;
            SessionState.SetString(Key + "error", "");
            SessionState.SetBool(Key + "active", true);
            SessionState.SetInt(Key + "phase", 0);
            SessionState.SetFloat(Key + "deadline", (float)EditorApplication.timeSinceStartup + 180f);
            try
            {
                ProjectCheck.Run();
                EditorSceneManager.OpenScene(StudyHub.Scene, OpenSceneMode.Single);
                Debug.Log("[BattleLab] Editor checks completed. Entering Play Mode.");
                EditorApplication.EnterPlaymode();
            }
            catch (Exception e) { End(e.ToString()); }
        }

        static void Poll()
        {
            if (!Active) return;
            try
            {
                var error = SessionState.GetString(Key + "error", "");
                if (error != "") { End(error); return; }
                if (EditorApplication.timeSinceStartup > SessionState.GetFloat(Key + "deadline", 0))
                    throw new TimeoutException("Waiting for real Play Mode frames or first shot");
                if (!EditorApplication.isPlaying || !Application.isPlaying || Time.frameCount < 3) return;
                if (SceneManager.GetActiveScene().path != StudyHub.Scene)
                    throw new Exception("Unexpected active scene");
                var component = UnityEngine.Object.FindObjectOfType<BattleConsole>();
                if (component == null || !component.isActiveAndEnabled || Camera.main == null)
                    throw new Exception("Missing console or MainCamera");
                var type = typeof(BattleConsole);
                var trial = (Trial)type.GetField("trial", Private).GetValue(component);
                if (trial == null || trial.Hero.Id != 4003 || trial.Hero.Star != 6 || trial.Hero.Level != 1)
                    throw new Exception("Awake, CSV load or hero selection failed");
                int phase = SessionState.GetInt(Key + "phase", 0);
                if (phase == 0)
                {
                    StartTrial(component, 40, 1);
                    return;
                }
                if (trial.Fired < 1) return;
                int skill = phase == 1 ? 403111 : 403211;
                var expected = "+39 幀   #1   技能 " + skill + "   ";
                if (trial.Fired != 1 || trial.ActualSkill != skill || !trial.Log[0].StartsWith(expected, StringComparison.Ordinal))
                    throw new Exception("Unexpected shot " + string.Join(", ", trial.Log));
                Debug.Log("[BattleLab] Unity frame " + Time.frameCount + " / " + trial.Log[0]);
                if (phase == 1) StartTrial(component, 41, 2);
                else End(null);
            }
            catch (Exception e) { End(e.ToString()); }
        }

        static void StartTrial(BattleConsole component, int cut, int phase)
        {
            var type = typeof(BattleConsole);
            type.GetField("reduction", Private).SetValue(component, cut);
            type.GetMethod("ResetTrial", Private).Invoke(component, null);
            SessionState.SetInt(Key + "phase", phase);
            // Actual MonoBehaviour.Update advances the trial from this point.
            type.GetField("running", Private).SetValue(component, true);
        }

        static void End(string error)
        {
            SessionState.SetBool(Key + "active", false);
            if (error == null) Debug.Log("[BattleLab] PLAY PASS");
            else Debug.LogError("[BattleLab] PLAY FAIL " + error);
            if (Application.isBatchMode) EditorApplication.Exit(error == null ? 0 : 1);
            else if (EditorApplication.isPlayingOrWillChangePlaymode) EditorApplication.ExitPlaymode();
        }
    }
}
