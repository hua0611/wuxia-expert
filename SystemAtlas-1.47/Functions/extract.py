"""Read and cross-check the two 1.47 feature tables, item routes and daily/weekly task jumps."""
import argparse
import csv
from collections import defaultdict
from hashlib import sha256
import json
from pathlib import Path
import re
import struct
import sys
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
SOURCE = {
    'base': ('funcopenconfig', 333, '171fef3de14b912702d1e7ec25cdf3b68dd12bd4328ef72bf175a600c9adcf8a'),
    'gat': ('gat_funcopenconfig', 334, '02c5d2aeb9fd9d6d8a36c9d716b81942c1e7723e0c97a3582bba8d55dfb22d62'),
    'ways': ('gat_getgoodswayconfig', 146, 'a120f4573f4ebb8edb7493e9fdca33608f0ab14a3d941f2e3e7c73d01d1f8877'),
    'missions': ('gat_missionconfig', 20, 'da026360df791a5352e47ec213e17c543d730b44cb3179f78a1df6c2f6a42d15'),
}
# Other tables with explicit jump references. Preserve their separate key spaces.
AUX = {
    'AchieveBaseConfig': (345, 'db5923487681db0a80c843a24ab8a4bb605b8bc6326086e2a0d02d11abb5b7ba',
                          'iIssBIBiiiiiIIIIBI', 1, 2, -1),
    'StrengthenWaysConfig': (5, 'a28c5b0439a17c338f0b5d8508885f71192d5ebe6665edb21f3b96b493ca75c0',
                            'BIssi', 1, 2, -1),
    'ModTaskConfig': (436, '94fb8834472e3afe99b92efbd1524c11a61d21052a28add50353798632f16319',
                      'BIsIIIBiiiiiII', 1, 2, 3),
    'SoulFormationBaseConfig': (3, 'd1f1deb202e6b6f7de690883e61b5e89744a8cdebbe607494eb7c54ed9babff6',
                                'IsIfssffIBBIBsIIssI', 0, 1, -1),
    'TeamChallengeAchievemenTaskConfig': (58, '234c0d406cfcce46416b83551db691120628e2fe488065ae1a45cb8b6181d924',
                                         'iIssBiiiiiIIBI', 1, 2, -1),
    'YueKaTaskConfig': (0, '9572ac6d783cc205fbeb5b5a55f82f89b5a0db209b869fb76b8a5789e025ae5e',
                        'IsiiiiiIIII', 0, 1, -1),
}
SOURCE.update({k:('gat_'+k.lower(),v[0],v[1]) for k,v in AUX.items()})
SOURCE['GoodsConfig'] = ('gat_goodsconfig',2017,'ec2cfeef6efd3bee82307b971d6d04f274aaa3cb3811c7ebef649f978b2f00d7')
NUMBERS = ('OpenLevel OpenSvrDayCnt OpenHuYouLevel HeroCount OpenDifficult OpenLevelID '
           'ParentFuncID UseOpenHint IsYugao IsBuild YugaoSort YugaoBootyID EntryType').split()
TEXT = 'FuncName OpenTipsDesc NotOpenTipsDesc YugaoDesc'.split()
TABLES = 'functions ways missions enums parents differences handlers checks callbacks prompts references reference-stats coverage'.split()
STATUS = {0:'未指定跳轉鍵', 313:'鍵未登記，事件為 0', 410:'鍵未登記', 411:'鍵未登記'}
PREVIOUS = {2001,2002,2005,2006,2007,2011,3001,3002,3004,3008,3010}


def require(ok, reason):
    if not ok:
        raise ValueError(reason)


def table(path):
    with path.open(encoding='utf-8', newline='') as f:
        return list(csv.DictReader(f, delimiter='\t'))


def write(path, data):
    rows = list(data)
    with path.open('w', encoding='utf-8', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]), delimiter='\t', lineterminator='\n')
        w.writeheader()
        for row in rows:
            for v in row.values():
                require(not re.search(r'[\t\n\r]|^(?:[=+@-])|https?://', str(v), re.I), path.name)
            w.writerow(row)


