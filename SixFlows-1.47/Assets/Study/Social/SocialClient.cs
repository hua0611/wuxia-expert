using System;
using System.Collections.Generic;

namespace SixFlows.Social
{
    // Pure client-side replay. The caller supplies notifications and inventory snapshots.
    public sealed class SocialClient
    {
        public GuildState Guild { get; } = new GuildState();
        public TeamState Team { get; } = new TeamState();
        public RankState Rank { get; } = new RankState();
    }

    public readonly struct GuildTask
    {
        public readonly int Id, Progress, MaxProgress;
        public readonly uint CompletedAt;
        public readonly bool Drawn;
        public GuildTask(int id, int progress, bool drawn, uint completedAt = 0, int maxProgress = 0)
        {
            Id = id; Progress = progress; Drawn = drawn; CompletedAt = completedAt; MaxProgress = maxProgress;
        }
    }

    public sealed class GuildState
    {
        readonly Dictionary<int, GuildTask> tasks = new Dictionary<int, GuildTask>();
        readonly HashSet<int> drawn = new HashSet<int>();
        public int Tier { get; private set; }
        public int Today { get; private set; }
        public uint Weekly { get; private set; }
        public int Stage { get; private set; }
        public uint StageBegin { get; private set; }
        public uint StageEnd { get; private set; }

        // Convenience replay of two independent inputs. M3040 and M3088 use separate notifications.
        public void Update(int tier, int today, GuildTask[] rows, int[] claimedBoxes)
        {
            ApplyRole(true, tier, rows, claimedBoxes);
            ApplyGuild(today, Weekly);
        }
        public void ApplyGuild(int today, uint weekly)
        {
            Today = today; Weekly = weekly;
        }

        // M3090: full replacement or delta. Existing rows keep the old MaxProgress.
        public void ApplyRole(bool total, int tier, GuildTask[] rows, int[] claimedBoxes)
        {
            if (rows == null || claimedBoxes == null) throw new ArgumentNullException();
            Tier = tier;
            if (total) { tasks.Clear(); drawn.Clear(); }
            foreach (GuildTask row in rows)
            {
                if (!total && tasks.TryGetValue(row.Id, out GuildTask old))
                    tasks[row.Id] = new GuildTask(row.Id, row.Progress, row.Drawn, row.CompletedAt, old.MaxProgress);
                else tasks[row.Id] = row;
            }
            foreach (int box in claimedBoxes) drawn.Add(box);
        }
        public GuildTask? Find(int id) => tasks.TryGetValue(id, out GuildTask row) ? row : (GuildTask?)null;
        int Lookup(int[,] table, int id, int column)
        {
            for (int i = 0; i < table.GetLength(0); ++i)
                if (Tier == table[i,0] && table[i,1] == id) return table[i,column];
            return 0;
        }
        // M3085 task red dot / M21943 chest button. Never mutate claimed flags on a click.
        public bool CanClaimTask(int id)
        {
            int need = Lookup(Rules147.Tasks,id,2);
            return need > 0 && tasks.TryGetValue(id, out GuildTask row) && !row.Drawn && row.Progress >= need;
        }
        public bool CanClaimBox(int id)
        {
            int need = Lookup(Rules147.Boxes,id,2);
            return need > 0 && Today >= need && !drawn.Contains(id);
        }
        public int TaskPreview(int id) => Lookup(Rules147.Tasks,id,3);
        public int BoxPreview(int id) => Lookup(Rules147.Boxes,id,3);

        // M3745 writes the times on every notification but branches on a stage change.
        public bool NotifyWar(int stage, uint begin, uint end)
        {
            bool changed = stage != Stage;
            Stage = stage; StageBegin = begin; StageEnd = end;
            return changed;
        }
        public bool CanShowWar(bool function109) => function109 && Stage > 0;

        // Static schedule exploration only. Overlaps are expected. No timezone or weekday origin inferred.
        public static IEnumerable<int> StageCandidates(int day, int second)
        {
            if (day < 1 || day > 7 || second < 0 || second >= 86400) throw new ArgumentOutOfRangeException();
            var rows = Rules147.War;
            for (int i = 0; i < rows.GetLength(0); ++i)
            {
                int elapsed = (day - rows[i,1]) * 86400 + second - rows[i,2];
                if (elapsed >= 0 && elapsed < rows[i,3]) yield return rows[i,4];
            }
        }
    }

    public readonly struct PassRecord
    {
        public readonly int Level, Count;
        public PassRecord(int level, int count) { Level = level; Count = count; }
    }
    public enum TeamClick { NoLevel, NotInRoom, ToggleReady, Urge, Wait, MissingItem, MissingStamina, ConfirmSolo, Start }

