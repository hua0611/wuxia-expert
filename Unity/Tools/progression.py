"""Extract numeric 1.47 progression records using the matching ResDef field declarations.

No network, asset execution, raw strings or platform-specific service data.
Without --init, check the published projection using Python's standard library.
"""
from argparse import ArgumentParser
from collections import Counter, defaultdict
from decimal import Decimal
import csv
import hashlib
import json
import math
from pathlib import Path
import re
import struct
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
META = ROOT / "Reference/Metadata"
OUT = ROOT / "Reference/Client/Progression"
INIT_HASH = "07290b4b85845315b3d8aefae51b28fa36b5ac513be3dcd39a16b7c984db33c4"
TABLES = """
BootyPoolConfig ChouKaPreviewRewardConfig ChouKaAccumulativeAwardConfig
ChouKaSelectEnsureIDConfig FaBaoNewProbabilityShowConfig BootyConfig
MissionConfig AchieveBaseConfig MissionActiveDangWeiConfig WeeklyMissionActiveAwardConfig
RewardMissionConfig TeamChallengeAchievemenConfig TeamChallengeAchievemenTaskConfig
GoodsConfig GetGoodsWayConfig CurrencyTypeConfig CurrencyRecoverConfig PlayerExpConfig
LevelUpConsumedConfig HeroDecomposeConfig HeroStarRollbackConfig StarQualityConfig
EquipBaseConfig EquipExtraAttrConfig EquipPosLevelConfig EquipPosCuiLianConfig
EquipDecomposeConfig EquipDecomposeFilterConfig EquipGrowConfig EquipConstConfig EquipRedConfig
WarSoulEquipBaseConfig WarSoulEquipLevelConfig WarSoulEquipAttrPoolConfig
WarSoulEquipMainAttrConfig WarSoulEquipSlaveAttrConfig WarSoulEquipSuitConfig
GuildRankConfig GuildParamConfig GuildLevelConfig GuildTaskConfig GuildWeeklyActiveTaskConfig
GuildActiveTaskDangWeiConfig GuildSkillConfig GuildActivityConfig GuildDonateConfig
GuildImpeachConfig GuildWarOpenConfig GuildWarStageConfig GuildWarParamConfig
GuildWarRankConfig GuildWarRankBootyConfig GuildBossScoreRuleConfig GuildConvoyAttrConfig
RankConfig RankAwardTabCfg RankAwardCfg SeasonRankBootyConfig SlgGuildRankConfig SlgPlayerRankConfig
SlgBossGuildRankAwardCfg SlgBossPlayerRankAwardCfg LevelBoxConfig
LadderPriceConfig ShopTypeConfig ShopGoldConfig ShopItemConfig AreaPvpGuessShopConfig
TeamXiayiShopConfig FishShopConfig PackageConfig PackageUpgradeConfig
""".split()

# Lengths from the corresponding 1.47 constructors, in declaration order.
# --check-arrays re-reads constructor instructions from the matched local build.
LENGTHS = dict(
    BootyPoolConfig=(3, 2), ChouKaPreviewRewardConfig=(3,), ChouKaSelectEnsureIDConfig=(16,),
    BootyConfig=(3,), ResBehaviorRule=(3,), AchieveBaseConfig=(3,), RewardMissionConfig=(4, 5),
    GoodsConfig=(4,), ItemFuncData=(3,), GetGoodsWayConfig=(3,), PlayerExpConfig=(2, 2, 2),
    LevelUpConsumedConfig=(2,), HeroStarRollbackConfig=(13,), StarQualityConfig=(2, 6),
    EquipPosLevelConfig=(2,), EquipPosCuiLianConfig=(2,), EquipDecomposeConfig=(2,),
    EquipGrowConfig=(3,), EquipConstConfig=(3,), WarSoulEquipMainAttrConfig=(4,),
    WarSoulEquipSlaveAttrConfig=(4,), WarSoulEquipSuitConfig=(3,), GuildRankConfig=(11,),
    GuildLevelConfig=(2,), GuildSkillConfig=(2, 4), GuildWarStageConfig=(9,),
    GuildConvoyAttrConfig=(3,), RankConfig=(3,), SeasonRankBootyConfig=(3,), ShopTypeConfig=(2,),
    ShopGoldConfig=(2,), PackageConfig=(6,), PackageUpgradeConfig=(8,),
)
FORMATS = {"byte":"B", "short":"h", "ushort":"H", "int":"i", "uint":"I",
           "long":"q", "ulong":"Q", "float":"f", "string":"s"}


def require(ok, note):
    if not ok:
        raise ValueError(note)


