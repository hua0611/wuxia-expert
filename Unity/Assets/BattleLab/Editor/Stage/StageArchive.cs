using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text;
using UnityEngine;

namespace BattleStudy.EditorTools
{
    // 這些名稱對應 JSONL 原欄位。保留每個零和重複的子節點參照。
#pragma warning disable 0649
    [Serializable] internal sealed class StageCondition { public string type; public double[] @params; }
    [Serializable] internal sealed class StageNode
    {
        public int id;
        public string type;
        public int[] children;
        public double[] param;
        public StageCondition[] conditions;
    }
    [Serializable] internal sealed class StageTree { public int root; public StageNode[] nodes; }
    [Serializable] internal sealed class StageGrid { public float X, Y; }
    [Serializable] internal sealed class StageMap
    {
        public int MapID;
        public StageGrid[] HeroGridPos;
        public float DoorPosX, DoorPosY;
    }
#pragma warning restore 0649

    internal sealed class StageArchive
    {
        internal sealed class Level
        {
            internal readonly int Id;
            internal readonly string Title, Bosses;
            internal readonly List<Wave> Waves = new List<Wave>();
            internal Level(string[] row)
            {
                Id = Number(row[3]);
                Title = $"{row[0]}-{row[1]}　{row[2]}　·　{Id}";
                Bosses = row[8];
            }
        }

        internal sealed class Wave
        {
            internal readonly int Id, Monster, Count, Batch, Trigger, Marker;
            internal readonly float Seconds, Interval, Attack, Hp, Reduction;

            internal Wave(string[] row)
            {
                Id = Number(row[3]);
                Seconds = Real(row[4]);
                Monster = Number(row[5]);
                Count = Number(row[7]);
                Batch = Number(row[8]);
                Interval = Real(row[9]);
                Attack = Real(row[10]);
                Hp = Real(row[11]);
                Reduction = Real(row[12]);
                Trigger = Number(row[13]);
                Marker = Number(row[14]);
            }
        }

        internal readonly struct Spawn
        {
            internal readonly int Map, Area, AreaType, Monster;
            internal readonly float X, Y, Rx, Ry;
            internal Spawn(string[] row)
            {
                Monster = Number(row[2]);
                Map = Number(row[4]);
                Area = Number(row[5]);
                AreaType = Number(row[6]);
                X = Real(row[7]);
                Y = Real(row[8]);
                Rx = Real(row[9]);
                Ry = Real(row[10]);
            }
        }

        internal sealed class MonsterInfo
        {
            internal readonly string Name, Model, Hp, Attack, Armor, MoveSpeed, DeathDelay, Search;
            internal readonly int Id, AI;
            internal readonly bool BossCandidate;
            internal readonly int[] Skills, Buffs;
            internal MonsterInfo(string[] row, string[] stats)
            {
                Id = Number(row[0]);
                Name = row[1];
                Model = row[2];
                AI = Number(row[3]);
                BossCandidate = stats[2] == "2";
                Hp = stats[3]; Attack = stats[4]; Armor = stats[5]; MoveSpeed = stats[7];
                Skills = Ids(row[5]+" "+row[8]);
                Buffs = Ids(row[7]);
                DeathDelay = row[9];
                Search = $"{Name} {Id} {Model} {AI} {row[5]} {row[7]} {row[8]}";
            }
        }

        internal readonly List<Level> Levels = new List<Level>();
        internal readonly Dictionary<int, MonsterInfo> Monsters = new Dictionary<int, MonsterInfo>();
        internal readonly Dictionary<(int,int), Spawn> Spawns = new Dictionary<(int,int), Spawn>();
        internal readonly Dictionary<int, StageTree> Trees = new Dictionary<int, StageTree>();
        internal readonly Dictionary<int, StageMap> Maps = new Dictionary<int, StageMap>();
        internal readonly Dictionary<int, string[]> Skills = new Dictionary<int, string[]>();
        internal readonly Dictionary<int, List<string[]>> Buffs = new Dictionary<int, List<string[]>>();
        internal readonly Dictionary<int, List<string[]>> Timelines = new Dictionary<int, List<string[]>>();

        static int Number(string n) => int.Parse(n, CultureInfo.InvariantCulture);
        static float Real(string n) => float.Parse(n, CultureInfo.InvariantCulture);
        internal static int[] Ids(string text)
        {
            return text.Split(new[]{' '}, StringSplitOptions.RemoveEmptyEntries)
                .Select(Number).Where(n => n != 0).Distinct().ToArray();
        }

        // 1.47 此組檔案每筆一行。欄寬不對時立即報告，避免錯位解讀。
        static IEnumerable<string[]> Rows(string path, int width)
        {
            int lineNumber = 0;
            foreach (var line in File.ReadLines(path, Encoding.UTF8))
            {
                lineNumber++;
                if (line.Length == 0) continue;
                if (line.Contains("\""))
                    throw new InvalidDataException($"{Path.GetFileName(path)} 第 {lineNumber} 行含引號，請檢查資料版本。");
                string[] row = line.Split(',');
                if (row.Length != width)
                    throw new InvalidDataException($"{Path.GetFileName(path)} 第 {lineNumber} 行欄數不符。");
                if (lineNumber > 1) yield return row;
            }
        }

        static void Append(Dictionary<int, List<string[]>> table, int key, string[] row)
        {
            if (!table.TryGetValue(key, out var list)) table.Add(key, list = new List<string[]>());
            list.Add(row);
        }

