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
Console.WriteLine("Passed 10,000 fixed-point products and 11 formula cases.");
