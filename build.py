"""Build a phone-friendly standalone guide and UTF-8 CSV tables."""

from pathlib import Path
from collections import defaultdict, Counter
from zipfile import ZipFile, ZIP_DEFLATED
import json, re, csv, io

cache = Path(".cache")
out = Path("output")
out.mkdir(exist_ok=True)


def read(k):
    return json.loads((cache / (k + ".json")).read_text(encoding="utf8"))


def tidy(s):
    return re.sub(r"<[^>]+>", "", s).replace("％", "%").strip()


def val(s):
    return round(s, 4)


def write(title, columns, rows):
    with archive.open(title + ".csv", "w") as raw, io.TextIOWrapper(
        raw, encoding="utf-8-sig", newline=""
    ) as f:
        w = csv.writer(f)
        w.writerow(columns.split())
        for row in rows:
            if len(row) != len(columns.split()):
                raise ValueError(title)
            w.writerow(
                [
                    (
                        "'" + s
                        if isinstance(s, str) and s.startswith(("=", "+", "-", "@"))
                        else s
                    )
                    for s in row
                ]
            )


def key(k, f):
    return {i[f]: i for i in read(k)}


def costs(a):
    return "、".join(
        f"{currency[i['CurrencyType']]} × {i['CurrencyCnt']:,}"
        for i in a
        if i["CurrencyType"]
    )


def attr(i):
    k = i["DataType"]
    if not k:
        return ""
    s = attrs.get(k, {}).get("AttrName", str(k))
    v = i["Value"]
    if i["AddType"] == 3 or attrs.get(k, {}).get("IsShowPercent"):
        return s + f" {v*100:+.3g}%"
    return s + f" {v:+.6g}"


def al(a):
    return "、".join(filter(None, map(attr, a)))


archive = ZipFile(out / "tables.zip", "w", ZIP_DEFLATED)
currency = {i["CurrencyType"]: i["CurrencyName"] for i in read("CurrencyTypeConfig")}
attrs = key("AttrDataConfig", "AttrID")
prof = {i["ProfessionID"]: i["ProfessionName"] for i in read("HeroProfessionConfig")}
prof[0] = "通用"
H = key("HeroBaseConfig", "HeroID")
grade = key("HeroGradingConfig", "Grading")
skills = defaultdict(list)
stars = defaultdict(list)
for i in read("SkillLvUpConfig"):
    skills[i["HeroID"]].append(
        [i["SkillName"], i["SkillUnlockDesc"] or "基礎", tidy(i["SkillDesc"])]
    )
for i in read("HeroStarGrowUpConfig"):
    if i["UnlockSkillDesc"]:
        stars[i["HeroID"]].append(
            [
                i["UnlockSkillName"],
                i["UnlockSkillTextDesc"] or "配置 " + str(i["StarLevel"]),
                tidy(i["UnlockSkillDesc"]),
            ]
        )
heroes = []
for k, i in H.items():
    g = grade[i["Grading"]]
    heroes.append(
        [
            k,
            i["Name"],
            prof[i["ProfessionID"]],
            i["HeroPositioning"],
            g["InitStar"],
            al(i["BeginAttrList"]),
            al(g["BeginAttrList"]),
            al(g["GrowAttrList"]),
            skills[k],
            stars[k],
        ]
    )
write(
    "01俠客",
    "編號 名稱 職系 定位 初始星等 個人基礎 品階基礎 品階成長",
    (h[:8] for h in heroes),
)
for title, index in [("02技能", 8), ("03升星效果", 9)]:
    write(
        title,
        "編號 俠客 名稱 條件 效果",
        ([h[0], h[1], *r] for h in heroes for r in h[index]),
    )
teams = []
for i in read("HeroZhenRongConfig"):
    heroes_in_team = [
        H[h["HeroID"]]["Name"] + ("★" if h["IsMain"] else "") for h in i["HeroList"]
    ]
    teams.append(
        [i["ZhenRongName"], "、".join(heroes_in_team), tidy(i["ZhenRongRecommondDesc"])]
    )
