"""Check offline social tables, or rebuild from the matching 1.47 research inputs."""
import argparse
import csv
from hashlib import sha256
import json
from pathlib import Path
import struct
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
HASH = {
    'chatchannel': '37edb9242231621b186ea090e08b53f620096e1087086a6d99044f91a1864dc7',
    'chatparam': '10a316987d6d76b21d857e6ebefb03c5082d04730c6861693ce5904679c7cbdc',
    'friendparam': '5711dc3151f64fa2350d3f82f7e0c66bf345df2175ed381ffafeecea24dc27f3',
    'text': '9ba7c5e750582f29623a2c8601f128578955eb90a6d09678c8ed6ca2600876f7'
}


def check(ok, msg):
    if not ok:
        raise ValueError(msg)


def load(path):
    with path.open(encoding='utf8', newline='') as f:
        return list(csv.DictReader(f, delimiter='\t'))


def write(path, header, rows):
    with path.open('w', encoding='utf8', newline='') as f:
        w = csv.writer(f, delimiter='\t', lineterminator='\n')
        w.writerow(header.split())
        w.writerows(rows)


def parse(base, name, fmt):
    data = (base / ('gat_' + name + 'config')).read_bytes()
    check(sha256(data).hexdigest() == HASH[name], name)
    magic, size, _, count = struct.unpack_from('>4I', data)
    check(magic == 11759 and size == len(data), 'header')
    pos = 20
    for _ in range(count):
        row = []
        for kind in fmt:
            if kind == 's':
                n = struct.unpack_from('>I', data, pos)[0]
                pos += 4
                check(0 < n <= size - pos and data[pos+n-1] == 0, name)
                value = data[pos:pos+n-1].decode('utf8')
                pos += n
            else:
                value = struct.unpack_from('>'+kind, data, pos)[0]
                pos += struct.calcsize('>'+kind)
                if kind == 'f':
                    value = format(value, '.9g')
            row.append(value)
        yield row
    check(pos == size, name)


