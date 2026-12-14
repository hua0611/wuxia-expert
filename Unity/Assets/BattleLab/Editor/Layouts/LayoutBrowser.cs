// 2022.3 editor-only reconstruction. No source component or AnimationEvent is executed.
using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Linq;
using System.Text;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.SceneManagement;

namespace BattleStudy.EditorTools
{
    public sealed class LayoutBrowser : EditorWindow
    {
        [MenuItem("Battle Lab/Layout and Animation")]
        public static void Open() => GetWindow<LayoutBrowser>("版面與動畫").Show();

        internal static void OpenAt(int section, string source)
        {
            if (section < 0 || section >= Sections.Length)
                throw new ArgumentOutOfRangeException(nameof(section));
            var browser = GetWindow<LayoutBrowser>("版面與動畫");
            browser.tab = section;
            browser.query = source ?? "";
            browser.scroll = Vector2.zero;
            browser.Reload();
            browser.Show();
            browser.Repaint();
        }

#pragma warning disable CS0649
        [Serializable] class Catalog { public Entry[] rows; }
        [Serializable] class Entry { public string category, name, bundle, source; public int count, line; }
        [Serializable] class Tree { public string bundle; public Node[] nodes; }
        [Serializable] class Node
        {
            public string id, name, font, timing;
            public bool active;
            public int parent, layer;
            public float[] LocalPosition, LocalScale, LocalRotation;
            public float[] AnchorMin, AnchorMax, SizeDelta, Pivot, AnchoredPosition;
            public bool IsRect => AnchorMin != null && AnchorMin.Length == 2;
        }
        [Serializable] class ClipData
        {
            public string bundle, id, name;
            public float fps, start, stop, begin, rate;
            public int frames;
            public float[] events;
            public Channel[] curves;
        }
        [Serializable] class Channel
        {
            public string label, kind, path, prop;
            public float[] values, times;
            public float Time(int index, ClipData clip) =>
                kind=="constant" ? clip.start : kind=="dense" ? clip.begin + index / clip.rate : times[index];
        }
#pragma warning restore CS0649
        static readonly string[] Names = {"介面", "戰場", "動畫"};
        static readonly string[] Sections = {"ui", "battleground", "clip"};
        static string InputPath(string file) =>
            Path.GetFullPath(Path.Combine(Application.dataPath, "..", "Reference", "Layouts", file));
        const string Output = "Assets/Generated/Layouts";
        Entry[] entries, matches;
        Vector2 scroll;
        int tab, index, selection, sample;
        string query = "", message, error, rowJson;
        Tree tree;
        ClipData clip;
        string[] labels;

        void OnEnable() => Reload();

        void Reload()
        {
            try
            {
                error = null;
                entries = JsonUtility.FromJson<Catalog>(File.ReadAllText(InputPath("index.json"))).rows;
                Filter();
            }
            catch(Exception e) { error = e.Message; }
        }

        static IEnumerable<string> ReadRows(bool animations)
        {
            string file = animations ? "clips.jsonl.gz" : "hierarchy.jsonl.gz";
            using var input = File.OpenRead(InputPath(file));
            using var gzip = new GZipStream(input, CompressionMode.Decompress);
            using var reader = new StreamReader(gzip, Encoding.UTF8);
            string line;
            while ((line=reader.ReadLine())!=null) yield return line;
        }

        void Filter()
        {
            matches = entries.Where(e=>e.category==Sections[tab] &&
                (e.name.IndexOf(query,StringComparison.OrdinalIgnoreCase)>=0 ||
                 e.source.IndexOf(query,StringComparison.OrdinalIgnoreCase)>=0 ||
                 e.bundle.IndexOf(query,StringComparison.OrdinalIgnoreCase)>=0)).ToArray();
            SelectEntry(0);
        }

