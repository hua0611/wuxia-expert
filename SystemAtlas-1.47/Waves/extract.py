"""Audit the complete 1.47 fp_LevelWaveConfig TextAsset set, without editing older archives."""
from collections import Counter, defaultdict
import argparse
import csv
import gzip
from hashlib import sha256
import io
from pathlib import Path
import re
import struct
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
WAVES = ROOT/'Unity/Reference/Client/Waves'
LEVELS = HERE.parent/'Modes/Levels.tsv'
ARCHIVES = {'main': ROOT/'Unity/Assets/BattleLab/Resources/ClientMain.bytes',
            'extra': WAVES/'extra.tsv.gz', 'inferred': WAVES/'inferred.tsv.gz'}
BUNDLE = 'assets/ab/assets_resources_config_resbin_fp_levelwaveconfig.ab'
EXPECTED = '4c50794b08c906313bff276b5cce0b49ded69cc6c5fa683b6a7ce90ad3891df3'
MAGIC = struct.Struct('>5I')
REGULAR = struct.Struct('>IIIBqqiiiIIBBiiBiiBIIBqiIiqqqq')
SHORT = struct.Struct(REGULAR.format.replace('>III','>II'))
FIELDS = ('LevelID ShowWaveID WaveID WaveType TriggerTimeQ LifeTimeQ DropEggNum DropFeatherNum '
          'ExtraDropFeatherOrder DropID MonsterDropNum IsDeleteAllMonster TriggerType TriggerParams0 '
          'TriggerParams1 EndType EndParam0 EndParam1 EndWin MonsterID BornAreaID IsReplenishMonster '
          'ReplenishMonsterIntervalQ ReplenishMonsterNum MonsterNum SingleNum SpawnTimeQ AtkAddRateQ '
          'DamageReduceRateQ HpAddRateQ').split()
BASE = 'LevelID Rows RecordBytes Archive FirstDataLine'.split()
MODE = 'ChapterID LogicType LevelGroupID'.split()
INDEX = HERE/'TextAssets.tsv.gz'
NO_DIRECT = HERE/'NoDirect.tsv'

def check(condition, label):
    if not condition:
        raise ValueError(label)

def read(path):
    opener = gzip.open if path.suffix == '.gz' else open
    with opener(path, 'rt', encoding='utf8', newline='') as f:
        return list(csv.DictReader(f, delimiter='\t'))

def encode(rows):
    output = io.StringIO()
    writer = csv.DictWriter(output, fieldnames=list(rows[0]), delimiter='\t', lineterminator='\n')
    writer.writeheader()
    writer.writerows(rows)
    return output.getvalue().encode('utf8')

def originals(apk):
    import UnityPy
    with ZipFile(apk) as z:
        blob = z.read(BUNDLE)
    check(sha256(blob).hexdigest() == EXPECTED, 'bundle version')
    env = UnityPy.load(blob)
    assets = {}
    for obj in env.objects:
        if obj.type.name != 'TextAsset':
            continue
        asset = obj.read()
        match = re.fullmatch(r'LevelWaveConfig(0|[1-9][0-9]*)', asset.m_Name)
        check(match, 'unexpected name')
        key = match[1]
        data = asset.m_Script.encode('utf8', 'surrogateescape')
        magic, length, version, n, last = MAGIC.unpack_from(data)
        check(key not in assets and (magic, length, version, last) == (11759, len(data), 1, 9999), key)
        check(n > 0 and len(data)-20 in (n*126, n*130), key)
        assets[key] = data
    check(len(assets) == 16722, 'TextAsset count')
    return assets

def compare(index, assets):
    # Round-trip the TSVs. Include all five 32-bit header fields and compare entire byte strings.
    listing = read(WAVES/'levels.tsv')
    check(listing == [{k:r[k] for k in BASE} for r in index], 'legacy listing')
    for archive, path in ARCHIVES.items():
        with gzip.open(path, 'rt', encoding='utf8') as f:
            check(next(f).split() == FIELDS, path)
            for r in index:
                if r['Archive'] != archive:
                    continue
                key, n, size = r['LevelID'], int(r['Rows']), int(r['AssetBytes'])
                raw = bytearray(MAGIC.pack(11759, size, 1, n, 9999))
                for _ in range(n):
                    fields = next(f).rstrip('\n').split('\t')
                    check(len(fields) == 30 and fields[0] == key, key)
                    if archive == 'inferred':
                        check(fields.pop(1) == '', key)
                        raw.extend(SHORT.pack(*map(int, fields)))
                    else:
                        raw.extend(REGULAR.pack(*map(int, fields)))
                check(len(raw) == size and sha256(raw).hexdigest() == r['SHA256'], key)
                if assets is not None:
                    check(raw == assets[key], key)
            check(next(f, None) is None, path)
    print('All 450894 archived rows repacked and verified.')

