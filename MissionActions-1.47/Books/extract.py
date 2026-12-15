"""Offline projections of the 1.47 study costs and draw pools."""
import argparse, csv, hashlib, json, struct, sys
from collections import Counter
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
META=ROOT/'Unity/Reference/Metadata'
def check(ok,msg):
    if not ok: raise ValueError(msg)
def rows(p):
    with p.open(encoding='utf8',newline='') as f:
        return list(csv.DictReader(f,delimiter='\t'))
def write(p,keys,data):
    with p.open('w',encoding='utf8',newline='') as f:
        w=csv.writer(f,delimiter='\t',lineterminator='\n')
        w.writerow(keys.split())
        w.writerows(data)
def sha(b):return hashlib.sha256(b).hexdigest()

def generate(out,bins,cache):
    import importlib.util
    spec=importlib.util.spec_from_file_location('mission_reader',ROOT/'DailyActivity-1.47/Missions/extract.py')
    module=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    out.mkdir(parents=True,exist_ok=True)
    logs=[]
    def raw(name,expected):
        b=(bins/('gat_'+name)).read_bytes()
        magic,size,_,n,_=struct.unpack_from('>5I',b)
        check(magic==11759 and size==len(b) and (not expected or expected==n),name)
        logs.append((name,n,sha(b)))
        return b[20:]
    level=raw('fabaonewupqualityconfig',1151)
    # 21 bytes of scalar data, two ItemEntry and four ResAttrImpactData.
    costs=list(struct.iter_unpack('>IB8I28x',level))
    write(out/'study.tsv','FaBaoLevel ProfessionalID QualityLevel NeedStar CostCurrencyType CostCurrencyCnt ItemID0 ItemCnt0 ItemID1 ItemCnt1',costs)
    shards=list(struct.iter_unpack('>I',raw('fabaojuelvupfragmentconfig',5)))
    write(out/'fragments.tsv','FragmentID',shards)
    pool=raw('bootypoolconfig',61)
    pos=0
    def take(fmt):
        nonlocal pos
        val=struct.unpack_from('>'+fmt,pool,pos)
        pos+=struct.calcsize('>'+fmt)
        return val
    def string():
        n,=take('I')
        s,=take(str(n)+'s')
        check(n>0 and s[-1]==0,'string')
        return s[:-1].decode()
    pools=[]
    for base in rows(ROOT/'Unity/Reference/Client/Progression/BootyPoolConfig.tsv'):
        ids=take('IBIiiB')
        name=string()
        for _ in range(3):string()
        take('I3f')
        for _ in range(7):string()
        costs2=take('iiBiIIiiI')
        values=take('ififif')
        rest=take('9iBII')
        data=(*ids,*costs2,*values,*rest)
        fields=[k for k in base if not k.startswith(('Model','ShowModel'))]
        check(len(fields)==len(data) and all(float(base[k])==v or abs(float(base[k])-v)<1e-6 for k,v in zip(fields,data)),ids)
        if ids[-1]==2 or ids[0] in (100,200):
            pools.append([name,*[base[k] for k in fields]])
    check(pos==len(pool),'pool bytes')
    write(out/'pools.tsv','BootyPoolName '+' '.join(fields),pools)
    goods=module.parse('GoodsConfig',(bins/'gat_goodsconfig').read_bytes())
    items={r[6] for r in costs}|{r[8] for r in costs}|{36001,36002,36003}|{r[0] for r in shards}
    write(out/'items.tsv','ItemID Name',[(r['ItemID'],r['Name']) for r in goods if r['ItemID'] in items])
    text=raw('textconfig',None)
    p=0
    labels=[]
    while p<len(text):
        k,_,n=struct.unpack_from('>IhI',text,p)
        p+=10
        check(n>0 and text[p+n-1]==0,'text')
        if k in (21042929,21042934,21042957,21042976,21042977,21052708):
            labels.append((k,text[p:p+n-1].decode()))
        p+=n
    check(p==len(text),'strings')
    write(out/'labels.tsv','TextID Text',sorted(labels))
    write(out/'sources.tsv','Source Rows SHA256',logs)
    meta=(cache/'meta.dat').read_bytes()
    check(sha(meta)=='fcf2ff98845a0a0f14a74e24fa50a8ebf4d253863acba1eb68e3edf35a86f620','version')
    sec={r['name']:r for r in json.loads((cache/'inventory.json').read_text())['normalized_result']['sections']}
    s=sec['fieldDefaultValues']
    values={i:meta[sec['fieldAndParameterDefaultValueData']['offset']+pos] for i,_,pos in
            struct.iter_unpack('<iii',meta[s['offset']:s['offset']+s['size']]) if pos>=0}
    enum=[];fields=[]
    for r in rows(META/'fields.tsv'):
        i,t=int(r['FieldID']),int(r['TypeID'])
        if t in (3854,3868,653,6749) and ' const ' in r['Signature']:
            b=values[i]
            check(b<128,'short enum')
            enum.append((i,t,r['Signature'].split()[-1],(b>>1)^-(b&1)))
        if t in (5384,6704,6706,6753,7731,7738,7975,7980,7986,7040) or i in (6703,6704,6705,6706,6729,6869,33541,33542,33903,33905,33908,33910,64184):
            fields.append((i,t,r['Signature'],r['OffsetHex']))
    write(out/'constants.tsv','FieldID TypeID Name Value',enum)
    write(out/'fields.tsv','FieldID TypeID Signature OffsetHex',fields)
    sys.path.insert(0,str(ROOT/'Unity/Tools'))
    import flow_index as flow
    _,lib,_,_,addr=flow.read_local(cache)
    # M5667 L0155–160 forms a byte-indexed branch table relative to L0161.
    pc=addr[5667]+4*155
    adrp,add=struct.unpack_from('<II',lib,pc)
    check(adrp&0x9f00001f==0x90000009 and add&0xffc003ff==0x91000129,'table source')
    page=((adrp>>5 & 0x7ffff)<<2)|(adrp>>29 & 3)
    if page>=1<<20:page-=1<<21
    start=(pc&~4095)+(page<<12)+(add>>10&4095)
    labels=[161+n for n in lib[start:start+6]]
    check(labels[:2]==[161,168],labels)
    write(out/'result-branches.tsv','DrawCardType BranchLabel Handler',[(1,'L0161',5673),(2,'L0168',5672)])

def verify(out):
    s=rows(out/'study.tsv')
    counts=Counter((r['FaBaoLevel'],r['ProfessionalID']) for r in s)
    check(len(s)==1151 and len(counts)==21,'study')
    for key,n in counts.items():
        check(sorted(int(r['QualityLevel']) for r in s if (r['FaBaoLevel'],r['ProfessionalID'])==key)==list(range(n)),key)
    pools=rows(out/'pools.tsv')
    check(sum(r['DrawCardType']=='2' for r in pools)==16,'pools')
    enum={r['Name']:r['Value'] for r in rows(out/'constants.tsv')}
    check(all(enum[k]=='2' for k in ('UpLevel','XunJingLou','FaBao')),enum)
    check([r['Handler'] for r in rows(out/'result-branches.tsv')]==['5673','5672'],'handlers')
    print('Books 1151 study rows, 21 level groups, 16 book pools, 2 reference pools, two result branches.')

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--bins',type=Path)
    p.add_argument('--cache',type=Path)
    p.add_argument('--out',type=Path,default=HERE)
    args=p.parse_args()
    if args.bins or args.cache:
        check(args.bins and args.cache,'supply both --bins and --cache')
        generate(args.out,args.bins,args.cache)
    verify(args.out)
