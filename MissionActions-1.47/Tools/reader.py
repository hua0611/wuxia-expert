"""Build a single offline reading page from the checked tables and C# examples."""
import argparse
import csv
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CHOICES = {
  '2001': (49151, 'Travel/Tour.tsv', '選定關卡的體力消耗取自 TourCostStma。657 筆非零設定都是 15。'),
  '2002': (12030,'Social/channel-names.tsv','世界入口選擇頻道 4，介面設定倒數 5 秒。另一張表把頻道 2 稱為世界，不能混用。'),
  '2005': (9863, 'Arena/PvpParamConfig.tsv','每日免費 5 次。超過時檢查演武令 11001，另有活動和陣容條件。'),
  '2006': (49580,'Travel/Price.tsv','購買基數 3 次，每次顯示增加 15 體力。十檔價格均為 60 金綠玉，仍需實際扣款資料核對。'),
  '2007': (7141,'Social/friends.tsv','贈送成功提示與好友資料刷新分開處理。每人 1 次、每日 20 次是表內參數。'),
  '2011': (34690,'Books/study.tsv','以當前等級取成本，下一級取星級門檻。某些材料需要先選滿碎片。'),
  '3001': (5667,'Books/pools.tsv','跳轉途徑 112 與一般招募共用鍵 111。回覆依抽取類型分流。十抽是否直接增加十次進度仍待確認。'),
  '3002': (102148,'Arena/PvpScoreConfig.tsv','本服戰鬥限時 90 秒，時鐘超過 40 秒才可能狂暴。任務要求參與，完賽與計次的關係仍待確認。'),
  '3004': (49163,'Travel/Settings.tsv','快速遊歷基數 3 次，另計特權、已用和額外次數。日任 2001 和週任 3004 的行為編號不同。'),
  '3008': (7073,'Social/friends.tsv','日任 2007 和週任 3008 行為相同。成功提示無法證明一鍵贈送會增加幾次進度。'),
  '3010': (12032,'Checkout/enums.tsv','導向每日禮包，檢查功能 357 和活動 8。卡片分免費、付費、遊戲貨幣。尚無交易認列規則。'),
  '寶箱': (22361,'Rewards/retrieve.tsv','昨日未領寶箱的普通找回比例為 75%，完美找回為 100%。當日逐箱門檻和獎品需另查通知。'),
  '簽到': (48030,'Rewards/notification-fields.tsv','新手頁逐日查看獎勵的首件，尋找類別 5 的英雄。畫面主角無法證實第七天獎品。'),
  '活動': (14580,'Timed/CarnivalLogin.tsv','嘉年華 21001、21002 的登入任務分別列出每日 100、200 金綠玉。與一般七日簽到分開。')
}
PAGE = r'''<!doctype html><html lang="zh-Hant"><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; style-src 'unsafe-inline'; script-src 'unsafe-inline'">
<title>任務與活動研究手冊 1.47</title>
<style>
*{box-sizing:border-box}body{margin:0;background:#f3f2ea;color:#1c3031;font:16px/1.64 system-ui,sans-serif}
main,header>div{max-width:950px;margin:auto;padding:18px}header{background:#123e3e;color:white}
header small{letter-spacing:.2em;color:#b1d9c7}h1,h2,p{margin:.2em 0 .45em}h1{font-size:1.65rem}h2{font-size:1.22rem}
input,select,button{font:inherit;max-width:100%;color:inherit;border:1px solid #cad6d1;border-radius:8px;padding:.5em .7em;background:white}
input,select{width:100%}button{cursor:pointer}button.active{color:white;background:#185854;border-color:transparent}
#list,nav{display:flex;gap:6px;flex-wrap:wrap;margin:12px 0}#list button{padding:6px 12px;font-size:.92rem}
article{background:white;border:1px solid #dedfd6;border-radius:12px;padding:16px}
#type{color:#99612a;font-weight:600}#route{color:#356462;overflow-wrap:anywhere;font-size:.92rem}
header p{font-size:.9rem;color:#ddede5}#desc{margin:8px 0}label{display:block;margin:8px 0;font-size:.9rem}
#panel{background:white;border-radius:8px;max-height:62vh;overflow:auto;margin-top:10px;border:1px solid #dde1dc;overscroll-behavior:contain}
pre{margin:0;padding:14px;white-space:pre-wrap;overflow-wrap:anywhere;font:14px/1.7 ui-monospace,monospace}
table{white-space:nowrap;border-spacing:0;font-size:.9rem}th,td{text-align:left;padding:6px 11px;border-bottom:1px solid #dde1dc}th{position:sticky;top:0;background:#214e4b;color:white}tr:nth-child(even){background:#f2f6f2}
#foot{font-size:.82rem;color:#566469;margin:16px 0 24px}
@media(max-width:540px){main,header>div{padding:13px}article{padding:12px}nav button{font-size:.88rem}#list button{padding:5px 10px}}
</style>
<header><div><small>1.47　／　離線查詢</small><h1>任務與活動研究手冊</h1><p>11 筆任務　·　8 套玩法　·　3 類獎勵與活動</p></div></header>
<main><input aria-label="查詢任務" type="search" id="query" placeholder="輸入任務 ID 或名稱，例如 3001、尋經">
<div id="list"></div><article><div id="type"></div><h2 id="title"></h2><div id="desc"></div><div id="route"></div></article>
<nav></nav><section><label id="hint" for="files"></label><select id="files"></select><div id="panel" tabindex="0"></div></section>
<div id="foot">原表及指令取自 1.47。C# 為局部推演，含合成案例。入口和提示不能證明伺服器已認列進度。這份檔案可離線使用。</div></main>
<script>
const db=__DATA__;
const $=id=>document.getElementById(id);
let selected='2001',tab='資料表';
const buttons=['資料表','C# 範例','方法指令','研究筆記'];
function el(name,s){const n=document.createElement(name);n.textContent=s;return n}
function button(s,fn,on){const b=el('button',s);b.onclick=fn;b.className=on?'active':'';b.setAttribute('aria-pressed',String(on));return b}
function list(sync){
 const q=$('query').value.trim(); const keys=Object.keys(db.items).filter(k=>[k,db.items[k].name,db.items[k].way].join(' ').includes(q));
 if(sync&&keys.length&&!keys.includes(selected)){selected=keys[0];render()}
 $('list').replaceChildren(...keys.map(k=>button(k,()=>{selected=k;list(false);render()},k===selected)));
 if(!keys.length)$('list').textContent='查無相符任務。下方保留上次查看的內容。'
}
function render(){
 const o=db.items[selected];$('type').textContent=o.tag;$('title').textContent=selected+'　'+o.name;
 $('desc').textContent=o.note;$('route').textContent=o.way;
 document.querySelector('nav').replaceChildren(...buttons.map(s=>button(s,()=>{tab=s;render()},tab===s)));
 const files=$('files');files.replaceChildren();let chosen;
 if(tab==='方法指令'){
   $('hint').textContent='方法編號與簽名，可切換至其他方法';
   for(const [k,r] of Object.entries(db.asm))files.add(new Option('M'+k+'　'+r[0],k));chosen=o.method;
 }else{
   const kind=tab==='資料表'?'.tsv':tab==='C# 範例'?'.cs':'.md';
   $('hint').textContent=tab==='資料表'?'切換資料表，寬表可左右捲動':'切換檔案';
   const keys=Object.keys(db.files).filter(k=>k.endsWith(kind));
   for(const k of keys)files.add(new Option(k,k));
   chosen=kind==='.tsv'?o.table:keys.find(k=>k.startsWith(o.dir+'/'));
 }
 files.value=String(chosen);if(files.selectedIndex<0)files.selectedIndex=0;show();
}
function show(){
 const panel=$('panel'),key=$('files').value;
 const data=tab==='方法指令'?db.asm[key][1]:db.files[key];panel.replaceChildren();
 if(Array.isArray(data)){
  const table=document.createElement('table');
  for(const [i,row] of data.entries()){let tr=table.insertRow();for(const c of row)tr.append(el(i?'td':'th',c))}
  panel.append(table);
 }else panel.append(el('pre',data));panel.scrollTop=0;panel.scrollLeft=0;
}
$('files').onchange=show;$('query').oninput=()=>list(true);list(false);render();
</script></html>'''


