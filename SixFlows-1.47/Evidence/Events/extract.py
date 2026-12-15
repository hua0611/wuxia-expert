"""Offline scan. Rebuild with --raw private-resbin-dir --out empty-directory."""
import argparse, csv, hashlib, sys
from collections import defaultdict
from pathlib import Path
ROOT=Path(__file__).resolve().parent
ATLAS=ROOT.parents[2]/'SystemAtlas-1.47'

def require(ok, what):
    if not ok: raise ValueError(what)
def sha(file):
    return hashlib.sha256(file.read_bytes()).hexdigest()
def rows(path):
    with path.open(encoding='utf8',newline='') as f: return list(csv.DictReader(f,delimiter='\t'))
def write(path,header,data):
    with path.open('w',encoding='utf8',newline='') as f:
        w=csv.writer(f,delimiter='\t',lineterminator='\n')
        w.writerow(header.split())
        w.writerows(data)

def build(raw,out):
    sys.path.insert(0,str(ATLAS/'Tools'))
    from tables import decode
    out.mkdir(exist_ok=True,parents=True)
    catalog={r['Resource']:r for r in rows(ATLAS/'Tables/catalog.tsv')}
    layouts=defaultdict(list)
    for row in rows(ATLAS/'Tables/columns.tsv'):
        layouts[row['Schema']].append((row['Field'],row['Storage']))
    sources=[]
    def load(name):
        meta=catalog[name]; f=raw/name
        require(sha(f)==meta['SourceSHA256'],name)
        cols=layouts[meta['Schema']]
        names=[k for k,t in cols]
        data=[dict(zip(names,row)) for row in decode(f.read_bytes(),cols)]
        require(len(data)==int(meta['Rows']),name)
        sources.append((name,len(data),meta['Reading'],meta['SourceSHA256']))
        return data
    ids=defaultdict(set)
    def add(value,source):
        if value:ids[value].add(source)
    wu='wuhuatianbao'
    cells=load(wu+'baseconfig')
    write(out/'Cells.tsv','ActID AwardCellID AwardType AwardPoolID Probability MiniAttempts ShowProbability',[x.values() for x in cells])
    cost=load(wu+'consumeconfig')
    write(out/'Cost.tsv','ActID LotteryTimes ConsumeItemID ConsumeItemNum ObtainCurrencyType ObtainCurrencyNum',[x.values() for x in cost])
    hits=[]
    for name,width in [('awardpool',9),('cumulativerewards',1),('gift',1)]:
        for row in load(wu+name+'config'):
            a,b,*v=row.values()
            for j in range(width):
                k=v[2*j]
                if k:
                    hits.append((a,name,b,j,k,v[2*j+1] if len(v)>1 else ''))
                    add(k,'Treasure.'+name)
    write(out/'TreasureLinks.tsv','ActID Table PoolOrThreshold Slot BootyCandidate AdjacentRaw',hits)
    slots=load('gat_convoybonustimeconfig')
    write(out/'Bonus.tsv','TimeSlot StartTime EndTime',[r.values() for r in slots])
    links=[]
    for row in load('gat_convoyrewardconfig'):
        q,_,label,model,_,_,*v=row.values()
        for i,b in enumerate(v[:14]):
            if b: links.append((q,label,i,b));add(b,'Convoy.'+str(q))
    write(out/'ConvoyLinks.tsv','Quality Name Slot BootyCandidate',links)

    for name,key in [('Stages','seasonstageconfig'),('Modules','gat_seasonmoduleconfig'),
                     ('Boss','gat_slgbossconfig'),('BossGuild','gat_slgbossguildrankawardcfg'),
                     ('BossPlayer','gat_slgbossplayerrankawardcfg'),('Parameters','gat_slgparamconfig'),
                     ('Rounds','gat_slgseasonstageconfig'),('Day','gat_slgdaystageconfig'),
                     ('GuildRank','gat_slgguildrankconfig'),('PlayerRank','gat_slgplayerrankconfig'),
                     ('Tasks','gat_slgtaskconfig'),('Active','gat_slgtaskactiveconfig')]:
        data=load(key)
        cols=[k for k in data[0] if k not in ('EnterIcon','Icon','BattleTips','StageDesc')]
        for r in data:
            for k in ('BootyID','ByeBootyID','ShowBootyID'):
                if k in r:add(r[k],name+'.'+k)
        if name=='Stages':
            cols=cols[:6]
            stages={(r['SeasonID'],r['StageID']):r for r in data}
        if name=='Modules':
            data=[r for r in data if r['ModuleID']==4]
            modules={r['SeasonID']:r for r in data}
        if name=='Boss': bosses=data
        write(out/(name+'.tsv'),' '.join(cols),[[r[c] for c in cols] for r in data])
    timeline=[]
    for b in bosses:
        s=b['SeasonID']; m=modules[s]
        op=stages.get((s,m['OpenStage'])); cl=stages.get((s,m['CloseStage']))
        # M2752 also checks both stage limits separately. Unknown dynamic stages stay blank.
        timeline.append((s,b['SlgBossID'],b['BeginTime'],b['EndTime'],m['OpenStage'],m['CloseStage'],
                         op['OpenTime']+b['BeginTime'] if op else '',cl['CloseTime'] if cl else '',
                         cl['CloseTime']+b['EndTime'] if cl else ''))
    write(out/'BossOffsets.tsv','SeasonID SlgBossID BeginTime EndTime OpenStage CloseStage EarliestOffset StageStopOffset AdditionalStopOffset',timeline)
    items={r['ItemID']:r['Name'] for r in load('gat_goodsconfig')}
    booty=load('gat_bootyconfig')
    by=defaultdict(list)
    for b in booty:
        if b['BootyID'] in ids:by[b['BootyID']].append(b)
    write(out/'Rewards.tsv','Source BootyID BootyType AwardCnt RandParam MinLevel MaxLevel ItemType ItemID ItemCnt P0 P1 P2 BootyQuality Name',
        [['|'.join(sorted(ids[k])),*r.values(),items.get(r['ItemID'],'')] for k in sorted(by) for r in by[k]])
    write(out/'Missing.tsv','BootyCandidate Source SameIdInGoods',[[k,'|'.join(sorted(ids[k])),items.get(k,'')]for k in sorted(set(ids)-by.keys())])
    write(out/'Sources.tsv','Resource Rows Layout SHA256',sources)
    # Method-level co-occurrence only. Never infer an AND from this join.
    literals=rows(ATLAS/'Logic/literals.tsv')
    gates=defaultdict(list)
    for r in literals:
        if r['Kind']=='FuncID':gates[r['MethodID']].append(r['Value'])
    act={r['ActivityType']:r['Name'] for r in rows(ATLAS/'Coverage/activities.tsv')}
    write(out/'ActivityChecks.tsv','ActivityType Name MethodID Caller ArgLabel CallLabel CheckedFunctionLiterals',
        [[r['Value'],act.get(r['Value'],''),r['MethodID'],r['Caller'],r['ArgumentLabel'],r['CallLabel'],'|'.join(gates[r['MethodID']])]
         for r in literals if r['Kind']=='ActivityType'])
    write(out/'hashes.tsv','Name SHA256',[(f.name,sha(f)) for f in sorted(out.glob('*.tsv')) if f.name!='hashes.tsv'])

