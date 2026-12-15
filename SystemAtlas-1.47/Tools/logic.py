"""Build the scoped client method index, offline listings and resolved direct-call graph."""
from pathlib import Path
import sys,csv,struct,hashlib,io,gzip,re,json,argparse
from collections import Counter, defaultdict
from tables import HERE,REPO,META,read,write,require

def selected():
    groups=defaultdict(set)
    for f in sorted(HERE.glob('*/methods.txt')):
        for k in f.read_text(encoding='utf8').split():groups[int(k)].add(f.parent.name)
    return {k:'|'.join(sorted(v)) for k,v in groups.items()}

def prior():
    old=defaultdict(list)
    for r in read(META/'methods.tsv'):
        if r['AsmFile']:old[int(r['MethodID'])].append('battle')
    for file in ['UnityCSharpStudy-1.47/Evidence/map.tsv','DailyActivity-1.47/Evidence/methods.tsv','MissionActions-1.47/Evidence/methods.tsv']:
        for r in read(REPO/file):old[int(r['MethodID'])].append(file.split('/')[0])
    return old

def gz(path,data):
    path.parent.mkdir(exist_ok=True,parents=True)
    path.write_bytes(gzip.compress(data.encode('utf8'),compresslevel=6,mtime=0))

# Omit platform and security plumbing. No transport implementation is needed for offline study.
omit=re.compile(r'(^|[.])GM[A-Z]|GMPanel|GMCommand|GMTool|DebugPanel|DebugTool|CommandLine|Account|Authorize|Authentication|'
    r'LoginMgr|LoginUI|Passport|Password|RegisterAccount|AuthKey|AccessToken|GetToken|OpenId|SocialLogin|'
    r'VerifyCode|Captcha|AntiCheat|AntiHack|CheatCheck|IntegrityCheck|ValidateSign|Crypt|Decrypt|SignatureKey|Sdk|'
    r'WebView|WebPay|Http|OpenURL|NetClient|GameClient|Socket|CreateOrder|PayOrder|Platform|SimulatorPay|'
    r'AppStore|PurchaseManager|ChargeMgr|Payment|RealName|DeviceId|ReportData|LoginSys|ProxyConfig',re.I)

