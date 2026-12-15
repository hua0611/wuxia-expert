"""Offline checks for the downloaded study. Does not need the private input files."""
from pathlib import Path
import csv,sys,subprocess,hashlib,json,re
from collections import Counter,defaultdict
base=Path(__file__).resolve().parents[1]
ev=base/'Evidence'
def need(ok,msg):
    if not ok:raise ValueError(msg)
def read(f):
    with (ev/f).open(encoding='utf8',newline='') as h:return list(csv.DictReader(h,delimiter='\t'))
def run(p):
    subprocess.run([sys.executable,'-I',str(p)],cwd=base,check=True)
def main():
    count=0
    for line in (base/'Checks/SHA256SUMS').read_text(encoding='utf8').splitlines():
        h,p=line.split('  ',1)
        f=(base/p).resolve()
        need(base in f.parents and hashlib.sha256(f.read_bytes()).hexdigest()==h,p)
        count+=1
    print('File digests verified',count,flush=True)
    for name in ('scene','reward_flags','missions'):run(base/'Tools'/(name+'.py'))
    for f in sorted(ev.glob('*/extract.py')):run(f)
    s=json.loads((ev/'Summary.json').read_text(encoding='utf8'))
    topics=defaultdict(set)
    for file in ev.glob('*/methods.txt'):
        for m in file.read_text(encoding='utf8').split():topics[m].add(file.parent.name)
    methods={r['MethodID']:r for r in read('Methods.tsv')}
    need(set(topics)==set(methods) and len(methods)==s['methods'],'method coverage')
    need(s['status']==Counter(x['Status'] for x in methods.values()),'status')
    need(sum(int(x['Instructions']) for x in methods.values())==s['instructions'],'instructions')
    for m,x in methods.items():
        need(topics[m]==set(x['Topics'].split('|')) and (int(x['Instructions'])>0)==(x['Status']=='body'),m)
    branches=read('Branches.tsv')
    need(len(branches)==s['directBranches'],'branch count')
    for b in branches:
        need(0<=int(b['Label'][1:])<int(methods[b['Caller']]['Instructions']) and b['Op'] in ('b','bl'),b)
    sites={(r['Caller'],r['Label'],r['Callee']) for r in branches}
    for call in [('5597','L0009','5598'),('5598','L0078','9453'),('5598','L0089','8084'),('5613','L0066','9457'),
                 ('8837','L0062','8790'),('8838','L0062','8793'),('8859','L0062','8825'),('10054','L0058','9709')]:
        need(call in sites,call)
    ports=read('Native/Ranges.tsv');cases=read('Native/Vectors.tsv')
    need(Counter(x['MethodID'] for x in cases)=={r['MethodID']:int(r['Cases']) for r in ports},'case map')
    need(len(ports)==12 and len(cases)==2815 and sum(x['Mode']=='leaf' for x in ports)==8,'method windows')
    for p in ports:
        need(0<=int(p['First'])<=int(p['Last'])<int(methods[p['MethodID']]['Instructions']),p)
    for p in base.rglob('*.md'):
        if 'obj' in p.parts:continue
        for dst in re.findall(r'\]\(([^#) ]+)',p.read_text(encoding='utf8')):
            if not dst.startswith('https://'):need((p.parent/dst).exists(),(p,dst))
    print('Verified',len(methods),'methods,',len(branches),'direct branches and',len(cases),'ARM64 reference results')
if __name__=='__main__':main()
