"""Offline 1.47 inventory, currency, achievement, bounty and recruitment projections."""
import argparse
import csv
from collections import defaultdict
import hashlib
import io
import json
from pathlib import Path
import re
import struct
import sys
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
META = ROOT / 'Unity/Reference/Metadata'
BASE = ROOT / 'Unity/Reference/Client/Progression'


def check(ok, msg):
    if not ok:
        raise ValueError(msg)


def rows(path):
    with path.open(encoding='utf8', newline='') as src:
        yield from csv.DictReader(src, delimiter='\t')


def encode(headers, data):
    stream = io.StringIO()
    writer = csv.writer(stream, delimiter='\t', lineterminator='\n')
    writer.writerow(headers.split())
    for record in data:
        record = list(record)
        check(len(record) == len(headers.split()), headers)
        check(all(not isinstance(x, str) or not re.search(r'[\t\r\n]|^[=+@]', x) for x in record), record)
        writer.writerow(record)
    return stream.getvalue().encode('utf8')


def parse(blob, layout):
    magic, size, _, count, _ = struct.unpack_from('>5I', blob)
    check(magic == 11759 and size == len(blob), 'header')
    p = 20
    for _ in range(count):
        data = {}
        for k, fmt in layout:
            if fmt == 's':
                n = struct.unpack_from('>I', blob, p)[0]
                p += 4
                check(0 < n <= size - p and blob[p+n-1] == 0, k)
                val = blob[p:p+n-1].decode()
                p += n
            else:
                val = struct.unpack_from('>' + fmt, blob, p)[0]
                p += struct.calcsize('>' + fmt)
                if fmt == 'f':
                    val = format(val, '.9g')
            data[k] = val
        yield data
    check(p == size, 'consumed length')


def raw_tables(init):
    import progression as prog
    import UnityPy
    _, fields, _ = prog.declarations()
    sources = []
    tables = {}
    with ZipFile(init) as package:
        names = ('Goods CurrencyType CurrencyRecover AchieveBase Booty BootyPool ShopItem ShopType '
                 'ChouKaAccumulativeAward ChouKaSelectEnsureID RewardMission RewardMissionParam '
                 'HeroDecompose EquipDecompose LadderPrice').split()
        for name in names:
            cfg = name + 'Config'
            path = 'assets/ab/assets_resources_config_resbin_gat_' + cfg.lower() + '.bytes.ab'
            ab = UnityPy.load(package.read(path))
            obj, = [x for x in ab.objects if x.type.name == 'TextAsset']
            blob = obj.read().m_Script.encode('utf8', 'surrogateescape')
            if name == 'RewardMissionParam':
                layout = [('Key','I'), ('Label','s'), ('Value','I')]
            else:
                layout = list(prog.layout(cfg, fields))
            result = list(parse(blob, layout))
            if name != 'RewardMissionParam':
                prior = list(rows(BASE / (cfg + '.tsv')))
                check(len(prior) == len(result), cfg)
                for now, old in zip(result, prior):
                    check(all(str(now[k]) == v for k, v in old.items()), cfg)
            sources.append((cfg, len(result), hashlib.sha256(blob).hexdigest()))
            tables[name] = result
    return tables, sources


def declarations(cache):
    import flow_index as flow
    meta = (cache / 'meta.dat').read_bytes()
    check(hashlib.sha256(meta).hexdigest() == flow.META_HASH, 'metadata version')
    sec = {r['name']:r for r in json.loads((cache/'inventory.json').read_text())['normalized_result']['sections']}
    block = sec['fieldDefaultValues']
    start = sec['fieldAndParameterDefaultValueData']['offset']
    locations = {i:start+pos for i,_,pos in struct.iter_unpack('<iii',meta[block['offset']:block['offset']+block['size']]) if pos >= 0}
    types = {int(t['TypeID']):t['FullName'] for t in rows(META / 'types.tsv')}
    constants, fields = [], []
    labels = defaultdict(dict)
    player = {}
    selection = {804,907,6704,6706,6935,6936,6984,7323,7333,7334,7731,7732,7738,8558,8570,8576,8615,8616,8623,8624,
                 9704,9712,9713,10071,10072,10453,10454}
    for f in rows(META/'fields.tsv'):
        i, tid = int(f['FieldID']), int(f['TypeID'])
        sig = f['Signature']
        if tid in (6931,6932,7032,2901,653) and ' const ' in sig:
            value = flow.enum_i32(meta,locations[i])
            label = sig.split()[-1]
            labels[tid][value] = label
            constants.append((tid,types[tid],i,label,value))
        if tid in selection or i in (2314,5426,5427,28759,28760,28761,28763,28764,28765,28768,28769,41884,41885,41888,43024,64626,11084):
            fields.append((tid,types[tid],i,sig,f['OffsetHex']))
        if tid == 948 and f['OffsetHex'] and 0x38 <= int(f['OffsetHex'],16) <= 0x1a8:
            player[int(f['OffsetHex'],16)] = (i,sig.split()[-1].replace('>k__BackingField','').lstrip('<'))
    return constants, fields, labels, player


