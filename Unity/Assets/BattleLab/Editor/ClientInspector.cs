using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using UnityEditor;
using UnityEngine;

namespace BattleStudy.EditorTools
{
    public sealed class ClientInspector : EditorWindow
    {
        static readonly string[] Pages={"流程","敵人 AI","Buff","局外養成","通訊欄位"};
        static readonly string[] Topics={"Flow","AI","Effects","Ledger","Contracts"};
        static readonly string[] Hints={
            "輸入方法 ID，核對角色與直接呼叫。整體順序是研究用分段。",
            "選敵人編號。以下假設移動與技能可立即完成，每幀取樣 0.5。",
            "按識別碼重播單一 Buff。傷害為指定輸入下的基值。",
            "按卡池編號查預覽與保底欄，另附裝備和任務的獨立測試。",
            "輸入客戶端型別名稱或 TypeID。這些欄位不代表線上編碼或伺服器資料表。"
        };
        static readonly string[][] Samples={
            new[]{"2044","1803","102046","102105","2059"},
            new[]{"136322","101102","101131"},
            new[]{"312021","3058","1104"},
            new[]{"500","503","901"},
            new[]{"7731","7960","10453","7923","10512"}
        };
        int tab, hz=30, again=15;
        float distance=2.5f, health=1;
        string query="2044", result="";
        Vector2 scroll;

        [MenuItem("Battle Lab/Client Inspector",false,2)]
        public static void Open()
        {
            var w=GetWindow<ClientInspector>("流程與規則");
            w.minSize=new Vector2(450,400);
            w.Show();
        }
        void OnEnable()=>Refresh();
        static IEnumerable<string[]> Rows(string name) =>
            File.ReadLines(Paths147.Reference("Client/"+name+".tsv")).Skip(1).Select(s=>s.Split('\t'));

        static string Flow(string id)
        {
            var s=new StringBuilder();
            var row=Rows("Flow/milestones").FirstOrDefault(x=>x[3]==id);
            if(row!=null)s.AppendLine($"{row[0]}   {row[2]}.{row[4]}   #{id}");
            foreach(var call in Rows("Flow/calls").Where(x=>x[0]==id || x[4]==id))
                s.AppendLine($"#{call[0]}  {call[1]}    {call[2]} {call[3]}\n    →  #{call[4]}  {call[5]}");
            if(s.Length==0)s.AppendLine("流程索引中查無此 ID。可到 Reference Explorer 查全體方法。");
            s.AppendLine("\n可查的流程節點");
            foreach(var g in Rows("Flow/milestones").GroupBy(x=>x[0]))
            {
                s.AppendLine("\n"+g.Key);
                foreach(var m in g)s.AppendLine($"  {m[3]}   {m[2]}.{m[4]}");
            }
            return s.ToString();
        }

        static string Contract(string input)
        {
            var matches=Rows("Contracts/types").Where(x=>x[0]==input || x[1].IndexOf(input,StringComparison.OrdinalIgnoreCase)>=0).ToArray();
            if(matches.Length==0)return "查無已整理的型別。";
            var fields=Rows("Contracts/fields").ToLookup(x=>x[0]);
            var links=Rows("Contracts/links").ToLookup(x=>x[0]);
            var s=new StringBuilder($"符合 {matches.Length} 筆，最多顯示 12 筆。\n");
            foreach(var t in matches.Take(12))
            {
                s.AppendLine($"\n#{t[0]}    {t[1]}    {t[2]} · {t[3]}    欄位 {t[7]} / {t[6]}");
                foreach(var f in fields[t[0]]) s.AppendLine($"    {f[4]}    {f[3]}"+(f[5]=="-"?"":"   →  #"+f[5]));
                foreach(var m in links[t[0]]) s.AppendLine($"↳   方法 {m[4]}    {m[3]}.{m[5]}   {m[6]}");
            }
            return s.ToString();
        }
        static string Enemy(int id,int fps,double range,double hp)
        {
            string root=Path.Combine(Paths147.Repo,"data","1.47","combat");
            var foe=File.ReadLines(Path.Combine(root,"enemies.csv")).Skip(1).Select(x=>x.Split(',')).FirstOrDefault(x=>x[0]==id.ToString());
            if(foe==null)return "無此主線怪物編號。";
            var skills=foe[5].Split(new[]{' '},StringSplitOptions.RemoveEmptyEntries).Select(int.Parse).ToArray();
            var line=File.ReadLines(Path.Combine(root,"ai-trees.jsonl")).ElementAt(int.Parse(foe[4])-1);
            var tree=JsonUtility.FromJson<AgentTree>(line);
            if(tree.root!=int.Parse(foe[3]))throw new InvalidDataException("AI root");
            var bot=new AgentRunner(tree);
            var input=new AgentFrame {Delta=1.0/fps,Distance=range,HealthRatio=hp,AtDestination=true,SkillFinished=true,Draw=()=>0.5};
            var s=new StringBuilder($"{foe[1]}  #{id}  →  AI {tree.root}\n技能 {foe[5]}   開場 Buff {foe[7]}\n");
            int entries=0;
            for(int i=1;i<=fps*10 && !bot.Finished;i++)
            {
                var a=bot.Step(input);
                if(!a.Started)continue;
                s.AppendLine($"+{i}   節點 {a.Node}   {a.Kind}"+(a.SkillSlot>0?$"    槽 {a.SkillSlot} → {a.SkillId(skills)}":""));
                if(++entries>=80)break;
            }
            return s.Append("只列前 10 秒最多 80 個動作起點。").ToString();
        }

