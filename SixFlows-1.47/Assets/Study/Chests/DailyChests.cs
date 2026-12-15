using System;
using System.Collections.Generic;

namespace SixFlows.Chests
{
    // A display-only projection. No account state or inventory changes here.
    public readonly struct Prize
    {
        public readonly uint Id;
        public readonly uint Count;
        public Prize(uint id, uint count) { Id = id; Count = count; }
    }

    // CSDailyMissionActiveEntry (7925), deliberately separate from weekly rewards.
    public sealed class Chest
    {
        public uint Threshold { get; }
        public byte HaveDrawn { get; }
        public uint CompleteTime { get; }
        public uint Exp { get; }
        public IReadOnlyList<Prize> Preview { get; }

        public Chest(uint threshold, bool drawn, params Prize[] preview)
            : this(threshold, (byte)(drawn ? 1 : 0), 0, 0, preview) { }

        public Chest(uint threshold, byte haveDrawn, uint completeTime, uint exp, params Prize[] preview)
        {
            if (preview == null) throw new ArgumentNullException(nameof(preview));
            Threshold = threshold; HaveDrawn = haveDrawn;
            CompleteTime = completeTime; Exp = exp;
            Preview = Array.AsReadOnly((Prize[])preview.Clone());
        }
    }

    public enum ChestAction { Preview, Request }

    public sealed class DailyChests
    {
        private readonly List<Chest> boxes = new List<Chest>();
        public uint Points { get; private set; }
        public int Count => boxes.Count;
        public Chest Get(int index) => boxes[index];

        public void Apply(uint points, params Chest[] entries)
        {
            if (entries == null) throw new ArgumentNullException(nameof(entries));
            Notify(true, points, entries.Length, entries);
        }

        // M8838 L0046–0062, M8793 L0039–0117. Replace, do not append.
        // Reject malformed counts before mutating the snapshot (study safeguard).
        public bool Notify(bool accepted, uint points, int validCount, Chest[] entries)
        {
            if (!accepted || entries == null || validCount < 0 || validCount > entries.Length)
                return false;
            Points = points;
            boxes.Clear();
            for (int i = 0; i < validCount; i++)
                if (entries[i] != null) boxes.Add(entries[i]);
            return true;
        }

        // M42561 L0026–0036 -> M22361. Signed slider arithmetic,
        // unlike the unsigned comparison when clicking a box.
        public float Fill
        {
            get
            {
                if (Count == 0) return 0f;
                int current = unchecked((int)Points), previous = 0;
                for (int i = 0; i < Count; i++)
                {
                    int end = unchecked((int)boxes[i].Threshold);
                    if (current <= end)
                    {
                        float fraction = unchecked(current - previous) / (float)unchecked(end - previous);
                        return (1f / Count) * (i + fraction);
                    }
                    previous = end;
                }
                return 1f;
            }
        }

        // M42591 L0021–0053. Only the threshold is passed to the request.
        public ChestAction Click(int index)
        {
            Chest entry = boxes[index];
            return entry.HaveDrawn == 0 && Points >= entry.Threshold
                ? ChestAction.Request : ChestAction.Preview;
        }

        // M42592 uses equality to 1 for grayscale and zero for effects 259/260.
        public bool Gray(int index) => Points >= boxes[index].Threshold && boxes[index].HaveDrawn == 1;
        public bool ShowEffects(int index) => Click(index) == ChestAction.Request;

        // M8796. Red node 41 also depends on task records and a separate sharing record.
        public bool Red(bool feature301Open, bool completedTaskUnclaimed = false,
                        bool shareTaskUnclaimed = false)
        {
            if (!feature301Open) return false;
            if (completedTaskUnclaimed) return true;
            for (int i = 0; i < Count; i++) if (ShowEffects(i)) return true;
            return shareTaskUnclaimed;
        }
        public static bool TaskReady(uint completeTime, byte haveDrawn) =>
            completeTime != 0 && haveDrawn == 0;

        // M8841. The successful result is presented, then a separate notification
        // supplies HaveDrawn. This method deliberately grants no inventory items.
        public IReadOnlyList<Prize> Reply(bool transportOK, int errorCode, params Prize[] actual)
        {
            if (!transportOK || errorCode != 0 || actual == null) return Array.Empty<Prize>();
            return Array.AsReadOnly((Prize[])actual.Clone());
        }

        // M42596 L0111–0158, field 61553. Position data only, never thresholds.
        private static readonly float[] ArrowX = { -160f, 15f, 192f, 370f, 620f };
        public static bool TryTip(int index, float width, out float arrowX, out float contentX)
        {
            arrowX = contentX = 0f;
            if ((uint)index >= ArrowX.Length) return false;
            arrowX = ArrowX[index];
            if (index >= 4) contentX = 20f - 0.5f * width;
            return true;
        }
    }
}
