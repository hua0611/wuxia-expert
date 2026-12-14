"""Offline cross-check and optional re-export of 1.47 sign-in evidence."""
import argparse, csv, hashlib, io, json, struct, sys
from pathlib import Path
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
META = ROOT / 'Unity' / 'Reference' / 'Metadata'
SIGN = {11358, 11359, 61583, 61626, 61651, 61653, 63521, 63572, 63623, 63624,
        *range(75192,75197), *range(79812,79815)}
TYPES = {*range(8788,8793), *range(8863,8869), *range(9036,9040),
         *range(10108,10115), 10444, 10445}
LOGIN = 'assets/ab/assets_resources_config_resbin_loginactresconfig.bytes.ab'

def require(ok, name):
    if not ok:
        raise ValueError(name)

def table(path):
    with path.open(encoding='utf8',newline='') as f:
        yield from csv.DictReader(f,delimiter='\t')

def emit(filename, rows, write):
    data = io.StringIO()
    w = csv.writer(data, delimiter='\t', lineterminator='\n')
    w.writerows(rows)
    raw = data.getvalue().encode()
    dest = HERE/filename
    if write:
        dest.write_bytes(raw)
    else:
        require(dest.read_bytes()==raw,filename)

def export_enums(cache, fields, write):
    sys.path.insert(0,str(ROOT/'Unity/Tools'))
    from metadata_index import enum_i32, META_HASH
    d = (cache/'meta.dat').read_bytes()
    require(hashlib.sha256(d).hexdigest()==META_HASH,'1.47 metadata')
    sections=json.loads((cache/'inventory.json').read_text())['normalized_result']['sections']
    s = {r['name']:r for r in sections}
    q = s['fieldDefaultValues']
    vals = {fid:enum_i32(d,s['fieldAndParameterDefaultValueData']['offset']+off)
            for fid,_,off in struct.iter_unpack('<iii',d[q['offset']:q['offset']+q['size']])
            if off>=0 and fid in SIGN}
    require(set(vals)==SIGN,'enum coverage')
    rows=[['FieldID','TypeID','Enum','Name','Value']]
    for fid,v in sorted(vals.items()):
        field=fields[fid]
        rows.append([fid,field['TypeID'],*field['Signature'].split()[-2:],v])
    emit('States.tsv', rows, write)

def export_login(init, write):
    import UnityPy
    with ZipFile(init) as z:
        env=UnityPy.load(z.read(LOGIN))
    asset,=[obj.read() for obj in env.objects if obj.type.name=='TextAsset']
    raw=asset.m_Script.encode('utf8','surrogateescape')
    require(hashlib.sha256(raw).hexdigest()=='20fe87792c83299dda551c3f9abc9cc77d2cec78f1a0a9af30dd0339cae040c3','login resource')
    magic,size,_,count,_=struct.unpack_from('>5I',raw)
    require(magic==11759 and size==len(raw) and count==10,'login header')
    rows=[['ActID','TabName','HeroID']]
    pos=20
    for i in range(count):
        fields=[]
        for n in range(13):
            value=struct.unpack_from('>I',raw,pos)[0]
            pos+=4
            if n not in (0,7):
                end=pos+value
                require(end<=size and value>0 and raw[end-1]==0,'text length')
                value=raw[pos:end-1].decode()
                pos=end
            fields.append(value)
        rows.append([fields[0],fields[1],fields[7]])
    require(pos==size,'login schema')
    emit('LoginPresentation.tsv',rows,write)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cache',type=Path)
    parser.add_argument('--init',type=Path)
    parser.add_argument('--write',action='store_true')
    args=parser.parse_args()
    if args.write:
        require(args.cache and args.init,'--write requires --cache and --init')
    if args.cache or args.write or (META/'fields.tsv').is_file():
        fields={int(v['FieldID']):v for v in table(META/'fields.tsv')}
        types={v['TypeID']:v['FullName'] for v in table(META/'types.tsv')}
        rows=[['TypeID','Type','FieldID','Signature','OffsetHex']]
        for fid,v in fields.items():
            if int(v['TypeID']) in TYPES:
                rows.append([v['TypeID'],types[v['TypeID']],fid,v['Signature'],v['OffsetHex']])
        emit('AwardFields.tsv',rows,args.write)
        if args.cache:
            export_enums(args.cache,fields,args.write)
    if args.init:
        export_login(args.init,args.write)
    require({int(v['TypeID']) for v in table(HERE/'AwardFields.tsv')}==TYPES,'type coverage')
    results={int(v['FieldID']):int(v['Value'])for v in table(HERE/'States.tsv')}
    require(set(results)==SIGN and [results[k]for k in sorted(SIGN)]==
            [29,30,10,56,83,85,307,382,631,632,0,1,2,3,4,1,2,3],'states')
    require(len(list(table(HERE/'LoginPresentation.tsv')))==10,'login presentation')
    print('Verified 24 sign-in types, 18 constants, 10 presentation rows.')
if __name__=='__main__':
    main()
