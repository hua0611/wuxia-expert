using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using static BattleStudy.CombatMath;

namespace BattleStudy
{
    public enum EffectResult
    {
        Added, Refreshed, Extended, Stacked, AtCap, Cleared, Blocked, Unknown,
        NotTriggered, Queued, Unsupported
    }

    // One recipient. Mutations are synchronous. Tick callbacks observe the state only.
    public sealed class EffectState
    {
        sealed class Pulse
        {
            public long Due, Interval, End;
            public EffectLayer Layer;
        }
        sealed class Item
        {
            public EffectRule Rule;
            public int Count, Seen;
            public long End, ClearAt;
            public EffectLayer Layer;
            public readonly List<Pulse> Timers=new List<Pulse>();
        }
        readonly EffectBook book;
        readonly Dictionary<int,Item> items=new Dictionary<int,Item>();
        readonly List<(long time,int id,int stack)> queue=new List<(long,int,int)>();
        readonly long dt;
        public int Frame { get; private set; }
        public long Now { get; private set; }
        public bool TargetDead, SourceDead, SourceMissing;
        public int SourceKind;
        public int Attempts { get; private set; }
        public int Ticks { get; private set; }
        public Action<int,EffectLayer> OnTick;
        public EffectBlock Block => items.Values.Aggregate(EffectBlock.None,(all,x)=>all|x.Rule.Block);
        public int Count(int id) => items.TryGetValue(id,out var x)?x.Count:0;
        public long Expires(int id) => items.TryGetValue(id,out var x)?x.End:0;
        public EffectLayer Current(int id) => items.TryGetValue(id,out var x)?x.Layer:null;
        public bool HasState(int state) => state!=0 && items.Values.Any(v=>v.Rule.State==state);

        public EffectState(EffectBook book,int fps=30)
        {
            this.book=book??throw new ArgumentNullException(nameof(book));
            if(fps!=30 && fps!=15) throw new ArgumentOutOfRangeException(nameof(fps));
            dt=FrameTime(1,fps);
        }

        // 98522, 98523: count attempts even if the caster/target gate fails.
        void Tick(EffectLayer layer)
        {
            Attempts++;
            if(TargetDead || SourceMissing || (SourceDead && SourceKind!=4)) return;
            Ticks++;
            OnTick?.Invoke(Frame,layer);
        }

        long Deadline(EffectRule rule,EffectLayer layer) =>
            rule.Timed && layer.Duration>0 ? checked(Now+layer.Duration) : 0;

        void Begin(Item item,EffectLayer layer)
        {
            if(!layer.HasTicks && item.Rule.Mode!=4) return;
            var p=new Pulse { Layer=layer, End=Deadline(item.Rule,layer), Interval=layer.Interval,
                Due=layer.HasTicks?checked(Now+layer.Interval):0 };
            item.Timers.Add(p);
            if(layer.HasTicks && layer.Immediate) Tick(layer);
        }