def joined(values):
    return '|'.join(str(v) for v in sorted(set(values)))


def label(n):
    return f'L{n:04d}'


def inputs(apk):
    import UnityPy
    # Use the prior binary field layouts, but pin the original bytes for both variants.
    schemas = json.loads((ROOT/'DailyActivity-1.47/Missions/schema.json').read_text(encoding='utf-8'))
    for name, (_,_,fmt,*_) in AUX.items():
        schemas[name] = {'Layout': dict(enumerate(fmt))}
    result = {}
    with ZipFile(apk) as archive:
        for name, (stem, expected, digest) in SOURCE.items():
            prefix = 'assets/ab/assets_resources_config_resbin_'
            data = archive.read(prefix + stem + '.bytes.ab')
            asset, = [obj for obj in UnityPy.load(data).objects if obj.type.name == 'TextAsset']
            raw = asset.read().m_Script.encode('utf8', 'surrogateescape')
            require(sha256(raw).hexdigest() == digest, stem)
            require(struct.unpack_from('>4I', raw) == (11759,len(raw),1,expected), name)
            schema = {'missions':'MissionConfig', 'ways':'GetGoodsWayConfig'}.get(name,name if name in schemas else 'FuncOpenConfig')
            pos = 20
            entries = []
            for _ in range(expected):
                row = {}
                for col, fmt in schemas[schema]['Layout'].items():
                    if fmt == 's':
                        n = struct.unpack_from('>I', raw, pos)[0]
                        pos += 4
                        require(0 < n <= len(raw)-pos and raw[pos+n-1]==0, col)
                        value = raw[pos:pos+n-1].decode('utf8')
                        pos += n
                    else:
                        value = struct.unpack_from('>'+fmt, raw, pos)[0]
                        pos += struct.calcsize('>'+fmt)
                    row[col] = value
                entries.append(row)
            require(pos == len(raw), stem)
            result[name] = entries
    return result


