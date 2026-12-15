"""Project 1.47 leisure settings and verify the distributed tables without network access."""
from pathlib import Path
import argparse
import csv
import hashlib
import io
import json
import re
import struct
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
# TypeID -> fields to retain. Other strings, such as resource names, are consumed but not published.
SELECT = {
    6887:'ChallengeID FuncOpenID Name IsHide CorrespondPos',
    6892:'*', 6889:'ProfessionID Level UnLock HeroMaxPlaceNum MaxCultivationTime PreviewBootyID',
    6881:'*', 6885:'*', 6882:'*',
    6762:'*', 6763:'*', 6764:'*', 6765:'*',
    6766:'CropID CropQuality Weight CropName HarvestCnt HarvestCurrencyType BaseIntegralConvert ZhanLinIntegralConvert AddExp ItemID',
    6768:'*', 6769:'*',
    6895:'ID FishPoolID Name UnlockID IsHide', 6896:'*', 6897:'*',
    6898:'Type Lv Star Name Quality CostItemID CostItemCnt Strength BigFishProbability Focus Fisherman Efficiency Luck ReEscapeRate',
    6902:'*', 6903:'*',
    6904:'BaitID BaitName FishType BaitTab BaitQuality BaitSmallFishRate BaitMediumFishRate BaitBigFishRate RareCurrencyRate FreeCostRate LiveRate SizeRate RareRate',
    6905:'*', 6906:'*',
    6696:'HeroID ShowResScale',
    7171:'EquipID EquipName EquipLevel EquipCD SkillID FillType Quality DamageRate ComposeEffectID',
    7172:'LevelID BootyID HeroID LevelName', 7173:'GameID LevelID LevelName', 7174:'*', 7175:'*',
    6984:'MissionID RequiredTime'
}
FMT = {'uint':'I', 'int':'i', 'float':'f', 'short':'h', 'byte':'B', 'ushort':'H'}
ENUMS = {63532,63669,63681,63683,63684,63688,63689,63696,63697,63712,63713,64929,
         *range(66184,66188),66190,*range(80990,80993),*range(80998,81006)}
EXTRA = {3657,5178,22482,5105,5107,5117,5120,5159,5160,5426,5428,5429,40465,43024,43030,73337,73439}
WORDLIST = ('採集','采集','烹飪','烹饪','烹煮','烹調','食材','料理','菜譜','菜谱','廚房','厨房')


def need(ok,what):
    if not ok: raise ValueError(what)


def rows(path):
    with path.open(encoding='utf8',newline='') as f:
        yield from csv.DictReader(f, delimiter='\t')


def write(out, file, columns, records):
    buf = io.StringIO()
    w = csv.writer(buf, delimiter='\t', lineterminator='\n')
    w.writerow(columns)
    for row in records:
        need(len(row)==len(columns),file)
        need(all(not re.search(r'[\r\n\t]|^[=@+]',str(v)) for v in row),file)
        w.writerow(row)
    (out/file).write_bytes(buf.getvalue().encode('utf8'))


def decode(blob, tid, fields):
    _,_,_,count,_ = struct.unpack_from('>5I',blob)
    pos = 20
    def read(typ):
        nonlocal pos
        if typ=='string':
            n = read('uint')
            need(0<n<=len(blob)-pos and blob[pos+n-1]==0, (tid,pos,'string'))
            pos += n
            return blob[pos-n:pos-1].decode('utf8')
        fmt = '>'+FMT[typ]
        val, = struct.unpack_from(fmt,blob,pos)
        pos += struct.calcsize(fmt)
        return format(val,'.9g') if typ=='float' else val
    for _ in range(count):
        start = pos
        record={}
        for f in fields:
            _,typ,key = f['Signature'].split()
            if tid==6889 and key=='AttrList':
                # The two trailing arrays are outside the projection. The record stride is 84.
                need(pos-start==24 and len(blob)==20+count*84,tid)
                pos += 60
                break
            if typ=='ResDef.ResBehaviorRule':
                for k in ('ID','Type','Param.0','Param.1','Param.2'):
                    record[key+'.'+k]=read('int')
            elif typ=='ResDef.ResPoint2DF':
                read('float'); read('float')
            elif tid==6906 and key=='TaskIDList':
                for j in range(4):
                    record[key+'.'+str(j)] = read('uint')
            else:
                record[key] = read(typ)
        yield record
    need(pos==len(blob),(tid,pos,len(blob)))


