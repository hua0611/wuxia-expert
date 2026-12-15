"""Verify the standalone mode index, or regenerate in the full 1.47 study repository."""
from pathlib import Path
from collections import defaultdict
from hashlib import sha256
import argparse
import csv
import io
import json
import struct
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
META = ROOT/'Unity/Reference/Metadata'

def require(ok, label):
    if not ok:
        raise ValueError(label)

def rows(path):
    with path.open(encoding='utf8', newline='') as f:
        return list(csv.DictReader(f,delimiter='\t'))

def table(header, data):
    s=io.StringIO()
    w=csv.writer(s,delimiter='\t',lineterminator='\n')
    w.writerow(header.split())
    w.writerows(data)
    return s.getvalue().encode()

def project(data, keys):
    return table(keys,([r[k] for k in keys.split()] for r in data))

def digest(data):
    return sha256(data).hexdigest()

def enums(cache,fields):
    from metadata_index import META_HASH, enum_i32
    raw=(cache/'meta.dat').read_bytes()
    require(digest(raw)==META_HASH,'metadata version')
    sec={s['name']:s for s in json.loads((cache/'inventory.json').read_text('utf8'))['normalized_result']['sections']}
    v=sec['fieldDefaultValues']
    base=sec['fieldAndParameterDefaultValueData']['offset']
    offsets={i:p for i,_,p in struct.iter_unpack('<iii',raw[v['offset']:v['offset']+v['size']]) if p>=0}
    data=defaultdict(dict)
    for f in fields:
        tid,i=int(f['TypeID']),int(f['FieldID'])
        if tid in (6950,15320,7196,4008,6664) and i in offsets and ' const ' in f['Signature']:
            n=enum_i32(raw,base+offsets[i])
            data[tid][n]=(i,*f['Signature'].split()[-2:])
    return data

# All field names follow the corresponding ResDef type in the same order.
# Fixed arrays: DailyChallengeBooty[4], WorldBossSkill[7], LeaderBootyList[5], HelpBootyList[3].
spec={
    'ClimbTowerConfig':(6683,940,'iiBiiiisisisssBB'),
    'DailyChallengeCfg':(6682,574,'iiiiisDi'),
    'TeamChallengeLevelConfig':(7197,42,'IIBsssssIIiiLHiiiiiiiiiii'),
    'TeamChallengeConstantConfig':(7200,37,'ii'),
    'TeamNightmareWaveAwardConfig':(7203,36,'IBIIII'),
    'SeasonPveBaseConfig':(7067,192,'IIsIiiIIiIBsI'),
    'SeasonPveLevelConfig':(7068,928,'IhIIsII'),
    'WorldBossConfig':(7244,27,'iiiiiiiiiissiiiisssWiYsssisfff'),
    'WorldBossProgressAwardCfg':(7245,170,'iqI'),
    'AreaPvpTimelineConfig':(6639,7,'IIIsIIIII'),
    'AreaPvpStageSessionConfig':(6640,23,'IIIsIII'),
    'AreaPvpMatchConfig':(6644,10,'IIIII'),
    'AreaPvpRewardConfig':(6641,8,'IIII'),
    'AreaPvpRegionOpenConfig':(6638,10,'IIIII'),
}
# W = one triple of strings, Y = seven triples.

def decode(name, raw, fields):
    tid,expected,fmt=spec[name]
    magic,size,version,count,_=struct.unpack_from('>5I',raw)
    require(magic==11759 and size==len(raw) and version==1 and (not expected or expected==count),name)
    schema=[f['Signature'].split()[-2:] for f in fields if int(f['TypeID'])==tid]
    require(len(schema)==len(fmt),(name,schema,fmt))
    allowed={'s':'string','i':'int','I':'uint','h':'short','B':'byte','q':'long','f':'float',
             'W':'ResDef.WorldBossSkill','Y':'ResDef.WorldBossSkill[]','D':'ResDef.DailyChallengeBooty[]',
             'L':'int[]','H':'int[]'}
    p=20
    def get(t):
        nonlocal p
        if t=='s':
            n=get('I')
            require(0<n<=len(raw)-p and raw[p+n-1]==0,(name,p,n))
            p+=n
            return raw[p-n:p-1].decode()
        val=struct.unpack_from('>'+t,raw,p)[0]
        p+=struct.calcsize('>'+t)
        return val
    data=[]
    for _ in range(count):
        row={}
        for (kind,k),t in zip(schema,fmt):
            require(allowed[t]==kind,(name,k,t,kind))
            if t in 'WY':
                for _ in range(3 if t=='W' else 21):
                    get('s')
            elif t in 'LH':
                for j in range(5 if t=='L' else 3):
                    row[k+'.'+str(j)]=get('i')
            elif t=='D':
                for j in range(4):
                    row[f'Point.{j}']=get('i')
                    row[f'AwardID.{j}']=get('i')
            elif t=='s':
                value=get('s')
                if k in ('LevelName','LevelTitle','SegmentName','ScheduleName'):
                    row[k]=value
            else:
                value=get(t)
                if t!='f':
                    row[k]=value
        data.append(row)
    require(p==len(raw),(name,p,len(raw)))
    return data

