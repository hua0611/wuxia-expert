"""Offline acceptance checks. Only standard-library Python is needed for a release."""
import sys,csv,json,gzip,subprocess,hashlib,re
from pathlib import Path
from collections import Counter,defaultdict
root=Path(__file__).resolve().parents[1]
def require(ok,msg):
    if not ok:raise RuntimeError(msg)
def read(n):
    with (root/n).open(encoding='utf8',newline='') as f:yield from csv.DictReader(f,delimiter='\t')
def sha(f):
    return hashlib.sha256(f.read_bytes()).hexdigest()
def archives():
    checked=set()
    for line in (root/'Checks/SHA256SUMS').read_text(encoding='utf8').splitlines():
        h,name=line.split('  ',1)
        file=(root/name).resolve()
        require(root in file.parents and file.is_file() and name not in checked and sha(file)==h,name)
        checked.add(name)
    require({'Reader.html','Tools/check.py','Logic/methods.tsv','Coverage/summary.json'}<=checked,'manifest')
    print('Verified',len(checked),'file hashes',flush=True)
def tables(s):
    cat={x['Resource']:x for x in read('Tables/catalog.tsv')}
    require(len(cat)==s['tables']==1326 and sum(int(x['Rows']) for x in cat.values())==s['rows']==1783228,'table totals')
    hashes={x['SourceSHA256'] for x in cat.values()}
    require(len(hashes)==s['sourceHashes']==963 and s['hashesWithoutPriorReference']==len(hashes-{r['SourceSHA256'] for r in cat.values() if r['PriorReferences']}),'hash totals')
    gaps={x['SourceSHA256'] for x in read('Coverage/table-gaps.tsv')}
    require(gaps==hashes-{r['SourceSHA256'] for r in cat.values() if r['PriorReferences']},'unmatched sources')
    require(Counter(r['Reading'] for r in cat.values())==s['readings'],'modes')
    for p in root.glob('*/[Ss]ources.tsv'):
        for r in read(p):require(r['SHA256'] in hashes,p)
    schemas=defaultdict(list)
    for r in read('Tables/columns.tsv'):schemas[r['Schema']].append(r['Field'])
    seen=set()
    for name,r in cat.items():
        source=cat[r['StoredAs']]
        for k in ['Rows','Schema','SourceSHA256','Reading','Output','OutputSHA256','ExportedColumns']:
            require(r[k]==source[k],(name,k))
        p=root/'Tables'/r['Output']
        if p in seen:continue
        seen.add(p)
        require(sha(p)==r['OutputSHA256'],name)
        cols=schemas[r['Schema']]
        require(len(cols)==int(r['Columns']),name)
        with (gzip.open if p.suffix=='.gz' else open)(p,'rt',encoding='utf8',newline='') as f:
            head=f.readline().rstrip('\n').split('\t')
            require(head[0]=='Row' and len(head)-1==int(r['ExportedColumns']),r['Resource'])
            seq=iter(cols)
            for k in head[1:]:require(k.removesuffix('.Utf8Bytes') in seq,(name,k))
            n=0
            for n,line in enumerate(f,1):
                require(line.startswith(str(n)+'\t') and line.count('\t')==len(head)-1,(name,n))
            require(n==int(r['Rows']),(name,n,r['Rows']))
    require(len(seen)==s['distinctOutputFiles'] and seen==set((root/'Tables/rows').iterdir()),'shared projections')
    print(len(seen),'projections verified',flush=True)
