"""Offline inspection of local award groups and five box-tip coordinates."""
import argparse,csv,gzip,hashlib,io,json,re,struct,sys
from collections import defaultdict
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
ATLAS=ROOT/'SystemAtlas-1.47'
TARGET={a*100+b for a in range(311,316) for b in range(1,23)}

def check(cond,why):
    if not cond:raise ValueError(why)
def rows(path):
    with path.open(encoding='utf8',newline='') as f:return list(csv.DictReader(f,delimiter='\t'))
def digest(b):return hashlib.sha256(b).hexdigest()
def save(name,fields,values):
    s=io.StringIO()
    out=csv.writer(s,delimiter='\t',lineterminator='\n')
    out.writerow(fields.split());out.writerows(values)
    if args.write:(HERE/name).write_bytes(s.getvalue().encode())
    else:check((HERE/name).read_bytes()==s.getvalue().encode(),name)

def coordinates(cache):
    import capstone
    sys.path.insert(0,str(ROOT/'Unity/Tools'))
    import flow_index as flow
    _,lib,_,_,addr=flow.read_local(cache)
    raw=(cache/'meta.dat').read_bytes()
    inv=json.loads((cache/'inventory.json').read_text())['normalized_result']
    secs={r['name']:r for r in inv['sections']}
    rel={p:v for p,t,v in struct.iter_unpack('<QQQ',lib[0x349D0:0x349D0+0xB32AE8]) if t==1027}
    pc=addr[42596]
    dis=capstone.Cs(capstone.CS_ARCH_ARM64,capstone.CS_MODE_ARM)
    code=list(dis.disasm_lite(lib[pc:pc+169*4],pc))
    check(code[31][2]=='adrp' and code[32][2:]==('ldr','x0, [x0, #0xd38]') and code[112][3]=='w1, #5','tip index')
    slot=rel[int(code[31][3].split('#')[1],0)+0xd38]
    encoded=struct.unpack_from('<I',lib,slot)[0]
    check(encoded>>29==4,'not a field')
    ref=(encoded&0x1fffffff)>>1
    typ,offset=struct.unpack_from('<ii',raw,secs['fieldRefs']['offset']+8*ref)
    tid=struct.unpack_from('<I',lib,rel[rel[0x3E1C1B8]+8*typ])[0]
    f=next(n for n,r in enumerate(inv['fields']) if r['declaring_type']==tid)+offset
    check((ref,tid,f)==(55,6617,61553),'tip field')
    sec=secs['fieldDefaultValues']
    pos=next(p for i,_,p in struct.iter_unpack('<iii',raw[sec['offset']:sec['offset']+sec['size']]) if i==f)
    xs=struct.unpack_from('<5f',raw,secs['fieldAndParameterDefaultValueData']['offset']+pos)
    save('Tip.tsv','MethodID FieldID Index X',[(42596,f,i,v) for i,v in enumerate(xs)])

def literals():
    hits=[]
    for path in sorted((ATLAS/'Logic/asm').glob('*.gz')):
        with gzip.open(path,'rt',encoding='utf8') as listing:
            for line in listing:
                if line.startswith('; '):mid=int(line.split()[1])
                if '#0x7' not in line:continue
                m=re.search(r'\bmov +([wx]\d+), #(0x[0-9a-f]+)$',line)
                if not m or int(m[2],0) not in TARGET:continue
                v=int(m[2],0);after=next(listing)
                check(after.split()[1:]==['movk',m[1]+',','#0x131,','lsl','#16'],'wide literal')
                hits.append((mid,line.split()[0],v,v|(0x131<<16)))
    save('LiteralChecks.tsv','MethodID Label Low16 Combined',hits)

def readall(raw):
    hashes=[]
    def table(key,fmt):
        buf=(raw/key).read_bytes()
        magic,size,_,count,_=struct.unpack_from('>5I',buf)
        check(magic==11759 and len(buf)==size==20+struct.calcsize(fmt)*count,key)
        hashes.append((key,count,digest(buf)))
        return list(struct.iter_unpack(fmt,buf[20:]))
    ids={int(r['ItemID']):r['Name'] for r in rows(ATLAS/'Tables/rows/gat_goodsconfig.tsv')}
    groups=defaultdict(list)
    for key in ['gat_bootyconfig','fp_bootyconfig','bootyconfig']:
        records=table(key,'>IBiHHHBiiiiiB')
        subset=[(i,r) for i,r in enumerate(records,1) if r[0] in TARGET]
        if key=='gat_bootyconfig':
            ref=sorted(r for _,r in subset)
            for _,r in subset:groups[r[0]].append(r)
            save('CandidateRows.tsv','GatRow BootyID BootyType AwardCnt RandParam MinLevel MaxLevel ItemType ItemID ItemCnt Param0 Param1 Param2 Quality Name',[(i,*r,ids[r[7]]) for i,r in subset])
        check(sorted(r for _,r in subset)==ref,key)
    wk=table('gat_weeklymissionactiveawardconfig','>IIIf')
    ranges=table('gat_missionactivedangweiconfig','>III')
    check(len(wk)==110 and len(ranges)==22 and not TARGET.intersection(r[2] for r in wk),'weekly')
    check(set(groups)==TARGET and len(ref)==237,'groups')
    compare=[]
    for num,lo,hi in ranges:
        def content(key):return '+'.join(ids[r[7]]+'×'+str(r[8]) for r in groups[key*100+num])
        compare.append((num,lo,hi,','.join(str(r[2]) for r in wk if r[0]==num),*(content(k) for k in range(311,316))))
    save('Compare.tsv','Suffix WeeklyMinLevel WeeklyMaxLevel WeeklyRefs Group311 Group312 Group313 Group314 Group315',compare)
    save('Sources.tsv','Resource RowCount SHA256',hashes)

def verify():
    rr=rows(HERE/'CandidateRows.tsv')
    groups=defaultdict(list)
    for r in rr:
        groups[int(r['BootyID'])].append(tuple(list(r.values())[2:]))
    check(len(rr)==237 and set(groups)==TARGET,'candidate count')
    for key,vals in groups.items():
        check(all(int(x[1])==len(vals) for x in vals),key)
    for x in rows(HERE/'Compare.tsv'):
        i=int(x['Suffix'])
        check(groups[31100+i]==groups[31200+i],i)
        for k in range(311,316):
            check(x['Group'+str(k)]=='+'.join(v[-1]+'×'+v[7] for v in groups[k*100+i]),k)
    check([float(x['X']) for x in rows(HERE/'Tip.tsv')]==[-160,15,192,370,620],'positions')
    check([int(x['Combined']) for x in rows(HERE/'LiteralChecks.tsv')]==[20020002,20020001],'literal')
    print('Chests: 110 candidate groups, 237 rows, 22 identical pairs, 5 tip positions, 2 composite constants')

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--raw',type=Path);parser.add_argument('--cache',type=Path)
    parser.add_argument('--write',action='store_true')
    args=parser.parse_args()
    if args.raw:readall(args.raw);literals()
    if args.cache:coordinates(args.cache)
    verify()
