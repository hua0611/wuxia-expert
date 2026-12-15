using System;

namespace SixFlows.Home
{
    public static class StudyChecks
    {
        public static int Run()
        {
            int count = 0;
            void Check(bool ok)
            {
                if (!ok) throw new InvalidOperationException("Home " + (count + 1));
                count++;
            }
            var h = new HomeSession();
            Check(HomeSession.CropDuration(1) == 21600);
            Check(HomeSession.CropDuration(5) == 28800);
            Check(HomeSession.CropDuration(8) == 36000);
            Check(HomeSession.CropDuration(11) == 43200);
            Check(HomeSession.CropDuration(14) == 43200);
            h.SyncPlot(1, 1, 1, 200, .25f);
            Check(h.SecondsLeft(1, 190) == 13510);
            h.SyncPlot(1, 1, 1, 200, .00005f);
            Check(h.SecondsLeft(1, 200) == 17998);
            h.SyncPlot(1, 1, 3, 200);
            Check(h.SecondsLeft(1, 199) == 1);
            Check(h.SecondsLeft(1, 201) == 0);
            Check(h.ReadyPlots().Length == 0);
            h.SyncPlot(9, 14, 4, 100);
            h.SyncPlot(1, 1, 4, 200);
            Check(string.Join(",", h.ReadyPlots()) == "1,9");
            h.SyncPlot(1, 0, 0, 0);
            Check(h.ReadyPlots().Length == 1 && h.SecondsLeft(1, 201) == 0);
            Check(h.UnlockProgress(10101, 10101) == 0);
            h.SyncUnlock(10101, 10101, 4, 2);
            Check(!h.UnlockFinished(10101, 10101));
            Check(h.UnlockProgress(10101, 10101) == 4);
            h.SyncUnlock(10101, 10101, 4, 1);
            h.SyncUnlock(10101, 10102, 5, 1);
            h.SyncUnlock(10101, 10105, 400, 1);
            Check(h.UnlockFinished(10101, 10105));
            Check(!h.IsOpen(102));
            h.SyncGround(102, true);
            Check(h.IsOpen(102));
            Check(!h.CanCast(102, 101, true, true));
            h.SyncBait(101, 2);
            Check(h.CanCast(102, 101, true, true));
            Check(!h.CanCast(102, 101, false, true));
            Check(!h.CanCast(102, 101, true, false));
            Check(!HomeSession.Compatible(101, 104));
            Check(HomeSession.Compatible(102, 104));
            Check(!HomeSession.Compatible(102, 107));
            Check(HomeSession.Compatible(103, 107));
            Check(h.FirstAvailable(new [] { 104, 101 }) == 101);
            h.FishState = 5;
            Check(!h.CanCast(102, 101, true, true));
            h.FishState = 8;
            Check(h.IsAuto);
            h.FishState = 6;
            Check(!h.IsAuto && h.AutoQuit);
            h.FishState = 7;
            Check(!h.IsAuto && !h.AutoQuit);
            h.SyncFish(1, 777, 11011);
            Check(h.FishId(1, 777) == 11011);
            Check(h.FishId(2, 777) == 0);
            Check(h.GroupId(1, 777) == 1101);
            Check(!h.Discovered(1101) && !h.CanActivate(1101));
            h.SyncGroup(1101, 0);
            Check(h.CanActivate(1101) && !h.Active(1101));
            h.SyncGroup(1101, 2);
            Check(h.Active(1101) && !h.CanActivate(1101));
            var tasks = new FishingTasks(101, 1001);
            Check(tasks.BoxId == 42505 && tasks.BoxCount == 5);
            Check(!tasks.Sync(110005, 1, 1));
            tasks.Sync(110001, 1, 1);
            tasks.Sync(110002, 11, 10);
            tasks.Sync(110003, 5, 5);
            tasks.Sync(110004, 1, 1);
            Check(tasks.Completed == 3 && !tasks.Finished);
            tasks.Sync(110002, 10, 10);
            tasks.Sync(110002, 10, 10);
            Check(tasks.Finished && !tasks.Received);
            for (int i = 0; i < Catalog.Tasks.GetLength(0); i++)
            {
                var t = new FishingTasks(Catalog.Tasks[i, 0], Catalog.Tasks[i, 1]);
                for (int j = 2; j < 6; j++)
                {
                    int task = Catalog.Tasks[i, j];
                    uint target = (uint)t.ConfiguredTarget(task);
                    if (target > 0) t.Sync(task, target, target);
                }
                Check(t.Finished && t.BoxId > 0 && t.BoxCount > 0);
            }
            return count;
        }
    }
}
