"""Build the read-only 1.47 member index from the project's local REA cache.

No binary code, arbitrary constants, metadata strings, addresses or method bodies
are exported. The only numeric defaults read are Int32 gameplay enum labels.
"""

from argparse import ArgumentParser
from collections import Counter, defaultdict
from functools import lru_cache
from hashlib import sha256
import csv
import json
from pathlib import Path
import re
from struct import unpack_from, iter_unpack
from zipfile import ZipFile

UNITY = Path(__file__).resolve().parents[1]
ROOT = UNITY.parent
META_HASH = "fcf2ff98845a0a0f14a74e24fa50a8ebf4d253863acba1eb68e3edf35a86f620"
ARM_HASH = "546fa01a0ca17e0f76ae98028395a3be19920c2e5fdc66b6d62acb4a6777df5c"
PROJECT = {
    "GameLogic.dll",
    "GameProto.dll",
    "Assembly-CSharp.dll",
    "BattleCore.dll",
    "GameBase.dll",
    "Main.dll",
    "DodGameLib.dll",
    "GameNative.dll",
    "Assembly-CSharp-firstpass.dll",
    "DodFixMinLib.dll",
    "DodProtoBase.dll",
}
PRIMITIVES = {
    1: "void",
    2: "bool",
    3: "char",
    4: "sbyte",
    5: "byte",
    6: "short",
    7: "ushort",
    8: "int",
    9: "uint",
    10: "long",
    11: "ulong",
    12: "float",
    13: "double",
    14: "string",
    22: "TypedReference",
    24: "IntPtr",
    25: "UIntPtr",
    28: "object",
}
# A separate allow-list, besides the build hashes, restricts the text that can
# enter the index. Never emit attribute strings, literal blobs, or raw paths.
IDENT = re.compile(r"[A-Za-z0-9_<>.`|,=$]*")
OPAQUE = re.compile(r"([0-9a-fA-F]{32,}|[A-Za-z0-9]{64,})")
ASSEMBLY_FILE = re.compile(r"\d+_[A-Za-z0-9_.<>$`|=,-]+\.asm")


def require(cond, message):
    if not cond:
        raise ValueError(message)


def enum_i32(buf, pos):
    head = buf[pos]
    if head < 128:
        raw = head
    elif head < 192:
        raw = unpack_from(">H", buf, pos)[0] & 0x3FFF
    elif head < 224:
        raw = unpack_from(">I", buf, pos)[0] & 0x1FFFFFFF
    elif head == 240:
        raw = unpack_from("<I", buf, pos + 1)[0]
    elif head in (254, 255):
        raw = 0xFFFFFFFE + head - 254
    else:
        raise ValueError("Invalid compressed enum")
    return (raw >> 1) ^ -(raw & 1)


def cell(value):
    text = str(value)
    require(
        not text.startswith(("=", "+", "-", "@"))
        and not any(c in text for c in "\t\n\r\\/:"),
        "Invalid index cell",
    )
    return text


def write_tsv(out, name, header, records):
    cols = header.split()
    with (out / name).open("w", encoding="utf8", newline="") as f:
        f.write("\t".join(cols) + "\n")
        for record in records:
            require(len(record) == len(cols), name + " column count")
            f.write("\t".join(map(cell, record)) + "\n")


