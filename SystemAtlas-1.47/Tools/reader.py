"""Rebuild the searchable offline reader from the distributed TSV files."""
from pathlib import Path
import csv,json,sys
base=Path(__file__).resolve().parents[1]
def rows(n):
    with (base/(n+'.tsv')).open(encoding='utf8',newline='') as f:yield from csv.DictReader(f,delimiter='\t')
cards=[]
def card(section,kind,code,title,*lines):
    cards.append([section,kind,code,title,'\n'.join(x for x in lines if x)])
def add(name,value):
    return name+' '+str(value) if value else ''
byID={r['FuncID']:r for r in rows('Functions/functions') if r['Variant']=='gat'}
for r in rows('Coverage/functions'):
    g=byID[r['FuncID']]
    card('功能',r['Category'],r['FuncID'],r['FuncName'],
      '等級欄 '+r['OpenLevel']+'　開服天數欄 '+r['OpenSvrDayCnt'],g['NotOpenTipsDesc'],
      add('上層',r['ParentName']),add('相關任務',r['RelatedMissionIDs']),add('途徑',r['WayIDs']),add('途徑另查這項功能',r['CheckWayIDs']),
      add('程式候選方法',r['MethodIDs']),r['EnumName'],'舊首頁已有名稱' if r['PriorNamed']=='1' else '本次補上首頁名稱')
for r in rows('Functions/missions'):
    card('任務','日任' if r['MissionType']=='0' else '週任',r['MissionID'],r['MissionDesc'],
         '目標 '+r['MaxProgress']+'　活躍度 '+r['ActiveDegree']+'　獎組 '+r['RewardID'],
         '行為 '+r['BehaviorID']+'　參數 '+', '.join(r['P'+i] for i in '012'),
         '途徑 '+r['JumpID']+'　'+r['WayName']+' → 鍵 '+r['Key']+' → M'+r['HandlerID'],
         '前次已追蹤' if r['PriorRoute']=='1' else '本次補追按鈕路徑')
for r in rows('Community/GuildTasks'):
    card('任務','幫會',r['TaskID'],r['TaskDesc'],'級距 '+r['DangWei']+'　目標 '+r['TotalProgress']+'　行為 '+r['Behavior.ID'],
         '跳轉 '+r['JumpPathID']+'　獎組 '+r['BootyID'])
for r in rows('Functions/ways'):
    card('途徑',r['Status'],r['WayID'],r['WayName'],'鍵 '+r['Key']+(' → M'+r['HandlerID'] if r['HandlerID'] else ''),
         add('功能',r['FuncName']),add('相關任務',r['MissionIDs']),add('檢查功能',r['CheckFuncIDs']),add('活動類型',r['ActivityTypes']))
for r in rows('Inventory/achievements'):
    card('成就','成就',r['ID'],r['Name'],'目標 '+r['MaxProgress']+'　行為 '+r['Behavior.ID']+'　跳轉 '+r['JumpID'],
         '途徑表缺少 154' if r['JumpID']=='154' else '')
for r in rows('Inventory/items'):
    ids=[r['GetWayID.'+i] for i in '0123' if r['GetWayID.'+i]!='0']
    card('物品',r['ItemTypeName'] or '未命名類型',r['ItemID'],r['Name'] or '無短名',
         '品階 '+r['Quality']+'　堆疊欄 '+r['MaxStack'],add('取得途徑',' · '.join(ids)),r['FunctionSymbol'])
for r in rows('Coverage/activities'):
    card('活動','類型列舉',r['ActivityType'],r['Name'].removeprefix('ACTIVITY_TYPE_'),add('程式候選方法',r['MethodIDs']),add('途徑',r['WayIDs']),'類型代號無法判定活動是否開放')
for r in rows('Coverage/params'):
    card('參數','功能參數',r['ParamID'],r['ResDef'] or '無同值名稱','GAT '+r['GatFloat']+'　定點換算 '+r['FixedDiv2Pow32'],add('程式候選方法',r['MethodIDs']))
for r in rows('Coverage/red'):
    card('提醒','紅點列舉',r['RedID'],r['Name'],add('程式候選方法',r['MethodIDs']))
for r in rows('Modes/Modes'):
    card('模式','關卡類型',r['LogicType'],r['Name'].removeprefix('CHAPTER_TYPE_'),r['Chapters']+' 章　'+r['Levels']+' 關',add('挑戰編號',r['LevelChallengeIDs']))
for r in rows('Growth/flows'):
    card('養成','操作',r['FuncID'],r['Action'],'按鈕 M'+r['Button']+' '+r['ButtonName'],'請求 M'+r['Request']+'　配對回覆 M'+r['PairedResponse'],r['RelatedConfig'])
for r in rows('Community/Calls'):
    card('社群',r['Section'],'M'+r['Caller'],r['Note'],r['From']+' '+r['Label']+' → M'+r['Callee']+' '+r['To'])
for r in rows('Inventory/paths'):
    card('背包',r['Topic'],'M'+r['Caller'],r['Meaning'],r['Label']+' → M'+r['Callee'])
mode=dict(declared='完整欄位',empty='空表',stride='定長位置',runs='分段位置',prefix='部分欄位',counterpart='對照候選')
for r in rows('Tables/catalog'):
    card('設定表',mode[r['Reading']],r['Variant'],r['Resource'],r['Rows']+' 筆　輸出 '+r['ExportedColumns']+' 欄',r['Type'],'Tables/'+r['Output'],
         '舊庫有來源記錄' if r['PriorReferences'] else '本次比對未見同名來源')
method={r['MethodID']:r for r in rows('Logic/methods') if r['Topic']}
for r in rows('Logic/focus-methods'):
    m=method[r['MethodID']]
    card('方法',r['Topic'],'M'+r['MethodID'],r['Owner'],
        ('Logic/'+m['File']+' 第 '+m['StartLine']+' 行　共 '+m['Instructions']+' 條') if m['File'] else '僅列介面',add('先前指令索引',m['PriorBody']))
s=(base/'Tools/template.html').read_text(encoding='utf8')
s=s.replace('/*DATA*/[]',json.dumps(cards,separators=(',',':'),ensure_ascii=False).replace('<','\\u003c'))
Path(sys.argv[1] if len(sys.argv)>1 else base/'Reader.html').write_text(s,encoding='utf8')
print(len(cards),'entries')
