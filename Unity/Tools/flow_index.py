"""Extract a strictly scoped 1.47 client lifecycle index. No network or player."""
import argparse
from collections import defaultdict
import csv
import hashlib
import json
from pathlib import Path
import struct
import sys
from zipfile import ZipFile

from metadata_index import ARM_HASH, META_HASH, enum_i32

ROOT = Path(__file__).resolve().parents[2]
REF = ROOT / 'Unity/Reference'
META = REF / 'Metadata'
OUT = REF / 'Client/Flow'
# A reading itinerary, not an asserted trace.
PHASES = {
    '01 啟動': [97377,97378,97383,97384,97409,89941,181,18439,18441,193,18431,194,18432,195,18433,196,18434],
    '02 登入畫面': [41205,41206,18435,2035],
    '03 大廳': [35909,35768,35802,35968,35997,35999,35957,36045,36020],
    '04 進入關卡': [1940,1943,2047,2049,2050,2041,2043,2113,2044,2045,1803,101087,101088,2119,
               2121,28388,101032,101034,101044,101261,101267,101269,101317,101402,101403,101412],
    '05 戰鬥更新': [2001,2002,2023,1808,2053,1809,2054,2013,101842,101844,101040,101270,101409],
    '06 波次': [102021,102024,102027,102028,102036,102046,102062,102063,102064,102065,102066,102088,102094,102095,102099,
               102102,102103,102104,102105,102106,102112],
    '07 結算': [101417,101410,101411,101398,101042,2039,2099,2070,2072,2030,2031,2073,28395,28247,28261,28264],
    '08 返回大廳': [28250,28257,2058,2059,1804,101089,101031,2060,2068,2069],
}
PHASE = {i: group for group, ids in PHASES.items() for i in ids}
PARAMS = {243:(102021,192,101873), 246: (102024,148,101851), 518:(102062,25,101883), 543:(102099,77,101917)}
MODULES = ('GameLogic.dll','Assembly-CSharp.dll','BattleCore.dll')


def require(test, message):
    if not test:
        raise ValueError(message)


def rows(p):
    with p.open(encoding='utf8', newline='') as f:
        yield from csv.DictReader(f, delimiter='\t')


def index(file, field):
    return {int(x[field]): x for x in rows(META / file)}


def read_local(cache):
    raw = (cache/'meta.dat').read_bytes()
    inv = json.loads((cache/'inventory.json').read_text('utf8'))['normalized_result']
    with ZipFile(cache/'arm64.apk') as apk:
        lib = apk.read('lib/arm64-v8a/libil2cpp.so')
    require(hashlib.sha256(raw).hexdigest() == inv['artifact']['sha256'] == META_HASH
            and hashlib.sha256(lib).hexdigest() == ARM_HASH, 'Unsupported version')
    sec = {s['name']: s for s in inv['sections']}
    defaults = sec['fieldDefaultValues']
    constants = {fid:enum_i32(raw, sec['fieldAndParameterDefaultValueData']['offset']+pos)
                 for fid, _, pos in struct.iter_unpack('<iii',raw[defaults['offset']:defaults['offset']+defaults['size']])
                 if 1769 <= fid <= 1774 and pos >= 0}
    # As in export_battle.py, require the exact local build and validate all
    # method tokens. Addresses and instructions are never written to the output.
    rel = {p:v for p,t,v in struct.iter_unpack('<QQQ',lib[0x349D0:0x349D0+0xB32AE8]) if t == 1027}
    hdr = 0x100B0CC
    size = struct.unpack_from('<I',lib,hdr+8)[0]*8
    fdes = {hdr+k:hdr+v for k,v in struct.iter_unpack('<ii',lib[hdr+12:hdr+12+size])}
    by_address = defaultdict(list)
    addr = {}
    for module in MODULES:
        image = next(s for s in inv['images'] if s['name']==module)
        start = image['type_start']
        [record] = [p for p,v in rel.items() if lib.startswith(module.encode()+b'\0',v) and p+16 in rel]
        count = struct.unpack_from('<I',lib,record+8)[0]
        seen = set()
        for j, entry in enumerate(inv['methods']):
            if not start <= entry['declaring_type'] < start + image['type_count']:
                continue
            token = struct.unpack_from('<I',raw,sec['methods']['offset']+j*36+24)[0]
            rid = token & 0xffffff
            require(token>>24 == 6 and 1<=rid<=count and rid not in seen, 'Method token')
            seen.add(rid)
            pc = rel.get(rel[record+16]+(rid-1)*8)
            if pc:
                by_address[pc].append(j)
                addr[j] = pc
        require(len(seen)==count,module)
    return constants, lib, fdes, by_address, addr