def digest(path):
    h = hashlib.sha256()
    with path.open("rb") as f:
        for part in iter(lambda: f.read(1024 * 1024), b""):
            h.update(part)
    return h.hexdigest()


def records(path):
    with path.open(encoding="utf8", newline="") as f:
        yield from csv.DictReader(f, delimiter="\t")


def declarations():
    ids = {row["TypeID"]:row["FullName"][7:] for row in records(META / "types.tsv")
           if row["Assembly"] == "GameProto.dll" and row["FullName"].startswith("ResDef.")}
    fields = defaultdict(list)
    for row in records(META / "fields.tsv"):
        if row["TypeID"] in ids:
            fields[ids[row["TypeID"]]].append(row["Signature"])
    ctor_ids = {ids[row["TypeID"]]:int(row["MethodID"])
                for row in records(META / "methods.tsv")
                if row["TypeID"] in ids and row["Signature"] == "public void .ctor()"}
    return {v:int(k) for k, v in ids.items()}, fields, ctor_ids


def layout(name, fields, prefix=""):
    lengths = iter(LENGTHS.get(name, ()))
    for signature in fields[name]:
        access, t, label = signature.split()
        require(access=="public" and re.fullmatch(r'\w+',label), name)
        array = t.endswith("[]")
        count = next(lengths) if array else 1
        primitive = t.removesuffix("[]").removeprefix("ResDef.")
        for i in range(count):
            key = prefix + label + (f".{i}" if array else "")
            if primitive in FORMATS:
                yield key, FORMATS[primitive]
            else:
                require(primitive in fields, f"Unknown {name}.{key} {primitive}")
                yield from layout(primitive, fields, key+".")
    require(next(lengths, None) is None, name + " array declarations")


def columns(name, schema):
    names = [key for key, fmt in schema if fmt != "s"]
    if name in ("ChouKaPreviewRewardConfig", "FaBaoNewProbabilityShowConfig"):
        names += ["DisplayPercent", "IncludesPity"]
    return names


RATES = ["BootyPoolID","CardGroupID","DisplayPercent","IncludesPity","Scope"]
RULES = ["BootyPoolID","BatchSize","MinSuperior","RewardCategory","ResetOn","NextGuarantee"]


def rule_codes(text):
    # Positive evidence only. A zero means the pattern was not found.
    text = "".join(text.split()).replace("重設", "重置")
    match = re.search(r"每招募([0-9]+)次[^。]*?其中必有([0-9]+)位優品以上(俠客|秘笈)", text)
    batch = [int(match[1]),int(match[2]),1 if match[3]=="俠客" else 2] if match else [0,0,0]
    reset = 0
    if "重置保底次數" in text:
        found = re.search(r"獲得([一-鿿]{1,8})時會重置保底次數", text)
        require(found is not None, "Unknown reset wording")
        reset = {"大獎":1,"極品俠客":2,"絕品俠客":3,"宗師俠客":5}.get(found[1],4)
    assurance = 0
    if "下次" in text:
        if "非UP角色" in text:
            assurance = 1
        elif "非限定俠客" in text:
            assurance = 2
        elif "下次保底必定獲得" in text:
            assurance = 3
        elif "非宗師俠客" in text:
            assurance = 4
    require(reset != 4 or assurance == 3, "Unknown pool type")
    return batch+[reset,assurance]


def parse(name, raw, schema, projections):
    magic, size, version, count, stamp = struct.unpack_from(">5I", raw)
    require(magic == 11759 and size == len(raw) and count <= 100000, name+" header")
    p = 20
    for _ in range(count):
        row = []
        percent = None
        rules = []
        for key, fmt in schema:
            if fmt == "s":
                length = struct.unpack_from(">I", raw, p)[0]
                p += 4
                require(0 < length <= size-p and raw[p+length-1] == 0, name+" string")
                if name == "BootyPoolConfig" and key in ("RuleDesc", "ProbabilityDesc"):
                    rules.append(raw[p:p+length-1].decode("utf8"))
                if (name, key) in (("ChouKaPreviewRewardConfig","Desc"),
                                    ("FaBaoNewProbabilityShowConfig","ProbabilityName")):
                    text = raw[p:p+length-1].decode("utf8")
                    numbers = re.findall(r"([0-9]+(?:\.[0-9]+)?)\s*[%％]", text)
                    require(len(numbers) <= 1, name+" multiple percentages")
                    percent = [numbers[0] if numbers else "-", int("含保底" in text)]
                    if name == "ChouKaPreviewRewardConfig":
                        scope = 2 if "占極品/絕品" in text else 1 if "占極品" in text else 0
                        require(scope or "綜合概率" in text, "Unexpected probability scope")
                        projections["PoolRates"].append([row[1],row[0],*percent,scope])
                p += length
            else:
                value = struct.unpack_from(">"+fmt, raw, p)[0]
                p += struct.calcsize(">"+fmt)
                if fmt == "f":
                    require(math.isfinite(value), name+" invalid float")
                    value = format(value,".9g")
                row.append(value)
        if rules:
            projections["PoolRules"].append([row[0], *rule_codes(" ".join(rules))])
        yield row + (percent or [])
    require(p == size, name+" unread bytes")


