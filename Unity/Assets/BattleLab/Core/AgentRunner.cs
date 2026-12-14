using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using static BattleStudy.CombatMath;

namespace BattleStudy
{
    // Direct field names used by data/1.47/combat/ai-trees.jsonl.
    [Serializable] public sealed class AgentTree
    {
        public int root;
        public AgentNode[] nodes;
        public int[] missing;
    }

    [Serializable] public sealed class AgentNode
    {
        public int id;
        public string type;
        public int[] children;
        public double[] param;
        public AgentCondition[] conditions;
    }

    [Serializable] public sealed class AgentCondition
    {
        public string type;
        public double[] @params;
    }

    public sealed class AgentFrame
    {
        // The caller supplies the selected target and any asynchronous completions.
        public double Delta = 1.0 / 30, Distance = 2.5, HealthRatio = 1, IdleTimeRate;
        public bool AtDestination = true, SkillFinished = true, HasTarget = true;
        public bool TargetDead, Paused, Dead, GuardHit;
        public Func<double> Draw = () => 0.5; // reproducible demo input, not the client's RNG
    }

    public readonly struct AgentAction
    {
        public readonly int Node, SkillSlot;
        public readonly string Kind;
        public readonly bool Started;
        public readonly double Value; // Wait duration, remaining approach distance or chosen coordinate
        public readonly AgentNode Definition;
        internal AgentAction(AgentNode node, string kind, bool started, int slot = 0, double value = 0)
        {
            Definition = node;
            Node = node.id;
            Kind = kind;
            Started = started;
            SkillSlot = slot;
            Value = value;
        }
        public int SkillId(IReadOnlyList<int> orderedSkills) =>
            SkillSlot > 0 && SkillSlot <= orderedSkills.Count ? orderedSkills[SkillSlot - 1] : 0;
    }

    // 1.47 offline interpreter. One Step per logic update, one instance per actor.
    public sealed class AgentRunner
    {
        private sealed class State
        {
            public readonly AgentNode Node;
            public int Index, Slot;
            public bool Running;
            public long End;
            public double Value;
            public State(AgentNode node) => Node = node;
        }

        readonly Dictionary<int, AgentNode> nodes = new Dictionary<int, AgentNode>();
        readonly Dictionary<int, double> properties = new Dictionary<int, double>();
        readonly List<State> stack = new List<State>();
        readonly AgentNode root;
        long now;
        public bool Finished { get; private set; }
        public int Root => root.id;
        public double Elapsed => now / (double)One;
        public double Property(int index) => properties.TryGetValue(index, out var value) ? value : 0;
        public AgentRunner(AgentTree tree)
        {
            if (tree?.nodes == null || tree.missing?.Length > 0)
                throw new InvalidDataException("AI requires a complete tree");
            foreach (var n in tree.nodes)
            {
                if (n == null || n.id <= 0 || string.IsNullOrEmpty(n.type) || n.children == null ||
                    n.param?.Length != 10 || n.conditions == null || n.conditions.Any(c => c?.@params?.Length != 6) ||
                    n.param.Any(v => double.IsNaN(v) || double.IsInfinity(v)) || !nodes.TryAdd(n.id, n))
                    throw new InvalidDataException("Missing, duplicate or malformed AI node");
            }
            Validate(tree.root, new HashSet<int>(), new HashSet<int>());
            root = nodes[tree.root];
        }

        void Validate(int id, HashSet<int> ancestors, HashSet<int> done)
        {
            if (done.Contains(id)) return; // repeated edges are intentional
            if (!nodes.TryGetValue(id, out var n) || ancestors.Count >= 128 || !ancestors.Add(id))
                throw new InvalidDataException("Missing, cyclic or too deep AI node " + id);
            if (n.type == "BasePlayerDistance" && (n.children.Length != 3 || n.param[2] != 1 || n.param[3] != 1))
                throw new InvalidDataException("Only the observed count-one distance selector is supported");
            if (n.type == "RandomSelectType" && (n.children.Length > 10 ||
                n.param.Take(n.children.Length).Any(v => v < 0) || n.param.Take(n.children.Length).Sum() <= 0))
                throw new InvalidDataException("Invalid AI weights");
            foreach (int child in n.children) Validate(child, ancestors, done);
            ancestors.Remove(id);
            done.Add(id);
        }

        // The array in AICondition.CompareFuncs is initialized by 98236 and 98242..98247.
        static bool Compare(double x, int op, double y) => op switch
        {
            0 => false, 1 => x == y, 2 => x < y, 3 => x <= y, 4 => x > y, 5 => x >= y,
            _ => throw new InvalidDataException("AI comparison " + op)
        };

        bool Permitted(AgentNode n, AgentFrame frame)
        {
            foreach (var c in n.conditions)
            {
                double[] p = c.@params;
                bool pass = c.type switch
                {
                    "AICustomProperty" => Compare(Property((int)p[0]), (int)p[1], p[2]),
                    "AIRunProperty" when p[0] == 1 && p[1] == 2 => Compare(frame.HealthRatio, (int)p[2], p[3]),
                    _ => throw new NotSupportedException("Unsupported AI condition on " + n.id)
                };
                if (!pass) return false;
            }
            return true;
        }

        static double Draw(AgentFrame f)
        {
            double x = f.Draw();
            if (!(x >= 0 && x < 1)) throw new ArgumentOutOfRangeException(nameof(f.Draw));
            return x;
        }
        static double Range(double a, double b, AgentFrame f) => a == b ? a : a + (b - a) * Draw(f);
        static long Fixed(double v) => checked((long)Math.Round(v * One, MidpointRounding.AwayFromZero));

