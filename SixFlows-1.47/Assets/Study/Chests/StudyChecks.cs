using System;

namespace SixFlows.Chests
{
    public static class StudyChecks
    {
        // Thresholds, records, quantities and timestamps are synthetic test inputs.
        public static int Run()
        {
            int n = 0;
            void Check(bool ok) { if (!ok) throw new InvalidOperationException("DailyChests case " + (n+1)); n++; }
            var d = new DailyChests();
            Check(d.Count == 0 && d.Fill == 0f && !d.Red(true));
            var items = new[] { new Prize(10, 3), new Prize(12, 8) };
            var a = new Chest(15, false, items);
            var b = new Chest(65, false);
            items[0] = new Prize(7, 20);
            Check(a.Preview.Count == 2 && a.Preview[0].Id == 10);
            var entries = new[] { a, null, b, a };
            Check(d.Notify(true, 14, 3, entries));
            Check(d.Count == 2 && d.Get(1) == b);
            Check(!d.Notify(false, 200, 1, entries) && d.Points == 14);
            Check(!d.Notify(true, 200, 5, entries) && d.Count == 2);
            Check(!d.Notify(true, 200, -1, entries));
            Check(!d.Red(true) && d.Click(0) == ChestAction.Preview);
            Check(!d.Red(false, true, true));
            Check(d.Red(true, true) && d.Red(true, false, true));
            Check(DailyChests.TaskReady(1, 0) && !DailyChests.TaskReady(0, 0) && !DailyChests.TaskReady(1, 1));
            d.Apply(15, a, b);
            Check(d.Click(0) == ChestAction.Request && d.Fill == 0.5f);
            Check(d.ShowEffects(0) && !d.Gray(0) && d.Red(true) && !d.Red(false));
            Check(d.Reply(false, 0, items).Count == 0 && d.Red(true));
            Check(d.Reply(true, 8, items).Count == 0 && d.Red(true));
            Check(d.Reply(true, 0, items)[0].Id == 7 && d.Get(0).Preview[0].Id == 10);
            Check(d.Click(0) == ChestAction.Request);
            d.Apply(40, new Chest(15, true), b);
            Check(d.Gray(0) && !d.ShowEffects(0) && d.Click(0) == ChestAction.Preview);
            Check(d.Fill == 0.75f && !d.Red(true));
            d.Apply(65, new Chest(15, true), b);
            Check(d.Fill == 1f && d.Click(1) == ChestAction.Request);
            d.Apply(70, new Chest(65, (byte)2, 1, 90));
            Check(d.Fill == 1f && !d.Red(true) && !d.Gray(0) && d.Get(0).Exp == 90);
            d.Apply(0, new Chest(0, false));
            Check(float.IsNaN(d.Fill));
            d.Apply(0);
            Check(d.Count == 0 && d.Fill == 0f);
            Check(DailyChests.TryTip(0, 240f, out float x, out float c) && x == -160f && c == 0f);
            Check(DailyChests.TryTip(3, 240f, out x, out c) && x == 370f && c == 0f);
            Check(DailyChests.TryTip(4, 240f, out x, out c) && x == 620f && c == -100f);
            Check(!DailyChests.TryTip(5, 240f, out x, out c));
            Check(!DailyChests.TryTip(-1, 240f, out x, out c));
            return n;
        }
    }
}
