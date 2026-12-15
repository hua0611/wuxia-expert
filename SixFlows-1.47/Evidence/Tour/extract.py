"""Offline 1.47 Tour joins. Standard library. --raw expects UnityPy TextAsset files."""
from pathlib import Path
import argparse, csv, io, struct, gzip, hashlib, re
from collections import defaultdict, Counter

HERE = Path(__file__).resolve().parent
ATLAS = HERE.parents[2] / 'SystemAtlas-1.47'
SOURCES = ('gat_levelbaseconfig','levelbaseconfig','gat_bootyconfig','bootyconfig',
           'fp_bootyconfig','gat_goodsconfig','gat_herobaseconfig','gat_funcparamconfig')
FMT={'byte':'B','sbyte':'b','int':'i','uint':'I','long':'q','ulong':'Q','short':'h','ushort':'H','float':'f','double':'d','bool':'B','string':'s'}
def require(ok, name):
    if not ok: raise ValueError(name)
def load(f):
    with f.open(encoding='utf8', newline='') as h: return list(csv.DictReader(h,delimiter='\t'))
def sha(b):return hashlib.sha256(b).hexdigest()
def write(out, name, keys, entries):
    h=io.StringIO()
    wr=csv.writer(h,delimiter='\t',lineterminator='\n')
    wr.writerow(keys.split())
    wr.writerows(entries)
    (out/name).write_bytes(h.getvalue().encode('utf8'))

def decode(raw, schema, n):
    # schema from same-build declarations and array constructors. Check all row boundaries.
    magic,size,_,count,_ = struct.unpack_from('>5I',raw)
    require(magic==11759 and size==len(raw) and count==n,'header')
    groups=[struct.Struct('>'+fmt) for fmt in ''.join(FMT[t] for k,t in schema).split('s')]
    pos=20
    for i in range(1,n+1):
        values=[]
        for j,group in enumerate(groups):
            if j:
                length=struct.unpack_from('>I',raw,pos)[0]
                pos+=4
                require(0<length<=size-pos and raw[pos+length-1]==0,'string')
                values.append(raw[pos:pos+length-1].decode('utf8'))
                pos+=length
            values.extend(group.unpack_from(raw,pos))
            pos+=group.size
        yield dict(Row=i,**dict(zip((k for k,t in schema),values)))
    require(pos==size,'length')

