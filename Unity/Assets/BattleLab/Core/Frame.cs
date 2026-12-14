using System;
using System.Collections.Generic;
using System.Linq;
using static BattleStudy.CombatMath;

namespace BattleStudy
{
    // 可插入觀測點的流程模型。僅模擬戰鬥進行中的固定步進。
    public static class Frame
    {
        // 101844, 101040。Action 代表外部方法，便於記錄執行順序。
        public static void Simulate(int id, int fps, Action<string, long> run, bool finished = false,
                                    Action<int> late = null)
        {
            var now = FrameTime(id, fps);
            run("UpdateContextTime", now);
            run("BeginFrame", now);
            run("RunCmd", now);
            if (!finished)
            {
                foreach (string system in new[]{"FTimerMgr","ActorEntityMgr","PlayerManager",
                        "BulletMgr","BattleGmMgr","ProfilerSnapManager"})
                    run(system, now);
                run("BattleLevelLogic.Update", now);
            }
            run("EndFrame", now);
            late?.Invoke(id);
        }

        // 98114。只對已被 98089 分到跳幀分支的實體呼叫。
        public static (bool Skip, long Dt) SkipCheck(int actorId, int frameId, int mode, long dt)
        {
            int bits = actorId ^ frameId;
            bool skip = mode == 2 ? (bits & 3) != 0 : (bits & 1) == 0;
            return (skip, skip ? dt : dt * (mode == 2 ? 4 : 2));
        }

        public class Tick
        {
            public long Due, Interval;
            public bool Loop, Destroyed;
            public Action Fire;
        }
        // 100510。以清單快照表達整批移出再呼叫，省略池化和物件釋放細節。
        public static void RunTimers(List<Tick> active, long now)
        {
            var batch = active.Where(t => t.Due <= now).OrderBy(t => t.Due).ToArray();
            active.RemoveAll(t => t.Due <= now);
            foreach (var t in batch)
            {
                if (!t.Destroyed) t.Fire();
                if (!t.Destroyed && t.Loop)
                {
                    t.Due = now + t.Interval;
                    active.Add(t);
                }
                else t.Destroyed = true;
            }
            active.Sort((a, b) => a.Due.CompareTo(b.Due));
        }
    }
}
