"""Check offline indexes, coverage by source ID, Unity links and sibling data."""
import csv
import json
from pathlib import Path
import re
import subprocess
import sys

HERE = Path(__file__).resolve().parent
UNITY = HERE.parent
ASSET = UNITY / 'Assets/BattleLab'
REF = UNITY / 'Reference'


def check(condition, reason):
    if not condition:
        raise ValueError(reason)


def read(path):
    return path.read_text(encoding='utf8')


def table(path):
    with (REF / 'Bundles' / path).open(encoding='utf8', newline='') as f:
        yield from csv.DictReader(f, delimiter='\t')


def check_unity():
    guids = {}
    for item in [ASSET, *ASSET.rglob('*')]:
        if item.name.endswith('.meta') or item.name.startswith('.'):
            continue
        meta = read(Path(str(item)+'.meta'))
        guid = re.search(r'^guid: ([a-f0-9]{32})$', meta, re.M)[1]
        check(guid not in guids.values(), 'Duplicate GUID ' + guid)
        guids[item] = guid
    startup = ASSET / 'Scenes/BattleLab.unity'
    build = read(UNITY / 'ProjectSettings/EditorBuildSettings.asset')
    check(guids[startup] in build and startup.relative_to(UNITY).as_posix() in build, 'Startup scene')
    check(guids[ASSET / 'Player/BattleConsole.cs'] in read(startup), 'Console reference')
    for scene in ASSET.rglob('*.unity'):
        text = read(scene)
        ids = re.findall(r'^--- !u!\d+ &(-?\d+)', text, re.M)
        check(len(ids) == len(set(ids)), 'Duplicate file ID ' + str(scene))
        refs = set(re.findall(r'\{fileID: (-?\d+)\}', text))
        check(not (refs - set(ids) - {'0'}), 'Missing file ID ' + str(scene))
    print(f'Checked {len(guids)} asset GUIDs, build settings and scene references')


def check_coverage():
    records = {r['Id']: r for r in table('catalog.tsv') if int(r['GameObject'])}
    sizes = {k: int(r['GameObject']) for k, r in records.items()}
    hierarchy = {r['Id']: int(r['Nodes']) for r in table('trees.tsv')}
    layout = json.loads(read(REF / 'Layouts/index.json'))['rows']
    for item in layout:
        if item['category'] == 'clip':
            continue
        key = item['source']
        check(sizes[key] == item['count'] and records[key]['Category'] == item['category'], 'Layout source ' + key)
        if key in hierarchy:
            check(item['category'] == 'battleground' and item['count'] == hierarchy[key], 'Duplicate source ' + key)
        hierarchy[key] = item['count']
    for key, row in records.items():
        if row['Category'] == 'base':
            check(row['Label'] in ('level0', 'level1'), 'Unexpected base scene')
            scene = ASSET / ('RecoveredScenes/BaseLayout' + row['Label'][-1] + '.unity')
            hierarchy[key] = read(scene).count('--- !u!1 &')
    check(hierarchy == sizes, 'GameObject coverage mismatch')
    check(sum(sizes.values()) == 127595, 'Version mismatch')
    print(f'Counted once per source: {sum(sizes.values()):,} GameObjects in {len(sizes):,} entries')


if __name__ == '__main__':
    check(not sys.flags.optimize, 'Run without -O so assertions are enabled')
    check_unity()
    for command in (['metadata_index.py', '--verify-only'], ['layout_check.py'], ['pack_trees.py']):
        subprocess.run([sys.executable, *command], cwd=HERE, check=True)
    check_coverage()
    for command in (['wave_archive.py'], ['flow_index.py', '--verify-only'],
                    ['agent_index.py', '--verify-only'], ['effect_export.py'],
                    ['progression.py', '--verify-only'], ['contracts.py', '--verify-only'],
                    ['client_store.py', '--self-test']):
        subprocess.run([sys.executable, *command], cwd=HERE, check=True)
