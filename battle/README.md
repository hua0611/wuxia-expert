# BattleCore 戰鬥模組 · 1.47

這份資料來自 Android ARM64 組建 47 的本機 XAPK。Unity IL2CPP 已把遊戲邏輯編譯成原生程式，安裝包中沒有原始 C# 專案。[反組譯清單](arm64/)保留能核對到的指令，[CombatMath.cs](CombatMath.cs) 則以可獨立編譯的 C# 重建部分算式。這些檔案不包含 Unity 引擎本身的原始碼，也無法直接還原整款遊戲。

先讀[暴擊、護甲、傷害與幀率](formulas.md)，或查[技能時間軸、Buff 與怪物 AI](../data/1.47/combat/)。

## 從哪裡開始讀

| 想了解的問題 | 程式位置 | 可搭配的資料 |
|---|---|---|
| 目標、生命和距離加成如何組合 | [GetGlobalAttrRatio](arm64/14802_SkillDamageHelper.asm#L267) | [屬性](../data/1.47/06屬性.csv) |
| 一次命中的增傷和減傷 | [DoCalcWeaponDamage](arm64/14802_SkillDamageHelper.asm#L1131) | [技能參數](../data/1.47/17技能參數.csv) |
| 首領與怪物增傷如何選取 | [GetExtraDamageRatio](arm64/14802_SkillDamageHelper.asm#L1760) 與 [GetExtraReduceRatio](arm64/14802_SkillDamageHelper.asm#L1868) | [主線敵人](../data/1.47/15主線敵人.csv) |
| 穿透數量如何影響其中一項加成 | [CalcPierceDamageRatio](arm64/15031_BattleGlobalAttrData.asm#L1562) | [俠客技能](../data/1.47/02技能.csv) |
| 持續效果的傷害符號與判斷 | [CalcBuffDamage](arm64/14802_SkillDamageHelper.asm#L2132) | [功法](../data/1.47/05功法.csv) |

### 一段可核對的傷害計算

方法 99839 的 L0735 至 L0774 先讀取目標減傷，再呼叫 `ProcessDamageReduceRatio`。後續運算依序為

```text
第一步 = 1 + 攻擊方 DamageRatio − 經狀態修正後的 DamageReduce
第二步 = 第一步 × GetExtraDamageRatio 的回傳值
這一段的倍率 = 第二步 × GetExtraReduceRatio 的回傳值
```

例如一般增傷 50%、修正後減傷 25%、額外增傷倍率 1.5、額外減傷倍率 0.5，這一段得到 1.25 × 1.5 × 0.5 = 0.9375。這是用來核算順序的假設值。前後還有其他運算，無法由它單獨預測畫面上的最終傷害。

方法 99838 在取得全域屬性資料後，按目標、生命百分比、遠程和近程四個取值函式的順序，分別加 1 後連乘。沒有全域屬性資料時返回 1。額外增減傷的兩個函式包含虛擬呼叫，C# 以已判斷的資格旗標作為輸入。不可僅憑 CSV 敵人類型決定這些旗標。101138 在存在對應設定時，計算每個目標的設定值乘以數量，並受該項上限限制。

## 覆蓋與限制

[方法索引](methods.tsv) 列出 5,427 個方法，包含方法名、參數名、指令數、檔名與起始行。5,210 個方法對應到 812 份清單，共 291,615 條 ARM64 指令。217 筆未取得獨立函式本體，指令數標 0，可能包含抽象或泛型方法。這個比例不能直接推算遊戲邏輯的完整度。

REA 提供方法和型別中繼資料。另以固定版本的原生模組表配對方法，使用 ELF 展開資訊交叉核對函式起點與長度，再用 Capstone 解析整段指令。L 編號從各方法內的第 0 條指令開始，ext 標記其他參照。這些是供閱讀的帶標註清單，並非可直接組譯的工程。未執行遊戲，未接觸伺服器或核實線上版本。

## 重跑與測試

先依[專案說明](../README.md)執行 extract.py、build.py 和 analyze_rea.py，再於儲存庫根目錄執行下列指令。匯出會更新 battle/arm64、battle/methods.tsv 與 data/1.47。

```sh
python -m pip install capstone==5.0.9
python export_battle.py
dotnet run --project battle/tests/Verify.csproj --configuration Release
```

C# 使用帶符號 Q32.32 定點數。1 以 4294967296 表示。測試以 .NET 8 的 BigInteger 參照運算核對 10,000 組乘法，另測暴擊、護甲、判定、跳傷、幀率和多階段計算案例。這些測試只驗證重建程式自身與指定算式，未做遊戲執行結果比對。若在 Unity 專案中使用，只需複製 CombatMath.cs。
