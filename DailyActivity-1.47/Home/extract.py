"""Offline reader for the 1.47 home navigation evidence. No client or service runs."""
from pathlib import Path
import argparse,csv,hashlib,io,json,re,struct,zipfile
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
META=ROOT/'Unity/Reference/Metadata'
UI=ROOT/'data/1.47/combat'
WAY=ROOT/'Unity/Reference/Client/Progression/GetGoodsWayConfig.tsv'
HASHES={'base':'171fef3de14b912702d1e7ec25cdf3b68dd12bd4328ef72bf175a600c9adcf8a',
        'gat':'02c5d2aeb9fd9d6d8a36c9d716b81942c1e7723e0c97a3582bba8d55dfb22d62'}
def need(test,msg):
    if not test: raise ValueError(msg)
def sha(b): return hashlib.sha256(b).hexdigest()
def tsv(path):
    with path.open(encoding='utf8',newline='') as f: return list(csv.DictReader(f,delimiter='\t'))
def table(name,header,rows,save):
    s=io.StringIO()
    w=csv.writer(s,delimiter='\t',lineterminator='\n')
    w.writerow(header.split());w.writerows(rows)
    path=HERE/name
    if save:path.write_bytes(s.getvalue().encode())
    else:need(path.read_bytes()==s.getvalue().encode(),name)
def parse(raw,ver):
    need(sha(raw)==HASHES[ver],ver)
    magic,size,version,n,_=struct.unpack_from('>5I',raw)
    need((magic,size,version,n)==(11759,len(raw),1,334 if ver=='gat' else 333),'header')
    fields=[r['Signature'].split()[1:] for r in tsv(META/'fields.tsv') if r['TypeID']=='6784']
    p=20
    out=[]
    for _ in range(n):
        row=[]
        for typ,key in fields:
            need(typ in ['string','byte','uint'],typ)
            x=struct.unpack_from('>B' if typ=='byte' else '>I',raw,p)[0]
            p+=1 if typ=='byte' else 4
            if typ=='string':
                b=raw[p:p+x];p+=x
                need(not x or b[-1:]==b'\0',key)
                if key=='FuncName' and row[0] in [3,301,307,316,326,333,342,353,355,358,376,382,622,631,632,706,743,797]:row.append(b[:-1].decode('utf8'))
                elif key=='FuncName':row.append('-')
            else:row.append(x)
        out.append([ver]+row)
    need(p==len(raw),'end of table')
    return ['Variant']+[k for t,k in fields if t!='string' or k=='FuncName'],out
def from_apk(path,save):
    import UnityPy
    allrows=[]
    with zipfile.ZipFile(path) as z:
        for ver,prefix in [('base',''),('gat','gat_')]:
            blob=z.read('assets/ab/assets_resources_config_resbin_'+prefix+'funcopenconfig.bytes.ab')
            obj,=[o for o in UnityPy.load(blob).objects if o.type.name=='TextAsset']
            header,rows=parse(obj.read().m_Script.encode('utf8','surrogateescape'),ver)
            allrows.extend(rows)
    table('functions.tsv',' '.join(header),allrows,save)
def from_cache(path,save):
    import sys
    sys.path.insert(0,str(ROOT/'Unity/Tools'))
    from metadata_index import enum_i32,META_HASH
    raw=(path/'meta.dat').read_bytes()
    need(sha(raw)==META_HASH,'metadata')
    sec={s['name']:s for s in json.loads((path/'inventory.json').read_text('utf8'))['normalized_result']['sections']}
    vals=sec['fieldDefaultValues']
    base=sec['fieldAndParameterDefaultValueData']['offset']
    ids={i:off for i,t,off in struct.iter_unpack('<iii',raw[vals['offset']:vals['offset']+vals['size']]) if off>=0}
    wanted={1938:{28,29,30,40,41,42,43,44,45,152,153,31,32,33,188,202,268,286,508},
        6783:{3,301,307,316,326,333,342,353,355,358,376,382,622,631,632,706,743,797},
        6620:{10,56,83,85,20,44,86,124,222},4865:None,5607:None,4013:None}
    out=[]
    for row in tsv(META/'fields.tsv'):
        t=int(row['TypeID']);i=int(row['FieldID'])
        if t not in wanted or i not in ids or ' const ' not in row['Signature']:continue
        n=enum_i32(raw,base+ids[i])
        if wanted[t] is None or n in wanted[t]:out.append([t,i,*row['Signature'].split()[-2:],n])
    table('ids.tsv','TypeID FieldID Enum Name Value',out,save)