        internal StageArchive(string folder)
        {
            string Combat(string file) => Path.Combine(folder, "combat", file);
            foreach (var row in Rows(Path.Combine(folder, "13主線.csv"), 9))
                Levels.Add(new Level(row));
            var index = Levels.ToDictionary(level => level.Id);
            var stats = Rows(Path.Combine(folder, "15主線敵人.csv"), 9).ToDictionary(r => Number(r[0]));
            foreach (var row in Rows(Combat("enemies.csv"), 10))
            {
                int id = Number(row[0]);
                Monsters.Add(id, new MonsterInfo(row, stats[id]));
            }
            foreach (var row in Rows(Combat("spawn.csv"), 11))
                Spawns.Add((Number(row[0]), Number(row[1])), new Spawn(row));
            foreach (var row in Rows(Path.Combine(folder, "16主線出怪.csv"), 15))
            {
                int level = Number(row[2]);
                var wave = new Wave(row);
                if (!Monsters.ContainsKey(wave.Monster) || !Spawns.TryGetValue((level, wave.Id), out var spawn)
                    || spawn.Monster != wave.Monster)
                    throw new InvalidDataException($"無法對應關卡 {level} 的波次 {wave.Id} 和出怪位置。");
                index[level].Waves.Add(wave);
            }
            foreach (var level in Levels)
                level.Waves.Sort((a, b) => a.Seconds != b.Seconds ? a.Seconds.CompareTo(b.Seconds) : a.Id.CompareTo(b.Id));

            var skillIds = new HashSet<int>(Monsters.Values.SelectMany(m => m.Skills));
            var buffIds = new HashSet<int>(Monsters.Values.SelectMany(m => m.Buffs));
            var displayIds = new HashSet<int>();
            foreach (var row in Rows(Combat("skills.csv"), 11))
            {
                int key = Number(row[0]);
                if (!skillIds.Contains(key)) continue;
                Skills.Add(key, row);
                buffIds.UnionWith(Ids(row[10]));
                displayIds.Add(Number(row[2]));
            }
            foreach (var row in Rows(Combat("buffs.csv"), 13))
            {
                int key = Number(row[0]);
                if (buffIds.Contains(key)) Append(Buffs, key, row);
            }
            foreach (var row in Rows(Combat("timeline.csv"), 10))
            {
                int key = Number(row[0]);
                if (displayIds.Contains(key)) Append(Timelines, key, row);
            }
            foreach (string line in File.ReadLines(Combat("ai-trees.jsonl")))
            {
                var tree = JsonUtility.FromJson<StageTree>(line);
                Trees.Add(tree.root, tree);
            }
            foreach (string line in File.ReadLines(Combat("tables/LevelMapConfig.jsonl")))
            {
                var map = JsonUtility.FromJson<StageMap>(line);
                Maps.Add(map.MapID, map);
            }
        }

        // 用 1.47 的實際記錄與一條完整關聯檢查檔案版本及 JSON 欄位對應。
        internal string Verify()
        {
            void Require(bool valid, string group)
            {
                if (!valid) throw new InvalidDataException($"1.47 關卡資料驗證失敗，請檢查 {group}。");
            }

            Require(Levels.Count == 574 && Levels.Sum(l => l.Waves.Count) == 105177 && Spawns.Count == 105177,
                    "主線、波次及出生位置");
            Require(Maps.Count == 285 && Spawns.Values.All(s => Maps.ContainsKey(s.Map)), "同號地圖");
            Require(Monsters.Count == 5598 && Monsters.Values.All(m => Trees.ContainsKey(m.AI)
                && m.Skills.All(Skills.ContainsKey) && m.Buffs.All(Buffs.ContainsKey)), "怪物關聯");
            Require(Skills.Count == 226 && Timelines.Count == 225 && Skills[910412][3] == "", "技能時間軸");
            Require(Trees.Count == 91 && Trees.Values.Sum(t => t.nodes.Length) == 876, "AI 任務");
            var conditions = Trees.Values.SelectMany(t => t.nodes).SelectMany(n => n.conditions).ToArray();
            Require(conditions.Length == 13 && conditions.All(c => c.@params.Length == 6), "AI 條件參數");
            var sample = Find("136322", false).First();
            Require(sample.level.Id == 103603 && sample.waves[0].Id == 3
                    && Monsters[136322].Buffs.Contains(1104) && Monsters[136322].AI == 910371
                    && Trees[910371].nodes.Single(n => n.id == 1021).children.SequenceEqual(new[]{900002, 1004, 1004}),
                    "136322 範例與重複子節點");
            return $"關卡資料驗證通過。{Levels.Count} 關，{Spawns.Count} 波，{Monsters.Count} 個敵人編號，{Trees.Count} 棵 AI 樹。";
        }

        // 同一次篩選同時決定關卡清單和各關卡符合條件的出怪列。
        internal List<(Level level, List<Wave> waves)> Find(string text, bool bossesOnly)
        {
            string key = text.Trim();
            bool Matches(string s) => s.IndexOf(key, StringComparison.OrdinalIgnoreCase) >= 0;
            var hits = new HashSet<int>(Monsters.Values.Where(m => Matches(m.Search)).Select(m => m.Id));
            var result = new List<(Level, List<Wave>)>();
            foreach (var level in Levels)
            {
                bool entire = Matches(level.Title);
                var waves = level.Waves.FindAll(w => (entire || hits.Contains(w.Monster))
                    && (!bossesOnly || Monsters[w.Monster].BossCandidate));
                if (waves.Count > 0) result.Add((level, waves));
            }
            return result;
        }
    }
}