def currency_switches(cache, player):
    """Use relative ARM64 switch labels, recording direct same-field assignments only."""
    import flow_index as flow
    _, lib, _, _, addresses = flow.read_local(cache)

    def dispatch(mid, page_index, add_index, base, lo, hi):
        def op(index):
            return struct.unpack_from('<I', lib, addresses[mid] + 4*index)[0]
        pc = addresses[mid] + 4*page_index
        page, plus = op(page_index), op(add_index)
        check(page & 0x9f000000 == 0x90000000 and plus & 0xffc00000 == 0x91000000, mid)
        check(page & 31 == plus & 31 == (plus >> 5) & 31, mid)
        n = (page >> 5 & 0x7ffff) << 2 | (page >> 29 & 3)
        if n >= 1 << 20:
            n -= 1 << 21
        p = (pc & ~4095) + (n << 12) + (plus >> 10 & 4095)
        jumps = struct.unpack_from('<' + str(hi-lo+1) + 'H', lib, p)
        return {lo+i:base+offset for i,offset in enumerate(jumps)}, op

    # Only direct B/BL edges are used by the hand-curated reading paths.
    for record in rows(HERE/'paths.tsv'):
        site = addresses[int(record['Caller'])] + int(record['Label'][1:])*4
        word, = struct.unpack_from('<I', lib, site)
        check(word & 0x7c000000 == 0x14000000, record)
        imm = word & 0x3ffffff
        if imm >= 1<<25: imm -= 1<<26
        check(site + imm*4 == addresses[int(record['Callee'])], record)
    read, read_op = dispatch(9474,5,6,11,1,115)
    update, write_op = dispatch(9451,33,36,53,6,115)
    check(all(11<=n<=198 for n in read.values()) and all(53<=n<=467 for n in update.values()), 'switch bounds')
    for cur in read:
        r = read[cur]
        w = update.get(cur)
        src, dst = '', ''
        # ldr w0,[x8,#field] then ret
        if read_op(r) & 0xffc003ff == 0xb9400100 and read_op(r+1)==0xd65f03c0:
            src = (read_op(r)>>10 & 4095) * 4
        # ldr w8,[x26,#0x14] then str w8,[x20,#field]
        if w and write_op(w) == 0xb9401748 and write_op(w+1)&0xffc003ff == 0xb9000288:
            dst = (write_op(w+1)>>10 & 4095) * 4
        if src: check(src in player, (cur,src))
        if dst: check(dst in player, (cur,dst))
        yield cur, ('L%04d'%r, *player.get(src, ('','')), 'L%04d'%w if w else '', *player.get(dst, ('','')),
                    int(bool(src and src==dst)))


