using System;
using System.Collections.Generic;

namespace SixFlows.Sign
{
    // Projection of the three scalar award fields. Item parameters are not interpreted here.
    public readonly struct Prize
    {
        public readonly int Kind, Id, Count;
        public Prize(int kind, int id, int count) { Kind = kind; Id = id; Count = count; }
    }

    public enum CellState { Unknown, Locked, Available, Received }

    // All configuration, dates and results are inputs. No account, network or reward generation.
    public sealed class SignSession
    {
        public const int NormalFunction = 631, NormalActivity = 83, NormalRed = 29;
        public const int NoviceFunction = 632, NoviceActivity = 85, NoviceRed = 30;

        private Prize[][] normal = Array.Empty<Prize[]>(), noviceTable = Array.Empty<Prize[]>();
        private readonly HashSet<int> received = new HashSet<int>();
        private int normalDay, span;
        private bool today, hasNormal, hasNovice;
        public int Round { get; private set; }

        // M10657 / M10659. Preserve order. Never merge ordinary and newcomer lists.
        public void Configure(bool novice, Prize[][] days)
        {
            if (days == null) throw new ArgumentNullException(nameof(days));
            var copy = new Prize[days.Length][];
            for (int i = 0; i < days.Length; ++i)
                copy[i] = days[i] == null ? Array.Empty<Prize>() : (Prize[])days[i].Clone();
            if (novice) noviceTable = copy;
            else normal = copy;
        }

        // M10660 / M10658 replace data. dayDifference is supplied from the caller's server calendar.
        public void NormalState(int round, int day, bool todayClaimed)
        {
            Round = round;
            normalDay = day;
            today = todayClaimed;
            hasNormal = true;
        }

        public void NoviceState(int dayDifference, int[] claimed)
        {
            if (claimed == null) throw new ArgumentNullException(nameof(claimed));
            span = dayDifference;
            received.Clear();
            received.UnionWith(claimed);
            hasNovice = true;
        }

        // M48042 / M48044. Distinguish a missing notification from a real all-zero payload.
        public CellState Cell(bool novice, int day)
        {
            if (day < 1 || day > 7 || !(novice ? hasNovice : hasNormal)) return CellState.Unknown;
            if (novice)
            {
                if (received.Contains(day)) return CellState.Received;
                return day <= (long)span + 1 ? CellState.Available : CellState.Locked;
            }
            if (day < normalDay || (day == normalDay && today)) return CellState.Received;
            return day == normalDay ? CellState.Available : CellState.Locked;
        }

        // M48046, including the two-instruction constant + add used in the locked branch.
        public static int CellText(CellState state)
        {
            switch (state)
            {
                case CellState.Received: return 21041399;
                case CellState.Available: return 20110003;
                case CellState.Locked: return 21043118;
                default: return 0;
            }
        }

        // M10664 / M10665. Normal uses the configured length, novice always walks seven days.
        public bool Red(bool novice, int day, bool featureOpen, bool activityOpen)
        {
            return featureOpen && activityOpen && (novice || day <= normal.Length)
                && Cell(novice, day) == CellState.Available;
        }

        // Offline eligibility combines the entry gates, cell state and presence of a rendered row.
        // It is not a prediction that the server will accept the claim.
        public bool CanClaim(bool novice, int day, bool featureOpen, bool activityOpen)
        {
            return Red(novice, day, featureOpen, activityOpen)
                && day <= (novice ? noviceTable : normal).Length;
        }

        public Prize[] Preview(bool novice, int day)
        {
            Prize[][] days = novice ? noviceTable : normal;
            return day >= 1 && day <= days.Length ? (Prize[])days[day - 1].Clone() : Array.Empty<Prize>();
        }

        // M48030: the large last cell is labelled seven. Position is one-based.
        public int ScreenLabel(bool novice, int position)
        {
            int n = (novice ? noviceTable : normal).Length;
            if (position < 1 || position > n) return 0;
            return position == n ? 7 : position;
        }

        // M48030 / M19375. Only the first award of each newcomer row is tested.
        public int? FeaturedHero()
        {
            foreach (Prize[] prizes in noviceTable)
                if (prizes.Length > 0 && prizes[0].Kind == 5) return prizes[0].Id;
            return null;
        }

        // M41987: look forward, skipping already unlocked or received days.
        // The first future row is selected even when the current day has not been claimed.
        public int BubbleDay()
        {
            if (!hasNovice) return 0;
            for (int i = 0; i < noviceTable.Length; ++i)
            {
                if ((long)span + 1 > i || received.Contains(i + 1)) continue;
                return i == 0 ? 0 : i + 1;
            }
            return 0;
        }

        public Prize? BubblePrize()
        {
            int day = BubbleDay();
            if (day == 0 || noviceTable[day - 1].Length == 0) return null;
            return noviceTable[day - 1][0];
        }

        // M41987 L0131-L0183. Model portrait first, item icon lookup can override it.
        // The caller owns the lookups. No bundled images, addresses or live item data.
        public string BubbleIcon(Func<int, int?> modelForHero, Func<int, string> portrait,
                                 Func<int, string> goodsIcon)
        {
            var maybe = BubblePrize();
            if (!maybe.HasValue) return null;
            Prize prize = maybe.Value;
            string heroIcon = null;
            if (prize.Kind == 5)
            {
                int? model = modelForHero(prize.Id);
                if (model.HasValue) heroIcon = portrait(model.Value);
            }
            return goodsIcon(prize.Id) ?? heroIcon;
        }

        // M48039. Newcomer claim has only Day, ordinary uses Round and Day.
        public bool Select(bool novice, int day, bool feature, bool activity, out int? round)
        {
            round = null;
            if (!CanClaim(novice, day, feature, activity)) return false;
            if (!novice) round = Round;
            return true;
        }

        // M10673 / M10675. Caller has already identified the reply type and transport status.
        // A valid response is display data. Do not write a balance or invent a progress event.
        public Prize[] Reply(bool novice, int errorCode, Prize[] actual)
        {
            if (errorCode != 0 || actual == null) return Array.Empty<Prize>();
            return (Prize[])actual.Clone();
        }

        // Host-side isolation for repeated offline runs. M10656 only proves a partial cleanup.
        public void Clear()
        {
            normal = noviceTable = Array.Empty<Prize[]>();
            received.Clear();
            hasNormal = hasNovice = today = false;
            span = Round = normalDay = 0;
        }
    }

    // M48032 / M48035. A UI countdown for activity 85, separate from claim authorization.
    public sealed class SignCountdown
    {
        public float Remaining { get; private set; }
        public bool Known { get; private set; }
        public bool Running => Known && Remaining > 0;
        public int TextId => !Known ? 0 : Running ? 20350001 : 21041498;

        public void Start(uint? activity85EndTime, int serverSeconds)
        {
            if (!activity85EndTime.HasValue) return;
            Known = true;
            Remaining = (float)((long)activity85EndTime.Value - serverSeconds);
        }

        public void Tick(bool skipCallback = false)
        {
            if (Running && !skipCallback) Remaining -= 1f;
        }
    }
}
