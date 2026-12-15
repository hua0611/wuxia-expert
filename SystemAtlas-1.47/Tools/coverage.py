"""Join 1.47 gameplay identifiers. Run after the per-topic extracts, tables.py and logic.py."""
from pathlib import Path
import argparse,sys,struct,json,re
from collections import Counter,defaultdict
from tables import HERE,REPO,META,require,read,write,digest
from logic import omit
OUT=HERE/'Coverage'

def enums(cache):
    sys.path.insert(0,str(REPO/'Unity/Tools'))
    from metadata_index import META_HASH,enum_i32
    raw=(cache/'meta.dat').read_bytes()
    require(digest(raw)==META_HASH,'metadata version')
    inv=json.loads((cache/'inventory.json').read_text('utf8'))['normalized_result']
    sec={s['name']:s for s in inv['sections']}
    data=sec['fieldAndParameterDefaultValueData']['offset']; tab=sec['fieldDefaultValues']
    offsets={i:data+p for i,t,p in struct.iter_unpack('<iii',raw[tab['offset']:tab['offset']+tab['size']]) if p>=0}
    types={r['TypeID']:r for r in read(META/'types.tsv') if r['Kind']=='enum' and (
        r['Assembly'] in ('GameLogic.dll','BattleCore.dll') or
        r['FullName'].startswith(('ResDef.','MiniGame_','Framework_GZXH.','C4Game.')))}
    int32=set()
    for r in read(META/'fields.tsv'):
        t=r['TypeID']; f=int(r['FieldID']); signature=r['Signature']
        if t not in types:continue
        owner=types[t]['FullName']
        if signature=='public int value__':int32.add(t)
        if t in int32 and ' const ' in signature and f in offsets:
            name=signature.split()[-1]
            if not omit.search(owner+'.'+name) or t in ('6785','15299','6620','1938'):
                yield types[t]['Assembly'],t,owner,f,name,enum_i32(raw,offsets[f])

def join(it):
    return '|'.join(dict.fromkeys(str(x) for x in it))
def rows(name):
    return list(read(HERE/(name+'.tsv')))