def direct(lib, fdes, by_address, addr, mids):
    for mid in mids:
        start = addr.get(mid)
        if not start or start not in fdes:
            continue
        fde = fdes[start]
        delta, length = struct.unpack_from('<iI',lib,fde+8)
        require(fde+8+delta == start and length>0 and length%4==0 and start+length<=len(lib), 'Method range')
        for off in range(0,length,4):
            bits = struct.unpack_from('<I',lib,start+off)[0]
            if bits>>26 not in (5,37):
                continue
            disp = (bits & 0x3ffffff)
            if disp >= 1<<25:
                disp -= 1<<26
            dest = start+off+4*disp
            targets = by_address.get(dest,[])
            if len(targets)==1 and not start <= dest < start+length:
                yield mid,off//4,('bl' if bits>>26==37 else 'b'),targets[0]


# Allow only non-sensitive scene, simulation and result helpers.
DESTS = set(PHASE) | {
    97376,97392,97408,89940,97014,2502,15991,18440,18430,35758,35808,35996,36046,10614,
    1923,1924,1926,1927,2075,637,638,2025,2111,2067,2126,1766,1769,1770,2131,101847,1917,
    101035,101036,102133,102308,101840,102021,98078,98082,98086,2128,2017,101845,
    102311,102313,102315,101851,101234,101875,102026,102043,102045,102044,102047,
    102114,102003,102006,98068,98092,102040,2071,1806,2014,2130,2120,1771,101850,
    22613,100840,100841,102057,102058,
}
SCHEMAS = {
    'states.tsv': 'TypeID FieldID State Value',
    'parameters.tsv': 'FuncID Name Q32_32 Value Caller Label TargetField',
    'milestones.tsv': 'Phase TypeID Type MethodID Method AsmSource',
    'calls.tsv': 'Caller CallerName Label Branch Callee CalleeName',
}


def links(typ, methods):
    def tag(i):
        t = typ[int(methods[i]['TypeID'])]['FullName']
        name = methods[i]['Signature'].split('(')[0].split(' ')[-1]
        return t+'::'+name
    return tag


def param_source(path):
    if path.suffix == '.apk':
        sys.path.insert(0, str(ROOT))
        from extract import texts
        with ZipFile(path) as z:
            [(_, data)] = texts(z,'fp_FuncParamConfig')
    else:
        data = path.read_bytes()
    require(hashlib.sha256(data).hexdigest() ==
            '2db5bb92bf1e36ca58e0696db1bffa7785768d572582151021967950429b223c', 'Parameter source')
    require(struct.unpack_from('>4I',data)==(11759,len(data),1,324), 'Parameter format')
    return dict(struct.iter_unpack('>Iq',data[20:]))


def make(cache, source, typ, methods, fields, labels):
    constants,lib,fdes,by_address,addr = read_local(cache)
    params = param_source(source)
    tag = links(typ,methods)
    records = {name:[] for name in SCHEMAS}
    for fid in range(1769,1775):
        records['states.tsv'].append([247, fid, fields[fid]['Signature'].split()[-1], constants[fid]])
    for k,(i,line,fid) in PARAMS.items():
        records['parameters.tsv'].append([k,labels[k],params[k],round(params[k]/2**32,7),i,f'L{line:04}',fid])
    for i,phase in PHASE.items():
        row = methods[i]
        owner = row['TypeID']
        full, name = tag(i).split('::')
        records['milestones.tsv'].append([phase, owner, full, i, name, row['AsmFile'] or '-'])
    for i,line,op,d in direct(lib,fdes,by_address,addr,PHASE):
        if d in DESTS:
            records['calls.tsv'].append([i, tag(i), f'L{line:04}',op,d,tag(d)])
    # In 2044, validate the constant argument and the following register move
    # leading into the direct state setter. This is not a complete state graph.
    require(struct.unpack_from('<II',lib,addr[2044]+35*4)==(0x52800001 | (constants[1772]<<5),0xaa1303e0),
            'InBattle argument changed')
    return records


def write(out, records):
    out.mkdir(exist_ok=True, parents=True)
    for name, schema in SCHEMAS.items():
        with (out/name).open('w',newline='',encoding='utf8') as f:
            w = csv.writer(f, delimiter='\t',lineterminator='\n')
            w.writerow(schema.split())
            w.writerows(records[name])