        // 99085, 99110. Assumes no extra stack allowances, control cooldown or immunity
        // callbacks. Positive explicit stack is absolute unless stackAdd is also supplied.
        public EffectResult Add(int id,int stack=0,int stackAdd=0)
        {
            if(!book.Rules.TryGetValue(id,out var rule) || book.Layer(id)==null) return EffectResult.Unknown;
            if(TargetDead || (rule.BuffType==2 && (Block&EffectBlock.Debuff)!=0)) return EffectResult.Blocked;
            int Cap(int n) => rule.Cap>0 ? Math.Min(n,rule.Cap) : n;
            if(!items.TryGetValue(id,out var item))
            {
                if(rule.Group>0)
                {
                    var group=items.Values.Where(x=>x.Rule.Group==rule.Group).ToList();
                    if(group.Count>0)
                    {
                        int previous=group[0].Rule.Priority;
                        if(rule.Priority>previous) return EffectResult.Blocked;
                        if(rule.Priority<previous) foreach(var old in group) items.Remove(old.Rule.Id);
                    }
                }
                int count=rule.Mode==4 ? 1 : Cap(Math.Max(1,stack));
                var layer=book.Layer(id,count);
                item=new Item { Rule=rule, Count=count, Layer=layer, End=Deadline(rule,layer) };
                items.Add(id,item);
                Begin(item,layer);
                return EffectResult.Added;
            }
            if(rule.Mode==1) return EffectResult.Blocked;
            int candidate=stack>0 ? stack : checked(item.Count+1);
            if(rule.Clear==2 && candidate>=rule.Param)
            {
                items.Remove(id);
                return EffectResult.Cleared;
            }

            // 99048: duration for ADD_ATTR uses the old attr before OnStackChanged.
            EffectResult result;
            switch(rule.Mode)
            {
                case 0:
                    item.End=Deadline(rule,item.Layer);
                    result=EffectResult.Refreshed;
                    break;
                case 2:
                    if(item.End!=0) item.End=checked(item.End+item.Layer.Duration);
                    result=EffectResult.Extended;
                    break;
                case 3:
                    item.End=Deadline(rule,item.Layer);
                    int next=Cap(stack>0 && stackAdd>0 ? checked(item.Count+stackAdd) : candidate);
                    result=next==item.Count ? EffectResult.AtCap : EffectResult.Stacked;
                    item.Count=next;
                    item.Layer=book.Layer(id,next);
                    foreach(var p in item.Timers) p.Layer=item.Layer;
                    break;
                case 4: // 99040: child instances retain their own deadlines.
                    item.End=Deadline(rule,item.Layer);
                    if(Cap(item.Count+1)<=item.Count) return EffectResult.AtCap;
                    item.Count++;
                    Begin(item,book.Layer(id));
                    return EffectResult.Stacked;
                default: return EffectResult.Unsupported;
            }
            if(item.Timers.Count!=0 && item.Layer.HasTicks && item.Layer.Immediate) Tick(item.Layer);
            return result;
        }

        // Called AFTER the skill's start or repeat event has been dispatched. Caller
        // supplies the recipient's role (0 caster, 1 hit target) and the Q32.32 draw.
        public EffectResult Trigger(int skill,int element,int kind,int eventId,int role,long draw,
            int? monsterType=null,int inheritedStack=0)
        {
            if(!book.Bindings.TryGetValue((skill,element),out var binding)) return EffectResult.Unknown;
            var e=binding.element;
            if(e.Switch || e.Kind>1 || e.ObjectType>1) return EffectResult.Unsupported;
            if(e.Kind!=kind || e.Event!=eventId || e.ObjectType!=role) return EffectResult.NotTriggered;
            if(kind==0 && role==1) return EffectResult.Unsupported; // 99870 L0044
            if(e.Condition==1 && e.State!=0 && !HasState(e.State)) return EffectResult.Blocked;
            if(e.Condition==2)
            {
                if(kind!=1 || eventId!=1 || role!=1) return EffectResult.Unsupported;
                if(!monsterType.HasValue || (e.MonsterType!=0 && e.MonsterType-1!=monsterType))
                    return EffectResult.Blocked;
            }
            if(draw<0 || draw>=One) throw new ArgumentOutOfRangeException(nameof(draw));
            if(!TestRate(e.Chance,()=>draw)) return EffectResult.NotTriggered;
            if(binding.buff==0 || book.Layer(binding.buff)==null || !book.Rules.ContainsKey(binding.buff))
                return EffectResult.Unknown;
            int stack=kind==1 && !e.RepeatStack ? inheritedStack : 0;
            if(e.Delay<=0) return Add(binding.buff,stack);
            queue.Add((checked(Now+e.Delay),binding.buff,stack));
            return EffectResult.Queued;
        }

