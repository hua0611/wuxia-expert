"""Field layout and fixed point evidence specific to the build 47 ARM64 ELF."""

import json, struct
from hashlib import sha256
from zipfile import ZipFile
from pathlib import Path
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from export_battle import CACHE, LIB_HASH
from check_rea import check


def main():
    check(CACHE / "inventory.json")
    a = json.loads((CACHE / "inventory.json").read_text())["normalized_result"]
    with ZipFile(CACHE / "arm64.apk") as z:
        b = z.read("lib/arm64-v8a/libil2cpp.so")
    if sha256(b).hexdigest() != LIB_HASH:
        raise ValueError("build mismatch")
    r = {
        p: v
        for p, t, v in struct.iter_unpack("<QQQ", b[0x349D0 : 0x349D0 + 0xB32AE8])
        if t == 1027
    }
    m = (CACHE / "meta.dat").read_bytes()
    if sha256(m).hexdigest() != a["artifact"]["sha256"]:
        raise ValueError("metadata mismatch")
    # Parameter type indexes for GameLogic.BattleCoreSys.InitBattle.
    assert a["methods"][1803]["name"] == "InitBattle"
    for j, typ in [(1402, 229), (1403, 228)]:
        assert a["parameters"][j]["method"] == 1803
        t = struct.unpack_from("<I", m, 8677172 + 12 * j + 8)[0]
        assert struct.unpack_from("<I", b, r[r[0x3E1C1B8] + 8 * t])[0] == typ
    fields = ["Type\tField\tOffsetHex"]
    for i in [228, 229, 14588, 14595, 14720, 14802, 15023, 17977] + [
        i for i in range(14312, 15398) if a["types"][i]["name"] == "DamageInfo"
    ]:
        names = [f["name"] for f in a["fields"] if f["declaring_type"] == i]
        pos = r[r[0x3E1C1D8] + 8 * i]
        for name, offset in zip(names, struct.unpack_from("<%di" % len(names), b, pos)):
            if offset >= 0:
                fields.append(f"{a['types'][i]['name']}\t{name}\t0x{offset:x}")
    Path("battle/fields.tsv").write_text("\n".join(fields) + "\n")
    cs = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    lines = ["; Build 47. Selected instructions only. L numbers start at method entry."]
    for name, p, start, end in [
        ("BattleCoreSys::InitBattle", 0x2600DC4, 10, 17),
        ("BattleCoreSys::InitBattle", 0x2600DC4, 74, 111),
        ("FP::.cctor", 0x1C7B6C4, 16, 61),
        ("FP division helper", 0x1C7A24C, 19, 80),
        ("FP::AsLong", 0x1C7B388, 18, 22),
    ]:
        lines.append(f"\n; {name} entry 0x{p:x}")
        for pc, size, op, args in cs.disasm_lite(
            b[p + 4 * start : p + 4 * end], p + 4 * start
        ):
            lines.append(f"L{(pc-p)//4:04}  {op:8} {args}".rstrip())
    for addr in [0xC18EA0, 0xC18A90, 0xC18B30]:
        lines.append(f'; 0x{addr:x} = {struct.unpack_from("<2q",b,addr)}')
    Path("battle/timing.asm").write_text("\n".join(lines) + "\n")


if __name__ == "__main__":
    main()