def build(raw,out):
    out.mkdir(exist_ok=True,parents=True)
    catalog={r['Resource']:r for r in load(ATLAS/'Tables/catalog.tsv')}
    schemas=defaultdict(list)
    for r in load(ATLAS/'Tables/columns.tsv'):
        schemas[r['Schema']].append((r['Field'],r['Storage']))
    source=[]
    def table(key):
        c=catalog[key]; b=(raw/key).read_bytes()
        require(sha(b)==c['SourceSHA256'] and c['Reading']=='declared',key)
        source.append([key,c['Rows'],sha(b)])
        return decode(b,schemas[c['Schema']],int(c['Rows']))
    levels=list(table('gat_levelbaseconfig'))
    require(levels==list(table('levelbaseconfig')),'level variants')
    keep=[]; slots=[]; groups=set()
    for x in levels:
        saved=[]
        for i in range(5):
            sec,booty=(x[f'TourBooty.{i}.'+k] for k in ('BootyTime','BootyID'))
            require((sec>0)==(booty>0),'time pair')
            if booty:
                require(x['TourCostStma']>0,'cost')
                saved.append([x['LevelID'],i,sec,booty])
                groups.add(booty)
        if x['TourCostStma']:
            keep.append([x[k] for k in 'Row LevelID ChapterID LogicType Difficult TourCostStma TourExp TourHeroExp TourGold'.split()]+[len(saved)])
            slots.extend(saved)
    goods={x['ItemID']:x for x in table('gat_goodsconfig')}
    heroes={x['HeroID']:x['Name'] for x in table('gat_herobaseconfig')}
    more=goods[32112]['Func.ArrFuncParam.0']
    def join(key):
        result=defaultdict(list)
        for row in table(key):
            if row['BootyID'] in groups or row['BootyID']==more:
                row.pop('Row')
                result[row['BootyID']].append(row)
        return result
    rewards=join('gat_bootyconfig')
    require(rewards==join('bootyconfig')==join('fp_bootyconfig'),'reward variants')
    require(all(len(rewards[k])==1 for k in groups),'expected one candidate per group')
    write(out,'Levels.tsv','SourceRow LevelID ChapterID LogicType Difficult Cost TourExp TourHeroExp TourGold SlotCount',keep)
    joined=[]
    for level,slot,time,group in slots:
        r=rewards[group][0]
        require(r['ItemType']==1,group)
        joined.append([level,slot,time,group,r['ItemID'],goods[r['ItemID']]['Name'],r['ItemCnt']])
    write(out,'Slots.tsv','LevelID Slot BootyTime BootyID ItemID Name ItemCnt',joined)
    fields='BootyID BootyType AwardCnt RandParam MinLevel MaxLevel ItemType ItemID ItemCnt ItemParam.0 ItemParam.1 ItemParam.2 BootyQuality'
    write(out,'Groups.tsv',fields+' Name',([r[k] for k in fields.split()]+[goods[r['ItemID']]['Name']] for g in sorted(groups) for r in rewards[g]))
    write(out,'Fragment.tsv','GoodsID UseComposeNeedCnt '+fields+' HeroName',
        ([32112,goods[32112]['UseComposeNeedCnt']]+[r[k] for k in fields.split()]+[heroes[r['ItemID']]] for r in rewards[more]))
    pars={r['FuncID']:r['FuncVal'] for r in table('gat_funcparamconfig')}
    names={int(r['ParamID']):r['ResDef'] for r in load(ATLAS/'Coverage/params.tsv')}
    write(out,'Params.tsv','ParamID Name Value',([i,names[i],int(pars[i])] for i in (110,111,112,232,233,234)))
    write(out,'Inputs.tsv','Bin Rows SHA256',sorted(source))
    require(set(r[0] for r in source)==set(SOURCES),'sources')
    members=load(ATLAS.parent/'Unity/Reference/Metadata/fields.tsv')
    write(out,'Fields.tsv','FieldID TypeID Signature OffsetHex',([r[k] for k in ('FieldID','TypeID','Signature','OffsetHex')] for r in members if int(r['FieldID']) in {2943,7958,7959,7990,19632,51804,51805,51809,51811,51815,65558,65559,65598,65599,65600,65601,65602,80422,80423,80424,80786,80787,80788} or r['TypeID'] in ('1115','10301')))
    # Examine same-register use immediately following a known level getter.
    probes=[]
    methods={r['MethodID']:r for r in load(ATLAS/'Logic/methods.tsv')}
    with gzip.open(ATLAS/'Logic/calls.tsv.gz','rt',encoding='utf8') as h:
        calls=[r for r in csv.DictReader(h,delimiter='\t') if r['Callee']=='2152' and r['Op']=='bl']
    filename=None
    for call in calls:
        m=methods[call['Caller']]
        if m['File']!=filename:
            filename=m['File']
            with gzip.open(ATLAS/'Logic'/filename,'rt',encoding='utf8') as h: lines=h.read().splitlines()
        first=int(m['StartLine'])
        start=int(call['Label'][1:])+1
        regs={'x0'}
        for ins in lines[first+start:first+min(start+80,int(m['Instructions']))]:
            parts=ins.split(None,2)
            op=parts[1]; args=parts[2] if len(parts)>2 else ''
            if not regs or op in ('b','br','ret'):break
            if op in ('bl','blr'):
                regs.intersection_update({'x'+str(k) for k in range(19,30)})
                continue
            match=re.search(r'\[(x\d+), #0x(?:b8|bc|c0|c4|c8)\]',args)
            if match and match[1] in regs and op.startswith('ld'):
                probes.append([m['MethodID'],m['Owner'],m['Method'],call['Label'],parts[0],ins.split(None,1)[1]])
            if op.startswith(('st','cb','tb','b.','cmp','tst')):continue
            operands=args.split(', ')
            alias=op=='mov' and len(operands)==2 and operands[1] in regs
            for reg in operands[:2 if op.startswith('ldp') else 1]:
                regs.discard(reg.replace('w','x'))
            if alias:regs.add(operands[0])
    write(out,'Getter.tsv','MethodID Owner Method GetLevelLabel Label Instruction',probes)
    print('Direct getter calls',len(calls),'nearby offsets',len(probes))
    write(out,'hashes.tsv','Name SHA256',([p.name,sha(p.read_bytes())] for p in sorted(out.glob('*.tsv')) if p.name!='hashes.tsv'))

def check(out):
    for r in load(out/'hashes.tsv'):require(sha((out/r['Name']).read_bytes())==r['SHA256'],r['Name'])
    lv=load(out/'Levels.tsv'); sl=load(out/'Slots.tsv'); groups=load(out/'Groups.tsv')
    idx={x['LevelID']:x for x in lv}; gr={x['BootyID']:x for x in groups}
    require(len(lv)==len(idx)==657 and len(sl)==2770 and len(groups)==len(gr)==520,'counts')
    pairs={(r['LevelID'],r['Slot']) for r in sl}
    require(len(pairs)==len(sl) and set(gr)=={x['BootyID'] for x in sl},'links')
    per=Counter(x['LevelID'] for x in sl)
    require(len(per)==576 and all(per[k]==int(v['SlotCount']) and v['Cost']=='15' for k,v in idx.items()),'level coverage')
    for r in sl:
        require(r['LevelID'] in idx and 0<=int(r['Slot'])<5 and int(r['BootyTime'])>0,'slot')
        require(all(r[k]==gr[r['BootyID']][k] for k in ('Name','ItemID','ItemCnt')),'join')
    require([r['ItemID'] for r in sl if r['LevelID']=='100201']==['32112','32001','32001','21001'],'100201')
    require(len({r['ItemID'] for r in load(out/'Fragment.tsv')})==10,'box')
    require({r['Bin'] for r in load(out/'Inputs.tsv')}==set(SOURCES),'versions')
    print('Tour: 657 levels, 2770 slots, 520 groups, 10 downstream hero candidates verified.')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--raw',type=Path)
    p.add_argument('--out',type=Path,default=HERE)
    a=p.parse_args()
    if a.raw:build(a.raw,a.out)
    check(a.out)
