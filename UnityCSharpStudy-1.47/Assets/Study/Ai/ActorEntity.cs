namespace BattleCore
{
    // TypeID 14514 的一小部分。保留 F98189 和相等判斷。
    public abstract class ActorEntity
    {
        public bool IsDestroyed;
        public abstract uint ActorConfigId { get; }

        // M97901 L0000-L0014
        public static bool operator ==(ActorEntity obj1, ActorEntity obj2)
        {
            if (ReferenceEquals(obj1, obj2)) return true;
            // 此處用 is null，不會再呼叫本身的 ==。
            bool gone1 = obj1 is null || obj1.IsDestroyed;
            bool gone2 = obj2 is null || obj2.IsDestroyed;
            return gone1 && gone2;
        }

        // M97902 L0000-L0014
        public static bool operator !=(ActorEntity obj1, ActorEntity obj2) => !(obj1 == obj2);

        // M97903 L0000-L0008
        public override bool Equals(object obj2)
        {
            // 與 == 有差異。兩個不同的已銷毀物件經 Equals 比較仍然是 false。
            return ReferenceEquals(this, obj2) || (IsDestroyed && obj2 is null);
        }

        // 教學專案明寫繼承的雜湊方法，沒有找到此類別自行定義的對應方法。
        public override int GetHashCode() => base.GetHashCode();
    }
}