        // 98270 uses squared distance with asymmetric boundaries. 98273 checks the dead target slot first.
        public static int DistanceIndex(AgentNode n, double distance, bool targetDead = false)
        {
            if (distance < 0 || distance > 20000) throw new ArgumentOutOfRangeException(nameof(distance));
            double[] p = n.param;
            if (targetDead && p[4] >= 1) return (int)p[4] - 1;
            long d = Fixed(distance), a = Fixed(p[0]), b = Fixed(p[1]);
            long squared = Multiply(d, d);
            return squared <= Multiply(a, a) ? 0 : squared < Multiply(b, b) ? 1 : 2;
        }

        // 98354, 98356. The first cumulative weight >= the sampled value wins.
        public static int WeightedIndex(AgentNode n, double sample)
        {
            if (!(sample >= 0 && sample < 1)) throw new ArgumentOutOfRangeException(nameof(sample));
            double mark = n.param.Take(n.children.Length).Sum() * sample;
            double sum = 0;
            for (int i = 0; i < n.children.Length; ++i)
                if ((sum += n.param[i]) >= mark) return i;
            throw new InvalidDataException("No weighted AI choice");
        }

        public AgentAction Step(AgentFrame frame)
        {
            if (frame == null) throw new ArgumentNullException(nameof(frame));
            if (!(frame.Delta > 0 && frame.Delta <= 60) || !(frame.HealthRatio >= 0 && frame.HealthRatio <= 1))
                throw new ArgumentOutOfRangeException(nameof(frame));
            if (Finished) return new AgentAction(root, "Finished", false);
            now = checked(now + Fixed(frame.Delta));
            if (frame.Paused || frame.Dead) return new AgentAction(root, "Paused", false);
            var action = Visit(root, frame, 0);
            Finished = stack.Count == 0;
            return action;
        }

        // Separate per-occurrence state, so a node reused by two sibling slots can run twice.
        // The list holds only active invocations. A composite does not consume a second child
        // on the same tick when the previous one completes.
        AgentAction Visit(AgentNode n, AgentFrame f, int depth)
        {
            bool enter = depth == stack.Count;
            if (enter)
            {
                if (!Permitted(n, f)) return new AgentAction(n, "ConditionFailed", false);
                stack.Add(new State(n));
            }
            var s = stack[depth];
            var p = n.param;
            AgentAction Finish(string kind)
            {
                stack.RemoveAt(depth);
                return new AgentAction(n, kind, enter, s.Slot, s.Value);
            }
            switch (n.type)
            {
                case "SequeneceType": // 98365. Misspelling matches the source enum.
                    if (s.Index >= n.children.Length)
                    {
                        if (p[0] == 0 || n.children.Length == 0) return Finish("Exit");
                        s.Index = 0;
                    }
                    var child = Visit(nodes[n.children[s.Index]], f, depth + 1);
                    if (stack.Count == depth + 1) ++s.Index;
                    return child;

                case "BasePlayerDistance":
                case "RandomSelectType":
                    if (enter)
                    {
                        if (n.type == "BasePlayerDistance" && !f.HasTarget) return Finish("NoTarget");
                        s.Index = n.type == "BasePlayerDistance"
                            ? DistanceIndex(n, f.Distance, f.TargetDead) : WeightedIndex(n, Draw(f));
                        if (s.Index < 0 || s.Index >= n.children.Length) return Finish("Exit");
                    }
                    // 98276, 98357: wait until the next update to observe the child's exit.
                    if (!enter && stack.Count == depth + 1) return Finish("Exit");
                    return Visit(nodes[n.children[s.Index]], f, depth + 1);

                case "SettingCustomProperty":
                    properties[(int)p[0]] = p[1];
                    return Finish(n.type);

                case "SkillAttackType":
                    if (enter)
                    {
                        int count = (int)p[1];
                        if (count < 1 || count > 8) throw new InvalidDataException("Skill count on " + n.id);
                        int i = p[0] == 0 ? 0 : (int)(count * Draw(f));
                        s.Slot = (int)p[2 + i]; // 98372 subtracts one before slot lookup
                    }
                    s.Running = !f.SkillFinished;
                    break;

                case "WaitType":
                    if (enter)
                    {
                        long raw = Fixed(Range(p[0], p[1], f));
                        long duration = raw + Multiply(raw, Fixed(f.IdleTimeRate));
                        s.Value = duration / (double)One;
                        s.End = checked(now + duration);
                    }
                    s.Running = now < s.End;
                    break;

                case "HorizontalMoveType":
                case "VerticalMoveType":
                    if (enter) s.Value = Range(p[0], p[1], f);
                    s.Running = !f.AtDestination;
                    break;

                case "ToMiniPosMoveType":
                case "ToMiniPosHorizontalMoveType":
                    if (!f.HasTarget || f.TargetDead) return Finish("NoTarget");
                    if (enter) s.Value = f.Distance <= p[0] ? f.Distance : Range(p[0], Math.Min(f.Distance, p[1]), f);
                    s.Running = !f.AtDestination;
                    break;

                case "DirMoveType":
                case "PathType":
                    s.Running = !f.AtDestination;
                    break;

                case "GuardCircleType":
                case "GuardRectType":
                    s.Running = !f.GuardHit; // external overlap and update interval
                    break;

                default: throw new NotSupportedException("Unsupported AI node " + n.id + " / " + n.type);
            }
            return s.Running ? new AgentAction(n, n.type, enter, s.Slot, s.Value) : Finish(n.type);
        }
    }
}
