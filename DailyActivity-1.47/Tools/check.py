"""Verify the stand-alone 1.47 tables, code listings and cross-references offline."""
import csv
from hashlib import sha256
from pathlib import Path
import re
import subprocess
import sys

BASE = Path(__file__).resolve().parents[1]


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def rows(path):
    with (BASE / path).open(encoding="utf-8", newline="") as src:
        return list(csv.DictReader(src, delimiter="\t"))


def check_refs():
    methods = {r["MethodID"]: r for r in rows("Evidence/methods.tsv")}
    calls = {(r["Caller"], r["Label"], r["Callee"]) for r in rows("Evidence/calls.tsv")}
    pairs = {(a, b) for a, _, b in calls}
    clock = rows("Clock/Calls.tsv")
    for item in clock:
        require((item["MethodID"], item["Label"], item["TargetID"]) in calls, item)
    flow = rows("Progress/flow.tsv")
    require(len(flow) == 26, "mission flow")
    for r in flow:
        n = int(methods[r["MethodID"]]["Instructions"])
        require(0 <= int(r["From"][1:]) <= int(r["To"][1:]) < n, r)
    for r in rows("SignIn/Flows.tsv"):
        for field in ("ConfigurationReceiver", "StateReceiver", "Decision", "Click", "ClaimResult"):
            value = r[field]
            require(all(k in methods for k in re.findall(r"\d+", value)), value)
            if "→" in value:
                require(tuple(value.split("→")) in pairs, value)
    require(rows("SignIn/LoginPresentation.tsv") == rows("Activity/CSLoginActResConfig.tsv"), "login config")
    require({("13158", "13105"), ("13159", "13108"), ("13160", "13112")} <= pairs, "returning")
    # Across the independent field extracts, identical IDs must describe the same field.
    msg = {r["FieldID"]: r for r in rows("Evidence/messages.tsv")}
    overlap = 0
    for file in ("Progress/fields.tsv", "Clock/Fields.tsv", "SignIn/AwardFields.tsv", "Activity/runtime-fields.tsv"):
        for r in rows(file):
            if r["FieldID"] in msg:
                ref = msg[r["FieldID"]]
                require(r["TypeID"] == ref["TypeID"] and r["OffsetHex"] == ref["OffsetHex"], r)
                if "Signature" in r:
                    require(r["Signature"] == ref["Signature"], r)
                else:
                    require(ref["Signature"].endswith(" " + r["Field"]), r)
                overlap += 1
    require(overlap > 150, "field coverage")
    print(f'Cross-checks passed for {len(flow)} mission spans, {len(clock)} clock calls and {overlap} field matches.')
    for doc in (BASE / "README.md", *BASE.glob("*/README.md")):
        for link in re.findall(r"\]\(([^)]+)\)", doc.read_text(encoding="utf-8")):
            if "://" in link:
                continue
            file, _, anchor = link.partition("#")
            path = doc.parent / file
            require(path.exists(), (doc.name, link))
            if anchor.startswith("L"):
                require(1 <= int(anchor[1:]) <= len(path.read_text(encoding="utf-8").splitlines()), link)


def check_hashes():
    checks = (BASE / "Checks/SHA256SUMS").read_text(encoding="utf-8").splitlines()
    for line in checks:
        digest, name = line.split("  ", 1)
        require(sha256((BASE / name).read_bytes()).hexdigest() == digest, name)
    print(f'{len(checks)} published files match SHA-256.')


if __name__ == "__main__":
    for args in (["Missions/extract.py", "--verify-only"], ["Clock/verify.py"],
                 ["SignIn/extract.py"], ["Activity/extract.py"], ["Home/extract.py", "--verify-only"],
                 ["Tools/trace.py"], ["Tools/supplement.py"]):
        subprocess.run([sys.executable, *args], cwd=BASE, check=True)
    check_refs()
    check_hashes()
