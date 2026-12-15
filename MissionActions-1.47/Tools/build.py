"""Offline extraction for the version-locked local 1.47 data and client. No game connection."""
from pathlib import Path
from collections import defaultdict
from types import SimpleNamespace
import argparse
import csv
import json
import re
import struct
import sys

BASE = Path(__file__).resolve().parents[1]
ROOT = BASE.parent
SYS = {2001:'Travel',2002:'Social',2005:'Arena',2006:'Travel',2007:'Social',2011:'Books',
       3001:'Books',3002:'Arena',3004:'Travel',3008:'Social',3010:'Checkout'}
KEYS = {10,90,100,111,190,200,305,312}
# Only project display-related edges for payment notifications.
DISPLAY = {4034:{2462,309,10742,10747},10781:{2462,10737},14591:{2462,14210},14592:{2462,14212},
           14595:{2462,305},14157:{10784}}
UPDATES = {8790,8793,8825}


def require(ok, reason):
    if not ok:
        raise ValueError(reason)


def rows(path):
    with path.open(encoding='utf-8',newline='') as f:
        yield from csv.DictReader(f,delimiter='\t')


def write(path, cols, data):
    path.parent.mkdir(exist_ok=True,parents=True)
    with path.open('w',encoding='utf-8',newline='') as f:
        w=csv.writer(f, delimiter='\t', lineterminator='\n')
        w.writerow(cols.split())
        w.writerows(data)


def selection():
    result=defaultdict(list)
    for f in sorted(BASE.glob('*/methods.txt')):
        for key in set(map(int,f.read_text(encoding='utf-8').split())):
            result[key].append(f.parent.name)
    return {i:','.join(result[i]) for i in sorted(result)}


