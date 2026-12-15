"""Find a method by M number, display its listing, or search method names."""
import argparse,csv,gzip,itertools,re
from pathlib import Path
root=Path(__file__).resolve().parents[1]/'Logic'
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('query',help='M number or part of a class or method name')
p.add_argument('--line',default=0,type=int,help='first instruction number')
p.add_argument('--count',default=48,type=int,help='number of instructions or hits')
a=p.parse_args()
if a.line<0 or a.count<=0:p.error('invalid range')
q=a.query.strip().lower()
mid=q.removeprefix('m') if re.fullmatch(r'm?\d+',q) else None
hits=0
with (root/'methods.tsv').open(encoding='utf8') as f:
    for r in csv.DictReader(f,delimiter='\t'):
        key=r['Owner']+'::'+r['Method']
        if mid is not None:
            if mid!=r['MethodID']:continue
        elif q not in key.lower():continue
        print('M'+r['MethodID'],key,r['Status'],r['Instructions'])
        hits+=1
        if mid is not None:
            if r['File']:
                start=int(r['StartLine'])
                with gzip.open(root/r['File'],'rt',encoding='utf8') as lines:
                    first=start+a.line; last=start+int(r['Instructions'])
                    print(''.join(itertools.islice(lines,first,min(last,first+a.count))),end='')
            break
        if hits>=a.count:break
if not hits:raise SystemExit('No matching method in the published index')
