"""Offline 1.47 mission extraction and checks. Only --init-apk needs UnityPy."""
from pathlib import Path
import argparse
import csv
import hashlib
import io
import json
import struct
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
REFERENCE = HERE.parents[1]/'Unity/Reference/Client/Progression'
SCHEMA = json.loads((HERE/'schema.json').read_text('utf8'))
KINDS = {1:'NORMAL', 2:'WORLDBOSS', 3:'REPLICA', 4:'CLIMB_TOWER', 6:'DAILY'}


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def parse(name, data):
    meta = SCHEMA[name]
    require(hashlib.sha256(data).hexdigest() == meta['SHA256'], name+' wrong 1.47 table')
    magic, size, _, count, _ = struct.unpack_from('>5I', data)
    require(magic == 11759 and size == len(data) and count == meta['Rows'], name+' header')
    pos = 20
    for _ in range(count):
        row = {}
        for key, fmt in meta['Layout'].items():
            if fmt == 's':
                n = struct.unpack_from('>I', data, pos)[0]
                pos += 4
                require(0 < n <= size-pos and not data[pos+n-1], name+' string length')
                value = data[pos:pos+n-1].decode('utf8')
                pos += n
            else:
                value = struct.unpack_from('>'+fmt, data, pos)[0]
                pos += struct.calcsize('>'+fmt)
                if fmt == 'f':
                    value = format(value, '.9g')
            row[key] = value
        yield row
    require(pos == size, name+' trailing bytes')


def input_tables(args):
    if args.bins:
        for name in SCHEMA:
            yield name, list(parse(name, (args.bins/('gat_'+name.lower())).read_bytes()))
    else:
        import UnityPy
        with ZipFile(args.init_apk) as z:
            for name in SCHEMA:
                path = 'assets/ab/assets_resources_config_resbin_gat_'+name.lower()+'.bytes.ab'
                assets = [x for x in UnityPy.load(z.read(path)).objects if x.type.name == 'TextAsset']
                require(len(assets)==1, name+' text asset')
                yield name, list(parse(name,assets[0].read().m_Script.encode('utf8','surrogateescape')))


def index(records, key):
    result = {r[key]:r for r in records}
    require(len(records)==len(result), 'duplicate '+key)
    return result


def project(t):
    missions = t['MissionConfig']
    levels = index(t['MissionActiveDangWeiConfig'], 'DangWei')
    weekly = [{**levels[r['DangWei']], **r} for r in t['WeeklyMissionActiveAwardConfig']]
    booty = {r['BootyID'] for r in weekly} | {m['RewardID'] for m in missions if m['RewardID']}
    goods = index(t['GoodsConfig'], 'ItemID')
    currencies = {(r['ItemId'],r['BootyType']):r for r in t['CurrencyTypeConfig']}
    rewards = []
    for row in t['BootyConfig']:
        if row['BootyID'] not in booty:
            continue
        item = row['ItemID']
        cur = currencies.get((item,row['ItemType']),{})
        rewards.append(dict(row, ItemName=goods[item]['Name'], CurrencyType=cur.get('CurrencyType',''),
                            CurrencyName=cur.get('CurrencyName','')))
    ways = index(t['GetGoodsWayConfig'],'WayId')
    funcs = index(t['FuncOpenConfig'],'FuncID')
    behaviors = []
    for mission in missions:
        way = ways[mission['JumpID']]
        fid = mission['FuncID']
        gate = funcs[fid] if fid else {}
        chapter = mission['Behavior.Param.0'] if mission['Behavior.ID']==23 else None
        labels = ['MissionID','MissionDesc','Behavior.ID','Behavior.Type',
                  'Behavior.Param.0','Behavior.Param.1','Behavior.Param.2','JumpID','FuncID']
        entry = {k:mission[k] for k in labels}
        entry['ChapterTypeCandidate'] = ('CHAPTER_TYPE_'+KINDS[chapter]) if chapter else ''
        entry.update({'Way.'+k:v for k,v in way.items()})
        for key in ('FuncName','OpenLevel','OpenSvrDayCnt','OpenHuYouLevel','HeroCount','OpenDifficult','OpenLevelID','ParentFuncID'):
            entry[key] = gate.get(key,'')
        behaviors.append(entry)
    return {'missions':missions, 'behaviors':behaviors, 'weekly':weekly, 'rewards':rewards}


def to_tsv(rows):
    buf = io.StringIO()
    writer = csv.DictWriter(buf, list(rows[0]), delimiter='\t',lineterminator='\n')
    writer.writeheader()
    writer.writerows(rows)
    return buf.getvalue().encode('utf8')


def read(path):
    with path.open('r',encoding='utf8',newline='') as f:
        return list(csv.DictReader(f, delimiter='\t'))


def compare(src, baseline):
    require(len(src)==len(baseline), 'row count mismatch')
    for a,b in zip(src,baseline):
        require(all(str(a[k])==v for k,v in b.items()), 'source mismatch '+str(a))


