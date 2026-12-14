# 1.47 單次出手與傷害比對

**目前原版實戰樣本為 0 筆。** 尚未取得能對應角色屬性、技能、目標護甲和連續出手時間的原版實戰紀錄。因此本次沒有調整公式或宣稱實機誤差。現有 [合成案例](synthetic.csv) 僅用來驗證比對程式能抓到已知差異。

## 先看一次比對

在儲存庫根目錄用 .NET 8 SDK 執行。過程離線，無需 Unity Editor 或安裝包。

```sh
dotnet run --project Unity/Checks/Calibration -c Release -- --self-test
dotnet run --project Unity/Checks/Calibration -c Release -- Unity/Reference/Client/Calibration/synthetic.csv
```

第一行核對五個合成案例與七種錯誤輸入。第二行印出 JSON，若在 CSV 路徑後加上新檔名，則將報告寫入該檔，已存在的檔案不會被覆蓋。程式成功退出表示比對完成，即使有差異也會保留報告。

合成案例均採 4003、6 星、局內等級 1，攻速加成及換彈縮減皆為 0%。傷害案例使用元素 1、攻擊 10,000、護甲 0。

| 案例 | 輸入條件 | 預期行為 |
|---|---|---|
| early | 30 Hz，蓄力縮減 40%，PVE，無暴擊 | 第 39 幀施放 403111，傷害 13,799 |
| full | 30 Hz，蓄力縮減 41%，PVE，無暴擊 | 第 39 幀施放 403211，傷害 27,599。故意填入第 40 幀、27,609，差值應為 −1 幀和 −10 點 |
| pvp | 15 Hz，蓄力縮減 41%，PVP，暴擊 | 第 20 幀施放 403211，傷害 35,998 |
| different | 30 Hz，蓄力縮減 41%，填入 403111 | 顯示技能不符，排除該筆傷害 |
| time | 30 Hz，第 2 次出手，填入 2,590 毫秒 | 預測 2,600 毫秒，差值 +10 毫秒 |

## 使用原版實戰紀錄

將 [空白範本](template.csv) 複製到儲存庫以外的私人資料夾，保留 UTF-8 編碼、欄位名稱和順序，每列填一筆。每次選擇起始事件時，以已知彈匣剛裝滿後首次出手成功的時刻作為時間零點。觀察同一目標、同一技能的施放時刻，排除暈眩、沒有目標、倍速切換等未模擬因素。零點本身不計入 `shot`。

- 影片若只看得出時間，填入兩次施放時間戳的差值 `observedMs`。影片每秒影格數和戰鬥邏輯更新率可不同，切勿把錄影幀當成邏輯幀。若邏輯更新率未知，可分別以 15 和 30 Hz 產生兩份假設報告，兩份共用同一段觀察，不能重複計為獨立樣本。
- 每列至少要有一項觀察值，從 `observedFrame`、`observedMs` 或 `observedSkill` 擇一。資料來自畫面時，只記錄能確認的項目。若跳字合併多段傷害、沒有目標護甲或看不清暴擊，將 `element` 至 `observedDamage` 全部留白。
- 只用匿名案例編號。請勿填入帳號、玩家名稱或連線資料。報告含案例編號及觀察值，保留在本機即可。

| 欄位 | 單位、範圍與預設值 |
|---|---|
| origin、caseId | 實戰填 observed，合成填 synthetic。同檔不可混用。編號限 1 至 48 位英數、底線或短橫，檔內唯一 |
| hero、star、level | [俠客表](../../../Assets/BattleLab/Resources/Study/heroes.csv) 的 HeroID、StarLevel、Level |
| mode、hz | PVE 或 PVP，邏輯更新率 15 或 30 |
| speedPct、chargeCutPct、reloadCutPct | 必填整數百分比，例如 41 代表 41%。依序為 −80 到 500、0 到 100、0 到 90，範圍是程式可接受的輸入 |
| shot | 從起始點算起第 1 至 100 次成功出手。會重演換彈，單列上限 600 模擬秒 |
| observedFrame、observedMs、msTolerance | 至該次出手的累計邏輯幀、累計整數毫秒、允許的毫秒絕對誤差。容差預設 0，最多 10,000，只有輸入毫秒才可用 |
| observedSkill | 實際施放的技能 ID。傷害比對必填。可查 [蓄力分支](../../../Assets/BattleLab/Resources/Study/charge.csv) |
| element、attack、armor、critical | 傷害比對必填。[傷害表](../../../Assets/BattleLab/Resources/Study/damage-slots.csv) 中該技能的元素序號、實際攻擊值、目標護甲、是否暴擊 0 或 1。攻擊和護甲為非負整數 |
| penetration、poFangBp | 固定穿甲點數、破防比例。未填為 0 |
| critExtraBp、critReduceBp、blockBp | 額外暴擊傷害、暴擊傷害減免、格擋比例。未填為 0。暴擊本身另有預設 50% 加成 |
| additiveBp、reduceBp、pvpAddBp、pvpReduceBp | 一般和 PVP 的增傷、減傷。未填為 0。PVE 不能帶非零 PVP 值 |
| addRatioBp、damageRatioBp、damageReduceBp | 已合併的 `AddRatio` 倍率預設 10,000，後續一般增傷與已修正的減傷預設 0 |
| observedDamage | 單次命中的非負整數傷害。不能將多次命中合併輸入 |

所有 `Bp` 欄位皆用整數萬分值，1,000 表示 10%，10,000 表示 100%。破防與格擋輸入限 0 至 10,000，`addRatioBp` 限 0 至 100,000，其他比例允許 −10,000 至 100,000。若沒有單獨記錄某項加成，省略該欄會採用預設值，請在解讀誤差時一併考慮。

## 怎麼判讀

[比對程式](../../../Checks/Calibration/Program.cs) 用 [Trial.Step](../../../Assets/BattleLab/Core/StudyData.cs) 從相同初始狀態逐幀運算。技能相符才依角色、技能和元素查出 PVE 或 PVP 的 Param1，交給 [DoCalcWeaponDamage](../../../Assets/BattleLab/Core/CombatMath.cs)。使用 Q32.32 計算，傷害倍率的小數先截至百萬分位，再做整數運算。單次命中固定抽樣 0.5 並依已知暴擊結果選擇分支，無法從中驗證暴擊率。其他增益回呼、奧義、特殊連擊、隨機修正、護盾吸收與最終畫面顯示未納入。計算順序及方法 ID 見 [公式說明](../../../../battle/formulas.md)。

- `delta` 為預測減觀察，正值代表出手較晚或傷害較高。毫秒預測為邏輯幀差乘 1,000 除以更新率。邏輯幀與傷害採完全相等判定。
- `timing` 按俠客、模式及更新率分組，分列邏輯幀與毫秒，另報技能比對次數及不符次數。`damage` 按技能、元素、模式及暴擊分組。各群組統計樣本數、容差內筆數、平均有號誤差、平均絕對誤差與最大絕對誤差。若屬性不同，請分檔或逐列比較。
- `damageExcluded` 統計技能不符、查無元素、範圍效果、不走一般算傷或尚未實作的屬性類型。這些列不會用零傷害冒充比對結果。
- `observationCount` 在合成資料中固定為 0。實戰檔僅依填寫者的來源標記計算列數，工具無法自動確認來源。先用一批觀察查找穩定差異，再用另一批未參與調整的紀錄驗證。本工具只報告偏差，不會自動覆寫倍率或公式。
