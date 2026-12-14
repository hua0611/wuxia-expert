"""Keep reward rows with no established use separate from linked mission rewards."""
import argparse
from hashlib import sha256
from pathlib import Path
import struct
import sys
from zipfile import ZipFile

BASE = Path(__file__).resolve().parents[1]
OUT = BASE / 'Evidence'
sys.path.insert(0, str(BASE))
from Missions.extract import index, input_tables, read, require, to_tsv

TEXT_HASH = '9ba7c5e750582f29623a2c8601f128578955eb90a6d09678c8ed6ca2600876f7'
IDS = {10010, 10011, 10024, *range(2750, 2763), *range(8910, 8913), *range(10012, 10021)}
REWARD_IDS = {100 * prefix + suffix for prefix in range(311, 316) for suffix in range(1, 23)}


def select_text(raw):
    require(sha256(raw).hexdigest() == TEXT_HASH, 'gat_textconfig version')
    magic, size, _, count, _ = struct.unpack_from('>5I', raw)
    require(magic == 11759 and size == len(raw), 'header')
    pos = 20
    entries = []
    for _ in range(count):
        key, args, n = struct.unpack_from('>IhI', raw, pos)
        pos += 10
        require(0 < n <= size - pos and raw[pos + n - 1] == 0, 'text length')
        value = raw[pos:pos + n - 1].decode('utf8')
        if key in IDS:
            entries.append(dict(TextID=key, ArgNum=args, Text=value))
        pos += n
    require(pos == size, 'text length')
    return sorted(entries, key=lambda row: row['TextID'])


def generate(args):
    if args.bins:
        raw = (args.bins / 'gat_textconfig').read_bytes()
    else:
        import UnityPy
        with ZipFile(args.init_apk) as z:
            ab = z.read('assets/ab/assets_resources_config_resbin_gat_textconfig.bytes.ab')
            asset, = [o for o in UnityPy.load(ab).objects if o.type.name == 'TextAsset']
            raw = asset.read().m_Script.encode('utf8', 'surrogateescape')
    tables = dict(input_tables(args))
    goods = index(tables['GoodsConfig'], 'ItemID')
    rewards = [dict(row, ItemName=goods[row['ItemID']]['Name'])
               for row in tables['BootyConfig'] if row['BootyID'] in REWARD_IDS]
    args.out.mkdir(parents=True, exist_ok=True)
    (args.out / 'unassigned-rewards.tsv').write_bytes(to_tsv(rewards))
    (args.out / 'prompts.tsv').write_bytes(to_tsv(select_text(raw)))


def verify(out):
    rewards = read(out / 'unassigned-rewards.tsv')
    prompts = read(out / 'prompts.tsv')
    require({int(r['TextID']) for r in prompts} == IDS and len(prompts) == len(IDS), 'text IDs')
    require({int(r['BootyID']) for r in rewards} == REWARD_IDS and len(rewards) == 237, 'unassigned IDs')
    confirmed = {int(r['BootyID']) for r in read(BASE / 'Missions/rewards.tsv')}
    require(not confirmed.intersection(REWARD_IDS), 'unassigned rows mixed into linked rewards')
    print(f'{len(prompts)} text entries and {len(rewards)} rows for {len(REWARD_IDS)} unassigned reward IDs.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    src = parser.add_mutually_exclusive_group()
    src.add_argument('--init-apk', type=Path)
    src.add_argument('--bins', type=Path)
    parser.add_argument('--out', type=Path, default=OUT)
    args = parser.parse_args()
    if args.init_apk or args.bins:
        generate(args)
    verify(args.out)
