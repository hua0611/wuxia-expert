using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Threading.Tasks;
using UnityEditor;
using UnityEngine;

namespace BattleStudy.EditorTools
{
    public sealed class StageWindow : EditorWindow
    {
        const int PageSize = 14;
        StageArchive data;
        Task<StageArchive> loading;
        List<(StageArchive.Level level, List<StageArchive.Wave> waves)> hits;
        string[] labels;
        [SerializeField] string query = "";
        [SerializeField] bool bossesOnly;
        [SerializeField] int tab;
        int stage, selected;
        Vector2 left, right;
        string error;

        [MenuItem("Battle Lab/Stages and AI")]
        public static void Open()
        {
            var window = GetWindow<StageWindow>();
            window.titleContent = new GUIContent("關卡與 AI");
            window.minSize = new Vector2(730, 470);
            window.Show();
        }

        static string Folder => Path.Combine(Directory.GetParent(Application.dataPath).Parent.FullName, "data", "1.47");

        [MenuItem("Battle Lab/Verify Stages and AI")]
        public static void Verify()
        {
            Debug.Log(new StageArchive(Folder).Verify());
        }

        void OnEnable() => Reload();

        void Reload()
        {
            if (loading != null) return;
            data = null; hits = null; error = null;
            string folder = Folder;
            // 背景只讀本機檔案及 JSON 字串，不存取場景或 UnityEngine.Object。
            loading = Task.Run(() => new StageArchive(folder));
        }

        void Update()
        {
            if (loading == null || !loading.IsCompleted) return;
            try
            {
                data = loading.GetAwaiter().GetResult();
                Search();
            }
            catch (Exception ex)
            {
                error = ex.Message;
                data = null;
            }
            loading = null;
            Repaint();
        }

        void Search()
        {
            hits = data.Find(query, bossesOnly);
            labels = hits.Select(r => r.level.Title).ToArray();
            stage = 0; Select(0);
        }

        void Select(int index)
        {
            selected = index;
            right = left = Vector2.zero;
        }

        void OnGUI()
        {
            if (loading != null)
            {
                EditorGUILayout.HelpBox("正在整理關卡、波次、出生區域與 AI 樹…", MessageType.Info);
                return;
            }
            if (data == null)
            {
                EditorGUILayout.HelpBox("找不到相符的資料。請保留 Unity 和 data/1.47 的相對位置。\n" + error, MessageType.Warning);
                if (GUILayout.Button("重新讀取")) Reload();
                return;
            }

            using (new EditorGUILayout.HorizontalScope(EditorStyles.toolbar))
            {
                GUILayout.Label("關卡、章名、敵人或 ID", GUILayout.Width(143));
                EditorGUI.BeginChangeCheck();
                query = GUILayout.TextField(query, EditorStyles.toolbarSearchField, GUILayout.MinWidth(100));
                bossesOnly = GUILayout.Toggle(bossesOnly, "首領候選", EditorStyles.toolbarButton);
                bool changed = EditorGUI.EndChangeCheck();
                if (GUILayout.Button("免傷怪範例", EditorStyles.toolbarButton))
                {
                    query = "136322"; bossesOnly = false; tab = 2; changed = true;
                }
                if (GUILayout.Button("全部", EditorStyles.toolbarButton))
                {
                    query = ""; bossesOnly = false; changed = true;
                }
                if (GUILayout.Button("重讀", EditorStyles.toolbarButton))
                {
                    Reload();
                    return;
                }
                if (changed) Search();
            }
            if (hits.Count == 0)
            {
                EditorGUILayout.HelpBox("沒有符合條件的波次。可輸入關卡、敵人、模型、AI、技能或附帶 Buff 的編號。", MessageType.Info);
                return;
            }
            using (new EditorGUILayout.HorizontalScope())
            {
                GUILayout.Label($"符合 {hits.Count} / {data.Levels.Count} 關", GUILayout.Width(125));
                int index = EditorGUILayout.Popup(stage, labels);
                if (index != stage) { stage = index; Select(0); }
            }
            var current = hits[stage];
            using (new EditorGUILayout.HorizontalScope())
            {
                using (new EditorGUILayout.VerticalScope(EditorStyles.helpBox, GUILayout.Width(322)))
                {
                    left = EditorGUILayout.BeginScrollView(left);
                    WaveList(current.level, current.waves);
                    EditorGUILayout.EndScrollView();
                }
                using (new EditorGUILayout.VerticalScope())
                {
                    var wave = current.waves[selected];
                    var monster = data.Monsters[wave.Monster];
                    GUILayout.Label($"{monster.Name}　·　{monster.Id}", EditorStyles.boldLabel);
                    Text($"第 {wave.Id} 波　時間欄 {wave.Seconds:0.###} 秒　數量 {wave.Count}　單批 {wave.Batch}　間隔欄 {wave.Interval:0.###}");
                    int next = GUILayout.Toolbar(tab, new[]{"位置與屬性", "技能與效果", "AI 行為樹"});
                    if (next != tab) { tab = next; right = Vector2.zero; }
                    right = EditorGUILayout.BeginScrollView(right);
                    switch (tab)
                    {
                        case 0: Location(current.level, wave, monster); break;
                        case 1: Abilities(monster); break;
                        case 2: Behavior(monster); break;
                    }
                    EditorGUILayout.EndScrollView();
                }
            }
        }