        // 99034, 99035, 99038, 99039. Call only for an event emitted by the combat pipeline.
        public void ReloadStart() => Respond(8);
        public void ReloadEnd() => Respond(1);
        public void Attack() => Respond(3);
        public void Attacked() => Respond(9);
        void Respond(int ev)
        {
            foreach(var item in items.Values.ToArray())
            {
                var r=item.Rule;
                if((ev==3 && r.Clear==7) || (ev==9 && r.Clear==12))
                {
                    if(item.ClearAt==0) item.ClearAt=checked(Now+Divide(r.Param,100));
                }
                else if(r.Clear==ev && (ev==1 || ev==8 || ++item.Seen>=r.Param)) items.Remove(r.Id);
            }
        }

        // FTimerMgr before actor cleanup. Process at most one tick per timer per step.
        public void Step()
        {
            Frame=checked(Frame+1);
            Now=checked(Now+dt);
            for(int i=0;i<queue.Count;)
            {
                var request=queue[i];
                if(request.time>Now) { i++; continue; }
                queue.RemoveAt(i);
                Add(request.id,request.stack);
            }
            foreach(var item in items.Values.ToArray())
            {
                foreach(var p in item.Timers)
                    if(p.Due>0 && p.Due<=Now)
                    {
                        Tick(p.Layer);
                        p.Due=checked(Now+p.Interval);
                    }
                if((item.End!=0 && Now>=item.End) || (item.ClearAt!=0 && Now>=item.ClearAt))
                    items.Remove(item.Rule.Id);
                else if(item.Rule.Mode==4)
                {
                    item.Timers.RemoveAll(p=>p.End!=0 && Now>=p.End);
                    item.Count=item.Timers.Count;
                    if(item.Count==0) items.Remove(item.Rule.Id);
                }
            }
        }
    }

    public static class EffectLab
    {
        public static string Replay(string repoRoot,int buffId=312021,int fps=30,int frames=160,int reapplyAt=15)
        {
            if(frames<0 || frames>36000) throw new ArgumentOutOfRangeException(nameof(frames));
            var book=EffectBook.Load(repoRoot);
            if(!book.Rules.TryGetValue(buffId,out var rule) || book.Layer(buffId)==null)
                return "缺少 Buff 或首層設定 "+buffId;
            var run=new EffectState(book,fps);
            var s=new StringBuilder($"Buff {buffId}　{fps} Hz　替換規則 {rule.Mode}　層數上限 {rule.Cap}\n");
            s.AppendLine("以預設時長推演，示範攻擊 10000、雙方生命及上限 100000。基值未含後續修正。");
            if(book.Layer(buffId).Func!=0) s.AppendLine("僅執行生命週期，未執行額外函式 "+book.Layer(buffId).Func);
            run.OnTick=(frame,layer)=>{
                var tick=layer.BaseTick(10000,100000,100000,100000,100000);
                s.AppendLine($"+{frame} 幀　觸發　層表 {layer.Stack}　屬性 {layer.Attr}　"+
                    (tick.HasValue?$"效果類型 {tick.Value.impact}　基值 {tick.Value.value}":"未判讀基值"));
            };
            void Apply()
            {
                var result=run.Add(buffId);
                s.AppendLine($"+{run.Frame} 幀　{result}　{run.Count(buffId)} 層　狀態限制 {run.Block}");
            }
            Apply();
            for(int i=1;i<=frames;i++)
            {
                int before=run.Count(buffId);
                run.Step();
                if(i==reapplyAt) Apply();
                if(rule.Clear==9 && i%fps==0 && run.Count(buffId)>0)
                {
                    run.Attacked();
                    s.AppendLine($"+{i} 幀　假設收到一次有效受擊事件");
                }
                if(before>0 && run.Count(buffId)==0) s.AppendLine($"+{i} 幀　解除");
            }
            return s.Append($"共 {run.Ticks} 次觸發，剩餘 {run.Count(buffId)} 層。").ToString();
        }
    }
}
