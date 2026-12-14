"""Append numeric study snapshots to a local SQLite file. No server or user accounts."""
import argparse
import copy
import csv
import io
import json
from pathlib import Path
import re
import sqlite3

BASE = Path(__file__).resolve().parents[1] / "Reference/Client"
STORE = BASE / "Store"
CONTRACTS = BASE / "Contracts"
APP_ID = int.from_bytes(b"BL47", byteorder="big")
DB_VERSION = 1
# Table, source type, fields forming a local study key, optional fields.
# These keys are choices for a spreadsheet-style projection, not recovered constraints.
SHAPES = [
    ("heroes", "CSHeroEntry", "HeroNO HeroID", "Level Star LinkHeroNO SpJieJi"),
    ("items", "CSItemData", "ItemGID ItemID", "ItemType StackCnt CreateTime"),
    ("currencies", "CSCurrencyDataEntry", "CurrencyType", "CurrencyValue"),
    ("equipment", "CSEquipEntry", "EquipGID EquipID", ""),
    ("slots", "CSEquipPosEntry", "TeamID EquipHeroType EquipPosType",
     "PosLevel PosCuiLianLevel CuiLianFailCnt EquipData.EquipGID EquipData.EquipID"),
    ("stages", "CSLevelDataEntry", "LevelInfo.LevelID LevelInfo.Difficult",
     "LevelInfo.MapWidth LevelInfo.MapHeight MaxLevelTime MaxBossCnt BattleCount LastBattleTime "
     "FirstPassTime PassCount DailyBattleCount DailyMaxLevelTime DailyMaxBossCnt BattleStar AwardLevelID"),
    ("draws", "CSChouKaBootyPoolEntry", "BootyPoolID",
     "ChouKaCnt EnsureCnt EnsureID IsTopBaodi LastFreeTime EndTime"),
    ("tasks", "ProtoOneTaskEntry", "TaskID", "Progress TotalProgress CompleteTime HaveDrawn"),
    ("daily", "CSDailyMissionEntry", "MissionID", "Progress ProgressMax CompleteTime HaveDrawn ActiveDegree"),
    ("achievements", "CSAchieveEntry", "AchieveID", "Progress ProgressMax CompleteTime HaveDrawn"),
    ("guild_tasks", "CSRoleGuildTaskEntry", "TaskID", "Progress MaxProgress CompleteTime HaveDrawn"),
    ("ranks", "CSRankInfo", "", "RankStats StatsVal AgoRanking CurrRanking"),
    ("shop", "CSOneShopItemData", "ShopID BootyID",
     "CurrencyType CurrencyNum Discount IsBuy LeftBuyCnt RefreshCount IsNeed HeroProfession SortID"),
]
RANGES = {"uint": (0, 2**32-1), "int": (-2**31, 2**31-1), "long": (-2**63, 2**63-1),
          "byte": (0, 255), "ushort": (0, 65535)}


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def projection():
    # Walk dotted paths through the exported, non-wire DTO definitions.
    schema = json.loads((CONTRACTS / "schema.json").read_text(encoding="utf8"))["$defs"]
    with (CONTRACTS / "fields.tsv").open(encoding="utf8") as f:
        refs = {(r["FullName"], r["Field"]): r for r in csv.DictReader(f, delimiter="\t")}
    result = {}
    for table, dto, key, optional in SHAPES:
        cols = {}
        for path in (key + " " + optional).split():
            name = "net." + dto
            ids = []
            for field in path.split("."):
                meta = refs[name, field]
                ids.append(meta["FieldID"])
                description = schema[name]["properties"][field]
                kind = meta["ValueType"]
                if kind.startswith("net."):
                    require(description.get("$ref") == "#/$defs/" + kind, path)
                    name = kind
            low, high = RANGES[kind]
            require(description == dict(type="integer", minimum=low, maximum=high), path)
            cols[path] = (path.replace(".", "_"), kind, "/".join(ids), path in key.split())
        result[dto] = (table, cols)
    return result