def verify_enums(cache):
    """Read only selected 1.47 constants, each encoded in one byte."""
    raw = (cache/'meta.dat').read_bytes()
    require(hashlib.sha256(raw).hexdigest() == 'fcf2ff98845a0a0f14a74e24fa50a8ebf4d253863acba1eb68e3edf35a86f620', 'metadata release')
    info = json.loads((cache/'inventory.json').read_text('utf8'))['normalized_result']
    sections = {r['name']:r for r in info['sections']}
    defaults = sections['fieldDefaultValues']
    offset = sections['fieldAndParameterDefaultValueData']['offset']
    expected = {42898+k:k for k in range(5)}
    for n in KINDS:
        expected[65474+n] = n
        expected[103237+n] = n
    start = defaults['offset']
    # Compressed, signed values in 0..63 encode to a single byte value << 1.
    found = {fid:raw[offset+pos] for fid,_,pos in
             struct.iter_unpack('<iii',raw[start:start+defaults['size']])
             if fid in expected and pos >= 0}
    require(found=={k:v << 1 for k,v in expected.items()},'mission tabs and chapter type fields')
    print('Checked 5 UI tab constants and 5 chapter types in both resource and battle enums')


def verify(out, ref):
    names = ('missions','behaviors','weekly','rewards')
    checks = json.loads((HERE/'checksums.json').read_text('utf8'))
    for name in names:
        path = out/(name+'.tsv')
        require(hashlib.sha256(path.read_bytes()).hexdigest()==checks[name],name+' checksum')
    missions, labels, weekly, rewards = [read(out/(k+'.tsv')) for k in names]
    by_id = index(missions,'MissionID')
    require(len(missions)==len(labels)==20, 'mission counts')
    require(set(by_id)=={str(n) for n in (*range(2001,2012), *range(3001,3011)) if n!=2008},'mission ids')
    groups = {}
    for m,b in zip(missions,labels):
        require(m['MissionID']==b['MissionID'] and m['JumpID']==b['Way.WayId'], 'links')
        groups.setdefault(m['MissionType'],[]).append(m)
        require(m['MissionDesc'].endswith(m['MaxProgress']+'次'), 'description/goal mismatch')
    require(len(groups['0'])==len(groups['1'])==10,'division')
    require(all(r['RewardID']=='0' for r in groups['1']), 'weekly individual reward')
    for m in groups['0']:
        rows = [r for r in rewards if r['BootyID']==m['RewardID']]
        require(len(rows)==1 and rows[0]['ItemID']=='99006' and rows[0]['ItemCnt']==m['ActiveDegree'], 'daily reward')
    require(len(weekly)==110, 'weekly thresholds')
    end = 0
    for tier in range(1,23):
        entries = [r for r in weekly if int(r['DangWei'])==tier]
        require([int(r['ActiveDegree']) for r in entries]==[30,50,100,150,200],'thresholds')
        require(all(int(r['MinLevel'])==end+1 and r['MaxLevel']==entries[0]['MaxLevel'] for r in entries),'level range')
        end = int(entries[0]['MaxLevel'])
        require(abs(sum(float(r['ActiveRatio']) for r in entries)-1)<1e-6,'ratio')
    require(end==200,'max level')
    ids = {r['BootyID'] for r in weekly}|{r['RewardID'] for r in groups['0']}
    require(ids=={r['BootyID'] for r in rewards},'booty coverage')
    if ref:
        compare(missions,read(ref/'MissionConfig.tsv'))
        compare(weekly,read(ref/'WeeklyMissionActiveAwardConfig.tsv'))
        compare(weekly[::5],read(ref/'MissionActiveDangWeiConfig.tsv'))
        compare(rewards,[r for r in read(ref/'BootyConfig.tsv') if r['BootyID'] in ids])
        print('Matched 4 numeric tables in Progression')
    print('Missions 10 daily, 10 weekly, 22 level bands, 110 weekly thresholds,',
          len(ids),'reward groups,',len(rewards),'reward rows')


if __name__=='__main__':
    p = argparse.ArgumentParser(description=__doc__)
    mode = p.add_mutually_exclusive_group()
    mode.add_argument('--bins',type=Path)
    mode.add_argument('--init-apk',type=Path)
    mode.add_argument('--verify-only',action='store_true')
    p.add_argument('--rea', type=Path)
    p.add_argument('--out',type=Path,default=HERE)
    p.add_argument('--reference', type=Path,default=REFERENCE if REFERENCE.is_dir() else None)
    a = p.parse_args()
    if a.bins or a.init_apk:
        outputs = project(dict(input_tables(a)))
        a.out.mkdir(exist_ok=True, parents=True)
        for name, records in outputs.items():
            (a.out/(name+'.tsv')).write_bytes(to_tsv(records))
    verify(a.out,a.reference)
    if a.rea:
        verify_enums(a.rea)