def extract(init, out, types, fields, ctors):
    import UnityPy
    require(digest(init) == INIT_HASH, "Wrong resource split")
    out.mkdir(parents=True, exist_ok=True)
    index = {}
    projections = defaultdict(list)
    with ZipFile(init) as archive:
        for name in TABLES:
            path = "assets/ab/assets_resources_config_resbin_gat_"+name.lower()+".bytes.ab"
            env = UnityPy.load(archive.read(path))
            assets = [o for o in env.objects if o.type.name == "TextAsset"]
            require(len(assets) == 1, name+" TextAsset count")
            raw = assets[0].read().m_Script.encode("utf8","surrogateescape")
            schema = list(layout(name, fields))
            header = columns(name, schema)
            require(header and len(set(header)) == len(header), name+" columns")
            target = out / (name+".tsv")
            with target.open("w", encoding="utf8", newline="") as f:
                w = csv.writer(f, delimiter="\t", lineterminator="\n")
                w.writerow(header)
                rows = 0
                for row in parse(name, raw, schema, projections):
                    require(len(row) == len(header), name+" row width")
                    w.writerow(row)
                    rows += 1
            index[name] = dict(type=types[name], constructor=ctors[name], rows=rows, columns=len(header),
                               bytes=len(raw), version=struct.unpack_from(">I",raw,8)[0],
                               omittedStrings=[k for k,t in schema if t=="s"],
                               sha256=digest(target))
            print(name,rows,flush=True)
    summary = {}
    for name, header in (("PoolRates",RATES),("PoolRules",RULES)):
        target = out / (name+".tsv")
        with target.open("w",encoding="utf8",newline="") as f:
            writer = csv.writer(f,delimiter="\t",lineterminator="\n")
            writer.writerow(header)
            writer.writerows(projections[name])
        summary[name] = dict(rows=len(projections[name]),sha256=digest(target))
    arrays = {name:dict(constructor=ctors[name], lengths=list(lengths)) for name,lengths in LENGTHS.items()}
    (out / "index.json").write_text(json.dumps({"arrays":arrays, "tables":index, "derived":summary},
                                                indent=2, sort_keys=True)+"\n",encoding="utf8")


def main():
    p = ArgumentParser(description=__doc__)
    p.add_argument("--init", type=Path, help="Rebuild from the matching local init.apk")
    p.add_argument("--out", type=Path, default=OUT)
    p.add_argument("--verify-only", action="store_true")
    p.add_argument("--check-arrays", type=Path, help="Optional matching 1.47 REA cache folder")
    args = p.parse_args()
    types, fields, ctors = declarations()
    if args.init:
        require(not args.verify_only, "Choose either --init or --verify-only")
        extract(args.init,args.out,types,fields,ctors)
    if args.check_arrays:
        check_arrays(args.check_arrays,ctors)
    verify(args.out,types,fields,ctors)


def check_arrays(cache, ctors):
    """Cross-check fixed array widths against matching constructors, no target code execution."""
    from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
    from metadata_index import META_HASH, ARM_HASH
    require(digest(cache/"meta.dat")==META_HASH, "Metadata digest")
    meta = (cache/"meta.dat").read_bytes()
    a = json.loads((cache/"inventory.json").read_text(encoding="utf8"))["normalized_result"]
    require(a["artifact"]["sha256"] == META_HASH,"Inventory digest")
    with ZipFile(cache/"arm64.apk") as apk:
        arm = apk.read("lib/arm64-v8a/libil2cpp.so")
    require(hashlib.sha256(arm).hexdigest() == ARM_HASH, "ARM64 digest")
    rel = {p:v for p,t,v in struct.iter_unpack("<QQQ",arm[0x349D0:0x349D0+0xB32AE8]) if t==1027}
    [module] = [p for p,v in rel.items() if arm.startswith(b"GameProto.dll\0",v) and p+16 in rel]
    table = rel[module+16]
    hdr = 0x100B0CC
    size = struct.unpack_from("<I",arm,hdr+8)[0]*8
    frames = {hdr+k:hdr+v for k,v in struct.iter_unpack("<ii",arm[hdr+12:hdr+12+size])}
    start = next(s["offset"] for s in a["sections"] if s["name"] == "methods")
    dis = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    for name, expected in LENGTHS.items():
        mid = ctors[name]
        method = a["methods"][mid]
        require(method["name"]==".ctor" and a["types"][method["declaring_type"]]["name"]==name,name)
        token = struct.unpack_from("<I",meta,start+36*mid+24)[0]
        require(token>>24==6,name+" token")
        address = rel[table+((token & 0xffffff)-1)*8]
        fde = frames[address]
        delta,n = struct.unpack_from("<iI",arm,fde+8)
        require(fde+8+delta==address and 0<n<=65536,name+" frame")
        lengths = tuple(int(v.split("#")[1],0) for _,_,k,v in dis.disasm_lite(arm[address:address+n],address)
                        if k=="mov" and v.startswith(("w1, #","x1, #")))
        require(lengths==expected,(name,lengths,expected))
    print("Checked constructor lengths for",len(LENGTHS),"types")


