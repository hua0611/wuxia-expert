using System;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

namespace BattleStudy.EditorTools
{
    internal static class Paths147
    {
        public static string Project => Path.GetFullPath(Path.Combine(Application.dataPath,".."));
        public static string Repo => Path.GetFullPath(Path.Combine(Project,".."));
        public static string Reference(string file) => Path.Combine(Project,"Reference",file);
        public static string[] Lines(string file) => File.ReadAllLines(Reference(file));
    }

    public sealed class StudyHub : EditorWindow
    {
        internal const string Scene="Assets/BattleLab/Scenes/BattleLab.unity";
        Vector2 scroll;
        string result="";
        [MenuItem("Battle Lab/Start Here",false,0)]
        public static void Open()
        {
            var w=GetWindow<StudyHub>("戰鬥研究室");
            w.minSize=new Vector2(340,430);
            w.Show();
        }
        [MenuItem("Battle Lab/Open Lab Scene",false,1)]
        public static void Lab()=>OpenScene(Scene);
        static void OpenScene(string path)
        {
            if(EditorApplication.isPlayingOrWillChangePlaymode)
            {
                EditorUtility.DisplayDialog("研究室","請先結束播放模式。","確定");return;
            }
            if(EditorSceneManager.SaveCurrentModifiedScenesIfUserWantsTo()) EditorSceneManager.OpenScene(path);
        }
        void Link(string label,Action f)
        {
            if(GUILayout.Button(label,GUILayout.Height(29))) f();
        }
        void OnGUI()
        {
            scroll=EditorGUILayout.BeginScrollView(scroll);
            GUILayout.Space(10);
            GUILayout.Label("BATTLE  LAB     /     1.47",EditorStyles.boldLabel);
            EditorGUILayout.HelpBox("開啟研究場景後按 Play。先試慕楚 6 星，拖動蓄力縮減到 40% 和 41%，按「到下一擊」比較技能編號。",MessageType.Info);
            Link("01    開啟逐幀研究場景",Lab);
            Link("流程、AI、Buff、養成與通訊欄位",ClientInspector.Open);
            Link("02    關卡、怪物、出怪與 AI",StageWindow.Open);
            Link("03    類別、欄位與 ARM64 指令",()=>ArchiveWindow.OpenAt(0,"99607"));
            Link("04    版面、字級與動畫",LayoutBrowser.Open);
            Link("05    資源目錄與模型階層",()=>ArchiveWindow.OpenAt(4,"6cc02a4714c6"));
            Link("06    數值表與完整技能元素",()=>ArchiveWindow.OpenAt(5,""));
            Link("07    匯入本機階層 JSON",HierarchyImporter.Open);
            GUILayout.Space(10);
            GUILayout.Label("原始分包的兩個場景骨架",EditorStyles.boldLabel);
            EditorGUILayout.BeginHorizontal();
            for(int i=0;i<2;i++)
            {
                int sceneIndex=i;
                Link("BaseLayout"+i,()=>OpenScene("Assets/BattleLab/RecoveredScenes/BaseLayout"+sceneIndex+".unity"));
            }
            EditorGUILayout.EndHorizontal();
            EditorGUILayout.HelpBox("骨架保留節點與相機，畫面可能空白。切到 Hierarchy 查看物件。僅研究場景啟用重建的 C#。",MessageType.None);
            Link("驗證核心、資料、關卡與版面",()=>{
                try{ProjectCheck.Run();result="通過，詳細紀錄見 Console。";}
                catch(Exception e){result=e.Message;Debug.LogException(e);}
            });
            if(result!="")EditorGUILayout.HelpBox(result,MessageType.None);
            if(GUILayout.Button("開啟專案文件所在資料夾"))EditorUtility.RevealInFinder(Path.Combine(Paths147.Project,"README.md"));
            EditorGUILayout.EndScrollView();
        }
    }

    public static class ProjectCheck
    {
        public static void Run()
        {
            if(AssetDatabase.LoadAssetAtPath<SceneAsset>(StudyHub.Scene)==null)
                throw new InvalidDataException("Missing study scene");
            BattleChecks.Run(line=>Debug.Log(line));
            Debug.Log(BattleConsole.ReadData().Validate());
            StageWindow.Verify();
            LayoutBrowser.VerifyInEditor();
            ArchiveWindow.VerifyTree();
            ClientInspector.Verify();
            Debug.Log("Battle Lab verification passed.");
        }
    }
}
