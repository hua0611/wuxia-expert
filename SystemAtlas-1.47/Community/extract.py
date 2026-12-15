"""Join 1.47 community configuration with method-specific client decisions."""
import argparse
import csv
import hashlib
from pathlib import Path
import struct
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
REF = ROOT / 'Unity/Reference/Client/Progression'
META = ROOT / 'Unity/Reference/Metadata'
GUILD = {233,401,402,405,407,409,451,457}
ZONE = {451,452,456,457,460}
FILES = ('GuildRoles', 'GuildLevels', 'GuildTasks', 'GuildBoxes', 'GuildDonate',
         'WarSchedule', 'WarRanks', 'WarPrizes', 'Dungeon', 'TeamTasks', 'TeamParams',
         'Ranks', 'Bond', 'Gates', 'Rewards', 'Fields', 'Sources')

def require(ok, note):
    if not ok:
        raise ValueError(note)

def read(p):
    with p.open(encoding='utf8',newline='') as src:
        return list(csv.DictReader(src,delimiter='\t'))

def write(out,name,rows):
    rows=list(rows)
    with (out/(name+'.tsv')).open('w',encoding='utf8',newline='') as dst:
        w=csv.DictWriter(dst,fieldnames=rows[0].keys(),delimiter='\t',lineterminator='\n')
        w.writeheader()
        w.writerows(rows)

def sha(raw):
    return hashlib.sha256(raw).hexdigest()

def parse(raw,schema,fields):
    magic,size,_,count,_=struct.unpack_from('>5I',raw)
    require(magic==11759 and size==len(raw),'header')
    pos=20
    result=[]
    for i in range(count):
        row={}
        for fmt,key in zip(schema,fields.split(),strict=True):
            if fmt=='s':
                n=struct.unpack_from('>I',raw,pos)[0]
                pos+=4
                require(0<n<=size-pos and raw[pos+n-1]==0,(key,i))
                v=raw[pos:pos+n-1].decode('utf8')
                pos+=n
            else:
                v=struct.unpack_from('>'+fmt,raw,pos)[0]
                pos+=struct.calcsize('>'+fmt)
            if not key.startswith('_'):
                row[key]=v
        result.append(row)
    require(pos==size,(fields,pos,size))
    return result

