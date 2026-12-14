# 技能觸發、狀態與持續效果

從 [EffectBook.cs](../../../Assets/BattleLab/Core/EffectBook.cs) 載入實際技能元素和 Buff 設定，交給 [EffectState.cs](../../../Assets/BattleLab/Core/EffectState.cs) 推進單一接受者的狀態。[EffectChecks.cs](../../../Checks/EffectChecks.cs) 有可執行的測試。傳入的 repoRoot 是含有 Unity 與 data 的儲存庫根目錄。

```csharp
var book = BattleStudy.EffectBook.Load(repoRoot);
var target = new BattleStudy.EffectState(book, 30);
var status = target.Trigger(40701, 3, 1, 1, 1, 0);
for (int i = 0; i < 15; i++) target.Step();
int layers = target.Count(8427);
string timeline = BattleStudy.EffectLab.Replay(repoRoot, 312021, 30, 160, 15);
```

## 如何查回原始資料

| 檔案 | 筆數 | 查詢方式 |
|---|---:|---|
| [rules.tsv.gz](rules.tsv.gz) | 14,493 | BuffID 對照 BuffConfig、BuffStateForbidRule。ForbidBits 由低至高對應移動限制、後退、禁止攻擊、不耗彈、禁止負面狀態、失去屏障、隱形、無敵、不可選取、禁止擊退 |
| [layers.tsv.gz](layers.tsv.gz) | 23,018 | BuffID 與 StackNum 查層級。持續時間、週期及 Param1、Param2 保留該版定點表的原始 Q32.32 整數 |
| [events.tsv.gz](events.tsv.gz) | 3,730 | SkillDispID 和 m_allElemBuff 的一基序號。819 筆起始元素，2,911 筆重複觸發元素。機率、延遲從顯示檔數值乘 2 的 32 次方取最近整數 |
| [bindings.tsv.gz](bindings.tsv.gz) | 14,288 | 由 SkillID 和元素序號直接查實際 BuffID。直接指定時用 DirectID，否則對應 fp_SkillBaseConfg 的十格 BuffID 陣列，從 0 開始計算，保留空槽 |

12,018 組關聯能配到基礎表及第一層，2,243 組槽值為零，27 組指向無完整設定的 ID 1、11305080 或 12305080。14,482 個 BuffID 有基礎及第一層。基礎表缺第一層的 ID 為 5400、6001、11305080、12305080、15305001 至 15305006 和 15305080。另有 693 個含第一層的 ID 無對應基礎設定。程式對缺口回傳 Unknown，不代填鄰近資料。

## 三個可驗算的案例

1. 技能 40701 第 3 個 Buff 元素由命中事件交給目標。欄內雖有 118，但來源為技能表，第 1 號槽對應 8427。Trigger 的參數依次為技能、元素、觸發種類、事件、接受者角色、隨機抽樣。傳入重複事件 1、目標 1、抽樣 0，回傳 Queued。0.5 秒後，即 30 Hz 的第 15 幀，層數變成 1。
2. Buff 312021 在第 0 和第 15 幀各加一次。第二層持續時間重設到第 135 幀，週期計時仍在第 30、60、90、120 幀觸發。Param1 原始值 944892805，依 [Scale](../../../Assets/BattleLab/Core/CombatMath.cs) 先取百萬分率 219999。攻擊值假設為 10000，得到 2199。屬性 4 的效果類型是 ADD_HP，這是處理修正和生命上限前的基值。第五層設定約 0.54，無法直接以第一層乘 5。
3. 1104 對應狀態 25，初始開啟 Invincible。連續三次有效 Attacked 事件後解除。哪些命中會送出事件須由外層判定。另可用 3058 看附加即跳、7588 看兩個獨立到期時間、104 和 105 看同級共存，再加入 101 取代整組。

## 程式依據和邊界

- [技能起始](../../../../battle/arm64/14806_SkillBuffHandle.asm) 99870 至 99872、[重複觸發](../../../../battle/arm64/14837_SkillRepeatBuffHandle.asm) 100069 至 100076。只處理已被外層分派到的單一元素與接受者。觸發種類 0 為起始，1 為重複。角色 0 為施放者，1 為目標。重複事件 1 為射擊，3 為場景命中，7 為自身觸發。模型檢查事件、角色、狀態、怪物分類、機率門檻與延遲。抽樣是介於 0 含至 1 不含的 Q32.32 整數。目標清單遍歷、命中與死亡事件篩選、ShootID、SelfID、技能中斷取消、繼承層數及開關等級仍需上層提供或處理。兩筆開關元素會回傳 Unsupported。
- [BuffManger](../../../../battle/arm64/14722_BuffManger.asm) 99085、99110。互斥群組的優先數值小者取代大者，相等時共存。僅按狀態表套用負面狀態阻擋。控制冷卻、額外免疫、跨目標數量限制及動態全域修正未納入。
- [BufferItem](../../../../battle/arm64/14720_BufferItem.asm) 99030、99040、99048 至 99056 及 [FindAttr](../../../../battle/arm64/14933_BuffConfigClient.asm) 100696。五種模式依序為刷新、拒絕、延長、切換層級屬性、各自計時。第 3 類在取新層級前用舊層級重設時長。99034、99035、99038、99039 處理換彈起訖、攻擊與受擊的次數或延遲解除。未重建個別 FuncId 特殊回呼、死亡清理和暫停恢復。
- [BuffDot](../../../../battle/arm64/14595_BuffDot.asm) 98516、98519、98522、98523。屬性 2 至 9 共 973 筆層設定支援基值試算，10 至 14 只記錄觸發機會，BaseTick 回傳空值。98519 以 AttrType 減 2 進行分支，從 L0045 加上半字表偏移，對應入口依次為 L0045、L0182、L0197、L0210、L0246、L0251、L0260、L0300、L0373、L0436、L0494、L0122、L0596。基值使用輸入的屬性快照，未實作完整 ProcessDamageInfo、傷害免疫或伺服器校準。時間採 15 或 30 Hz，每幀先按序處理到期延遲，再依 100510 處理週期回呼，最後依 99079 掃描到期項。此順序是單目標試算假設，未經實機逐幀校準。
- 以現有資料從根目錄執行 `python3 Unity/Tools/effect_export.py` 可核對引用、筆數與 JSONL 配對。`python3 Unity/Tools/effect_export.py /path/to/init.apk` 會從同版分包重新建立四份檔案，需要儲存庫內 extract.py、UnityPy 和符合雜湊的兩份表格。無安裝包時不能獨立核對小數低位與原始空槽次序。
