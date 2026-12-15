"""Decode 1.47 configuration tables by declaration, constructor array lengths and exact consumption."""
from pathlib import Path
from collections import Counter,defaultdict
import struct,csv,hashlib,json,sys,re,itertools,math,io,gzip,os,argparse
from zipfile import ZipFile
HERE=Path(__file__).resolve().parents[1]
REPO=HERE.parent
META=REPO/'Unity/Reference/Metadata'
FMT={'byte':'B','sbyte':'b','int':'i','uint':'I','long':'q','ulong':'Q','short':'h','ushort':'H','float':'f','double':'d','bool':'B','string':'s','BattleCore.FP':'q'}
SHA='07290b4b85845315b3d8aefae51b28fa36b5ac513be3dcd39a16b7c984db33c4'

def require(ok,msg):
    if not ok:raise ValueError(msg)
def digest(b):return hashlib.sha256(b).hexdigest()
def read(f):
    with f.open(encoding='utf8',newline='') as h:yield from csv.DictReader(h,delimiter='\t')
def write(f,cols,rows):
    f.parent.mkdir(exist_ok=True,parents=True)
    with f.open('w',encoding='utf8',newline='') as h:
        w=csv.writer(h,delimiter='\t',lineterminator='\n')
        w.writerow(cols.split() if isinstance(cols,str) else cols)
        w.writerows(rows)
def unpack(apk,out):
    import UnityPy
    out.mkdir(parents=True,exist_ok=True)
    with apk.open('rb') as src:
        h=hashlib.sha256()
        for b in iter(lambda:src.read(4<<20),b''):h.update(b)
        require(h.hexdigest()==SHA,'1.47 init.apk hash')
    prefix='assets/ab/assets_resources_config_resbin_'
    with ZipFile(apk) as z:
        names=[n for n in z.namelist() if n.startswith(prefix) and n.endswith('.bytes.ab')]
        require(len(names)==1326,'bundle count')
        for n in names:
            stem=n[len(prefix):-9]
            require(re.fullmatch('[a-z0-9_]+',stem),stem)
            asset,=[o for o in UnityPy.load(z.read(n)).objects if o.type.name=='TextAsset']
            (out/stem).write_bytes(asset.read().m_Script.encode('utf8','surrogateescape'))
def constructor_lengths(cache):
    sys.path.insert(0,str(REPO/'Unity/Tools'))
    import capstone,flow_index as flow
    before=flow.MODULES
    try:
        flow.MODULES=('GameProto.dll','BattleCore.dll')
        _,lib,fdes,rev,addr=flow.read_local(cache)
    finally:flow.MODULES=before
    dis=capstone.Cs(capstone.CS_ARCH_ARM64,capstone.CS_MODE_ARM)
    result={}
    arrays=Counter(int(r['TypeID']) for r in read(META/'fields.tsv') if '[] ' in r['Signature'])
    for row in read(META/'methods.tsv'):
        if row['Signature']!='public void .ctor()': continue
        mid=int(row['MethodID']); typ=int(row['TypeID'])
        if typ not in arrays or mid not in addr or addr[mid] not in fdes: continue
        a=addr[mid]; off=fdes[a]+8
        delta,n=struct.unpack_from('<iI',lib,off)
        require(a==off+delta and n>0 and n%4==0 and a+n<=len(lib),mid)
        sizes=[int(v.split('#')[1],0) for _,_,op,v in dis.disasm_lite(lib[a:a+n],a)
               if op=='mov' and v.startswith(('w1, #','x1, #'))]
        if len(sizes)==arrays[typ] and all(0<x<=1024 for x in sizes): result[typ]=(mid,sizes)
    return result

class Layout:
    def __init__(self,widths):
        self.widths=widths
        self.names={int(r['TypeID']):r['FullName'] for r in read(META/'types.tsv')
                    if r['Assembly'] in ('GameProto.dll','BattleCore.dll','GameNative.dll') and r['Kind']=='class'}
        self.ids={n.lower():i for i,n in self.names.items()}
        self.fields=defaultdict(list)
        for r in read(META/'fields.tsv'):
            i=int(r['TypeID'])
            if i in self.names:self.fields[i].append(r['Signature'])
    def flatten(self,i,path='',ancestors=(),limit=None):
        require(i not in ancestors and len(ancestors)<7,'nesting')
        width=iter(self.widths.get(i,(None,[]))[1])
        for s in self.fields[i][:limit]:
            match=re.fullmatch(r'public ([\w.]+)(\[\])? (\w+)',s)
            require(match,'declaration')
            t,array,field=match.groups()
            n=next(width,None) if array else 1
            require(n,'array:'+self.names[i])
            for index in range(n):
                key=path+field+('.'+str(index) if array else '')
                if t in FMT: yield key,t
                else:
                    require(t.lower() in self.ids,'type:'+t)
                    yield from self.flatten(self.ids[t.lower()],key+'.',ancestors+(i,))
        if not limit:require(next(width,None) is None,'extra widths')
    def lookup(self,key):
        fp=key.startswith('fp_')
        bare=key.split('_')[-1]
        choices=['battlecore.'] if fp else ['resdef.','net.cs','net.']
        return [self.ids[n+bare] for n in choices if n+bare in self.ids]

