using System;
using System.Collections.Generic;

namespace SixFlows.Home
{
    // All notifications are injected offline. No implicit harvest, roll or balance update.
    public sealed class HomeSession
    {
        private struct Plot { public int Crop, Status; public uint End; public float Reduction; }
        private readonly Dictionary<int, Plot> plots = new Dictionary<int, Plot>();
        private readonly HashSet<int> open = new HashSet<int>();
        private readonly Dictionary<(int, int), (uint Value, byte Done)> unlocks =
            new Dictionary<(int, int), (uint, byte)>();
        private readonly Dictionary<int, uint> bait = new Dictionary<int, uint>();
        private readonly Dictionary<(int Type, uint Gid), int> backpack = new Dictionary<(int, uint), int>();
        private readonly Dictionary<int, byte> album = new Dictionary<int, byte>();

        // M7820 / M39258. Plot messages are authoritative even when timers disagree.
        public void SyncPlot(int plot, int crop, int status, uint endTime, float reduction = 0)
        {
            if (plot < 1 || plot > 9 || status < 0 || status > 4 || !(reduction >= 0 && reduction <= 1))
                throw new ArgumentOutOfRangeException();
            plots[plot] = new Plot { Crop = crop, Status = status, End = endTime, Reduction = reduction };
        }

        private static int Quality(int crop)
        {
            for (int i = 0; i < Catalog.Crops.GetLength(0); i++)
                if (Catalog.Crops[i, 0] == crop) return Catalog.Crops[i, 1];
            throw new ArgumentOutOfRangeException(nameof(crop));
        }

        // M7688, M39651. Round each future stage independently, using float multiplication.
        private static int LaterStages(int crop, int status, float reduction)
        {
            int q = Quality(crop), seconds = 0;
            for (int i = 0; i < Catalog.Stages.GetLength(0); i++)
                if (Catalog.Stages[i, 0] == q && Catalog.Stages[i, 1] > status)
                    seconds += (int)Math.Floor((1f - reduction) * Catalog.Stages[i, 2]);
            return seconds;
        }
        public static int CropDuration(int crop) => LaterStages(crop, 0, 0);
        public long SecondsLeft(int plot, int now)
        {
            Plot p = plots[plot];
            if (p.Crop == 0) return 0;
            uint finish = unchecked(p.End + (uint)LaterStages(p.Crop, p.Status, p.Reduction));
            return Math.Max(0L, (long)finish - now);
        }
        public int[] ReadyPlots()
        {
            var ids = new List<int>();
            for (int id = 1; id <= 9; id++)
                if (plots.TryGetValue(id, out Plot p) && p.Status == 4) ids.Add(id);
            return ids.ToArray();
        }

        // M7909 and M7910 use separate maps. Do not promote the ground just because tasks look complete.
        public void SyncGround(int ground, bool isOpen)
        {
            if (isOpen) open.Add(ground);
            else open.Remove(ground); // harness allows a new snapshot to remove an entry
        }
        public bool IsOpen(int ground) => open.Contains(ground);
        public void SyncUnlock(int task, int sub, uint value, byte completed) =>
            unlocks[(task, sub)] = (value, completed);
        public bool UnlockFinished(int task, int sub) =>
            unlocks.TryGetValue((task, sub), out var x) && x.Done == 1;
        public uint UnlockProgress(int task, int sub) =>
            unlocks.TryGetValue((task, sub), out var x) ? x.Value : 0u;

        public int FishState { get; set; }
        public bool IsAuto => FishState == 5 || FishState == 8;
        public bool AutoQuit => FishState == 6;
        public void SyncBait(int id, uint count) => bait[id] = count;
        public uint Remaining(int id) => bait.TryGetValue(id, out uint qty) ? qty : 0;
        public int FirstAvailable(IEnumerable<int> orderedIds)
        {
            foreach (int id in orderedIds) if (Remaining(id) > 0) return id;
            return 0;
        }
        // M7986. Precomputed for exactly the nine GAT pools and nine baits.
        public static bool Compatible(int ground, int id)
        {
            for (int i = 0; i < Catalog.Bait.GetLength(0); i++)
                if (Catalog.Bait[i, 0] == ground && Catalog.Bait[i, 1] == id)
                    return Catalog.Bait[i, 2] == 1;
            return false;
        }
        // M39948 manual inputs. The connection and UI flags are supplied by the caller.
        public bool ManualInputs(int id, bool connected, bool rodPresent, bool autoUi) =>
            !autoUi && connected && rodPresent && Remaining(id) != 0;

        // Composite preflight for this study. M39948 does not directly call M7986.
        public bool CanCast(int ground, int id, bool connected, bool rodPresent) =>
            IsOpen(ground) && Compatible(ground, id) && ManualInputs(id, connected, rodPresent, IsAuto);

        // M7920 selects by type and instance GID. FishID in the static table is a separate key.
        public void SyncFish(int type, uint gid, int fishId) => backpack[(type, gid)] = fishId;
        public int FishId(int type, uint gid) => backpack.TryGetValue((type, gid), out int fish) ? fish : 0;
        public int GroupId(int type, uint gid)
        {
            int id = FishId(type, gid);
            for (int i = 0; i < Catalog.Fish.GetLength(0); i++)
                if (Catalog.Fish[i, 0] == id && Catalog.Fish[i, 2] == type) return Catalog.Fish[i, 1];
            return 0;
        }
        public void SyncGroup(int group, byte active) => album[group] = active;
        public bool Discovered(int group) => album.ContainsKey(group);
        public bool Active(int group) => album.TryGetValue(group, out byte state) && state != 0;
        public bool CanActivate(int group) => album.TryGetValue(group, out byte state) && state == 0;
    }

    // M7652. The local model waits for a pair of values before counting any entry.
    public sealed class FishingTasks
    {
        private readonly int[] ids = new int[4];
        private readonly bool[] complete = new bool[4];
        public int BoxId { get; }
        public int BoxCount { get; }
        public bool Received { get; set; }
        public FishingTasks(int ground, int taskGroup)
        {
            for (int i = 0; i < Catalog.Tasks.GetLength(0); i++)
            {
                if (Catalog.Tasks[i, 0] != ground || Catalog.Tasks[i, 1] != taskGroup) continue;
                for (int j = 0; j < 4; j++) ids[j] = Catalog.Tasks[i, 2 + j];
                BoxId = Catalog.Tasks[i, 6];
                BoxCount = Catalog.Tasks[i, 7];
                return;
            }
            throw new ArgumentException("Missing task group");
        }
        // M7653 initializes goals from the local task config. Sync() accepts the received total.
        public int ConfiguredTarget(int task)
        {
            if (Array.IndexOf(ids, task) < 0) return 0;
            for (int i = 0; i < Catalog.Goals.GetLength(0); i++)
                if (Catalog.Goals[i, 0] == task) return Catalog.Goals[i, 1];
            return 0;
        }
        public bool Sync(int task, uint current, uint total)
        {
            int index = Array.IndexOf(ids, task);
            if (index < 0) return false;
            complete[index] = current == total;
            return true;
        }
        public int Completed => Array.FindAll(complete, x => x).Length;
        public bool Finished => Completed == ids.Length;
    }
}