def machine(cache):
    import capstone
    sys.path.insert(0, str(ROOT/'Unity/Tools'))
    import flow_index as flow
    _, lib, fdes, rev, addr = flow.read_local(cache)
    reader = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_ARM)
    inv = json.loads((cache/'inventory.json').read_text(encoding='utf-8'))['normalized_result']
    sec = {row['name']: row for row in inv['sections']}
    fd = sec['fieldDefaultValues']
    base = sec['fieldAndParameterDefaultValueData']['offset']
    raw = (cache/'meta.dat').read_bytes()
    fields = flow.index('fields.tsv', 'FieldID')
    methods = flow.index('methods.tsv', 'MethodID')
    enums = {6783:{},6620:{}}
    for fid, _, offset in struct.iter_unpack('<iii', raw[fd['offset']:fd['offset']+fd['size']]):
        if offset < 0 or fid not in fields:
            continue
        row = fields[fid]
        tid = int(row['TypeID'])
        if tid in enums and ' const ' in row['Signature']:
            n = flow.enum_i32(raw, base+offset)
            require(n not in enums[tid], (tid,n))
            enums[tid][n] = (fid,row['Signature'].split()[-1])
    require(len(enums[6783]) == 316 and len(enums[6620]) == 402, 'enum coverage')

    def code(mid):
        start = addr[mid]
        offset = fdes[start]+8
        delta, n = struct.unpack_from('<iI',lib,offset)
        require(n > 0 and n % 4 == 0 and start == offset + delta, mid)
        decoded = [f'{op} {arg}' for _,_,op,arg in reader.disasm_lite(lib[start:start+n],start)]
        require(len(decoded)*4 == n, 'disassembly')
        return decoded

    # Match the dictionary registration to the static delegate cache and then to a compiler-generated method.
    slots = {int(f['OffsetHex'],16):(fid,f['Signature']) for fid,f in fields.items()
             if f['TypeID']=='1125' and f['OffsetHex']}
    lambdas = {m['Signature'].split('(')[0].split('_')[-1]:i for i,m in methods.items()
               if m['TypeID']=='1125' and 'b__3_' in m['Signature']}
    reg = code(11994)
    registrations = {}
    ctor_calls = [n for _,n,_,j in flow.direct(lib,fdes,rev,addr,[11994]) if j == 12000]
    require(len(ctor_calls)==reg.count('blr x9')+reg.count('br x4')==129, 'registration count')
    for pos in ctor_calls:
        store = pos+3
        m = re.fullmatch(r'str x20, \[x8, #([0-9a-fx]+)\]',reg[store])
        require(m and reg[store-1]=='ldr x8, [x8, #0xb8]',pos)
        offset = int(m[1],0)
        fid,sig = slots[offset]
        require('UIJumpMgr.ActionJump' in sig, sig)
        suffix = sig.split('_')[-1]
        mid = lambdas[suffix]
        require('uint[]' in methods[mid]['Signature'],mid)
        if reg[pos+10]=='blr x9':
            at, call = pos+6, pos+10
            require(reg[call-1] == 'ldp x9, x3, [x8, #0x178]', pos)
        else:
            # Tail-dispatched last dictionary entry has a different epilogue.
            at, call = pos+12, pos+14
            require(reg[call]=='br x4' and reg[pos+9]=='ldp x4, x3, [x8, #0x178]', pos)
        key = int(re.fullmatch(r'mov w1, #([0-9a-fx]+)',reg[at])[1],0)
        require(key not in registrations and 'mov x2, x20' in reg[store:call],key)
        registrations[key] = dict(Key=key, HandlerID=mid, CtorLabel=label(pos), StoreLabel=label(store),
                                  KeyLabel=label(at), RegisterLabel=label(call), Dispatch=reg[call],
                                  Offset=hex(offset), FieldID=fid, Delegate=sig.split()[-1],
                                  Method=methods[mid]['Signature'].split('(')[0].split()[-1])

    def calls(mid):
        return list(flow.direct(lib,fdes,rev,addr,[mid]))

    gates, callbacks = [], []
    for key, regrow in sorted(registrations.items()):
        handler = regrow['HandlerID']
        todo = [handler]
        found = set()
        while todo:
            mid = todo.pop()
            require(mid not in found, mid)
            found.add(mid)
            lines = code(mid)
            for _, j, op, target in calls(mid):
                if target in (2701,18490):
                    isfunc = target == 18490
                    arg = j - (3 if isfunc else 2)
                    require(lines[j-1] == ('mov x3, xzr' if isfunc else 'mov x2, xzr'),mid)
                    if isfunc:
                        require(lines[j-2] in ('mov w2, #1','mov w2, wzr'), mid)
                    value = int(re.fullmatch(r'mov w1, #([0-9a-fx]+)',lines[arg])[1],0)
                    enum = enums[6783 if isfunc else 6620].get(value,('',''))
                    gates.append(dict(Key=key,HandlerID=handler,CallerID=mid,ArgLabel=label(arg),
                                      CallLabel=label(j),TargetID=target,Kind='FuncID' if isfunc else 'ActivityType',
                                      Value=value,EnumName=enum[1],FieldID=enum[0],
                                      ShowTips=int(lines[j-2].endswith('#1')) if isfunc else ''))
                if 1126 <= int(methods[target]['TypeID']) <= 1134 and '.ctor()' in methods[target]['Signature']:
                    # A captured callback's display class contains one constructor and one callback.
                    nxt = target+1
                    require(methods[nxt]['TypeID']==methods[target]['TypeID'] and
                            '<.ctor>b__' in methods[nxt]['Signature'], target)
                    callbacks.append(callback(key,handler,mid,j,nxt,methods,ctor=target))
                    todo.append(nxt)
            for j,line in enumerate(lines):
                match = re.fullmatch(r'str x\d+, \[x8, #([0-9a-fx]+)\]',line)
                if not match or not j or lines[j-1] != 'ldr x8, [x8, #0xb8]':
                    continue
                offset = int(match[1],0)
                fid,sig = slots.get(offset,('',''))
                if not sig.startswith('public static System.Action'):
                    continue
                nxt = lambdas[sig.split('_')[-1]]
                callbacks.append(callback(key,handler,mid,j,nxt,methods,fid=fid,offset=hex(offset)))
                todo.append(nxt)
    return enums[6783], registrations, gates, callbacks


