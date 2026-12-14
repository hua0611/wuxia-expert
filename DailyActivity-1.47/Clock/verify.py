"""Check time evidence. Pass matching local inputs to reproduce the selected rows."""
import argparse
import csv
import hashlib
import io
import json
from pathlib import Path
import struct
import sys
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
HASHES = {
    'gat_FuncParamConfig': 'e11ba3add7704c4285d8e9ba8f6984713274d88c3294bf09c0fe94a477ed85e6',
    'fp_FuncParamConfig': '2db5bb92bf1e36ca58e0696db1bffa7785768d572582151021967950429b223c',
}
PARAMETERS = ('DayResetTime', 'WeekResetWDay', 'WeekResetTimeOffset')
SETTINGS = ('Settings.tsv', 'Fields.tsv', 'Calls.tsv', 'Week.tsv')


def require(test, label):
    if not test:
        raise ValueError(label)


def table(cols, values):
    buffer = io.StringIO()
    writer = csv.writer(buffer, delimiter='\t', lineterminator='\n')
    writer.writerow(cols.split())
    writer.writerows(values)
    return buffer.getvalue().encode()


def collect(init, cache):
    sys.path[:0] = [str(REPO), str(REPO/'Unity/Tools')]
    from extract import texts
    import flow_index as flow

    with ZipFile(init) as z:
        sources = []
        for key, expected in HASHES.items():
            [(_, raw)] = texts(z, key)
            require(hashlib.sha256(raw).hexdigest() == expected, key)
            require(struct.unpack_from('>4I', raw) == (11759, len(raw), 1, 324), key)
            sources.append(dict(struct.iter_unpack('>iq' if key.startswith('fp') else '>if', raw[20:])))
    gat, fp = sources
    require(len(gat) == len(fp) == 324, 'parameter keys')
    inv = json.loads((cache/'inventory.json').read_text(encoding='utf8'))['normalized_result']
    metadata = (cache/'meta.dat').read_bytes()
    saved = flow.MODULES
    try:
        flow.MODULES = saved + ('UnityEngine.CoreModule.dll', 'mscorlib.dll')
        _, lib, fdes, reverse, addr = flow.read_local(cache)
    finally:
        flow.MODULES = saved
    section = {r['name']:r for r in inv['sections']}
    info = section['fieldDefaultValues']
    base = section['fieldAndParameterDefaultValueData']['offset']
    field_ids = (63887, 63888, 63889, 102831, 102832, 102833)
    constants = {i:flow.enum_i32(metadata, base + pos)
                 for i, _, pos in struct.iter_unpack('<iii', metadata[info['offset']:info['offset']+info['size']])
                 if i in field_ids and pos >= 0}
    fields = flow.index('fields.tsv', 'FieldID')
    settings = []
    for j, label in enumerate(PARAMETERS):
        ids = (field_ids[j], field_ids[j+3])
        key = 101 + j
        for i in ids:
            require(constants[i] == key and fields[i]['Signature'].endswith(' ' + label), label)
        require(gat[key] == fp[key]/2**32, 'float vs FP')
        settings.append([key, label, *ids, int(gat[key]), fp[key]])
    fields_out = []
    for i in (2313, 2314, 2315, 2316, 2319, 5417, 5418, 5419, 5423, 5424, 5425, 78628, 78629, 78630):
        f = fields[i]
        fields_out.append([i, f['TypeID'], f['Signature'], f['OffsetHex']])

    def name(i):
        method = inv['methods'][i]
        return inv['types'][method['declaring_type']]['name'] + '::' + method['name']

    # Only calendar, app clock and mission data flow, including calls into the runtime.
    wanted = {
        2621:{107661}, 2622:{107661}, 2623:{107661}, 2624:{2622},
        2625:{72253,2624,72262}, 2632:{2625,72281}, 5585:{2620}, 5600:{2621},
        8788:{8787}, 8837:{8790}, 8838:{8793}, 8859:{8825}, 42604:{42608},
        42608:{2625,2632,72294,72289,72280,72253,72284,72259,72310,73241,72108,2612}
    }
    calls = [[a, name(a), f'L{j:04d}', b, name(b)] for a,j,_,b in flow.direct(lib,fdes,reverse,addr,wanted)
             if b in wanted[a]]
    require(len(calls) == sum(map(len,wanted.values())), 'calls')
    # Mirror M2632 L0035-37. Verify the three fixed-version instructions before reading the table.
    off = addr[2632] + 35 * 4
    page_op, plus, load = struct.unpack_from('<III', lib, off)
    require(page_op & 0x9f00001f == 0x90000008 and plus == 0x911db108 and load == 0xb860d900,'day lookup')
    imm = ((page_op >> 5 & 0x7ffff) << 2) | (page_op >> 29 & 3)
    if imm >= 1<<20:
        imm -= 1<<21
    week = struct.unpack_from('<7I', lib, (off & ~4095) + imm * 4096 + ((plus >> 10) & 4095))
    return [
        table('Param Name ResDefField BattleCoreField Value FixedRaw', settings),
        table('FieldID TypeID Signature OffsetHex', fields_out),
        table('MethodID Source Label TargetID Target', calls),
        table('DayOfWeek GetTodayWeekDay', enumerate(week))
    ]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--init',type=Path)
    parser.add_argument('--cache',type=Path)
    parser.add_argument('--out',type=Path,help='Optional output directory for a fresh extraction')
    a = parser.parse_args()
    if bool(a.init) != bool(a.cache) or (a.out and not a.init):
        parser.error('Provide --init and --cache together for extraction')
    out = a.out or HERE
    if a.init:
        tables = collect(a.init, a.cache)
        if a.out:
            a.out.mkdir(parents=True, exist_ok=True)
            for name, raw in zip(SETTINGS, tables):
                (a.out/name).write_bytes(raw)
        else:
            for name, raw in zip(SETTINGS, tables):
                require((HERE/name).read_text(encoding='utf8').encode()==raw, name)

    def rows(name):
        with (out/name).open(encoding='utf8') as f:
            return list(csv.DictReader(f,delimiter='\t'))

    params = rows('Settings.tsv')
    require([r['Name'] for r in params] == list(PARAMETERS), 'parameter names')
    require([int(r['Value']) for r in params] == [18000,0,18000], 'parameter values')
    require(all(int(r['Value'])<<32 == int(r['FixedRaw']) for r in params), 'fixed point')
    require([(int(r['DayOfWeek']),int(r['GetTodayWeekDay'])) for r in rows('Week.tsv')]
            == list(enumerate([7,1,2,3,4,5,6])), 'weekday order')
    calls = rows('Calls.tsv')
    require(len(calls)==28 and {r['Label'] for r in calls if r['MethodID']=='42608'}
            == {'L0040','L0043','L0052','L0056','L0060','L0072','L0081','L0095','L0110','L0121','L0129','L0142'}, 'weekly calls')
    require(len(rows('Fields.tsv')) == 14, 'field count')
    print('Clock: 3 paired settings, 14 fields, 7 weekdays and 28 call sites verified.')


if __name__=='__main__':
    main()