def extract(cache,bins,out):
    import capstone
    sys.path[:0]=[str(ROOT/'Unity/Tools'),str(ROOT/'DailyActivity-1.47')]
    import flow_index as flow
    from Missions.extract import input_tables, project
    tables=dict(input_tables(SimpleNamespace(bins=bins)))
    source=project(tables)
    meta=ROOT/'Unity/Reference/Metadata'
    types=flow.index('types.tsv','TypeID')
    methods=flow.index('methods.tsv','MethodID')
    fields=flow.index('fields.tsv','FieldID')
    _,lib,fdes,rev,addr=flow.read_local(cache)
    inv=json.loads((cache/'inventory.json').read_text(encoding='utf-8'))['normalized_result']
    sec={v['name']:v for v in inv['sections']}
    raw=(cache/'meta.dat').read_bytes()
    fd=sec['fieldDefaultValues']
    start=sec['fieldAndParameterDefaultValueData']['offset']
    expected={29815:1,29816:2,29817:3,30073:2,66009:0,66010:1,66011:2,61581:8,61611:41,61612:42}
    enums={i:flow.enum_i32(raw,start+pos) for i,k,pos in
        struct.iter_unpack('<iii',raw[fd['offset']:fd['offset']+fd['size']]) if i in expected and pos>=0}
    require(enums==expected,enums)
    write(out/'Checkout/enums.tsv','FieldID Name Value',[[i,fields[i]['Signature'].split()[-1],enums[i]] for i in sorted(enums)])
    display_fields={6253,29854,29855,29861,*range(75357,75367),*range(75378,75388),*range(79618,79626)}
    write(out/'Checkout/fields.tsv','FieldID Type Signature Offset',
        [[i,types[int(fields[i]['TypeID'])]['FullName'],fields[i]['Signature'],fields[i]['OffsetHex']] for i in sorted(display_fields)])

    types_to_show={7925,7926,8788,8789,8790,9036,9037}
    write(out/'Rewards/notification-fields.tsv','TypeID Type FieldID Signature OffsetHex',
          [[r['TypeID'],types[int(r['TypeID'])]['FullName'],i,r['Signature'],r['OffsetHex']]
           for i,r in sorted(fields.items()) if int(r['TypeID']) in types_to_show])
    write(out/'Routes/fields.tsv','TypeID Type FieldID Signature OffsetHex',
          [[r['TypeID'],types[int(r['TypeID'])]['FullName'],i,r['Signature'],r['OffsetHex']]
           for i,r in sorted(fields.items()) if int(r['TypeID']) in (6940,6981)])
    def tid(i): return int(methods[i]['TypeID'])
    def owner(i): return types[tid(i)]['FullName']
    def name(i): return methods[i]['Signature'].split('(')[0].split()[-1]
    def tag(i): return owner(i)+'::'+name(i)
    def public(i):
        return not re.search(r'token|pwd|password|account|passport|openid|authkey|sdk|encrypt|decrypt|verifycode|SimulatorPay|CreateOrder|WebPay',tag(i),re.I)

    chosen=selection()
    ev=out/'Evidence'
    (ev/'asm').mkdir(parents=True,exist_ok=True)
    dis=capstone.Cs(capstone.CS_ARCH_ARM64,capstone.CS_MODE_ARM)
    calls=[]; groups=defaultdict(list); index=[]; reg=None
    for i,topic in chosen.items():
        require(i in addr and addr[i] in fdes and public(i), (i,tag(i)))
        pc=addr[i]; off=fdes[pc]+8
        delta,n=struct.unpack_from('<iI',lib,off)
        require(pc==off+delta and n>0 and n%4==0 and pc+n<=len(lib),i)
        labels={}; code=[]
        def dest(match):
            x=int(match[1],16)
            if pc<=x<pc+n: return 'L%04d'%((x-pc)//4)
            ids=rev.get(x,[])
            if len(ids)==1 and public(ids[0]):
                j=ids[0]
                if op in ('b','bl'):
                    calls.append([i,tag(i),'L%04d'%len(code),op,j,tag(j),int(j in chosen)])
                return owner(j).split('.')[-1]+'::'+name(j)+'@M'+str(j)
            return labels.setdefault(x,'ext_%04d'%len(labels))
        for a,w,op,arg in dis.disasm_lite(lib[pc:pc+n],pc):
            require(w==4 and a==pc+len(code)*4,i)
            if op in ('b','bl','cbz','cbnz','tbz','tbnz','adr','adrp') or op.startswith('b.'):
                arg=re.sub(r'#0x([a-f0-9]+)$',dest,arg)
            code.append(('L%04d  %-8s %s'%(len(code),op,arg)).rstrip())
        require(len(code)*4==n,i)
        if i==11994: reg=code
        path='asm/T%d.asm'%tid(i)
        group=groups[path]
        index.append([i,topic,tid(i),owner(i),methods[i]['Signature'],path,len(group)+1,len(code)])
        group.extend(['; %d  %s'%(i,tag(i)),*code,''])
    for path,lines in groups.items(): (ev/path).write_text('\n'.join(lines),encoding='utf-8')
    write(ev/'methods.tsv','MethodID Topic TypeID Type Signature Listing StartLine Instructions',index)
    write(ev/'calls.tsv','Caller From Label Op Callee To HasBody',calls)
    # Scope of the negative result: resolved direct B/BL only, in the GameLogic image.
    mids=sorted(i for i in addr if types[tid(i)]['Assembly']=='GameLogic.dll' and addr[i] in fdes)
    notifications=[]; display=[]; count=0
    for i,k,op,j in flow.direct(lib,fdes,rev,addr,mids):
        count+=1
        if j in UPDATES or j in DISPLAY.get(i,()):
            table=notifications if j in UPDATES else display
            table.append([i,tag(i),'L%04d'%k,op,j,tag(j)])
    require({(i,j) for i,_,_,_,j,_ in display}=={(i,j) for i,v in DISPLAY.items() for j in v},'display')
    write(ev/'updates.tsv','Caller From Label Op Callee To',notifications)
    write(out/'Checkout/display.tsv','Caller From Label Op Callee To',display)
    write(ev/'scan.tsv','Assembly MethodsWithExtents ResolvedBranches DirectUpdateBranches',
          [['GameLogic.dll',len(mids),count,len(notifications)]])

    # Recover the compiler's cached delegates from static-field offsets and generated names.
    caches={int(r['OffsetHex'],16):(i,r) for i,r in fields.items() if r['TypeID']=='1125' and r['OffsetHex']}
    delegates={r['Signature'].split('(')[0].split('_')[-1]:i for i,r in methods.items()
               if r['TypeID']=='1125' and 'b__3_' in r['Signature']}
    handlers={}
    for pos,line in enumerate(reg):
        hit=re.search(r' mov +w1, #(0x[0-9a-f]+)$',line)
        if not hit or int(hit[1],16) not in KEYS: continue
        key=int(hit[1],16)
        store=re.search(r'str +x20, \[x8, #(0x[0-9a-f]+)\]',reg[pos-3])
        require(store and 'ActionJump::.ctor@M12000' in reg[pos-6] and 'blr' in reg[pos+4],line)
        offset=store[1]
        fid,field=caches[int(offset,16)]
        method=delegates[field['Signature'].split('_')[-1]]
        require(method in chosen and key not in handlers,key)
        handlers[key]=[key,'L%04d'%(pos-3),'L%04d'%pos,offset,fid,field['Signature'].split()[-1],method]
    require(set(handlers)==KEYS,handlers)
    write(out/'Routes/handlers.tsv','Key StoreLabel KeyLabel Offset FieldID Delegate HandlerID',[handlers[k] for k in sorted(KEYS)])
    data=[]
    mission={r['MissionID']:r for r in source['missions']}
    func={357,371,372}
    for r in source['behaviors']:
        i=r['MissionID']
        if i not in SYS:continue
        m=mission[i]
        func.update((r['FuncID'],r['Way.FuncID']))
        key=r['Way.ParameterList.0']
        data.append([i,m['MissionDesc'],m['MissionType'],m['MaxProgress'],m['ActiveDegree'],
                     *[m['Behavior.'+k] for k in ('ID','Type','Param.0','Param.1','Param.2')],
                     r['FuncID'],r['JumpID'],r['Way.WayName'],r['Way.FuncID'],key,
                     r['Way.ParameterList.1'],r['Way.ParameterList.2'],handlers[key][-1],SYS[i]])
    write(out/'Routes/missions.tsv','MissionID MissionDesc MissionType MaxProgress ActiveDegree BehaviorID BehaviorType P0 P1 P2 MissionFunc JumpID WayName WayFunc Key Arg1 Arg2 HandlerID Topic',data)
    cols='FuncID FuncName OpenLevel OpenSvrDayCnt OpenDifficult OpenLevelID ParentFuncID'
    write(out/'Routes/functions.tsv',cols,[[r[c] for c in cols.split()] for r in tables['FuncOpenConfig'] if r['FuncID'] in func and r['FuncID']])
    print(len(chosen),'methods,',sum(r[-1] for r in index),'instructions,',len(calls),'direct branches.')
    print(len(mids),'GameLogic methods with extents,',count,'resolved calls,',len(notifications),'direct mission updates.')


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--cache',type=Path,required=True)
    p.add_argument('--bins',type=Path,required=True)
    p.add_argument('--out',type=Path,required=True)
    args=p.parse_args()
    extract(args.cache,args.bins,args.out)