def callback(key,handler,mid,j,nxt,methods,ctor='',fid='',offset=''):
    sig = methods[nxt]['Signature']
    args = sig.split('(',1)[1].split(')')[0].split(' ')[0]
    return dict(Key=key,HandlerID=handler,CallerID=mid,Label=label(j),
                Via='閉包建構' if ctor else '靜態欄位',FieldID=fid,Offset=offset,CtorID=ctor,
                CallbackID=nxt,CallbackType=args,Method=sig.split('(')[0].split()[-1])


def grouped(rows, field):
    data = defaultdict(list)
    for row in rows:
        data[row[field]].append(row)
    return data


def keyed(rows, field):
    result = {row[field]:row for row in rows}
    require(len(result)==len(rows), field)
    return result


def build(apk, cache, out):
    out.mkdir(exist_ok=True,parents=True)
    data = inputs(apk)
    enums, registrations, checks, callbacks = machine(cache)
    missions = keyed(data['missions'],'MissionID')
    sources = {v:keyed(data[v],'FuncID') for v in ('gat','base')}
    gat, base = sources['gat'], sources['base']
    differences = {}
    for item in sorted(gat.keys() | base.keys()):
        left, right = base.get(item,{}), gat.get(item,{})
        if left and right:
            fields = [k for k in NUMBERS+TEXT if left[k]!=right[k]]
            require(all(k in NUMBERS+TEXT or right[k]==left[k] for k in right), item)
            if any(k in NUMBERS for k in fields):
                kind = '數值不同'
            else:
                kind = '僅文字不同' if fields else '相同'
        else:
            fields = []
            kind = '僅 gat' if right else '僅 base'
        differences[item] = dict(FuncID=item,BaseName=left.get('FuncName',''),GatName=right.get('FuncName',''),
                                 Kind=kind,DiffFields='|'.join(fields),
                                 BaseOpenLevel=left.get('OpenLevel',''),GatOpenLevel=right.get('OpenLevel',''))

    bykey = grouped(data['ways'],'ParameterList.0')
    byway = grouped(data['missions'],'JumpID')
    bygate = grouped(checks,'Key')
    bycallback = grouped(callbacks,'Key')
    links = {}
    for k, reg in sorted(registrations.items()):
        links[k] = dict(
            CheckFuncIDs=joined(x['Value'] for x in bygate[k] if x['Kind']=='FuncID'),
            ActivityTypes=joined(x['Value'] for x in bygate[k] if x['Kind']=='ActivityType'),
            CallbackTypes=joined(x['CallbackType'] for x in bycallback[k] if x['CallbackType']))
        reg.update(links[k], WayIDs=joined(x['WayId'] for x in bykey[k]),
                   MissionIDs=joined(m['MissionID'] for x in bykey[k] for m in byway[x['WayId']]),
                   PriorRoute=int(k in {10,90,100,111,190,200,305,312}))

    ways = {}
    related = defaultdict(set)
    handler_ways = defaultdict(set)
    for row in sorted(data['ways'], key=lambda r:r['WayId']):
        wid, k, fid = row['WayId'],row['ParameterList.0'],row['FuncID']
        reg = registrations.get(k, {})
        ids = [m['MissionID'] for m in byway[wid]]
        if fid:
            related[fid].update(ids)
        for gate in bygate[k]:
            if gate['Kind']=='FuncID':
                related[gate['Value']].update(ids)
                handler_ways[gate['Value']].add(wid)
        ways[wid] = dict(WayID=wid,WayName=row['WayName'],FuncID=fid,EventType=row['EventType'],
                         Key=k,Arg1=row['ParameterList.1'],Arg2=row['ParameterList.2'],
                         HandlerID=reg.get('HandlerID',''),MissionIDs=joined(ids),
                         Status='已對應' if reg else STATUS[k],FuncName=gat.get(fid,{}).get('FuncName',''),
                         **links.get(k,dict(CheckFuncIDs='',ActivityTypes='',CallbackTypes='')))
    references, stats = reference_rows(data, ways)
    complete = []
    for i, m in sorted(missions.items()):
        w = ways[m['JumpID']]
        if m['FuncID']:
            related[m['FuncID']].add(i)
        complete.append(dict(MissionID=i,MissionDesc=m['MissionDesc'],MissionType=m['MissionType'],
                             FuncID=m['FuncID'],JumpID=m['JumpID'],WayName=w['WayName'],WayFuncID=w['FuncID'],
                             Key=w['Key'],HandlerID=w['HandlerID'],Arg1=w['Arg1'],Arg2=w['Arg2'],
                             CheckFuncIDs=w['CheckFuncIDs'],ActivityTypes=w['ActivityTypes'],
                             BehaviorID=m['Behavior.ID'],BehaviorType=m['Behavior.Type'],
                             P0=m['Behavior.Param.0'],P1=m['Behavior.Param.1'],P2=m['Behavior.Param.2'],
                             MaxProgress=m['MaxProgress'],ActiveDegree=m['ActiveDegree'],RewardID=m['RewardID'],
                             PriorRoute=int(i in PREVIOUS)))

    features,parents = [],[]
    for variant, entries in sources.items():
        children = grouped(entries.values(),'ParentFuncID')
        for i, r in sorted(entries.items()):
            parent = r['ParentFuncID']
            parentname = entries.get(parent,{}).get('FuncName','')
            fids = joined(x['WayID'] for x in ways.values() if x['FuncID']==i)
            direct = joined(x['MissionID'] for x in complete if x['FuncID']==i)
            diff = differences[i]
            cls = diff['DiffFields'] or (diff['Kind'] if diff['Kind'].startswith('僅 ') else '')
            features.append(dict(Variant=variant,FuncID=i,FuncName=r['FuncName'],EnumName=enums.get(i,('', ''))[1],
                                 **{c:r[c] for c in NUMBERS[:7]},ParentName=parentname,
                                 ChildIDs=joined(x['FuncID'] for x in children[i]),
                                 **{c:r[c] for c in NUMBERS[7:]},WayIDs=fids,MissionIDs=direct,DiffFields=cls,
                                 CheckWayIDs=joined(handler_ways[i]),RelatedMissionIDs=joined(related[i]),
                                 **{c:r[c] for c in TEXT[1:]}))
            if parent:
                chain = [i]
                while entries[chain[-1]]['ParentFuncID']:
                    p = entries[chain[-1]]['ParentFuncID']
                    require(p not in chain and p in entries, (variant,i,p))
                    chain.append(p)
                parents.append(dict(Variant=variant,ParentFuncID=parent,ParentName=parentname,FuncID=i,
                                    FuncName=r['FuncName'],Depth=len(chain)-1,
                                    Path='>'.join(str(n) for n in reversed(chain))))
    enum_rows = [dict(FuncID=i,EnumName=name,FieldID=fid,BaseName=base.get(i,{}).get('FuncName',''),
                      GatName=gat.get(i,{}).get('FuncName',''))
                 for i,(fid,name) in sorted(enums.items())]
    for name,rows in [('functions',features),('ways',ways.values()),('missions',complete),('enums',enum_rows),
                      ('parents',parents),('differences',differences.values()),('handlers',registrations.values()),
                      ('checks',checks),('callbacks',callbacks),('prompts',prompts(features)),
                      ('references',references),('reference-stats',stats)]:
        write(out/(name+'.tsv'),rows)
    selected = {11994,11995,11996,11999,42566,42621}
    selected.update(r['HandlerID'] for r in registrations.values())
    selected.update(r['CallbackID'] for r in callbacks)
    (out/'methods.txt').write_text(''.join(f'{i}\n' for i in sorted(selected)), encoding='utf8')
    report = coverage({key: table(out/(key+'.tsv')) for key in TABLES[:-1]})
    write(out/'coverage.tsv', report)
    write(out/'hashes.tsv',[dict(File=f+'.tsv',SHA256=sha256((out/(f+'.tsv')).read_bytes()).hexdigest())
                            for f in TABLES])


