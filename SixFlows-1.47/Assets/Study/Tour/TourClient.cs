using System;
using System.Collections.Generic;

namespace SixFlows.Tour
{
    // Award type and item id are different namespaces. Quality comes from the display projection.
    public readonly struct Award
    {
        public readonly int Type, Id, Count, Quality;
        public Award(int type, int id, int count, int quality = 0)
        {
            Type = type; Id = id; Count = count; Quality = quality;
        }
    }

    public enum BatchChoice { Skip, Insufficient, Ready }

    // A playback of client state. No random drops, inventory changes or mission progress are generated.
    public sealed class TourClient
    {
        int used, extra;
        bool notified;
        Award[] baseList = Array.Empty<Award>();
        Award[] quick = Array.Empty<Award>();
        public bool HasCounters => notified;
        public int? LastAssistantCount { get; private set; }
        public int AssistantSuccesses { get; private set; }

        // M11867. A result and a new snapshot are separate messages.
        public void Notify(int used, int extra)
        {
            this.used = used; this.extra = extra; notified = true;
        }

        public void Notify(int used, int extra, Award[] baseRewards)
        {
            Notify(used, extra);
            baseList = baseRewards == null ? Array.Empty<Award>() : (Award[])baseRewards.Clone();
        }

        // M11870, M49158. Use the first match even if there are later entries.
        public int BaseValue(int awardType)
        {
            foreach (var row in baseList)
                if (row.Type == awardType) return row.Count;
            return 0;
        }
        public int BaseExp => BaseValue(4);
        public int BaseGold => BaseValue(2);
        public int BaseHeroExp => BaseValue(15);

        // M49163. When no counters are supplied, this player conservatively disables actions.
        public int Remaining(int privilege) => notified ? unchecked(3 + privilege - used + extra) : 0;
        public bool CanQuick(int stamina, int cost, int privilege)
            => cost >= 0 && Remaining(privilege) > 0 && stamina >= cost;

        // M15306 uses the requested count. M15307 limits first, then checks the whole batch.
        public static int EstimatedCost(int selected, int cost) => unchecked(selected * cost);
        public BatchChoice Plan(bool open334, bool playerReady, int requested, int privilege,
                                int stamina, int cost, out int attempts)
        {
            attempts = 0;
            if (!open334 || !playerReady || requested <= 0 || cost < 0) return BatchChoice.Skip;
            attempts = Math.Max(0, Math.Min(requested, Remaining(privilege)));
            if (attempts == 0) return BatchChoice.Skip;
            return stamina < EstimatedCost(attempts, cost) ? BatchChoice.Insufficient : BatchChoice.Ready;
        }

        // Items-only convenience adapter. On error retain the previous successful result.
        public bool OnQuickResult(int error, int[] itemIds, int[] quantities)
        {
            if (error != 0 || itemIds == null || quantities == null || itemIds.Length != quantities.Length)
                return false;
            var list = new Award[itemIds.Length];
            for (int i = 0; i < list.Length; i++)
                list[i] = new Award(1, itemIds[i], quantities[i]);
            return OnQuickResult(false, 0, list);
        }

        // M11880 and M15308. The assistant's success counter is not RealTourCount.
        public bool OnQuickResult(bool transportError, int resultCode, Award[] list,
                                  int? assistantCount = null, bool hasPlayer = true)
        {
            if (transportError || resultCode != 0 || list == null) return false;
            foreach (var row in list) if (row.Count < 0) return false;
            if (assistantCount.HasValue)
            {
                if (!hasPlayer || assistantCount.Value < 0) return false;
                LastAssistantCount = assistantCount;
                AssistantSuccesses++;
            }
            quick = (Award[])list.Clone();
            return true;
        }

        public Award[] LastResult() => (Award[])quick.Clone();
        // Local summary only. Do not combine candidates from Slots.tsv.
        public int Displayed(int itemId)
        {
            int total = 0;
            foreach (var row in quick)
                if (row.Type == 1 && row.Id == itemId) total = checked(total + row.Count);
            return total;
        }

        // M11869. null means no update. The count is MainTourRedPoint on the client.
        public static bool? HangIndicator(bool open334, bool hasNode80, int awardCount, ref int shown)
        {
            if (!open334 || !hasNode80) return null;
            if (awardCount < 1 || shown > 0) return false;
            shown++;
            return true;
        }

        // M49165 compares the quality captured at the start of each outer iteration.
        // Intentionally avoid a general sort. The next comparison can use a stale quality.
        public static Award[] HangDisplay(Award[] hangRewards)
        {
            if (hangRewards == null) return Array.Empty<Award>();
            var rows = (Award[])hangRewards.Clone();
            for (int i = 0; i < rows.Length; i++)
            {
                int originalQuality = rows[i].Quality;
                for (int j = 0; j < rows.Length; j++)
                {
                    if (originalQuality <= rows[j].Quality) continue;
                    var swap = rows[i]; rows[i] = rows[j]; rows[j] = swap;
                }
            }
            return rows;
        }

        // M49158, M49164. The two external clamp calls are inferred.
        public static int HangSeconds(int start, int serverNow, int privilege3)
        {
            int cap = checked(54000 + privilege3);
            if (cap < 0) throw new ArgumentOutOfRangeException(nameof(privilege3));
            return (int)Math.Min(cap, Math.Max(0L, (long)serverNow - start));
        }
    }
}
