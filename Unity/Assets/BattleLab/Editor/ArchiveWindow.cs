using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Linq;
using System.Text;

using UnityEngine;
using UnityEditor;

namespace BattleStudy.EditorTools
{
    public sealed class ArchiveWindow : EditorWindow
    {
        static readonly string[] Tabs={"方法","類別","欄位","列舉","資源","表格"};
        static readonly string[] Files={"Metadata/methods.tsv","Metadata/types.tsv","Metadata/fields.tsv","Metadata/enums.tsv","Bundles/catalog.tsv"};
        const int PageSize=16;
        int tab, page, selected=-1, part, treeCount;
        string search="", error="", detail="", selectedFile="", tableSearch="";
        string[] source=Array.Empty<string>();
        string[] header=Array.Empty<string>();
        string[][] matches=Array.Empty<string[]>();
        string[] code=Array.Empty<string>();
        readonly Dictionary<string,string> types=new Dictionary<string,string>();
        readonly HashSet<string> trees=new HashSet<string>();
        Vector2 scroll,detailScroll;

        [MenuItem("Battle Lab/Reference Explorer",false,3)]
        public static void Open()=>OpenAt(0,"99607");
        public static void OpenAt(int index,string query)
        {
            var w=GetWindow<ArchiveWindow>("資料索引");
            w.minSize=new Vector2(440,440);
            w.Load(index,query);w.Show();
        }
        void OnEnable()=>Load(tab,search);
        static IEnumerable<string> Tables()
        {
            foreach(string root in new[]{ Path.Combine(Paths147.Repo,"data","1.47"),Paths147.Reference("Study"),Paths147.Reference("Client"),Path.Combine(Application.dataPath,"BattleLab","Resources","Study") })
                if(Directory.Exists(root))
                    foreach(string file in Directory.EnumerateFiles(root,"*",SearchOption.AllDirectories))
                        if(new[]{".csv",".tsv",".json",".jsonl"}.Contains(Path.GetExtension(file)))
                            yield return file;
        }
        void Load(int index,string query)
        {
            tab=index;search=query;error="";header=Array.Empty<string>();
            try
            {
                if(types.Count==0)
                    foreach(var line in File.ReadLines(Paths147.Reference(Files[1])).Skip(1))
                    {
                        var x=line.Split('\t'); types[x[0]]=x[2];
                    }
                if(tab==4 && trees.Count==0)
                    foreach(var line in File.ReadLines(Paths147.Reference("Bundles/trees.tsv")).Skip(1))trees.Add(line.Split('\t')[0]);
                if(tab==5)source=Tables().OrderBy(x=>x).Select(x=>x.Substring(Paths147.Repo.Length+1)).ToArray();
                else
                {
                    var lines=Paths147.Lines(Files[tab]);
                    header=lines[0].Split('\t');source=lines.Skip(1).ToArray();
                }
                Filter();
            }
            catch(Exception e){error=e.Message;}
        }
        static bool Contains(string input,string term)=>input.IndexOf(term,StringComparison.OrdinalIgnoreCase)>=0;
        void Filter()
        {
            try
            {
                error="";var key=search.Trim();
                bool typeQuery=key.StartsWith("type:",StringComparison.OrdinalIgnoreCase);
                bool byId=int.TryParse(key,out _);
                var list=new List<string[]>();
                foreach(var text in source)
                {
                    string[] x=null;
                    if(tab==0||tab==2)
                    {
                        int first=text.IndexOf('\t'),end=text.IndexOf('\t',first+1);
                        string owner=text.Substring(first+1,end-first-1);
                        if(typeQuery){if(owner!=key.Substring(5))continue;}
                        else if(byId){if(!text.StartsWith(key+"\t",StringComparison.Ordinal))continue;}
                        else if(!Contains(text,key)&&!Contains(types[owner],key))continue;
                    }
                    else if(tab==1 && byId){if(!text.StartsWith(key+"\t",StringComparison.Ordinal))continue;}
                    else if(!Contains(text,key))continue;
                    x=text.Split('\t');list.Add(x);
                }
                matches=list.ToArray();treeCount=tab==4?matches.Count(x=>trees.Contains(x[0])):0;page=0;scroll=Vector2.zero;ClearSelection();
                if(matches.Length>0)Select(0);
            }
            catch(Exception ex){error=ex.Message;}
        }
        void ClearSelection(){selected=-1;part=0;code=Array.Empty<string>();detail="";selectedFile="";}
        void Select(int n)
        {
            ClearSelection();selected=n;detailScroll=Vector2.zero;
            try
            {
                var x=matches[n];
                if(tab==5)
                {
                    selectedFile=Path.Combine(Paths147.Repo,x[0]);tableSearch="";
                    LoadTable();return;
                }
                var b=new StringBuilder();
                if(tab==0||tab==2)b.AppendLine(types[x[1]]);
                for(int i=0;i<header.Length;i++) if(x[i].Length>0)b.AppendLine(header[i]+"   "+x[i]);
                detail=b.ToString();
                if(tab==0 && x[5]!="" && x[5]!="-")
                {
                    selectedFile=Path.Combine(Paths147.Repo,"battle","arm64",Path.GetFileName(x[5]));
                    code=File.ReadLines(selectedFile).Skip(int.Parse(x[6])-1).Take(int.Parse(x[4])+1).ToArray();
                }
                else if(tab==1)
                    code=File.ReadLines(Paths147.Reference("Metadata/members.tsv")).Skip(1).Where(t=>t.Split('\t')[2]==x[0]).ToArray();
            }
            catch(Exception e){detail=e.Message;}
        }
        void LoadTable()
        {
            part=0;detailScroll=Vector2.zero;
            var hits=new List<string>();int n=0;
            using(var sr=new StreamReader(selectedFile,Encoding.UTF8))
            {
                for(string s;(s=sr.ReadLine())!=null;)
                {
                    n++;
                    if(!Contains(s,tableSearch))continue;
                    hits.Add(n+"   "+(s.Length>2000?s.Substring(0,2000)+" …":s));
                    if(hits.Count==300)break;
                }
            }
            code=hits.ToArray();detail="按文字行搜尋，預覽前 300 行，每行最多 2,000 字元。";
        }
        string Label(string[] x)
        {
            if(tab==5)return x[0];
            if(tab==1)return x[0]+"   "+x[2]+"    "+x[1];
            if(tab==4)return (trees.Contains(x[0])?"◆  ":"     ")+x[0]+"   "+x[2]+"   "+x[x.Length-1];
            if(tab==3)return x[2]+"."+x[3]+"  =  "+x[5];
            return x[0]+"   "+types[x[1]]+"   "+x[2];
        }
        static int Pager(int current,int total)
        {
            GUILayout.BeginHorizontal();
            if(GUILayout.Button("◀",GUILayout.Width(44)))current=Math.Max(0,current-1);
            GUILayout.Label((current+1)+" / "+total,GUILayout.Width(98));
            if(GUILayout.Button("▶",GUILayout.Width(44)))current=Math.Min(total-1,current+1);
            GUILayout.EndHorizontal();
            return current;
        }
        static IEnumerable<string> ReadTrees()
        {
            using var f=File.OpenRead(Paths147.Reference("Bundles/trees.jsonl.gz"));
            using var gz=new GZipStream(f,CompressionMode.Decompress);
            using var reader=new StreamReader(gz);
            for(string row;(row=reader.ReadLine())!=null;)yield return row;
        }

