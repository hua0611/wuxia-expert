"""Recheck the 1.47 sign-in texts, code references and literal search offline."""
import argparse, csv, gzip, hashlib, io, re, struct
from pathlib import Path
from collections import Counter

HERE = Path(__file__).resolve().parent
ATLAS = HERE.parents[2] / 'SystemAtlas-1.47'
LABELS = '七日簽到 七日签到 新手簽到 新手签到 新服签到 新服簽到 七日登入 七日登录 七日登錄 七日領獎 七日领奖 七日奖励 七日獎勵 SevenSignAct NewPlayerSignAct SevenDaySignIn'.split()
MIDS = [2640,*range(10653,10667),*range(10668,10672),10673,10675,15335,15336,15337,15338,19375,41852,41987,41989,47995,48030,48032,48034,48035,48039,48042,48043,48044,48045,48046,48065]
TEXTS = {21041399:'received',20110003:'available',21043118:'locked',20350001:'timer',21041498:'ended'}
OTHER = (10012,10013,10014,10015,10016,10017,10024)

def require(test, msg):
    if not test:
        raise ValueError(msg)

def read(path):
    with path.open(encoding='utf8', newline='') as f:
        yield from csv.DictReader(f,delimiter='\t')

def save(path, header, rows):
    s=io.StringIO()
    w=csv.writer(s,delimiter='\t',lineterminator='\n')
    w.writerow(header.split())
    w.writerows(rows)
    path.write_text(s.getvalue(),encoding='utf8')

def text_table(buf):
    magic,size,_,count,_=struct.unpack_from('>5I',buf)
    require(magic==11759 and size==len(buf),'text table header')
    p=20
    for row in range(1,count+1):
        i,arg,n=struct.unpack_from('>IhI',buf,p)
        p+=10
        require(0<n<=len(buf)-p and buf[p+n-1]==0,'text length')
        text=buf[p:p+n-1].decode('utf8')
        p+=n
        if i in TEXTS or i in OTHER:
            yield row,i,arg,text,TEXTS.get(i,'unbound')
    require(p==size,'table length')

def inspect_code(out):
    files={}
    lines=[]
    sites=[]
    for r in read(ATLAS/'Logic/methods.tsv'):
        m=int(r['MethodID'])
        if m not in MIDS:
            continue
        path=ATLAS/'Logic'/r['File']
        if path not in files:
            files[path]=gzip.open(path,'rt',encoding='utf8').read().splitlines()
        start=int(r['StartLine'])
        code=files[path][start:start+int(r['Instructions'])]
        require(code[0].startswith('L0000'),m)
        for row in code:
            call=re.search(r'^L(\d+)\s+(?:b|bl)\s+([^ ]+)@M(\d+)$',row)
            if call:
                lines.append([m,r['Method'],'L'+call[1],call[3],call[2]])
        if m in (48032,48035,48046):
            for k,(a,b) in enumerate(zip(code,code[1:])):
                lo=re.search(r'mov\s+(w1|w8), #(0x\w+)$',a)
                hi=re.search(r'movk\s+(w1|w8), #(0x\w+), lsl #16$',b)
                if not lo or not hi or lo[1]!=hi[1]:continue
                value=int(lo[2],16)+(int(hi[2],16)<<16)
                end=k+1
                if lo[1]=='w8':
                    add=re.search(r'add\s+w1, w8, #(0x\w+)$',code[k+2])
                    if not add:continue
                    value+=int(add[1],16)
                    end+=1
                if value in TEXTS:sites.append([m,a.split()[0],code[end].split()[0],value,TEXTS[value]])
    require({x[3] for x in sites}==set(TEXTS),'UI constants')
    save(out/'TextUses.tsv','Caller Start End TextID Purpose',sites)
    save(out/'BranchSites.tsv','Caller Name Label Callee Destination',lines)

def build(raw,out):
    out.mkdir(parents=True,exist_ok=True)
    rows=[];hits=[]
    catalog=list(read(ATLAS/'Tables/catalog.tsv'))
    require(len(catalog)==1326,'source registry')
    for r in catalog:
        name=r['Resource']
        buf=(raw/name).read_bytes()
        require(hashlib.sha256(buf).hexdigest()==r['SourceSHA256'],name)
        for word in LABELS:
            n=buf.count(word.encode('utf8'))
            if n:hits.append([name,word,n])
        if name in ('textconfig','gat_textconfig'):
            rows.extend([[name,*x] for x in text_table(buf)])
    save(out/'Text.tsv','Resource Row TextID Args Text Purpose',rows)
    save(out/'Search.tsv','Resource ExactToken Occurrences',hits)
    (out/'methods.txt').write_text(''.join(str(n)+'\n' for n in MIDS),encoding='utf8')
    inspect_code(out)

def check(path):
    ids=[int(n) for n in (path/'methods.txt').read_text().split()]
    require(ids==MIDS,'methods')
    calls=list(read(path/'BranchSites.tsv'))
    keys={(int(r['Caller']),int(r['Callee'])) for r in calls}
    require(all(x in MIDS for x,y in keys),'caller')
    require({(41987,10663),(41987,19375),(41987,5040),(41987,5122),(48032,2704),(48032,2513),(48035,48034),(41852,2701),(48065,48296),(48042,10663),(48044,10654),(48030,48032),(15338,15209)}<=keys,'branches')
    texts=list(read(path/'Text.tsv'))
    for res in ('textconfig','gat_textconfig'):
        require({int(t['TextID']) for t in texts if t['Resource']==res}==set(TEXTS)|set(OTHER),res)
    require({int(t['TextID']):t['Text'] for t in texts if t['Resource']=='gat_textconfig' and t['Purpose']!='unbound'}==
        {21041399:'已領取',20110003:'可領取',21043118:'未啓動',20350001:'活動剩餘時間：{0}',21041498:'活動已結束'},'labels')
    sites=list(read(path/'TextUses.tsv'))
    require(Counter(int(x['TextID']) for x in sites)==Counter({k:2 if k in (20350001,21041498) else 1 for k in TEXTS}),'sites')
    hits=list(read(path/'Search.tsv'))
    require({r['Resource'] for r in hits}=={'textconfig','gat_textconfig','gat_funcopenconfig','funcopenconfig'},'search')
    print('Sign verified',len(ids),'methods,',len(calls),'direct branches,',len(texts),'text rows,',len(sites),'UI keys.')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--raw',type=Path)
    p.add_argument('--out',type=Path,default=HERE)
    args=p.parse_args()
    if args.raw: build(args.raw,args.out)
    check(args.out)