def files(spec):
    sql = ["-- Local, append-only snapshots for offline 1.47 studies.",
           "PRAGMA foreign_keys = ON;", "BEGIN IMMEDIATE;",
           f"PRAGMA application_id = {APP_ID};", f"PRAGMA user_version = {DB_VERSION};",
           """CREATE TABLE IF NOT EXISTS snapshots (
  snapshot_id INTEGER PRIMARY KEY,
  profile_id INTEGER NOT NULL CHECK(profile_id BETWEEN 1 AND 2147483647),
  revision INTEGER NOT NULL CHECK(revision > 0),
  UNIQUE(profile_id, revision)
) STRICT;"""]
    out = io.StringIO()
    tsv = csv.writer(out, delimiter="\t", lineterminator="\n")
    tsv.writerow("Table Column RootDTO FieldPath FieldIDs ValueType LocalKey".split())
    for dto, (table, cols) in spec.items():
        body = ["snapshot_id INTEGER NOT NULL REFERENCES snapshots(snapshot_id)",
                "row_no INTEGER NOT NULL CHECK(row_no >= 0)"]
        keys = []
        for path, (col, kind, ids, key) in cols.items():
            low, high = RANGES[kind]
            if key:
                keys.append(col)
            body.append(f"{col} INTEGER" + (" NOT NULL" if key else "") +
                        f" CHECK({col} BETWEEN {low} AND {high})")
            tsv.writerow([table, col, "net." + dto, path, ids, kind, int(key)])
        body.append("PRIMARY KEY(snapshot_id, row_no)")
        if keys:
            body.append("UNIQUE(snapshot_id, " + ", ".join(keys) + ")")
        sql.append(f"CREATE TABLE IF NOT EXISTS {table} (\n  " + ",\n  ".join(body) + "\n) STRICT;")
    sql.append("COMMIT;")
    return {"schema.sql": "\n\n".join(sql) + "\n", "columns.tsv": out.getvalue()}