        void WaveList(StageArchive.Level level, List<StageArchive.Wave> waves)
        {
            Text($"符合 {waves.Count} / {level.Waves.Count} 筆　依時間欄及波次排列");
            Text("首領候選　" + level.Bosses);
            int page = selected / PageSize;
            int pages = (waves.Count + PageSize - 1) / PageSize;
            using (new EditorGUILayout.HorizontalScope())
            {
                using (new EditorGUI.DisabledScope(page == 0))
                    if (GUILayout.Button("上一頁")) Select((page - 1) * PageSize);
                GUILayout.Label($"{page + 1} / {pages}", EditorStyles.centeredGreyMiniLabel, GUILayout.Width(60));
                using (new EditorGUI.DisabledScope(page + 1 == pages))
                    if (GUILayout.Button("下一頁")) Select((page + 1) * PageSize);
            }
            var style = new GUIStyle(EditorStyles.miniButton) { alignment = TextAnchor.MiddleLeft };
            for (int i = page * PageSize; i < Math.Min(waves.Count, (page + 1) * PageSize); ++i)
            {
                var wave = waves[i];
                var m = data.Monsters[wave.Monster];
                string text = $"{wave.Id,3}　{wave.Seconds,5:0.##}s　{m.Name} × {wave.Count}";
                if (GUILayout.Toggle(i == selected, text, style, GUILayout.Height(23)) && i != selected)
                {
                    selected = i;
                    right = Vector2.zero;
                }
            }
        }

        static void Text(string text) => GUILayout.Label(text, EditorStyles.wordWrappedLabel);

        void Location(StageArchive.Level level, StageArchive.Wave wave, StageArchive.MonsterInfo m)
        {
            var born = data.Spawns[(level.Id, wave.Id)];
            GUILayout.Label($"出生區域 {born.Area}　類型 {born.AreaType}　同號地圖 {born.Map}", EditorStyles.boldLabel);
            Text($"中心 ({born.X}, {born.Y})　半徑欄 ({born.Rx}, {born.Ry})");
            if (data.Maps.TryGetValue(born.Map, out var map))
            {
                Rect area = GUILayoutUtility.GetRect(1, 196, GUILayout.ExpandWidth(true));
                if (Event.current.type == EventType.Repaint) DrawMap(area, born, map);
                Text("橙色為出生範圍外框，綠點為俠客格位，白點為門。座標向右和向上增加。");
            }
            GUILayout.Label("敵人基礎值", EditorStyles.boldLabel);
            Text($"生命 {m.Hp}　攻擊 {m.Attack}　護甲 {m.Armor}　移速欄 {m.MoveSpeed}");
            Text($"模型 {m.Model}　AI {m.AI}　死亡銷毀時間 {m.DeathDelay}");
            GUILayout.Label("本波設定原值", EditorStyles.boldLabel);
            Text($"攻擊加成 {wave.Attack}　生命加成 {wave.Hp}　減傷 {wave.Reduction}");
            Text($"觸發類型 {wave.Trigger}　補充標記 {wave.Marker}");
            EditorGUILayout.HelpBox("此圖用同號地圖對照出生區域。精確落點、路線、觸發時刻與最終數值仍取決於其他條件。", MessageType.Info);
        }