def extract(bins,out):
    sys.path.insert(0,str(ROOT/'DailyActivity-1.47/Missions'))
    from extract import parse as source_table
    out.mkdir(exist_ok=True,parents=True)
    sources=[]
    def decode(name,schema=None,fields=None):
        f=bins/('gat_'+name.lower())
        raw=f.read_bytes()
        result=parse(raw,schema,fields) if schema else list(source_table(name,raw))
        sources.append(dict(Source=f.name,Rows=len(result),SHA256=sha(raw)))
        return result
    def rows(name,schema,fields):
        data=decode(name,schema,fields)
        reference=REF/(name+'.tsv')
        if reference.exists():
            old=read(reference)
            require(len(old)==len(data),name)
            for a,b in zip(data,old):
                for k in b:
                    if k in a:
                        require(str(a[k])==b[k],(name,k,a[k],b[k]))
        return data
    def names(prefix,n):
        return ' '.join(prefix+'.'+str(i) for i in range(n))
    perks={r['PrivilegeID']:r['PrivilegeDesc'] for r in rows('GuildRankPowerConfig','is','PrivilegeID PrivilegeDesc')}
    ranks=rows('GuildRankConfig','is'+'i'*11,'RankType RankNameID '+names('PrivilegeTypeList',11))
    write(out,'GuildRoles', [dict(RankType=r['RankType'],RankName=r['RankNameID'],
         **{str(k)+'_'+v:int(k in list(r.values())[2:]) for k,v in perks.items()}) for r in ranks])
    levels=rows('GuildLevelConfig','i'*7,'GuildLevel GuildMaxNum GuildNeedExp '+ ' '.join(
        'RankIncreasesList.'+str(i)+'.'+k for i in range(2) for k in ('RankID','MemberCnt')))
    tiers=rows('GuildActiveTaskDangWeiConfig','iii','DangWei LevelLowerLimit LevelUpperLimit')
    def with_tier(r):
        band,=[t for t in tiers if t['DangWei']==r['DangWei']]
        return dict(**band,**{k:v for k,v in r.items() if k!='DangWei'})
    write(out,'GuildLevels',[dict(r,DangWei=next(t['DangWei'] for t in tiers
        if t['LevelLowerLimit']<=r['GuildLevel']<=t['LevelUpperLimit'])) for r in levels])
    behavior='Behavior.ID Behavior.Type '+names('Behavior.Param',3)
    guild=rows('GuildTaskConfig','iis'+'i'*9,'DangWei TaskID TaskDesc '+behavior+' TotalProgress BootyID SystemID JumpPathID')
    boxes=rows('GuildWeeklyActiveTaskConfig','iIiI','DangWei ActiveDegreeID Activeness BootyID')
    write(out,'GuildTasks',map(with_tier,guild))
    write(out,'GuildBoxes',map(with_tier,boxes))
    params={r['FuncID']:int(r['Value']) for r in decode('GuildParamConfig','if','FuncID Value') if r['FuncID'] in (21,22)}
    prices=rows('LadderPriceConfig','iiii','PriceID Num CurrencyType CurrencyNum')
    donate=rows('GuildDonateConfig','ii','DonateCnt DonateBootyID')
    write(out,'GuildDonate',[dict(r,**d,BaseLimit=params[22]) for d in donate for r in prices
          if r['PriceID']==params[21] and r['Num']==d['DonateCnt']])
    stages=rows('GuildWarStageConfig','is'+'i'*9,'Stage StageName '+names('LimitTypeList',9))
    schedule=rows('GuildWarOpenConfig','i'*6,'OpenID OpenWeekDay OpenDayTime KeepTime Stage BattleOpponentNum')
    write(out,'WarSchedule',[dict(r,StageName=s['StageName'],
        LimitTypes=','.join(str(s[k]) for k in names('LimitTypeList',9).split() if s[k]))
        for r in schedule for s in stages if s['Stage']==r['Stage']])
    war=rows('GuildWarRankConfig','isiiiiissiiiis',
        'Rank RankName WinScore FailScore MinRankScore GuildRankID PersonRankID _Img _Icon WinPrizeID LosePrizeID GuildRankBootyID PersonRankBootyID _Bg')
    prizes=rows('GuildWarRankBootyConfig','iiii','RankBootyID RankUp RankDown BootyID')
    write(out,'WarRanks',war)
    write(out,'WarPrizes',[dict(Rank=r['Rank'],Board=k,RankID=r[k+'RankID'],**p)
        for r in war for k in ('Guild','Person') for p in prizes if p['RankBootyID']==r[k+'RankBootyID']])
    dungeon=rows('GuildDungeonParamConfig','isQ','FuncID FuncDesc FuncVal')
    write(out,'Dungeon',[r for r in dungeon if '协助' in r['FuncDesc'] or '援助' in r['FuncDesc'] or '求助' in r['FuncDesc'] or r['FuncID']==47])
    team=rows('TeamChallengeAchievemenTaskConfig','iIssBiiiiiIIBI','SortNO ID Name Desc ShowProgress '+behavior+' BootyID MaxProgress IsHide JumpID')
    write(out,'TeamTasks',team)
    write(out,'TeamParams',rows('TeamChallengeConstantConfig','ii','Type Param'))
    boards=rows('RankConfig','IIIsiiiiiBBBii'+'i'*4+'BBII',
          'RankID RankSort ParentID RankName MaxRecord MaxShow ServerRank MinLevel MinValue IsShow WeChatIsShow IsActivityRank FuncId ActivityType EventType '+names('EventParam',3)+' IsSvr IsCrossSvr StartTime EndTime')
    write(out,'Ranks',[dict(r,GuildBranch=int(r['RankID'] in GUILD),ZoneOnly=int(r['RankID'] in ZONE),
                             LocalOnly=int(r['RankID']==458)) for r in boards])
    groups=rows('HeroBookBondsGroupConfig','iiHHsi'+'H'*10,'BondsID ChapterID Priority ShowType ShowName Quality '+names('_Tag',10))
    costs=' '.join('Cost.'+str(i)+'.'+k for i in range(5) for k in ('ItemID','ItemCnt'))
    stars=rows('HeroBookBondsUpStarConfig','iHs'+'II'*5+'H'+'hBf'*3,'BondsID Star BondsName '+costs+' Score '+names('_Attr',9))
    write(out,'Bond',[dict(ChapterID=g['ChapterID'],Name=g['ShowName'],**s)
                      for g in groups if '師徒' in g['ShowName'] for s in stars if s['BondsID']==g['BondsID']])
    gates='FuncID FuncName OpenLevel OpenSvrDayCnt OpenHuYouLevel HeroCount OpenDifficult OpenLevelID ParentFuncID'.split()
    write(out,'Gates',[{k:r[k] for k in gates} for r in decode('FuncOpenConfig')
        if r['FuncID'] in (108,109,110,304,309,310,701,713,716,738,952)])
    goods={r['ItemID']:r['Name'] for r in decode('GoodsConfig')}
    wanted={r['BootyID'] for r in guild+boxes+prizes+team}|{r['DonateBootyID'] for r in donate}
    wanted.update(r[k] for r in war for k in ('WinPrizeID','LosePrizeID'))
    write(out,'Rewards',[dict(r,ItemName=goods.get(r['ItemID'],'')) for r in decode('BootyConfig') if r['BootyID'] in wanted])
    types={r['TypeID']:r['FullName'] for r in read(META/'types.tsv')}
    select={2478,2487,2493,2495,2505,2539,2545,2546,2755,2768,2769,5250,77815,5274,6514,6515,6517,6518,
            51207,71645,71646,73888,73891,73894,73895,73896,73898,73900,76899,76902,77069,74802,74806,74809,74814,74816,74818,74820,74821,74823,74824,74825}
    write(out,'Fields',[dict(Type=types[r['TypeID']],**r) for r in read(META/'fields.tsv')
        if int(r['FieldID']) in select or int(r['TypeID']) in (8174,7319)])
    if (HERE/'Sources.tsv').exists():
        require(read(HERE/'Sources.tsv')==[{k:str(v) for k,v in s.items()} for s in sources],'source release')
    write(out,'Sources',sources)
    write(out,'hashes',[dict(File=f+'.tsv',SHA256=sha((out/(f+'.tsv')).read_bytes())) for f in FILES])