        static string Tree(string id)
        {
            string prefix="{\"id\":\""+id+"\"";
            return ReadTrees().FirstOrDefault(line=>line.StartsWith(prefix,StringComparison.Ordinal)) ??
                throw new InvalidDataException("查無階層 "+id);
        }

        internal static void VerifyTree()
        {
            if(HierarchyImporter.Materialize(Tree("6cc02a4714c6"),false)!=20)
                throw new InvalidDataException("角色階層驗證失敗");
        }

        void BatchSave()
        {
            var ids=new HashSet<string>(matches.Select(x=>x[0]).Where(trees.Contains));
            int total=ids.Count;
            if(total==0)return;
            if(!EditorUtility.DisplayDialog("建立階層 Prefab",
                $"會在 Assets/Generated/Trees 建立 {total} 份空白階層。已儲存的檔案會保留。","建立","取消"))return;
            try
            {
                foreach(var line in ReadTrees())
                {
                    // pack_trees.py writes the 12-character bundle ID at a fixed offset.
                    string id=line.Substring(7,12);
                    if(!ids.Contains(id))continue;
                    if(EditorUtility.DisplayCancelableProgressBar("建立 Prefab",id,(total-ids.Count)/(float)total))return;
                    HierarchyImporter.Materialize(line,true);
                    ids.Remove(id);
                    if(ids.Count==0)break;
                }
                if(ids.Count!=0)throw new InvalidDataException($"缺 {ids.Count} 份階層。");
            }
            catch(Exception e){EditorUtility.DisplayDialog("無法輸出",e.Message,"關閉");}
            finally
            {
                EditorUtility.ClearProgressBar();
                Debug.Log($"已建立 {total-ids.Count} / {total} 份階層 Prefab。");
            }
        }
        void OnGUI()
        {
            int t=GUILayout.Toolbar(tab,Tabs);
            if(t!=tab){Load(t,"");GUIUtility.ExitGUI();}
            GUILayout.BeginHorizontal();
            GUI.SetNextControlName("studyQuery");search=EditorGUILayout.TextField(search);
            bool submit=Event.current.type==EventType.KeyDown && Event.current.keyCode==KeyCode.Return && GUI.GetNameOfFocusedControl()=="studyQuery";
            if(GUILayout.Button("搜尋",GUILayout.Width(64))||submit){Filter();GUI.FocusControl(null);}
            if(GUILayout.Button("重讀",GUILayout.Width(64)))Load(tab,search);
            GUILayout.EndHorizontal();
            if(error!=""){EditorGUILayout.HelpBox(error,MessageType.Error);return;}
            GUILayout.Label(matches.Length+" 筆   "+(tab==4?"◆ 可匯入已整理的階層，其他請參閱本機匯出說明":tab==5?"先找檔名，再查表內文字":"輸入名稱、方法 ID，或用 type:14767 查同一類別成員"),EditorStyles.miniLabel);
            int p=Pager(page,Math.Max(1,(matches.Length+PageSize-1)/PageSize));
            if(p!=page){page=p;scroll=Vector2.zero;Select(p*PageSize);}
            scroll=GUILayout.BeginScrollView(scroll,GUILayout.Height(Math.Min(230,position.height*.30f)));
            for(int i=page*PageSize;i<Math.Min(matches.Length,(page+1)*PageSize);i++)
                if(GUILayout.Button((selected==i?"●   ":"     ")+Label(matches[i]),EditorStyles.miniButton,GUILayout.Height(22)))Select(i);
            GUILayout.EndScrollView();
            if(selected<0||selected>=matches.Length)return;
            var x=matches[selected];
            if(tab<3)
            {
                GUILayout.BeginHorizontal();
                string id=x[tab==1?0:1];
                if(GUILayout.Button("類別")){Load(1,id);GUIUtility.ExitGUI();}
                if(GUILayout.Button("同類方法")){Load(0,"type:"+id);GUIUtility.ExitGUI();}
                if(GUILayout.Button("同類欄位")){Load(2,"type:"+id);GUIUtility.ExitGUI();}
                GUILayout.EndHorizontal();
            }
            if(tab==5)
            {
                GUILayout.BeginHorizontal();
                tableSearch=EditorGUILayout.TextField(tableSearch);
                if(GUILayout.Button("查表內文字",GUILayout.Width(105)))LoadTable();
                GUILayout.EndHorizontal();
            }
            if(tab==4)
            {
                if(GUILayout.Button("複製資源 ID"))EditorGUIUtility.systemCopyBuffer=x[0];
                if((x[2]=="ui"||x[2]=="battleground")&&GUILayout.Button("開啟版面工具"))
                    LayoutBrowser.OpenAt(x[2]=="ui"?0:1,x[0]);
                if(x[12]!="0"&&GUILayout.Button("查看這份資源的動畫"))LayoutBrowser.OpenAt(2,x[0]);
                if(x[2]=="base"&&x[5]!="0"&&GUILayout.Button("選取對應場景"))
                    EditorGUIUtility.PingObject(AssetDatabase.LoadAssetAtPath<SceneAsset>(
                        "Assets/BattleLab/RecoveredScenes/BaseLayout"+(x[0]=="d3f4aefeea54"?"0":"1")+".unity"));
                if(treeCount>0&&GUILayout.Button($"批次產生符合搜尋的 {treeCount} 份階層 Prefab"))BatchSave();
                if(trees.Contains(x[0]) && GUILayout.Button("將階層加入目前場景（可復原）"))
                {
                    try {int count=HierarchyImporter.ImportJson(Tree(x[0]));Debug.Log($"已匯入 {count} 個節點。可使用 Undo。");}
                    catch(Exception e){EditorUtility.DisplayDialog("無法匯入",e.Message,"關閉");}
                }
            }
            if(selectedFile!="" && GUILayout.Button("顯示原檔位置"))EditorUtility.RevealInFinder(selectedFile);
            if(code.Length>0)part=Pager(part,(code.Length+39)/40);
            detailScroll=GUILayout.BeginScrollView(detailScroll);
            EditorGUILayout.LabelField(detail,EditorStyles.wordWrappedLabel);
            if(tab==0&&code.Length==0)EditorGUILayout.HelpBox("目前只有方法簽名，沒有此方法的原生指令。",MessageType.None);
            for(int i=40*part;i<Math.Min(code.Length,40*part+40);i++)
                EditorGUILayout.LabelField(code[i],EditorStyles.wordWrappedLabel);
            GUILayout.EndScrollView();
        }
    }
}
