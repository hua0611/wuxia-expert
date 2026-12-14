using System;
using BattleCore;
using BattleCore.AiStudy;

public static class AiCheck
{
    private static void Check(bool ok, string reason)
    {
        if (!ok) throw new InvalidOperationException("AI " + reason);
    }

    public static void Run(Action<string> log)
    {
        var actor = new Actor { Target = new Actor { IsDied = true } };
        var replacement = new Actor();
        int searches = 0, casts = 0, draws = 0, exits = 0;
        actor.GetNearestTarget = (owner, range) =>
        {
            Check(owner == actor && range.Raw == FP.FromInt(1000).Raw, "重選範圍");
            searches++;
            return replacement;
        };
        actor.SendActorAITaskExit = owner => exits++;
        actor.GetSkillByIdx = index => new uint[] { 910371, 910372 }[index];
        actor.PlaySkill = (id, target, needState, force, bonus) =>
        {
            Check(id == 910372 && target == null && needState && !force && bonus.Raw == 0, "第 2 槽");
            casts++;
            actor.State = 3;
        };
        var duration = FP.FromRatio(5, 2);
        actor.Next = (lo, hi) =>
        {
            Check(lo.Raw == duration.Raw && hi.Raw == duration.Raw, "等待範圍");
            draws++;
            return lo;
        };

        // 依 1.47 節點 900002 的順序，省略每列尾端未使用的 0。
        var skill = new AISkillAttackTask();
        skill.Configure(actor, new TaskConfig { ID = 702, Type = 8, Param = new[] { FP.Zero, FP.One, FP.FromInt(2) } });
        var wait = new AIWaitTask();
        wait.Configure(actor, new TaskConfig { ID = 604, Type = 2, Param = new[] { duration, duration } });
        var sequence = new AISequeneceTask();
        Check(sequence.AIType == 0, "未綁定");
        sequence.Configure(actor, new TaskConfig { ID = 900002, Type = 101, Param = new[] { FP.Zero } }, skill, wait);
        sequence.Enter(1021);
        sequence.Update();
        sequence.Update();
        Check(searches == 1 && actor.Target == replacement && casts == 1 && skill.ParentId == 900002, "執行中不重放");
        actor.State = 1;
        sequence.Update();
        Check(exits == 1 && draws == 0, "同幀不能進入等待");

        actor.Time = FP.FromInt(10);
        actor.IdleTimeRate = FP.FromRatio(1, 2);
        sequence.Update();
        actor.IdleTimeRate = FP.Zero; // 不應改動已經算好的截止時間。
        FP end = FP.FromRatio(55, 4);
        actor.Time = FP.FromRaw(end.Raw - 1);
        sequence.Update();
        Check(exits == 1 && draws == 1 && wait.TaskStatus == AITaskStatus.RunningStatus, "截止前一個最小單位");
        actor.Time = end;
        sequence.Update();
        Check(exits == 2 && sequence.TaskStatus == AITaskStatus.RunningStatus, "等於截止時間");
        sequence.Update();
        Check(exits == 3 && sequence.TaskStatus == AITaskStatus.InvalidStatus, "父序列下一幀退出");

        // 沒有條件與條件清單裡有空參考，是兩條不同的返回路徑。
        var gate = new AIBaseTask();
        gate.Configure(actor, new TaskConfig());
        Check(gate.CheckCondition(), "空清單");
        gate.Configure(actor, new TaskConfig { Conditions = new Func<Actor, Actor, bool>[] { null } });
        Check(!gate.CheckCondition(), "清單內的 null 應回傳 false");

        var gone = new Actor { IsDestroyed = true };
        var gone2 = new Actor { IsDestroyed = true };
        Check(gone == null && !(gone is null) && gone.Equals(null), "自訂相等運算子");
        Check(gone == gone2 && !gone.Equals(gone2) && gone != replacement, "不同物件");
        actor.Target = gone;
        gate.Configure(actor, new TaskConfig());
        Check(gate.CheckCondition() && actor.Target == replacement && searches == 2, "重新搜尋已銷毀的目標");
        log($"Actor  destroyed == null → {gone == null}   destroyed is null → {gone is null}");

        // 自製邊界案例，確認不會卡在失敗的條件或空的循環。
        var blocked = new AIWaitTask();
        var blockedConfig = new TaskConfig { Param = new[] { duration, duration } };
        blockedConfig.Conditions = new Func<Actor, Actor, bool>[]
        {
            (owner, target) => false,
            (owner, target) => throw new InvalidOperationException("失敗後應停止檢查")
        };
        blocked.Configure(actor, blockedConfig);
        var loop = new AISequeneceTask();
        var loopConfig = new TaskConfig { Param = new[] { FP.FromInt(-1) } };
        loop.Configure(actor, loopConfig, blocked, NewImmediateTask(actor));
        loop.Enter(0);
        for (int i = 0; i < 4; i++) loop.Update();
        Check(exits == 5 && draws == 1 && loop.TaskStatus == AITaskStatus.RunningStatus, "跳過與循環");
        var empty = new AISequeneceTask();
        empty.Configure(actor, loopConfig);
        empty.Enter(0);
        empty.Update();
        Check(exits == 6 && empty.TaskStatus == AITaskStatus.InvalidStatus, "空序列退出");
        // 再用兩個候選槽驗證隨機分支。抽到 1.5，整數部分 1 選第二項。
        actor.Next = (lo, hi) =>
        {
            Check(lo.Raw == 0 && hi.Raw == FP.FromInt(2).Raw, "技能抽樣範圍");
            return FP.FromRatio(3, 2);
        };
        var randomSkill = new AISkillAttackTask();
        randomSkill.Configure(actor, new TaskConfig
        {
            Type = 8, Param = new[] { FP.One, FP.FromInt(2), FP.One, FP.FromInt(2) }
        });
        randomSkill.Enter(0);
        Check(casts == 2, "隨機候選槽");
        log("AI 900002 → 702 → 604 通過。序列中的第 2 槽只觸發一次，10 秒開始等待，13.75 秒準時退出。");
    }

    private static AIBaseTask NewImmediateTask(Actor actor)
    {
        var task = new AIBaseTask();
        task.Configure(actor, new TaskConfig());
        return task;
    }
}
