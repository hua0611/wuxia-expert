"""Check 1.47 evidence. Optional local reconstruction uses the parent project's version-checked reader."""
import argparse, csv, json, re, struct, sys

from pathlib import Path
BASE = Path(__file__).resolve().parents[1]
ROOT = BASE.parent
OUT = BASE / 'Evidence'
META = ROOT / 'Unity/Reference/Metadata'

def check(ok, note):
    if not ok: raise ValueError(note)

def rows(path):
    with path.open(encoding='utf8',newline='') as f:
        yield from csv.DictReader(f,delimiter='\t')

def write(path, header, records):
    with path.open('w',encoding='utf8',newline='') as f:
        w=csv.writer(f,delimiter='\t',lineterminator='\n')
        w.writerow(header.split()); w.writerows(records)

def selection():
    return {int(r['MethodID']):r['Topic'] for r in rows(OUT/'scope.tsv')}

# Only the relevant gameplay data types. No player records, identifiers, protocol numbers or credentials.
FIELDS = {7460,7461,*range(7923,7933),*range(8728,8731),*range(8788,8793),
          *range(8863,8871),*range(9036,9040),*range(9224,9227),*range(9245,9257),
          *range(9266,9271),9411,9412,*range(9441,9455),*range(10108,10113),
          *range(10382,10390),10444,10445}
# Direct callers of specific UI/data routines only. Generic clock and global UI methods are not targets.
PIVOTS={2700,2715,2716,2717,2727,2728,5187,5188,5189,8790,8793,8796,8825,8828,
        8840,8842,8860,8862,*range(10657,10666),10672,10674,13105,13108,13111,13112,
        13161,13163,14207,14208,14209,14298,14299,14301,14693,14734,42608}

