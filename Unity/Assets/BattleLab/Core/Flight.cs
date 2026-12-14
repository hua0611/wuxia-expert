using System;
using System.Linq;
using System.Collections.Generic;
using static BattleStudy.CombatMath;

namespace BattleStudy
{
    // 1.47 局部判讀。long 時間、倍率、座標及角度均用 Q32.32。
    // 限一般向外飛行。回程、隨機反彈、觸發子事件和場景邊界由呼叫端另行處理。
    public static class Flight
    {
        public enum Mode { Normal, Through, Reflect }
        public sealed class Slot
        {
            public int AttrType { get; }
            public long Param1 { get; }

            public Slot(int AttrType, long Param1)
            {
                this.AttrType = AttrType;
                this.Param1 = Param1;
            }
        }
        public sealed class Candidate
        {
            public int Id { get; }
            public long DistanceSquared { get; }
            public bool Dead { get; }

            public Candidate(int Id, long DistanceSquared, bool Dead = false)
            {
                this.Id = Id;
                this.DistanceSquared = DistanceSquared;
                this.Dead = Dead;
            }
        }

        // 99798, 99800, 99606。先選整個陣列，再取元素指定的索引。
        public static Slot Select(bool pvpLevelLogic, int index, Slot[] normal, Slot[] pvp)
            => (pvpLevelLogic ? pvp : normal)[index];

        // 99890 L0156–0421。角度相對於本次的發射方向。每個方向可能還有平行分支。
        public static long[] AutoAngles(int count, long delta, long randomMin = 0, long randomMax = 0,
            Func<long, long, long> draw = null)
        {
            if (count <= 0) return Array.Empty<long>();
            long first = Divide(-delta * (count - 1), 2 * One);
            var result = new long[count];
            bool random = Math.Abs(randomMax - randomMin) > Divide(1, 10);
            if (random && draw == null) throw new ArgumentException("需要提供角度亂數");
            for (int i = 0; i < count; i++)
                result[i] = first + delta * i + (random ? draw(randomMin, randomMax) : 0);
            return result;
        }

        // 99877、99899、99892、99893。假設首輪順利發出，沒有提前停止。
        // 每個回呼回傳一對數字，分別代表起始方向索引與本輪發射的方向數。
        public static IEnumerable<(int First, int Count)> AutoWaves(int count, bool byDirection, int sequence)
        {
            if (count <= 0) yield break;
            if (byDirection && count > 1)
            {
                for (int i = 0; i < count; i++) yield return (i, 1);
            }
            else
            {
                yield return (0, count);
                for (int i = 0; i < sequence; i++) yield return (0, count);
            }
        }

        // 99587, 99601。極小延遲在建立時已設為飛行中，其餘於 now >= start 通過。
        public static long FirstEligibleStep(long delay, int fps, bool speedAdjusted = false, long attackSpeed = 0)
        {
            long value = speedAdjusted ? Divide(delay, One + attackSpeed) : delay;
            return value <= Divide(1, 100) ? 0 : PlayRules.Frames(value, fps);
        }
        // 99601 L1426–1635，99594。單軸、正向、無重力與鎖定，假設途中無碰撞。
        public sealed class Line
        {
            public long Position { get; }
            public long Speed { get; }
            public long Distance { get; }

            public Line(long Position, long Speed, long Distance)
            {
                this.Position = Position;
                this.Speed = Speed;
                this.Distance = Distance;
            }
        }
        public static (Line Next, bool AtRange) Step(Line s, long dt, long acceleration, long range)
        {
            long dx = Multiply(s.Speed, dt), total = s.Distance + dx;
            return (new Line(s.Position + dx, s.Speed + Multiply(acceleration, dt), total),
                    range > Divide(1, 10000) && total >= range);
        }

        // 99541 → 98155 → 98195 → 98174 → 98178 → 98184 → 98185。
        // 限水平面上沿 Z 軸正向，簡化世界的 SphereRay，輸入為已取得的中心及運行時尺寸。
        public static bool AxialOverlap(long z0, long z1, long radius, long targetX, long targetZ,
            long actorRadius, long actorHeight, int state = 0, bool lossOfBarrier = false)
        {
            if (state == 7 || lossOfBarrier || z1 - z0 <= Divide(1, 10000)) return false;
            long zMid = Multiply(z0 + z1, One / 2);
            long halfX = Multiply(2 * radius + 2 * actorRadius, One / 2);
            long halfZ = Multiply(z1 - z0 + 2 * radius + actorHeight, One / 2);
            return Math.Abs(targetX) < halfX && Math.Abs(targetZ - zMid) < halfZ;
        }