        internal static void Verify()
        {
            if(!Flow("2044").Contains("2045") || !Contract("7731").Contains("EnsureCnt") ||
               !Enemy(136322,30,2.5,1).Contains("910372") ||
               !EffectLab.Replay(Paths147.Repo).Contains("2199") ||
               !LedgerLab.Replay(Paths147.Repo).Contains("20802"))
                throw new InvalidDataException("Client inspector verification");
            var file=Resources.Load<TextAsset>("ClientMain");
            if(file==null)throw new InvalidDataException("Missing ClientMain");
            using var bytes=new MemoryStream(file.bytes,false);
            if(ClientWave.Read(bytes)[100101].Length!=63)throw new InvalidDataException("ClientMain");
        }

        void Refresh()
        {
            scroll=Vector2.zero;
            try
            {
                string q=query.Trim();
                if(q.Length==0) {result="請輸入查詢值。";return;}
                if(tab==0)result=Flow(q);
                else if(tab==4)result=Contract(q);
                else if(!int.TryParse(q,out int id)) result="請輸入整數編號。";
                else if(tab==1)result=Enemy(id,hz,distance,health);
                else if(tab==2)result=EffectLab.Replay(Paths147.Repo,id,hz,hz*6,again);
                else result=LedgerLab.Replay(Paths147.Repo,id);
            }
            catch(Exception e){result=e.Message;}
        }
        void OnGUI()
        {
            int choice=GUILayout.Toolbar(tab,Pages);
            if(choice!=tab){tab=choice;query=Samples[tab][0];Refresh();GUIUtility.ExitGUI();}
            EditorGUILayout.HelpBox(Hints[tab],MessageType.Info);
            GUILayout.BeginHorizontal();
            foreach(string id in Samples[tab])if(GUILayout.Button(id)){query=id;Refresh();}
            GUILayout.EndHorizontal();
            if(tab==1||tab==2)
            {
                hz=EditorGUILayout.IntPopup("每秒邏輯幀",hz,new[]{"15","30"},new[]{15,30});
                if(tab==1)
                {
                    distance=EditorGUILayout.Slider("目標距離",distance,0,40);
                    health=EditorGUILayout.Slider("生命比例",health,0,1);
                }
                else again=EditorGUILayout.IntSlider("第幾幀重新附加",again,1,hz*5);
            }
            GUILayout.BeginHorizontal();
            query=EditorGUILayout.TextField(query);
            if(GUILayout.Button("查詢／重跑",GUILayout.Width(100)))Refresh();
            if(GUILayout.Button("表格",GUILayout.Width(60)))ArchiveWindow.OpenAt(5,"Client"+Path.DirectorySeparatorChar+(tab==3?"Progression":Topics[tab]));
            if(GUILayout.Button("說明",GUILayout.Width(60)))EditorUtility.RevealInFinder(Paths147.Reference("Client/"+Topics[tab]+"/README.md"));
            GUILayout.EndHorizontal();
            if((tab==0||tab==4) && GUILayout.Button(tab==0?"查方法與指令":"查完整型別索引"))ArchiveWindow.OpenAt(tab==0?0:1,query);
            scroll=EditorGUILayout.BeginScrollView(scroll);
            foreach(string line in result.Split('\n'))EditorGUILayout.LabelField(line,EditorStyles.wordWrappedLabel);
            EditorGUILayout.EndScrollView();
        }
    }
}