write("04內建陣容", "名稱 成員_星號為主力 說明", teams)
arts = [
    [
        i["GongFaID"],
        i["GongFaName"],
        prof.get(i["GongFaBelongProfession"], "其他"),
        i["GongFaLevel"],
        i["GongFaSmallTag"],
        tidy(i["GongFaDesc"]),
    ]
    for i in read("GamePlayGongFaCfg")
    if i["GongFaID"] != 101
]
write("05功法", "編號 名稱 歸屬系 設定層級 標籤 說明", arts)
write(
    "06屬性",
    "編號 名稱 說明 顯示百分比",
    (
        [k, r["AttrName"], r["HeroAttrDes"], r["IsShowPercent"]]
        for k, r in attrs.items()
    ),
)
eq = [
    [
        i["EquipID"],
        i["EquipName"],
        prof[i["EquipHeroType"]],
        i["EquipPosType"],
        i["EquipLevel"],
        i["EquipQuality"],
        i["EquipStar"],
        attr(i["AttrData"]),
        i["ExtraAttrCnt"],
    ]
    for i in read("EquipBaseConfig")
]
write("07裝備", "編號 名稱 職系 部位 階級 品質碼 星等 基礎屬性 額外詞條數", eq)
write(
    "08附加屬性",
    "編號 職系 部位 階級 品質碼 屬性 權重原值",
    (
        [
            i["ExtraAttrID"],
            prof.get(i["EquipHeroType"], "其他"),
            i["EquipPosType"],
            i["EquipLevel"],
            i["AttrQuality"],
            attr(i["AttrData"]),
            i["RandVal"],
        ]
        for i in read("EquipExtraAttrConfig")
    ),
)
up = [
    [
        r["PosLevel"],
        r["EquipLevelLimit"],
        val(r["UpAttrRatio"] * 100),
        costs(r["CurrencyList"]),
        *[i["CurrencyCnt"] for i in r["CurrencyList"]],
    ]
    for r in read("EquipPosLevelConfig")
]
assert all(abs(i[2] - i[0] * 5) < 0.001 for i in up) and len(up) == 501
assert all(
    [r["CurrencyType"] for r in i["CurrencyList"]] == [17, 2]
    for i in read("EquipPosLevelConfig")[:-1]
)
write("09部位強化", "等級 裝備限制 加成百分比 本列費用 寒鐵石 銅錢", up)
forge = [
    [
        i["PosCuiLianLevel"],
        i["EquipLevelLimit"],
        val(i["UpAttrRatio"] * 100),
        costs(i["CostList"]),
        val(i["SuccessRatio"] * 100),
        val(i["FailAddRatio"] * 100),
        i["SuccessAfterFailCnt"],
    ]
    for i in read("EquipPosCuiLianConfig")
]
write(
    "10淬鍊",
    "等級 裝備限制 加成百分比 本列費用 成功百分比 失敗加成百分比 失敗次數設定",
    forge,
)
master = [
    [i["GrowName"], i["GrowLevel"], i["ParamText"], al(i["AttrDataList"])]
    for i in read("EquipGrowConfig")
]
write("11大師", "名稱 等級 條件 增益", master)
levels = [
    [
        i["Level"],
        *[j["ConsumedNum"] for j in i["MoneyConsumedList"]],
        i["BreakCostItemID"],
        i["BreakCostItemNum"],
    ]
    for i in read("LevelUpConsumedConfig")
]
assert all(
    [j["ConsumedMoneyType"] for j in i["MoneyConsumedList"]] == [10, 2]
    for i in read("LevelUpConsumedConfig")[:-1]
)
write("12升級", "等級 經驗丹 銅錢 突破道具ID 突破數量", levels)
C = key("ChapterConfig", "ChapterID")
L = {r["LevelID"]: r for r in read("LevelBaseConfig") if 1001 <= r["ChapterID"] <= 1180}
A = key("ChapterAttrRestraintCfg", "ChapterId")
M = key("fp_MonsterCfg", "MonsterID")
N = key("MonsterCfg", "MonsterID")
G = key("MonsterGuideConfig", "ModleId")


def resistance(c):
    if c not in A:
        return "未提供"
    return (
        "、".join(
            label + f"{A[c][k+'AtkDerate']:.0%}"
            for label, k in zip(
                "物土火水毒暗光雷",
                "Phy Earth Fire Water Drug Dark Light Electric".split(),
            )
            if A[c][k + "AtkDerate"]
        )
        or "各項為 0"
    )


waves = defaultdict(list)
monsters = set()


def wave_rows():
    with (cache / "waves.jsonl").open(encoding="utf8") as src:
        for r in map(json.loads, src):
            k = r["LevelID"]
            m = r["MonsterID"]
            l = L[k]
            c = l["ChapterID"]
            if N[m]["ModelID"] != M[m]["ModelID"]:
                raise ValueError(m)
            monsters.add(m)
            waves[k].append((r["WaveID"], m, r["TriggerTime"], r["MonsterNum"]))
            yield [
                c - 1000,
                l["Stage"],
                k,
                r["WaveID"],
                r["TriggerTime"],
                m,
                N[m]["Name"],
                r["MonsterNum"],
                r["SingleNum"],
                r["SpawnTime"],
                r["AtkAddRate"],
                r["HpAddRate"],
                r["DamageReduceRate"],
                r["TriggerType"],
                r["IsReplenishMonster"],
            ]