        static Tree DecodeTree(string line)
        {
            var t=JsonUtility.FromJson<Tree>(line);
            if (t.nodes==null || t.nodes.Length==0) throw new InvalidDataException("版面缺少節點");
            for (int i=0;i<t.nodes.Length;i++)
                if(t.nodes[i].parent < -1 || t.nodes[i].parent >= i)
                    throw new InvalidDataException("父節點順序有誤");
            return t;
        }

        void SelectEntry(int n)
        {
            index=n;
            tree=null;clip=null;message=null;
            selection=sample=0;
            if(matches.Length==0)return;
            try
            {
                var entry=matches[n];
                rowJson=ReadRows(tab==2).ElementAt(entry.line);
                if(tab==2)
                {
                    clip=JsonUtility.FromJson<ClipData>(rowJson);
                    if(clip.bundle!=entry.bundle)throw new InvalidDataException("動畫索引不符");
                    labels=clip.curves.Select((c,i)=>$"{i+1}  {c.kind}  {c.label.Replace('/','›')}").ToArray();
                }
                else
                {
                    tree=DecodeTree(rowJson);
                    if(tree.bundle!=entry.bundle)throw new InvalidDataException("版面索引不符");
                    labels=tree.nodes.Select((r,i)=>$"{i+1}  {r.name.Replace('/','›')}"+
                        (string.IsNullOrEmpty(r.font)?"":"  [字]")+
                        (string.IsNullOrEmpty(r.timing)?"":"  [時間]")).ToArray();
                }
            }
            catch(Exception ex) {error=ex.Message;}
        }

        void OnGUI()
        {
            if (!string.IsNullOrEmpty(error))
            {
                EditorGUILayout.HelpBox(error,MessageType.Error);
                if(GUILayout.Button("重新載入"))Reload();
                return;
            }
            if(entries==null){Reload();return;}
            scroll=EditorGUILayout.BeginScrollView(scroll);
            EditorGUILayout.LabelField("版面與動畫資料",EditorStyles.boldLabel);
            int newTab=GUILayout.Toolbar(tab,Names);
            if(newTab!=tab){tab=newTab;query="";Filter();}
            string search=EditorGUILayout.TextField("物件、檔名或來源 ID",query);
            if(search!=query){query=search;Filter();}
            if(matches.Length==0)EditorGUILayout.HelpBox("找不到相符資料。",MessageType.Info);
            else
            {
                using(new EditorGUILayout.HorizontalScope())
                {
                    if(GUILayout.Button("上一筆",GUILayout.Width(70)))SelectEntry((index+matches.Length-1)%matches.Length);
                    int next=EditorGUILayout.IntSlider(index+1,1,matches.Length)-1;
                    if(next!=index)SelectEntry(next);
                    if(GUILayout.Button("下一筆",GUILayout.Width(70)))SelectEntry((index+1)%matches.Length);
                }
                var entry=matches[index];
                EditorGUILayout.LabelField($"{entry.name}    ({index+1} / {matches.Length})",EditorStyles.boldLabel);
                EditorGUILayout.LabelField(entry.source+"   ·   "+entry.bundle,EditorStyles.wordWrappedLabel);
                if(tree!=null) DrawLayout();
                if(clip!=null) DrawClip();
            }
            if(!string.IsNullOrEmpty(message)) EditorGUILayout.HelpBox(message,MessageType.Info);
            EditorGUILayout.EndScrollView();
        }

