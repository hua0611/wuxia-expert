"""Read 1.47 LevelWaveConfig, retaining the original fixed point integers."""
import argparse, csv, gzip, hashlib, json, re, struct
from pathlib import Path
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / 'Unity/Reference/Client/Waves'
MAIN = ROOT / 'Unity/Assets/BattleLab/Resources/ClientMain.bytes'
def archive(key):
    return MAIN if key=='main' else OUT/(key+'.tsv.gz')

DATA = ROOT / 'data/1.47'
BUNDLE = 'assets/ab/assets_resources_config_resbin_fp_levelwaveconfig.ab'
FINGERPRINT = '4c50794b08c906313bff276b5cce0b49ded69cc6c5fa683b6a7ce90ad3891df3'
ROW = struct.Struct('>IIIBqqiiiIIBBiiBiiBIIBqiI iqqqq')
COL = ('LevelID ShowWaveID WaveID WaveType TriggerTimeQ LifeTimeQ DropEggNum DropFeatherNum '
       'ExtraDropFeatherOrder DropID MonsterDropNum IsDeleteAllMonster TriggerType TriggerParams0 '
       'TriggerParams1 EndType EndParam0 EndParam1 EndWin MonsterID BornAreaID IsReplenishMonster '
       'ReplenishMonsterIntervalQ ReplenishMonsterNum MonsterNum SingleNum SpawnTimeQ AtkAddRateQ '
       'DamageReduceRateQ HpAddRateQ').split()
assert ROW.size == 130
SHORT = struct.Struct(ROW.format.replace('>III','>II'))
Q = 1 << 32

def require(ok, reason):
    if not ok:
        raise ValueError(reason)

def main_ids():
    with (DATA / '13主線.csv').open(encoding='utf-8-sig') as f:
        return {int(row[3]) for row in list(csv.reader(f))[1:]}

def generate(source):
    import UnityPy
    with ZipFile(source) as z:
        blob = z.read(BUNDLE)
    require(hashlib.sha256(blob).hexdigest()==FINGERPRINT, 'Not the matching 1.47 wave bundle')
    env = UnityPy.load(blob)
    tables = {}
    for obj in env.objects:
        if obj.type.name!='TextAsset':
            continue
        asset = obj.read()
        k = int(re.fullmatch('LevelWaveConfig([0-9]+)',asset.m_Name)[1])
        require(k not in tables, 'Duplicate LevelID')
        tables[k] = asset.m_Script.encode('utf8','surrogateescape')
    ids = main_ids()
    with (OUT/'levels.tsv').open('w', encoding='utf8',newline='') as listing:
        listing.write('LevelID\tRows\tRecordBytes\tArchive\tFirstDataLine\n')
        for name in ['main','extra','inferred']:
            with gzip.GzipFile(archive(name), 'wb', mtime=0, compresslevel=6) as dst:
                dst.write(('\t'.join(COL)+'\n').encode())
                line=2
                for key,raw in sorted(tables.items()):
                    if (key in ids)!=(name=='main'):
                        continue
                    magic,size,version,n,_=struct.unpack_from('>5I',raw)
                    require(magic==11759 and size==len(raw) and n>0 and (size-20)%n==0, 'Invalid header')
                    width=(size-20)//n
                    require(width in (ROW.size,SHORT.size),'Unknown width')
                    if width==SHORT.size:
                        require(key not in ids,'Unknown mainline layout')
                    if (name=='inferred') != (width==SHORT.size):
                        continue
                    parser=SHORT if name=='inferred' else ROW
                    listing.write(f'{key}\t{n}\t{width}\t{name}\t{line}\n')
                    for row in parser.iter_unpack(raw[20:]):
                        if parser is SHORT:
                            row=(row[0],'',*row[1:])
                        require(row[0]==key,'Mismatched key')
                        dst.write(('\t'.join(map(str,row))+'\n').encode())
                        line+=1
    out = {p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(OUT.glob('*.tsv*'))}
    out['main.tsv.gz']=hashlib.sha256(MAIN.read_bytes()).hexdigest()
    (OUT/'checksums.json').write_text(json.dumps(out,indent=2)+'\n')

def verify():
    ids=main_ids()
    checks=json.loads((OUT/'checksums.json').read_text())
    for file in ['levels.tsv','main.tsv.gz','extra.tsv.gz','inferred.tsv.gz']:
        require(hashlib.sha256((MAIN if file=='main.tsv.gz' else OUT/file).read_bytes()).hexdigest()==checks[file],file)
    with (OUT/'levels.tsv').open() as f:
        groups=list(csv.DictReader(f,delimiter='\t'))
    require(len(set(r['LevelID'] for r in groups))==len(groups)==16722,'Level keys')
    require(sum(int(r['Rows']) for r in groups)==450894,'Total records')
    require({int(r['LevelID']) for r in groups if r['Archive']=='main'}==ids,'Main levels')
    with (DATA/'16主線出怪.csv').open(encoding='utf-8-sig') as f:
        reader=csv.reader(f)
        next(reader)
        known={(int(r[2]),int(r[3])):(int(r[5]),int(r[7]),int(r[8]),float(r[4]),float(r[9]),
            float(r[10]),float(r[11]),float(r[12]),int(r[13]),int(r[14])) for r in reader}
    require(len(known)==105177,'Expected 1.47 stage data')
    areas={json.loads(line)['AreaID'] for line in (DATA/'combat/tables/BornAreaConfig.jsonl').read_text(encoding='utf8').splitlines()}
    for key in ('main','extra','inferred'):
        subset=[r for r in groups if r['Archive']==key]
        print(key,len(subset),'groups',sum(int(r['Rows']) for r in subset),'rows')
        if key=='inferred':
            require(all(r['RecordBytes']=='126' for r in subset),'Unexpected layout')
        with gzip.open(archive(key),'rt',encoding='utf8') as f:
            require(next(f).strip().split('\t')==COL,'Header')
            pos=2
            for row in subset:
                require(int(row['FirstDataLine'])==pos,'Line')
                for _ in range(int(row['Rows'])):
                    r=next(f).rstrip().split('\t')
                    require(len(r)==30 and r[0]==row['LevelID'],'Bad group')
                    pos+=1
                    if key=='inferred':
                        require(r[1]=='' and int(r[2])==(_+1 if int(r[0]) else 0),'Alternate layout order')
                        if int(r[0]):
                            require(int(r[20]) in areas and int(r[4])>=0,'Area or time')
                    if key=='main':
                        params=tuple(round(int(r[i])/Q,7) for i in [4,26,27,29,28])
                        actual=(int(r[19]),int(r[24]),int(r[25]),*params,int(r[12]),int(r[21]))
                        require(known.pop((int(r[0]),int(r[2])))==actual,'Mismatch '+str(pos))
            require(next(f,None) is None,'Trailing data')
    require(not known,'Missing mainline waves')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--init-apk',type=Path,help='Rebuild from a matching local asset split')
    args=p.parse_args()
    if args.init_apk:
        generate(args.init_apk)
    verify()