def check(out):
    for x in rows(out/'hashes.tsv'):require(sha(out/x['Name'])==x['SHA256'],x['Name'])
    read=lambda f:rows(out/(f+'.tsv'))
    cost=read('Cost')
    require([int(r['ConsumeItemNum']) for r in cost]==[1,1,1,1,2,2,3,3,5,5,8,8,10,15,15],'price')
    require(all(r['ConsumeItemID']=='80053' and int(r['LotteryTimes'])==j for j,r in enumerate(cost,1)),'item')
    require([int(r['PoolOrThreshold']) for r in read('TreasureLinks') if r['Table']=='cumulativerewards']==[20,50,80,120,180],'threshold')
    require([int(r['FunVal']) for r in read('Parameters') if r['FuncID'] in ['15','16','17']]==[25200,82800,82800],'times')
    require([(int(r['StartTime']),int(r['EndTime'])) for r in read('Bonus')]==[(43200,50400),(64800,72000)],'bonus')
    require(len(read('BossOffsets'))==69 and read('BossOffsets')[0]['EarliestOffset']=='1036801','boss')
    refs={x['BootyID'] for x in read('Rewards')}|{x['BootyCandidate'] for x in read('Missing')}
    require(all(x['BootyCandidate'] in refs for x in read('ConvoyLinks')+read('TreasureLinks')),'booty')
    require(any(x['MethodID']=='41892' and x['ActivityType']=='311' and '936' in x['CheckedFunctionLiterals'] for x in read('ActivityChecks')),'checks')
    print('Events',len(read('Sources')),'sources,',len(read('ActivityChecks')),'checks,',len(refs),'reward IDs,',len(read('Rewards')),'item rows,',len(read('Missing')),'unresolved IDs')
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--raw',type=Path)
    p.add_argument('--out',type=Path,default=ROOT)
    a=p.parse_args()
    if a.raw:build(a.raw,a.out)
    check(a.out)