def rebuild(cache, bins, out):
    sys.path.insert(0, str(ROOT / 'Unity/Tools'))
    import flow_index as flow
    modules = flow.MODULES
    try:
        flow.MODULES += ('UnityEngine.CoreModule.dll', 'UnityEngine.UI.dll', 'mscorlib.dll')
        _, lib, fdes, rev, addr = flow.read_local(cache)
    finally:
        flow.MODULES = modules
    out.mkdir(parents=True, exist_ok=True)
    inv = json.loads((cache/'inventory.json').read_text(encoding='utf8'))['normalized_result']
    raw = (cache/'meta.dat').read_bytes()
    sections = {s['name']: s for s in inv['sections']}
    d = sections['fieldDefaultValues']
    base = sections['fieldAndParameterDefaultValueData']['offset']
    ids = {*range(81007,81018), *range(34946,34951), *range(63468,63483),
           12202,12206,12218,12223,12414,12415,12416,12417}
    values = {i: flow.enum_i32(raw, base + pos) for i,_,pos in
              struct.iter_unpack('<iii',raw[d['offset']:d['offset']+d['size']]) if i in ids and pos>=0}
    check(set(values) == ids, 'constants')
    fields = flow.index('fields.tsv','FieldID')
    def symbol(i):
        return fields[i]['Signature'].split()[-1]
    write(out/'constants.tsv', 'FieldID TypeID Name Value',
          [[i,fields[i]['TypeID'],symbol(i),values[i]] for i in sorted(ids)])
    wanted = [2044,2045,2050,2051,2061,4759,4760,4783,4784,4785,5600,6696,6714,6715,
              27745,27751,34880,34884,34885,34907,34908,72156,72158,72159,78961,78962,
              78963,78964,78968,78993,78994,78995,78996,78998,81285]
    write(out/'fields.tsv','FieldID TypeID Signature OffsetHex',
          [[i,fields[i]['TypeID'],fields[i]['Signature'],fields[i]['OffsetHex']] for i in wanted])
    write(out/'channels.tsv', 'ChannelId ChannelName SampleName ChannelTips paramNum OpenLv CostID OpenVip TextId VipLimit',
          [r[:5]+r[7:] for r in parse(bins,'chatchannel','isssissiiiii')])
    write(out/'chat.tsv','FuncID FuncVal',parse(bins,'chatparam','if'))
    names = {values[i]: symbol(i) for i in range(63469,63482)}
    write(out/'friends.tsv','FuncID Name FuncVal',[[i,names[i],v] for i,v in parse(bins,'friendparam','if')])
    # M2229 L0014..L0024 indexes an unsigned byte table by channel minus one.
    pc = addr[2229]+17*4
    op, add, _, load_op = struct.unpack_from('<4I',lib,pc)
    check((op & 0x9f00001f) == 0x90000009 and (add >> 10 & 4095)==0x6bc and
          load_op==0x3868692b, 'channel labels')
    page = ((op >> 5 & 0x7ffff) << 2) | (op >> 29 & 3)
    if page >= 1<<20:
        page -= 1<<21
    pos = (pc & ~4095) + page * 4096 + 0x6bc
    jump = [25 + v for v in lib[pos:pos+10]]
    labels = {25:20070008,31:None,39:0x14132b2+0x49a,46:20070009,53:0x14132b2+0x7b9,
              60:0x14117c8,65:0x14132b2,71:0x14132b2+0x46c}
    selected = {20070008,20070009,20070013,20070025,20070030,20190028,20190029,20190030,20190031,
                21042735,*range(21042842,21042846),16016,*range(16018,16023)}
    selected.update(labels[j] for j in jump if labels[j] is not None)
    texts = {k:t for k,_,t in parse(bins,'text','Ihs') if k in selected}
    check(set(texts) == selected, 'text rows')
    write(out/'text.tsv','TextID Text',sorted(texts.items()))
    write(out/'channel-names.tsv','Channel Enum Label TextID Text',
          [[i,symbol(81006+i),f'L{j:04d}',labels[j],texts.get(labels[j],'')] for i,j in enumerate(jump,1)])
    refs = []
    for i,n,_,j in flow.direct(lib,fdes,rev,addr,[29435,35542,7073]):
        if j in (107434,113726,73902):
            m = inv['methods'][j]
            refs.append([i,f'L{n:04d}',j,inv['types'][m['declaring_type']]['name'],m['name']])
    write(out/'ui-calls.tsv','Caller Label Target Type Method',refs)


def verify(out):
    friend = load(out/'friends.tsv')
    check(len(friend)==13 and [int(r['FuncVal']) for r in friend[6:11]]==[1,20,20,20,0], 'friend params')
    chat = load(out/'chat.tsv')
    check(len(chat)==21 and (chat[19]['FuncID'], chat[19]['FuncVal']) == ('20','5'), 'timer')
    check([r['ChannelId'] for r in load(out/'channels.tsv')]==['1','2'], 'channels')
    names = load(out/'channel-names.tsv')
    check(names[3]['Enum']=='CS_CHAT_LOCAL_WORLD' and len(names)==10, 'channel table')
    check(len(load(out/'constants.tsv'))==39 and len(load(out/'fields.tsv'))==35, 'fields')
    check({r['Label'] for r in load(out/'ui-calls.tsv') if r['Target']=='113726'}=={'L0106','L0131'},'input button')
    texts = {r['TextID']:r['Text'] for r in load(out/'text.tsv')}
    check(texts['20190029']=='贈送友情值成功' and texts['20070025']=='發言過長', 'messages')
    print('Social tables verified. 10 channel labels, 2 channel settings, 21 chat and 13 friend parameters.')


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--cache',type=Path)
    p.add_argument('--bins',type=Path)
    p.add_argument('--out',type=Path,default=HERE)
    args = p.parse_args()
    if args.cache or args.bins:
        if not (args.cache and args.bins):
            p.error('Both --cache and --bins are required to extract.')
        rebuild(args.cache,args.bins,args.out)
    verify(args.out)
