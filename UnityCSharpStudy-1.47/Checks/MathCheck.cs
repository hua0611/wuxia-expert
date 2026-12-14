using System;
using System.Numerics;
using BattleCore;

public static class MathCheck
{
    public static void Run(Action<string> log)
    {
        void Assert(bool ok) { if (!ok) throw new Exception("FP check failed"); }
        Assert(FP.Round(FP.FromRatio(5,2)) == 2 && FP.Round(FP.FromRatio(7,2)) == 4);
        Assert(FP.Round(FP.FromRatio(-5,2)) == -2 && FP.Round(FP.FromRatio(-7,2)) == -4);
        Assert(FP.Abs(FP.FromRaw(long.MinValue)) == FP.MaxValue && -FP.FromRaw(long.MinValue) == FP.MaxValue);
        Assert(FP.FastAbs(FP.FromRaw(long.MinValue)).Raw == long.MinValue && FP.EN3.Raw == 4294967);
        Assert(FP.FromRatio(-1,3).AsInt() == -1 && FP.Ceiling(FP.FromRatio(-1,3)) == 0);
        Assert(FP.FromRaw(1) < FP.One && FP.FromRatio(1,30) * 30 > FP.One);
        var rng = new Random(147);
        var buf = new byte[8];
        long Next() { rng.NextBytes(buf); return BitConverter.ToInt64(buf,0); }
        for (int i = 0; i < 10000; i++)
        {
            FP x = FP.FromRaw(Next()), y = FP.FromRaw(Next());
            var product = ((BigInteger)x.Raw * y.Raw) >> 32;
            long expected = unchecked((long)(ulong)(product & ulong.MaxValue));
            Assert((x * y).Raw == expected && FP.FastMul(x,y).Raw == expected);
        }
        log("FP  通過 10,000 組乘法、負數、取整、邊界與定點時間檢查");
    }
}
