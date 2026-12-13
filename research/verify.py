"""Run on the published files, without UnityPy or the private input archives."""

import csv, json, collections
from pathlib import Path

ROOT = Path("data/1.47/combat")


def rows(p):
    with p.open(encoding="utf-8") as f:
        yield from map(json.loads, f)


def parts(name):
    for p in sorted((ROOT / name).glob("*.jsonl")):
        for i, r in enumerate(rows(p), 1):
            yield (p.name, i), r


def sheet(name):
    with (ROOT / (name + ".csv")).open(encoding="utf-8-sig") as f:
        for r in csv.DictReader(f):
            assert None not in r and None not in r.values()
            yield r


def verify():
    counts = collections.Counter()
    for p in sorted((ROOT / "tables").glob("*.jsonl")):
        counts[p.stem] = sum(1 for _ in rows(p))
    assert (
        len(counts) == 31
        and counts["AITaskConfig"] == 798
        and counts["BuffAttrConfig"] == 23018
    )
    assert len(json.loads((ROOT / "shake-curves.json").read_text())) == 18
    assert (
        json.loads((ROOT / "enums.json").read_text())["BuffStateID"]["25"]
        == "BUFF_STATE_NOT_TO_BE_HURT"
    )
    loc = {}
    elems = collections.Counter()
    for pos, r in parts("skilldisp"):
        assert r["asset"] not in loc
        loc[r["asset"]] = pos
        elems.update({k: len(a) for k, a in r["elements"].items()})
    assert len(loc) == 4607 and elems["m_allElemBullet"] == 13097
    assert sum(1 for _ in sheet("bullets")) == elems["m_allElemBullet"]
    assert sum(1 for _ in sheet("timeline")) == sum(elems.values()) == 51989
    shakes = list(sheet("shake"))
    assert len(shakes) == 159 and all(int(r["鍵數"]) for r in shakes)
    skills = {r["SkillID"]: r for r in sheet("skills")}
    for r in skills.values():
        pos = loc.get(r["SkillDispID"])
        if pos:
            assert pos == (r["檔名"], int(r["行號"]))
        else:
            assert not r["檔名"] and not r["行號"]
    assert len(skills) == 12664 and sum(not r["檔名"] for r in skills.values()) == 287
    trees = list(rows(ROOT / "ai-trees.jsonl"))
    assert len(trees) == 91
    for t in trees:
        ids = {v["id"] for v in t["nodes"]}
        assert not t["missing"] and t["root"] in ids
        assert all(n in ids for v in t["nodes"] for n in v["children"])
    enemies = {r["MonsterID"]: r for r in sheet("enemies")}
    assert len(enemies) == 5598
    used = set()
    for r in enemies.values():
        assert trees[int(r["行為樹行號"]) - 1]["root"] == int(r["AIID"])
        used.update(r["Skills"].split())
    assert len(used) == 226 and {n for n in used if not skills[n]["檔名"]} == {"910412"}
    assert enemies["136322"]["AttachBuffs"] == "1104"
    assert (
        sum(
            1
            for r in sheet("spawn")
            if r["MonsterID"] in enemies and r["同號MapID"] and r["X"] and r["Y"]
        )
        == 105177
    )
    buffs = list(sheet("buffs"))
    assert len(buffs) == 23018
    assert any(r["BuffID"] == "1104" and r["解除參數"] == "3" for r in buffs)
    ui = {(r["檔名"], int(r["行號"])): r for r in sheet("ui-index")}
    assert len(ui) == 1507
    for pos, r in parts("ui"):
        if r["bundle"] == "assets_animation.ab":
            assert len(r["clips"]) == 1
            continue
        ref = ui.pop(pos)
        assert ref["Bundle"] == r["bundle"] and int(ref["RectTransform"]) == len(
            r["rects"]
        )
    assert not ui
    clips = [v for _, v in parts("animations")]
    assert (
        len(clips) == 582
        and sum(v["bundle"].startswith("assets_effect_ui_") for v in clips) == 403
    )
    assert any(v["streamedSeconds"] for v in clips)
    assert all(v["dense"]["m_FrameCount"] is not None for v in clips)
    assert sum(len(v["rects"]) for _, v in parts("battleground")) == 406
    print(
        "Verified",
        len(counts),
        "tables,",
        sum(counts.values()),
        "records,",
        len(loc),
        "assets,",
        len(trees),
        "AI roots and",
        len(clips),
        "clips.",
    )


if __name__ == "__main__":
    verify()
