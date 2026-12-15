"""1.47 HeroCompositeInfoCfg. Verify without dependencies or rebuild with UnityPy."""
from collections import defaultdict, Counter
from decimal import Decimal, localcontext
from hashlib import sha256
from pathlib import Path
from struct import Struct, unpack_from, pack
import argparse
import gzip
import zipfile

HERE = Path(__file__).resolve().parent
BUNDLE = 'a03281df2c6c30ea46dfb6eae546c0568d89ce52b70acd0e5c211f8d503ecfc7'
GAT = '81b3e92044bbd1a066a6223aea99a4243449ffcbbaa5bc3fdb279923b32f2bcf'
BY_SPLIT = 'fc9ff7665d1079ff59a16090619b1cc691c3f5c33e48ae4419fb5c5cddf26255'
BY_KEY = 'cc919dc4ee65f7c6c432e2837fdf0d95d1b6a4efbaca87bfb60597f2b3c120b2'
ROW = Struct('>4I' + 'hBq'*4 + '29IB' + 'BiiqBiiii'*5)
ATTR = 'DataType AddType ValueRaw'.split()
ANIM = ('AnimationType AnimationTypeParam1 AnimationTypeParam2 AnimationTransitionTimeRaw '
        'ImmediatelyPlayNewStateAnim BuffId AfterBuffId AudioID1 AudioID2').split()
HEADER = (['HeroID','StarLevel','Level','HeroModel'] +
          [f'AttrList[{i}].{name}' for i in range(4) for name in ATTR] +
          ['MainSkill','RandLvUpWeight','RefreshWeight'] +
          [f'BuffIDList[{i}]' for i in range(20)] +
          [f'PvpBuffIDList[{i}]' for i in range(6)] + ['IsMoreAnimHero'] +
          [f'AnimationChangeType[{i}].{name}' for i in range(5) for name in ANIM])
TABLES = ['composites.tsv.gz','unmatched.tsv.gz']


def check(condition, label):
    if not condition:
        raise ValueError(label)


def read_gate(data):
    check(sha256(data).hexdigest() == GAT, 'gat hash')
    magic, size, version, count, _ = unpack_from('>5I', data)
    check((magic,size,version,count) == (11759,len(data),1,67435), 'gat header')
    p = 20
    keys = {}
    for _ in range(count):
        key = unpack_from('>4I', data, p)
        p += 16
        for skip in (4,0):  # WakeIcon, UpgradeDescID, UpgradeIcon
            n, = unpack_from('>I', data, p)
            check(n and data[p+n+3] == 0, 'icon length')
            p += 4+n+skip
        keys[key] = data[p+1]
        p += 2 + 5*30 + 3*5  # flags, animation changes, progress
    check(p == size and len(keys) == count, 'gat alignment')
    return keys


def line(values):
    return ('\t'.join(map(str,values))+'\n').encode('ascii')


def build(source, out):
    import UnityPy
    with zipfile.ZipFile(source) as archive:
        def bundle(suffix):
            name, = [n for n in archive.namelist() if n.endswith(suffix)]
            return archive.read(name)
        def texts(blob):
            for o in UnityPy.load(blob).objects:
                if o.type.name == 'TextAsset':
                    a = o.read()
                    yield a.m_Name, a.m_Script.encode('utf8','surrogateescape')
        fp = bundle('resbin_fp_herocompositeinfocfg.ab')
        check(sha256(fp).hexdigest() == BUNDLE, 'fp hash')
        (_,gat), = texts(bundle('resbin_gat_herocompositeinfocfg.bytes.ab'))
        keys = read_gate(gat)
    blocks = {}
    for name,b in texts(fp):
        split, = unpack_from('>Q', b, 20)
        check(split not in blocks and name == f'HeroCompositeInfoCfg{split}', 'split key')
        blocks[split] = b
    check(len(blocks) == 7609, 'asset count')
    out.mkdir(exist_ok=True, parents=True)
    with gzip.GzipFile(str(out/TABLES[0]),'wb',mtime=0,compresslevel=6) as good, \
         gzip.GzipFile(str(out/TABLES[1]),'wb',mtime=0,compresslevel=6) as other:
        good.write(line(HEADER))
        other.write(line(HEADER))
        for split,b in sorted(blocks.items()):
            _,_,_,n,_ = unpack_from('>5I', b)
            check(unpack_from('>5I', b) == (11759,len(b),1,n,9999)
                  and len(b) == 20 + ROW.size*n and n > 0, 'header')
            for r in ROW.iter_unpack(b[20:]):
                check(split == (r[0]<<32 | r[1]), 'mixed split')
                if r[:4] in keys:
                    check(keys[r[:4]] == r[45], 'animation flag')
                    good.write(line(r))
                else:
                    other.write(line(r))


def verify(out, write=False):
    blobs = defaultdict(bytearray)
    flags = {}
    lookup = set()
    heroes = defaultdict(list)
    times = Counter()
    for i,name in enumerate(TABLES):
        before = len(blobs)
        with gzip.open(out/name,'rb') as f:
            check(f.readline() == line(HEADER), 'columns')
            count = 0
            for buf in f:
                r = tuple(map(int,buf.split(b'\t')))
                h,s,l,m = r[:4]
                blobs[h,s].extend(ROW.pack(*r))
                count += 1
                if i == 0:
                    flags[r[:4]] = r[45]
                    lookup.add((m<<32) | (h<<12) | (s<<4) | l)
                    check(not any(r[4:16]+r[17:19]), 'attributes or weights')
                    heroes[h].append((s,l,m,r[16],any(r[19:39]),any(r[39:45]),bool(r[45])))
                    times.update(r[49::9])
        check((count,len(blobs)-before) == [(67435,2315),(6915,5294)][i], name)
    digest = sha256()
    for key,blob in sorted(blobs.items()):
        digest.update(pack('>5I',11759,20+len(blob),1,len(blob)//ROW.size,9999))
        digest.update(blob)
    check(digest.hexdigest() == BY_SPLIT, 'all 7609 assets')
    check(len(flags) == len(lookup) == 67435, 'four-field key uniqueness')
    data = b''.join(pack('>4IB',*k,x) for k,x in sorted(flags.items()))
    check(sha256(data).hexdigest() == BY_KEY, 'gat keys and flags')
    summary = line('HeroID Rows StarCount MinStar MaxStar MaxLevel Models MainSkills WithBuff WithPvpBuff WithMoreAnim'.split())
    for h,rows in sorted(heroes.items()):
        s,l,m,skills,buffs,pvp,anim = zip(*rows)
        summary += line([h,len(rows),len(set(s)),min(s),max(s),max(l),len(set(m)),
                         len(set(skills)),sum(buffs),sum(pvp),sum(anim)])
    timing = line(['AnimationTransitionTimeRaw','ExactQ32_32','Slots'])
    with localcontext() as ctx:
        ctx.prec = 60
        for value,n in sorted(times.items()):
            timing += line([value,Decimal(value)/2**32,n])
    for name,b in [('heroes.tsv',summary),('timing.tsv',timing)]:
        if write:
            (out/name).write_bytes(b)
        check((out/name).read_bytes() == b, name)
    print(f'Composites: {len(blobs)} assets, {len(heroes)} heroes, {len(flags)} matched, 6915 unmatched.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--apk',type=Path)
    parser.add_argument('--out',type=Path,default=HERE)
    args = parser.parse_args()
    if args.apk:
        build(args.apk,args.out)
    verify(args.out,bool(args.apk))
