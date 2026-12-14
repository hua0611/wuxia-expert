using System;
using System.Collections.Generic;
using BattleCore;

public static class WavesCheck
{
    // 以下僅是測試替身，提供可改動的回傳值與查詢紀錄。
    private sealed class Actor : ActorEntity
    {
        public uint Id;
        public override uint ActorConfigId => Id;
    }

    private sealed class Manager : LevelMonsterMgr
    {
        public readonly Dictionary<uint,LevelWaveConfig> Configs = new Dictionary<uint,LevelWaveConfig>();
        public bool Finished, Created;
        public int FinishCalls, CreateCalls;
        public override LevelWaveConfig GetWaveConfigByID(uint waveID) =>
            Configs.TryGetValue(waveID, out var cfg) ? cfg : null;
        public override bool isWaveFinish(uint waveID)
        {
            FinishCalls++;
            return waveID == 7 && Finished;
        }
        public override bool isWaveCreate(uint waveID)
        {
            CreateCalls++;
            return waveID == 8 && Created;
        }
    }

    public static void Run(Action<string> log)
    {
        int count = 0;
        void Check(bool ok, string label)
        {
            if (!ok) throw new InvalidOperationException("Wave check: " + label);
            count++;
        }

        var mgr = new Manager();
        var ctr = new WaveFuncCtr(null, mgr);
        Check(ctr.CreateWaveFunc(null) == null, "null config");
        var unknown = ctr.CreateWaveFunc(new LevelWaveConfig { TriggerType = 99 });
        Check(!unknown.Trigger(FP.One) && !unknown.TriggerSkillEvent(null, 0), "fallback");
        Check(!new WaveFuncByTime().Trigger(FP.Zero), "uninitialized time");

        var at = FP.FromInt(3);
        var timer = ctr.CreateWaveFunc(new LevelWaveConfig { TriggerType = 1, TriggerTime = at });
        Check(timer is WaveFuncByTime, "type 1");
        Check(!timer.Trigger(FP.FromRaw(at.Raw - 1)), "one unit early");
        Check(timer.Trigger(at), "exact threshold");
        Check(timer.Trigger(FP.FromRaw(at.Raw + 1)), "one unit late");
        Check(!timer.Trigger(FP.Zero), "time predicate has no memory");

        var skillCfg = new LevelWaveConfig { TriggerType = 2, TriggerParams = new[] { 77, 42 } };
        var cast = ctr.CreateWaveFunc(skillCfg);
        var actor = new Actor { Id = 77 };
        Check(cast is WaveFuncByMonsterPlaySkill && !cast.Trigger(FP.One), "type 2");
        Check(!cast.TriggerSkillEvent(actor, 41), "wrong skill");
        Check(!cast.TriggerSkillEvent(new Actor { Id = 78 }, 42), "wrong actor");
        Check(cast.TriggerSkillEvent(actor, 42) && cast.Trigger(FP.Zero), "matched");
        Check(!cast.TriggerSkillEvent(actor, 41) && cast.Trigger(FP.Zero), "sticky event flag");
        cast.OnCreate(ctr, skillCfg);
        Check(!cast.Trigger(FP.One), "reinitialization");
        skillCfg.TriggerParams[0] = -1;
        Check(!cast.TriggerSkillEvent(new Actor { Id = uint.MaxValue }, 42), "signed parameter");

        var stateCfg = new LevelWaveConfig { TriggerType = 3, TriggerParams = new[] { 7, 8 } };
        var state = ctr.CreateWaveFunc(stateCfg);
        Check(state is WaveFuncByWaveState && !state.Trigger(FP.One), "missing waves");
        mgr.Configs[7] = new LevelWaveConfig { WaveID = 7, EndType = 2 };
        mgr.Configs[8] = new LevelWaveConfig { WaveID = 8 };
        state.OnCreate(ctr, stateCfg);
        Check(!state.Trigger(FP.Zero), "both pending");
        mgr.Finished = true;
        int before = mgr.CreateCalls;
        Check(state.Trigger(FP.Zero) && mgr.CreateCalls == before, "first condition short circuits");
        mgr.Finished = false;
        int queries = mgr.FinishCalls;
        Check(state.Trigger(FP.Zero) && mgr.FinishCalls == queries, "sticky state flag");
        state.OnCreate(ctr, stateCfg);
        mgr.Created = true;
        Check(state.Trigger(FP.Zero), "second condition suffices");
        mgr.Created = false;
        mgr.Finished = true;
        before = mgr.CreateCalls;
        state.OnCreate(ctr, stateCfg);
        Check(mgr.CreateCalls == before + 1 && state.Trigger(FP.Zero), "init checks both");
        mgr.Configs[7].IsReplenishMonster = 1;
        state.OnCreate(ctr, stateCfg);
        Check(!state.Trigger(FP.One), "replenishment disables first");
        mgr.Configs[7].IsReplenishMonster = 0;
        mgr.Configs[7].EndType = 1;
        state.OnCreate(ctr, stateCfg);
        Check(!state.Trigger(FP.One), "end type filter");
        mgr.Configs.Remove(7);
        mgr.Created = true;
        state.OnCreate(ctr, stateCfg);
        Check(state.Trigger(FP.Zero), "missing first still checks second");
        ctr.OnDestroy();
        Check(timer.Trigger(at), "existing time rule is independent");
        log($"Wave triggers: {count} checks passed.");
    }
}
