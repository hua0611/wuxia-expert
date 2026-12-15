"""1.47 local PVP evidence. Run without options to verify the delivered tables."""
import argparse, csv, hashlib, io, json, struct, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
FILES = {
    'PvpBattlePosConfig': (7020, 'BBi',11),
    'PvpGongFaBattleConfig': (7021,'Bi',6),
    'PvpBattleHeroLevelConfig': (7022,'iiii',5),
    'PvpScoreConfig': (7024,'BBB6i',132)
}

def need(value, msg):
    if not value:
        raise ValueError(msg)

def table(header, data):
    out = io.StringIO()
    w = csv.writer(out,delimiter='\t',lineterminator='\n')
    w.writerow(header.split())
    w.writerows(data)
    return out.getvalue().encode('utf8')

def sha(data):
    return hashlib.sha256(data).hexdigest()

def read(path):
    with path.open(encoding='utf8') as f:
        return list(csv.DictReader(f,delimiter='\t'))

def collect(bins, cache):
    sys.path.insert(0,str(ROOT/'Unity/Tools'))
    sys.path.insert(0,str(ROOT/'DailyActivity-1.47'))
    import flow_index as flow
    from metadata_index import enum_i32, META_HASH
    from Missions.extract import parse
    meta=(cache/'meta.dat').read_bytes()
    need(sha(meta)==META_HASH,'metadata')
    sec={s['name']:s for s in json.loads((cache/'inventory.json').read_text('utf8'))['normalized_result']['sections']}
    v=sec['fieldDefaultValues']
    base=sec['fieldAndParameterDefaultValueData']['offset']
    defaults={i:off for i,t,off in struct.iter_unpack('<iii',meta[v['offset']:v['offset']+v['size']]) if off>=0}
    fields=flow.index('fields.tsv','FieldID')
    types=flow.index('types.tsv','TypeID')
    ids={63506,65481,103244,11564,*range(66040,66043),*range(66044,66069)}
    enums=[[i,*fields[i]['Signature'].split()[-2:],enum_i32(meta,base+defaults[i])] for i in sorted(ids)]
    out={'Enums':table('FieldID Enum Name Value',enums)}
    raw_fields=[]
    for i,f in fields.items():
        tid=int(f['TypeID'])
        if tid in (7024,7662,7569,9748,9755,14505,15161,1031) or i in (45147,101057,101076,101077,71677,71687,71698,81261,81262) or 5871<=i<=5881 or 78780<=i<=78784:
            raw_fields.append([i,tid,types[tid]['FullName'],f['Signature'],f['OffsetHex']])
    out['Fields']=table('FieldID TypeID Type Signature OffsetHex',raw_fields)
    source=[]
    def records(name,fmt,n):
        raw=(bins/name).read_bytes()
        need(struct.unpack_from('>4I',raw)==(11759,len(raw),1,n),name)
        rows=list(struct.iter_unpack('>'+fmt,raw[20:]))
        need(len(rows)==n,name)
        source.append([name,n,fmt,sha(raw)])
        return rows
    for name,(tid,fmt,n) in FILES.items():
        hdr=' '.join(f['Signature'].split()[-1] for f in fields.values() if int(f['TypeID'])==tid)
        rows=records('gat_'+name.lower(),fmt,n)
        need(len(hdr.split())==len(rows[0]),name)
        out[name]=table(hdr,rows)
    param=records('gat_pvpparamconfig','if',75)
    fp=dict(records('fp_pvpparamconfig','iq',75))
    need(all(fp[i]==x*2**32 for i,x in param),'fixed point')
    names={v:n for _,kind,n,v in enums if kind=='ResDef.PVPParamID'}
    out['PvpParamConfig']=table('ParamID Name Value FixedRaw',[[i,names[i%1000],int(x),fp[i]] for i,x in param])
    need(records('fp_pvpgongfabattleconfig','Bi',6)==records('gat_pvpgongfabattleconfig','Bi',6),'schedule')
    out['Sources']=table('Table Rows Format SHA256',sorted(set(map(tuple,source))))
    goods={g['ItemID']:g['Name'] for g in parse('GoodsConfig',(bins/'gat_goodsconfig').read_bytes())}
    reward=[b for b in parse('BootyConfig',(bins/'gat_bootyconfig').read_bytes()) if b['BootyID'] in (54001,73101,10581)]
    out['Items']=table('ItemID Name',[[i,goods[i]] for i in sorted({11001}|{b['ItemID'] for b in reward})])
    out['Rewards']=table('BootyID BootyType AwardCnt RandParam ItemType ItemID ItemCnt',
        [[b[k] for k in 'BootyID BootyType AwardCnt RandParam ItemType ItemID ItemCnt'.split()] for b in reward])
    out['Entry']=table('ChallengeID SysOpenID ChapterType ChallengeName StartTime EndTime FreeChallengeNum BuyMaxNum ShowBootyID',
        [[r[k] for k in 'ChallengeID SysOpenID ChapterType ChallengeName StartTime EndTime FreeChallengeNum BuyMaxNum ShowBootyID'.split()]
         for r in read(ROOT/'DailyActivity-1.47/Activity/ChallengeActivityCfg.tsv') if r['SysOpenID']=='107'])
    flow.MODULES+=('DodFixMinLib.dll',)
    _,lib,fd,rev,addr=flow.read_local(cache)
    methods=flow.index('methods.tsv','MethodID')
    wanted=[97732,97740,97748,102145,102148,102150,102154]
    out['FixedCalls']=table('MethodID Label TargetID Signature',
        [[i,f'L{k:04d}',j,methods[j]['Signature']] for i,k,_,j in flow.direct(lib,fd,rev,addr,wanted)
         if int(methods[j]['TypeID'])==17977])
    return out