def run(cache):
    data=list(enums(cache))
    write(OUT/'enums.tsv','Assembly TypeID Enum FieldID Name Value',data)
    enum=defaultdict(list)
    for a,t,o,f,n,v in data:enum[t,str(v)].append(n)
    for r in read(META/'enums.tsv'):
        if r['TypeID']=='15299':require(r['Name'] in enum['15299',r['Int32']],'param label')
    target=defaultdict(list)
    for r in rows('Logic/literals'):target[r['Kind'],r['Value']].append(r)
    def refs(kind,v):
        rr=target[kind,str(v)]
        return [len(rr),join(x['MethodID'] for x in rr)]
    prev={(r['Variant'],r['FuncID']):r for r in rows('../DailyActivity-1.47/Home/functions')}
    directory={x['FuncID']:x for x in rows('Directory/groups')}
    oldkeys={x['Key'] for x in rows('../MissionActions-1.47/Routes/handlers')}
    functions=[]
    ways=rows('Functions/ways')
    for r in rows('Functions/functions'):
        if r['Variant']!='gat':continue
        v=r['FuncID']; old=prev['gat',v]['FuncName']
        require(r['FuncName']==directory[v]['FuncName'],'directory mismatch '+v)
        routes=[w for w in ways if w['FuncID']==v]
        functions.append([v,r['FuncName'],directory[v]['Category'],int(old!='-'),int(any(w['Key'] in oldkeys for w in routes)),
            r['EnumName'],r['OpenLevel'],r['OpenSvrDayCnt'],r['ParentFuncID'],r['ParentName'],r['WayIDs'],r['CheckWayIDs'],
            r['RelatedMissionIDs'],*refs('FuncID',v)])
    write(OUT/'functions.tsv','FuncID FuncName Category PriorNamed PriorWayKey EnumName OpenLevel OpenSvrDayCnt ParentFuncID ParentName WayIDs CheckWayIDs RelatedMissionIDs LiteralSites MethodIDs',functions)
    act=[]
    for r in rows('../DailyActivity-1.47/Activity/activity-types'):
        if r['TypeID']!='6620':continue
        v=r['Value']
        require(r['Name'] in enum['6620',v],'activity')
        act.append([v,r['Name'],r['FieldID'],*refs('ActivityType',v),join(w['WayID'] for w in ways if v in w['ActivityTypes'].split('|'))])
    write(OUT/'activities.tsv','ActivityType Name FieldID LiteralSites MethodIDs WayIDs',act)
    red=[[v,n,f,*refs('RedID',v)] for a,t,o,f,n,v in data if t=='1938']
    write(OUT/'red.tsv','RedID Name FieldID LiteralSites MethodIDs',red)
    cfg=rows('Tables/catalog')
    files={r['Resource']:HERE/'Tables'/r['Output'] for r in cfg}
    def params(k):
        values=list(read(files[k+'funcparamconfig']))
        d={r['FuncID']:r['FuncVal'] for r in values}
        require(len(values)==len(d)==324,k)
        return d
    gat=params('gat_'); fp=params('fp_')
    require(gat==params('') and gat.keys()==fp.keys(),'param tables')
    table=[]
    for v in sorted(gat,key=int):
        val=int(fp[v])/2**32
        table.append([v,join(enum['6785',v]),join(enum['15299',v]),gat[v],fp[v],format(val,'.17g'),int(float(gat[v])==val),*refs('ParamID',v)])
    write(OUT/'params.tsv','ParamID ResDef BattleCore GatFloat FixedRaw FixedDiv2Pow32 EqualAsNumber LiteralSites MethodIDs',table)
    types=rows('Logic/types')
    names=defaultdict(list)
    for r in types:
        if r['Type']!='(omitted)':names[r['Type'].split('.')[-1]].append(r)
    ui=[]
    for r in json.loads((REPO/'Unity/Reference/Layouts/index.json').read_text(encoding='utf8'))['rows']:
        if r['category']!='ui' or omit.search(r['name']):continue
        hits=names[r['name']]
        ui.append([r['line'],r['name'],r['count'],len(hits),join(x['TypeID'] for x in hits),sum(int(x['Body']) for x in hits)])
    write(OUT/'ui.tsv','LayoutIndex Name NodeCount NameMatches TypeIDs Bodies',ui)
    methods=rows('Logic/methods')
    hashes={r['SourceSHA256'] for r in cfg}
    oldhashes={r['SourceSHA256'] for r in cfg if r['PriorReferences']}
    # Join types by a whole identifier in the signature. Names alone do not prove table reads.
    byhash=defaultdict(list)
    for r in cfg:byhash[r['SourceSHA256']].append(r)
    sources=defaultdict(list)
    for file in sorted(HERE.glob('*/[Ss]ources.tsv')):
        for r in read(file):
            require(r['SHA256'] in byhash,file)
            sources[r['SHA256']].append(file.parent.name)
    backlinks=defaultdict(list)
    public={r['MethodID']:r for r in methods if r['Status']=='body'}
    labels={r['Type'] for r in cfg if r['Type'] and r['Reading'] in ('declared','prefix')}
    for m in read(META/'methods.tsv'):
        if m['MethodID'] not in public:continue
        for label in sorted(set(re.findall(r'[A-Za-z_][\w.]*',m['Signature']))&labels):
            backlinks[label].append(m['MethodID'])
    links=[]
    for label,mids in sorted(backlinks.items()):
        for mid in mids:
            r=public[mid]
            links.append([label,mid,r['Owner'],r['Method'],r['Topic']])
    write(OUT/'type-uses.tsv','Type MethodID Owner Method Focus',links)
    gaps=[]
    for h,rr in byhash.items():
        if h in oldhashes:continue
        matches=join(z for x in rr if x['Reading'] in ('declared','prefix') for z in backlinks.get(x["Type"],()))
        gaps.append([join(x['Resource'] for x in rr),rr[0]['Rows'],join(x['Reading'] for x in rr),
            join(x['Type'] for x in rr if x['Type']),join(sources[h]),matches,join(x['Output'] for x in rr),h])
    write(OUT/'table-gaps.tsv','ResourceNames Rows Readings Types CurrentTopics SignatureMethods Outputs SourceSHA256',gaps)
    report=dict(signatureTypes=len(backlinks),signatureLinks=len(links),reference='5a36b5cde3b4d5a65a542b05b470d7521770475b',
       functions=len(functions),previousNames=sum(x[3] for x in functions),previousWayKeyMatches=sum(x[4] for x in functions),
       funcWithLiteral=sum(bool(x[-2]) for x in functions),activityLabels=len(act),activityWithLiteral=sum(bool(x[3]) for x in act),
       redLabels=len(red),params=len(table),paramsLabelled=sum(bool(x[1]) for x in table),
       paramWithLiteral=sum(bool(x[-2]) for x in table),enumMembers=len(data),enumTypes=len(set(x[1] for x in data)),
       scopedUI=len(ui),uiWithNameMatch=sum(bool(x[3]) for x in ui),
       tables=len(cfg),sourceHashes=len(hashes),priorReferenceFiles=sum(bool(r['PriorReferences']) for r in cfg),
       hashesWithoutPriorReference=len(hashes-oldhashes),rows=sum(int(x['Rows']) for x in cfg),
       distinctOutputFiles=len(set(x['Output'] for x in cfg)),readings=Counter(x['Reading'] for x in cfg),
       selectedMethods=len(rows('Logic/focus-methods')),methodStatus=Counter(x['Status'] for x in methods),
       instructions=sum(int(x['Instructions']) for x in methods),
       **{k:sum(int(x[k]) for x in types) for k in list(types[0])[3:]})
    s=json.dumps(report,ensure_ascii=False,indent=2)
    (OUT/'summary.json').write_text(s+'\n',encoding='utf8')
    print(s)
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--cache',type=Path,required=True)
    run(p.parse_args().cache)
