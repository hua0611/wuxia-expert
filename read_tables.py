"""Decode big-endian v1.47 client records using a minimal field schema."""

import json, struct, sys
from pathlib import Path

TYPES = json.loads(Path(__file__).resolve().with_name("schema.json").read_text())
COUNTS = {
    "HeroBaseConfig": [3, 3, 4],
    "HeroProfessionConfig": [3, 3],
    "HeroGradingConfig": [6, 6],
    "HeroZhenRongConfig": [5],
    "EquipPosLevelConfig": [2],
    "EquipGrowConfig": [3],
    "EquipPosCuiLianConfig": [2],
    "GamePlayGongFaCfg": [4],
    "LevelUpConsumedConfig": [2],
    "ChapterConfig": [3, 2],
    "MonsterCfg": [10, 5],
    "SkillBaseConfg": [10],
    "LevelBaseConfig": [2, 5, 1, 1, 2, 7],
    "HeroStarGrowUpConfig": [4, 5, 5, 2],
    "HeroStarUpCostEntryCfg": [2],
    "fp_MonsterCfg": [10, 8, 4, 5],
    "fp_LevelWaveConfig": [2, 2],
    "fp_SkillBaseConfg": [2, 10, 10, 10],
}


def parse(name, data, debug=False):
    magic, size, version, n, stamp = struct.unpack_from(">5I", data)
    if magic != 11759 or size != len(data) or n > 500000:
        raise ValueError((name, magic, size, len(data), n))
    p = 20
    fp = name.startswith("fp_")

    def read(t):
        nonlocal p
        if t == "s":
            length = read("I")
            if not (0 < length <= len(data) - p and data[p + length - 1] == 0):
                raise ValueError((name, "string", p, length))
            p += length
            return data[p - length : p - 1].decode()
        if t == "FP":
            return round(read("q") / 4294967296, 7)
        t = {"UInt32": "I", "Int32": "i", "Byte": "B"}.get(t, t)
        if len(t) == 1:
            x = struct.unpack_from(">" + t, data, p)[0]
            p += struct.calcsize(">" + t)
            return round(x, 7) if t == "f" else x
        if fp and "fp_" + t in TYPES:
            t = "fp_" + t
        counts = iter(COUNTS.get(t, []))
        row = {}
        for k, fmt in TYPES[t].items():
            if debug and t == name and j == 0:
                print(p, k, end=" ")
            row[k] = (
                [read(fmt[2:]) for _ in range(next(counts))]
                if fmt.startswith("[]")
                else read(fmt)
            )
        return row

    for j in range(n):
        row = read(name)
        if debug and j == 0:
            print("end", p)
        yield row
    if p != size:
        raise ValueError((name, p, size))
