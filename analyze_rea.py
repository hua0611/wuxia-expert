"""Repeat the static REA checks used to build the v1.47 guide."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import struct
import subprocess
from zipfile import ZipFile

from check_rea import check
from extract import EXPECTED
from read_tables import TYPES

CACHE = Path(".cache/rea").resolve()
JADX_SHA256 = "4b9a01c23845c123c217840182d2b5f2c26a7ca20dec3d08810b310fc80a2372"


def verify_file(path, expected):
    with path.open("rb") as source:
        if hashlib.file_digest(source, "sha256").hexdigest() != expected:
            raise ValueError(f"Unexpected SHA-256 for {path.name}")


def extract_member(archive, name, output):
    path = CACHE / output
    with archive.open(name) as src, path.open("wb") as dst:
        shutil.copyfileobj(src, dst, 1024 * 1024)
    return path


def inspect(rea, operation, target, report):
    path = CACHE / report
    with path.open("wb") as out:
        subprocess.run(
            [rea, operation, str(target), "--detail", "complete", "--json"],
            stdout=out,
            check=True,
        )
    return json.loads(path.read_text(encoding="utf-8"))["normalized_result"]


def derive_types(inventory, metadata, arm64):
    """Compare the 34 table layouts with data types from this exact ARM64 build.

    These offsets are specific to 1.47, guarded by the XAPK hash. The type
    descriptors are data only. No native game instructions are executed.
    """
    sections = {s["name"]: s for s in inventory["sections"]}
    field_start = sections["fields"]["offset"]
    relocations = {
        dest: addend
        for dest, kind, addend in struct.iter_unpack(
            "<QQQ", arm64[0x349D0 : 0x349D0 + 0xB32AE8]
        )
        if kind == 1027
    }
    table = relocations[0x3E1C1B8]
    primitive = {5: "B", 6: "h", 8: "i", 9: "I", 10: "q", 12: "f", 14: "s"}

    def field_type(index):
        descriptor = relocations[table + index * 8]
        payload, flags = struct.unpack_from("<QI", arm64, descriptor)
        kind = (flags >> 16) & 255
        if kind == 29:
            element = struct.unpack_from("<Q", arm64, relocations[descriptor])[0]
            return "[]" + inventory["types"][element]["name"]
        if kind in (17, 18):
            return inventory["types"][payload]["name"]
        return primitive[kind]

    result = {}
    for j, field in enumerate(inventory["fields"]):
        owner = field["declaring_type"]
        if not 6600 <= owner <= 16000:
            continue
        name = ("fp_" if owner > 15000 else "") + inventory["types"][owner]["name"]
        if name in TYPES:
            index = struct.unpack_from("<I", metadata, field_start + 12 * j + 4)[0]
            result.setdefault(name, {})[field["name"]] = field_type(index)
    if result != TYPES:
        raise ValueError("Types disagree with schema.json")
    (CACHE / "field_types.json").write_text(
        json.dumps(result, indent=2) + "\n", encoding="utf-8"
    )
    print("Verified all 34 field layouts, including data types")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("xapk", type=Path)
    parser.add_argument("--rea", default="rea", help="Path to the rea 7.0.0 executable")
    parser.add_argument(
        "--jadx", type=Path, help="Optional jadx-headless-mcp 0.8.0 all.jar"
    )
    args = parser.parse_args()
    verify_file(args.xapk, EXPECTED)
    version = subprocess.check_output([args.rea, "--version"], text=True).strip()
    if version != "7.0.0":
        raise ValueError(f"Expected REA 7.0.0, got {version}")
    CACHE.mkdir(parents=True, exist_ok=True)
    with ZipFile(args.xapk) as package:
        manifest = json.loads(package.read("manifest.json"))
        [base_name] = [s["file"] for s in manifest["split_apks"] if s["id"] == "base"]
        base = extract_member(package, base_name, "base.apk")
        split = extract_member(package, "config.arm64_v8a.apk", "arm64.apk")
    with ZipFile(base) as apk, ZipFile(split) as arm:
        metadata = extract_member(
            apk, "assets/bin/Data/Managed/Metadata/global-metadata.dat", "meta.dat"
        )
        lib = arm.read("lib/arm64-v8a/libil2cpp.so")
    inspect(args.rea, "inspect-apk-signature", base, "signature.json")
    inventory = inspect(args.rea, "inspect-il2cpp-metadata", metadata, "inventory.json")
    check(CACHE / "inventory.json")
    derive_types(inventory, metadata.read_bytes(), lib)
    if args.jadx:
        verify_file(args.jadx, JADX_SHA256)
        os.environ["REA_JADX_MCP_JAR"] = str(args.jadx.resolve())
        app = inspect(args.rea, "inspect-android-package", base, "android.json")
        print("Android version:", app["version_name"])
    print("Local reports:", CACHE)


if __name__ == "__main__":
    main()