def flatten(record, prefix=""):
    require(isinstance(record, dict) and record, "Expected a non-empty record")
    values = {}
    for key, value in record.items():
        require(re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*", key), "Invalid field name")
        if isinstance(value, dict):
            values.update(flatten(value, prefix + key + "."))
        else:
            require(type(value) is int and -2**63 <= value < 2**63, "Expected signed SQLite integer")
            values[prefix + key] = value
    return values


def save(db, spec, obj):
    require(isinstance(obj, dict) and set(obj) == {"profile_id", "tables"}, "Unexpected document keys")
    profile, data = obj["profile_id"], obj["tables"]
    require(type(profile) is int and 1 <= profile <= 2147483647, "Expected a positive local profile number")
    require(isinstance(data, dict) and data and data.keys() <= spec.keys(), "Unexpected table set")
    with db:
        db.execute("BEGIN IMMEDIATE")
        row = db.execute("SELECT COALESCE(MAX(revision),0)+1 FROM snapshots WHERE profile_id=?", (profile,))
        revision = row.fetchone()[0]
        sid = db.execute("INSERT INTO snapshots(profile_id,revision) VALUES (?,?)",
                         (profile, revision)).lastrowid
        for dto, records in data.items():
            table, cols = spec[dto]
            require(isinstance(records, list) and records, "Omit tables with no records")
            marks = ",".join("?" for _ in range(len(cols) + 2))
            columns = ", ".join(v[0] for v in cols.values())
            sql = f"INSERT INTO {table}(snapshot_id, row_no, {columns}) VALUES ({marks})"
            for index, record in enumerate(records):
                values = flatten(record)
                require(values.keys() <= cols.keys(), "Unmapped field in " + dto)
                db.execute(sql, (sid, index, *(values.get(path) for path in cols)))
    return revision


def load(db, spec, profile, revision=None):
    row = db.execute("""SELECT snapshot_id FROM snapshots
        WHERE profile_id=? AND (? IS NULL OR revision=?) ORDER BY revision DESC LIMIT 1""",
                     (profile, revision, revision)).fetchone()
    require(row is not None, "Snapshot not found")
    tables = {}
    for dto, (table, cols) in spec.items():
        columns = ", ".join(v[0] for v in cols.values())
        for values in db.execute(f"SELECT {columns} FROM {table} WHERE snapshot_id=? ORDER BY row_no", row):
            obj = {}
            for path, val in zip(cols, values):
                if val is None:
                    continue
                holder = obj
                *parents, leaf = path.split(".")
                for parent in parents:
                    holder = holder.setdefault(parent, {})
                holder[leaf] = val
            tables.setdefault(dto, []).append(obj)
    return {"profile_id": profile, "tables": tables}


def strict_object(pairs):
    data = dict(pairs)
    require(len(data) == len(pairs), "Duplicate JSON key")
    return data


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"), object_pairs_hook=strict_object)


def test(db, spec):
    sample = read(STORE / "example.json")
    require(set(sample["tables"]) == spec.keys(), "Example coverage")
    require(save(db, spec, sample) == 1 and load(db, spec, 1) == sample, "Round trip failed")
    updated = copy.deepcopy(sample)
    updated["tables"]["CSItemData"][0]["StackCnt"] = 12
    require(save(db, spec, updated) == 2 and load(db, spec, 1) == updated, "Latest revision")
    require(load(db, spec, 1, 1) == sample, "History")
    updated["profile_id"] = 2
    require(save(db, spec, updated) == 1 and load(db, spec, 2) == updated, "Profile isolation")
    # Each failure follows a valid hero insert in the same transaction.
    item = sample["tables"]["CSItemData"][0]
    for invalid in [[item, item], [dict(item, StackCnt=-1)], [dict(item, StackCnt=2**32)],
                    [dict(item, ItemType=256)], [dict(item, StackCnt=True)], [dict(item, Foo=1)], [{}],
                    [{"ItemID": 5}]]:
        broken = copy.deepcopy(sample)
        broken["tables"]["CSItemData"] = invalid
        try:
            save(db, spec, broken)
        except (ValueError, sqlite3.IntegrityError):
            pass
        else:
            raise AssertionError("Invalid record accepted")
        for table in ["snapshots", "heroes", "items"]:
            require(db.execute(f"SELECT count(*) FROM {table}").fetchone()[0] == 3, "Rollback failed")
    require(not db.execute("PRAGMA foreign_key_check").fetchall(), "Foreign keys")
    require(db.execute("PRAGMA integrity_check").fetchone()[0] == "ok", "Integrity")
    print(f"Passed SQLite {sqlite3.sqlite_version}: {len(spec)} projections, "
          f"{sum(len(c) for _, c in spec.values())} mapped columns, revision history, "
          "profile isolation, 8 rollbacks and integrity checks.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--self-test", action="store_true")
    mode.add_argument("--generate", action="store_true", help="Regenerate schema.sql and columns.tsv")
    mode.add_argument("--load", type=Path, metavar="JSON")
    mode.add_argument("--show", type=int, metavar="PROFILE")
    parser.add_argument("--db", type=Path)
    parser.add_argument("--revision", type=int)
    opts = parser.parse_args()
    if bool(opts.db) != (opts.load is not None or opts.show is not None):
        parser.error("--db is only required for --load or --show")
    if opts.revision is not None and opts.show is None:
        parser.error("--revision requires --show")
    spec = projection()
    generated = files(spec)
    for name, text in generated.items():
        path = STORE / name
        if opts.generate:
            path.write_bytes(text.encode("utf8"))
        require(path.read_text(encoding="utf8") == text, "Outdated " + name)
    if opts.generate:
        return
    require(sqlite3.sqlite_version_info >= (3, 37, 0), "SQLite 3.37+ required for STRICT tables")
    if opts.show is not None:
        require(opts.db.is_file(), "Missing database")
        db = sqlite3.connect(opts.db.resolve().as_uri() + "?mode=ro", uri=True)
    else:
        if opts.db:
            opts.db.parent.mkdir(parents=True, exist_ok=True)
        db = sqlite3.connect(opts.db or ":memory:")
    try:
        empty = not db.execute("SELECT 1 FROM sqlite_schema LIMIT 1").fetchone()
        tag = db.execute("PRAGMA application_id").fetchone()[0]
        version = db.execute("PRAGMA user_version").fetchone()[0]
        if empty and not tag and not version and opts.show is None:
            db.executescript(generated["schema.sql"])
        else:
            require((tag, version) == (APP_ID, DB_VERSION), "Use a dedicated Battle Lab 1.47 SQLite file")
            db.execute("PRAGMA foreign_keys = ON")
        if opts.show is not None:
            print(json.dumps(load(db, spec, opts.show, opts.revision), indent=2))
        elif opts.self_test:
            test(db, spec)
        else:
            print("Saved local revision", save(db, spec, read(opts.load)))
    finally:
        db.close()


if __name__ == "__main__":
    main()
