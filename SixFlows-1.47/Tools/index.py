"""Bind selected method IDs to the source revision. Requires the parent research repository."""
import csv,json,gzip,sys,hashlib,argparse
from collections import Counter,defaultdict
from pathlib import Path
here=Path(__file__).resolve().parents[1]
ev=here/'Evidence'
meta=here.parent/'Unity/Reference/Metadata'
atlas=here.parent/'SystemAtlas-1.47'
def read(path):
    with (gzip.open if path.suffix=='.gz' else open)(path,'rt',encoding='utf8',newline='') as f:yield from csv.DictReader(f,delimiter='\t')
def write(name,head,rows):
    with (ev/name).open('w',encoding='utf8',newline='') as h:
        w=csv.writer(h,delimiter='\t',lineterminator='\n')
        w.writerow(head.split());w.writerows(rows)
def build(raw,logic,inventory):
    info=json.loads(inventory.read_text(encoding='utf8'))
    if info['metadata_sha256']!='fcf2ff98845a0a0f14a74e24fa50a8ebf4d253863acba1eb68e3edf35a86f620':raise ValueError('REA version')
    sources=list(read(atlas/'Tables/catalog.tsv'))
    if len(sources)!=1326 or len(list(raw.iterdir()))!=len(sources): raise ValueError('count')
    for x in sources:
        if hashlib.sha256((raw/x['Resource']).read_bytes()).hexdigest()!=x['SourceSHA256']:raise ValueError(x['Resource'])
    methods=defaultdict(set)
    for f in sorted(ev.glob('*/methods.txt')):
        for n in f.read_text().split():methods[n].add(f.parent.name)
    who={x['MethodID']:x for x in read(logic/'methods.tsv')}
    sig={x['MethodID']:x for x in read(meta/'methods.tsv') if x['MethodID'] in methods}
    older=set()
    for p in ('DailyActivity-1.47','MissionActions-1.47'):
        older.update(r['MethodID'] for r in read(here.parent/p/'Evidence/methods.tsv'))
    older.update(r['MethodID'] for r in read(atlas/'Logic/focus-methods.tsv'))
    output=[]; f='';direct=[]; validated=0
    branches=defaultdict(list)
    for r in read(logic/'calls.tsv.gz'):
        if r['Caller'] in methods:branches[r['Caller']].append(r)
    for m in sorted(methods,key=int):
        row=who[m]; status=row['Status']
        if row['TypeID']!=sig[m]['TypeID']:raise ValueError('owner')
        if row['File']:
            if f!=row['File']:
                f=row['File']
                with gzip.open(logic/f,'rt',encoding='utf8') as fd:lines=fd.read().splitlines()
            a=int(row['StartLine'])
            if not lines[a-1].startswith('; '+m+'  ') or not lines[a].startswith('L0000 '):raise ValueError(m)
            for b in branches[m]:
                label=b['Label'];target=b['Callee']
                if not lines[a+int(label[1:])].endswith('@M'+target):raise ValueError((m,label))
                to=who.get(target,{})
                direct.append([m,label,b['Op'],target,to.get('Owner',''),to.get('Method','')])
            validated+=1
        output.append([m,'|'.join(sorted(methods[m])),row['TypeID'],row['Owner'],sig[m]['Signature'],status,
            row['Instructions'],row['File'],row['StartLine'],int(m in older)])
    write('Methods.tsv','MethodID Topics TypeID Owner Signature Status Instructions AtlasListing HeaderLine PriorFocus',output)
    write('Branches.tsv','Caller Label Op Callee Owner Method',direct)
    types={x['TypeID']:x['FullName'] for x in read(meta/'types.tsv')}
    keep={'7923','7925','7926','10382','10453','10454','8577','8578','909'}
    fields=[]
    for r in read(meta/'fields.tsv'):
        t=r['TypeID'];slot=r['OffsetHex']
        if t in keep or t=='10492' and slot in ('0x40','0x48') or (t=='948' and slot in ('0x248','0x250','0x270')):
            fields.append([r['FieldID'],t,types[t],slot,r['Signature']])
    write('State/Fields.tsv','FieldID TypeID Owner Offset Signature',fields)
    summary=dict(metadataVersion=info['metadata_version'],metadataTypes=info['type_count'],matchingNames=len(info['matches']),
        tablesRechecked=len(sources),methods=len(methods),body=validated,status=Counter(x[5] for x in output),
        directBranches=len(direct),outsidePriorFocus=len(methods.keys()-older),instructions=sum(int(x[6]) for x in output),
        topics=Counter(t for ts in methods.values() for t in ts))
    (ev/'Summary.json').write_text(json.dumps(summary,indent=2,sort_keys=True)+'\n',encoding='utf8')
    print(summary)
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--raw',type=Path,required=True);a.add_argument('--inventory',type=Path,required=True);a.add_argument('--logic',type=Path,default=atlas/'Logic');p=a.parse_args()
    build(p.raw,p.logic,p.inventory)
