namespace BattleCore
{
    // 教學用介面與欄位投影。這幾個相依型別未在本章實作完整邏輯。
    // TypeID 15325，底層是 int。設定內 TriggerType 欄為 byte。
    public enum WaveEventFuncType
    {
        WAVE_TIME_TRIGGER = 1,
        WAVE_MONSTER_PLAY_SKILL = 2,
        ACCORDANCE_OTHER_WAVE_STATE = 3
    }

    // TypeID 15328 只列本章使用的六個欄位。註解為原版 ARM64 偏移。
    public class LevelWaveConfig
    {
        public uint WaveID;             // 0x18
        public FP TriggerTime;          // 0x20
        public byte TriggerType;        // 0x45
        public int[] TriggerParams;     // 0x48
        public byte EndType;            // 0x50
        public byte IsReplenishMonster; // 0x6c
    }

    // TypeID 15150，呼叫者可注入三個查詢的結果。未模擬出生或擊殺計數。
    public abstract class LevelMonsterMgr
    {
        public abstract LevelWaveConfig GetWaveConfigByID(uint waveID);
        public abstract bool isWaveFinish(uint waveID);
        public abstract bool isWaveCreate(uint waveID);
    }

    // TypeID 15040，控制器只保存及清除此參考。
    public abstract class BattleLevelLogic { }
}