        // 99522 L0049–0056、99537。使用上游的碰撞列表順序，不另排距離。
        public static List<int> NewContacts(IEnumerable<int> inOrder, HashSet<int> seen, int limit = 3)
        {
            var batch = new List<int>();
            if (limit <= 0) return batch;
            foreach (int actor in inOrder)
                if (seen.Add(actor))
                {
                    batch.Add(actor);
                    if (batch.Count >= limit) break;
                }
            return batch;
        }
        // 99607 L0241–0269。逐項處理後取 OR，不能用會提早結束的 Any 代替。
        public static bool ContinueAfterBatch(IEnumerable<int> batch, Func<int, bool> process)
        {
            bool keep = false;
            foreach (int id in batch) keep |= process(id);
            return keep;
        }
        // 99603、99604。candidates 是同一陣營查詢的結果，須包含中心本身（若原列表有）。
        // firstIgnore 是建立時參數。選定下一個目標不保證後續碰撞一定成立。
        public static int? NextReflect(int center, IReadOnlyList<Candidate> candidates,
            HashSet<int> seen, long maxDistance, bool allowReset, int? firstIgnore = null)
        {
            if (candidates.Count == 0) return null;
            if (allowReset && seen.Count >= candidates.Count && candidates.All(c => seen.Contains(c.Id)))
            {
                seen.Clear();
                if (firstIgnore.HasValue) seen.Add(firstIgnore.Value);
            }
            Candidate fresh = null, old = null;
            foreach (var c in candidates)
            {
                if (c.Id == center || c.Dead) continue;
                if (maxDistance > 0 && c.DistanceSquared > Multiply(maxDistance, maxDistance)) continue;
                if (!seen.Contains(c.Id))
                {
                    if (fresh == null || c.DistanceSquared < fresh.DistanceSquared) fresh = c;
                }
                else if (old == null || c.DistanceSquared < old.DistanceSquared) old = c;
            }
            return (fresh ?? old)?.Id;
        }
        // 99755。同一個限制器由多彈共用時，每個 actor 有各自的下一次可受擊時刻。
        public sealed class SharedLimit
        {
            readonly Dictionary<int, long> next = new();
            public bool Allow(int actor, long now, long duration)
            {
                if (next.TryGetValue(actor, out long due) && due > now) return false;
                next[actor] = now + duration;
                return true;
            }
        }

        // 99605、99606。以下是單一彈道的狀態，假設沒有 firstIgnorActor。
        public sealed class Chain
        {
            public int Contacts { get; private set; }
            public int UsedReflect { get; private set; }
            public long Ratio { get; private set; }
            public int? Last { get; private set; }
            public long LastTime { get; private set; }
            public Chain(long impactRatio, long castRatio) { Ratio = Multiply(impactRatio, castRatio); }

            // 同一目標的間隔只對「上一個」生效，與共享限制器和已命中名單分開處理。
            public bool Enter(int actor, long now, long gap)
            {
                if (Last == actor && LastTime + gap > now) return false;
                Last = actor; LastTime = now;
                return true;
            }
            // 傷害回呼在計數增加之前。穿透項請傳入本次已生效的屬性。
            public long BeforeDamage(Mode mode, long attrBonus, long firstBonus,
                long piercePer = 0, long pierceCap = 0)
            {
                long pierce = PierceRatio(mode == Mode.Through, Contacts, piercePer, pierceCap);
                long value = Multiply(Multiply(Ratio, One + attrBonus), One + pierce);
                return Contacts == 0 ? Multiply(value, One + firstBonus) : value;
            }
            // 即使 99606 因目標死亡或共享限制提前返回，外部仍可能增加計數。
            // 額外穿透只接受整數，避免推測 FP.ToInt 的小數轉換。反射額外值為 Q32。
            public bool Finish(Mode mode, int count, long nextFactor, int extraThrough = 0,
                long extraReflect = 0, int reflectFactorTimes = 0, Func<int?> choose = null)
            {
                Contacts++;
                if (mode == Mode.Normal) return false;
                if (mode == Mode.Through)
                {
                    if (count == -1 || Contacts > count + extraThrough) return false;
                }
                else if (mode == Mode.Reflect)
                {
                    if (UsedReflect * One >= count * One + extraReflect) return false;
                    UsedReflect++;
                    if (choose == null) throw new ArgumentException("需要提供反射搜尋結果");
                    if (!choose().HasValue) return false;
                    if (reflectFactorTimes == 0) nextFactor = Math.Max(One, nextFactor);
                    else if (Contacts - 1 >= reflectFactorTimes) return true;
                }
                else throw new NotSupportedException();
                Ratio = Multiply(Ratio, nextFactor);
                return true;
            }
        }

        // 99585、99586。成功穿透可觸發一次降速，時間到再恢復建立時速度。
        public sealed class Slowdown
        {
            bool pending, waiting;
            public long LastContact;
            public void Contact(long now, bool continued, long duration)
            {
                LastContact = now;
                if (continued && duration > 0) pending = waiting = true;
            }
            public long Adjust(long now, long speed, long initial, long loss, long min, long duration)
            {
                if (pending) { pending = false; return Math.Max(min, speed - loss); }
                if (waiting && now - LastContact >= duration) { waiting = false; return initial; }
                return speed;
            }
        }
    }
}
