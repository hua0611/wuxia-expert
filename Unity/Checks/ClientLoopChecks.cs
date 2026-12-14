using System;
using System.IO;
using System.Linq;

namespace BattleStudy
{
    public static class ClientLoopChecks
    {
        static void Check(bool ok,string note)
        {
            if(!ok)throw new InvalidDataException("ClientLoop "+note);
        }
        static void Reject(Action call)
        {
            try {call();}
            catch(InvalidOperationException) {return;}
            throw new InvalidOperationException("Accepted illegal transition");
        }
        public static void Run(string root,Action<string> log)
        {
            var levels=ClientWave.Load(root);
            var lab=new ClientLoop(levels,30);
            Reject(lab.UseLocalProfile); Reject(lab.Step); Reject(lab.ReturnHome);
            lab.Start(); lab.UseLocalProfile(); lab.Enter(-1);
            Check(lab.State==ClientBattleState.LoadingErr,"missing stage");
            Reject(lab.Begin); lab.ReturnHome();
            lab.Enter(100101); lab.Begin();
            for(int i=0;i<29;i++)lab.Step();
            Check(lab.Spawned==0,"early spawn");
            lab.Step();
            Check(lab.Alive==1 && lab.Latest.Id==1 && lab.Latest.Monster==101102,"first spawn");
            for(int i=0;i<30;i++)lab.Step();
            Check(lab.Alive==2 && lab.Replaced==0,"second batch");
            Check(lab.Defeat(1,3)==2 && lab.Defeat(1,1)==0,"defeat bounded");
            for(int i=0;i<30;i++)lab.Step();
            Check(lab.Alive==2 && lab.Spawned==4 && lab.Replaced==2,"refill");
            Reject(lab.SettleLocally);
            while(lab.WaitingFor==0 && lab.Frame<10000)lab.Step();
            long paused=lab.ClockQ;
            for(int i=0;i<120;i++)lab.Step();
            Check(lab.ClockQ==paused && lab.WaitingFor==63 && lab.Alive==1,"boss pause");
            Check(lab.Despawned>0 && lab.Defeat(63,1)==1,"clear and boss");
            lab.Step();
            Check(lab.State==ClientBattleState.WaitFinStage,"end marker");
            lab.SettleLocally(); Reject(lab.SettleLocally); lab.ReturnHome();
            Check(lab.Screen==LabScreen.Lobby && lab.Completed==1,"return");
            log("100101 / 30 Hz: spawn #30, #60; after 2 defeats refill +2 at #90; boss #63 paused 120 frames.");
            lab.Enter(100102);lab.Begin();
            while(lab.WaitingFor==0 && lab.Frame<10000)lab.Step();
            paused=lab.ClockQ;
            Check(lab.WaitingFor==68 && lab.Defeat(68,1)==1,"intermediate boss");
            lab.Step();
            Check(lab.WaitingFor==0 && lab.ClockQ==paused,"mark wave finished");
            lab.Step();
            Check(lab.ClockQ==paused,"release after clock check");
            lab.Step();
            Check(lab.ClockQ==paused+CombatMath.FrameTime(1,30),"resume after release");
            log("100102 / 30 Hz: wave 68 defeated, marked, released, then clock resumed.");
            foreach(int fps in new[]{15,30})
            {
                var run=new ClientLoop(levels,fps);
                run.Start();run.UseLocalProfile();
                long frames=0,total=0,extra=0,rows=0;
                foreach(var entry in levels.OrderBy(pair=>pair.Key))
                {
                    run.Enter(entry.Key);run.Begin();
                    while(run.State==ClientBattleState.InBattle && run.Frame<fps*900)
                    {
                        run.Step();
                        if(run.State==ClientBattleState.InBattle && run.Alive!=0)run.DefeatAll();
                    }
                    Check(run.Opened==entry.Value.Length && run.Alive==0 && run.State==ClientBattleState.WaitFinStage,"finish "+entry.Key);
                    frames+=run.Frame;total+=run.Spawned;extra+=run.Replaced;rows+=run.Opened;
                    run.SettleLocally();run.ReturnHome();
                }
                Check(run.Completed==574 && rows==105177,"coverage");
                log($"ClientLoop ({fps} Hz, immediate external defeats): {run.Completed} stages, {rows} records, {frames} frames, {total} created including {extra} replacements");
            }
        }
    }
}