        void DrawLayout()
        {
            EditorGUILayout.LabelField($"共 {tree.nodes.Length} 個節點 · 父項與子項依來源順序排列");
            selection=EditorGUILayout.Popup("檢視節點",selection,labels);
            Node node=tree.nodes[selection];
            string path=node.name;
            for(int i=node.parent;i>=0;i=tree.nodes[i].parent)path=tree.nodes[i].name+" / "+path;
            EditorGUILayout.LabelField(path,EditorStyles.wordWrappedLabel);
            EditorGUILayout.LabelField($"ID {node.id}   ·   Layer {node.layer}   ·   "+(node.active?"啟用":"停用"));
            if(node.IsRect)
            {
                EditorGUILayout.LabelField($"錨點   {V2(node.AnchorMin)} 至 {V2(node.AnchorMax)}");
                EditorGUILayout.LabelField($"位置   {V2(node.AnchoredPosition)}     尺寸差   {V2(node.SizeDelta)}");
                EditorGUILayout.LabelField($"樞軸   {V2(node.Pivot)}");
            }
            else EditorGUILayout.LabelField($"本機位置   {V3(node.LocalPosition)}");
            EditorGUILayout.LabelField($"縮放   {V3(node.LocalScale)}");
            if(!string.IsNullOrEmpty(node.font)) EditorGUILayout.LabelField("字體參數  "+node.font,EditorStyles.wordWrappedLabel);
            if(!string.IsNullOrEmpty(node.timing)) EditorGUILayout.LabelField("時間參數  "+node.timing,EditorStyles.wordWrappedLabel);
            EditorGUILayout.HelpBox("產生空白層級 Prefab 和一份數值 JSON。雙擊 Prefab 後使用 Rect 工具看節點尺寸。未加入原圖、字型檔與互動腳本。",MessageType.Info);
            if(GUILayout.Button("產生這筆 Prefab")) Run(()=>SaveTree(tree,rowJson,true));
            if(matches.Length>1 && GUILayout.Button($"批次產生符合搜尋的 {matches.Length} 筆 Prefab"))Run(SaveFiltered);
        }

        void DrawClip()
        {
            EditorGUILayout.LabelField($"時間 {clip.start:G6} 至 {clip.stop:G6} 秒    ·    {clip.fps:G5} fps");
            EditorGUILayout.LabelField($"密集取樣 {clip.frames} 幀    ·    {clip.rate:G5} Hz    ·    {clip.curves.Length} 軌");
            EditorGUILayout.LabelField("事件秒數   "+(clip.events.Length==0 ? "無" : string.Join(", ",clip.events)),EditorStyles.wordWrappedLabel);
            if(labels.Length!=0)
            {
                int channel=EditorGUILayout.Popup("數值軌",selection,labels);
                if(channel!=selection){selection=channel;sample=0;}
                Channel c=clip.curves[selection];
                if(c.values.Length>0)
                {
                    if(c.values.Length>1)sample=EditorGUILayout.IntSlider("取樣序號",sample,0,c.values.Length-1);
                    EditorGUILayout.LabelField($"時間 {c.Time(sample,clip):G8} 秒    值 {c.values[sample]:G8}    共 {c.values.Length} 筆");
                    var view=Preview(c,clip);
                    using(new EditorGUI.DisabledScope(true))EditorGUILayout.CurveField(view,GUILayout.Height(120));
                }
            }
            EditorGUILayout.HelpBox("預覽以線段連接數值。只有保留明確路徑的 Transform 軌可輸出為 .anim。密集、常數、串流與其他屬性保留數值，未復原原始插值或事件函式。",MessageType.Info);
            if(GUILayout.Button("匯出這筆動畫的數值 JSON"))Run(()=>SaveJson(rowJson,clip.name));
            using(new EditorGUI.DisabledScope(!clip.curves.Any(IsNamedTransform)))
                if(GUILayout.Button("產生 Transform 曲線 .anim"))Run(SaveClip);
        }

        static bool IsNamedTransform(Channel c) => c.kind=="keys" && !string.IsNullOrEmpty(c.prop)
            && c.values.Length>0 && !c.path.Contains("..") && !c.path.StartsWith("/",StringComparison.Ordinal)
            && (c.prop.StartsWith("m_LocalPosition.") || c.prop.StartsWith("m_LocalRotation.")
                || c.prop.StartsWith("m_LocalScale.") || c.prop.StartsWith("localEulerAnglesRaw."));

