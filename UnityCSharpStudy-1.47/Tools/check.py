"""Check method IDs, instruction ranges, Unity GUIDs and local links. Standard library, Python 3.10+."""
import csv, pathlib, re, collections
from pathlib import Path
root=Path(__file__).resolve().parents[1]
def read(name):
    return (root/name).read_text(encoding='utf8')
def rows(name):
    return list(csv.DictReader(read('Evidence/'+name+'.tsv').splitlines(),delimiter='\t'))
def check(value, label):
    if not value: raise ValueError(label)
def data():
    records=rows('map')
    signatures={r['MethodID']:r for r in rows('declarations')}
    ids=set()
    for r in records:
        mid=r['MethodID']
        check(mid not in ids, mid)
        ids.add(mid)
        check(all(signatures[mid][key]==r[key] for key in ('TypeID','Signature')),mid)
        src=read(r['Source']).splitlines()
        first=int(r['Line'])-1
        n=int(r['Instructions'])
        check(src[first].strip()==f'// M{mid} L0000-L{n-1:04}', 'C# anchor '+mid)
        asm=read(r['Listing']).splitlines()
        start=int(r['ListingLine'])-1
        check(asm[start].startswith('; '+mid+' '),mid)
        body=asm[start+1:start+n+1]
        check(len(body)==n and all(s.startswith('L%04d '%j)for j,s in enumerate(body)), 'instructions '+mid)
        # C# snippets have a common indentation of eight spaces. End on the method's
        # closing brace or the first complete expression-bodied member.
        stop=first
        opened=False
        for k in range(first+1,len(src)):
            code=src[k].split('//')[0].strip()
            if '{' in code: opened=True
            if code and ((not opened and code.endswith(';')) or src[k].split('//')[0].rstrip()=='        }' or ('{' in code and code.endswith('}'))):
                stop=k+1
                break
        check(stop>first and not any(re.match(r'\s*// M\d+ L0000-',s)for s in src[first+1:stop]),'body '+mid)
        r.update(code='\n'.join(line[8:] for line in src[first:stop]),asm='\n'.join(body))
    check(len(records)==117 and len({r['TypeID'] for r in records})==17,'coverage')
    return records

def verify():
    records=data()
    print(len(records),'methods with',sum(int(r['Instructions'])for r in records),'instructions')
    print(dict(collections.Counter(r['Source'].split('/')[2] for r in records)))
    guids=set()
    for path in (root/'Assets').rglob('*'):
        if path.name.endswith('.meta') or path.name.startswith('.'): continue
        gid=re.search(r'^guid: ([a-f0-9]{32})$', read(str(path)+'.meta'),re.M)[1]
        check(gid not in guids, path)
        guids.add(gid)
    key='Assets/Study/OneSecond.unity'
    for ref,p in [(key,'Assets/Study/Player/StudyConsole.cs'),('ProjectSettings/EditorBuildSettings.asset',key)]:
        check(read(p+'.meta').splitlines()[1]in read(ref), ref)
    for md in [*root.glob('*.md'),*(root/'Notes').glob('*.md')]:
        for href in re.findall(r'\]\(([^)]+)\)',md.read_text(encoding='utf8')):
            if '://' not in href: check((md.parent/href.split('#')[0]).exists(), str(md)+' '+href)
    print('Checked',len(guids),'Unity GUIDs, scene and local links')
if __name__=='__main__':verify()
