using System;
using UnityEngine;
using SixFlows.Replay;
using SixFlows.Tour;

namespace SixFlows
{
    // An independent inspector for the notification replay, in a scene with no game assets.
    public sealed class SessionView : MonoBehaviour
    {
        Scenario replay;
        TourCatalog tables;
        Vector2 scroll;
        string status;
        static string Data(string name)
        {
            var input=Resources.Load<TextAsset>(name);
            if (!input) throw new InvalidOperationException("Missing resource "+name);
            return input.text;
        }
        public static string Verify() => StudyRunner.Run(Data("Levels"),Data("Slots"),Data("Vectors"));
        void Start()
        {
            tables=new TourCatalog(Data("Levels"),Data("Slots"));
            Restart();
        }
        void Restart()
        {
            replay=new Scenario(tables);
            scroll=Vector2.zero;
            status="Ready. All account events and replies are synthetic.";
        }
        void Step(bool all)
        {
            try
            {
                do { if (!replay.Advance()) break; } while (all);
                scroll.y=100000;
                status="Integration assertions passed    "+replay.Passed;
            }
            catch (Exception e) { status=e.Message; Debug.LogException(e); }
        }
        void OnGUI()
        {
            if (replay==null) return;
            float scale=Mathf.Clamp(Mathf.Min(Screen.width/820f, Screen.height/540f),0.65f,2f);
            GUI.matrix=Matrix4x4.Scale(new Vector3(scale,scale,1));
            float w=Screen.width/scale, h=Screen.height/scale;
            var title=new GUIStyle(GUI.skin.label){fontSize=24,fontStyle=FontStyle.Bold};
            var note=new GUIStyle(GUI.skin.label){fontSize=14,wordWrap=true,padding=new RectOffset(10,10,7,7)};
            var button=GUILayout.Height(36);
            GUILayout.BeginArea(new Rect(24,18,w-48,h-36));
            GUI.contentColor=new Color(.45f,.91f,.83f);
            GUILayout.Label("SIX FLOWS    /    1.47      +      OFFLINE REPLAY",title);
            GUI.contentColor=Color.white;
            GUILayout.Label("Real table data    /    Synthetic state    /    No network    /    Step "+replay.Step+" of "+Scenario.Length,note);
            GUILayout.BeginHorizontal();
            if (GUILayout.Button("Reset",button)) Restart();
            GUI.enabled=replay.Step<Scenario.Length;
            if (GUILayout.Button("Next notification group",button)) Step(false);
            if (GUILayout.Button("Run to end",button)) Step(true);
            GUI.enabled=true;
            if (GUILayout.Button("Check all",button))
            {
                try
                {
                    var result=Verify();
                    Debug.Log(result);
                    status="All checks passed. Open Console to see the complete run.";
                }
                catch(Exception e){status=e.Message;Debug.LogException(e);}
            }
            GUILayout.EndHorizontal();
            var p=replay.Player;
            string state=p==null?"No snapshot yet. Start with the first notification.":
                $"Session {p.Label}    /    Daily tasks {p.Missions.Daily.Count}    /    Activity points {p.Chests.Points}    /    Reminder {p.DailyRed}    /    Bag updates {p.Bag.FarmRefreshes}";
            GUILayout.Label(state,note);
            scroll=GUILayout.BeginScrollView(scroll,GUI.skin.box,GUILayout.ExpandHeight(true));
            foreach(string row in replay.Log) GUILayout.Label(row,note);
            GUILayout.EndScrollView();
            GUILayout.Label(status,note);
            GUILayout.EndArea();
        }
    }
}
