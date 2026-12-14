"""Extract geometry and clip numbers for the Unity 2022.3 layout inspector.

Run with a local, matching split asset APK. Only numeric metadata and hierarchy
names are emitted. Input assets and component code are never executed.
"""
import argparse
import collections
import csv
import hashlib
import gc
import gzip
import json
import math
from pathlib import Path
import struct
import zipfile

HERE = Path(__file__).resolve().parents[1]
DATA = HERE.parent / 'data/1.47/combat'
REF = HERE / 'Reference/Layouts'


def jsonlines(root):
    for p in sorted((DATA / root).glob('*.jsonl')):
        with p.open(encoding='utf8') as f:
            for line in f:
                yield json.loads(line)


def dump(value):
    return json.dumps(value, ensure_ascii=False, separators=(',', ':'), allow_nan=False)


def fp(x):
    if not math.isfinite(x):
        raise ValueError("nonfinite value")
    return float(format(x, '.9g'))


def vec(d):
    return [fp(d[k]) for k in 'xyzw' if k in d]


def archive(name, records):
    # Deterministic compression independent of host filename and time.
    target = REF / (name + '.jsonl.gz')
    stage = target.with_suffix('.tmp')
    with stage.open('wb') as out, gzip.GzipFile(filename='', mode='wb', fileobj=out, mtime=0) as stream:
        for row in records:
            stream.write(dump(row).encode('utf8') + b'\n')
    stage.replace(target)


