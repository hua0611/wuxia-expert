"""Cross-check the Unity layout browser's offline data against the 1.47 tables."""
from collections import Counter
import csv
import gzip
import hashlib
import json
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REF = ROOT / 'Reference/Layouts'
SOURCE = ROOT.parent / 'data/1.47/combat'


def near(a,b):
    return math.isclose(a,b,rel_tol=1e-6,abs_tol=1e-9)


def rows(group):
    for p in sorted((SOURCE/group).glob('*.jsonl')):
        with p.open(encoding='utf8') as f:
            yield from map(json.loads,f)


def records(group, index):
    with gzip.open(REF/(group+'.jsonl.gz'),'rt',encoding='utf8') as f:
        for line,row in enumerate(map(json.loads,f)):
            item=next(index)
            assert item['source']==bundle_id(row['bundle'])
            assert item['line']==line and item['bundle']==row['bundle']
            data=row['nodes'] if group=='hierarchy' else row['curves']
            assert item['category']==('clip' if group=='clips' else row['category'])
            assert item['count']==len(data)
            assert item['name']==(row['name'] if group=='clips' else data[0]['name'])
            yield row


def bundle_id(name):
    return hashlib.sha256(('assets/ab/'+name).encode('utf8')).hexdigest()[:12]


def main():
    index=iter(json.loads((REF/'index.json').read_text(encoding='utf8'))['rows'])
    stats=Counter()
    anchor_fields=('AnchorMin','AnchorMax','AnchoredPosition','Pivot','SizeDelta')
    sizes=dict(LocalPosition=3,LocalScale=3,LocalRotation=4)
    previous={r['bundle']:r for k in ('ui','battleground') for r in rows(k)}
    animation=previous.pop('assets_animation.ab')
    with (SOURCE/'ui-index.csv').open(encoding='utf-8-sig') as f:
        ui_index={r['Bundle']:r for r in csv.DictReader(f)}
    for bundle in records('hierarchy',index):
        name=bundle['bundle']
        old={r['id']:r for r in previous.pop(name)['rects']}
        if name in ui_index:
            assert int(ui_index.pop(name)['RectTransform'])==len(old)
        stats[bundle['category']]+=1
        nodes=bundle['nodes']
        assert sum(n['parent']==-1 for n in nodes)==1
        assert len({n['id'] for n in nodes})==len(nodes)
        paths=[]
        for i,n in enumerate(nodes):
            p=n['parent']
            assert -1<=p<i and 0<=n['layer']<=31
            assert isinstance(n['active'],bool) and n['name']
            paths.append((paths[p]+'/' if p>=0 else '')+n['name'])
            stats['inactive']+=not n['active']
            rect='AnchorMin'in n
            stats['rects' if rect else 'plain']+=1
            source=old.pop(n['id'],None)
            for key in (*sizes,*anchor_fields):
                if not rect and key in anchor_fields:
                    assert key not in n
                    continue
                data=n[key]
                assert len(data)==sizes.get(key,2) and all(map(math.isfinite,data))
                if source:
                    assert all(near(x,y) for x,y in zip(source[key],data))
            if source:
                assert paths[i]==source['path']
                assert source['parent']==('0' if p<0 else nodes[p]['id'])
                for field in ('font','timing'):
                    if field in source:
                        assert json.loads(n[field])==source[field]
                        stats[field]+=1
            else:
                assert not rect
                stats['added']+=1
        assert not old
    assert not previous and not ui_index
    prior={(r['bundle'],r['id']):r for r in rows('animations')}
    with (REF.parent/'Bundles/catalog.tsv').open(encoding='utf8') as f:
        expected={r['Id']:int(r['AnimationClip']) for r in csv.DictReader(f,delimiter='\t')
                  if int(r['AnimationClip'])}
    linked=Counter()
    seen=set()
    for c in records('clips',index):
        key=(c['bundle'],c['id'])
        assert key not in seen
        seen.add(key)
        linked[bundle_id(c['bundle'])]+=1
        original=prior.pop(key,None)
        if c['bundle']=='assets_animation.ab':
            original=animation['clips'][0]
        if original:
            assert original['clip']==c['name']
            for field in ('start','stop','fps'):
                assert near(c[field],original[field])
            assert len(c['events'])==len(original['events'])
            assert all(near(x,y)for x,y in zip(c['events'],original['events']))
        stats['clips']+=1
        stats['events']+=len(c['events'])
        named=[k for k in c['curves'] if k['prop'] and not k['path'].startswith('/')
               and '..' not in k['path']]
        stats['named']+=bool(named)
        stats['transformChannels']+=len(named)
        stats['empty']+=not c['curves']
        for k in c['curves']:
            vs=k['values']
            assert vs and all(map(math.isfinite,vs))
            if k['kind']=='dense':
                assert c['rate']>0 and len(vs)==c['frames']
            elif k['kind']=='constant':
                assert len(vs)==1
            else:
                times=k['times']
                assert len(times)==len(vs) and all(map(math.isfinite,times))
                assert all(x<y for x,y in zip(times,times[1:]))
            stats[k['kind']]+=1
            stats['samples']+=len(vs)
    assert next(index,None) is None and not prior
    assert linked==expected
    stats['clipBundles']=len(linked)
    assert (stats['ui'],stats['battleground'],stats['clips'])==(1507,69,971)
    print(json.dumps(dict(stats),sort_keys=True))


if __name__=='__main__':
    main()