def decode(raw,columns):
    magic,size,version,count,stamp=struct.unpack_from('>5I',raw)
    require(magic==11759 and size==len(raw) and count<500000,'header')
    require(columns and len(columns)<20000,'width')
    fmt=''.join(FMT[t] for k,t in columns)
    groups=[struct.Struct('>'+v) for v in fmt.split('s')]
    minimum=sum(g.size for g in groups)+5*(len(groups)-1)
    require(20+minimum*count<=size,'minimum')
    if len(groups)==1:require(minimum*count+20==size,'stride')
    p=20
    for _ in range(count):
        row=[]
        for j,g in enumerate(groups):
            if j:
                n=struct.unpack_from('>I',raw,p)[0];p+=4
                require(0<n<=size-p and raw[p+n-1]==0,'string')
                row.append(raw[p:p+n-1].decode('utf8')); p+=n
            row.extend(g.unpack_from(raw,p)); p+=g.size
        yield row
    require(p==size,'trailing')

# Sizes of the numeric runs between UTF-8 strings, in bytes. A zero denotes adjacent strings.
# Never attach gameplay field names to a run solely on the basis of its size.
GAPS={
 'anniversaryactgameconfig':[9,0,28],'anniversaryactgamelevelconfig':[4,20],
 'buyboxconfig':[17]+[0]*7+[4,0,4,76],'carnivaliconconfig':[4,0],
 'carnivalsubtaskconfig':[16,36],'carnivaltaskconfig':[8,5],
 'convoyrewardconfig':[4,0,4,0,84],'dujieconfig':[41,0,0],
 'elitechallengeconfig':[18,0,14,0,14,0,0],
 'endlessclimbtowerchaptercfg':[4,0,0],'equipconfig':[4,0,0,0,57],'equipsuitconfig':[4,50],
 'farmshopconfig':[8,28],'forceguideuicfg':[4,8,0,2],'guildbossconfig':[24,0,21]+[0]*17,
 'guilddungeoneventlibconfig':[32,5],'guilddungeonmapresconfig':[0]*5,
 'herofetterbaseconfig':[4,0,4],'homefarmbuildingconfig':[20]+[0]*7+[16,0,0,0],
 'homefarmproductconfig':[8,0,0,0,16],'imageconfig':[4,10,18,9],
 'jingjieexpconfig':[6,0,34],'jingjiestateconfig':[3,20],'mapconfig':[8,12],
 'matchtipconfig':[1,0],'minerbuffconfig':[4,16],'mineroreconfig':[6,0,0,68],
 'moneytreeconfig':[28,0],'mtcrossareapvpguessshopconfig':[8,24],
 'mtcrossareapvpstagesessionconfig':[12,12],'mtcrossareapvptimelineconfig':[12,20],
 'mysticalgrottotopeventconfig':[4,8],'narrativeconfig':[9,12,0,0],
 'optionalgiftconfig':[20,0,0,0,4,0,0,0,17],'pivotconfig':[0,8,0],
 'reschallengeparamcfg':[8,16],'rewardmissionparamconfig':[4,4],
 'scenariodialoguecfg':[9,12,9,0],'seasonexperiencebaseconfig':[4,0],'seasonstageconfig':[8,9,8],
 'selfselectzhanlingconfig':[12,0,8,22],'sfealchemyconfig':[4,73],
 'simpleconfig':[4,4,0],'skinprevieweffectconfig':[5,0,8],'skinpreviewskinconfig':[8]+[0]*6,
 'slgshopconfig':[8,24],'smallgameheroconfig':[4,0,18],'specparamconfig':[25,30],
 'subskillconfg':[4,4],'teachlevelheroconfig':[8,29],'upboxconfig':[8,4,0,0,8,0,0,0,0,12],
 'weaponskineffectconfig':[4,0,8],'worldbosshpratioconfig':[24,0,91],
 'worldbossrefreshcfg':[8,0,8],'yuekaprivilegeconfig':[1,4,4],'zhanlingprivilegeconfig':[4,16]}