def collect(cache,bins):
    sys.path[:0]=[str(ROOT),str(ROOT/'Unity/Tools')]
    from read_tables import parse
    fields=rows(META/'fields.tsv')
    types={r['TypeID']:r['FullName'] for r in rows(META/'types.tsv')}
    enum=enums(cache,fields)
    out={'Enums':table('TypeID FieldID Enum Name Value',
        [[tid,*record,n]for tid,items in sorted(enum.items()) for n,record in sorted(items.items())])}
    selected={521,642,7635,7658,7662,7664,7665,7666,7669,9871,9872,10273,10292}
    out['StateFields']=table('TypeID Type FieldID Signature OffsetHex',
        [[r['TypeID'],types[r['TypeID']],r['FieldID'],r['Signature'],r['OffsetHex']] for r in fields
         if int(r['TypeID']) in selected and 'string ' not in r['Signature'] or int(r['FieldID']) in
         (6171,6172,6174,6178,6515,6530,6532,45725,45726,45728,65575,65591,51207,51210,71645,71646,66554,67575,67576,67577)])
    sources=[]
    def get(name):
        file='gat_'+name.lower()
        raw=(bins/file).read_bytes()
        entries=decode(name,raw,fields) if name in spec else list(parse(name,raw))
        sources.append([file,len(entries),digest(raw)])
        return entries
    chapters=get('ChapterConfig')
    levels=get('LevelBaseConfig')
    head='ChapterID ChapterType Difficult ChapterNum StageCount CanMultiPlayer UnlockLevel PassBootyID IsLocked IsSaoDangNeedFinChapter'
    out['Chapters']=project(chapters,head)
    lookup={r['ChapterID']:r for r in chapters}
    require(len(lookup)==len(chapters),'chapter IDs')
    for r in levels:
        ch=lookup[r['ChapterID']]
        require(ch['Difficult']==r['Difficult'],'difficulty')
        r['ChapterType']=ch['ChapterType']
    head='LevelID ChapterID ChapterType LogicType ChallengeID Stage LevelGroupID TimeLimit StartCostStma ReviveNum WinBootyID FailBootyID SaoDangBootyID FristBootyID RecommendFight IsTeam IsFence'
    out['Levels']=project(levels,head)
    mode_rows=[]
    for n,(i,_,label) in sorted(enum[6950].items()):
        bc=enum[15320].get(n,('','',''))
        require(not bc[0] or bc[2]==label, n)
        ch=[r for r in chapters if r['ChapterType']==n]
        lv=[r for r in levels if r['LogicType']==n]
        mode_rows.append([n,label,i,bc[0],len(ch),len(lv),','.join(map(str,sorted({r['ChapterType'] for r in lv}))),
                          ','.join(map(str,sorted({r['ChallengeID'] for r in lv if r['ChallengeID']})))])
    out['Modes']=table('LogicType Name ResourceField BattleField Chapters Levels ParentChapterTypes LevelChallengeIDs',mode_rows)
    challenge=rows(ROOT/'DailyActivity-1.47/Activity/ChallengeActivityCfg.tsv')
    out['ChallengeEntries']=project(challenge,' '.join(challenge[0]))
    values={}
    for name in spec:
        data=values[name]=get(name)
        out[name]=project(data,' '.join(data[0]))
    # Keep static award group references separate from actual grants and preview fields.
    sys.path.insert(0,str(ROOT/'DailyActivity-1.47'))
    from Missions.extract import parse as read_resource
    def resource(name):
        file='gat_'+name.lower()
        raw=(bins/file).read_bytes()
        data=list(read_resource(name,raw))
        sources.append([file,len(data),digest(raw)])
        return data
    goods={g['ItemID']:g['Name'] for g in resource('GoodsConfig')}
    units={u['ItemId']:u for u in resource('CurrencyTypeConfig')}
    out['Costs']=table('ItemID Name CurrencyType',[[i,goods[i],units.get(i,{}).get('CurrencyType','')]
                                                  for i in (11002,11004,99001,99074)])
    linked=defaultdict(set)
    for name,data in values.items():
        for r in data:
            for k,v in r.items():
                if ('Booty' in k or 'AwardID' in k) and v>0:
                    linked[v].add(name+'.'+k)
    out['RewardLinks']=table('BootyID Sources',[[i,','.join(sorted(v))] for i,v in sorted(linked.items())])
    rewards=[]
    for record in resource('BootyConfig'):
        if record['BootyID'] not in linked:
            continue
        item=record['ItemID']
        kind=record['ItemType']
        record['ItemTypeName']=enum[6664].get(kind,('','',''))[2]
        # A number alone is not proof that the item is a GoodsConfig entry.
        record['Name']=goods.get(item,'') if kind==1 or units.get(item,{}).get('BootyType')==kind else ''
        rewards.append(record)
    require(set(linked)=={r['BootyID'] for r in rewards},'BootyConfig missing')
    out['RewardRows']=project(rewards,' '.join(rewards[0]))
    # Only compare typed links. Missing auxiliary rows do not imply inaccessible stages.
    checks={4:('ClimbTowerConfig','LevelID'),5:('TeamChallengeLevelConfig','LevelID'),
            6:('DailyChallengeCfg','ChallengeID'),18:('TeamChallengeLevelConfig','LevelID')}
    for logic in (2,8,11,13,20):
        checks[logic]=('WorldBossConfig','LevelID')
    gaps=[]
    for logic,(name,k) in checks.items():
        known={r[k] for r in values[name]}
        for lvl in levels:
            if lvl['LogicType']==logic and lvl['LevelID'] not in known:
                gaps.append([logic,lvl['LevelID'],name+'.'+k])
    entry_ids={int(r['ChallengeID']) for r in challenge}
    gaps.extend([[3,r['LevelID'],'ChallengeActivityCfg.ChallengeID'] for r in levels
                 if r['LogicType']==3 and r['ChallengeID'] not in entry_ids])
    out['Unmatched']=table('LogicType LevelID ComparedWith',sorted(gaps))
    out['Sources']=table('Bin Rows SHA256',sources)
    return out

