using System;
using System.Collections.Generic;

namespace SixFlows.State
{
    // M8837 -> M8790. A notification supplies absolute progress, not the number of new actions.
    public readonly struct Day
    {
        public readonly int Id, Progress, Max;
        public readonly uint CompletedAt;
        public readonly byte Claimed;
        public Day(int id, int progress, int max, uint completedAt, byte claimed = 0)
        {
            Id = id; Progress = progress; Max = max; CompletedAt = completedAt; Claimed = claimed;
        }
        public bool Ready => CompletedAt != 0 && Claimed == 0;
        public static int Compare(Day a, Day b) // M8833
        {
            int v = (a.Claimed == 1).CompareTo(b.Claimed == 1);
            if (v != 0) return v;
            v = (b.CompletedAt != 0).CompareTo(a.CompletedAt != 0);
            return v != 0 ? v : a.Id.CompareTo(b.Id);
        }
    }

    public readonly struct Week
    {
        public readonly int Id, Progress;
        public readonly byte Claimed;
        public Week(int id, int progress, byte claimed = 0) { Id = id; Progress = progress; Claimed = claimed; }
        public bool Ready => Claimed == 0 && Rules.Target(Id, true) is int max && (long)Progress >= max;
    }

    public static class Rules
    {
        static int? Find(int id, bool weekly, int column)
        {
            var a = Config147.Missions;
            for (int i=0; i<a.GetLength(0); i++)
                if (a[i,0]==id && a[i,1]==(weekly ? 1 : 0)) return a[i,column];
            return null;
        }
        public static int? Behavior(int id, bool week) => Find(id, week, 2);
        public static int? Target(int id, bool week) => Find(id, week, 7);
        public static int? Active(int id, bool week) => Find(id, week, 9);
        public static int? Band(int level)
        {
            var a=Config147.Bands;
            for (int i=0; i<a.GetLength(0); i++)
                if (level>=a[i,1] && level<=a[i,2]) return a[i,0];
            return null;
        }
        public static int? WeekGroup(int level, int threshold)
        {
            int? band=Band(level);
            var a=Config147.WeekRewards;
            for (int i=0; i<a.GetLength(0); i++)
                if (band==a[i,0] && a[i,1]==threshold) return a[i,2];
            return null;
        }
    }

    public sealed class MissionBook
    {
        readonly List<Day> days = new List<Day>();
        readonly Dictionary<int,Week> weeks = new Dictionary<int,Week>();
        readonly HashSet<int> claimed = new HashSet<int>();
        public uint WeeklyPoints { get; private set; }
        public IReadOnlyList<Day> Daily => days.AsReadOnly();
        public bool HasReadyDay => days.Exists(x => x.Ready);
        public Week? FindWeek(int id) => weeks.TryGetValue(id,out Week row) ? row : (Week?)null;
        public Day? FindDay(int id)
        {
            int index=days.FindIndex(d => d.Id==id);
            return index<0 ? (Day?)null : days[index];
        }
        public void NotifyDaily(byte fullList, params Day[] entries)
        {
            if (entries==null) throw new ArgumentNullException(nameof(entries));
            if (fullList==1) days.Clear();
            foreach (var e in entries)
            {
                int i=fullList==1 ? -1 : days.FindIndex(d => d.Id==e.Id);
                if (i<0) days.Add(e); else days[i]=e;
            }
            days.Sort(Day.Compare);
        }

        // M8859 -> M8825. A zero-size task list clears old keys. Reward records always replace.
        public void NotifyWeekly(uint points, Week[] entries, params int[] drawn)
        {
            if (entries==null || drawn==null) throw new ArgumentNullException();
            WeeklyPoints=points;
            if (entries.Length==0) weeks.Clear();
            foreach (var r in entries) weeks[r.Id]=r;
            claimed.Clear();
            foreach (int value in drawn) claimed.Add(value);
        }
        public bool? WeeklyRed(bool enabled, int level)
        {
            if (!enabled) return false;
            foreach (var row in weeks.Values) if (row.Ready) return true;
            int? band=Rules.Band(level);
            if (!band.HasValue) return null; // No write on M8828's missing-list path.
            var a=Config147.WeekRewards;
            for (int i=0; i<a.GetLength(0); i++)
                if (a[i,0]==band && WeeklyPoints>=a[i,1] && !claimed.Contains(a[i,1])) return true;
            return false;
        }
    }

    public readonly struct StackValue
    {
        public readonly uint Gid, Item, Count;
        public StackValue(uint gid, uint item, uint count) { Gid=gid; Item=item; Count=count; }
    }
    public enum Feedback { Ignore, Error, Rewards, RewardsAndExperience }

    // M5598, M9453, M9472, M9457. A reward animation is independent of the two balance sources.
    public sealed class InventoryMirror
    {
        readonly Dictionary<uint,StackValue> byGid=new Dictionary<uint,StackValue>();
        readonly Dictionary<uint,ulong> money=new Dictionary<uint,ulong>();
        public bool HasBag { get; private set; }
        public int FarmRefreshes { get; private set; }
        public void NotifyBag(params StackValue[] items)
        {
            if (items==null) throw new ArgumentNullException(nameof(items));
            foreach (var s in items)
                if (s.Count==0) byGid.Remove(s.Gid); else byGid[s.Gid]=s;
            HasBag=true;
            FarmRefreshes++; // M5598 L0089. Counts refresh requests, not successful harvests.
        }
        public uint Count(uint item)
        {
            uint n=0;
            foreach (var s in byGid.Values) if (s.Item==item) n=unchecked(n+s.Count);
            return n;
        }
        public void NotifyWallet(uint type, ulong value) => money[type]=value;
        public ulong? Wallet(uint type) => money.TryGetValue(type,out ulong n) ? n : (ulong?)null;
        public static Feedback AwardResult(bool haveError, int ret, bool showExp)
        {
            if (haveError) return Feedback.Ignore;
            if (ret!=0) return Feedback.Error;
            return showExp ? Feedback.RewardsAndExperience : Feedback.Rewards;
        }
    }
}