def reference_rows(data, ways):
    result, summary = [], []
    for name in (*AUX, 'GoodsConfig'):
        source = data[name]
        start = len(result)
        for index, row in enumerate(source,1):
            if name == 'GoodsConfig':
                item, title = row['ItemID'], ''
                refs = [(k,val) for k,val in row.items() if k.startswith('GetWayID.') and val]
            else:
                _,_,_,id_col,title_col,jump_col = AUX[name]
                item, title = row[id_col], row[title_col]
                refs = [('GetJumpID' if name=='SoulFormationBaseConfig' else 'JumpID',
                         row[jump_col if jump_col>=0 else len(row)+jump_col])]
            for field, jump in refs:
                route = ways.get(jump,{})
                result.append(dict(Source=name,SourceRow=index,ID=item,Title=title,Field=field,JumpID=jump,
                                   WayName=route.get('WayName',''),Key=route.get('Key',''),
                                   HandlerID=route.get('HandlerID',''),
                                   Status=route.get('Status','找不到途徑' if jump else '無跳轉')))
        subset = result[start:]
        summary.append(dict(Source=name,SourceRows=len(source),References=sum(r['JumpID']!=0 for r in subset),
                            FoundWay=sum(bool(r['WayName']) for r in subset),
                            FoundHandler=sum(bool(r['HandlerID']) for r in subset),SHA256=SOURCE[name][2]))
    return result,summary


