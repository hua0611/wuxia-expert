# 1.47 程式成員索引

這組表格把 11 個專案相關組件的型別、欄位和方法串在一起，適合在追蹤技能流程時對照參數方向、型別和呼叫位置。內容包括編譯器產生的內部類別。沒有附帶這些組件的可執行檔或原始方法實作。

## 範例　找出碰撞時會被修改的參數

1. 在 [types.tsv](types.tsv) 搜尋 `BattleCore.FlyBullet`，得到 TypeID 14767。它繼承 `BattleCore.Bullet`，本身宣告 37 個方法、94 個欄位。
2. 在 [methods.tsv](methods.tsv) 搜尋 MethodID 99607。這個方法名為 `CheckBulletHit`，有 `out bool hasReflect` 和兩個 `ref` 向量。呼叫端可以在回傳後讀取反射旗標、更新後的位置和方向。僅憑參數型別無法得知哪條分支會改值。
3. 依 AsmFile 與 AsmLine 到 [14767_FlyBullet.asm 第 7412 行](../../../battle/arm64/14767_FlyBullet.asm#L7412) 檢查分支。該行是方法標題，下一行從 L0000 重新計數。MethodID 99605 接續處理個別目標。
4. 到 [fields.tsv](fields.tsv) 篩選 TypeID 14767，找到 `m_hitActorCount` 的偏移 0x104。若要讀繼承的 `m_listInHitActor`，請改查基底型別。查符號 `HitReflect` 時，[enums.tsv](enums.tsv) 的 `SkillBulletHitActorType` 列舉值為 2。

## 覆蓋與限制

| 檔案 | 筆數 | 用途 |
|---|---:|---|
| [types.tsv](types.tsv) | 13,291 | 組件、完整型別名稱、基底型別、類別種類和宣告數量 |
| [methods.tsv](methods.tsv) | 89,174 | 回傳型別、參數、泛型、虛擬方法槽位及已有的原生指令索引 |
| [fields.tsv](fields.tsv) | 95,956 | 欄位型別和修飾詞，含 81,638 筆原始偏移記錄 |
| [members.tsv](members.tsv) | 4,890 | 4,796 個屬性與 94 個事件，含讀寫、訂閱或移除方法的 ID |
| [enums.tsv](enums.tsv) | 1,753 | 戰鬥組件中可判讀的 Int32 列舉標籤 |
| [coverage.json](coverage.json) | 11 個組件 | 各組件數量、參數數量及已連結的原生方法數量 |

以 TypeID 關聯各檔。ID 為這個版本的索引，從 0 開始。空欄代表沒有可用資料。相同的成員名稱可能出現在不同組件或不同多載中。屬性與事件使用不同的編號空間，需連同 Kind 查詢。簽名採用便於閱讀的近似 C# 表記，保留編譯後的名稱。泛型、巢狀型別和虛擬方法修飾詞與原稿可能有差異。

BattleCore 的 5,427 個方法已有逐筆對照，其中 5,210 個附有指令，另 217 個 Instructions 為 0。其他組件的 Instructions 留空。可見的簽名不代表該方法已重建或在某場戰鬥中實際被呼叫。

OffsetHex 是這個 ARM64 版本留下的原始欄位資料。靜態欄位、實例欄位及值型別的基準不同，泛型欄位也可能是占位值。不可將其當作設定表序列化位置。常數和缺少有效偏移的欄位留空。索引略過字串內容與一般常數值，僅保留指定範圍的數字列舉。69 個長識別字以代號顯示。

## 核對及重新產生

在儲存庫根目錄使用 Python 3.10 以上及標準函式庫。只檢查發佈檔案、成員關聯及 5,210 處指令範圍可執行下列指令。

```sh
python3 Unity/Tools/metadata_index.py --verify-only
```

本機已有經版本核對的 `.cache/rea/` 時可重新產生。程序會核對 metadata 與 ARM64 組建的雜湊，只處理本版格式。建議先寫入另一個輸出目錄再比對。

```sh
python3 Unity/Tools/metadata_index.py --out .cache/metadata-check
```