def paths(save):
    names=['GameMainUI','MainLevelPage','MissionAchieveUI','MissionPage','WeeklyMissionPage','SuperWelfareNewUI','NoviceSevenDaySignInUI','SevenDaySignInPage']
    pick=re.compile('Task|Mission|Activity|Tab|MiddleRight|RedNote|SignIn|Receive|RedNode|Box|btnGet|btnCantGet|NewServerDesc|textTime|btnClose|textActiveNum')
    index=csv.DictReader((UI/'ui-index.csv').read_text(encoding='utf-8-sig').splitlines())
    out=[]
    for record in index:
        name=record['Bundle'][20:-10]
        if name not in {x.lower() for x in names}: continue
        f=record['檔名'];line=int(record['行號'])
        entry=json.loads((UI/'ui'/f).read_text(encoding='utf8').splitlines()[line-1])
        need(entry['bundle']==record['Bundle'],'UI')
        for rect in entry['rects']:
            full=rect['path'];last=full.split('/')[-1]
            if '/' not in full or last.startswith('m_') and pick.search(last):
                out.append([name,f,line,full,rect['id'],*rect['AnchoredPosition'],*rect['SizeDelta']])
    need(len(set(r[0] for r in out))==len(names),'UI roots')
    table('ui.tsv','Prefab File Line Path RectID X Y WidthDelta HeightDelta',out,save)
def excerpt(src,save):
    lines=(src/'19519.asm').read_text(encoding='utf8').splitlines()
    pieces=['; M19519 RedNoteMgr.InitRelation - selected ranges']
    for a,b in [(2164,2295),(3648,3931)]:
        pieces.extend(lines[a+1:b+2])
    pieces+=['; M5595 HandleRoleLoginRes - selected call only',(src/'5595.asm').read_text().splitlines()[167]]
    b=('\n'.join(pieces)+'\n').encode()
    if save:(HERE/'relations.asm').write_bytes(b)
    else:need((HERE/'relations.asm').read_bytes()==b,'excerpt')
def verify():
    rows=tsv(HERE/'functions.tsv')
    constants=tsv(HERE/'ids.tsv')
    data={(x['Variant'],int(x['FuncID'])):x for x in rows}
    need(len(data)==len(rows)==667,'Func IDs')
    for v in HASHES:
        for f,level in [(301,5),(631,4),(632,7)]:
            need(int(data[v,f]['OpenLevel'])==level, (v,f))
    ids={(int(r['TypeID']),int(r['Value'])):r['Name'] for r in constants}
    need(ids[1938,40]=='RedTask' and ids[1938,29]=='RedSevenDaySignIn' and ids[1938,30]=='RedNoviceSevenDaySignIn','red enum')
    s=(HERE/'relations.asm').read_text().splitlines()
    blocks=[(2164,2295,40,[41,45,42,43,44]),(3648,3931,152,[28,29,153,31,32,33,188,202,268,286,508])]
    links=[]
    for lo,hi,parent,children in blocks:
        labels=[(int(x[1:5]),int(x.split('#')[1],16)) for x in s if x.startswith('L') and lo<=int(x[1:5])<=hi and re.search('mov +w1, #0x',x)]
        need([n for _,n in labels]==children+[parent],parent)
        links.extend((parent,ids[1938,parent],n,ids[1938,n],f'L{j:04d}',f'L{hi:04d}') for j,n in labels[:-1])
    table('red.tsv','ParentID Parent ChildID Child ValueLabel RegisterLabel',links,args.save)
    ways=tsv(HERE/'item-routes.tsv')
    if WAY.exists():need(ways==tsv(WAY),'item routes')
    need(len(ways)==146,'item route count')
    need(not any(int(r['FuncID']) in (301,307,382,631,632) for r in ways),'new way')
    print('Home',len(rows),'function rows,',len(constants),'enum entries,',len(links),'red links,',len(tsv(HERE/'ui.tsv')),'UI nodes,',len(ways),'item routes checked')
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--save',action='store_true');p.add_argument('--verify-only',action='store_true');p.add_argument('--init-apk',type=Path)
    p.add_argument('--cache',type=Path);p.add_argument('--asm-dir',type=Path)
    args=p.parse_args()
    need(not (args.save and args.verify_only),'incompatible arguments')
    if args.init_apk:from_apk(args.init_apk,args.save)
    if args.cache:from_cache(args.cache,args.save)
    if args.asm_dir:excerpt(args.asm_dir,args.save)
    if (UI/'ui-index.csv').exists() and (UI/'ui').is_dir():paths(args.save)
    verify()
    files=['functions.tsv','ids.tsv','ui.tsv','red.tsv','relations.asm','item-routes.tsv']
    table('hashes.tsv','File SHA256',[(x,sha((HERE/x).read_bytes())) for x in files],args.save)
