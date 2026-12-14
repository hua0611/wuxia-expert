"""Verify and export task coverage plus static monster-slot links for version 1.47."""
import argparse
from collections import Counter
import csv
import io
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
COMBAT = ROOT / "data/1.47/combat"
REF = ROOT / "Unity/Reference"
OUT = REF / "Client/AI"


def rows(path, delimiter=","):
    with path.open(encoding="utf-8-sig", newline="") as f:
        yield from csv.DictReader(f, delimiter=delimiter)


def emit(name, columns, records, verify):
    buf = io.StringIO()
    writer = csv.writer(buf, delimiter="\t", lineterminator="\n")
    writer.writerow(columns.split())
    writer.writerows(records)
    target = OUT / name
    if verify:
        if target.read_text(encoding="utf8") != buf.getvalue():
            raise ValueError("Different file: " + name)
    else:
        target.write_bytes(buf.getvalue().encode("utf8"))


def lines(name):
    with (COMBAT / name).open(encoding="utf8") as f:
        yield from map(json.loads, f)


def main(verify=False, cache=False):
    enums = {(x["FullName"], int(x["Int32"])): x["Name"] for x in rows(REF / "Metadata/enums.tsv", "\t")}
    source = {x["ID"]: x for x in lines("tables/AITaskConfig.jsonl")}
    trees = {t["root"]: t for t in lines("ai-trees.jsonl")}
    uses, edges, ignored = Counter(), {}, {}
    for key, row in source.items():
        raw = row["SubAIList"]
        # 98282 L0035 terminates scanning at the first zero.
        end = raw.index(0) if 0 in raw else len(raw)
        edges[key] = raw[:end]
        ignored[key] = [v for v in raw[end:] if v]
        if any(child not in source for child in edges[key]):
            raise ValueError(key)
    for key, tree in trees.items():
        found = set()
        pending = [key]
        while pending:
            parent = pending.pop()
            if parent not in found:
                found.add(parent)
                pending.extend(edges[parent])
        if tree["missing"] or found != {n["id"] for n in tree["nodes"]}:
            raise ValueError(key)
        for n in tree["nodes"]:
            i = n["id"]
            row = source[i]
            conditions = [dict(type=enums["BattleCore.AIConditionType", c["ConditionType"]], params=c["Params"])
                          for c in row["Conditions"] if c["ConditionType"]]
            if n["conditions"] != conditions or n["param"] != row["Param"] or n["children"] != edges[i] or \
                    n["type"] != enums["BattleCore.AITaskType", row["Type"]]:
                raise ValueError((key, i))
            uses[i] += 1
    def ids(values):
        return " ".join(map(str, values)) or "-"
    tasks = [(key, enums["BattleCore.AITaskType", row["Type"]], uses[key], ids(edges[key]),
              ids(ignored[key]), int(key in edges[key])) for key, row in sorted(source.items())]
    raw_monsters = None
    if cache:
        with (ROOT / ".cache/fp_MonsterCfg.json").open(encoding="utf8") as f:
            raw_monsters = {x["MonsterID"]: x["Skills"] for x in json.load(f)}
    links = []
    for row in rows(COMBAT / "enemies.csv"):
        mid, tree = int(row["MonsterID"]), trees[int(row["AIID"])]
        skills = list(map(int, row["Skills"].split()))
        displays = list(map(int, row["SkillDispIDs"].split()))
        if raw_monsters is not None and skills != raw_monsters[mid][:len(skills)]:
            raise ValueError("Non-trailing empty slot on " + str(mid))
        for node in tree["nodes"]:
            if node["type"] != "SkillAttackType":
                continue
            count = int(node["param"][1])
            for value in node["param"][2:2+count]:
                slot = int(value)
                if not 1 <= slot <= len(skills):
                    raise ValueError((mid, node["id"], slot))
                links.append((mid, tree["root"], node["id"], slot, skills[slot-1], displays[slot-1]))
    if (len(trees), len(tasks), len(uses), len({v[0] for v in links})) != (91, 798, 296, 5598):
        raise ValueError("Version mismatch")
    if not verify:
        OUT.mkdir(parents=True, exist_ok=True)
    emit("tasks.tsv", "ID Task CampaignTrees ActiveChildren IgnoredAfterZero DirectSelfEdge", tasks, verify)
    emit("skills.tsv", "MonsterID Root Node Slot SkillID SkillDispID", sorted(links), verify)
    print(f"OK: {len(uses)}/{len(tasks)} unique tasks used in {len(trees)} campaign trees, "
          f"{len(links)} static skill links for 5598 monster IDs; raw slots checked: {cache}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--verify-only", action="store_true")
    parser.add_argument("--check-cache", action="store_true")
    args = parser.parse_args()
    main(args.verify_only, args.check_cache)
