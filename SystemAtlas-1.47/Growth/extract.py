"""Read-only 1.47 growth projections. With no arguments, verify local TSV data."""
from pathlib import Path
from collections import defaultdict
import argparse,hashlib,importlib.util,csv,json,struct,sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
META=ROOT/'Unity/Reference/Metadata'

def require(ok,note):
    if not ok: raise ValueError(note)

def read(p):
    with p.open(encoding='utf8',newline='') as f:
        yield from csv.DictReader(f,delimiter='\t')

def write(out,name,cols,values):
    with (out/name).open('w',encoding='utf8',newline='') as f:
        w=csv.writer(f,delimiter='\t',lineterminator='\n')
        w.writerow(cols.split() if isinstance(cols,str) else cols)
        w.writerows(values)

def emit(cache,bins,out):
    out.mkdir(exist_ok=True,parents=True)
    sys.path.insert(0,str(ROOT/'Unity/Tools'))
    import flow_index as flow
    spec=importlib.util.spec_from_file_location('resources',ROOT/'DailyActivity-1.47/Missions/extract.py')
    resource=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(resource)
    before=flow.MODULES
    try:
        flow.MODULES=before+('mscorlib.dll',)
        _,lib,fdes,reverse,addr=flow.read_local(cache)
    finally:
        flow.MODULES=before
    inv=json.loads((cache/'inventory.json').read_text(encoding='utf8'))['normalized_result']
    raw=(cache/'meta.dat').read_bytes()
    sec={r['name']:r for r in inv['sections']}
    dv=sec['fieldDefaultValues']
    pos={i:sec['fieldAndParameterDefaultValueData']['offset']+p for i,_,p in
         struct.iter_unpack('<iii',raw[dv['offset']:dv['offset']+dv['size']]) if p>=0}
    types=flow.index('types.tsv','TypeID')
    fields=flow.index('fields.tsv','FieldID')
    methods=flow.index('methods.tsv','MethodID')
    def tag(i):
        if i not in methods:
            m=inv['methods'][i]
            return inv['types'][m['declaring_type']]['name']+'::'+m['name']
        return types[int(methods[i]['TypeID'])]['FullName'].split('.')[-1]+'::'+methods[i]['Signature'].split('(')[0].split()[-1]
    mids=set(map(int,(HERE/'methods.txt').read_text().split()))
    jumps={(i,j):f'L{k:04d}' for i,k,op,j in flow.direct(lib,fdes,reverse,addr,sorted(mids))}
    require(jumps.get((4968,73493))=='L0008' and tag(73493)=='UInt32::CompareTo','comparison')
    enum={flow.enum_i32(raw,pos[i]):(i,r['Signature'].split()[-1]) for i,r in fields.items()
          if int(r['TypeID'])==6783 and i in pos and ' const ' in r['Signature']}
    targets=list(read(HERE/'targets.tsv'))
    funcs={int(r['FuncID']) for r in targets}|{4,8,9,390,781,946,734,806,758,201,203,607,351,736,915}
    col='FuncName OpenLevel OpenSvrDayCnt OpenHuYouLevel HeroCount OpenDifficult OpenLevelID ParentFuncID NotOpenTipsDesc'
    gates=[(r['FuncID'],*enum[r['FuncID']],*[r[k] for k in col.split()])
           for r in resource.parse('FuncOpenConfig',(bins/'gat_funcopenconfig').read_bytes()) if r['FuncID'] in funcs]
    require(len(gates)==len(funcs),'func count')
    write(out,'gates.tsv','FuncID FieldID Enum '+col,gates)
    actions=[]
    for r in targets:
        b,q,p,n,u,t=map(int,[r[k] for k in ('Button','Request','Response','Notify','Update','RelatedTypeID')])
        require({b,p,n,u}<=mids and (b,q) in jumps and (n,u) in jumps,r)
        actions.append([r['FuncID'],r['Action'],b,tag(b),jumps[b,q],q,tag(q),p,tag(p),jumps.get((p,2462),''),
                        n,tag(n),jumps[n,u],u,tag(u),t,types[t]['FullName']])
    write(out,'flows.tsv','FuncID Action Button ButtonName AtRequest Request RequestName PairedResponse ResponseName ErrorCheck Notify NotifyName AtUpdate Update UpdateName RelatedTypeID RelatedConfig',actions)
    related={(36979,36980),(9486,18845),(36975,5034),(36973,5035),(8140,7820),(7820,8111),(39139,8097),
             (8097,8107),(8097,8108),(25597,25609),(26563,26564),(49960,10),(49977,16),(5913,9483),
             (35938,5221),(48415,11475),(48415,11480),(34822,6852),(34822,6854),(34639,6848),(6845,6781),
             (28284,28285),(28285,4953),(28285,28287),(28287,4958),(28287,4955),(28287,4951),
             (4957,4956),(4955,4956),(4958,4957),(4965,2551),(4968,73493),(28295,4902)}
    require(related<=set(jumps),related-set(jumps))
    write(out,'calls.tsv','Caller Name Label Op Callee Target',
          ([i,tag(i),f'L{k:04d}',op,j,tag(j)] for i,k,op,j in flow.direct(lib,fdes,reverse,addr,sorted(mids))
           if (i,j) in related))
    ids={580,6742,6743,6773,6792,6847,7016,7028,7178,7186,7210,7211,7223,7236,7966}
    definite={63175,31438,31439,31440,31673,52816,52823,52824,52855,52860,52861,67413,3519}
    write(out,'fields.tsv','FieldID TypeID Class Signature OffsetHex',
          ([i,r['TypeID'],types[int(r['TypeID'])]['FullName'],r['Signature'],r['OffsetHex']]
           for i,r in fields.items() if i in definite or int(r['TypeID']) in ids))
    assets=[]
    def table(name,count):
        b=(bins/('gat_'+name)).read_bytes()
        magic,size,_,n,_=struct.unpack_from('>5I',b)
        require((magic,size,n)==(11759,len(b),count),name)
        assets.append([name,n,hashlib.sha256(b).hexdigest()])
        return b[20:]
    def fixed(name,count,fmt):
        rows=list(struct.iter_unpack('>'+fmt,table(name,count)))
        require(len(rows)==count,name)
        return rows
    # Each fixed cost projection consumes all rows and discards unrelated stat fields.
    presets=[
        ('playerexpconfig',200,'5I48x','Level Exp MaxStma BootyAward ExtraStmaLimit'),
        ('levelupconsumedconfig',600,'8I','Level NeedBreak Money0 Count0 Money1 Count1 BreakItem BreakCount'),
        ('equipposlevelconfig',501,'6if','Level EquipLevelLimit Money0 Count0 Money1 Count1 UpAttrRatio'),
        ('equipposcuilianconfig',51,'iB5i3fi','Level Break EquipLevelLimit Money0 Count0 Money1 Count1 UpAttrRatio SuccessRatio FailAddRatio SuccessAfterFailCnt'),
        ('warpartneruplevelconfig',3200,'6i21x','WarPartnerID Level Money0 Count0 Money1 Count1'),
        ('soulformationlevelconfig',600,'4IBI28x','SoulFormationID Level ItemID ItemCount MoneyType MoneyCount'),
        ('warsoullevelconfig',1500,'6I21x','ID Level ItemID ItemCount MoneyType MoneyCount'),
        ('superskilluplevelconfig',2010,'6I2i29x','SkillID Level Item0 Count0 Item1 Count1 MoneyType MoneyCount'),
        ('weaponstarconfig',240,'Ii6I52x','ID SkinID Star Item0 Count0 Item1 Count1 FightVal')]
    examples=[]
    for name,count,fmt,cols in presets:
        rows=fixed(name,count,fmt)
        group=defaultdict(list)
        many=name in {x[0] for x in presets[4:]}
        for r in rows:group[r[0] if many else ''].append(r)
        for key,values in group.items():
            for j in sorted({0,1,len(values)-1}):
                if j>=len(values):continue
                line=values[j]
                examples.append([name,key,len(values),j+1,' '.join(f'{k}={v:.8g}' for k,v in zip(cols.split(),line,strict=True))])
        if name=='equipposcuilianconfig':
            write(out,'refinement.tsv',cols,[[format(x,'.9g') if isinstance(x,float) else x for x in r] for r in rows])
        if name=='levelupconsumedconfig':
            write(out,'breakthrough.tsv',cols,[r for r in rows if r[1]])
    write(out,'cost-examples.tsv','Table GroupID GroupRows RowInGroup Values',examples)
    def text(b,p):
        n,=struct.unpack_from('>I',b,p)
        p+=4
        require(0<n<=len(b)-p and b[p+n-1]==0,p)
        return b[p:p+n-1].decode(),p+n
    b=table('warpartnerupqualityconfig',290)
    quality=[]
    p=0
    for _ in range(290):
        data=struct.unpack_from('>3i32x4I',b,p)
        _,p=text(b,p+60)
        limit,=struct.unpack_from('>i',b,p)
        quality.append([*data,limit])
        p+=12+11*7
    require(p==len(b),'quality')
    write(out,'partner-quality.tsv','WarPartnerID Quality Star Item0 Count0 Item1 Count1 LevelLimit',quality)
    curr={r['CurrencyType']:r for r in resource.parse('CurrencyTypeConfig',(bins/'gat_currencytypeconfig').read_bytes())}
    names={r['ItemID']:r['Name'] for r in resource.parse('GoodsConfig',(bins/'gat_goodsconfig').read_bytes())}
    items={21001,180001,38101}|{r[i] for r in quality for i in (3,5) if r[i]}
    mapping=[(k,curr[k]['ItemId'],names[curr[k]['ItemId']]) for k in (2,10,17,18,19,60)]
    mapping.extend(('',k,names[k]) for k in sorted(items))
    write(out,'materials.tsv','CurrencyType ItemID Name',mapping)
    raw_text=(bins/'gat_textconfig').read_bytes()
    count=struct.unpack_from('>I',raw_text,12)[0]
    b=table('textconfig',count)
    p=0
    labels=[]
    for _ in range(count):
        n,=struct.unpack_from('>I',b,p)
        value,p=text(b,p+6)
        if n in (0x1411661,0x14134bc):labels.append((n,value))
    require(p==len(b) and len(labels)==2,'labels')
    write(out,'hints.tsv','TextID Text',sorted(labels))
    b=table('gameplaygongfacfg',418)
    p=0
    book={}
    for _ in range(418):
        key,=struct.unpack_from('>I',b,p)
        title,p=text(b,p+4)
        level,quality=struct.unpack_from('>ii',b,p)
        _,p=text(b,p+8)
        prof,=struct.unpack_from('>i',b,p)
        p+=9
        for _ in range(5):_,p=text(b,p)
        p+=16
        for _ in range(3):_,p=text(b,p)
        p+=12
        book[key]=(title,level,prof)
    require(p==len(b) and len(book)==418,'book')
    groups={}
    by_pre=defaultdict(list)
    for libid,rid,group,pre,p1,p2,p3,equip,bind,kind,weight in fixed('skillrandomconfig',10306,'9IBI'):
        if libid!=1:continue
        require(bind not in groups,bind)
        groups[bind]=group
        by_pre[pre].append((bind,rid,group,p1,p2,p3,kind,weight))
    candidates=[]
    for key,(title,level,prof) in book.items():
        if level not in (2,3) or not prof or key not in groups or not groups[key]:continue
        pre=groups[key]
        for rank,row in enumerate(sorted(by_pre[pre]),1):
            bind,rid,group,p1,p2,p3,kind,weight=row
            name,next_level,_=book.get(bind,('',0,0))
            candidates.append([key,title,level,prof,pre,rank,bind,name,next_level,rid,group,p1,p2,p3,kind,weight])
    write(out,'skill-candidates.tsv','GongFaID Name Level Profession SkillGroupID OrderByBindID BindID NextName NextLevel RandomID NextGroupID Pre1 Pre2 Pre3 RandomType Weight',candidates)
    write(out,'sources.tsv','Table Rows SHA256',assets)

