"""Pack or verify the inert transform trees used by the resource browser."""
import argparse
import csv
import gzip
import json
from pathlib import Path
import re

from bundles_check import inspect_catalog, inspect_document, require

ROOT = Path(__file__).resolve().parents[1] / 'Reference/Bundles'
# UI and the two base scenes already have separate, more detailed importers.
HEAD = ['Id', 'Nodes', 'Roots', 'UnresolvedParents', 'Category']


def record(doc, entry):
    count = inspect_document(doc, entry)
    require(0 < count <= 50000 and count == int(entry['GameObject']), 'GameObject count')
    roots = unresolved = 0
    for node in doc['nodes']:
        require(re.fullmatch(r'[A-Za-z0-9 _()\u3400-\u9fff.\-]{1,76}', node['name']), 'Use --plain-names')
        require(re.fullmatch(r'\d+_-?\d+', node['id']), 'Node ID')
        require(all(re.fullmatch(r'\w+', c) for c in node['components']), 'Unexpected component name')
        roots += not node['parent']
        unresolved += node['unresolvedParent']
    return [entry['Id'], str(count), str(roots), str(unresolved), entry['Category']]


def pack(folders, expected):
    files = {}
    for folder in folders:
        for path in folder.glob('*/hierarchy.json'):
            uid = path.parent.name
            if uid in expected:
                require(uid not in files, 'Duplicate tree ' + uid)
                files[uid] = path
    require(files.keys() == expected.keys(), 'Missing trees ' + str(sorted(expected.keys() - files.keys())[:10]))
    archive = ROOT / 'trees.jsonl.gz.tmp'
    with archive.open('wb') as raw, gzip.GzipFile(fileobj=raw, mode='wb', filename='', mtime=0) as out, \
            (ROOT / 'trees.tsv.tmp').open('w', encoding='utf8', newline='') as table:
        writer = csv.writer(table, delimiter='\t', lineterminator='\n')
        writer.writerow(HEAD)
        for uid in sorted(files):
            doc = json.loads(files[uid].read_bytes())
            writer.writerow(record(doc, expected[uid]))
            line = json.dumps(dict(id=uid, nodes=doc['nodes']), ensure_ascii=False, separators=(',', ':'), allow_nan=False)
            out.write((line + '\n').encode())
    archive.replace(ROOT / 'trees.jsonl.gz')
    (ROOT / 'trees.tsv.tmp').replace(ROOT / 'trees.tsv')


def verify(expected):
    nodes = missing = 0
    with (ROOT / 'trees.tsv').open(encoding='utf8') as table, \
            gzip.open(ROOT / 'trees.jsonl.gz', 'rt', encoding='utf8') as archive:
        rows = csv.reader(table, delimiter='\t')
        require(next(rows) == HEAD, 'Unexpected TSV header')
        for uid in sorted(expected):
            line = next(archive)
            require(line.startswith('{"id":"' + uid + '"'), 'Invalid index for ' + uid)
            data = record(json.loads(line), expected[uid])
            require(next(rows) == data, 'TSV mismatch for ' + uid)
            nodes += int(data[1])
            missing += int(data[3])
        require(not archive.readline() and next(rows, None) is None, 'Unexpected trailing entry')
    print(f'Validated {len(expected):,} trees, {nodes:,} nodes, {missing:,} unresolved parents')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('folders', type=Path, nargs='*', help='Optional directories exported with --kinds hierarchy --plain-names')
    args = parser.parse_args()
    entries = inspect_catalog(ROOT)
    expected = {i: row for i, row in entries.items() if row['Category'] not in ('ui', 'base') and int(row['GameObject'])}
    if args.folders:
        pack(args.folders, expected)
    verify(expected)
