"""Check exported files without external packages, game files or a network."""
from hashlib import sha256
import re
import subprocess
import sys
from build import BASE, SYS, KEYS, DISPLAY, require, rows, selection


def verify():
    ev=BASE/'Evidence'
    records=list(rows(ev/'methods.tsv'))
    methods={int(r['MethodID']):r for r in records}
    require(len(records)==len(methods)==301 and {k:r['Topic'] for k,r in methods.items()}==selection(),'selection')
    filecache={}; code={}
    for i,r in methods.items():
        file=ev/r['Listing']
        if file not in filecache: filecache[file]=file.read_text(encoding='utf-8').splitlines()
        start=int(r['StartLine']); length=int(r['Instructions'])
        lines=filecache[file]
        require(lines[start-1].startswith('; %d  '%i),i)
        code[i]=lines[start:start+length]
        require(len(code[i])==length and all(x.startswith('L%04d  '%j) for j,x in enumerate(code[i])),i)
    edges=set()
    for c in rows(ev/'calls.tsv'):
        a=int(c['Caller']); b=int(c['Callee']); j=int(c['Label'][1:])
        actual=code[a][j]
        require(actual.split()[1]==c['Op'] and actual.endswith('@M'+str(b)),c)
        require(bool(int(c['HasBody']))==(b in methods),c)
        edges.add((a,j,b))
    expected={(a,k,int(m[1])) for a,body in code.items() for k,line in enumerate(body)
              if (m:=re.fullmatch(r'L\d+\s+b[l]?\s+.*@M(\d+)',line))}
    require(edges==expected and len(edges)==1053,'edge completeness')
    updates={(int(c['Caller']),int(c['Label'][1:]),int(c['Callee'])) for c in rows(ev/'updates.tsv')}
    require(updates=={(8837,62,8790),(8838,62,8793),(8859,62,8825)} and updates<=edges,'updates')
    require({(int(c['Caller']),int(c['Callee'])) for c in rows(BASE/'Checkout/display.tsv')}
            =={(a,b) for a,targets in DISPLAY.items() for b in targets},'display references')
    handlers={}
    for row in rows(BASE/'Routes/handlers.tsv'):
        key=int(row['Key']); method=int(row['HandlerID'])
        handlers[key]=method
        require(code[11994][int(row['StoreLabel'][1:])].endswith('#'+row['Offset']+']'),row)
        require(code[11994][int(row['KeyLabel'][1:])].endswith('#'+hex(key)),row)
        require('b__3_'+row['Delegate'].split('_')[-1]+'(' in methods[method]['Signature'],row)
    require(set(handlers)==KEYS,'handler keys')
    missions=list(rows(BASE/'Routes/missions.tsv'))
    require(len(missions)==11 and {int(r['MissionID']):r['Topic'] for r in missions}==SYS,'requested IDs')
    require(all(int(r['HandlerID'])==handlers[int(r['Key'])] for r in missions),'routes')
    require([sum(int(r['ActiveDegree']) for r in missions if r['MissionType']==str(i)) for i in (0,1)]==[180,160],'degree')
    for doc in (BASE/'README.md', *BASE.glob('*/README.md')):
        for link in re.findall(r'\]\(([^)]+)\)',doc.read_text(encoding='utf-8')):
            if '://' in link: continue
            rel,_,anchor=link.partition('#')
            path=doc.parent/rel
            require(path.exists(),link)
            if anchor.startswith('L'):
                require(0<int(anchor[1:])<=len(path.read_text(encoding='utf-8').splitlines()),link)
    print(f'Checked {len(methods)} bodies with {sum(map(len,code.values()))} instructions, {len(edges)} branches, 11 missions and 8 handlers.')


if __name__=='__main__':
    for module in ('Travel','Social','Arena','Books','Timed','Rewards'):
        subprocess.run([sys.executable, str(BASE/module/'extract.py')],cwd=BASE,check=True)
    verify()
    digest=(BASE/'Checks/SHA256SUMS').read_text(encoding='utf-8').splitlines()
    for line in digest:
        checksum,name=line.split('  ',1)
        require(sha256((BASE/name).read_bytes()).hexdigest()==checksum,name)
    print(len(digest),'published files match SHA-256.')