def logic(s):
    l=root/'Logic'
    calls=defaultdict(list)
    with gzip.open(l/'calls.tsv.gz','rt',encoding='utf8') as h:
        for r in csv.DictReader(h,delimiter='\t'):
            calls[r['Caller']].append((r['Label'],r['Op'],r['Callee']))
    require(sum(map(len,calls.values()))==s['Branches']==125990,'direct branches')
    methods={r['MethodID']:r for r in read('Logic/methods.tsv')}
    require(Counter(r['Status'] for r in methods.values())==s['methodStatus'],'methods')
    require(sum(r['Status']=='body' and not r['PriorBody'] for r in methods.values())==s['Additional'],'comparison')
    require(sum(int(r['Instructions']) for r in methods.values())==s['instructions'],'instructions')
    hits=list(read('Coverage/type-uses.tsv'))
    require(len(hits)==s['signatureLinks'] and len({x['Type'] for x in hits})==s['signatureTypes'],'type uses')
    for r in hits:
        m=methods[r['MethodID']]
        require(m['Owner']==r['Owner'] and m['Method']==r['Method'] and m['Status']=='body',r)
    topics=defaultdict(set)
    for f in root.glob('*/methods.txt'):
        for m in f.read_text(encoding='utf8').split():topics[m].add(f.parent.name)
    focus={r['MethodID']:r for r in read('Logic/focus-methods.tsv')}
    require(set(focus)==set(topics) and len(focus)==s['selectedMethods']==865,'focus')
    for m,r in focus.items():
        require(methods[m]['Topic']==r['Topic']=='|'.join(sorted(topics[m])) and r['Status']==methods[m]['Status'],m)
    file=''; files=set(); pos=0
    for m,r in methods.items():
        if not r['File']:
            require(not r['StartLine'] and not int(r['Instructions']) and r['Status']!='body',m)
            continue
        if r['File']!=file:
            file=r['File']; files.add(l/file)
            with gzip.open(l/file,'rt',encoding='utf8') as f:lines=f.read().splitlines()
            pos=0
        start=int(r['StartLine']); size=int(r['Instructions'])
        require(start==pos+1 and lines[pos]=='; '+m+'  '+r['Owner']+'::'+r['Method'],m)
        require(lines[start].startswith('L0000  ') and lines[start+size-1].startswith('L%04d  '%(size-1)),m)
        for label,op,dest in calls.get(m,[]):
            k=int(label[1:]); line=lines[start+k]
            require(k<size and line.split()[:2]==[label,op] and line.endswith('@M'+dest),(m,label))
        pos=start+size+1
    require(files==set((l/'asm').iterdir()) and set(calls)<=set(methods),'listing range')
    for r in read('Logic/focus.tsv'):
        require(r['Caller'] in focus and (r['Label'],r['Op'],r['Callee']) in calls[r['Caller']],r)
    literals=Counter()
    for r in read('Logic/literals.tsv'):
        require(any(y[0]==r['CallLabel'] and y[2]==r['TargetID'] for y in calls[r['MethodID']]),r)
        literals[r['Kind'],r['Value']]+=1
    for file,key,total in [('functions','FuncID',334),('activities','ActivityType',402),('params','ParamID',324),('red','RedID',568)]:
        rr=list(read('Coverage/'+file+'.tsv'))
        require(len(rr)==total and all(int(r['LiteralSites'])==literals[key,r[key]] for r in rr),file)
    groups={r['FuncID']:(r['FuncName'],r['Category']) for r in read('Directory/groups.tsv')}
    require(len(groups)==334 and len({v for k,v in groups.values()})==25,'categories')
    require(groups=={r['FuncID']:(r['FuncName'],r['Category']) for r in read('Coverage/functions.tsv')},'category links')
    require({r['WayID'] for r in read('Functions/ways.tsv') if not r['HandlerID']}=={'301','302','313','410','411'},'unresolved ways')
    require(sum(r['PriorRoute']=='0' for r in read('Functions/missions.tsv'))==9,'additional routes')
    print(len(methods),'methods checked, including',s['Body'],'listings',flush=True)
if __name__=='__main__':
    archives()
    s=json.loads((root/'Coverage/summary.json').read_text(encoding='utf8'))
    tables(s)
    logic(s)
    for topic in ['Functions','Growth','Inventory','Community','Home','Modes','Composites','Waves']:
        subprocess.run([sys.executable,'-I',str(root/topic/'extract.py')],cwd=root,check=True)
    print('Offline verification passed')