def verify(out):
    def rows(name):return list(read(out/name))
    f=rows('flows.tsv')
    require(len(f)==42 and len(rows('partner-quality.tsv'))==290,'flows or quality')
    require(all(r['AtRequest'].startswith('L') and r['AtUpdate'].startswith('L') for r in f),'labels')
    c=rows('skill-candidates.tsv')
    require(len(c)==1050 and all(r['SkillGroupID']!='0' for r in c),'candidate')
    require({r['Name'] for r in rows('materials.tsv') if r['ItemID']=='30011'},'shard')
    require([(r['TextID'],r['Text']) for r in rows('hints.tsv')]==[('21042785','淬煉失敗'),('21050556','升品材料不足')],'labels')
    require({r['Action'] for r in f}=={r['Action'] for r in read(HERE/'targets.tsv')},'scope')
    require(len(rows('breakthrough.tsv'))==59 and len(rows('refinement.tsv'))==51,'upgrade')
    require(len(rows('cost-examples.tsv'))==258 and len(rows('fields.tsv'))>140,'projected counts')
    require(len(rows('calls.tsv'))==35,'additional calls')
    for row in c:
        if row['OrderByBindID']=='1':
            require(int(row['BindID'])==min(int(x['BindID']) for x in c if x['GongFaID']==row['GongFaID']),row)
    print(f"Growth: {len(f)} actions, {len(rows('gates.tsv'))} functions, {len(c)} skill candidates, {len(rows('cost-examples.tsv'))} cost samples.")

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--cache',type=Path)
    p.add_argument('--bins',type=Path)
    p.add_argument('--out',type=Path,default=HERE)
    a=p.parse_args()
    if a.bins or a.cache:
        require(a.bins and a.cache,'provide both --cache and --bins')
        emit(a.cache,a.bins,a.out)
    verify(a.out)
