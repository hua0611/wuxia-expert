"""Rebuild the farm and fish reference joins from the 1.47 single-table bins."""
import csv,sys,struct,hashlib,argparse
from pathlib import Path
from collections import defaultdict,Counter
HERE=Path(__file__).resolve().parent
ATLAS=HERE.parents[2]/"SystemAtlas-1.47"
def read(path):
    with path.open(encoding="utf8",newline="") as f:
        return list(csv.DictReader(f,delimiter="\t"))
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def write(path,rows):
    with path.open("w",encoding="utf8",newline="") as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]),delimiter="\t",lineterminator="\n")
        w.writeheader(); w.writerows(rows)
def require(x,msg):
    if not x:raise ValueError(msg)
def build(raw,out):
    sys.path.insert(0,str(ATLAS/"Tools"))
    from tables import decode
    catalog={x["Resource"]:x for x in read(ATLAS/"Tables/catalog.tsv")}
    schemas=defaultdict(list)
    for r in read(ATLAS/"Tables/columns.tsv"):
        schemas[r["Schema"]].append((r["Field"],r["Storage"]))
    src=[]
    def get(name):
        key="gat_"+name+"config"; r=catalog[key]; p=raw/key
        require(digest(p)==r["SourceSHA256"],key)
        cols=schemas[r["Schema"]]
        fields=[k for k,t in cols]
        rows=[dict(zip(fields,d)) for d in decode(p.read_bytes(),cols)]
        require(len(rows)==int(r["Rows"]),key)
        src.append(dict(Bin=key,Rows=len(rows),SHA256=digest(p)))
        return rows
    out.mkdir(exist_ok=True,parents=True)
    def emit(name,records):write(out/(name+".tsv"),records)
    fish=get("homefishbase"); pools=get("homefishpool"); grounds=get("homefishground")
    tasks=get("homefishtaskgroup"); taskrefs={r["TaskID"]:r for r in get("homefishtask")}
    emit("TaskGoals",[{k:x[k] for k in ("TaskID","TaskName","TaskDesc","Behavior.ID","Behavior.Type","Behavior.Param.0","Behavior.Param.1","Behavior.Param.2","Program")} for x in taskrefs.values() if x["TaskID"]>=110000])
    unlock=get("homefishunlock"); events=get("homefishgroundevent"); baits=get("homefishbait")
    groups=defaultdict(list)
    for r in fish:groups[r["GroupID"]].append(r)
    require(all(len({r["FishType"] for r in v})==1 for v in groups.values()),"mixed type")
    groundByUnlock={r["UnlockID"]:r for r in grounds if r["UnlockID"]}
    fields="UnlockID SubUnlockID Behavior.ID Behavior.Type Behavior.Param.0 Behavior.Param.1 Behavior.Param.2".split()
    require([[x[k] for k in fields] for x in unlock]==[list(x.values()) for x in events],"event mismatch")
    emit("Unlock",[dict(Ground=groundByUnlock[x["UnlockID"]]["ID"],**{k:x[k] for k in fields},Text=x["Desc"]) for x in unlock])
    paths=[]; baitrows=[]
    for g in grounds:
        require(g["ID"]==g["FishPoolID"],"pool mismatch")
        types=set()
        for p in pools:
            if p["FishPoolID"]!=g["FishPoolID"]: continue
            for f in groups[p["GroupID"]]:
                types.add(f["FishType"])
                paths.append(dict(Ground=g["ID"],PoolWeight=p["Weight"],**{k:f[k] for k in
                    "GroupID FishID FishType Name LenLv Quality Weight FishScore MinLen MaxLen FisherExp EscapeRate Money.CurrencyType Money.CurrencyCnt".split()}))
        for b in baits:
            baitrows.append(dict(Ground=g["ID"],GroundName=g["Name"],Hidden=g["IsHide"],Bait=b["BaitID"],BaitName=b["BaitName"],Type=b["FishType"],PoolTypes="|".join(map(str,sorted(types))),Match=int(b["FishType"]==0 or b["FishType"] in types)))
    emit("PoolFish",paths);emit("BaitChecks",baitrows)
    prizes=defaultdict(list)
    for x in get("booty"):prizes[x["BootyID"]].append(x)
    goods={r["ItemID"]:r for r in get("goods")}
    bs=[]; links=[]
    for t in tasks:
        reward,=prizes[t["BootyID"]]
        item=goods[reward["ItemID"]]
        require(item["Func.FuncValue"]==2,"box")
        box=item["Func.ArrFuncParam.0"]
        links.append(dict(Ground=t["GroundID"],TaskGroup=t["TaskGroupID"],Tasks="|".join(str(taskrefs[t["TaskIDList."+str(i)]]["TaskID"]) for i in range(4)),TaskWeight=t["Weight"],BootyID=t["BootyID"],BoxID=item["ItemID"],BoxName=item["Name"],Count=reward["ItemCnt"],BoxBootyID=box))
    for b in sorted({r["BoxBootyID"] for r in links}):
        for x in prizes[b]:
            require(x["ItemType"]==79 and x["ItemID"] in groups,"fish reward")
            f=groups[x["ItemID"]][0]
            bs.append(dict(BoxBootyID=b,BootyType=x["BootyType"],AwardCnt=x["AwardCnt"],RandParam=x["RandParam"],ItemType=x["ItemType"],GroupID=x["ItemID"],FishName=f["Name"],ItemCnt=x["ItemCnt"]))
    emit("Tasks",links);emit("Baskets",bs)
    shop=[]
    for table in ["farmshop","fishshop","farmrandomaward"]:
        for r in get(table):
            if table=="farmrandomaward":
                key=r["AwardID"]
                v=dict(Table=table,RowID=r["RandomID"],Category=r["FarmAttrType"],Level=r["FarmAttrLevel"],Weight=r["Weight"],PriceType="",Price="")
            else:
                farm=table=="farmshop"
                key=r["BootyList.AwardItem.0.AwardItemType" if farm else "BootyID"]
                v=dict(Table=table,RowID=r["GoodsID"],Category=r["GoodsName"],Level=r["FarmLevelRequire" if farm else "FishLevelRequire"],Weight="",PriceType=r["BootyList.AwardItem.0.AwardItemID" if farm else "CostCurrencyType"],Price=r["BootyList.AwardItem.0.AwardItemCnt" if farm else "CostCurrencyCnt"])
            for z in prizes[key] or [{}]:
                shop.append(dict(**v,BootyID=key,ItemType=z.get("ItemType",""),ItemID=z.get("ItemID",""),ItemCnt=z.get("ItemCnt","")))
    emit("Prizes",shop)
    crops=get("farmcrop");seeds=get("farmseed");stages=get("croplifecycle")
    outrows=[]
    for c in crops:
        q=c["CropQuality"]
        durations=[x["CostTime"] for x in sorted(stages,key=lambda x:x["LifeCycleType"]) if x["CropQuality"]==q]
        require(len(durations)==4,"stage count")
        for seed in seeds:
            if seed["CropQuality"]==q:
                outrows.append(dict(SeedID=seed["SeedID"],SeedCurrency=seed["SeedCurrencyType"],SeedWeight=seed["Weight"],Quality=q,CropID=c["CropID"],Crop=c["CropName"],Weight=c["Weight"],Harvest=c["HarvestCnt"],Currency=c["HarvestCurrencyType"],Experience=c["AddExp"],Seconds="|".join(map(str,durations)),Total=sum(durations)))
    emit("Growth",outrows)
    emit("Inputs",src)
    def array(name,a):
        return "        internal static readonly int[,] "+name+" = {\n"+",\n".join("            { "+", ".join(map(str,row))+" }" for row in a)+"\n        };\n"
    code="// Generated from the verified GAT table rows by Home/extract.py.\nnamespace SixFlows.Home\n{\n    internal static class Catalog\n    {\n"
    code+=array("Stages",[[s["CropQuality"],s["LifeCycleType"],s["CostTime"]] for s in stages])
    code+=array("Crops",[[c["CropID"],c["CropQuality"]] for c in crops])
    code+=array("Bait",[[x["Ground"],x["Bait"],x["Match"]] for x in baitrows])
    code+=array("Fish",[[x["FishID"],x["GroupID"],x["FishType"]] for x in fish])
    code+=array("Goals",[[x["TaskID"],x["Program"]] for x in taskrefs.values() if x["TaskID"]>=110000])
    code+=array("Tasks",[[x["Ground"],x["TaskGroup"],*x["Tasks"].split("|"),x["BoxID"],x["Count"]] for x in links])
    (out/"Catalog.cs").write_text(code+"    }\n}\n",encoding="utf8")
    emit("Checksums",[dict(File=p.name,SHA256=digest(p)) for p in sorted(out.iterdir()) if p.name in ("TaskGoals.tsv","Growth.tsv","Inputs.tsv","PoolFish.tsv","BaitChecks.tsv","Unlock.tsv","Baskets.tsv","Tasks.tsv","Prizes.tsv","Catalog.cs")])
