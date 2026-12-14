using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.Json;
using static BattleStudy.AgentNavigation;

namespace BattleStudy
{
    public static class AgentChecks
    {
        static void Check(bool pass, string label)
        {
            if (!pass) throw new InvalidDataException("AI check failed: " + label);
        }

        public static void Run(string repoRoot, Action<string> log)
        {
            string combat = Path.Combine(repoRoot, "data", "1.47", "combat");
            var options = new JsonSerializerOptions { IncludeFields = true };
            var trees = File.ReadLines(Path.Combine(combat,"ai-trees.jsonl"))
                .Select(row => JsonSerializer.Deserialize<AgentTree>(row, options)).ToDictionary(t => t.root);
            Check(trees.Count == 91 && trees.Values.Sum(t=>t.nodes.Length) == 876, "tree count");
            var kinds = new HashSet<string>();
            int steps=0, casts=0;
            foreach (var tree in trees.Values)
            {
                foreach (var n in tree.nodes) kinds.Add(n.type);
                foreach (double dist in new[] { 1.0, 6.0, 100.0 })
                foreach (double hp in new[] { 1.0, 0.50 })
                {
                    var frame = new AgentFrame { Distance=dist, HealthRatio=hp };
                    var runner = new AgentRunner(tree);
                    for (int i=0; i<900 && !runner.Finished; ++i)
                    {
                        var a = runner.Step(frame);
                        Check(a.Node > 0 && a.Kind != null, "empty action");
                        if (a.Started && a.Kind == "SkillAttackType")
                        {
                            Check(a.SkillSlot >= 1 && a.SkillSlot <= 7, "slot");
                            casts++;
                        }
                        ++steps;
                    }
                }
            }
            Check(kinds.Count==10 && steps==486108 && casts==20131, "task counts");
            log($"AI 91 trees, {kinds.Count} task types, {steps} updates, {casts} cast starts.");

            var sample = trees[910371];
            var enemy = File.ReadLines(Path.Combine(combat, "enemies.csv"))
                .Single(s => s.StartsWith("136322,", StringComparison.Ordinal)).Split(',');
            int[] skills = enemy[5].Split(' ').Select(int.Parse).ToArray();
            Check(int.Parse(enemy[3]) == sample.root, "actor to AI");
            var r = new AgentRunner(sample);
            var f = new AgentFrame();
            var horizontal = r.Step(f);
            Check(horizontal.Node == 1000 && horizontal.Value == 1.25, "horizontal sample");
            Check(r.Step(f).Node == 1004, "approach");
            var shot = r.Step(f);
            Check(shot.Node == 702 && shot.SkillSlot == 2 && shot.SkillId(skills) == 910372, "actor skill");
            Check(shot.SkillId(new[]{1}) == 0, "no second slot");
            Check(r.Step(f).Node == 604, "wait");
            for (int i=0; i<75; i++) Check(r.Step(f).Node == 604, "wait tick");
            Check(r.Step(f).Node == 900002 && r.Step(f).Node == 1021 && r.Step(f).Node == 702, "exit and loop");

            var distNode=sample.nodes.Single(n=>n.id==1021);
            Check(AgentRunner.DistanceIndex(distNode,2.5)==0 && AgentRunner.DistanceIndex(distNode,2.501)==1 &&
                  AgentRunner.DistanceIndex(distNode,29.999)==1 && AgentRunner.DistanceIndex(distNode,30)==2 &&
                  AgentRunner.DistanceIndex(distNode,30,true)==1,"near and far thresholds");
            r = new AgentRunner(sample);
            f = new AgentFrame { AtDestination=false, SkillFinished=false };
            Check(r.Step(f).Started && !r.Step(f).Started, "moving");
            f.AtDestination=true;
            Check(r.Step(f).Node==1000 && r.Step(f).Node==1004 && r.Step(f).Started, "arrived");
            f.Distance=99;
            Check(r.Step(f).Node==702 && !r.Step(f).Started, "sticky selection");
            f.SkillFinished=true;
            Check(r.Step(f).Node==702 && r.Step(f).Node==604, "skill finished");

            foreach (double hp in new[] { 0.499,0.50,0.501 })
            {
                f = new AgentFrame { HealthRatio=hp };
                r = new AgentRunner(trees[910271]);
                var result = Enumerable.Range(0,250).Select(_=>r.Step(f)).Where(a=>a.SkillSlot!=0).ToList();
                Check(result.Count>=2 && result[0].SkillSlot==1 && result[1].SkillSlot==(hp<=0.50 ? 2 : 1),
                      "half HP transition");
                Check(r.Property(1)==(hp<=0.50 ? 2 : 1), "property");
            }

            var random = trees[920081].nodes.Single(n=>n.id==920083);
            Check(AgentRunner.WeightedIndex(random,0.2)==0 && AgentRunner.WeightedIndex(random,0.20001)==1 &&
                  AgentRunner.WeightedIndex(random,0.9999)==4, "cumulative weights");
            f = new AgentFrame { Draw=()=>0.81 };
            r = new AgentRunner(trees[920081]);
            Check(r.Step(f).SkillSlot==6 && r.Step(f).SkillSlot==1 && r.Step(f).SkillSlot==5, "weighted skill");
            log("AI 136322 → 910371 → 702 → slot 2 → 910372. HP switch, loop and weights passed.");

            // Model a moving enemy from a synthetic starting point. The environment must signal arrival.
            r = new AgentRunner(sample);
            var target = new AgentPoint(-4,0);
            var position = new AgentPoint(10.5,2);
            var destination = position;
            bool moving = false;
            f = new AgentFrame { AtDestination=false };
            AgentAction observed = default;
            for (int i=0;i<600;i++)
            {
                f.Distance = position.Distance(target);
                f.AtDestination = moving && position.Distance(destination) <= 1e-9;
                observed = r.Step(f);
                if (observed.SkillSlot > 0) break;
                if (observed.Started)
                {
                    destination = Destination(observed, position, target);
                    moving = true;
                }
                if (f.AtDestination) moving = false;
                if (moving) position = position.Advance(destination, 2*f.Delta);
            }
            Check(observed.SkillId(skills)==910372 && Math.Abs(position.Distance(target)-2)<1e-8, "approach then skill");

            var bad = new AgentTree
            {
                root = 981102,
                nodes = new[] { new AgentNode { id=981102, type="SequeneceType", param=new double[10],
                    children=new[]{981102}, conditions=Array.Empty<AgentCondition>() } }
            };
            bool rejected = false;
            try { new AgentRunner(bad); } catch (InvalidDataException) { rejected=true; }
            Check(rejected, "cyclic input");

            int paths=0;
            foreach (string line in File.ReadLines(Path.Combine(combat,"tables","AITaskConfig.jsonl")))
            {
                using var record=JsonDocument.Parse(line);
                if (record.RootElement.GetProperty("Type").GetInt32()!=7) continue;
                double[] values = record.RootElement.GetProperty("Param").EnumerateArray().Select(v=>v.GetDouble()).ToArray();
                var path = Waypoints(values);
                int next = 0;
                var pos = new AgentPoint(0,0);
                for(int i=0;i<10000 && next<path.Length;i++) pos = Follow(pos,path,ref next,1,1.0/30);
                Check(next==path.Length && pos.Distance(path[path.Length-1])==0, "waypoints");
                ++paths;
            }
            Check(paths==33, "PathType records");
            var origin = new AgentPoint(0,0);
            Check(Circles(origin,1,new AgentPoint(3,0),2) && !Circles(origin,1,new AgentPoint(3.01,0),2),"circle edge");
            Check(BoxCircle(origin,1,1,new AgentPoint(4,5),5) && !BoxCircle(origin,1,1,new AgentPoint(4.01,5),5),"corner");
            Check(SegmentIntersection(origin,new AgentPoint(1,0),new AgentPoint(1,0),new AgentPoint(1,2)) &&
                  !SegmentIntersection(origin,new AgentPoint(2,0),new AgentPoint(1,0),new AgentPoint(3,0)), "line");
            var grid = new bool[,] {{true,true,true},{false,false,true},{true,true,true}};
            Check(GridRoute(grid,(0,0),(2,0)).Length==7, "grid detour");
            grid[1,2]=false;
            Check(GridRoute(grid,(0,0),(2,0)).Length==0, "blocked");
            log("AI 33 path records, circle, AABB, line and synthetic grid checks passed.");
        }
    }
}
