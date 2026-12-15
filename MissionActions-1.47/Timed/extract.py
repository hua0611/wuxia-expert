"""Read version 1.47 resource records and cross-check local event tables."""
import argparse
import csv
import hashlib
from pathlib import Path
from datetime import datetime, timezone
from collections import defaultdict
import struct
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[1]
# Column order follows the stored bytes, not the in-memory layout of the notification.
SCHEMA={
 'CarnivalTask':('gat_carnivaltaskconfig',42,'IIsIB','ActivityID TaskID TaskTitle Days Type'),
 'CarnivalSubTask':('gat_carnivalsubtaskconfig',240,'IIIIsIIIIIIIII','ActivityID TaskSubID TaskID Unknown0 TaskDesc BootyID BehaviorIDCandidate BehaviorTypeCandidate Param0 Param1 Param2 MaxProgressCandidate GiftID JumpWinCandidate'),
 'CarnivalGift':('gat_carnivalgiftconfig',56,'IIIIIIIII','ActivityID GiftID BootyID ShopTypeCandidate ShopIDCandidate MoneyTypeCandidate OriPriceCandidate SalePriceCandidate LimitCntCandidate'),
 'CarnivalThreshold':('gat_carnivaltaskcntawardconfig',12,'III','ActivityID TaskCnt BootyID'),
 'SeasonRegion':('seasonregionopenconfig',14,'IIII','SeasonID RegionID OpenTime CloseTime'),
 'SFERegion':('sferegionopenconfig',9,'IIII','SeasonID RegionID OpenTime CloseTime'),
 'SeasonStage':('seasonstageconfig',22,'IIsBIIsII','SeasonID StageID StageName IsHidden OpenOffset CloseOffset StageDesc BootyID SubsidiaryID'),
 'SeasonModule':('gat_seasonmoduleconfig',84,'IIIssIII','SeasonID ModuleID FuncOpenID ModuleName _Icon IsOpen OpenStage CloseStage'),
 'SeasonExperienceTask':('gat_seasonexperiencetaskconfig',385,'IBIsIII','SeasonID TaskType TaskID TaskTitle SystemID GoToID SortId'),
}
for variant,prefix,n,m in [('Area','gat_areapvp',7,23),('MtCross','mtcrossareapvp',4,28)]:
    SCHEMA.update({
     variant+'Region':(prefix+'regionopenconfig',10,'IIIII','SeasonID GameType RegionID OpenTime CloseTime'),
     variant+'Timeline':(prefix+'timelineconfig',n,'IIIsIIIII','SeasonID TimeAxisID SegmentID SegmentName SegmentType StartOffset EndOffset ScheduleTemplateID MatchGroupID'),
     variant+'Session':(prefix+'stagesessionconfig',m,'IIIsIII','ScheduleTemplateID ScheduleID ScheduleType ScheduleName StartOffset EndOffset IsBetOpen'),
     variant+'Shop':(prefix+'guessshopconfig',22,'IIsiiiIii','GoodsID Sort GoodsName FarmLevel ShoppingLimitType ShoppingLimitCnt BootyID CostMoneyType CostMoneyCnt'),
     variant+'Reward':(prefix+'rewardconfig',8,'IIII','AreaPvpID StageID StageBootyID GuildBootyID')
    })

def require(value,label):
    if not value:
        raise ValueError(label)

def rows(path):
    with path.open(encoding='utf8',newline='') as f:
        return list(csv.DictReader(f,delimiter='\t'))

def write(path,values):
    with path.open('w',encoding='utf8',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(values[0]),delimiter='\t',lineterminator='\n')
        w.writeheader()
        w.writerows(values)

def parse(raw,number,schema,fields):
    magic,size,_,count,_=struct.unpack_from('>5I',raw)
    require((magic,size,count)==(11759,len(raw),number),fields)
    p=20
    for i in range(number):
        row={}
        for key,fmt in zip(fields.split(),schema,strict=True):
            if fmt=='s':
                length=struct.unpack_from('>I',raw,p)[0]
                p+=4
                require(0<length<=size-p and raw[p+length-1]==0,(key,length,p))
                value=raw[p:p+length-1].decode('utf8')
                require(not value.startswith(('=','+','-','@')) and not any(c in value for c in '\t\r\n'),key)
                p+=length
            else:
                value=struct.unpack_from('>'+fmt,raw,p)[0]
                p+=struct.calcsize('>'+fmt)
            if not key.startswith('_'):
                row[key]=value
        if 'OpenTime' in row:
            for key in ('OpenTime','CloseTime'):
                row[key+'UTC']=datetime.fromtimestamp(row[key],timezone.utc).isoformat()
        yield row
    require(p==size,(p,size,fields))

def digest(raw):
    return hashlib.sha256(raw).hexdigest()

