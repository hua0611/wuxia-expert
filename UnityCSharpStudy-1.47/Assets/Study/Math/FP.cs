// 1.47 · TypeID 17977。還原選定的運算子，省略三角函式、查表及特殊值格式化。
using System;
using System.Globalization;
using System.Numerics;

namespace BattleCore
{
    [Serializable]
    public struct FP : IEquatable<FP>, IComparable<FP>
    {
        // 保留欄位名 F116166。整數 1 表示為 0x00000001_00000000。
        public long _serializedValue;
        const long Unit = 1L << 32;

        // 靜態初始化的子集。M120480 L0016 到 L0053，詳見 Notes/Math.md。
        public static readonly FP Precision = FromRaw(1);
        public static readonly FP MaxValue = FromRaw(long.MaxValue - 1);
        public static readonly FP MinValue = FromRaw(long.MinValue + 2);
        public static readonly FP One = new FP(1);
        public static readonly FP Ten = new FP(10);
        public static readonly FP Half = FromRaw(Unit / 2);
        public static readonly FP Zero = FromRaw(0);
        public static readonly FP EN3 = FromRatio(1, 1000);

        // M120477 L0000-L0001
        private FP(long rawValue) { _serializedValue = rawValue; }
        // M120478 L0000-L0002
        public FP(int value) { _serializedValue = (long)value << 32; }
        // M120475 L0000-L0000
        public static FP FromRaw(long rawValue) => new FP(rawValue);
        // M120476 L0000-L0001
        public long RawValue => _serializedValue;
        // M120462 L0000-L0001
        public static implicit operator FP(int value) => new FP(value);

        // M120428 L0000-L0003
        public static int Sign(FP value) => value.Raw < 0 ? -1 : value.Raw > 0 ? 1 : 0;
        // M120429 L0000-L0028
        public static FP Abs(FP value) => value.Raw == long.MinValue ? MaxValue : FastAbs(value);
        // M120430 L0000-L0002
        public static FP FastAbs(FP value) => FromRaw(value.Raw < 0 ? unchecked(-value.Raw) : value.Raw);

        // M120431 L0000-L0001
        public static FP Floor(FP value) => FromRaw(value.Raw & -Unit);
        // M120432 L0000-L0026
        public static FP Ceiling(FP value) => (uint)value.Raw == 0 ? value : Floor(value) + One;
        // M120433 L0000-L0038
        public static FP Round(FP value)
        {
            FP lower = Floor(value);
            uint fraction = (uint)value.Raw;
            // 剛好一半時取偶數。L0025 測試的是整數部分的最低位。
            if (fraction < 0x80000000u) return lower;
            if (fraction == 0x80000000u && (lower.Raw & Unit) == 0) return lower;
            return lower + One;
        }

        // M120434 L0000-L0001
        public static FP operator +(FP x, FP y) => FromRaw(unchecked(x.Raw + y.Raw));
        // M120435 L0000-L0001
        public static FP operator -(FP x, FP y) => FromRaw(unchecked(x.Raw - y.Raw));
        // M120436 L0000-L0001
        public static FP FastSub(FP x, FP y) => x - y;
        // M120442 L0000-L0027
        public static FP operator -(FP x) => x.Raw == long.MinValue ? MaxValue : FromRaw(unchecked(-x.Raw));
        // M120437 L0000-L0030
        public static FP operator *(FP x, FP y)
        {
            // 不可直接先算 x.Raw * y.Raw，再右移。中間乘積最多需要 128 位。
            // 整數部分有正負，小數部分是無號數。兩個低半部相乘時只保留高 32 位。
            unchecked
            {
                long xHigh = x.Raw >> 32, yHigh = y.Raw >> 32;
                uint xLow = (uint)x.Raw, yLow = (uint)y.Raw;
                long carry = (long)(((ulong)xLow * yLow) >> 32);
                return FromRaw(xHigh * y.Raw + yHigh * xLow + carry);
            }
        }
        // M120438 L0000-L0008
        public static FP FastMul(FP x, FP y) => x * y;

        // M120443 L0000-L0002
        public static bool operator ==(FP x, FP y) => x.Raw == y.Raw;
        // M120444 L0000-L0002
        public static bool operator !=(FP x, FP y) => x.Raw != y.Raw;
        // M120445 L0000-L0002
        public static bool operator >(FP x, FP y) => x.Raw > y.Raw;
        // M120446 L0000-L0002
        public static bool operator <(FP x, FP y) => x.Raw < y.Raw;
        // M120447 L0000-L0002
        public static bool operator >=(FP x, FP y) => x.Raw >= y.Raw;
        // M120448 L0000-L0002
        public static bool operator <=(FP x, FP y) => x.Raw <= y.Raw;
        // M120471 L0000-L0003
        public bool Equals(FP other) => Raw == other.Raw;

        // M120463 L0000-L0024
        public float AsFloat() => (float)Raw / Unit;
        // M120464 L0000-L0021
        public int AsInt() => (int)(Raw >> 32);
        // M120465 L0000-L0021
        public long AsLong() => Raw >> 32;
        // M120466 L0000-L0023
        public static float ToFloat(FP value) => value.AsFloat();
        // M120467 L0000-L0020
        public static int ToInt(FP value) => value.AsInt();

        // 以下為教學便利方法或替代實作。除法只用於有限且可表示的結果。
        public long Raw => RawValue;
        public static FP FromInt(int n) => new FP(n);
        public static FP FromRatio(long n, long d)
        {
            if (d == 0) throw new DivideByZeroException();
            BigInteger den = BigInteger.Abs(d);
            var result = ((BigInteger.Abs(n) << 32) + den / 2) / den;
            return FromRaw((long)((n ^ d) < 0 ? -result : result));
        }
        public static FP operator /(FP x, FP y) => FromRatio(x.Raw, y.Raw);
        public override bool Equals(object obj) => obj is FP x && Equals(x);
        public override int GetHashCode() => Raw.GetHashCode();
        public int CompareTo(FP other) => Raw.CompareTo(other.Raw);
        public override string ToString() => ((decimal)Raw / Unit).ToString("0.##########", CultureInfo.InvariantCulture);
    }
}