def prompts(features):
    results = []
    for row in features:
        text = row['NotOpenTipsDesc']
        level = re.search(r'[阅閱][歷历]等[级級]([0-9]+)[級级]', text)
        day = re.search(r'[开開]服第([0-9]+)天', text)
        count = int(row['OpenSvrDayCnt'])
        if not (level or day or count):
            continue
        results.append(dict(Variant=row['Variant'], FuncID=row['FuncID'], FuncName=row['FuncName'],
                            OpenLevel=str(row['OpenLevel']), HintLevel=level[1] if level else '',
                            LevelMatch=('相符' if int(level[1])==int(row['OpenLevel']) else '不同')
                            if level else '無可比字樣',
                            OpenSvrDayCnt=str(count), HintDay=day[1] if day else '',
                            HintMinusCount=str(int(day[1])-count) if day else '',
                            NotOpenTipsDesc=text))
    return results


def coverage(d):
    result = []
    def add(topic,covered,total,note):
        result.append(dict(Topic=topic,Matched=covered,Total=total,Note=note))
    for v in ('gat','base'):
        rows = [r for r in d['functions'] if r['Variant']==v]
        add(v+' 功能名稱',sum(bool(r['FuncName']) for r in rows),len(rows),'FuncOpenConfig 原文')
        add(v+' 對應列舉',sum(bool(r['EnumName']) for r in rows),len(rows),'未命中代表同版 FuncType 未列出該數字')
        add(v+' 含父功能',sum(r['ParentFuncID']!='0' for r in rows),len(rows),'ParentFuncID 為 0 表示本表未指定父項')
        add(v+' 有直接途徑',sum(bool(r['WayIDs']) for r in rows),len(rows),'只對照取得途徑自身非零 FuncID')
        add(v+' 另有處理器檢查',sum(bool(r['CheckWayIDs']) for r in rows),len(rows),'只列對應到途徑的直接功能檢查')
    ways = d['ways']
    reg = d['handlers']
    add('列舉對應功能表',sum(bool(r['GatName'] or r['BaseName']) for r in d['enums']),len(d['enums']),'包含 0 號列舉')
    add('途徑對應處理器',sum(bool(r['HandlerID']) for r in ways),len(ways),'查第一參數，空白原因見 Status')
    add('登記鍵對應途徑',sum(bool(r['WayIDs']) for r in reg),len(reg),'可用參數直接跳轉，未被引用不能判定停用')
    add('登記鍵有功能檢查',sum(bool(r['CheckFuncIDs']) for r in reg),len(reg),'只統計已確認的直接呼叫')
    add('登記鍵有活動檢查',sum(bool(r['ActivityTypes']) for r in reg),len(reg),'不包含通用介面、其他子方法及外部條件')
    add('登記鍵有回呼線索',len({r['Key'] for r in d['callbacks']}),len(reg),'閉包或靜態欄位關聯，未進行播放測試')
    add('任務對應處理器',sum(bool(r['HandlerID']) for r in d['missions']),len(d['missions']),'只包含 MissionConfig 日任及週任')
    return result


