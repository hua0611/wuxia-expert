"""Build lookups without assuming that a task ID is a skill ID."""

from research.assets import ROOT, dump
from pathlib import Path
import json, csv, collections, contextlib


def load(name):
    return json.loads(Path(".cache", name + ".json").read_text())


def table(name):
    with (ROOT / "tables" / (name + ".jsonl")).open() as f:
        yield from map(json.loads, f)


def index(rows, key):
    d = {}
    for v in rows:
        if v[key] in d:
            raise ValueError((key, v[key]))
        d[v[key]] = v
    return d


def parts(name):
    for p in sorted((ROOT / name).glob("*.jsonl")):
        with p.open() as f:
            for i, v in enumerate(map(json.loads, f), 1):
                yield p.name, i, v


def nums(a):
    return " ".join(str(i) for i in a if i)


def run(stack):
    def sheet(name, labels):
        f = stack.enter_context(
            (ROOT / (name + ".csv")).open("w", encoding="utf-8-sig", newline="")
        )
        w = csv.writer(f, lineterminator="\n")
        w.writerow(labels.split())
        return w.writerow

    enums = json.loads((ROOT / "enums.json").read_text())

    def label(k, n):
        return enums[k].get(str(n), n)

    buffs = index(table("BuffConfig"), "BuffID")
    buff = sheet(
        "buffs",
        "BuffID StackNum 層數上限 替換規則 持續時間 TickTime TickWhenAdd DotAttrType 狀態 解除方式 解除參數 功能 BuffAttr行號",
    )
    for i, r in enumerate(table("BuffAttrConfig"), 1):
        k = r["BuffID"]
        v = buffs.get(
            k,
            {
                "StackMaxNum": "",
                "ReplaceType": "",
                "State": {"StateID": ""},
                "ClearType": "",
                "ClearTypeParam": "",
            },
        )
        t = r["DotTickConfig"]
        buff(
            [
                k,
                r["StackNum"],
                v["StackMaxNum"],
                label("BuffReplaceType", v["ReplaceType"]),
                r["DurTime"],
                t["TickTime"],
                t["TickWhenAdd"],
                r["DotDamageData"]["AttrType"],
                label("BuffStateID", v["State"]["StateID"]),
                label("BuffClearType", v["ClearType"]),
                v["ClearTypeParam"],
                label("BuffFuncType", r["FuncData"]["FuncId"]),
                i,
            ]
        )
    ui = sheet("ui-index", "Bundle 檔名 行號 RectTransform 字體 計時欄位節點")
    for file, i, v in parts("ui"):
        if not v["bundle"].endswith(".prefab.ab"):
            continue
        nodes = v["rects"]
        ui(
            [
                v["bundle"],
                file,
                i,
                len(nodes),
                sum("font" in r for r in nodes),
                sum("timing" in r for r in nodes),
            ]
        )
    bullet = sheet(
        "bullets",
        "SkillDispID 序號 起始事件 起始時間 結束事件 結束時間 類型 初速 加速度 延遲移動 檢測 半徑 射程 自動數量 角度間隔 連射數 連射間隔 命中方式 反射距離 反射次數 穿透數 貝茲點資料數",
    )
    anim = sheet(
        "timeline",
        "SkillDispID 元素 序號 觸發類型 起始事件 起始時間 結束事件 結束時間 動畫時長 震動時間",
    )
    shake = sheet("shake", "SkillDispID 序號 時長 軸 曲線 鍵數 最小鍵值 最大鍵值")
    curves = json.loads((ROOT / "shake-curves.json").read_text())
    loc = {}
    for file, i, v in parts("skilldisp"):
        a = v["asset"]
        if a in loc:
            raise ValueError(a)
        loc[a] = (file, i)
        for k, items in v["elements"].items():
            for j, e in enumerate(items, 1):
                if "m_triggleStart" not in e:
                    continue
                times = [
                    e[s][t]
                    for s in ["m_triggleStart", "m_triggleStop"]
                    for t in ["m_eventType", "m_eventTime"]
                ]
                anim(
                    [
                        a,
                        k,
                        j,
                        label("SkillElemTriggerType", e["m_triggerType"]),
                        *times,
                        e.get("m_animatorTime", {}).get("m_durTime", ""),
                        e.get("m_shakeTime", ""),
                    ]
                )
                if k == "m_allElemShakeCamera":
                    for axis in ("X", "Y", "Size"):
                        path = e["m_curve" + axis]
                        keys = curves.get(
                            "assets/resources/" + path.lower() + ".asset", {}
                        ).get("m_Curve", [])
                        values = [key["value"] for key in keys]
                        shake(
                            [
                                a,
                                j,
                                e["m_shakeTime"],
                                axis,
                                path,
                                len(keys),
                                min(values, default=""),
                                max(values, default=""),
                            ]
                        )
                if k != "m_allElemBullet":
                    continue
                b = e["m_bulletData"]
                g = b["m_fireGroup"]
                t = e["m_bulletTestParam"]
                bullet(
                    [
                        a,
                        j,
                        *times,
                        label("SkillBulletType", b["m_bulletType"]),
                        b["m_initMoveSpeed"],
                        b["m_acceSpeed"],
                        b["m_delayMove"],
                        label("SkillBulletTestType", t["m_type"]),
                        t["m_radius"],
                        b["m_shootRange"],
                        g["m_autoDegreeCount"],
                        g["m_autoDegreeDelta"],
                        b["m_seqTimeBulletNum"],
                        b["m_seqTimeBulletInterval"],
                        label("SkillBulletHitActorType", b["m_hitActorType"]),
                        b["m_reflectEnemyDistance"],
                        b["m_reflectEnemyCount"],
                        b["m_hitThroughCount"],
                        len(b["m_flyBulletMoveMode"]["m_bezierPosInfoList"]),
                    ]
                )
    skills = index(load("fp_SkillBaseConfg"), "SkillID")
    names = index(load("SkillBaseConfg"), "SkillID")
    skill = sheet(
        "skills",
        "SkillID 名稱 SkillDispID 檔名 行號 位置類型 SkillType SkillCD skillAttackCD SkillReloadTime BuffID",
    )
    for n, r in skills.items():
        d = r["SkillDispID"]
        name = names.get(n, {}).get("SkillName", "")
        if name.startswith(("=", "+", "-", "@")):
            name = "'" + name
        skill(
            [
                n,
                name,
                d,
                *loc.get(str(d), ("", "")),
                nums(r["SkillPositionTypeList"]),
                r["SkillType"],
                r["SkillCD"],
                r["skillAttackCD"],
                r["SkillReloadTime"],
                nums(r["BuffID"]),
            ]
        )
    ai = index(table("AITaskConfig"), "ID")

    def walk(root):
        nodes = {}
        missing = set()

        def visit(k):
            if not k or k in nodes:
                return
            if k not in ai:
                missing.add(k)
                return
            r = ai[k]
            children = list(filter(None, r["SubAIList"]))
            nodes[k] = dict(
                id=k,
                type=label("AITaskType", r["Type"]),
                children=children,
                param=r["Param"],
                conditions=[
                    dict(
                        type=label("AIConditionType", c["ConditionType"]),
                        params=c["Params"],
                    )
                    for c in r["Conditions"]
                    if c["ConditionType"]
                ],
            )
            for child in children:
                visit(child)

        visit(root)
        return dict(root=root, nodes=list(nodes.values()), missing=sorted(missing))

    monsters = index(load("fp_MonsterCfg"), "MonsterID")
    enemy = sheet(
        "enemies",
        "MonsterID 名稱 ModelID AIID 行為樹行號 Skills SkillDispIDs AttachBuffs AttachSkill DiedDestroyTime",
    )
    roots = {}
    bad = set()
    with (ROOT / "ai-trees.jsonl").open("w") as trees, (
        ROOT.parent / "15主線敵人.csv"
    ).open(encoding="utf-8-sig") as src:
        for row in csv.DictReader(src):
            n = int(row["敵人ID"])
            r = monsters[n]
            k = r["AIID"]
            if k and k not in roots:
                tree = walk(k)
                bad.update(tree["missing"])
                roots[k] = len(roots) + 1
                trees.write(dump(tree) + "\n")
            enemy(
                [
                    n,
                    row["名稱"],
                    r["ModelID"],
                    k,
                    roots.get(k, ""),
                    nums(r["Skills"]),
                    " ".join(
                        str(skills.get(s, {}).get("SkillDispID", "?"))
                        for s in r["Skills"]
                        if s
                    ),
                    nums(r["AttachBuffs"]),
                    r["AttachSkill"],
                    r["DiedDestroyTime"],
                ]
            )
    print("trees", len(roots), "missing tasks", sorted(bad)[:20])
    areas = index(table("BornAreaConfig"), "AreaID")
    maps = index(table("LevelMapConfig"), "MapID")
    levels = index(load("LevelBaseConfig"), "LevelID")
    spawn = sheet(
        "spawn",
        "LevelID WaveID MonsterID LevelGroupID 同號MapID BornAreaID AreaType X Y RadiusX RadiusY",
    )
    stat = collections.Counter()
    with open(".cache/waves.jsonl") as src:
        for r in map(json.loads, src):
            n = r["LevelID"]
            g = levels[n]["LevelGroupID"]
            k = r["BornAreaID"]
            area = areas.get(k)
            stat[g in maps, area is not None] += 1
            spawn(
                [
                    n,
                    r["WaveID"],
                    r["MonsterID"],
                    g,
                    g if g in maps else "",
                    k,
                    *(
                        [
                            area["AreaType"],
                            area["BornPos"]["X"],
                            area["BornPos"]["Y"],
                            area["Radius"]["X"],
                            area["Radius"]["Y"],
                        ]
                        if area
                        else [""] * 5
                    ),
                ]
            )
    print("spawn", stat)


if __name__ == "__main__":
    with contextlib.ExitStack() as stack:
        run(stack)