def build(cache,out):
    import capstone
    sys.path.insert(0,str(REPO/'Unity/Tools'))
    import flow_index as flow
    old=prior(); pick=selected()
    types=flow.index('types.tsv','TypeID'); methods=flow.index('methods.tsv','MethodID')
    original=flow.MODULES
    try:
        flow.MODULES=original+('DodFixMinLib.dll','GameBase.dll')
        _,lib,fdes,rev,addr=flow.read_local(cache)
    finally:flow.MODULES=original
    ts={i:int(v['TypeID']) for i,v in methods.items()}
    owners={i:types[t]['FullName'] for i,t in ts.items()}
    labels={i:r['Signature'].split('(')[0].split()[-1] for i,r in methods.items()}
    tags={i:owners[i]+'::'+labels[i] for i in methods}
    public={i for i in tags if not omit.search(tags[i])}
    candidates={i for i,t in ts.items() if types[t]['Assembly'] in ('GameLogic.dll','BattleCore.dll','DodFixMinLib.dll')
                or (types[t]['Assembly']=='Assembly-CSharp.dll' and owners[i].startswith(('C4Game.','MiniGame_','Framework_GZXH.')))
                or (types[t]['Assembly']=='GameBase.dll' and owners[i].startswith(('C4Game.FrameSpritePool','C4Game.DodHyperlinkText')))}
    candidates.update(pick)
    reason={}
    for i in candidates:
        if i not in public or owners[i].startswith(('DodGame.','UnitySourceGenerated')):reason[i]='platform'
        elif i not in addr or addr[i] not in fdes:reason[i]='no-extent'
    direct=list(flow.direct(lib,fdes,rev,addr,sorted(candidates-reason.keys())))
    for i,_,_,j in direct:
        if re.search(r'ProtoUtil::BuildCSMsg|GameClient::Send|::SendCSMsg|::SendGameMsg|CreateOrder|::StartCharge|::SimulatorPay|::WebPay|::OpenURL|::GetToken|::Encrypt|::Decrypt',tags[j],re.I):
            reason[i]='interface-only'
    links=defaultdict(list)
    for i,k,op,j in direct:
        if j in public and i not in reason:links[i].append((k,op,j))
    print('candidates',len(candidates),Counter(reason.values()),'focus',len(pick),Counter(reason.get(i,'body') for i in pick),flush=True)
    out.mkdir(parents=True,exist_ok=True)
    dis=capstone.Cs(capstone.CS_ARCH_ARM64,capstone.CS_MODE_ARM)
    groups=defaultdict(list); features=[]; allcalls=io.StringIO()
    w=csv.writer(allcalls,delimiter='\t',lineterminator='\n');w.writerow(['Caller','Label','Op','Callee'])
    bindings={18490:'FuncID',18491:'FuncID',2701:'ActivityType',11996:'WayID',11997:'WayID',5216:'ParamID',5217:'ParamID',19515:'RedID'}
    report=[]; focused=[]; index=defaultdict(Counter); calls=0
    block=None; buf=[]; row=1
    def save():
        if buf: gz(out/block,'\n'.join(buf))
    for i in sorted(candidates):
        t=ts[i]; typ=types[t]; stat=index[t]
        stat['Methods']+=1;stat['Prior']+=int(i in old)
        if i not in public or reason.get(i)=='platform':
            stat['Platform']+=1
            continue
        state=reason.get(i,'body'); path=''; first=''; linecount=0
        if state=='body':
            start=addr[i]; off=fdes[start]+8
            delta,n=struct.unpack_from('<iI',lib,off)
            require(start==off+delta and n>0 and n%4==0 and start+n<=len(lib),i)
            ext={}; code=[]
            def normalize(match):
                dest=int(match[1],16)
                if start<=dest<start+n:return 'L%04d'%((dest-start)//4)
                hits=rev.get(dest,[])
                if len(hits)==1 and hits[0] in public and op in ('b','bl'):
                    j=hits[0]
                    return owners[j].split('.')[-1]+'::'+labels[j]+'@M'+str(j)
                return ext.setdefault(dest,'ext_%04d'%len(ext))
            for pc,width,op,args in dis.disasm_lite(lib[start:start+n],start):
                require(width==4 and pc==start+4*len(code),i)
                if op in ('b','bl','cbz','cbnz','tbz','tbnz','adr','adrp') or op.startswith('b.'):
                    args=re.sub(r'#0x([a-f0-9]+)$',normalize,args)
                code.append(('L%04d  %-8s %s'%(len(code),op,args)).rstrip())
            if len(code)*4!=n:
                state='partial-decode';reason[i]=state
            else:
                stat['Body']+=1;stat['Additional']+=int(i not in old)
                linecount=len(code)
                path='asm/M%06d.asm.gz'%(i//500*500)
                if path!=block:
                    save();block=path;buf=[];row=1
                first=row
                buf.extend(['; %d  %s'%(i,tags[i]),*code,'']);row+=linecount+2
                for k,op,j in links[i]:
                    require(code[k].endswith('@M'+str(j)),(i,k,j))
                    w.writerow([i,'L%04d'%k,op,j]);calls+=1;stat['Branches']+=1
                    if i in pick:focused.append([i,tags[i],'L%04d'%k,op,j,tags[j]])
                    if j not in bindings:continue
                    # Only literal argument loads in the same straight-line tail are candidates.
                    for back in range(k-1,max(-1,k-10),-1):
                        insn=code[back].split()
                        if insn[1].startswith(('b','cb','tb')):break
                        if len(insn)>2 and insn[2] in ('w1,','x1,'):
                            if insn[1]=='mov' and re.fullmatch(r'#(0x[\da-f]+|[0-9]+)',insn[-1]):
                                value=int(insn[-1][1:],0)
                                if 0<value<=100000:features.append([bindings[j],value,i,tags[i],'L%04d'%back,'L%04d'%k,j])
                            break
        if state!='body':stat['Other']+=1
        report.append([i,t,owners[i],labels[i],state,linecount,path,first,pick.get(i,''),'|'.join(old[i])])
    save()
    gz(out/'calls.tsv.gz',allcalls.getvalue())
    write(out/'methods.tsv','MethodID TypeID Owner Method Status Instructions File StartLine Topic PriorBody',report)
    write(out/'focus.tsv','Caller From Label Op Callee To',focused)
    write(out/'literals.tsv','Kind Value MethodID Caller ArgumentLabel CallLabel TargetID',sorted(features))
    write(out/'types.tsv','Assembly TypeID Type Methods Prior Body Additional Platform Other Branches',
        [[types[t]['Assembly'],t,types[t]['FullName'] if d['Platform']!=d['Methods'] else '(omitted)',
          *[d[k] for k in ('Methods','Prior','Body','Additional','Platform','Other','Branches')]] for t,d in sorted(index.items())])
    write(out/'focus-methods.tsv','MethodID Topic Owner Status PriorBody',[[i,pick[i],tags[i] if i in public else '(omitted)',reason.get(i,'body'),'|'.join(old[i])] for i in sorted(pick)])
    print('total',sum(r[5] for r in report),'instructions,',len(report),'methods indexed,',calls,'links,',len(features),'literals',Counter(reason.values()))
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--cache',type=Path,required=True)
    p.add_argument('--out',type=Path,required=True)
    a=p.parse_args()
    build(a.cache,a.out)
