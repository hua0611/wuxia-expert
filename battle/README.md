# 戰鬥計算

[CombatMath.cs](CombatMath.cs) 提供可獨立編譯的 C# 試算函式，涵蓋部分戰鬥情境。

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

## 方法索引

[方法索引](methods.tsv) 列出方法名、參數、指令數、檔名與起始行。L 編號從各方法的第 0 條指令開始，ext 標記外部參照。指令數為 0 的項目沒有可查閱的獨立清單。

## 測試

在儲存庫根目錄執行以下指令。

```sh
dotnet run --project battle/tests/Verify.csproj --configuration Release
```

C# 使用帶符號 Q32.32 定點數，1 以 4294967296 表示。測試以 .NET 8 的 BigInteger 參照運算核對 10,000 組乘法，另測暴擊、護甲、判定、跳傷、幀率和多階段計算案例。這些測試檢查試算程式是否符合指定算式，尚未逐筆核對實戰結果。