        static AnimationCurve Preview(Channel c,ClipData data)
        {
            var keys=new Keyframe[c.values.Length];
            for(int i=0;i<keys.Length;i++)
            {
                float time=c.Time(i,data);
                float left=i==0?0:(c.values[i]-c.values[i-1])/(time-c.Time(i-1,data));
                float right=i==keys.Length-1?0:(c.values[i+1]-c.values[i])/(c.Time(i+1,data)-time);
                keys[i]=new Keyframe(time,c.values[i],left,right);
            }
            return new AnimationCurve(keys);
        }

        static Vector2 V2(float[] a)=>new Vector2(a[0],a[1]);
        static Vector3 V3(float[] a)=>new Vector3(a[0],a[1],a[2]);

        void Run(Func<string> action)
        {
            try
            {
                if(!AssetDatabase.IsValidFolder("Assets/Generated"))AssetDatabase.CreateFolder("Assets","Generated");
                if(!AssetDatabase.IsValidFolder(Output))AssetDatabase.CreateFolder("Assets/Generated","Layouts");
                if(!AssetDatabase.IsValidFolder(Output))throw new IOException("無法建立輸出資料夾");
                message=action();
            }
            catch(Exception ex) {message=ex.Message;Debug.LogException(ex);}
        }
        static string NewPath(string name,string ext)
        {
            var safe=string.Concat(name.Take(64).Select(c=>char.IsLetterOrDigit(c)||c=='-' ? c : '_'));
            return AssetDatabase.GenerateUniqueAssetPath($"{Output}/Study_{safe}.{ext}");
        }
        static string SaveJson(string json,string name)
        {
            string path=NewPath(name,"json");
            using(var file=new FileStream(path,FileMode.CreateNew))
            using(var writer=new StreamWriter(file,new UTF8Encoding(false)))writer.Write(json);
            AssetDatabase.ImportAsset(path);
            return path;
        }

        static AnimationClip BuildClip(ClipData clip)
        {
            var result=new AnimationClip {frameRate=clip.fps>0 ? clip.fps : 60};
            foreach(Channel c in clip.curves.Where(IsNamedTransform))
            {
                var binding=EditorCurveBinding.FloatCurve(c.path,typeof(Transform),c.prop);
                AnimationUtility.SetEditorCurve(result,binding,Preview(c,clip));
            }
            return result;
        }

        string SaveClip()
        {
            var result=BuildClip(clip);
            string path=NewPath(clip.name,"anim");
            AssetDatabase.CreateAsset(result,path);
            EditorGUIUtility.PingObject(result);
            return path;
        }

        static GameObject BuildTree(Tree data,Scene preview)
        {
            var nodes=new GameObject[data.nodes.Length];
            GameObject container=null;
            if(data.nodes.Count(x=>x.parent<0)>1)
            {
                container=new GameObject("Layout");
                SceneManager.MoveGameObjectToScene(container,preview);
            }
            for(int i=0;i<nodes.Length;i++)
            {
                var n=data.nodes[i];
                var go=n.IsRect ? new GameObject(n.name,typeof(RectTransform)) : new GameObject(n.name);
                nodes[i]=go;
                SceneManager.MoveGameObjectToScene(go,preview);
                var parent=n.parent<0?container:nodes[n.parent];
                var tr=go.transform;
                if(parent!=null)tr.SetParent(parent.transform,false);
                go.layer=n.layer;
                go.SetActive(n.active);
                tr.localScale=V3(n.LocalScale);
                float[] q=n.LocalRotation;
                tr.localRotation=new Quaternion(q[0],q[1],q[2],q[3]);
                if(tr is RectTransform rt)
                {
                    rt.anchorMin=V2(n.AnchorMin);
                    rt.anchorMax=V2(n.AnchorMax);
                    rt.pivot=V2(n.Pivot);
                    rt.sizeDelta=V2(n.SizeDelta);
                    rt.anchoredPosition3D=new Vector3(n.AnchoredPosition[0],n.AnchoredPosition[1],n.LocalPosition[2]);
                }
                else tr.localPosition=V3(n.LocalPosition);
            }
            return container==null ? nodes[0] : container;
        }