def generate(cache, out):
    inventory = json.loads((cache / "inventory.json").read_text(encoding="utf8"))[
        "normalized_result"
    ]
    meta = (cache / "meta.dat").read_bytes()
    with ZipFile(cache / "arm64.apk") as apk:
        arm = apk.read("lib/arm64-v8a/libil2cpp.so")
    require(
        sha256(arm).hexdigest() == ARM_HASH
        and inventory["metadata_version"] == 31
        and sha256(meta).hexdigest() == inventory["artifact"]["sha256"] == META_HASH,
        "Only the verified 1.47 ARM64 layout is supported",
    )
    # Ignore every literal and all path-bearing records.
    inventory.pop("string_literals", None)
    sections = {i["name"]: i for i in inventory["sections"]}
    start = {n: i["offset"] for n, i in sections.items()}
    for n, stride in {
        "fields": 12,
        "parameters": 12,
        "methods": 36,
        "properties": 20,
        "events": 24,
        "typeDefinitions": 88,
    }.items():
        label = "types" if n == "typeDefinitions" else n
        require(
            len(inventory[label]) * stride == sections[n]["size"],
            "Metadata rows differ",
        )
    owners = {}
    for image in inventory["images"]:
        if image["name"] in PROJECT:
            i = image["type_start"]
            for typ in range(i, i + image["type_count"]):
                owners[typ] = image["name"]
    require(set(owners.values()) == PROJECT, "Assembly index incomplete")
    rel = {
        p: v
        for p, k, v in iter_unpack("<QQQ", arm[0x349D0 : 0x349D0 + 0xB32AE8])
        if k == 1027
    }
    type_table, offset_table = rel[0x3E1C1B8], rel[0x3E1C1D8]
    counters = defaultdict(Counter)
    filtered = set()

    @lru_cache(None)
    def symbol(index):
        p = start["strings"] + index
        end = meta.index(0, p)
        require(
            start["strings"]
            <= p
            <= end
            < start["strings"] + sections["strings"]["size"],
            "String index",
        )
        name = meta[p:end].decode("utf8")
        if (
            not IDENT.fullmatch(name)
            or name.startswith(("=", "+", "-", "@"))
            or OPAQUE.search(name)
        ):
            filtered.add(index)
            return "_name_" + str(index)
        return name

    definitions = list(
        iter_unpack("<7iI8i8HII", meta[start["typeDefinitions"] : start["images"]])
    )
    types = inventory["types"]

    @lru_cache(None)
    def full(i):
        require(0 <= i < len(types), "Unknown type id")
        t = types[i]
        d = definitions[i]
        outer = t["declaring_type"]
        scope = full(outer) if outer >= 0 else symbol(d[1])
        return (scope + "." if scope else "") + symbol(d[0])

    def generic_param(i):
        return symbol(
            unpack_from("<i", meta, start["genericParameters"] + i * 16 + 4)[0]
        )

    def generic_suffix(index):
        if index < 0:
            return ""
        _, count, _, first = unpack_from(
            "<iiii", meta, start["genericContainers"] + 16 * index
        )
        return "<" + ", ".join(generic_param(first + i) for i in range(count)) + ">"

    @lru_cache(None)
    def render(ptr):
        payload, flags = unpack_from("<QI", arm, ptr)
        code = (flags >> 16) & 255
        if code in PRIMITIVES:
            return PRIMITIVES[code]
        if code in (17, 18):
            return full(payload)
        if code in (19, 30):
            return generic_param(payload)
        if code in (15, 29):
            return render(rel[ptr]) + ("*" if code == 15 else "[]")
        if code == 20:
            array = rel[ptr]
            return render(rel[array]) + "[" + "," * (arm[array + 8] - 1) + "]"
        if code == 21:
            record = rel[ptr]
            target = render(rel[record])
            inst = rel[record + 8]
            count = unpack_from("<I", arm, inst)[0]
            require(0 < count < 256, "Generic arity")
            vector = rel[inst + 8]
            args = [render(rel[vector + 8 * j]) for j in range(count)]
            return re.sub(r"`\d+", "", target) + "<" + ", ".join(args) + ">"
        raise ValueError("Unsupported IL2CPP type " + str(code))

    @lru_cache(None)
    def decode(i):
        ptr = rel[type_table + 8 * i]
        flags = unpack_from("<I", arm, ptr + 8)[0]
        # Bit 29 is by-ref. Direction flags below apply to parameters.
        direction = ""
        if flags & (1 << 29):
            direction = "out " if flags & 2 else ("in " if flags & 1 else "ref ")
        return direction + render(ptr), flags & 0xFFFF

    def method(i):
        return unpack_from("<3iI2iI4H", meta, start["methods"] + 36 * i)

    def type_rows():
        for i, assembly in owners.items():
            d = definitions[i]
            t = types[i]
            require(
                d[9] == t["method_start"] and d[16] == t["method_count"], "Type layout"
            )
            name = full(i)
            base = decode(d[4])[0] if d[4] >= 0 else ""
            kind = (
                "enum"
                if d[24] & 2
                else (
                    "struct"
                    if d[24] & 1
                    else (
                        "interface"
                        if d[7] & 32
                        else (
                            "delegate"
                            if base == "System.MulticastDelegate"
                            else "static class" if d[7] & 384 == 384 else "class"
                        )
                    )
                )
            )
            counters[assembly]["types"] += 1
            yield i, assembly, name, base, kind, d[16], d[18]

    asm = {}
    with (ROOT / "battle" / "methods.tsv").open(encoding="utf-8-sig") as f:
        table = csv.reader(f, delimiter="\t")
        next(table)
        for k, name, n, file, line in table:
            mid = int(k)
            require(
                method(mid)[1] in owners and int(n) >= 0, "Battle method not in index"
            )
            if file == "-":
                require(int(n) == 0, "Unexpected missing native body")
                file = line = ""
            else:
                require(
                    ASSEMBLY_FILE.fullmatch(file) and int(line) > 0,
                    "Bad assembly reference",
                )
                line = int(line)
            asm[mid] = (int(n), file, line)
    require(len(asm) == 5427, "Battle method count")

    access = [
        "private-scope",
        "private",
        "private protected",
        "internal",
        "protected",
        "protected internal",
        "public",
        "?",
    ]

    def method_rows():
        for i, item in enumerate(inventory["methods"]):
            idx, owner, ret, _, p0, container, _, attr, _, slot, count = method(i)
            if owner not in owners:
                continue
            require(owner == item["declaring_type"], "Method owner")
            params = []
            for j in range(p0, p0 + count):
                n, _, k = unpack_from("<iIi", meta, start["parameters"] + j * 12)
                require(inventory["parameters"][j]["method"] == i, "Parameter owner")
                params.append((decode(k)[0] + " " + symbol(n)).rstrip())
            mods = [access[attr & 7]]
            if attr & 16:
                mods.append("static")
            if attr & 1024:
                mods.append("abstract")
            elif attr & 64:
                mods.append("virtual")
            mods.append(decode(ret)[0])
            prefix = " ".join(mods)
            signature = (
                prefix
                + " "
                + symbol(idx)
                + generic_suffix(container)
                + "("
                + ", ".join(params)
                + ")"
            )
            n, file, line = asm.get(i, ("", "", ""))
            c = counters[owners[owner]]
            c["methods"] += 1
            c["parameters"] += count
            c["withInstructions"] += int(bool(n))
            yield i, owner, signature, slot if slot != 65535 else "", n, file, line

    # Limit numeric constants strictly to integer enum members in BattleCore.
    sec = sections["fieldDefaultValues"]
    defaults = {
        i: start["fieldAndParameterDefaultValueData"] + pos
        for i, k, pos in iter_unpack(
            "<iii", meta[sec["offset"] : sec["offset"] + sec["size"]]
        )
        if pos >= 0 and decode(k)[0] == "int"
    }
    enum_rows = []

    def field_rows():
        for i, assembly in owners.items():
            d = definitions[i]
            offset_ptr = rel.get(offset_table + i * 8)
            for j in range(d[18]):
                fid = d[8] + j
                require(inventory["fields"][fid]["declaring_type"] == i, "Field owner")
                n, k = unpack_from("<ii", meta, start["fields"] + fid * 12)
                ty, attr = decode(k)
                name = symbol(n)
                mods = [access[attr & 7]]
                if attr & 64:
                    mods.append("const")
                    if assembly == "BattleCore.dll" and d[24] & 2 and fid in defaults:
                        v = enum_i32(meta, defaults[fid])
                        enum_rows.append(
                            (fid, i, full(i), name, hex(v & 0xFFFFFFFF), str(v))
                        )
                else:
                    if attr & 16:
                        mods.append("static")
                    if attr & 32:
                        mods.append("readonly")
                offset = (
                    unpack_from("<i", arm, offset_ptr + 4 * j)[0]
                    if offset_ptr and not attr & 64
                    else -1
                )
                c = counters[assembly]
                c["fields"] += 1
                c["withOffset"] += int(offset >= 0)
                yield fid, i, " ".join(mods + [ty, name]), (
                    hex(offset) if offset >= 0 else ""
                )

    def members():
        for kind, stride, fmt, keys in [
            ("properties", 20, "<iii", ["get", "set"]),
            ("events", 24, "<iiiii", ["add", "remove", "raise"]),
        ]:
            for i, item in enumerate(inventory[kind]):
                owner = item["declaring_type"]
                if owner not in owners:
                    continue
                row = unpack_from(fmt, meta, start[kind] + stride * i)
                refs = []
                for label, n in zip(keys, row[-len(keys) :]):
                    if n < 0:
                        continue
                    mid = definitions[owner][9] + n
                    require(method(mid)[1] == owner, "Accessor owner")
                    refs.append(label + "=" + str(mid))
                counters[owners[owner]][kind] += 1
                yield "property" if kind == "properties" else "event", i, owner, symbol(
                    row[0]
                ), " ".join(refs)

    out.mkdir(parents=True, exist_ok=True)
    write_tsv(
        out,
        "types.tsv",
        "TypeID Assembly FullName BaseType Kind MethodCount FieldCount",
        type_rows(),
    )
    write_tsv(
        out,
        "methods.tsv",
        "MethodID TypeID Signature Slot Instructions AsmFile AsmLine",
        method_rows(),
    )
    write_tsv(out, "fields.tsv", "FieldID TypeID Signature OffsetHex", field_rows())
    write_tsv(
        out, "members.tsv", "Kind MemberID TypeID Name AccessorMethods", members()
    )
    write_tsv(out, "enums.tsv", "FieldID TypeID FullName Name Hex Int32", enum_rows)
    totals = sum(counters.values(), Counter())
    require(totals["withInstructions"] == 5210, "Unexpected ARM64 coverage")
    require(totals["fields"] == sum(definitions[i][18] for i in owners), "Field count")
    require(
        totals["methods"] == sum(definitions[i][16] for i in owners), "Method count"
    )
    summary = {
        "version": "1.47",
        "metadataVersion": 31,
        "assemblies": dict(sorted(counters.items())),
        "totals": dict(totals),
        "battleEnumValues": len(enum_rows),
        "filteredIdentifiers": len(filtered),
    }
    (out / "coverage.json").write_text(
        json.dumps(summary, indent=2, sort_keys=True) + "\n", encoding="utf8"
    )
    print(totals, "enum labels", len(enum_rows), "filtered", len(filtered))