def build(bins,cache,out):
    sys.path[:0]=[str(ROOT/'Unity/Tools'),str(ROOT/'DailyActivity-1.47')]
    from metadata_index import enum_i32, META_HASH
    from Missions.extract import parse
    out.mkdir(exist_ok=True, parents=True)
    meta=ROOT/'Unity/Reference/Metadata'
    types={int(r['TypeID']):r['FullName'] for r in rows(meta/'types.tsv')}
    fields={int(r['FieldID']):r for r in rows(meta/'fields.tsv')}
    bytype={}
    for k,f in fields.items():
        bytype.setdefault(int(f['TypeID']),[]).append(f)
    sources=[]
    def source(key):
        blob=(bins/key).read_bytes()
        magic,size,_,count,_=struct.unpack_from('>5I',blob)
        need(magic==11759 and size==len(blob),key)
        sources.append([key,count,hashlib.sha256(blob).hexdigest()])
        return blob
    for tid,keep in SELECT.items():
        name=types[tid].split('.')[-1]
        blob=source('gat_'+name.lower())
        data=list(decode(blob,tid,bytype[tid]))
        cols=list(data[0]) if keep=='*' else keep.split()
        write(out,name+'.tsv',cols,([r[k] for k in cols] for r in data))

    raw=(cache/'meta.dat').read_bytes()
    need(hashlib.sha256(raw).hexdigest()==META_HASH,'metadata release')
    inv=json.loads((cache/'inventory.json').read_text(encoding='utf8'))['normalized_result']
    sections={v['name']:v for v in inv['sections']}
    info=sections['fieldDefaultValues']
    start=sections['fieldAndParameterDefaultValueData']['offset']
    enums={i:enum_i32(raw,start+p) for i,_,p in struct.iter_unpack('<iii',raw[info['offset']:info['offset']+info['size']])
           if i in ENUMS and p>=0}
    need(set(enums)==ENUMS,'enums')
    write(out,'constants.tsv','FieldID Type Name Value'.split(),
          [[k,types[int(fields[k]['TypeID'])],fields[k]['Signature'].split()[-1],enums[k]] for k in sorted(enums)])
    write(out,'fields.tsv','FieldID TypeID Type Signature Offset'.split(),
          [[i,f['TypeID'],types[int(f['TypeID'])],f['Signature'],f['OffsetHex']] for i,f in fields.items()
           if i in EXTRA or int(f['TypeID']) in {6887,6892,6984,8012,8432,8453,8615,8616,8623,8624}])

    fids = {enums[i] for i in ENUMS if fields[i]['TypeID']=='6783'}
    source_data={key:source('gat_'+key.lower()) for key in ('FuncOpenConfig','GetGoodsWayConfig','GoodsConfig','TextConfig')}
    funcs=list(parse('FuncOpenConfig',source_data['FuncOpenConfig']))
    cols='FuncID FuncName OpenLevel OpenSvrDayCnt OpenDifficult OpenLevelID ParentFuncID'.split()
    write(out,'gates.tsv',cols,[[r[k] for k in cols] for r in funcs if r['FuncID'] in fids])
    ways=list(parse('GetGoodsWayConfig',source_data['GetGoodsWayConfig']))
    cols='WayId FuncID WayName EventType ParameterList.0 ParameterList.1 ParameterList.2'.split()
    write(out,'ways.tsv',cols,[[r[k] for k in cols] for r in ways if r['WayId'] in (334,335,402)])
    goods=list(parse('GoodsConfig',source_data['GoodsConfig']))
    write(out,'food-items.tsv',['ItemID','Name','ItemType'],
          [[r['ItemID'],r['Name'],r['ItemType']] for r in goods if r['ItemID'] in (80015,80016,80017,80018,80041,80042,80044,80045,111105)])
    write(out,'keywords.tsv',['Input','Keyword','Utf8Matches'],
          [[k,w,data.count(w.encode())] for k,data in source_data.items() for w in WORDLIST])
    hit_ids=[]
    for item in goods:
        for field in ('Name','FuncDesc','Desc'):
            for word in (*WORDLIST,'鐵鍋亂燉','鵝滴個娘','月餅'):
                if word in item[field] and item['ItemID'] in (80015,80016,80017,80018,80041,80042,80044,80045,111105):
                    hit_ids.append(['GoodsConfig',item['ItemID'],field,word])
    buf=source_data['TextConfig']
    pos=20
    for _ in range(struct.unpack_from('>I',buf,12)[0]):
        key,_,size=struct.unpack_from('>IhI',buf,pos)
        pos+=10
        need(0<size<=len(buf)-pos and not buf[pos+size-1],key)
        value=buf[pos:pos+size-1].decode('utf8')
        for word in (*WORDLIST,'鐵鍋亂燉','鵝滴個娘'):
            if word in value: hit_ids.append(['TextConfig',key,'Text',word])
        pos+=size
    need(pos==len(buf),'text length')
    write(out,'keyword-ids.tsv',['Source','ID','Field','Keyword'],hit_ids)
    write(out,'sources.tsv',['Bin','Rows','SHA256'],sources)


