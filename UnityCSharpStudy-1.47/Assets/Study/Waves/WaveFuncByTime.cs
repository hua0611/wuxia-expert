namespace BattleCore
{
    public class WaveFuncByTime : WaveFuncBase
    {
        // M102088 L0000-L0030
        public override bool Trigger(FP time)
        {
            // L0013 判空，L0016 取設定的 TriggerTime，L0026 呼叫 >=。
            // 每次呼叫都用新時間比較，這個類別沒有保存「已觸發」旗標。
            return m_cfg != null && time >= m_cfg.TriggerTime;
        }

        // M102089 L0000-L0001
        public WaveFuncByTime() { }
    }
}
