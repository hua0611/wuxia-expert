"""Produce a read-only BattleCore listing and published tables for build 47."""

from collections import defaultdict
from pathlib import Path
from zipfile import ZipFile
from hashlib import sha256
import csv, io, json, re, struct
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from check_rea import check

CACHE = Path(".cache/rea")
OUT = Path("battle/arm64")
DATA = Path("data/1.47")
LIB_HASH = "546fa01a0ca17e0f76ae98028395a3be19920c2e5fdc66b6d62acb4a6777df5c"


def tables():
    DATA.mkdir(parents=True, exist_ok=True)
    counts = {}
    with ZipFile("output/tables.zip") as z:
        if z.testzip() is not None:
            raise ValueError("Bad CSV archive")
        for name in sorted(z.namelist()):
            if not re.fullmatch(r"[0-9]{2}[\u4e00-\u9fff]+\.csv|讀我\.txt", name):
                raise ValueError(name)
            raw = z.read(name)
            if name.endswith(".csv"):
                rows = csv.reader(io.StringIO(raw.decode("utf-8-sig"), newline=""))
                width = len(next(rows))
                count = 0
                for row in rows:
                    if len(row) != width or any(
                        c.startswith(("=", "+", "-", "@")) for c in row
                    ):
                        raise ValueError((name, count))
                    count += 1
                counts[name] = count
            (DATA / name).write_bytes(raw)
    if len(counts) != 17:
        raise ValueError(counts)
    lines = [
        "# 1.47 版遊戲數值",
        "",
        "來源為組建 47 的本機設定，未套用線上熱更新。CSV 採用 UTF-8 BOM，請依 ID 串接。大型表格可用 GitHub 的 Raw 下載。詳見[欄位說明](讀我.txt)。",
        "",
        "| 檔案 | 記錄數 |",
        "|---|---:|",
    ]
    lines.extend(f"| [{n}]({n}) | {c:,} |" for n, c in counts.items())
    (DATA / "README.md").write_text("\n".join(lines) + "\n", encoding="utf8")
    print(len(counts), "tables,", sum(counts.values()), "rows")