def verify(out):
    hashes = {r['File']:r['SHA256'] for r in table(out/'hashes.tsv')}
    require(set(hashes)=={name+'.tsv' for name in TABLES}, 'file coverage')
    for name,digest in hashes.items():
        require(sha256((out/name).read_bytes()).hexdigest()==digest, name)
    d = {k:table(out/(k+'.tsv')) for k in TABLES}
    require(all(None not in r and None not in r.values() for rows in d.values() for r in rows), 'table width')
    sources = {k:keyed(rows,'FuncID') for k,rows in grouped(d['functions'],'Variant').items()}
    gat, base = sources['gat'], sources['base']
    require(len(gat)==334 and len(base)==333 and (gat.keys()-base.keys())=={'987'},'variants')
    diffs = keyed(d['differences'],'FuncID')
    require(len(diffs)==334 and diffs['987']['Kind']=='僅 gat','differences')
    for i, left in base.items():
        fields = [k for k in NUMBERS+TEXT if left[k]!=gat[i][k]]
        require('|'.join(fields)==diffs[i]['DiffFields']==left['DiffFields']==gat[i]['DiffFields'],i)
    require([i for i in base if any(base[i][k]!=gat[i][k] for k in NUMBERS)]==['756'],'numeric fields')
    require(prompts(d['functions']) == d['prompts'], 'prompt extraction')
    hints = [r for r in d['prompts'] if r['Variant']=='gat']
    require([r['FuncID'] for r in hints if r['LevelMatch']=='不同']==['756','931'],'level notes')
    require([r['HintMinusCount'] for r in hints if r['HintDay']]==['1']*52, 'opening day notes')
    enums = keyed(d['enums'],'FuncID')
    require(len(enums)==316 and enums.keys()-gat.keys()=={'0','712','714'}, 'enum coverage')
    handlers = keyed(d['handlers'],'Key')
    ways = keyed(d['ways'],'WayID')
    missions = keyed(d['missions'],'MissionID')
    for row in d['references']:
        way = ways.get(row['JumpID'],{})
        require(all(row[k]==way.get(k,'') for k in ('WayName','Key','HandlerID')),row['ID'])
    references = grouped(d['references'],'Source')
    for stat in d['reference-stats']:
        name = stat['Source']
        refs = references[name]
        require(int(stat['SourceRows'])==SOURCE[name][1] and stat['SHA256']==SOURCE[name][2],name)
        require(sum(r['JumpID']!='0' for r in refs)==int(stat['References']),name)
        require(sum(bool(r['WayName']) for r in refs)==int(stat['FoundWay']),name)
        require(sum(bool(r['HandlerID']) for r in refs)==int(stat['FoundHandler']),name)
    missing = [r for r in d['references'] if r['Status']=='找不到途徑']
    require(len(missing)==6 and all(r['JumpID']=='154' for r in missing),'unmatched achievement jump')
    require(len(handlers)==129 and len(ways)==146 and len(missions)==20,'routes')
    require(sum(int(h['PriorRoute']) for h in handlers.values())==8,'prior keys')
    require({r['WayID'] for r in d['ways'] if not r['HandlerID']}=={'301','302','313','410','411'},'missing keys')
    require({k for k,h in handlers.items() if not h['WayIDs']}=={'338','339'},'unreferenced')
    gate = grouped(d['checks'],'Key')
    cb = grouped(d['callbacks'],'Key')
    paths = grouped(d['ways'],'Key')
    targets = grouped(d['missions'],'JumpID')
    methods = {11994,11995,11996,11999,42566,42621}
    for k,h in handlers.items():
        methods.add(int(h['HandlerID']))
        require(h['WayIDs']==joined(int(w['WayID']) for w in paths[k]), k)
        require(h['Delegate'].split('_')[-1]==h['Method'].split('_')[-1],k)
        require(h['CheckFuncIDs']==joined(int(x['Value']) for x in gate[k] if x['Kind']=='FuncID'), k)
        require(h['ActivityTypes']==joined(int(x['Value']) for x in gate[k] if x['Kind']=='ActivityType'), k)
        require(h['CallbackTypes']==joined(x['CallbackType'] for x in cb[k] if x['CallbackType']),k)
        require(all(x['HandlerID']==h['HandlerID'] for x in gate[k]+cb[k]), k)
        methods.update(int(x['CallbackID']) for x in cb[k])
    require(set(map(int,(out/'methods.txt').read_text(encoding='utf8').split()))==methods and len(methods)==192, 'methods')
    require(len(d['checks'])==106 and len(d['callbacks'])==57, 'secondary calls')
    for k,w in ways.items():
        require(w['HandlerID']==handlers.get(w['Key'],{}).get('HandlerID',''),k)
        require(w['MissionIDs']==joined(int(m['MissionID']) for m in targets[k]),k)
        require(w['FuncName']==gat.get(w['FuncID'],{}).get('FuncName',''), k)
    for i,m in missions.items():
        w = ways[m['JumpID']]
        require(m['WayFuncID']==w['FuncID'] and m['HandlerID'] and
                all(m[field]==w[field] for field in ('Key','Arg1','Arg2','WayName','HandlerID')),i)
        require(int(m['PriorRoute'])==int(int(i) in PREVIOUS), i)
    edges = {(r['Variant'],r['ParentFuncID'],r['FuncID']) for r in d['parents']}
    require(len(edges)==len(d['parents'])==230, 'parent pairs')
    for v,features in sources.items():
        for i,f in features.items():
            require(f['EnumName']==enums.get(i,{}).get('EnumName',''),i)
            if f['ParentFuncID']!='0':
                require((v,f['ParentFuncID'],i) in edges and f['ParentName']==features[f['ParentFuncID']]['FuncName'],i)
            require(f['ChildIDs']==joined(int(c) for vv,p,c in edges if p==i and vv==v),i)
            require(f['WayIDs']==joined(int(w) for w,r in ways.items() if r['FuncID']==i),i)
            require(f['MissionIDs']==joined(int(m) for m,r in missions.items() if r['FuncID']==i),i)
    require([{k:str(v) for k,v in r.items()} for r in coverage(d)]==d['coverage'], 'coverage')
    print('Functions verified: 667 configurations, 316 constants, 230 parent links, 129 handlers, '
          '141/146 route matches, 20 mission paths, 106 checks, 57 callback candidates.')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--init',type=Path)
    parser.add_argument('--cache',type=Path)
    parser.add_argument('--out',type=Path,default=HERE)
    args=parser.parse_args()
    if args.init or args.cache:
        if not (args.init and args.cache):
            parser.error('Rebuilding requires --init and --cache')
        build(args.init,args.cache,args.out)
    verify(args.out)