def extract(bins,out):
    sys.path.insert(0,str(ROOT/'DailyActivity-1.47/Missions'))
    from extract import parse as mission_table
    out.mkdir(parents=True,exist_ok=True)
    index=[]
    data={}
    for key,(name,num,fmt,fields) in SCHEMA.items():
        raw=(bins/name).read_bytes()
        data[key]=list(parse(raw,num,fmt,fields))
        index.append(dict(Table=key,Source=name,Rows=num,SHA256=digest(raw)))
    for key in ('BootyConfig','GoodsConfig','CurrencyTypeConfig'):
        name='gat_'+key.lower()
        raw=(bins/name).read_bytes()
        data[key]=list(mission_table(key,raw))
        index.append(dict(Table=key,Source=name,Rows=len(data[key]),SHA256=digest(raw)))
    if (HERE/'sources.tsv').exists():
        require(rows(HERE/'sources.tsv')==[{k:str(v) for k,v in r.items()} for r in index],'version drift')
    goods={r['ItemID']:r['Name'] for r in data['GoodsConfig']}
    currency={r['CurrencyType']:r['CurrencyName'] for r in data['CurrencyTypeConfig']}
    wanted={r[f] for k in SCHEMA for r in data[k] for f in r if f.endswith('BootyID') and r[f]}
    links=defaultdict(list)
    for r in data['BootyConfig']:
        if r['BootyID'] in wanted:
            links[r['BootyID']].append(dict(r,ItemName=goods.get(r['ItemID'],'')))
    for key in ('AreaShop','MtCrossShop'):
        for r in data[key]:
            r['CostCurrencyName']=currency.get(r['CostMoneyType'],'')
    for k in SCHEMA:write(out/(k+'.tsv'),data[k])
    write(out/'sources.tsv',index)
    write(out/'RewardItems.tsv',[r for bundle in sorted(links) for r in links[bundle]])
    write(out/'RewardLinks.tsv',[dict(BootyID=i,Rows=len(links[i])) for i in sorted(wanted)])
    day={(r['ActivityID'],r['TaskID']):r['Days'] for r in data['CarnivalTask']}
    login=[]
    for r in data['CarnivalSubTask']:
        if r['BehaviorIDCandidate']==52:
            award,=links[r['BootyID']]
            login.append(dict(ActivityID=r['ActivityID'],GroupDay=day[r['ActivityID'],r['TaskID']],
                              ProgressDay=r['MaxProgressCandidate'],TaskSubID=r['TaskSubID'],TaskDesc=r['TaskDesc'],BootyID=r['BootyID'],
                              ItemID=award['ItemID'],ItemName=award['ItemName'],ItemCnt=award['ItemCnt']))
    write(out/'CarnivalLogin.tsv',login)
    types={r['TypeID']:r['FullName'] for r in rows(ROOT/'Unity/Reference/Metadata/types.tsv')}
    write(out/'RuntimeFields.tsv',[dict(Type=types[r['TypeID']],**r)
        for r in rows(ROOT/'Unity/Reference/Metadata/fields.tsv') if int(r['TypeID']) in
        {7367,7369,7371,7372,*range(8836,8847),9912} or 7565<=int(r['FieldID'])<=7572])
    paths=[out/(k+'.tsv') for k in [*SCHEMA,'sources','CarnivalLogin','RewardItems','RewardLinks','RuntimeFields']]
    write(out/'hashes.tsv',[dict(File=p.name,SHA256=digest(p.read_bytes())) for p in paths])

def verify(out):
    files=rows(out/'hashes.tsv')
    require(len(files)==len(SCHEMA)+5,'files')
    for r in files:
        require(digest((out/r['File']).read_bytes())==r['SHA256'],r['File'])
    data={k:rows(out/(k+'.tsv')) for k in SCHEMA}
    for k,table in data.items():
        require(len(table)==SCHEMA[k][1],k)
        for r in table:
            require(None not in r and None not in r.values(),k)
    tasks={(r['ActivityID'],r['TaskID']) for r in data['CarnivalTask']}
    subtasks=data['CarnivalSubTask']
    require(len(tasks)==42 and tasks=={(r['ActivityID'],r['TaskID']) for r in subtasks},'task groups')
    gifts={(r['ActivityID'],r['GiftID'],r['BootyID']) for r in data['CarnivalGift']}
    require(len(gifts)==56 and gifts=={(r['ActivityID'],r['GiftID'],r['BootyID']) for r in subtasks if r['GiftID']!='0'},'gifts')
    login=rows(out/'CarnivalLogin.tsv')
    require([int(r["GroupDay"]) for r in login]==list(range(1,8))*2,"groups")
    require([(int(r["ProgressDay"]),int(r['ItemID']),int(r['ItemCnt'])) for r in login]==
            [(i,99003,100 if i<=7 else 200) for i in range(1,15)],'login')
    for kind in ('Area','MtCross'):
        require(all(int(r['OpenTime'])<int(r['CloseTime']) for r in data[kind+'Region']),'times')
    links={r['BootyID']:int(r['Rows']) for r in rows(out/'RewardLinks.tsv')}
    require(all(links[r['BootyID']]>0 for k in ('CarnivalSubTask','CarnivalThreshold','AreaShop','MtCrossShop') for r in data[k]),'missing prizes')
    print('Timed:',len(SCHEMA),'tables,',sum(map(len,data.values())),'rows,',sum(links.values()),'item links,',sum(not v for v in links.values()),'unresolved IDs')

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--bins',type=Path)
    ap.add_argument('--out',type=Path,default=HERE)
    args=ap.parse_args()
    if args.bins:extract(args.bins,args.out)
    verify(args.out)