def layouts(z):
    import UnityPy
    counts = collections.Counter()
    target = []
    seen = set()
    for category in ('ui', 'battleground'):
        for row in jsonlines(category):
            b = row['bundle']
            if b in seen:
                raise ValueError('duplicate bundle')
            seen.add(b)
            if b == 'assets_animation.ab':
                continue
            prev = {r['id']:r for r in row['rects']}
            env = UnityPy.load(z.read('assets/ab/'+b))
            transforms, objects = {}, {}
            for obj in env.objects:
                t = obj.type.name
                if t in ('RectTransform', 'Transform'):
                    transforms[str(obj.path_id)] = obj.read_typetree()
                elif t == 'GameObject':
                    objects[obj.path_id] = obj.read_typetree()
            if not prev.keys() <= transforms.keys():
                raise ValueError('incompatible bundle')
            roots = sorted(i for i,v in transforms.items() if not v['m_Father']['m_PathID'])
            if not roots:
                counts['empty'] += 1
                continue
            result = []
            visited = set()

            def walk(i, parent, expected):
                t = transforms[i]
                if i in visited or str(t['m_Father']['m_PathID']) != expected:
                    raise ValueError('invalid hierarchy '+b)
                visited.add(i)
                go = objects[t['m_GameObject']['m_PathID']]
                v = dict(id=i, name=go['m_Name'], parent=parent, active=go['m_IsActive'], layer=go['m_Layer'])
                for key in ('LocalPosition','LocalRotation','LocalScale','AnchorMin',
                            'AnchorMax','AnchoredPosition','Pivot','SizeDelta'):
                    if 'm_'+key in t:
                        v[key] = vec(t['m_'+key])
                old = prev.get(i, {})
                if 'font' in old:
                    v['font'] = dump(old['font'])
                    counts['font'] += 1
                if 'timing' in old:
                    v['timing'] = dump(old['timing'])
                    counts['timing'] += 1
                if 'AnchorMin' in v:
                    counts['rects'] += 1
                else:
                    counts['transforms'] += 1
                index = len(result)
                result.append(v)
                for child in t['m_Children']:
                    walk(str(child['m_PathID']), index, i)

            for root in roots:
                walk(root, -1, '0')
            assert visited == transforms.keys()
            counts[category] += 1
            counts['roots'] += len(roots)
            counts['inactive'] += sum(not v['active'] for v in result)
            counts['supplemented'] += len(result)-len(prev)
            target.append(dict(bundle=b, category=category, nodes=result))
            if len(target)%100 == 0:
                gc.collect()
                print('layouts',len(target),flush=True)
    archive('hierarchy', target)
    print('layouts', dict(counts),flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('init_apk', type=Path)
    parser.add_argument('--part', choices=['all','layouts','clips'], default='all')
    args = parser.parse_args()
    REF.mkdir(exist_ok=True,parents=True)
    with zipfile.ZipFile(args.init_apk) as z:
        if args.part in ('all','layouts'):
            layouts(z)
        if args.part in ('all','clips'):
            clips(z)


def clip_row(bundle, obj):
    src = obj.read_typetree()
    muscle = src['m_MuscleClip']
    block = muscle['m_Clip']
    block = block.get('data', block)
    streamed = block['m_StreamedClip']
    dense = block['m_DenseClip']
    const = block['m_ConstantClip']['data']
    raw = struct.pack('<%dI' % len(streamed['data']), *streamed['data'])
    keys = collections.defaultdict(list)
    at = 0
    while at < len(raw):
        t, count = struct.unpack_from('<fI',raw,at)
        at += 8
        for _ in range(count):
            idx, a, b, c, v = struct.unpack_from('<I4f',raw,at)
            at += 20
            if math.isfinite(t) and abs(t)<1e10:
                keys[idx].append((fp(t),fp(v)))
    assert at == len(raw)
    curves = []
    def add(label, kind, values, times=None, path='', prop=''):
        curves.append(dict(label=label,kind=kind,values=values,
                           times=times or [],path=path,prop=prop))
    for i, group in sorted(keys.items()):
        if group:
            add('S'+str(i), 'stream', [k[1] for k in group],[k[0] for k in group])
    width=dense['m_CurveCount']
    assert len(dense['m_SampleArray'])==width*dense['m_FrameCount']
    for i in range(width):
        add('D'+str(i), 'dense',[fp(x) for x in dense['m_SampleArray'][i::width]])
    for i,x in enumerate(const):
        add('C'+str(i),'constant',[fp(x)])
    property_map={'m_PositionCurves':'m_LocalPosition','m_ScaleCurves':'m_LocalScale',
                  'm_RotationCurves':'m_LocalRotation','m_EulerCurves':'localEulerAnglesRaw'}
    for group in (*property_map,'m_FloatCurves'):
        for channel in src.get(group,[]):
            pts = channel['curve']['m_Curve']
            if not pts:
                continue
            path = channel.get('path','')
            prop = property_map.get(group,channel.get('attribute',''))
            components = list(pts[0]['value'].keys()) if isinstance(pts[0]['value'],dict) else ['']
            for comp in components:
                name = prop + ('.'+comp if comp else '')
                values = [fp(p['value'][comp] if comp else p['value']) for p in pts]
                add((path+'/' if path else '')+name, 'keys', values,
                    [fp(p['time']) for p in pts], path, name if group in property_map else '')
    return dict(bundle=bundle,id=str(obj.path_id),name=src['m_Name'],
                start=fp(muscle['m_StartTime']),stop=fp(muscle['m_StopTime']),
                fps=fp(src['m_SampleRate']),frames=dense['m_FrameCount'],
                begin=fp(dense['m_BeginTime']),rate=fp(dense['m_SampleRate']),
                events=[fp(ev['time']) for ev in src['m_Events']],curves=curves)


def bundle_id(name):
    return hashlib.sha256(('assets/ab/' + name).encode('utf8')).hexdigest()[:12]


def clip_catalog():
    with (REF.parent/'Bundles/catalog.tsv').open(encoding='utf8') as f:
        return {v['Id']:int(v['AnimationClip']) for v in csv.DictReader(f,delimiter='\t')
                if int(v['AnimationClip'])}


def clips(z):
    import UnityPy
    previous = {(d['bundle'],d['id']) for d in jsonlines('animations')}
    expected = clip_catalog()
    names = {n.split('/')[-1] for n in z.namelist() if n.startswith('assets/ab/')
             and bundle_id(n.split('/')[-1]) in expected}
    if len(names) != len(expected):
        raise ValueError('Bundle list does not match the AnimationClip catalog')
    result=[]
    for i,b in enumerate(sorted(names)):
        env=UnityPy.load(z.read('assets/ab/'+b))
        for o in sorted(env.objects,key=lambda o:o.path_id):
            if o.type.name=='AnimationClip':
                result.append(clip_row(b,o))
        if i%50==0:
            gc.collect()
            print('clip bundles',i,flush=True)
    assert previous<={(r['bundle'],r['id'])for r in result}
    actual=collections.Counter(bundle_id(r['bundle']) for r in result)
    if actual != expected:
        raise ValueError('AnimationClip count mismatch')
    archive('clips', sorted(result,key=lambda row:(row['bundle'],int(row['id']))))
    print('clips',len(result))


def index():
    rows=[]
    for section in ('hierarchy','clips'):
        with gzip.open(REF/(section+'.jsonl.gz'),'rt',encoding='utf8') as fp_in:
            for line_index, line in enumerate(fp_in):
                v=json.loads(line)
                row=dict(line=line_index,bundle=v['bundle'],source=bundle_id(v['bundle']))
                if section=='hierarchy':
                    row.update(name=v['nodes'][0]['name'],category=v['category'],count=len(v['nodes']))
                else:
                    row.update(name=v['name'],category='clip',count=len(v['curves']))
                rows.append(row)
    (REF/'index.json').write_text(dump(dict(rows=rows)) + chr(10),encoding='utf8')


if __name__ == '__main__':
    main()
    if all((REF/(part+'.jsonl.gz')).exists() for part in ('hierarchy','clips')):
        index()
