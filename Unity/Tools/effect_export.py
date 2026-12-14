"""Build the 1.47 buff and trigger index. Run with the matching init split.
Without arguments, check the published extract against the portable data tables.
"""
import csv
import gzip
import hashlib
import io
import json
from pathlib import Path
from struct import iter_unpack
import sys
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[2]
COMBAT = ROOT / 'data/1.47/combat'
DEST = ROOT / 'Unity/Reference/Client/Effects'
Q = 1 << 32
HEAD = {
    'rules': 'BuffID TimeType ReplaceType StackMaxNum BuffType Group Priority StateID ClearType ClearParam ForbidBits',
    'layers': 'BuffID StackNum DurQ TickQ TickWhenAdd AttrType Param1Q FuncId RemoveWhenDie Param2Q',
    'events': 'SkillDispID Element Type Event Object Source DirectID Index RateQ DelayQ Condition State MonsterType CanRepeat Switch ShootID SelfID',
    'bindings': 'SkillID SkillDispID Element BuffID',
}
HASH = {
    'fp_BuffAttrConfig': '219d5836b97eb0ce3785b5d0b33cbb032e10c5e0a2833f7a841d3ce714d67b1a',
    'fp_SkillBaseConfg': 'cc6a6d7915f7d29465f04bfd9a42bddc93c3a4311e6b5023b96f19846fe5b9ad',
}


def table(key):
    with (COMBAT/'tables'/(key+'.jsonl')).open(encoding='utf8') as f:
        yield from map(json.loads, f)


def public_skills():
    with (COMBAT/'skills.csv').open(encoding='utf-8-sig') as f:
        return {int(x[0]): (int(x[2]), list(map(int, x[10].split()))) for x in list(csv.reader(f))[1:]}


def definitions():
    fields = 'MoveForbid MoveToBack AttackForbid DontConsumeBullets BanedDebuff LossOfBarrier Invisible Invincible NotToBeSelected ForbidAttackBack'.split()
    masks = {x['StateID']: sum(int(x[f] != 0)<<i for i, f in enumerate(fields))
             for x in table('BuffStateForbidRule')}
    for x in table('BuffConfig'):
        state = x['State']['StateID']
        yield (x['BuffID'], x['TimeType'], x['ReplaceType'], x['StackMaxNum'], x['BuffType'],
               x['BuffMutualExclusivityGroupID'], x['BuffMutualExclusivityPriority'], state,
               x['ClearType'], x['ClearTypeParam'], masks.get(state, 0))


def events():
    for file in sorted((COMBAT/'skilldisp').glob('*.jsonl')):
        with file.open(encoding='utf8') as f:
            for x in map(json.loads, f):
                for i, e in enumerate(x['elements'].get('m_allElemBuff', []), 1):
                    r = e['m_triggleRepeat']
                    c = e['m_conditionParam']
                    yield (int(x['asset']), i, e['m_triggerType'],
                           r['m_eventType'] if e['m_triggerType'] else e['m_triggleStart']['m_eventType'],
                           e['m_objectType'], e['m_buffIdSourceType'], e['m_buffId'], e['m_buffIndex'],
                           round(Q*e['m_randomRate']), round(Q*e['m_delayAddBuffTime']),
                           c['m_triggerConditionType'] if c['m_isUseTriggerCondition'] else 0,
                           c['m_buffType'], c['m_monsterType'], e['m_canRepeatAddStack'], e['m_isUseSwitchLevel'],
                           r['m_shootId'], r['m_triggerSelfId'])


def get(archive, name):
    sys.path.insert(0, str(ROOT))
    from extract import texts
    [(_, data)] = texts(archive, name)
    if hashlib.sha256(data).hexdigest() != HASH[name]:
        raise ValueError('Wrong version ' + name)
    return data[20:]


def build(split):
    with ZipFile(split) as archive:
        raw = get(archive, 'fp_BuffAttrConfig')
        # BuffAttrConfig has fixed-size records. Read signed Q32.32 directly,
        # avoiding the seven-decimal rounding in the public JSONL files.
        layers = [(buff, stack, duration, tick, instant, attr, param, func, death, second)
                  for buff, stack, duration, death, attr, param, second, tick, instant, func
                  in iter_unpack('>iiqBiqq24xqB44xi144x', raw)]
        skills = get(archive, 'fp_SkillBaseConfg')
    evs = list(events())
    displays = {}
    for e in evs:
        displays.setdefault(e[0], []).append(e)
    public = public_skills()
    bindings = []
    # Preserve zero slots. The original 10-slot array is indexed from zero.
    for skill, disp, *slots in iter_unpack('>I16xI581x10i17x', skills):
        assert public.pop(skill) == (disp, [n for n in slots if n]), skill
        for e in displays.get(disp, []):
            n = e[7]
            buff = e[6] if e[5] == 0 else (slots[n] if 0 <= n < 10 else 0)
            bindings.append((skill, disp, e[1], buff))
    assert not public
    return dict(rules=list(definitions()), layers=layers, events=evs, bindings=bindings)


def read(key):
    with gzip.open(DEST/(key+'.tsv.gz'), mode='rt', encoding='ascii') as f:
        assert next(f).split() == HEAD[key].split()
        return [tuple(map(int, row.split())) for row in f]


def check(t):
    rules = {x[0] for x in t['rules']}
    assert len(rules) == len(t['rules']) == 14493 and t['rules'] == list(definitions())
    assert len(t['layers']) == 23018
    for row, x in zip(t['layers'], table('BuffAttrConfig'), strict=True):
        p, d = x['DotDamageData'], x['DotTickConfig']
        assert (row[0], row[1], row[4], row[5], row[7], row[8]) == (
            x['BuffID'], x['StackNum'], d['TickWhenAdd'], p['AttrType'], x['FuncData']['FuncId'], x['RemoveWhenDie'])
        assert [round(row[i]/Q, 7) for i in (2,3,6,9)] == [x['DurTime'],d['TickTime'],p['Param1'],p['Param2']]
    assert len(t['events']) == 3730 and t['events'] == list(events())
    source = {(x[0],x[1]): x for x in t['events']}
    assert len(source) == len(t['events'])
    linked = set()
    public = public_skills()
    for skill, disp, position, buff in t['bindings']:
        assert disp == public[skill][0]
        e = source[(disp,position)]
        assert buff == e[6] if not e[5] else buff == 0 or buff in public[skill][1]
        linked.add((skill,position))
    assert len(linked) == len(t['bindings'])
    counts = {}
    for e in source.values():
        counts[e[0]] = counts.get(e[0],0)+1
    assert len(linked) == sum(counts.get(d,0) for d,_ in public.values())
    usable = rules & {x[0] for x in t['layers'] if x[1] == 1}
    print({k:len(v)for k,v in t.items()}, 'usable', len(usable), 'linked',
          sum(x[3] in usable for x in t['bindings']), 'empty', sum(not x[3] for x in t['bindings']))


if __name__ == '__main__':
    if len(sys.argv) == 2:
        rows = build(sys.argv[1])
        check(rows)
        for key, data in rows.items():
            text = io.StringIO()
            writer = csv.writer(text, delimiter='\t', lineterminator='\n')
            writer.writerow(HEAD[key].split())
            writer.writerows(data)
            (DEST/(key+'.tsv.gz')).write_bytes(gzip.compress(text.getvalue().encode('ascii'), mtime=0))
    else:
        check({k:read(k) for k in HEAD})