PREFIX={'convoyrewardconfig':27,'farmshopconfig':10,'guildstipendconfig':6,
 'loginactresconfig':13,'salegiftresconfig':11,'staruprewardresconfig':11,
 'seasonstageconfig':9,'sfemappointmatrixconfig':12,'wuhuatianbaoawardpoolconfig':20,
 'wuhuatianbaocumulativerewardsconfig':3,'wuhuatianbaogiftconfig':4}
def aligned(runs):
    for j,len_ in enumerate(runs):
        if j: yield ('String%d'%j,'string')
        for p in range(0,len_//4*4,4):yield ('Run%d.U32_%d'%(j,p),'uint')
        for p in range(len_//4*4,len_):yield ('Run%d.U8_%d'%(j,p),'byte')

def layouts(key,b,layout):
    stem=key.split('_')[-1]
    for i in layout.lookup(key):
        try:cols=list(layout.flatten(i))
        except ValueError:continue
        if cols:
            yield 'declared',i,cols
            if stem in PREFIX and not key.startswith('fp_'):
                yield 'prefix',i,cols[:PREFIX[stem]]
    if not key.startswith('fp_'):
        alt=layout.ids.get('battlecore.'+stem)
        if alt:
            try:cols=list(layout.flatten(alt))
            except ValueError:cols=[]
            if cols:yield 'counterpart',alt,[(k,'float' if t=='BattleCore.FP' else t) for k,t in cols]
        if stem in GAPS:yield 'runs',None,list(aligned(GAPS[stem]))
    n=struct.unpack_from('>I',b,12)[0]
    if n and (len(b)-20)%n==0:yield 'stride',None,list(aligned([(len(b)-20)//n]))

def choose(key,b,L):
    for method,i,cols in layouts(key,b,L):
        try:
            for _ in decode(b,cols):pass
        except (ValueError,struct.error):continue
        return method,i,cols
    return 'unresolved',None,[]

# Table location for older, published projections. A match does not imply all columns were published.
def prior():
    old=defaultdict(set)
    def add(key,file):old[key.lower()].add(str(file.relative_to(REPO)))
    import ast
    module=ast.parse((REPO/'extract.py').read_text(encoding='utf8'))
    for stmt in module.body:
        if isinstance(stmt,ast.Assign) and getattr(stmt.targets[0],'id',None)=='TABLES':
            for name in stmt.value.func.value.value.split():
                add(name if name.startswith('fp_') else 'gat_'+name,REPO/'extract.py')
    prog=REPO/'Unity/Reference/Client/Progression'
    for key in json.loads((prog/'index.json').read_text(encoding='utf8'))['tables']:
        add('gat_'+key,prog/(key+'.tsv'))
    for f in (REPO/'data/1.47/combat/tables').glob('*.jsonl'):
        add(f.stem if f.stem.startswith('gat_') else 'fp_'+f.stem.removeprefix('layout_'),f)
    for module,source,col in [('DailyActivity-1.47/Activity','Bin','Name'),('MissionActions-1.47/Timed','Source','Table')]:
        root=REPO/module
        for r in read(root/'sources.tsv'):
            target=root/(r[col]+'.tsv')
            add(r[source],target if target.is_file() else root/'sources.tsv')
    for root in ('DailyActivity-1.47','MissionActions-1.47'):
        for f in (REPO/root).glob('*/*.tsv'):
            if f.name.lower()=='sources.tsv':
                for r in read(f):
                    key=r.get('Source',r.get('Name',r.get('Table','')))
                    if key and re.fullmatch('[a-z0-9_]+',key): add(key,f)
    for key in json.loads((REPO/'DailyActivity-1.47/Missions/schema.json').read_text(encoding='utf8')):
        add('gat_'+key,REPO/'DailyActivity-1.47/Missions/schema.json')
    for key in ('gat','fp'):add(key+'_funcparamconfig',REPO/'DailyActivity-1.47/Clock/Settings.tsv')
    for key in ('funcopenconfig','gat_funcopenconfig'):add(key,REPO/'DailyActivity-1.47/Home/functions.tsv')
    for key in ('gat_textconfig','gat_bootyconfig','gat_goodsconfig'):add(key,REPO/'DailyActivity-1.47/Evidence/prompts.tsv' if key=='gat_textconfig' else REPO/'DailyActivity-1.47/Evidence/unassigned-rewards.tsv')
    return old

def public_text(value):
    return value if re.fullmatch(r'[\u3400-\u9fff0-9a-zA-Z ·．、，。＋「」（）《》！＆★【】\-]{1,40}',value) and not re.search(r'\u6b66[\u4fe0\u4fa0]\u5927\u660e\u661f|[a-zA-Z]{12}|[0-9]{9}|^[\- ]',value) else ''

def project(key,raw,method,columns):
    dest=io.StringIO()
    w=csv.writer(dest,delimiter='\t',lineterminator='\n')
    def useful(k,t):
        if t!='string':return True
        return method in ('declared','prefix') and not re.search('text|story|dialogue|narrative|chat|login|report|mail',key) and bool(re.search(r'Name$|^Title$|^MissionDesc$|^TaskDesc$',k))
    selected=[(j,k,t) for j,(k,t) in enumerate(columns) if useful(k,t)]
    if not selected:
        require(all(t=='string' for k,t in columns),key)
        selected=[(j,k+'.Utf8Bytes','length') for j,(k,t) in enumerate(columns)]
    special={j:t for j,k,t in selected if t in ('float','double','string')}
    w.writerow(['Row',*[k for j,k,t in selected]])
    for row,items in enumerate(decode(raw,columns),1):
        for j,t in special.items():
            if t=='string':items[j]=public_text(items[j])
            else:
                require(math.isfinite(items[j]),key+' float')
                items[j]=format(items[j],'.9g' if t=='float' else '.17g')
        w.writerow([row,*[(len(items[j].encode('utf8')) if t=='length' else items[j]) for j,k,t in selected]])
    return dest.getvalue().encode('utf8'),len(selected)

def build(source,cache,out):
    old=prior()
    source_files=sorted(source.iterdir())
    require(len(source_files)==1326,'source files')
    widths=constructor_lengths(cache)
    layout=Layout(widths)
    catalog=[]; schemas={}; aliases={}; used=set()
    for f in source_files:
        key=f.name; b=f.read_bytes()
        magic,size,version,n,stamp=struct.unpack_from('>5I',b)
        require(magic==11759 and size==len(b) and n<=500000 and re.fullmatch('[a-z0-9_]+',key),key)
        part,_,stem=key.rpartition('_'); part=part or 'base'
        h=digest(b)
        method,i,cols=choose(key,b,layout) if n else ('empty',None,[])
        require(method!='unresolved',key)
        if not n:require(size==20,key)
        decl=layout.names.get(i,'')
        if i:used.add(i)
        schemaid=digest(json.dumps(cols,ensure_ascii=True,separators=(',',':')).encode())[:16]
        schemas[schemaid]=cols
        alias=(h,schemaid,method)
        if alias in aliases:
            name,target,d,count=aliases[alias]
        else:
            if n:payload,count=project(key,b,method,cols)
            else:payload,count=b'Row\n',0
            target='rows/'+key+'.tsv'
            if len(payload)>220000:
                target+='.gz'
                payload=gzip.compress(payload,compresslevel=6,mtime=0)
            name=key; d=digest(payload)
            (out/'rows').mkdir(exist_ok=True,parents=True)
            (out/target).write_bytes(payload)
            aliases[alias]=(name,target,d,count)
        catalog.append([key,part,stem,n,len(b),h,method,i or '',decl,schemaid,len(cols),count,name,target,d,'|'.join(sorted(old[key]))])
    write(out/'catalog.tsv','Resource Variant Stem Rows Bytes SourceSHA256 Reading TypeID Type Schema Columns ExportedColumns StoredAs Output OutputSHA256 PriorReferences',catalog)
    write(out/'columns.tsv','Schema Ordinal Field Storage',([sid,j,k,t] for sid,cols in sorted(schemas.items()) for j,(k,t) in enumerate(cols,1)))
    write(out/'arrays.tsv','TypeID Type Ctor Widths',[[i,layout.names[i],m,','.join(map(str,w))] for i,(m,w) in sorted(widths.items()) if i in layout.names and (i in used or layout.names[i].startswith(('BattleCore.','ResDef.')))])
    for mode,num in sorted(Counter(r[6] for r in catalog).items()):
        print(mode,num,sum(r[3] for r in catalog if r[6]==mode))
    print('unique resources',len({r[5] for r in catalog}),'outputs',len(aliases),'older references',sum(bool(r[-1]) for r in catalog))
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--init',type=Path)
    p.add_argument('--raw',type=Path,required=True)
    p.add_argument('--cache',type=Path,required=True)
    p.add_argument('--out',type=Path,required=True)
    a=p.parse_args()
    if a.init:unpack(a.init,a.raw)
    build(a.raw,a.cache,a.out)
