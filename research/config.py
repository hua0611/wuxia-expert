"""Decode named BattleCore tables and join to the client-side display records."""

import sys, json, struct, collections
from pathlib import Path
from zipfile import ZipFile
from extract import texts
from read_tables import TYPES, COUNTS, parse
from research.assets import ROOT, dump
from check_rea import check

TYPES.update(json.loads(Path(__file__).with_name("schema.json").read_text()))
COUNTS.update(
    dict(
        fp_AITaskConfig=[10, 10, 2],
        fp_AIConditionConfig=[6],
        fp_BuffAttrConfig=[4, 2],
        fp_BuffFuncData=[17],
        fp_BuffGlobalAttrConfig=[4],
        fp_BattleRougeConfig=[3],
        fp_GamePlaySkillCfg=[7, 4],
        fp_GamePlayGongFaCfg=[4],
        fp_SkillRandomConfig=[4],
        fp_LevelMapConfig=[10],
        fp_FenceBasicConfig=[2],
        fp_FenceStarConfig=[4],
        fp_FenceTalentUpgradeConfig=[2, 2],
        LevelMapConfig=[3, 10],
        BattleRougeConfig=[3],
        FenceBasicConfig=[2],
    )
)
TABLES = """AITaskConfig BuffConfig BuffAttrConfig BuffGlobalAttrConfig BuffStateForbidRule BattleRougeConfig GamePlaySkillCfg GamePlaySkillGroupCfg GamePlayGongFaCfg SkillRandomConfig SkillRandomLibSelectTypeCfg BornAreaConfig LevelMapConfig FenceBasicConfig FenceStarConfig FenceTalentUpgradeConfig FenceUpgradeConfig FuncParamConfig BattleLvUpConfig""".split()
DISPLAY = "LevelMapConfig BattleRougeConfig BuffConfig FenceBasicConfig GamePlaySkillGroupCfg".split()
DEST = ROOT / "tables"


def write(name, rows):
    DEST.mkdir(parents=True, exist_ok=True)
    with (DEST / (name + ".jsonl")).open("w", encoding="utf8") as f:
        for r in rows:
            f.write(dump(r) + "\n")
    print(name, len(rows), flush=True)


def values(d):
    # Compressed signed Int32 defaults in IL2CPP v31.
    h = d[0]
    if h < 128:
        n = h
    elif h < 192:
        n = int.from_bytes(d[:2], "big") & 0x3FFF
    elif h < 224:
        n = int.from_bytes(d[:4], "big") & 0x1FFFFFFF
    elif h == 240:
        n = int.from_bytes(d[1:5], "little")
    elif h in (254, 255):
        n = 0xFFFFFFFE + (h - 254)
    else:
        raise ValueError(h)
    return (n >> 1) ^ -(n & 1)


def enums():
    check(Path(".cache/rea/inventory.json"))
    a = json.load(open(".cache/rea/inventory.json"))["normalized_result"]
    m = Path(".cache/rea/meta.dat").read_bytes()
    sections = {s["name"]: s for s in a["sections"]}
    f = sections["fieldDefaultValues"]
    start = sections["fieldAndParameterDefaultValueData"]["offset"]
    defaults = {
        i: start + o
        for i, t, o in struct.iter_unpack(
            "<iii", m[f["offset"] : f["offset"] + f["size"]]
        )
        if o >= 0
    }
    result = collections.defaultdict(dict)
    chosen = set(
        "BuffTimeType BuffReplaceType BuffFuncType BuffStateID BuffClearType AIConditionType AITaskType SkillImpactType SkillHitDamageType SkillBulletType SkillFlyBulletMoveType SkillBulletTestType SkillBulletHitActorType SkillBulletOutRangeAction SkillBulletFireGroupType SkillElemTriggerType SkillSelectTargetType GamePlaySkillFuncType SkillRandomSelectType SkillType AIConditionTargetType ActorAttrDataType".split()
    )
    for i, field in enumerate(a["fields"]):
        j = field["declaring_type"]
        name = a["types"][j]["name"]
        if 14312 <= j < 15398 and name in chosen and i in defaults:
            pos = defaults[i]
            result[name][values(m[pos : pos + 5])] = field["name"]
    (ROOT / "enums.json").write_text(
        json.dumps(result, ensure_ascii=False, indent=2) + "\n"
    )


def get(z, k):
    [(name, d)] = texts(z, k)
    return d


def main(z):
    DEST.mkdir(parents=True, exist_ok=True)
    enums()
    for k in TABLES:
        typ = "fp_" + k
        d = get(z, typ)
        write(k, list(parse(typ if typ in TYPES else k, d)))
    for k in DISPLAY:
        write("gat_" + k, list(parse(k, get(z, "gat_" + k))))
    for k, fmt in [
        ("MonsterPathConfig", "I12qi"),
        ("LevelFixedGridDataCfg", "8i"),
        ("MapConfig", "2i"),
        ("RandomSkillLibraryConfig", "IBII"),
        ("GamePlaySkillLibCfg", "2I"),
        ("MapGridGenConfig", "7i"),
        ("MapGridItemConfig", "3i"),
    ]:
        d = get(z, "fp_" + k)
        magic, size, version, n, stamp = struct.unpack_from(">5I", d)
        if (
            magic != 11759
            or len(d) != size
            or n * struct.calcsize(">" + fmt) != size - 20
        ):
            raise ValueError(k)
        rows = []
        for v in struct.iter_unpack(">" + fmt, d[20:]):
            row = {"raw": v}
            if k == "MonsterPathConfig":
                row.update(
                    pathCandidate=v[0],
                    xyCandidate=[
                        [v[i] / 2**32, v[i + 1] / 2**32] for i in range(1, 13, 2)
                    ],
                    last=v[-1],
                )
            rows.append(row)
        write("layout_" + k, rows)


if __name__ == "__main__":
    with ZipFile(sys.argv[1]) as z:
        main(z)
