"""Verify schema field order against REA's static metadata inventory."""

from pathlib import Path
from collections import defaultdict
import json, sys
from read_tables import TYPES


def check(path):
    inventory = json.loads(path.read_text(encoding="utf8"))["normalized_result"]
    if (
        inventory["artifact"]["sha256"]
        != "fcf2ff98845a0a0f14a74e24fa50a8ebf4d253863acba1eb68e3edf35a86f620"
    ):
        raise ValueError("Unexpected metadata version")
    groups = defaultdict(list)
    for field in inventory["fields"]:
        groups[field["declaring_type"]].append(field["name"])
    candidates = defaultdict(list)
    for i, t in enumerate(inventory["types"]):
        candidates[t["name"]].append(groups[i])
    for k, schema in TYPES.items():
        if list(schema) not in candidates[k.removeprefix("fp_")]:
            raise ValueError(f"Field order mismatch for {k}")
    print(f"Verified {len(TYPES)} field lists against REA metadata")


if __name__ == "__main__":
    check(Path(sys.argv[1]))
