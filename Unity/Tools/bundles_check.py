"""Validate the catalog and, optionally, exported structures without starting Unity."""
import argparse
import collections
import csv
import json
import math
from pathlib import Path
import re


def read(path):
    with path.open(encoding="utf-8", newline="") as src:
        yield from csv.DictReader(src, delimiter="\t")


def require(condition, problem):
    if not condition:
        raise ValueError(problem)


def inspect_catalog(folder):
    counts = collections.Counter()
    types = {v["ObjectType"]: int(v["Count"]) for v in read(folder / "types.tsv")}
    totals = {v["Category"]: v for v in read(folder / "categories.tsv")}
    entries = {}
    for row in read(folder / "catalog.tsv"):
        uid, category = row["Id"], row["Category"]
        require(uid not in entries and re.fullmatch(r"[0-9a-f]{12}", uid), "Duplicate/unsafe ID")
        require(re.fullmatch(r"[A-Za-z0-9_-]{1,96}", row["Label"]), "Unsafe label")
        require(category in totals and int(row["Bytes"]) > 0, "Unknown category or empty entry")
        entries[uid] = row
        counts[(category, "Entries")] += 1
        counts[(category, "Failed")] += int(row["Status"] != "ok")
        for key in list(row)[3:-2]:
            counts[(category, key)] += int(row[key])
    for category, result in totals.items():
        for key in result:
            if key != "Category":
                require(counts[(category, key)] == int(result[key]), f"Category mismatch {category} {key}")
    for key in list(next(iter(totals.values())))[4:]:
        expected = sum(types.values()) if key == "Objects" else types.get(key, 0)
        require(sum(counts[(category, key)] for category in totals) == expected, f"Type mismatch {key}")
    print(f"Checked {len(entries)} entries, {sum(types.values())} objects and {len(types)} types")
    return entries


def inspect_hierarchy(file, expected):
    return inspect_document(json.loads(file.read_text(encoding="utf-8")), expected)


def inspect_document(doc, expected):
    require(doc["id"] == expected["Id"], "ID mismatch")
    nodes = {n["id"]: n for n in doc["nodes"]}
    require(len(nodes) == len(doc["nodes"]), "Duplicate node IDs")
    require(len(nodes) == int(expected["Transform"]) + int(expected["RectTransform"]), "Count mismatch")
    for n in nodes.values():
        parent = n["parent"]
        visited = set()
        while parent:
            require(parent in nodes and parent not in visited, "Broken parent chain")
            visited.add(parent)
            require(len(visited) <= 256, "Hierarchy exceeds import depth")
            parent = nodes[parent]["parent"]
        fields = dict(position=3, rotation=4, scale=3)
        if n["rect"]:
            fields.update(anchorMin=2, anchorMax=2, sizeDelta=2, pivot=2, anchoredPosition=2)
        for field, length in fields.items():
            values = n[field]
            require(len(values) == length and all(map(math.isfinite, values)), "Invalid " + field)
    return len(nodes)


def inspect_export(folder, entries):
    nfiles = nodes = skipped = errors = 0
    for v in read(folder / "export.tsv"):
        entry = entries[v["Id"]]
        if v["Status"] == "no-match":
            skipped += 1
            continue
        if v["Status"] != "ok":
            errors += 1
            continue
        path = (folder / v["Id"] / v["File"]).resolve()
        require(path.is_relative_to(folder.resolve()) and path.stat().st_size > 0, "Bad output path")
        if v["Kind"] == "hierarchy":
            nodes += inspect_hierarchy(path, entry)
        else:
            with path.open("rb") as stream:
                sig = stream.read(16)
            if path.suffix in {".png", ".obj", ".wav", ".ogg"}:
                magic = {".png": b"\x89PNG\r\n\x1a\n", ".obj": b"g ", ".wav": b"RIFF", ".ogg": b"OggS"}
                require(sig.startswith(magic[path.suffix]), "Bad header")
            elif path.suffix in {".mp4", ".m4a"}:
                require(sig[4:8] == b"ftyp", "Bad stream")
        nfiles += 1
    print(f"Validated {nfiles} files, {nodes} nodes, {skipped} entries without requested types, {errors} errors")
    require(errors == 0, "Review export.tsv")


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--catalog", type=Path, default=Path(__file__).resolve().parents[1] / "Reference/Bundles")
    p.add_argument("--export", type=Path, action="append", default=[])
    settings = p.parse_args()
    catalog = inspect_catalog(settings.catalog)
    for directory in settings.export:
        inspect_export(directory, catalog)