def verify(folder):
    def table(name): return list(rows(folder/(name+'.tsv')))
    need({int(r['FuncOpenID']) for r in table('HomeMainUIConfig')}=={758,761,765,767,774,775},'home entries')
    need(len(table('FarmLandConfig'))==9 and len(table('FarmCropConfig'))==14,'farm')
    need([r['ParamValueOne'] for r in table('HomeCultivationParamConfig') if r['ParamID']=='7']==['10800'],'idle')
    need([r['Param'] for r in table('FarmConstantConfig') if r['Type']=='19']==['20'],'help')
    need(len(table('HomeFishPoolConfig'))==136 and len(table('HomeFishTaskGroupConfig'))==36,'fish')
    need(len(table('MiniGameLevelConfig'))==80 and len(table('SmallGameLevelConfig'))==10,'games')
    need(not table('RewardMissionConfig'),'empty static mission table')
    need(len(table('sources'))==len(SELECT)+4,'inputs')
    need(not [r for r in table('keywords') if r['Input'] in ('FuncOpenConfig','GetGoodsWayConfig')
              and int(r['Utf8Matches'])], 'check food keywords')
    need([int(r['ID']) for r in table('keyword-ids') if r['Keyword']=='鐵鍋亂燉']==[80042,80045],'recipe')
    need({r['MethodID'] for r in rows(HERE/'topics.tsv')}==set((HERE/'methods.txt').read_text().split()),'scope')
    for f in HERE.glob('*.tsv'):
        if f.name in ('topics.tsv','links.tsv'): continue
        need((folder/f.name).read_bytes()==f.read_bytes(),f.name)
    print('Home: 6 entries, 9 plots, 14 crops, 136 fishing pool rows, 36 task groups, 90 game levels.')


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--cache',type=Path)
    p.add_argument('--bins',type=Path)
    p.add_argument('--out',type=Path)
    args=p.parse_args()
    if args.cache or args.bins or args.out:
        if not all((args.cache,args.bins,args.out)): p.error('specify --cache, --bins and --out')
        build(args.bins,args.cache,args.out)
    verify(args.out or HERE)
