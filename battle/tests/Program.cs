using System;
using System.Numerics;
using static WuxiaExpert.CombatMath;

static void Check(long actual, long expected)
{
    if (actual != expected) throw new Exception($"Expected {expected}, got {actual}");
}

var rng = new Random(47);
for (int i = 0; i < 10000; ++i)
{
    long a = rng.NextInt64(long.MinValue, long.MaxValue);
    long b = rng.NextInt64(long.MinValue, long.MaxValue);
    BigInteger product = (BigInteger)a * b;
    Check(Multiply(a, b), unchecked((long)(ulong)((product >> 32) & ulong.MaxValue)));
}
Check(GlobalRatio(0,0,0,0), One);
Check(GlobalRatio(One/2,One/4,0,-One/2), One*15/16);
Check(ExtraDamage(true,true,One/4,One/2), One*5/4);
Check(ExtraDamage(true,true,0,One/2), One*3/2);
Check(ExtraReduction(true,true,One,One/4),0);
Check(ExtraReduction(true,true,One+1,One/4),One*3/4);
Check(ExtraReduction(false,false,One,One),One);
Check(DamageStage(One/2,One/4,One*3/2,One/2),One*15/16);
Check(PierceRatio(false,3,One/4,One/2),0);
Check(PierceRatio(true,3,One/4,One/2),One/2);
Check(PierceRatio(true,1,One/4,One/2),One/4);

Check(LogicFps(),30);
Check(LogicFps(true,30),15);
Check(LogicFps(false,1),30);
Check(LogicFps(null,15),15);
Check(LogicFps(null,16),30);
Check(FrameTime(1,30),143165577);
Check(FrameTime(1,15),286331153);
Check(FrameTime(30,30),One+14);
Check(Divide(-1,10),-429496730);
Check((long)Scale(1000000,Divide(7,10)),699999);
Check((long)Scale(101,One/2),50);
Check(CritChance(800,1000,One/4),One/4);
Check(CritChance(25000,0,0),One/2);
Check(CritChance(50000,0,0),2147483650);
Check(ArmorFactor(20000,20000,0,0),One/2);
Check(ArmorFactor(20000,100,0,200),One);
Check(ArmorFactor(20000,0,0,20000),0);
Check(ArmorFactor(20000,40000,One/2,0),One/2);
Check(ArmorFactor(20000,10000,0,0),One-Divide(3333,10000));
Check(ProcessDamageReduceRatio(One, x=>FixReduction(4,x,One/2), x=>FixReduction(2,x,One)),3*One/2);
Check((long)CalcBuffDamage(4,-10,false),10);
Check((long)CalcBuffDamage(9,-10,false),0);
Check((long)CalcBuffDamage(9,10,false),-10);
Check((long)CalcBuffDamage(1,10,false),0);
Check(DotInterval(One,-One),One);
Check(DotInterval(One,-One/4),3*One/4);
Check((long)DotSubtotal(13,3,1,true,true,true,One/2),19);
Check((long)DotSubtotal(13,3,1,true,false,false,One),39);
Check((long)DotSubtotal(13,3,1,false,false,true,One),0);
Check((long)RandomDamage(100,4999,5000,-2000,3000,One),80);
Check((long)RandomDamage(100,5000,5000,-2000,3000,One),130);
if (TestRate(Divide(1,1000),()=>throw new Exception("unexpected draw"))) throw new Exception();
if (TestRate(One/2,()=>One/2)) throw new Exception("strict comparison");
static long Low() => 0;
var hit = new Hit {Attack=20000, Armor=20000, CritPoints=25000, RealHp=15000};
var result = DoCalcWeaponDamage(hit,Low);
if (!result.Critical || !result.Dead) throw new Exception("crit");
Check((long)result.Damage,15000);
Check((long)DoCalcWeaponDamage(hit,()=>One/2).Damage,10000);
Check((long)DoCalcWeaponDamage(new Hit{Attack=100,CanBeDamaged=false},Low).Damage,0);
if(!DoCalcWeaponDamage(new Hit {DodgeRate=One},Low).Miss) throw new Exception("miss");
Check((long)DoCalcWeaponDamage(new Hit{Attack=100,DamageReduce=2*One},Low).Damage,1);
Check((long)DoCalcWeaponDamage(new Hit{Attack=100,DamageReduce=2*One,Rebound=One/2},Low).Damage,0);
Check((long)DoCalcWeaponDamage(new Hit{Attack=100,ReduceRate=2*One},Low).Damage,50);
Check((long)DoCalcWeaponDamage(new Hit{Attack=100,Pvp=true,PvpAdd=One/2,ChapterType=23,
    SfeAdd=One,SkillPosition=2,Attr27=One/2,CollectionDamage=x=>x+One/2},Low).Damage,600);
Check((long)DoCalcWeaponDamage(new Hit{Attack=10,ProcessDamage=x=>x+1,Precision=x=>x*2,
    BeDamage=x=>x+2,Rebound=One/2,SaveDamage=x=>x-1},Low).Damage,11);
Check((long)DoCalcWeaponDamage(new Hit{Attack=100,MeaningRate=3*One,Lv3=One,
    Lv2DM=One/2,Lv3DM=One/2},Low).Damage,300);
Console.WriteLine("Passed 10,000 products, formula, timing and hit pipeline checks.");