def build(dest):
    files={}
    for pattern in ('*/*.tsv','*/*.cs','*/README.md'):
        for f in sorted(ROOT.glob(pattern)):
            data=f.read_text(encoding='utf-8')
            if f.suffix=='.tsv':
                with f.open(encoding='utf-8',newline='') as stream:
                    data=list(csv.reader(stream,delimiter='\t'))
            files[f.relative_to(ROOT).as_posix()]=data
    def records(key):
        header,*lines=files[key]
        return [dict(zip(header,r)) for r in lines]
    asm={}
    for r in records('Evidence/methods.tsv'):
        lines=(ROOT/'Evidence'/r['Listing']).read_text(encoding='utf8').splitlines()
        k=int(r['StartLine'])-1
        asm[int(r['MethodID'])]=[r['Signature'],'\n'.join(lines[k:k+1+int(r['Instructions'])])]
    missions={r['MissionID']:r for r in records('Routes/missions.tsv')}
    items={}
    for key,(method,table,note) in CHOICES.items():
        if method not in asm or table not in files:
            raise ValueError(key)
        if key in missions:
            r=missions[key]
            name=r['MissionDesc']
            tag=('每日' if r['MissionType']=='0' else '每週')+'　·　活躍度 '+r['ActiveDegree']
            way='行為 {BehaviorID}　·　途徑 {JumpID} {WayName}　·　處理鍵 {Key} → M{HandlerID}'.format(**r)
        else:
            name={'寶箱':'每日活躍與昨日找回','簽到':'一般七日與新手七日','活動':'嘉年華、跨區與賽季'}[key]
            tag='獎勵與活動'
            way='方法 M'+str(method)
        items[key]=dict(name=name,tag=tag,way=way,note=note,table=table,dir=table.split('/')[0],method=method)
    blob=json.dumps(dict(items=items,asm=asm,files=files),ensure_ascii=False,separators=(',',':')).replace('<','\\u003c')
    dest.write_text(PAGE.replace('__DATA__',blob),encoding='utf-8')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('output',type=Path)
    build(parser.parse_args().output)