def check():
    manifest=read(HERE/'hashes.tsv')
    need(len(manifest)==12,'files')
    for r in manifest:
        need(sha((HERE/r['File']).read_bytes())==r['SHA256'],r['File'])
    v={r['Name']:int(r['Value']) for r in read(HERE/'Enums.tsv')}
    need([v[k] for k in ('FUNC_TYPE_PVP','PVP_BATTLE_TYPE_ORGSVR','CHAPTER_TYPE_PVP','RedPVPChallenge')]==[107,1,7,235],'enums')
    score=read(HERE/'PvpScoreConfig.tsv')
    need(len(score)==132 and len([r for r in score if r['PvpType']=='1'])==44,'scores')
    def preview(delta,played):
        return [int(r['WinGetScore']) for r in score if r['PvpType']=='1' and int(r['Type'])==(1 if delta>0 else 2 if delta<0 else 3)
                and int(r['BattleCntMin'])<=played+1<=int(r['BattleCntMax'])
                and int(r['DiffScoreMin'])<=abs(delta)<=int(r['DiffScoreMax'])]
    need(preview(151,0)==[80,70,10,5] and preview(0,5)[0]==50,'overlapping bands')
    need(len(read(HERE/'FixedCalls.tsv'))==11,'FP calls')
    print('Arena verified 75 parameter pairs, 132 score rows, 11 fixed-point call sites.')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--cache',type=Path)
    p.add_argument('--bins',type=Path)
    p.add_argument('--write',action='store_true')
    a=p.parse_args()
    if a.cache or a.bins or a.write:
        need(a.cache and a.bins,'Both --cache and --bins required')
        data=collect(a.bins,a.cache)
        data['hashes']=table('File SHA256',[[k+'.tsv',sha(v)] for k,v in sorted(data.items())])
        for name,raw in data.items():
            path=HERE/(name+'.tsv')
            if a.write:
                path.write_bytes(raw)
            else:
                need(path.read_bytes()==raw,name)
    check()
