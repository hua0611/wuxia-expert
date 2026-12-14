using System;
using System.IO;
using System.Linq;
using System.Text.Json;

namespace BattleStudy
{
    // Trace one configured enemy, not all enemies or all effects in the encounter.
    internal static class EncounterChecks
    {
        internal static void Run(string repoRoot,int level,int wave,Action<string> log)
        {
            var root=Path.Combine(repoRoot,"data","1.47","combat");
            var all=ClientWave.Load(repoRoot);
            if(!all.TryGetValue(level,out var stage))throw new ArgumentException("Unknown mainline level");
            var d=stage.SingleOrDefault(m=>m.Id==wave)??throw new ArgumentException("Unknown wave");
            if(d.Goal==0)throw new ArgumentException("No enemy in this event record");
            var battle=new ClientLoop(all,30);
            battle.Start();battle.UseLocalProfile();battle.Enter(level);battle.Begin();
            while (battle.Opened<stage.Length && battle.Frame<27000)
            {
                battle.Step();
                if(battle.Latest==d)break;
                if(battle.WaitingFor!=0)battle.Defeat(battle.WaitingFor,int.MaxValue);
            }
            if(battle.Latest!=d)throw new InvalidDataException("Wave trigger");
            var foe=File.ReadLines(Path.Combine(root,"enemies.csv")).Skip(1)
                .Select(s=>s.Split(',')).Single(x=>x[0]==d.Monster.ToString());
            var skills=foe[5].Split(' ',StringSplitOptions.RemoveEmptyEntries).Select(int.Parse).ToArray();
            var buffIds=foe[7].Split(' ',StringSplitOptions.RemoveEmptyEntries).Select(int.Parse).Where(x=>x!=0);
            var tree=JsonSerializer.Deserialize<AgentTree>(File.ReadLines(Path.Combine(root,"ai-trees.jsonl"))
                .ElementAt(int.Parse(foe[4])-1),new JsonSerializerOptions{IncludeFields=true});
            if(tree.root!=int.Parse(foe[3]))throw new InvalidDataException("Tree mismatch");
            var ai=new AgentRunner(tree);
            var fx=new EffectState(EffectBook.Load(repoRoot));
            log($"Level {level} wave {wave} frame {battle.Frame} monster {foe[1]} #{d.Monster} area {d.Area} AI {tree.root}");
            log("Inputs: 30 Hz, earlier bosses removed, distance 2.5, full HP, immediate action completion, draw 0.5, valid hit at 1, 2 and 3 seconds.");
            foreach(var id in buffIds)log($"  Attach {id}: {fx.Add(id)}");
            int firstSkill=0;
            bool sample=level==103603 && wave==3;
            for(int i=1;i<=90;i++)
            {
                fx.Step();
                if(!ai.Finished)
                {
                    var action=ai.Step(new AgentFrame());
                    if(action.Started)
                    {
                        int skill=action.SkillId(skills);
                        if(skill>0 && firstSkill==0)firstSkill=skill;
                        log($"  +{i} node {action.Node} {action.Kind}"+(skill>0?$" slot {action.SkillSlot} skill {skill}":""));
                    }
                }
                if(i%30!=0)continue;
                var before=fx.Block; fx.Attacked();
                log($"  +{i} hit {i/30}, flags {before} -> {fx.Block}");
                if(sample && fx.Block.HasFlag(EffectBlock.Invincible)!=(i<90))
                    throw new InvalidDataException("Unexpected immunity transition");
            }
            if(sample && (d.Monster!=136322 || tree.root!=910371 || firstSkill!=910372 || fx.Count(1104)!=0))
                throw new InvalidDataException("Unexpected stage, AI or buff link");
        }
    }
}