    public sealed class TeamState
    {
        public int Members { get; private set; }
        public bool Leader { get; private set; }
        public bool MineReady { get; private set; }
        public bool OtherReady { get; private set; }
        public bool BothReady => Members == 2 && MineReady && OtherReady;
        public bool ReadyReminder { get; private set; }
        public void Room(int members, bool leader, bool me, bool other, bool function738 = true)
        {
            if (members < 0 || members > 2) throw new ArgumentOutOfRangeException(nameof(members));
            Members = members; Leader = leader; MineReady = me; OtherReady = other;
            if (function738) ReadyReminder = Members > 1; // M11523. M11512 checks readiness separately.
        }
        static int Row(int level)
        {
            for (int i = 0; i < Rules147.Levels.GetLength(0); ++i)
                if (Rules147.Levels[i,0] == level) return i;
            return -1;
        }
        // M11532. The caller resolves the level to a chapter and difficulty before returning a record.
        public static bool IsPassed(int level, Func<int, PassRecord?> chapter)
        {
            if (level < 1) return true;
            int i = Row(level);
            int key = i < 0 ? level : Rules147.Levels[i,3];
            var progress = chapter(key);
            if (!progress.HasValue) return false;
            var p = progress.Value;
            return p.Level > key || (p.Level == key && p.Count > 0);
        }
        public static bool Unlocked(int level, Func<int, PassRecord?> chapter)
        {
            int i = Row(level);
            return i >= 0 && (IsPassed(Rules147.Levels[i,4],chapter) & IsPassed(Rules147.Levels[i,5],chapter));
        }
        // M48652 & M48677. Caller provides selected mode's item count; opening a confirmation does not start combat.
        public TeamClick Click(int level, Func<int,int> count, int stamina)
        {
            var data = Rules147.Levels;
            int i = Row(level);
            if (i < 0) return TeamClick.NoLevel;
            if (Members == 0) return TeamClick.NotInRoom;
            bool special = data[i,1] == 2;
            if (!Leader) return special ? TeamClick.ToggleReady : TeamClick.Urge;
            if (special && Members == 2 && !BothReady) return TeamClick.Wait;
            if (count(data[i,6]) < data[i,7]) return TeamClick.MissingItem;
            if (stamina < data[i,8]) return TeamClick.MissingStamina;
            return Members == 1 ? TeamClick.ConfirmSolo : TeamClick.Start;
        }
        public static bool CanUrge(uint now, uint last) => last == 0 || unchecked((int)(now - last)) > 5;
    }

    public sealed class RankRow
    {
        public readonly int Place;
        public readonly long Score;
        public RankRow(int place, long score) { Place = place; Score = score; }
    }
    public sealed class RankState
    {
        readonly Dictionary<ulong,List<RankRow>> pages = new Dictionary<ulong,List<RankRow>>();
        readonly Dictionary<int,RankRow> self = new Dictionary<int,RankRow>();
        static int Row(int id)
        {
            for (int i = 0; i < Rules147.Boards.GetLength(0); ++i)
                if (Rules147.Boards[i,0] == id) return i;
            return -1;
        }
        // M10046 uses only the category ID for a guild ranking. Player lists use M2551.
        static ulong Key(int board, bool guild, bool cross) =>
            guild ? (uint)board : ((ulong)(uint)board << 32) | (cross ? 1U : 0U);
        public bool Receive(int board, bool guild, bool success, RankRow[] rows, RankRow own, bool cross = false)
        {
            int i = Row(board);
            if (!success || i < 0 || rows == null || guild != (Rules147.Boards[i,1] == 1)) return false;
            pages[Key(board,guild,cross)] = new List<RankRow>(rows);
            if (own == null) self.Remove(board);
            else self[board] = own;
            return true;
        }
        public RankRow Self(int board) => self.TryGetValue(board, out RankRow value) ? value : null;
        public IReadOnlyList<RankRow> Page(int board, bool cross = false)
        {
            int i = Row(board);
            if (i < 0) return Array.Empty<RankRow>();
            var rules = Rules147.Boards;
            if (rules[i,2] == 1) cross = true;
            if (rules[i,3] == 1) cross = false;
            if (!pages.TryGetValue(Key(board,rules[i,1] == 1,cross), out var rows)) return Array.Empty<RankRow>();
            int max = rules[i,4];
            if (max > 0 && rows.Count > max) rows.RemoveRange(max,rows.Count-max);
            return rows.AsReadOnly();
        }
        public int Count(int board, bool cross = false) => Page(board,cross).Count;
        public void Clear() { pages.Clear(); self.Clear(); }
    }
}