def generate(init, cache):
    sys.path.insert(0, str(ROOT/'Unity/Tools'))
    tables, sources = raw_tables(init)
    constants, fields, labels, player = declarations(cache)
    yield 'sources', 'Table Rows SHA256', sources
    yield 'constants', 'TypeID Type FieldID Symbol Value', constants
    yield 'fields', 'TypeID Type FieldID Signature OffsetHex', fields
    goods = {r['ItemID']:r for r in tables['Goods']}
    with (ROOT / 'data/1.47/01俠客.csv').open(encoding='utf-8-sig') as src:
        heroes = {int(r['編號']):r['名稱'] for r in csv.DictReader(src)}
    currencies = {r['CurrencyType']:r for r in tables['CurrencyType']}
    recover = {r['CurrencyType']:r for r in tables['CurrencyRecover']}
    name = lambda i: goods.get(i,{}).get('Name','')
    money = lambda i: currencies.get(i,{}).get('CurrencyName','')
    selected = lambda r,keys: [r[k] for k in keys.split()]
    switches = dict(currency_switches(cache, player))
    money_rows = []
    for i in sorted(set(currencies)|set(switches)):
        c = currencies.get(i,{})
        rec = recover.get(i,{})
        money_rows.append([i,labels[7032].get(i,''),money(i), c.get('ItemId',''),c.get('BootyType',''),c.get('ExceededItemId',''),
                          rec.get('UpperRecoverLimit',''),rec.get('RecoverInteval',''),*switches.get(i,('','','','','','',''))])
    yield 'currencies', 'CurrencyType Symbol CurrencyName ItemID BootyType ExceededItemId UpperRecoverLimit RecoverInteval Read9474 ReadFieldID ReadField Update9451 WriteFieldID WriteField SameDirectField', money_rows

    item_fields = 'ItemID Name ItemType ItemTypeName Quality MaxStack MaxBagNum UseLevel AutoUse CanSell CanCompose UseComposeNeedCnt CanSelectBox Func.FuncValue Func.ArrFuncParam.0 Func.ArrFuncParam.1 Func.ArrFuncParam.2 DecomposeMoneyType DecomposeMoneyCnt DecomposeItemID DecomposeItemCnt GetWayID.0 GetWayID.1 GetWayID.2 GetWayID.3'
    yield 'items', item_fields+' FunctionSymbol CurrencyName ReturnItemName', (
        [*selected(r,item_fields), labels[6932].get(r['Func.FuncValue'],''),money(r['DecomposeMoneyType']),name(r['DecomposeItemID'])]
        for r in goods.values())
    keys = 'SortNO ID Name Desc Classify ClassifySubType ShowProgress Behavior.ID Behavior.Type Behavior.Param.0 Behavior.Param.1 Behavior.Param.2 MaxProgress IsHide JumpID BootyIDList.0 BootyIDList.1 BootyIDList.2'
    yield 'achievements',keys,(selected(r,keys) for r in tables['AchieveBase'])
    keys = 'Key Label Value'
    yield 'bounty',keys,(selected(r,keys) for r in tables['RewardMissionParam'])
    keys = 'ShopType ShopName FuncID AutoRefreshItemCnt AutoRefreshType AutoRefreshParams.0 AutoRefreshParams.1 RefreshLadderID DailyRefreshCnt DailyFreeRefreshCnt LoginAutoRefreshTime FreeRefreshInterval IsUnlimitedBuy IsLoginRefreshCheckLimit'
    yield 'shops',keys,(selected(r,keys) for r in tables['ShopType'])
    keys = 'ShopID Name CurrencyType CurrencyNum Discount ItemID ItemNum LimitNum LevelMin LevelMax'
    yield 'static_items',keys+' CurrencyName GoodsName',([*selected(r,keys),money(r['CurrencyType']),name(r['ItemID'])] for r in tables['ShopItem'])
    keys = 'PriceID Num CurrencyType CurrencyNum'
    ladders = {s['RefreshLadderID'] for s in tables['ShopType']}|{1201}
    yield 'prices',keys+' CurrencyName',([*selected(r,keys),money(r['CurrencyType'])] for r in tables['LadderPrice'] if r['PriceID'] in ladders)
    keys = 'BootyPoolID BootyPoolName DrawCardType TabID TabSubID UnlockLevel CostItemID CostCurrentyType CostCurrentyCnt FreeRefreshInterval ChouKaInfoList.0.Cnt ChouKaInfoList.0.Discount ChouKaInfoList.1.Cnt ChouKaInfoList.1.Discount ChouKaInfoList.2.Cnt ChouKaInfoList.2.Discount EnsureID EnsureType EnsureHeroID EnsureCnt'
    yield 'pools',keys+' CostName CurrencyName',([*selected(r,keys),name(r['CostItemID']),money(r['CostCurrentyType'])] for r in tables['BootyPool'])
    booty = defaultdict(list)
    for r in tables['Booty']:
        booty[r['BootyID']].append(r)
    def prize(r):
        return heroes.get(r['ItemID'],'') if r['ItemType']==5 else name(r['ItemID'])
    shards = []
    for row in goods.values():
        if not row['UseComposeNeedCnt']:
            continue
        check(row['Func.FuncValue']==2, 'shard function')
        param = row['Func.ArrFuncParam.0']
        match = booty.get(param, [])
        for reward in match or [None]:
            result = [reward['ItemType'],reward['ItemID'],reward['ItemCnt'],prize(reward),reward['BootyType'],reward['AwardCnt'],reward['RandParam']] if reward else [''] * 7
            shards.append([row['ItemID'],row['Name'],row['UseComposeNeedCnt'],param,len(match),*result])
    yield 'shards','ItemID Name UseComposeNeedCnt Param0 MatchingBootyRows CandidateType CandidateID CandidateCount CandidateName BootyType AwardCnt RandParam',shards
    refs = [('Achievement',r['ID'],i,r['BootyIDList.'+str(i)]) for r in tables['AchieveBase'] for i in range(3) if r['BootyIDList.'+str(i)]]
    refs.extend(('AccumulativeDraw',r['DrawCardPoolID'],r['AccumulativeCnt'],r['AccumulativeBootyID']) for r in tables['ChouKaAccumulativeAward'])
    prizes = []
    for group, key, slot, award in refs:
        if not booty[award]:
            prizes.append([group,key,slot,award,*['']*10])
        for r in booty[award]:
            prizes.append([group,key,slot,award,*selected(r,'BootyType AwardCnt RandParam MinLevel MaxLevel ItemType ItemID ItemCnt'),
                           prize(r),r['BootyQuality']])
    yield 'rewards', 'System ID SlotOrDraws BootyID BootyType AwardCnt RandParam MinLevel MaxLevel ItemType ItemID ItemCnt Name Quality', prizes
    conversion = []
    for r in tables['EquipDecompose']:
        for j in range(2):
            a,b = [r['CurrencyList.%d.'%j+key] for key in ('CurrencyType','CurrencyCnt')]
            if a: conversion.append(['Equip',r['EquipLevel'],r['EquipQuality'],r['EquipStar'],a,money(a),b])
    for r in tables['HeroDecompose']:
        conversion.append(['Hero',r['HeroID'],'',r['Star'],r['MoneyType'],money(r['MoneyType']),r['MoneyNum']])
    yield 'salvage','System LevelOrHeroID Quality Star CurrencyType CurrencyName Amount',conversion


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--init',type=Path)
    p.add_argument('--cache',type=Path)
    p.add_argument('--write',action='store_true')
    args=p.parse_args()
    if bool(args.init)!=bool(args.cache) or (args.write and not args.init):
        p.error('Supply --init and --cache together to extract')
    if args.init:
        for stem,header,data in generate(args.init,args.cache):
            result = encode(header,data)
            path = HERE / (stem+'.tsv')
            if args.write:
                path.write_bytes(result)
            else:
                check(path.read_bytes()==result, stem)
    verify()