def verify(out):
    guide=read(HERE/'Guide.tsv')
    ids=(HERE/'methods.txt').read_text(encoding='utf8').split()
    require(len(ids)==len(set(ids))==140 and ids==[r['MethodID'] for r in guide],'guide')
    calls=read(HERE/'Calls.tsv')
    require(len(calls)==97 and all(r['Caller'] in ids for r in calls),'call sites')
    focus=HERE.parent/'Logic/focus.tsv'
    if focus.is_file():
        edges={(r['Caller'],r['Label'],r['Callee']) for r in read(focus)}
        for r in calls:
            require((r['Caller'],r['Label'],r['Callee']) in edges,r)
    hashes=read(out/'hashes.tsv')
    require({r['File'] for r in hashes}=={k+'.tsv' for k in FILES},'files')
    for r in hashes:
        require(sha((out/r['File']).read_bytes())==r['SHA256'],r['File'])
    data={k:read(out/(k+'.tsv')) for k in FILES}
    for k,v in data.items():
        require(all(None not in r and None not in r.values() for r in v),k)
    for k,n in [('GuildLevels',15),('GuildTasks',30),('GuildBoxes',25),('WarSchedule',16),('WarRanks',3),
                ('WarPrizes',30),('GuildRoles',4),('Bond',5),('TeamTasks',58),('Ranks',99)]:
        require(len(data[k])==n,k)
    for band in range(1,6):
        require([int(r['Activeness']) for r in data['GuildBoxes'] if int(r['DangWei'])==band]==[100,200,400,600,800],band)
    require([int(r['CurrencyNum']) for r in data['GuildDonate']]==[0,0,20,20,20,20],'price')
    require([int(r['Param']) for r in data['TeamParams'] if int(r['Type']) in (5,1005)]==[5,5],'urge')
    all_ids={r['BootyID'] for r in data['Rewards']}
    for k in ('GuildBoxes','GuildTasks','WarPrizes','TeamTasks'):
        require(all(r['BootyID'] in all_ids for r in data[k]),k)
    require({int(r['RankID']) for r in data['Ranks'] if r['GuildBranch']=='1'}==GUILD,'guild branches')
    require({int(r['RankID']) for r in data['Ranks'] if r['ZoneOnly']=='1'}==ZONE,'zone branches')
    require({r['RankID'] for r in data['Ranks'] if r['LocalOnly']=='1'}=={'458'},'local branch')
    require(all(r['DonateBootyID'] in all_ids for r in data['GuildDonate']),'donation rewards')
    require(all(r[k] in all_ids for r in data['WarRanks'] for k in ('WinPrizeID','LosePrizeID')),'war rewards')
    require([int(r['Star']) for r in data['Bond']]==[1,2,3,4,5],'bond')
    print('Community:', len(data['Sources']), 'tables checked,',len(all_ids),'reward groups,',len(data['Rewards']),'item rows.')

if __name__=='__main__':
    arg=argparse.ArgumentParser(description=__doc__)
    arg.add_argument('--bins',type=Path)
    arg.add_argument('--out',type=Path,default=HERE)
    a=arg.parse_args()
    if a.bins:extract(a.bins,a.out)
    verify(a.out)