def regenerate(cache, out):
    import capstone
    sys.path.insert(0,str(ROOT/'Unity/Tools'))
    import flow_index as flow
    typ=flow.index('types.tsv','TypeID')
    methods=flow.index('methods.tsv','MethodID')
    # Resolve the engine and calendar methods independently identified by Clock/verify.py.
    core={int(r['TargetID']): r['Target'] for r in rows(BASE/'Clock/Calls.tsv')
          if int(r['TargetID']) not in methods}
    inv=json.loads((cache/'inventory.json').read_text(encoding='utf8'))['normalized_result']
    for j,expected in core.items():
        method=inv['methods'][j]
        found=inv['types'][method['declaring_type']]['name']+'::'+method['name']
        check(found==expected, expected)
    del inv
    saved=flow.MODULES
    try:
        flow.MODULES=saved+('UnityEngine.CoreModule.dll','mscorlib.dll')
        _,lib,fdes,reverse,addr=flow.read_local(cache)
    finally:
        flow.MODULES=saved
    mids=selection()
    def tid(i):return int(methods[i]['TypeID'])
    def owner(i):return typ[tid(i)]['FullName']
    def name(i):return methods[i]['Signature'].split('(')[0].split()[-1]
    def tag(i):return core[i] if i in core else owner(i)+'::'+name(i)
    out.mkdir(exist_ok=True,parents=True)
    d=out/'asm';d.mkdir(exist_ok=True)
    writer=capstone.Cs(capstone.CS_ARCH_ARM64,capstone.CS_MODE_ARM)
    branch=[]; source={}; counts={}
    def eligible(j):
        return (j in methods or j in core) and not re.search('token|pwd|password|account|passport|openid|authkey|sdk|encrypt|decrypt|verifycode',tag(j),re.I)
    for i in mids:
        start=addr[i]; off=fdes[start]+8
        delta,n=struct.unpack_from('<iI',lib,off)
        check(start==off+delta and n>0 and n%4==0 and start+n<=len(lib),i)
        ext={}; lines=[]
        def target(match):
            x=int(match[1],16)
            if start<=x<start+n:return 'L%04d'%((x-start)//4)
            hits=reverse.get(x,[])
            if len(hits)==1 and eligible(hits[0]):
                j=hits[0]
                if op in ('b','bl'):
                    branch.append([i,tag(i),'L%04d'%len(lines),op,j,tag(j),int(j in mids)])
                label=core[j] if j in core else owner(j).split('.')[-1]+'::'+name(j)
                return label+'@M'+str(j)
            return ext.setdefault(x,'ext_%04d'%len(ext))
        for pc,sz,op,arg in writer.disasm_lite(lib[start:start+n],start):
            check(sz==4 and pc==start+len(lines)*4,'width')
            if op in ('bl','b','cbz','cbnz','tbz','tbnz','adr','adrp') or op.startswith('b.'):
                arg=re.sub(r'#0x([a-f0-9]+)$',target,arg)
            lines.append(('L%04d  %-8s %s'%(len(lines),op,arg)).rstrip())
        check(len(lines)*4==n,'body')
        path='asm/T'+str(tid(i))+'.asm'
        group=source.setdefault(path,[])
        counts[i]=(path,len(group)+1,len(lines))
        group.extend(['; %d  %s'%(i,tag(i)),*lines,''])
    for fn,lines in source.items():(out/fn).write_text('\n'.join(lines),encoding='utf8')
    write(out/'methods.tsv','MethodID Topic TypeID Type Signature Listing StartLine Instructions',
          [[i,mids[i],tid(i),owner(i),methods[i]['Signature'],*counts[i]] for i in mids])
    write(out/'calls.tsv','Caller From Label Op Callee To HasBody',branch)
    # Follow direct B/BL references across the rest of GameLogic to catch additional callers.

    callers=[]
    for i,k,op,j in flow.direct(lib,fdes,reverse,addr,sorted(i for i in addr if i in methods and i not in mids and typ[tid(i)]['Assembly']=='GameLogic.dll')):
        if j in PIVOTS and j in mids and eligible(i):
            callers.append([i,tag(i),'L%04d'%k,op,j,tag(j)])
    write(out/'outside-callers.tsv','Caller From Label Op Callee To',callers)
    write(out/'messages.tsv','TypeID Type FieldID Signature OffsetHex',
          ([r['TypeID'],typ[int(r['TypeID'])]['FullName'],r['FieldID'],r['Signature'],r['OffsetHex']]
            for r in rows(META/'fields.tsv') if int(r['TypeID']) in FIELDS))
    write(out/'slots.tsv','MethodID TypeID Type Slot Signature',
          [[i,tid(i),owner(i),methods[i]['Slot'],methods[i]['Signature']] for i in [16686,17435,17443]])
    if out!=OUT: (out/'scope.tsv').write_bytes((OUT/'scope.tsv').read_bytes())

def verify(out):
    mids=selection()
    methods=list(rows(out/'methods.tsv'))
    check({int(r['MethodID']):r['Topic'] for r in methods}==mids,'methods')
    bodies={}; listings={}
    for r in methods:
        mid=int(r['MethodID']);path=r['Listing']
        if path not in listings:listings[path]=(out/path).read_text(encoding='utf8').splitlines()
        lines=listings[path]
        q=int(r['StartLine']); n=int(r['Instructions'])
        check(lines[q-1].startswith('; %d  '%mid) and n>0,mid)
        code=lines[q:q+n]
        check(len(code)==n and all(x.startswith('L%04d  '%j)for j,x in enumerate(code)),mid)
        bodies[mid]=code
    pairs=set()
    edges=list(rows(out/'calls.tsv'))
    for r in edges:
        i,j=int(r['Caller']),int(r['Callee'])
        line=bodies[i][int(r['Label'][1:])]
        check(line.split()[1]==r['Op'] and line.endswith('@M'+str(j)) and int(r['HasBody'])==(j in mids),line)
        pairs.add((i,j))
    check({(8837,8790),(8838,8793),(8859,8825),(8790,8796),(8825,8828),(10670,10659),
           (10671,10660),(14691,2715),(14733,2727),(13160,13112)}<=pairs,'missing transitions')
    check({int(r['TypeID']) for r in rows(out/'messages.tsv')}==FIELDS,'message projection')
    print('Verified %d method bodies, %d instructions, %d direct branches, %d outside references, %d data types.'%(
        len(mids),sum(map(len,bodies.values())),len(edges),len(list(rows(out/'outside-callers.tsv'))),len(FIELDS)))

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cache',type=Path,help='Regenerate from the 1.47 local analysis cache')
    parser.add_argument('--out',type=Path, default=OUT)
    opt=parser.parse_args()
    if opt.cache:regenerate(opt.cache,opt.out)
    verify(opt.out)