def verify(d):
    cs=d/"Catalog.cs" if (d/"Catalog.cs").is_file() else HERE.parents[1]/"Assets/Study/Home/Catalog.cs"
    files=read(d/"Checksums.tsv")
    require(len(files)==10,"manifest")
    for x in files:require(digest(cs if x["File"]=="Catalog.cs" else d/x["File"])==x["SHA256"],x["File"])
    match=read(d/"BaitChecks.tsv");paths=read(d/"PoolFish.tsv")
    for x in match:
        types={p["FishType"] for p in paths if p["Ground"]==x["Ground"]}
        require((x["Match"]=="1")== (x["Type"]=="0" or x["Type"] in types),"bait")
    for x in read(d/"Growth.tsv"):require(int(x["Total"])==sum(map(int,x["Seconds"].split("|"))),"growth")
    boxes=read(d/"Baskets.tsv")
    require({x["BoxBootyID"] for x in boxes}=={x["BoxBootyID"] for x in read(d/"Tasks.tsv")},"baskets")
    print("Home verified",len(paths),"pool-fish links,",len(boxes),"basket items,",sum(x["Match"]=="1" for x in match),"bait matches")
if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--raw",type=Path);p.add_argument("--out",type=Path);a=p.parse_args()
    if a.raw:
        if not a.out:p.error("output directory required")
        build(a.raw,a.out)
    verify(a.out or HERE)