def verify():
    table = lambda n: list(rows(HERE/(n+'.tsv')))
    counts = {'items':2017, 'achievements':345, 'pools':61, 'shops':14, 'static_items':6, 'prices':20,
              'salvage':29, 'rewards':585, 'bounty':7, 'sources':15, 'currencies':115, 'constants':186,
              'shards':282}
    for k,v in counts.items():
        group = table(k)
        check(len(group)==v and all(None not in r and None not in r.values() for r in group),k)
    check(len({r['ItemID'] for r in table('items')})==2017,'item IDs')
    check(sum(r['UseComposeNeedCnt']!='0' for r in table('items'))==155,'composable')
    check(sum(r['DecomposeItemID']!='0' for r in table('items'))==45,'decomposition')
    curr = {int(r['CurrencyType']):r for r in table('currencies')}
    check(len(curr)==115 and curr[15]['ReadField']=='FriendVal','currency table')
    check(sum(r['SameDirectField']=='1' for r in curr.values())==87,'currency switch')
    check(curr[8]['Read9474']=='L0198' and curr[8]['Update9451']=='L0467','activity is separate')
    check(all(r['ReadFieldID']==r['WriteFieldID'] and r['ReadFieldID'] for r in curr.values() if r['SameDirectField']=='1'),'symmetric')
    check({r['ID'] for r in table('achievements')}=={r['ID'] for r in table('rewards') if r['System']=='Achievement'},'achievement link')
    check(len({(r['ID'],r['SlotOrDraws']) for r in table('rewards') if r['System']=='AccumulativeDraw'})==232,'draw bonuses')
    check(all(r['Name'] for r in table('rewards')),'names')
    methods = set((HERE/'methods.txt').read_text().split())
    check(len(methods)==140,'methods')
    edges = table('paths')
    check(len(edges)==49 and all(e['Caller'] in methods and e['Callee'] in methods for e in edges),'reading paths')
    check(len({x['ItemID'] for x in table('shards')})==155,'shard candidates')
    check([x['ItemID'] for x in table('shards') if x['MatchingBootyRows']=='0']==['32115'],'unmatched shard')
    print('Verified inventory projections.')


if __name__=='__main__':
    main()