        static void DrawMap(Rect view, StageArchive.Spawn born, StageMap map)
        {
            float x = Mathf.Max(Mathf.Abs(born.X) + Mathf.Abs(born.Rx), Mathf.Abs(map.DoorPosX), 1f);
            float y = Mathf.Max(Mathf.Abs(born.Y) + Mathf.Abs(born.Ry), Mathf.Abs(map.DoorPosY), 1f);
            foreach (var point in map.HeroGridPos)
            {
                x = Mathf.Max(x, Mathf.Abs(point.X)); y = Mathf.Max(y, Mathf.Abs(point.Y));
            }
            float scale = Mathf.Min((view.width - 24) / (2*x), (view.height - 24) / (2*y));
            Vector2 At(float a, float b) => view.center + new Vector2(a, -b) * scale;
            void Dot(float a, float b, Color color)
            {
                Vector2 p = At(a, b);
                EditorGUI.DrawRect(new Rect(p.x - 3, p.y - 3, 6, 6), color);
            }
            EditorGUI.DrawRect(view, new Color(.09f, .14f, .17f));
            var axis = new Color(.27f, .35f, .39f);
            EditorGUI.DrawRect(new Rect(view.x, view.center.y, view.width, 1), axis);
            EditorGUI.DrawRect(new Rect(view.center.x, view.y, 1, view.height), axis);
            Vector2 center = At(born.X, born.Y);
            float w = Mathf.Max(1f, Mathf.Abs(born.Rx)*scale);
            float h = Mathf.Max(1f, Mathf.Abs(born.Ry)*scale);
            EditorGUI.DrawRect(new Rect(center.x-w, center.y-h, 2*w, 2*h), new Color(1f, .59f, .18f, .38f));
            Dot(born.X, born.Y, new Color(1f, .68f, .23f));
            foreach (var p in map.HeroGridPos) Dot(p.X, p.Y, new Color(.22f, .85f, .67f));
            Dot(map.DoorPosX, map.DoorPosY, Color.white);
        }

        readonly HashSet<int> expanded = new HashSet<int>();
        void Abilities(StageArchive.MonsterInfo m)
        {
            GUILayout.Label("敵人附帶效果", EditorStyles.boldLabel);
            if (m.Buffs.Length == 0) Text("沒有附帶 Buff 設定。");
            foreach (int id in m.Buffs) Buff(id);
            GUILayout.Space(5);
            GUILayout.Label("技能與時間軸", EditorStyles.boldLabel);
            foreach (int skill in m.Skills)
            {
                if (!data.Skills.TryGetValue(skill, out var row))
                {
                    Text($"缺少技能 {skill} 的資料。"); continue;
                }
                using (new EditorGUILayout.VerticalScope(EditorStyles.helpBox))
                {
                    Text($"{skill}　{row[1]}　顯示 {row[2]}");
                    Text($"技能 CD {row[7]}　攻擊間隔 {row[8]}　換彈時間 {row[9]}");
                    foreach (int id in StageArchive.Ids(row[10])) Buff(id);
                    if (string.IsNullOrEmpty(row[3]) || !data.Timelines.TryGetValue(int.Parse(row[2]), out var timeline))
                    {
                        Text("未找到對應的技能時間軸。");
                        continue;
                    }
                    bool open = EditorGUILayout.Foldout(expanded.Contains(skill), $"時間軸 {timeline.Count} 筆　{row[3]} 第 {row[4]} 行", true);
                    if (!open) { expanded.Remove(skill); continue; }
                    expanded.Add(skill);
                    foreach (var e in timeline)
                    {
                        Text($"{e[1].Replace("m_allElem", "")} #{e[2]}　{e[3]}");
                        Text($"開始事件 {e[4]} @ {e[5]}　結束事件 {e[6]} @ {e[7]}");
                    }
                }
            }
            EditorGUILayout.HelpBox("時間軸欄位相對各事件起算。觸發順序與實際技能次數仍需核對行為條件。", MessageType.Info);
        }

        void Buff(int id)
        {
            if (!data.Buffs.TryGetValue(id, out var rows))
            {
                Text($"缺少 Buff {id} 的資料。"); return;
            }
            foreach (var r in rows)
            {
                Text($"Buff {id}　層數 {r[1]}　{r[8]}　{r[11]}");
                Text($"解除 {r[9]}　參數 {r[10]}　持續時間 {r[4]}　跳動間隔 {r[5]}");
            }
        }

        void Behavior(StageArchive.MonsterInfo monster)
        {
            if (!data.Trees.TryGetValue(monster.AI, out var tree))
            {
                Text($"缺少 AI {monster.AI} 的資料。"); return;
            }
            GUILayout.Label($"AI 根節點 {tree.root}　共 {tree.nodes.Length} 個任務", EditorStyles.boldLabel);
            EditorGUILayout.HelpBox("每個任務列出一次。子節點從左至右保留重複參照。任務編號和技能編號分屬不同資料表。", MessageType.Info);
            foreach (var node in tree.nodes)
            {
                using (new EditorGUILayout.VerticalScope(EditorStyles.helpBox))
                {
                    GUILayout.Label($"{node.id}　{node.type}", EditorStyles.boldLabel);
                    if (node.children.Length != 0) Text("子節點　" + string.Join("  →  ", node.children));
                    Text("任務參數　" + string.Join("  ·  ", node.param));
                    foreach (var c in node.conditions) Text($"條件 {c.type}　" + string.Join("  ·  ", c.@params));
                }
            }
        }
    }
}
