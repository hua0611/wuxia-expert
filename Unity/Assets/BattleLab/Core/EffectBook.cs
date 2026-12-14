using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.IO.Compression;
using System.Linq;
using System.Numerics;
using static BattleStudy.CombatMath;

namespace BattleStudy
{
    // Corresponds to BuffStateForbidRule.jsonl. Mask order defined in effect_export.py.
    [Flags]
    public enum EffectBlock
    {
        None=0, Move=1, Backwards=2, Attack=4, Ammo=8, Debuff=16,
        BarrierLoss=32, Invisible=64, Invincible=128, Selection=256, Counter=512
    }

    public sealed class EffectRule
    {
        public readonly int Id, Mode, Cap, BuffType, Group, Priority, State, Clear, Param;
        public readonly bool Timed;
        public readonly EffectBlock Block;
        internal EffectRule(long[] x)
        {
            Id=(int)x[0]; Timed=x[1]==0; Mode=(int)x[2]; Cap=(int)x[3]; BuffType=(int)x[4];
            Group=(int)x[5]; Priority=(int)x[6]; State=(int)x[7]; Clear=(int)x[8]; Param=(int)x[9];
            Block=(EffectBlock)x[10];
        }
    }

    public sealed class EffectLayer
    {
        public readonly int Id, Stack, Attr, Func;
        public readonly long Duration, Interval, Param1, Param2;
        public readonly bool Immediate, RemoveWhenDie;
        public bool HasTicks => Interval>0 && Attr>=2 && Attr<=14;
        internal EffectLayer(long[] x)
        {
            Id=(int)x[0]; Stack=(int)x[1]; Duration=x[2]; Interval=x[3]; Immediate=x[4]!=0;
            Attr=(int)x[5]; Param1=x[6]; Func=(int)x[7]; RemoveWhenDie=x[8]!=0; Param2=x[9];
        }

        // 98519. Base value BEFORE ProcessDamageInfo, defense, modifiers or HP events.
        // Inputs are already sampled integer stats. Never treat unsupported branches as zero.
        public (int impact, BigInteger value)? BaseTick(BigInteger casterAttack, BigInteger casterMaxHP,
            BigInteger casterHP, BigInteger targetMaxHP, BigInteger targetHP)
        {
            BigInteger Compute(BigInteger x) => Scale(x, Param1)+(Param2>>32);
            switch (Attr)
            {
                case 2: return (6, BigInteger.Max(1,Compute(casterAttack)));
                case 3: return (6,Compute(targetMaxHP));
                case 4: return (4,Compute(casterAttack));
                case 5: return (4,Compute(targetMaxHP));
                case 6: return (6,Compute(targetHP));
                case 7: return (9,BigInteger.Max(1,Compute(casterAttack)));
                case 8: return (6,Compute(casterHP));
                case 9: return (9,BigInteger.Max(1,Compute(casterMaxHP)));
                default: return null;
            }
        }
    }

    public sealed class EffectTrigger
    {
        public readonly int Display, Element, Kind, Event, ObjectType, Condition, State, MonsterType, ShootId, SelfId;
        public readonly long Chance, Delay;
        public readonly bool RepeatStack, Switch;
        internal EffectTrigger(long[] x)
        {
            Display=(int)x[0]; Element=(int)x[1]; Kind=(int)x[2]; Event=(int)x[3]; ObjectType=(int)x[4];
            Chance=x[8]; Delay=x[9]; Condition=(int)x[10]; State=(int)x[11]; MonsterType=(int)x[12];
            RepeatStack=x[13]!=0; Switch=x[14]!=0; ShootId=(int)x[15]; SelfId=(int)x[16];
        }
    }

    public sealed class EffectBook
    {
        readonly Dictionary<int,List<EffectLayer>> groups = new Dictionary<int,List<EffectLayer>>();
        readonly Dictionary<int,EffectRule> rules = new Dictionary<int,EffectRule>();
        readonly Dictionary<(int,int),(EffectTrigger element,int buff)> bindings =
            new Dictionary<(int,int),(EffectTrigger,int)>();
        public IReadOnlyDictionary<int,EffectRule> Rules => rules;
        public IReadOnlyDictionary<(int,int),(EffectTrigger element,int buff)> Bindings => bindings;
        public int LayerCount { get; private set; }
        public int ElementCount { get; private set; }
        private EffectBook() {}

        // 100696 walks the table backwards to the largest listed threshold <= the stack count.
        public EffectLayer Layer(int id, int stack=1)
        {
            if (stack<1 || !groups.TryGetValue(id,out var list)) return null;
            for(int i=list.Count-1; i>=0; --i) if(list[i].Stack<=stack) return list[i];
            return null;
        }

        public static EffectBook Load(string repoRoot)
        {
            var book = new EffectBook();
            var source = new Dictionary<(int,int),EffectTrigger>();
            IEnumerable<long[]> Read(string key, int width)
            {
                string file=Path.Combine(repoRoot,"Unity","Reference","Client","Effects",key+".tsv.gz");
                using var stream=new GZipStream(File.OpenRead(file),CompressionMode.Decompress);
                using var reader=new StreamReader(stream);
                reader.ReadLine();
                for(string line;(line=reader.ReadLine())!=null;)
                {
                    var parts=line.Split('\t');
                    if(parts.Length!=width) throw new InvalidDataException(file);
                    yield return parts.Select(s=>long.Parse(s,CultureInfo.InvariantCulture)).ToArray();
                }
            }
            foreach(var x in Read("rules",11))
            {
                var r=new EffectRule(x);
                book.rules.Add(r.Id,r);
            }
            foreach(var x in Read("layers",10))
            {
                var layer=new EffectLayer(x);
                if(!book.groups.TryGetValue(layer.Id,out var entries))
                    book.groups[layer.Id]=entries=new List<EffectLayer>();
                if(entries.Count>0 && entries[entries.Count-1].Stack>=layer.Stack)
                    throw new InvalidDataException("Unsorted layer list " + layer.Id);
                entries.Add(layer);
                book.LayerCount++;
            }
            foreach(var x in Read("events",17)) source.Add(((int)x[0],(int)x[1]),new EffectTrigger(x));
            book.ElementCount=source.Count;
            foreach(var x in Read("bindings",4))
                book.bindings.Add(((int)x[0],(int)x[2]),(source[((int)x[1],(int)x[2])],(int)x[3]));
            return book;
        }
    }
}