def verify():
    for row in rows(HERE/'hashes.tsv'):
        require(digest((HERE/row['File']).read_bytes())==row['SHA256'],row['File'])
    def read(name):
        return rows(HERE/(name+'.tsv'))
    coverage=read('Coverage')
    methods=set((HERE/'methods.txt').read_text().split())
    require(methods=={v for r in coverage for v in r['Methods'].split(',')},'method IDs')
    lv=read('Levels')
    ch={r['ChapterID']:r['ChapterType'] for r in read('Chapters')}
    require(len(ch)==503 and len({r['LevelID'] for r in lv})==len(lv)==6617,'counts')
    require(all(ch[r['ChapterID']]==r['ChapterType'] for r in lv),'chapter linkage')
    require({int(r['LogicType'])for r in lv}==set(range(1,30))=={int(r['LogicType'])for r in coverage[1:]},'coverage')
    require({(r['ChapterType'],r['LogicType']) for r in lv if r['ChapterType']!=r['LogicType']}=={('27','28')},'fixed linkage')
    require(len(read('RewardRows'))==11210 and len(read('RewardLinks'))==2643,'static reward rows')
    require({r['BootyID'] for r in read('RewardRows')}=={r['BootyID'] for r in read('RewardLinks')},'reward groups')
    require(len([r for r in read('Unmatched') if r['LogicType']=='4'])==60, 'unmapped tower levels')
    require({r['ChallengeID']for r in read('DailyChallengeCfg')}=={r['LevelID']for r in lv if r['LogicType']=='6'},'daily stages')
    require({tuple(r[f'Point.{i}']for i in range(4))for r in read('DailyChallengeCfg')}=={('2500','5000','7500','10000')},'daily thresholds')
    for name,(_,n,_) in spec.items():
        if n:
            require(len(read(name))==n,name)
    print(f'Modes: 503 chapters, 6617 levels, 29 logic values and {len(methods)} methods verified.')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--cache',type=Path)
    p.add_argument('--bins',type=Path)
    p.add_argument('--write',action='store_true')
    a=p.parse_args()
    if a.cache or a.bins or a.write:
        require(a.cache and a.bins,'Supply --cache and --bins together')
        data=collect(a.cache,a.bins)
        data['hashes']=table('File SHA256',[[k+'.tsv',digest(v)] for k,v in sorted(data.items())])
        for k,v in data.items():
            path=HERE/(k+'.tsv')
            if a.write:
                path.write_bytes(v)
            else:
                require(path.read_bytes()==v,k)
    verify()
