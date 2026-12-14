using System;
using System.Linq;
using static BattleStudy.CombatMath;

namespace BattleStudy
{
    public static class EffectChecks
    {
        public static void Run(string repoRoot, Action<string> log)
        {
            var book=EffectBook.Load(repoRoot);
            void Require(bool ok,string label)
            {
                if(!ok) throw new Exception("Buff 1.47: "+label);
            }
            Require(book.Rules.Count==14493 && book.LayerCount==23018 && book.ElementCount==3730 &&
                book.Bindings.Count==14288, "table lengths");
            int supported=0, empty=0;
            foreach(var binding in book.Bindings.Values)
            {
                if(binding.buff==0) empty++;
                else if(book.Layer(binding.buff)!=null && book.Rules.ContainsKey(binding.buff)) supported++;
            }
            Require(supported==12018 && empty==2243,"skill slots");

            var run=new EffectState(book);
            void Steps(int count) { while(count-->0) run.Step(); }
            int valid=0;
            foreach(var kv in book.Rules)
            {
                int id=kv.Key;
                run=new EffectState(book);
                if(book.Layer(id)==null)
                {
                    Require(run.Add(id)==EffectResult.Unknown,"missing layer");
                    continue;
                }
                valid++;
                Require(run.Add(id)==EffectResult.Added,"add "+id);
                Require(run.Count(id)==1,"first layer "+id);
                run.Step();
                run.Add(id);
                if(kv.Value.Mode==1) Require(run.Count(id)==1,"block "+id);
                run.Step();
            }
            Require(valid==14482,"available");
            run=new EffectState(book);
            run.Add(312021);
            Steps(15);
            run.Add(312021);
            Require(run.Count(312021)==2 && run.Current(312021).Param1==944892805L,"stack 2");
            Require(run.Current(312021).BaseTick(10000,0,0,0,0).Value.value==2199,"raw Q32");
            Steps(14);
            Require(run.Ticks==0,"pre-tick");
            run.Step();
            Require(run.Ticks==1,"original timer survived stack");
            Steps(105);
            Require(run.Ticks==4 && run.Count(312021)==0,"refreshed deadline");

            run=new EffectState(book);
            for(int n=0;n<10;n++) run.Add(312021);
            Require(run.Count(312021)==5 && run.Current(312021).Param1==2319282339L,"cap");
            run.Add(312021,2);
            Require(run.Count(312021)==2,"absolute stack");
            run.Add(312021,1,2);
            Require(run.Count(312021)==4,"relative stack");

            run=new EffectState(book);
            run.Add(3058);
            Require(run.Ticks==1,"instant");
            Steps(15);
            Require(run.Add(3058)==EffectResult.Refreshed && run.Ticks==2,"refresh instant");
            run.SourceDead=true;
            Steps(15);
            Require(run.Attempts==3 && run.Ticks==2,"dead source");
            run.SourceKind=4;
            Steps(30);
            Require(run.Ticks==3,"source type exception");
            run.TargetDead=true;
            Steps(30);
            Require(run.Ticks==3 && run.Attempts==5,"dead target");

            run=new EffectState(book);
            run.Add(262);
            Steps(5);
            Require(run.Add(262)==EffectResult.Blocked,"forbid");
            Steps(10);
            Require(run.Count(262)==0,"no refresh");
            run.Add(1123);
            long end=run.Expires(1123);
            Steps(15);
            Require(run.Add(1123)==EffectResult.Extended && run.Expires(1123)==end+10*One,"extend");

            run=new EffectState(book);
            run.Add(7588);
            Steps(15);
            run.Add(7588);
            Require(run.Count(7588)==2 && run.Add(7588)==EffectResult.AtCap,"coexist cap");
            Steps(48);
            Require(run.Count(7588)==1 && run.Ticks==3,"coexist A");
            Steps(15);
            Require(run.Count(7588)==0 && run.Ticks==4,"coexist B");

            run=new EffectState(book);
            run.Add(1104);
            run.Attacked(); run.Attacked();
            Require(run.Block.HasFlag(EffectBlock.Invincible),"immune");
            run.Attacked();
            Require(!run.HasState(25) && run.Count(1104)==0,"clear on third");
            run.Add(128); run.Add(454);
            run.ReloadStart();
            Require(run.Count(128)==1 && run.Count(454)==0,"reload start");
            run.ReloadEnd();
            Require(run.Count(128)==0,"reload end");
            run.Add(199); run.Attack(); Steps(5); run.Attack(); Steps(9);
            Require(run.Count(199)==1,"clear pending");
            run.Step();
            Require(run.Count(199)==0,"clear once");
            run.Add(3074); run.Add(3074);
            Require(run.Add(3074)==EffectResult.Cleared,"stack threshold");
            run.Add(104); run.Add(105);
            Require(run.Count(104)==1 && run.Count(105)==1,"equal priority");
            run.Add(101);
            Require(run.Count(104)==0 && run.Count(105)==0 && run.Add(102)==EffectResult.Blocked,"exclusion");
            run.Add(4557);
            Require(run.Block.HasFlag(EffectBlock.Debuff) && run.Add(3058)==EffectResult.Blocked,"debuff immunity");

            run=new EffectState(book);
            Require(run.Trigger(8041,1,0,0,0,0)==EffectResult.Added && run.Count(502)==1,"range");
            Require(run.Trigger(10161,1,1,1,1,0,1)==EffectResult.Blocked,"monster filter");
            Require(run.Trigger(10161,1,1,1,1,0,0)==EffectResult.Added && run.Count(536)==1,"monster match");
            Require(run.Trigger(40701,3,1,1,1,0)==EffectResult.Queued,"delay");
            Steps(14); Require(run.Count(8427)==0,"delay pending");
            run.Step(); Require(run.Count(8427)==1,"slot 1 resolved, ignore literal 118");
            long rate=book.Bindings[(512001,1)].element.Chance;
            Require(run.Trigger(512001,1,1,1,1,rate)==EffectResult.NotTriggered,"strict threshold");
            Require(run.Trigger(512001,1,1,1,1,rate-1)==EffectResult.Added && run.Count(118)==1,"direct");
            Require(run.Trigger(512001,1,1,7,1,0)==EffectResult.NotTriggered,"mismatched event");
            Require(EffectLab.Replay(repoRoot).Contains("2199"),"editor replay");
            log($"Buff checks passed: {valid} rules with layers, {supported} usable skill links, 5 modes, timers and triggers.");
        }
    }
}