        // Invoke with -executeMethod BattleStudy.EditorTools.LayoutBrowser.VerifyInEditor.
        // The smoke test builds actual Unity objects in an isolated preview scene.
        public static void VerifyInEditor()
        {
            var rows=JsonUtility.FromJson<Catalog>(File.ReadAllText(InputPath("index.json"))).rows;
            foreach(string category in new[]{"ui","battleground"})
            {
                Entry first=rows.First(e=>e.category==category);
                Tree data=DecodeTree(ReadRows(false).ElementAt(first.line));
                var scene=EditorSceneManager.NewPreviewScene();
                try
                {
                    var root=BuildTree(data,scene);
                    var transforms=root.GetComponentsInChildren<Transform>(true);
                    if(first.count!=transforms.Length || data.bundle!=first.bundle)
                        throw new InvalidDataException("重建節點數或來源不符");
                    for(int i=0;i<transforms.Length;i++)
                    {
                        Transform tr=transforms[i];
                        Node node=data.nodes[i];
                        if(tr.name!=node.name || tr.gameObject.activeSelf!=node.active ||
                           tr.gameObject.layer!=node.layer || (tr is RectTransform)!=node.IsRect ||
                           (node.parent>=0 && tr.parent!=transforms[node.parent]))
                            throw new InvalidDataException("重建階層不符 "+node.id);
                        if(tr is RectTransform rt &&
                           (rt.anchorMin!=V2(node.AnchorMin) || rt.anchorMax!=V2(node.AnchorMax) ||
                            rt.pivot!=V2(node.Pivot) || rt.sizeDelta!=V2(node.SizeDelta)))
                            throw new InvalidDataException("重建錨點或尺寸不符 "+node.id);
                    }
                }
                finally {EditorSceneManager.ClosePreviewScene(scene);}
            }
            var example=ReadRows(true).Select(v=>JsonUtility.FromJson<ClipData>(v))
                .First(c=>c.curves.Any(IsNamedTransform));
            AnimationClip item=BuildClip(example);
            try
            {
                if(AnimationUtility.GetCurveBindings(item).Length==0)
                    throw new InvalidDataException("沒有可讀的 Transform 曲線");
            }
            finally {UnityEngine.Object.DestroyImmediate(item);}
            Debug.Log("Battle Lab layout and animation checks passed.");
        }

        static string SaveTree(Tree data,string json,bool ping)
        {
            Scene preview=EditorSceneManager.NewPreviewScene();
            try
            {
                GameObject root=BuildTree(data,preview);
                string path=NewPath(root.name,"prefab");
                var prefab=PrefabUtility.SaveAsPrefabAsset(root,path,out bool ok);
                if(!ok)throw new IOException("無法寫入 "+path);
                SaveJson(json,root.name);
                if(ping && prefab!=null)EditorGUIUtility.PingObject(prefab);
                return path;
            }
            finally { EditorSceneManager.ClosePreviewScene(preview); }
        }
        string SaveFiltered()
        {
            var wanted=new HashSet<int>(matches.Select(e=>e.line));
            int line=0,done=0;
            try
            {
                foreach(string raw in ReadRows(false))
                {
                    if(!wanted.Contains(line++))continue;
                    var source=DecodeTree(raw);
                    if(EditorUtility.DisplayCancelableProgressBar("重建版面",source.bundle,(float)done/wanted.Count))break;
                    SaveTree(source,raw,false);
                    done++;
                }
            }
            finally { EditorUtility.ClearProgressBar(); }
            return $"已建立 {done} / {wanted.Count} 筆，位置 {Output}";
        }
    }
}
