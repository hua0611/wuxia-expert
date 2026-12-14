using System;
using System.Collections.Generic;
using System.IO;
using static BattleStudy.CombatMath;

namespace BattleStudy
{
    // Ground plane (x, z). Collisions convert inputs to Q32.32, path playback uses doubles.
    public readonly struct AgentPoint
    {
        public readonly double X, Z;
        public AgentPoint(double x, double z)
        {
            if (!(Math.Abs(x) <= 8000 && Math.Abs(z) <= 8000)) throw new ArgumentOutOfRangeException();
            X = x;
            Z = z;
        }
        public double Distance(AgentPoint b) => Math.Sqrt((X-b.X)*(X-b.X) + (Z-b.Z)*(Z-b.Z));
        public AgentPoint Advance(AgentPoint b, double length)
        {
            if (!(length >= 0)) throw new ArgumentOutOfRangeException(nameof(length));
            double distance = Distance(b);
            if (length >= distance) return b;
            return new AgentPoint(X + (b.X-X) * length/distance, Z + (b.Z-Z) * length/distance);
        }
    }

    public static class AgentNavigation
    {
        static long Q(double x) => checked((long)Math.Round(x * One, MidpointRounding.AwayFromZero));
        static long Radius(double r)
        {
            if (!(r >= 0 && r <= 8000)) throw new ArgumentOutOfRangeException(nameof(r));
            return Q(r);
        }
        static long Sq(long n) => Multiply(n,n);

        // 98176: equality is contact.
        public static bool Circles(AgentPoint a, double ra, AgentPoint b, double rb) =>
            Sq(Radius(ra) + Radius(rb)) >= Sq(Q(a.X)-Q(b.X)) + Sq(Q(a.Z)-Q(b.Z));

        // 98190. Box dimensions are half-extents, not diameters.
        public static bool BoxCircle(AgentPoint center, double halfWidth, double halfDepth, AgentPoint p, double r)
        {
            long x = Math.Abs(Q(center.X)-Q(p.X))-Radius(halfWidth);
            long z = Math.Abs(Q(center.Z)-Q(p.Z))-Radius(halfDepth);
            long radius = Radius(r);
            if (x > radius || z > radius) return false;
            return x <= 0 || z <= 0 || Sq(x)+Sq(z) <= Sq(radius);
        }

        // 102001. Parallel, including collinear, returns false. Endpoints count otherwise.
        public static bool SegmentIntersection(AgentPoint a, AgentPoint b, AgentPoint c, AgentPoint d)
        {
            long dx = Q(b.X)-Q(a.X), dz = Q(b.Z)-Q(a.Z);
            long ex = Q(d.X)-Q(c.X), ez = Q(d.Z)-Q(c.Z);
            long x = Q(c.X)-Q(a.X), z = Q(c.Z)-Q(a.Z);
            long det = Multiply(dx, ez)-Multiply(dz, ex);
            if (det == 0) return false;
            long u = Multiply(x, ez)-Multiply(z, ex), v = Multiply(x, dz)-Multiply(z, dx);
            // A quotient of magnitude > 2 lies outside [0,1] and could overflow FP.
            if (Math.Abs(u) > 2*Math.Abs(det) || Math.Abs(v) > 2*Math.Abs(det)) return false;
            u = Divide(u, det);
            v = Divide(v, det);
            return u >= 0 && u <= One && v >= 0 && v <= One;
        }

        // 98350. First parameter is the number of X/Z pairs.
        public static AgentPoint[] Waypoints(double[] param)
        {
            if (param == null || param.Length == 0 || !(param[0] >= 1 && param[0] <= (param.Length-1)/2) ||
                param[0] != (int)param[0]) throw new InvalidDataException("Invalid PathType count");
            var points = new AgentPoint[(int)param[0]];
            for (int i=0; i<points.Length; i++) points[i] = new AgentPoint(param[i*2+1], param[i*2+2]);
            return points;
        }

        // Simplified equivalent of 99485/99486 for a straight polyline and no interrupts.
        public static AgentPoint Follow(AgentPoint position, IReadOnlyList<AgentPoint> path,
                                         ref int next, double speed, double delta)
        {
            if (next < 0 || next > path.Count || !(speed >= 0 && delta >= 0) || double.IsInfinity(speed*delta))
                throw new ArgumentOutOfRangeException();
            double budget = speed*delta;
            while (next < path.Count)
            {
                var target = path[next];
                double segment = position.Distance(target);
                if (budget < segment) return position.Advance(target,budget);
                budget -= segment;
                position = target;
                next++;
            }
            return position;
        }

        public static AgentPoint Destination(AgentAction action, AgentPoint origin, AgentPoint target)
        {
            switch (action.Kind)
            {
                case "HorizontalMoveType": return new AgentPoint(action.Value,origin.Z);
                case "VerticalMoveType": return new AgentPoint(origin.X,action.Value);
                case "DirMoveType":
                    var p = action.Definition.param;
                    double len = Math.Sqrt(p[0]*p[0] + p[1]*p[1]);
                    return len == 0 ? origin : new AgentPoint(origin.X+p[0]*p[2]/len, origin.Z+p[1]*p[2]/len);
                case "ToMiniPosMoveType":
                case "ToMiniPosHorizontalMoveType":
                    // The caller chooses the target, including any horizontal projection.
                    return target.Advance(origin,action.Value);
                default: throw new ArgumentException("Not a destination task", nameof(action));
            }
        }

        // Optional lab solver. No evidence establishes a grid search for campaign monsters.
        // Unit-cost walkable cells only. The result includes endpoints, or is empty if unreachable.
        public static (int X, int Z)[] GridRoute(bool[,] passable, (int X, int Z) start, (int X, int Z) goal)
        {
            bool Open((int X, int Z) p) => p.X >= 0 && p.Z >= 0 && p.X < passable.GetLength(0)
                && p.Z < passable.GetLength(1) && passable[p.X,p.Z];
            if (!Open(start) || !Open(goal)) return Array.Empty<(int,int)>();
            var frontier = new Queue<(int X, int Z)>();
            var parent = new Dictionary<(int,int),(int,int)> { [start] = start };
            var offsets = new[] { (1,0),(0,1),(-1,0),(0,-1) };
            frontier.Enqueue(start);
            while (frontier.Count > 0)
            {
                var here = frontier.Dequeue();
                if (here == goal)
                {
                    var route = new List<(int,int)> { here };
                    while (here != start) { here = parent[here]; route.Add(here); }
                    route.Reverse();
                    return route.ToArray();
                }
                foreach (var (x,z) in offsets)
                {
                    var cell = (here.X+x, here.Z+z);
                    if (Open(cell) && parent.TryAdd(cell,here)) frontier.Enqueue(cell);
                }
            }
            return Array.Empty<(int,int)>();
        }
    }
}