def verify(out, typ, methods, fields, labels):
    tag = links(typ,methods)
    for name,schema in SCHEMAS.items():
        with (out/name).open(encoding='utf8') as f:
            require(f.readline().strip().split('\t')==schema.split(),name)
    # A checksum protects the published call sites that need local input to rederive.
    checksum = hashlib.sha256(b''.join((out/k).read_bytes().replace(b'\r\n', b'\n') for k in sorted(SCHEMAS)))
    require(checksum.hexdigest() == '834cc8e5be0b4adafc3fee589807623cbcad2f3d8c93209852883f5a7b0b9c64',
            '1.47 flow index changed')
    stages = list(rows(out/'milestones.tsv'))
    require([int(r['MethodID']) for r in stages]==list(PHASE),'Stage anchors')
    for row in stages:
        i = int(row['MethodID'])
        require(row['Phase']==PHASE[i] and tag(i)==row['Type']+'::'+row['Method']
                and methods[i]['TypeID']==row['TypeID'] and (methods[i]['AsmFile'] or '-')==row['AsmSource'],
                'Stage method')
    states = list(rows(out/'states.tsv'))
    require([int(x['Value']) for x in states]==list(range(6)), 'State values')
    for i,row in enumerate(states,1769):
        require(int(row['FieldID'])==i and fields[i]['TypeID']==row['TypeID']=='247'
                and fields[i]['Signature'].endswith(' '+row['State']), 'State label')

    asm = {}
    def instruction(i,line):
        m = methods[i]
        source = m['AsmFile']
        if source not in asm:
            asm[source] = (ROOT/'battle/arm64'/source).read_text('utf8').splitlines()
        require(line < int(m['Instructions']), 'Instruction range')
        tokens = asm[source][int(m['AsmLine'])+line].split()
        require(tokens[0]==f'L{line:04}', 'Instruction number')
        return tokens[1:]

    expected = {p['FuncID']:p['FuncVal'] for p in map(json.loads,
                (ROOT/'data/1.47/combat/tables/FuncParamConfig.jsonl').read_text('utf8').splitlines())}
    parameters = list(rows(out/'parameters.tsv'))
    require([int(x['FuncID']) for x in parameters]==list(PARAMS), 'Parameter keys')
    for row in parameters:
        k = int(row['FuncID'])
        i,line,fid = PARAMS[k]
        require(round(int(row['Q32_32'])/2**32,7)==float(row['Value'])==expected[k] and row['Name']==labels[k],
                'Parameter values')
        require(row['Label']==f'L{line:04}' and int(row['Caller'])==i and int(row['TargetField'])==fid,
                'Parameter source')
        require(instruction(i,line-2)==['mov','w1,','#'+hex(k)] and
                instruction(i,line)[-1]==('ParamConfigMgr::GetFloatParam' if k in (243,518) else 'ParamConfigMgr::GetIntParam')
                and instruction(i,line+(2 if k==543 else 1))[-1]=='#'+fields[fid]['OffsetHex']+']', 'Parameter method')
    calls = set()
    matched = 0
    for row in rows(out/'calls.tsv'):
        i = int(row['Caller'])
        d = int(row['Callee'])
        label = row['Label']
        n = int(label[1:])
        require(i in PHASE and d in DESTS and label==f'L{n:04}' and row['Branch'] in ('b','bl')
                and tag(i)==row['CallerName'] and tag(d)==row['CalleeName'] and (i,n,d) not in calls,'Direct branch')
        calls.add((i,n,d))
        if methods[i]['AsmFile'] and methods[i]['AsmFile']!='-':
            op,target = instruction(i,n)
            require(op==row['Branch'] and target==tag(d).removeprefix('BattleCore.'), (i,label,d,target))
            matched+=1
    require({(2113,294,2121),(2113,328,2044),(2044,34,2045),(2044,37,2002),(2045,32,1803),(1803,234,101044),
             (102105,196,102106),(102106,123,98092),(2060,6,2059),(2059,164,1804),(2059,292,2068)}
            <=calls, 'Missing reference branches')
    print(f'Checked {len(stages)} methods, {len(calls)} branch records ({matched} with local assembly), '
          f'{len(states)} client battle states, {len(parameters)} wave parameters.')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cache',type=Path,default=ROOT/'.cache/rea')
    parser.add_argument('--out',type=Path,default=OUT)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument('--verify-only',action='store_true')
    mode.add_argument('--source',type=Path,help='Matching init.apk or decoded fp_funcparamconfig')
    args = parser.parse_args()
    typ = index('types.tsv','TypeID')
    methods = index('methods.tsv','MethodID')
    fields = index('fields.tsv','FieldID')
    labels = {int(r['Int32']): r['Name'] for r in rows(META/'enums.tsv') if r['FullName']=='BattleCore.FuncIdDef'}
    if args.source:
        write(args.out, make(args.cache,args.source,typ,methods,fields,labels))
    verify(args.out, typ,methods,fields,labels)


if __name__=='__main__':
    main()
