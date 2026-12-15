"""Compare a fixed allowlist of isolated arithmetic and display predicates from 1.47.
No application process, runtime, accounts, resources, external calls or real player data.
"""
import csv,struct,sys,argparse,hashlib
from pathlib import Path
from unicorn import Uc,UC_ARCH_ARM64,UC_MODE_ARM,UC_PROT_READ,UC_PROT_WRITE,UC_PROT_EXEC
from unicorn.arm64_const import UC_ARM64_REG_X0,UC_ARM64_REG_PC,UC_ARM64_REG_LR
from collections import Counter
root=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(root.parent/'Unity/Tools'))
import flow_index
P=0x10000; A=0x20000; B=A+0x1000
# (first instruction, final instruction included, exit labels read BEFORE execution).
# Only the isolated arithmetic acts on the fixture. The other bytes are never mapped.
ranges={8789:(26,29,[30,36]),42591:(21,26,[27,42]),48046:(60,69,[70]),
        2701:(53,56,[57,65]),15305:(0,8,[]),7982:(0,6,[]),7983:(0,3,[]),
        9709:(0,7,[]),10039:(0,15,[]),10040:(0,7,[]),10041:(0,2,[]),10042:(0,17,[])}
def main(cache,out):
    _,lib,fdes,_,addr=flow_index.read_local(cache)
    out.mkdir(parents=True,exist_ok=True)
    check=[]; summary=[]
    for m,(first,last,stops) in ranges.items():
        start=addr[m]
        delta,n=struct.unpack_from('<iI',lib,fdes[start]+8)
        if start!=delta+fdes[start]+8 or (last+1)*4>n or (not stops and (last+1)*4!=n):
            raise ValueError(m)
        payload=lib[start+first*4:start+(last+1)*4]
        u=Uc(UC_ARCH_ARM64,UC_MODE_ARM)
        u.mem_map(P,4096,UC_PROT_READ|UC_PROT_EXEC)
        u.mem_map(A,8192,UC_PROT_READ|UC_PROT_WRITE)
        u.mem_write(P+4*first,payload)
        def reg(i,x):u.reg_write(UC_ARM64_REG_X0+i,x)
        def put(offset,x,fmt='I'):u.mem_write(A+offset,struct.pack('<'+fmt,x))
        def one(a,b=0,c=0):
            u.mem_write(A,bytes(8192));u.reg_write(UC_ARM64_REG_LR,P+4092)
            reg(0,A);reg(1,a);reg(2,b)
            if m==8789: put(0x1c,a);put(0x20,b,'B')
            elif m==42591:
                reg(8,B);put(0x18,a);put(0x1010,b);put(0x1018,c,'B')
            elif m==48046:reg(19,A);put(0x108,B,'Q');put(0x140,a,'B');put(0x141,b,'B')
            elif m==2701:reg(21,A);reg(0,a);put(0x18,b)
            elif m==15305:put(0xb0,c,'i')
            elif m in (7982,7983):put(0x1e0,a)
            pc=first
            for _ in range(32):
                if pc in stops or (not stops and pc==1023):break
                if not first<=pc<=last:raise ValueError((m,pc))
                u.emu_start(P+pc*4,P+4096,count=1)
                pc=(u.reg_read(UC_ARM64_REG_PC)-P)//4
            else:raise ValueError('step limit')
            if m in (8789,42591,2701):v=int(pc==stops[1])
            elif m==48046:v=u.reg_read(UC_ARM64_REG_X0+1)
            elif m==15305:
                if u.mem_read(A+0x61,1)[0]!=a:raise ValueError('assistant flag')
                v=struct.unpack('<i',u.mem_read(A+0x64,4))[0]
            else:v=u.reg_read(UC_ARM64_REG_X0)
            check.append([m,a,b,c,v])
        if m in (8789,48046):
            for a in ([0,1,123,4294967295] if m==8789 else [0,1]):
                for b in ([0,1,2] if m==8789 else [0,1]):one(a,b)
        elif m==42591:
            for a in [0,1,39,40,41,200,2147483648,4294967295]:
                for b in [1,40,200,4294967295]:
                    for c in (0,1,2):one(a,b,c)
        elif m==2701:
            for a in [0,1,99,100,101,200,201,2147483647]:
                for b in [1,100,200,2147483647]:one(a,b)
        elif m==15305:
            for a in [0,1]:
                for b in [0,1,2,3,7,2147483647,2147483648,4294967295]:
                    for c in [0,1,3,10]:one(a,b,c)
        elif m in (7982,7983):
            for a in range(16):one(a)
        else:
            for a in [*range(0,513),2147483647,4294967295]:one(a)
        summary.append([m,first,last,'fragment' if stops else 'leaf',hashlib.sha256(payload).hexdigest(),sum(x[0]==m for x in check)])
    for name,head,rows in [('Vectors','MethodID A B C Result',check),('Ranges','MethodID First Last Mode SHA256 Cases',summary)]:
        with (out/(name+'.tsv')).open('w',encoding='utf8',newline='') as f:
            w=csv.writer(f,delimiter='\t',lineterminator='\n');w.writerow(head.split());w.writerows(rows)
    print('ARM64',len(check),Counter(r[0] for r in check))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--cache',type=Path,required=True);p.add_argument('--out',type=Path,default=root/'Evidence/Native')
    a=p.parse_args();main(a.cache,a.out)