def links(groups):
    levels = {r['LevelID']:r for r in read(LEVELS)}
    index, absent = [], []
    keys = {g['LevelID'] for g in groups}
    for group in groups:
        key = group['LevelID']
        index.append({k:levels.get(key, {}).get(k, '') for k in MODE})
    for key in sorted(levels.keys() - keys, key=int):
        level = levels[key]
        absent.append({'LevelID':key, **{k:level[k] for k in MODE},
                       'GroupIDExists':str(int(level['LevelGroupID'] in keys))})
    return index, absent

def build(assets):
    groups = read(WAVES/'levels.tsv')
    matches, unmatched = links(groups)
    for r, match in zip(groups, matches):
        raw = assets[r['LevelID']]
        r.update(match, AssetBytes=str(len(raw)), SHA256=sha256(raw).hexdigest())
    return groups, unmatched

def verify(index, unmatched, assets):
    stats = defaultdict(Counter)
    keys = set()
    for r in index:
        key, archive = r['LevelID'], r['Archive']
        n, width = int(r['Rows']), int(r['RecordBytes'])
        check(key not in keys and int(key) >= 0 and n > 0, key)
        keys.add(key)
        check(archive in ARCHIVES and width == (126 if archive=='inferred' else 130), key)
        check(int(r['AssetBytes']) == 20+n*width and re.fullmatch('[0-9a-f]{64}', r['SHA256']), key)
        check(int(r['FirstDataLine']) == stats[archive]['rows']+2, key)
        stats[archive].update(assets=1, rows=n, size=20+n*width, direct=int(bool(r['LogicType'])))
        if assets is not None:
            check(sha256(assets[key]).hexdigest() == r['SHA256'], key)
    check(len(keys) == 16722 and sum(t['size'] for t in stats.values()) == 58948740, 'totals')
    for archive, expected in [('main',(574,105177,574)), ('extra',(16134,345237,5964)), ('inferred',(14,480,0))]:
        s = stats[archive]
        check((s['assets'], s['rows'], s['direct']) == expected, archive)
        print(archive, dict(s))
    missing = {r['LevelID'] for r in unmatched}
    check(not keys & missing and len(missing) == len(unmatched) == 79, 'unmatched')
    check(all((r['LevelGroupID'] in keys) == (r['GroupIDExists']=='1') for r in unmatched), 'group keys')
    if LEVELS.exists():
        matches, absent = links(index)
        check(matches == [{k:r[k] for k in MODE} for r in index] and absent == unmatched, 'mode links')
    present = [p.is_file() for p in [WAVES/'levels.tsv', *ARCHIVES.values()]]
    if any(present):
        check(all(present), 'Incomplete legacy archive set')
        compare(index, assets)
    else:
        check(assets is None, 'Full study repository is required for APK comparison')
        print('Legacy archives absent. Only the standalone index was checked.')
    if assets is not None:
        print('All 16722 original TextAsset payloads matched byte for byte.')

if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--init-apk', type=Path)
    p.add_argument('--write', action='store_true')
    args = p.parse_args()
    payloads = originals(args.init_apk) if args.init_apk else None
    if args.write:
        check(payloads is not None, '--write requires --init-apk')
        index, missing = build(payloads)
    else:
        index, missing = read(INDEX), read(NO_DIRECT)
        expected = {r['File']:r['TSV_SHA256'] for r in read(HERE/'hashes.tsv')}
        check(set(expected) == {INDEX.name, NO_DIRECT.name}, 'missing checksum')
        for path in [INDEX, NO_DIRECT]:
            payload = path.read_bytes()
            if path == INDEX:
                payload = gzip.decompress(payload)
            check(sha256(payload).hexdigest() == expected[path.name], path)
    verify(index, missing, payloads)
    if args.write:
        with gzip.GzipFile(filename=str(INDEX), mode='wb', mtime=0) as dst:
            dst.write(encode(index))
        NO_DIRECT.write_bytes(encode(missing))
        (HERE/'hashes.tsv').write_text('File\tTSV_SHA256\n'+''.join(
            path.name+'\t'+sha256(encode(rows)).hexdigest()+'\n' for path,rows in [(INDEX,index), (NO_DIRECT,missing)]))