def verify(out):
    """Verify the checked-in index using only published files."""

    def records(name, columns):
        path = out / name
        with path.open(encoding="utf8") as f:
            header = f.readline().rstrip("\n").split("\t")
            require(header == columns.split(), name + " header")
            for line in f:
                row = line.rstrip("\n").split("\t")
                require(len(row) == len(header), name + " columns")
                yield [cell(x) for x in row]

    coverage = json.loads((out / "coverage.json").read_text(encoding="utf8"))
    require(set(coverage["assemblies"]) == PROJECT, "Assembly coverage")
    counters = defaultdict(Counter)
    owners = {}
    expected = {}
    for tid, assembly, name, base, kind, nm, nf in records(
        "types.tsv", "TypeID Assembly FullName BaseType Kind MethodCount FieldCount"
    ):
        require(tid not in owners and assembly in PROJECT, "Type index")
        owners[tid] = assembly
        expected[tid] = (int(nm), int(nf))
        counters[assembly]["types"] += 1

    @lru_cache(8)
    def listing(filename):
        require(ASSEMBLY_FILE.fullmatch(filename), "Invalid listing name")
        return (
            (ROOT / "battle" / "arm64" / filename)
            .read_text(encoding="utf8")
            .splitlines()
        )

    methods = {}
    fields = {}
    counts = defaultdict(Counter)
    for mid, tid, sig, slot, n, file, line in records(
        "methods.tsv", "MethodID TypeID Signature Slot Instructions AsmFile AsmLine"
    ):
        require(mid not in methods and sig.endswith(")"), "Invalid method " + mid)
        require(not slot or 0 <= int(slot) < 65535, "Unexpected slot")
        a = owners[tid]
        methods[mid] = tid
        counters[a]["methods"] += 1
        counts[tid]["methods"] += 1
        if n and int(n) > 0:
            counters[a]["withInstructions"] += 1
            lines = listing(file)
            i = int(line)
            require(
                i > 0
                and lines[i - 1].startswith("; " + mid + " ")
                and lines[i].startswith("L0000 ")
                and lines[i + int(n) - 1].startswith(f"L{int(n)-1:04} "),
                "Native method " + mid,
            )
        else:
            require(not line and not file, "Unexpected listing")
        if mid == "99607":
            require(
                slot == "14"
                and "out bool hasReflect" in sig
                and "ref BattleCore.TSVector currPos" in sig,
                "Bullet signature",
            )
    for fid, tid, sig, offset in records(
        "fields.tsv", "FieldID TypeID Signature OffsetHex"
    ):
        require(
            fid not in fields and (not offset or re.fullmatch("0x[0-9a-f]+", offset)),
            "Field index",
        )
        fields[fid] = (tid, sig.rsplit(" ", 1)[-1])
        counters[owners[tid]]["fields"] += 1
        counters[owners[tid]]["withOffset"] += bool(offset)
        counts[tid]["fields"] += 1
        if tid == "14767" and sig.endswith(" m_hitActorCount"):
            require(offset == "0x104", "Bullet contact field")
    for tid, numbers in expected.items():
        require(
            (counts[tid]["methods"], counts[tid]["fields"]) == numbers,
            "Type member mismatch " + tid,
        )
    members = set()
    for kind, member, tid, name, accessors in records(
        "members.tsv", "Kind MemberID TypeID Name AccessorMethods"
    ):
        require((kind, member) not in members, "Duplicate member")
        members.add((kind, member))
        counters[owners[tid]][{"property": "properties", "event": "events"}[kind]] += 1
        for item in accessors.split():
            require(methods[item.split("=")[1]] == tid, "Invalid accessor")
    enums = {}
    for fid, tid, full, name, hexval, val in records(
        "enums.tsv", "FieldID TypeID FullName Name Hex Int32"
    ):
        require(
            fields[fid] == (tid, name) and int(hexval, 16) == int(val) & 0xFFFFFFFF,
            "Enum mismatch",
        )
        enums[full, name] = int(val)
    require(
        len(enums) == coverage["battleEnumValues"]
        and enums["SkillBulletHitActorType", "HitReflect"] == 2,
        "Enum coverage",
    )
    for assembly in PROJECT:
        expected_stats = Counter(coverage["assemblies"][assembly])
        expected_stats.pop("parameters", None)
        require(expected_stats == counters[assembly], "Assembly count for " + assembly)
    totals = sum(counters.values(), Counter())
    expected_stats = Counter(coverage["totals"])
    expected_stats.pop("parameters", None)
    require(totals == expected_stats, "Overall coverage")
    print(
        "Verified",
        len(owners),
        "types,",
        len(methods),
        "methods,",
        len(fields),
        "fields,",
        len(members),
        "properties/events,",
        len(enums),
        "enum labels,",
        totals["withInstructions"],
        "listings.",
    )


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--cache", type=Path, default=ROOT / ".cache/rea")
    parser.add_argument("--out", type=Path, default=UNITY / "Reference/Metadata")
    parser.add_argument(
        "--verify-only",
        action="store_true",
        help="Check the published index without a local cache",
    )
    args = parser.parse_args()
    if not args.verify_only:
        generate(args.cache, args.out)
    verify(args.out)