def export():
    OUT.mkdir(parents=True, exist_ok=True)
    check(CACHE / "inventory.json")
    a = json.loads((CACHE / "inventory.json").read_text(encoding="utf8"))[
        "normalized_result"
    ]
    m = (CACHE / "meta.dat").read_bytes()
    with ZipFile(CACHE / "arm64.apk") as apk:
        b = apk.read("lib/arm64-v8a/libil2cpp.so")
    if (
        sha256(b).hexdigest() != LIB_HASH
        or sha256(m).hexdigest() != a["artifact"]["sha256"]
    ):
        raise ValueError("Expected build 47 ARM64 inputs")
    # Section layout applies only to the exact ELF identified above.
    rel = {
        p: v
        for p, t, v in struct.iter_unpack("<QQQ", b[0x349D0 : 0x349D0 + 0xB32AE8])
        if t == 1027
    }
    # Confirm the build-specific field labels used in CombatMath.cs.
    expected_fields = {
        14588: {
            "DamageRatio": 160,
            "DamageReduce": 168,
            "BossDamageRatio": 712,
            "MonsterDamageRatio": 720,
            "BossDamageReduce": 728,
            "MonsterDamageReduce": 736,
        },
        17977: {"One": 24, "Zero": 48},
    }
    for index, wanted in expected_fields.items():
        fields = [v["name"] for v in a["fields"] if v["declaring_type"] == index]
        start = rel[rel[0x3E1C1D8] + 8 * index]
        offsets = dict(zip(fields, struct.unpack_from(f"<{len(fields)}i", b, start)))
        if not wanted.items() <= offsets.items():
            raise ValueError("Unexpected fixed-point or combat field layout")
    hdr = 0x100B0CC
    if b[hdr : hdr + 4] != bytes.fromhex("011b033b"):
        raise ValueError("Unwind encoding")
    size = struct.unpack_from("<I", b, hdr + 8)[0] * 8
    fdes = {
        hdr + k: hdr + v
        for k, v in struct.iter_unpack("<ii", b[hdr + 12 : hdr + 12 + size])
    }
    method_table = next(s["offset"] for s in a["sections"] if s["name"] == "methods")
    params = defaultdict(list)
    for x in a["parameters"]:
        params[x["method"]].append(x["name"])
    names = {}
    entries = []
    for module in ("BattleCore.dll", "DodFixMinLib.dll"):
        image = next(s for s in a["images"] if s["name"] == module)
        start = image["type_start"]
        [module_record] = [
            p
            for p, v in rel.items()
            if b.startswith(module.encode() + b"\0", v) and p + 16 in rel
        ]
        count = struct.unpack_from("<I", b, module_record + 8)[0]
        pointer_table = rel[module_record + 16]
        seen = set()
        for j, method in enumerate(a["methods"]):
            owner = method["declaring_type"]
            if not start <= owner < start + image["type_count"]:
                continue
            row = method_table + j * 36
            token = struct.unpack_from("<I", m, row + 24)[0]
            rid = token & 0xFFFFFF
            if token >> 24 != 6 or not 1 <= rid <= count or rid in seen:
                raise ValueError(j)
            seen.add(rid)
            addr = rel.get(pointer_table + (rid - 1) * 8)
            name = a["types"][owner]["name"] + "::" + method["name"]
            if addr:
                names[addr] = name
            if module == "BattleCore.dll":
                entries.append((owner, j, name, addr))
        if len(seen) != count:
            raise ValueError(module)
    valid = [p for *_, p in entries if p]
    if len(entries) != 5427 or len(valid) != 5210 or len(set(valid)) != len(valid):
        raise ValueError("Method count")
    cs = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    files = defaultdict(list)
    index = []
    # Local labels are method-relative. Calls outside the two mapped assemblies
    # receive stable anonymous labels. We never include executable bytes.
    external = {}
    for owner, j, name, addr in entries:
        signature = name + "(" + ", ".join(params[j]) + ")"
        if not addr:
            index.append((j, signature, 0, "-", "-"))
            continue
        fde = fdes[addr]
        delta, length = struct.unpack_from("<iI", b, fde + 8)
        if (
            fde + 8 + delta != addr
            or not length
            or length % 4
            or not 0x1A14D48 <= addr < addr + length <= 0x3D060B4
        ):
            raise ValueError((j, addr, length))
        group = re.sub(r"[^A-Za-z0-9_]+", "_", a["types"][owner]["name"])[:96]
        filename = f"{owner}_{group}.asm"
        lines = files[filename]
        index.append((j, signature, length // 4, filename, len(lines) + 1))
        lines.append(f"; {j}  {signature}")

        def ref(match):
            target = int(match[1], 16)
            if addr <= target < addr + length:
                return f"L{(target-addr)//4:04d}"
            if target in names:
                return names[target]
            return external.setdefault(target, f"ext_{len(external):05d}")

        n = 0
        for pc, sz, op, arg in cs.disasm_lite(b[addr : addr + length], addr):
            if sz != 4 or pc != addr + n * 4:
                raise ValueError((j, pc))
            if op in (
                "bl",
                "b",
                "cbz",
                "cbnz",
                "tbz",
                "tbnz",
                "adr",
                "adrp",
            ) or op.startswith("b."):
                arg = re.sub(r"#0x([a-f0-9]+)$", ref, arg)
            lines.append(f"L{n:04d}  {op:8s} {arg}".rstrip())
            n += 1
        if n * 4 != length:
            raise ValueError((j, length, n))
        lines.append("")
    for filename, lines in files.items():
        (OUT / filename).write_text("\n".join(lines).rstrip() + "\n", encoding="utf8")
    with (OUT.parent / "methods.tsv").open("w", encoding="utf8", newline="") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(
            ["REA方法索引", "型別與方法及參數名", "指令數", "arm64目錄內檔名", "起始行"]
        )
        w.writerows(index)
    print(
        len(files),
        "files,",
        len(valid),
        "methods,",
        sum(r[2] for r in index),
        "instructions",
    )


if __name__ == "__main__":
    tables()
    export()