write(
    "16主線出怪",
    "章 關 關卡ID 波次ID 觸發時間欄秒 敵人ID 名稱 數量 單批數 間隔欄 攻擊加成原值 生命加成原值 減傷原值 觸發類型 補充標記",
    wave_rows(),
)
assert len(waves) == len(L) == 574 and sum(map(len, waves.values())) == 105177
assert all(
    C[c]["StageCount"] == sum(l["ChapterID"] == c for l in L.values())
    for c in range(1001, 1181)
)
stages = []
for k, l in sorted(L.items()):
    c = l["ChapterID"]
    foes = []
    for wave, m, t, count in sorted(waves[k]):
        p = M[m]
        if any(f[0] == m for f in foes) and p["MonsterType"] != 2:
            continue
        foes.append(
            [
                m,
                N[m]["Name"],
                p["MonsterType"],
                p["MaxHp"],
                p["Atk"],
                p["Armor"],
                t,
                wave,
                G.get(p["ModelID"], {}).get("MonsterName", ""),
            ]
        )
    stages.append(
        [
            c - 1000,
            l["Stage"],
            C[c]["Name"],
            k,
            resistance(c),
            len(waves[k]),
            val(l["DamageAddRate"]),
            val(l["DamReduceAddRate"]),
            foes,
        ]
    )
write(
    "13主線",
    "章 關 章名 關卡ID 章節減免欄 出怪記錄數 傷害加成原值 減傷加成原值 首領",
    ([*s[:8], "、".join(f[1] for f in s[8] if f[2] == 2)] for s in stages),
)
write(
    "14主線首領",
    "章 關 章名 關卡ID 首領ID 名稱 類型 基礎生命 攻擊 護甲 觸發時間欄秒 波次ID 圖鑑名",
    ([*s[:4], *f] for s in stages for f in s[8] if f[2] == 2),
)


def foe_rows():
    for m in sorted(monsters):
        p = M[m]
        yield [
            m,
            N[m]["Name"],
            p["MonsterType"],
            p["MaxHp"],
            p["Atk"],
            p["Armor"],
            p["ModelID"],
            p["MoveSpeed"],
            " ".join(str(t) for t in N[m]["Skills"] if t),
        ]


write(
    "15主線敵人", "敵人ID 名稱 類型 基礎生命 攻擊 護甲 模型ID 移速欄 技能ID", foe_rows()
)
B = key("SkillBaseConfg", "SkillID")


def spell_rows():
    for r in read("fp_SkillBaseConfg"):
        k = r["SkillID"]
        for label, col in [("一般", "AttrDamageData"), ("PVP", "PVPAttrDamageData")]:
            for x in r[col]:
                if x["AttrType"]:
                    yield [
                        k,
                        B[k]["SkillName"],
                        label,
                        x["AttrType"],
                        x["Param1"],
                        x["Param2"],
                        x["Param3"],
                        r["SkillCD"],
                        r["skillAttackCD"],
                    ]


write(
    "17技能參數",
    "技能ID 內部名稱 模式 屬性碼 Param1 Param2 Param3 SkillCD skillAttackCD",
    spell_rows(),
)
archive.writestr(
    "讀我.txt",
    """武俠大明星 1.47｜本機設定快照
01–06 以俠客編號串聯。升星表只收有說明的項目，職系與品階基礎值未合計。
07–12 部位 1 武器、2 衣、3 靴、4 冠。等級消耗使用該列設定，未驗證交易結算。權重不能直接當機率。
13–16 用關卡 ID、敵人 ID 串聯。主線共 180 章 574 關。類型 2 暫稱首領，圖鑑按模型對照。相同名稱可能被重用，請以 ID 為準。
波次是觸發記錄，同秒可有多筆。攻擊、生命與護甲是怪物基值，未乘波次倍率。加成原值保留小數，不代表實際傷害。章節減免欄取自 ChapterAttrRestraintCfg，未確認在本版啟用。
17 以技能 ID 連到敵人技能，包含其他模式和測試技能。參數來自 SkillAttrDamageData，編號與功法 ID 屬不同表。Param1–3 的實際運算依效果而定。
REA 讀取 IL2CPP 欄位名，UnityPy 讀取本機資源，未連線實測或讀取伺服器設定。""",
)
archive.close()
data = dict(
    heroes=heroes,
    teams=teams,
    arts=arts,
    eq=eq,
    up=up,
    forge=forge,
    master=master,
    levels=levels,
    stages=stages,
)
html = (
    Path("guide.html")
    .read_text(encoding="utf8")
    .replace(
        "/*DATA*/ null",
        json.dumps(data, ensure_ascii=False, separators=(",", ":")).replace(
            "<", r"\u003c"
        ),
    )
)
(out / "guide.html").write_text(html, encoding="utf8")
print(len(heroes), len(arts), len(monsters), len(stages))