def verify(out, types, fields, ctors):
    # Normalize only CRLF for Windows checkouts. Verify every source column and matched export.
    def checked(path, expected):
        data = path.read_bytes().replace(b"\r\n", b"\n")
        require(hashlib.sha256(data).hexdigest()==expected, "Digest mismatch "+path.name)
        return data
    index = json.loads(checked(out/"index.json",
                       "90ea00a328e7221fef2615b6608a76a50ebf2a5886e1564ed4139f97c552b329"))
    require(set(index["tables"]) == set(TABLES), "Table set")
    require(index["arrays"] == {k:dict(constructor=ctors[k], lengths=list(v))
                                  for k,v in LENGTHS.items()}, "Constructor references")
    total = 0
    for name, desc in {**index["tables"], **index["derived"]}.items():
        raw = checked(out/(name+".tsv"),desc["sha256"])
        rows = raw.decode("ascii").splitlines()
        if name in TABLES:
            schema = list(layout(name,fields))
            header = columns(name,schema)
            require(types[name]==desc["type"] and ctors[name]==desc["constructor"],name)
            require([k for k,t in schema if t=="s"]==desc["omittedStrings"],name)
            total += desc["rows"]
        else:
            header = RATES if name=="PoolRates" else RULES
        require(rows[0].split("\t")==header and len(rows)==desc["rows"]+1,name)
        require(all(r.count("\t")+1==len(header) for r in rows[1:]), name+" width")
    def read(name):
        return list(records(out/(name+".tsv")))
    pools = {r["BootyPoolID"]:r for r in read("BootyPoolConfig")}
    require(len(pools)==61 and Counter(r["EnsureCnt"] for r in pools.values())=={"100":33,"0":28},"pools")
    require({r["BootyPoolID"] for r in read("PoolRules")}==pools.keys(),"rules")
    sums = defaultdict(Decimal)
    for r,s in zip(read("PoolRates"), read("ChouKaPreviewRewardConfig"), strict=True):
        pid = r["BootyPoolID"]
        require(pid==s["CardPoolID"] and pid in pools and r["CardGroupID"]==s["CardGroupID"],pid)
        require(r["DisplayPercent"]==s["DisplayPercent"] and r["IncludesPity"]==s["IncludesPity"],pid)
        if r["Scope"]=="0":
            sums[pid] += Decimal(r["DisplayPercent"])
    require(len(sums)==54 and set(sums.values())=={100},"displayed percentages")
    require(all(r["DrawCardPoolID"] in pools for r in read("ChouKaAccumulativeAwardConfig")),"accumulation")
    rewards = {r["BootyID"] for r in records(out/"BootyConfig.tsv")}
    missions = read("MissionConfig")
    require(len(rewards)==26792 and sum(r["RewardID"]=="0" for r in missions)==10,"reward counts")
    require(all(r["RewardID"]=="0" or r["RewardID"] in rewards for r in missions),"mission links")
    for table,key in (("ChouKaAccumulativeAwardConfig","AccumulativeBootyID"),
                      ("GuildTaskConfig","BootyID"),("RankAwardCfg","AwardID")):
        require(all(r[key] in rewards for r in read(table)),table+" rewards")
    require(all(r["BootyIDList.0"] in rewards for r in read("AchieveBaseConfig")),"achievement links")
    print(f"Verified {len(TABLES)} progression tables, {total} rows, {len(rewards)} reward IDs, "
          f"{len(pools)} pools, {len(sums)} preview distributions")


if __name__ == "__main__":
    main()
