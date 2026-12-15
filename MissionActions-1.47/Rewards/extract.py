"""Read static 1.47 reward evidence. Only --init requires UnityPy."""
import argparse
import csv
import hashlib
import io
from pathlib import Path
import re
import struct
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parent
PREFIX = "assets/ab/assets_resources_config_resbin_"
SUFFIX = ".bytes.ab"
TARGETS = {i * 100 + n for i in range(311, 316) for n in range(1, 23)}
PATTERN = re.compile(rb"(?=(\x00\x00[\x79-\x7b].))", re.S)
KEEP = {"retrieveconfig", "gat_retrieveconfig", "gat_textconfig", "gat_currencytypeconfig", "gat_goodsconfig",
        "bootyconfig", "gat_bootyconfig", "fp_bootyconfig", "gat_charmwordconfig", "gat_guildtaskconfig"}


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def scan(apk):
    import UnityPy
    hits, saved = [], {}
    with ZipFile(apk) as z:
        files = sorted(f for f in z.namelist() if f.startswith(PREFIX) and f.endswith(SUFFIX))
        require(len(files) == 1326, "configuration count")
        for path in files:
            name = path[len(PREFIX):-len(SUFFIX)]
            obj, = [o for o in UnityPy.load(z.read(path)).objects if o.type.name == "TextAsset"]
            data = obj.read().m_Script.encode("utf8", "surrogateescape")
            found = {int.from_bytes(m[1], "big") for m in PATTERN.finditer(data)} & TARGETS
            if found:
                hits.append((name, len(found), min(found), max(found)))
            if name in KEEP:
                saved[name] = data
    return hits, saved


def values(blob, head, tail):
    size = len(blob)
    magic, length, _, count, _ = struct.unpack_from(">5I", blob)
    require(magic == 11759 and length == size, "header")
    pos = 20
    for _ in range(count):
        *fields, n = struct.unpack_from(head, blob, pos)
        pos += struct.calcsize(head)
        require(0 < n <= size - pos and blob[pos+n-1] == 0, "string length")
        value = blob[pos:pos+n-1].decode()
        pos += n
        extra = struct.unpack_from(tail, blob, pos)
        pos += struct.calcsize(tail)
        yield (*fields, value, *extra)
    require(pos == size, "trailing data")


def projections(hits, data):
    yield "matches", "Table DistinctValues Lowest Highest", hits
    yield "sources", "Table Rows SHA256", [(k, struct.unpack_from(">I",v,12)[0],hashlib.sha256(v).hexdigest()) for k,v in sorted(data.items())]
    retrieve = []
    for k in ("retrieveconfig", "gat_retrieveconfig"):
        for row in values(data[k], ">IBIII", ">BIIfBIIfi"):
            if row[3] in (301, 107):
                retrieve.append((k,*row))
    yield "retrieve", "Table ID ResetType SortID SysOpenID SystemName Type0 MoneyType0 Cost0 Rate0 Type1 MoneyType1 Cost1 Rate1 BootyID", retrieve
    yield "guild", "DangWei TaskID TaskDesc BehaviorID BehaviorType Param0 Param1 Param2 TotalProgress BootyID SystemID JumpPathID", [
        row for row in values(data["gat_guildtaskconfig"], ">III", ">9i") if "每日活躍" in row[2]]
    text = next(r[2] for r in list(values(data["gat_textconfig"], ">IhI", ">")) if r[0] == 21050092)
    require("75%" in text and "未達成" in text and "日常任務" in text, "retrieve rules")
    require("累計14天日常任務活躍達到200".encode() in data["gat_charmwordconfig"], "charm")
    require(struct.pack(">IIII",3,3,99003,0)+struct.pack(">I",10)+"金綠玉".encode() in data["gat_currencytypeconfig"], "currency")
    require(struct.pack(">II",11001,10) + "演武令".encode() + b"\x00" in data["gat_goodsconfig"], "arena item")
    require("四時演武：昨日有免費挑戰次數未使用，找回對應數量的演武令" in text, "arena recovery")
    def subset(k):
        fmt=">IBiHHHBiiiiiB"
        return sorted(r for r in struct.iter_unpack(fmt, data[k][20:]) if r[0] in TARGETS)
    src = subset("gat_bootyconfig")
    summaries = []
    for k in ("bootyconfig", "fp_bootyconfig", "gat_bootyconfig"):
        subset_rows = subset(k)
        for prefix in range(311,316):
            rows = [r for r in subset_rows if r[0]//100==prefix]
            ref = [r for r in src if r[0]//100==prefix]
            summaries.append((k,prefix,len({r[0] for r in rows}),len(rows),int(rows==ref),
                              ",".join(map(str,sorted({r[7] for r in rows})))))
    yield "candidates", "Table Prefix BootyIDs ItemRows AllFieldsMatchGAT ItemIDs", summaries
    yield "arena_retrieve", "BootyID BootyType AwardCnt RandParam MinLevel MaxLevel ItemType ItemID ItemCnt Param0 Param1 Param2 Quality", [
        r for r in struct.iter_unpack(">IBiHHHBiiiiiB", data["gat_bootyconfig"][20:]) if r[0] == 15108]


def read(stem):
    with (ROOT / (stem + ".tsv")).open(encoding="utf8") as f:
        return list(csv.DictReader(f, delimiter="\t"))


def verify():
    m = read("matches")
    require({r["Table"] for r in m if r["DistinctValues"]=="110"} ==
            {"gat_bootyconfig","bootyconfig","fp_bootyconfig"}, "scan results")
    require(len(read("sources")) == len(KEEP), "input count")
    require(len(read("guild")) == 5 and all(r["TotalProgress"] == "200" for r in read("guild")), "guild task")
    g = [r for r in read("retrieve") if r["Table"]=="gat_retrieveconfig" and r["SysOpenID"]=="301"]
    require(len(g)==1 and [g[0][k] for k in ("Rate0","Cost0","Rate1","Cost1","MoneyType1","BootyID")] ==
            ["0.75","0","1.0","50","3","0"], "retrieve")
    require(sum(int(r["ItemRows"]) for r in read("candidates") if r["Table"]=="gat_bootyconfig")==237, "candidates")
    require([r["ItemID"] for r in read("arena_retrieve")] == ["11001"], "arena recovery item")
    require(len(read("candidates")) == 15 and all(r["AllFieldsMatchGAT"]=="1" for r in read("candidates")), "copies")
    print("Reward projections verified. Candidate IDs remain unassigned.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--init",type=Path)
    parser.add_argument("--write",action="store_true")
    args = parser.parse_args()
    if args.init:
        for stem, names, rows in projections(*scan(args.init)):
            buf = io.StringIO()
            w=csv.writer(buf,delimiter="\t",lineterminator="\n")
            w.writerow(names.split())
            w.writerows(rows)
            path = ROOT / (stem + ".tsv")
            if args.write:
                path.write_bytes(buf.getvalue().encode())
            else:
                require(path.read_bytes() == buf.getvalue().encode(), stem)
    verify()
