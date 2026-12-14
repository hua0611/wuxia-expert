"""Extract selected 1.47 activity resources and metadata, or verify their offline TSV projections."""
import argparse
import csv
from collections import Counter, defaultdict
import hashlib
import json
from pathlib import Path
import struct

HERE = Path(__file__).resolve().parent
BASE = HERE.parents[1]
META = BASE / 'Unity/Reference/Metadata'
SHA = 'fcf2ff98845a0a0f14a74e24fa50a8ebf4d253863acba1eb68e3edf35a86f620'
ENUMS = {6620,5943,7012}
DTOS = {7460,7461,8728,8729,8730,9211,9225,9226,9247,9248,*range(9251,9257),*range(9266,9271),*range(9411,9420)}
# Widths from the embedded records, validated through exact consumption and record counts.
ARRAY = {(6955,'ChapterEntryArray'):3,(6945,'RandomItemConfig'):3,(6632,'ShowProbability'):3,
         (6710,'AttrList'):3,(7029,'EventParam'):3}
FORMATS = {'int':'i','uint':'I','float':'f','short':'h','byte':'B'}
# Include only labels with gameplay meaning. Never export art paths, URLs or asset identifiers.
LABELS = {'ChapterEntryArray.0.Name','TabName','ThemeName','ChallengeName','LevelName','RankName','OpenText'}
TABLES = {6621:2,6676:18,6955:1,7767:10,7769:10,6632:7,6710:3,6724:5,6945:5,7240:3,7029:99}
def check(test, note):
    if not test: raise ValueError(note)
def rows(f):
    with f.open(encoding='utf8',newline='') as inp:
        yield from csv.DictReader(inp,delimiter='\t')
def write(f, head, values):
    with f.open('w',encoding='utf8',newline='') as out:
        w=csv.writer(out,delimiter='\t',lineterminator='\n')
        w.writerow(head)
        w.writerows(values)
def digest(f):
    return hashlib.sha256(f.read_bytes()).hexdigest()
def extract(cache,bins,out):
    out.mkdir(parents=True,exist_ok=True)
    raw=(cache/'meta.dat').read_bytes()
    check(hashlib.sha256(raw).hexdigest()==SHA,'Metadata version')
    inv=json.loads((cache/'inventory.json').read_text('utf8'))['normalized_result']
    check(inv['artifact']['sha256']==SHA,'Index version')
    parts={s['name']:s for s in inv['sections']}
    sec=parts['fieldDefaultValues']
    offsets={fid:parts['fieldAndParameterDefaultValueData']['offset']+pos for fid,_,pos in
             struct.iter_unpack('<iii',raw[sec['offset']:sec['offset']+sec['size']]) if pos>=0}
    def number(i):
        x=raw[i]
        if x<128: n=x
        elif x<192:n=struct.unpack_from('>H',raw,i)[0]&16383
        elif x<224:n=struct.unpack_from('>I',raw,i)[0]&536870911
        elif x==240:n=struct.unpack_from('<I',raw,i+1)[0]
        else:raise ValueError('Unsupported enum')
        return (n>>1)^-(n&1)
    types={int(t['TypeID']):t['FullName'] for t in rows(META/'types.tsv')}
    rev={v:k for k,v in types.items()}
    fields=defaultdict(list)
    for r in rows(META/'fields.tsv'):
        fields[int(r['TypeID'])].append(r)
    write(out/'activity-types.tsv',['TypeID','Type','FieldID','Name','Value'],
          ([tid,types[tid],r['FieldID'],r['Signature'].split()[-1],number(offsets[int(r['FieldID'])])]
           for tid in sorted(ENUMS) for r in fields[tid] if ' const ' in r['Signature']))
    write(out/'runtime-fields.tsv',['TypeID','Type','FieldID','Field','FieldType','OffsetHex'],
          ([tid,types[tid],r['FieldID'],r['Signature'].split()[-1],r['Signature'].split()[-2],r['OffsetHex']]
           for tid in sorted(DTOS) for r in fields[tid] if ' const ' not in r['Signature']))
    def layout(tid,prefix=''):
        for r in fields[tid]:
            access,t,n=r['Signature'].split()
            if tid==7767 and n=="Rule": continue  # local table stops before this network-only field
            check(access=='public',r)
            arr=t.endswith('[]')
            if arr:t=t[:-2]
            for j in range(ARRAY[tid,n] if arr else 1):
                k=prefix+n+(f'.{j}' if arr else '')
                if t in rev:yield from layout(rev[t],k+'.')
                else:yield k,t
    index=[]
    for tid,num in TABLES.items():
        short=types[tid].split('.')[-1]
        f=bins/(('' if tid in (7767,7769) else 'gat_')+short.lower().removeprefix('cs'))
        data=f.read_bytes()
        magic,size,_,count,_=struct.unpack_from('>5I',data)
        check((magic,size,count)==(11759,len(data),num),short)
        p=20
        schema=list(layout(tid))
        result=[]
        for i in range(count):
            values={}
            for k,t in schema:
                if t=='string':
                    n=struct.unpack_from('>I',data,p)[0]
                    p+=4
                    check(0<n<=size-p and data[p+n-1]==0,(short,k,i,n,p))
                    s=data[p:p+n-1].decode('utf8')
                    p+=n
                    if k in LABELS:
                        check(not any(c in s for c in '\t\r\n') and not s.startswith(('=','@','+','-')),s)
                        values[k]=s
                else:
                    fmt='>'+FORMATS[t]
                    v=struct.unpack_from(fmt,data,p)[0]
                    p+=struct.calcsize(fmt)
                    values[k]=format(v,'.9g') if t=='float' else v
            if tid==7029 and not values['ActivityType'] and not values['IsActivityRank']:continue
            result.append(values)
        check(p==size,(p,size,tid))
        write(out/(short+'.tsv'),result[0].keys(),[r.values() for r in result])
        index.append([tid,short,f.name,count,len(result),digest(f)])
    write(out/'sources.tsv',['TypeID','Name','Bin','InputRows','OutputRows','BinSHA256'],index)
    write(out/'hashes.tsv',['File','SHA256'],[[p.name,digest(p)] for p in sorted(out.glob('*.tsv')) if p.name!='hashes.tsv'])
def verify(out=HERE):
    hashes=list(rows(out/'hashes.tsv'))
    check(len(hashes)==len(TABLES)+3,'Expected projections')
    for r in hashes:check(digest(out/r['File'])==r['SHA256'],r['File'])
    table=list(rows(out/'sources.tsv'))
    check({int(r['TypeID']):int(r['InputRows']) for r in table}==TABLES,'Resource counts')
    total=0
    for r in table:
        read=list(rows(out/(r['Name']+'.tsv')))
        check(len(read)==int(r['OutputRows']) and all(None not in t and None not in t.values() for t in read),r['Name'])
        total+=len(read)
    enums=list(rows(out/'activity-types.tsv'))
    runtime=list(rows(out/'runtime-fields.tsv'))
    check({int(r['TypeID'])for r in runtime}==DTOS and {int(r['TypeID'])for r in enums}==ENUMS,'Types')
    print(f'Activity: {len(table)} tables, {total} exported rows, {len(enums)} enum labels, {len(runtime)} runtime fields.')
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--cache',type=Path)
    p.add_argument('--bins',type=Path)
    p.add_argument('--out',type=Path,default=HERE)
    args=p.parse_args()
    if args.cache or args.bins:
        if not (args.cache and args.bins):p.error('Supply both --cache and --bins')
        extract(args.cache,args.bins,args.out)
    verify(args.out)
