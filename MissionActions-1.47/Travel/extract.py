"""Validate published projections, or rebuild using a matching local 1.47 workspace."""
import argparse
import csv
import hashlib
import io
import json
from pathlib import Path
import struct
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PARAMS = {63892,63893,63894,63895,63896,63897,63898,63999,64000,64011,64012,64013}
FLAGS = {6916,6917,61987,61989,65475,66143,66145,66275,66285,66286,66289}
FIELDS = {5598,5688,5689,5690,51809,51815,52330,52333,52338,65598,65599,65600,65601,65602,
          66025,66027,78681,81052,81064,81065,81066,*range(6639,6644),*range(65465,65469),
          *range(80413,80418),80423,80424}


def need(ok, reason):
    if not ok:
        raise ValueError(reason)


def rows(path):
    with path.open(encoding='utf8', newline='') as fp:
        yield from csv.DictReader(fp, delimiter='\t')


def emit(out, name, keys, data):
    buffer = io.StringIO()
    w = csv.writer(buffer, delimiter='\t', lineterminator='\n')
    w.writerow(keys.split())
    w.writerows(data)
    (out/name).write_bytes(buffer.getvalue().encode())


def sha(data):
    return hashlib.sha256(data).hexdigest()


def build(bins, cache, out):
    sys.path[:0] = [str(ROOT), str(ROOT/'Unity/Tools')]
    from read_tables import parse
    from metadata_index import enum_i32, META_HASH
    out.mkdir(parents=True, exist_ok=True)
    data = (cache/'meta.dat').read_bytes()
    need(sha(data)==META_HASH, 'metadata release')
    source = [('meta.dat', '', sha(data))]
    inv = json.loads((cache/'inventory.json').read_text(encoding='utf8'))['normalized_result']
    sec = {p['name']:p for p in inv['sections']}
    values = sec['fieldDefaultValues']
    start = sec['fieldAndParameterDefaultValueData']['offset']
    constants = {k:enum_i32(data,start+p) for k,_,p in struct.iter_unpack('<iii',
        data[values['offset']:values['offset']+values['size']]) if k in FLAGS|PARAMS and p>=0}
    need(set(constants)==FLAGS|PARAMS, 'enum values')
    ref = ROOT/'Unity/Reference/Metadata'
    types = {r['TypeID']:r['FullName'] for r in rows(ref/'types.tsv')}
    fields = {int(r['FieldID']):r for r in rows(ref/'fields.tsv') if int(r['FieldID']) in FIELDS|FLAGS|PARAMS}
    emit(out,'Fields.tsv','FieldID TypeID Type Field OffsetHex',
         ([k,f['TypeID'],types[f['TypeID']],f['Signature'],f['OffsetHex']]
          for k,f in fields.items() if k in FIELDS))
    emit(out,'Constants.tsv','FieldID Type Name Value',
         ([k,types[fields[k]['TypeID']],fields[k]['Signature'].split()[-1],constants[k]] for k in sorted(FLAGS)))

    def binary(name):
        blob = (bins/name).read_bytes()
        magic,size,_,n,_ = struct.unpack_from('>5I',blob)
        need(magic==11759 and size==len(blob),name)
        source.append((name,n,sha(blob)))
        return blob

    gat = dict(struct.iter_unpack('>if',binary('gat_funcparamconfig')[20:]))
    fp = dict(struct.iter_unpack('>iq',binary('fp_funcparamconfig')[20:]))
    need(len(gat)==len(fp)==324,'parameter sets')
    ids = [constants[k] for k in sorted(PARAMS)]
    need(all(gat[k]==int(gat[k]) and gat[k]*2**32==fp[k] for k in ids),'parameter agreement')
    emit(out,'Settings.tsv','FieldID Name ParamID Value FixedRaw',
         ([k,fields[k]['Signature'].split()[-1],constants[k],int(gat[constants[k]]),fp[constants[k]]]
          for k in sorted(PARAMS)))
    # Only the first five UInt32 fields are needed. Row stride is checked against the full projection.
    xp = list(struct.iter_unpack('>5I48x',binary('gat_playerexpconfig')[20:]))
    ladder = list(struct.iter_unpack('>4i',binary('gat_ladderpriceconfig')[20:]))
    ref = ROOT/'Unity/Reference/Client/Progression'
    for values,name,n in [(xp,'PlayerExpConfig',5),(ladder,'LadderPriceConfig',4)]:
        need(values==[tuple(int(v) for v in list(r.values())[:n]) for r in rows(ref/(name+'.tsv'))],name)
    emit(out,'Stamina.tsv','Level MaxStma ExtraStmaLimit',([r[0],r[2],r[4]] for r in xp))
    emit(out,'Price.tsv','PriceID Num CurrencyType CurrencyNum',(r for r in ladder if r[0]==gat[109]))
    levels = list(parse('LevelBaseConfig', binary('gat_levelbaseconfig')))
    keys = 'LevelID ChapterID Difficult TourCostStma TourExp TourHeroExp TourGold'
    booty = [f'Booty{i}.{f}' for i in range(5) for f in ('BootyTime','BootyID')]
    def project(row):
        return [row[k] for k in keys.split()]+[b[f] for b in row['TourBooty'] for f in ('BootyTime','BootyID')]
    emit(out,'Tour.tsv',keys+' '+' '.join(booty),(project(r) for r in levels if r['TourCostStma']!=0))
    emit(out,'Sources.tsv','Name Rows SHA256',source)


def verify(out):
    def table(name):
        return list(rows(out/(name+'.tsv')))
    need(len(table('Fields'))==len(FIELDS),'selected fields')
    need([int(r['Value']) for r in table('Constants')]==[6,7,1,3,1,1,3,1,5,6,9],'constants')
    settings = {int(r['ParamID']):int(r['Value']) for r in table('Settings')}
    need(all(int(r['Value'])*2**32==int(r['FixedRaw']) for r in table('Settings')), 'paired settings')
    need([settings[k] for k in (106,107,108,109,234)]==[1200,3,15,1,3], 'actions')
    need([(int(r['Level']),int(r['MaxStma']),int(r['ExtraStmaLimit'])) for r in table('Stamina')]
         ==[(i,30,80) for i in range(1,201)],'stamina')
    need([tuple(map(int,r.values())) for r in table('Price')]==[(1,i,3,60) for i in range(1,11)],'price tiers')
    tour = table('Tour')
    need(len(tour)==657 and all(r['TourCostStma']=='15' for r in tour),'tour')
    need(len([r for r in tour if r['LevelID']=='100201' and r['TourExp']=='150'])==1,'example')
    for name in ('Tour','Settings','Constants','Fields','Price','Sources','Stamina'):
        need((HERE/(name+'.tsv')).read_bytes()==(out/(name+'.tsv')).read_bytes(),name+' projection differs')
    print('Travel 657 nonzero tour costs, 200 stamina levels, 10 price tiers, 12 paired settings checked.')


if __name__=='__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--bins',type=Path)
    p.add_argument('--cache',type=Path)
    p.add_argument('--out',type=Path)
    a = p.parse_args()
    if a.bins or a.cache or a.out:
        if not all((a.bins,a.cache,a.out)):
            p.error('supply --bins, --cache and --out together')
        build(a.bins,a.cache,a.out)
    verify(a.out or HERE)
