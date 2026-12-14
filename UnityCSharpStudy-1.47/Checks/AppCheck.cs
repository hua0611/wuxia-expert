using System;
using System.Collections.Generic;
using C4Game;
using Study;

public static class AppCheck
{
    sealed class Probe : ILogicSys
    {
        readonly string name;
        readonly List<string> trace;
        public Action Hook;
        public bool Accept = true;
        public Probe(string n, List<string> output) { name = n; trace = output; }
        public bool OnInit() { trace.Add("init" + name); return Accept; }
        public void OnUpdate() { trace.Add("update" + name); Hook?.Invoke(); }
        public void OnLateUpdate() => trace.Add("late" + name);
        public void OnStart() => trace.Add("start" + name);
        public void OnDestroy() => trace.Add("end" + name);
        public void OnFixedUpdate() => trace.Add("fixed" + name);
        public void OnApplicationPause(bool pause) => trace.Add((pause ? "pause" : "resume") + name);
        public void OnRoleLogin() { }
        public void OnRoleLogout() { }
    }
    public static void Run(Action<string> log)
    {
        void Check(bool ok, string why) { if (!ok) throw new Exception("GameApp " + why); }
        var app = new GameApp();
        var trace = new List<string>();
        var a = new Probe("A", trace);
        var b = new Probe("B", trace);
        Check(!app.Register(new Probe("X", trace) { Accept=false }), "failed init");
        Check(app.Register(a) && !app.Register(a), "duplicate");
        a.Hook = () => { Check(app.Register(b), "add B"); a.Hook=null; };
        GameLogicMain.Attach(app);
        GameLogicMain.Start();
        GameLogicMain.Update();
        GameLogicMain.LateUpdate();
        GameLogicMain.FixedUpdate();
        GameLogicMain.Update();
        app.OnApplicationPause(true);
        app.Destroy();
        string path = string.Join(" ",trace);
        Check(path=="initX initA startA updateA initB lateA lateB fixedA fixedB updateA updateB pauseA pauseB endA endB",path);
        log("GameApp  " + path);
        foreach (int fps in new[]{15,30})
        {
            uint target = fps == 15 ? 16u : 30u;
            float t = 0;
            var sim = new FrameExperiment(fps, () => t);
            app = new GameApp();
            Check(app.Register(sim), "init");
            GameLogicMain.Attach(app);
            GameLogicMain.Start();
            for (int i=0; i<fps+2; i++) sim.Next();
            Check(sim.Step.CurrFrameId==fps+1 && sim.WaveFrame==target && sim.TimerFrame==target && sim.AiFrame==target, "step " + fps);
            log(fps + " Hz");
            foreach (string line in sim.Trace) log(line);
            log($"  Wave #{sim.WaveFrame}  Timer #{sim.TimerFrame}  AI #{sim.AiFrame}");
            app.Destroy();
            app = new GameApp();
            sim = new FrameExperiment(fps, () => t);
            app.Register(sim);
            GameLogicMain.Attach(app);
            GameLogicMain.Start();
            sim.Running = true;
            GameLogicMain.Update();
            t = 2.0f;
            GameLogicMain.Update();
            Check(sim.Step.CurrFrameId==fps+1 && sim.TimerFrame==target && sim.AiFrame==target && sim.WaveFrame==target,"catch up");
            app.Destroy();
        }
        GameLogicMain.Attach(null);
    }
}
