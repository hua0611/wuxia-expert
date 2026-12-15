"""Verify a selected set of client-side reward presentation calls, build 1.47."""
import argparse, csv, io, re, struct, sys
from pathlib import Path
DIR=Path(__file__).resolve().parent
ROOT=DIR.parents[2]
CALLERS=(3282,3303,3330,3332,3351,3712,3714,7636,7833,8136,8176,8206,8226,8228,
         8841,8843,8845,8856,8858,8861,8863,10673,10675,11565,11591,11880,11882,
         11918,11958,52555,52983,55419)
COLUMNS='Caller Owner Method ReferenceLoad TypeID Slot SlotLabel ShowExp ShowHeroGetRewardUI ShowGetRewardUI CallLabel'

def require(ok,why):
    if not ok:raise ValueError(why)

def derive(cache):
    import capstone
    sys.path.insert(0,str(ROOT/'Unity/Tools'))
    import flow_index
    _,lib,fdes,_,addr=flow_index.read_local(cache)
    rel={p:v for p,t,v in struct.iter_unpack('<QQQ',lib[0x349D0:0x349D0+0xB32AE8]) if t==1027}
    dis=capstone.Cs(capstone.CS_ARCH_ARM64,capstone.CS_MODE_ARM)
    meta=flow_index.index('methods.tsv','MethodID')
    definition=meta[16686]
    require(definition['TypeID']=='1544' and definition['Slot']=='14' and
            definition['Signature']=='public abstract void ShowGetRewardUI(net.CSBootyAwardList awardList, bool bShowExp, bool bShowHeroGetRewardUI, bool bShowGetRewardUI)','slot')
    names=flow_index.index('types.tsv','TypeID')
    require(names[1544]['FullName']=='C4Game.ICommUI','interface')
    def decode(m):
        start=addr[m];n=struct.unpack_from('<I',lib,fdes[start]+12)[0]
        lines=[(op+' '+args).rstrip() for _,_,op,args in dis.disasm_lite(lib[start:start+n],start)]
        require(len(lines)*4==n,m)
        return lines
    for m in CALLERS:
        code=decode(m)
        j,=[i for i,s in enumerate(code) if s=='ldr x0, [x0, #0x9d8]' and code[i-1].startswith('adrp x0, #')]
        page=int(code[j-1].split('#')[1],0)
        usage=struct.unpack_from('<I',lib,rel[page+0x9d8])[0]
        tidx=(usage&0x1fffffff)>>1
        require(usage>>29==1 and tidx==29180,m)
        tid=struct.unpack_from('<I',lib,rel[rel[0x3E1C1B8]+8*tidx])[0]
        require(tid==1544,m)
        second,=[i for i,s in enumerate(code) if i>j and '#0x9d8]' in s]
        require(any(s.endswith('#'+hex(page)) and s.startswith('adrp ') for s in code[second-7:second]),m)
        k,=[i for i,s in enumerate(code) if re.fullmatch(r'add w\d+, w\d+, #0xe',s)]
        require(second<k and 'mov w2, #0xe' in code[second:k],m)
        end=next(i for i in range(k+1,len(code)) if re.fullmatch('bl?r x[0-9]+',code[i]))
        flags={}
        for s in code[k+1:end]:
            r=re.fullmatch('mov w([234]), (#1|wzr)',s)
            if r:flags[int(r[1])]=int(r[2]=='#1')
        owner=names[int(meta[m]['TypeID'])]['FullName']
        yield (m,owner,meta[m]['Signature'].split('(')[0].split()[-1],f'L{second:04d}',tid,14,f'L{k:04d}',
               flags[2],flags[3],flags[4],f'L{end:04d}')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--cache',type=Path)
    p.add_argument('--write',action='store_true')
    a=p.parse_args()
    t=DIR/'Calls.tsv'
    if a.cache:
        buf=io.StringIO();w=csv.writer(buf,delimiter='\t',lineterminator='\n')
        w.writerow(COLUMNS.split());w.writerows(derive(a.cache))
        if a.write:t.write_bytes(buf.getvalue().encode())
        else:require(t.read_bytes()==buf.getvalue().encode(),'table')
    with t.open(encoding='utf8',newline='') as f:records=list(csv.DictReader(f,delimiter='\t'))
    require(tuple(int(r['Caller']) for r in records)==CALLERS,'coverage')
    require(set(map(int,(DIR/'methods.txt').read_text().split()))==set(CALLERS)|{16686,16737},'index')
    for r in records:
        m=int(r['Caller'])
        require((r['TypeID'],r['Slot'],r['ShowHeroGetRewardUI'],r['ShowGetRewardUI'])==('1544','14','1','1'),m)
        require(int(r['ShowExp'])==int(m in (8841,8856,8863,11880,11882)),m)
        require(r['ReferenceLoad']<r['SlotLabel']<r['CallLabel'],m)
    print('Presentation:',len(records),'client display calls verified')
