# 1.47 本機 SQLite 觀測記錄

這是為研究專案新寫的資料庫範例，讓你保存多次試算後的狀態，再按版本比較。原安裝包提供的是客戶端型別和欄位宣告。SQLite、資料表、索引、主鍵、交易方式與版本號都是本工具的設計。未取得原伺服器的資料庫結構或任何帳號存檔。

## 快速測試

需要 Python 3.10 以上及 SQLite 3.37 以上，使用 Python 標準函式庫。在儲存庫根目錄執行以下命令。

```sh
python3 Unity/Tools/client_store.py --self-test
python3 Unity/Tools/client_store.py --db .cache/observations.sqlite --load Unity/Reference/Client/Store/example.json
python3 Unity/Tools/client_store.py --db .cache/observations.sqlite --show 1
```

第一行使用記憶體資料庫，檢查完整往返、歷史版本、本機編號隔離、8 組無效資料的交易回滾、外鍵和完整性。第二行會建立專用 SQLite 檔，使用的 [JSON 範例](example.json) 全部是示範值。第三行以唯讀方式輸出本機編號 1 的最新版本。請將自製資料留在本機，專案根目錄下的 `.cache/` 已排除版本控制。

若想觀察淬鍊前後的變化，可另存範例，改動 `CSEquipPosEntry` 的 `PosCuiLianLevel` 或 `CuiLianFailCnt`，保持相同的 `profile_id` 再用 `--load` 載入。每次成功輸入都增加一個完整快照，不會覆蓋舊紀錄。加上 `--show 1 --revision 1` 可取回本機編號 1 的第一版。也能用 SQLite 在本機查詢。

```sql
SELECT s.revision, p.TeamID, p.EquipHeroType, p.EquipPosType,
       p.PosLevel, p.PosCuiLianLevel, p.CuiLianFailCnt
FROM snapshots AS s
JOIN slots AS p ON p.snapshot_id = s.snapshot_id
WHERE s.profile_id = 1
ORDER BY s.revision, p.row_no;
```

## 可保存的內容

[欄位對照](columns.tsv) 把 13 張資料表的 81 個數值欄位對回 [客戶端宣告](../Contracts/fields.tsv)。FieldIDs 以斜線分隔巢狀路徑經過的欄位編號。每次執行都會核對欄位的來源、型別、整數範圍以及產生的 [SQL 結構](schema.sql)。

| 資料表 | 客戶端型別 | 範例內容 |
|---|---|---|
| heroes | CSHeroEntry | 俠客編號、等級、星等 |
| items、currencies | CSItemData、CSCurrencyDataEntry | 物品、堆疊數量、貨幣數值 |
| equipment、slots | CSEquipEntry、CSEquipPosEntry | 裝備、部位等級、淬鍊等級與失敗計數 |
| stages | CSLevelDataEntry → CSLevelInfo | 關卡、難度、戰鬥和通關次數、星數 |
| draws | CSChouKaBootyPoolEntry | 池別、累計次數、EnsureCnt 與 EnsureID |
| tasks、daily | ProtoOneTaskEntry、CSDailyMissionEntry | 任務進度、每日活躍度 |
| achievements、guild_tasks | CSAchieveEntry、CSRoleGuildTaskEntry | 成就、公會任務進度和領取標記 |
| ranks、shop | CSRankInfo、CSOneShopItemData | 前後名次、商品價格欄與剩餘次數 |

## 匯入規則與限制

- 文件僅接受 `profile_id` 與 `tables`。本機編號為正整數，無需姓名、帳號或登入。tables 的鍵使用上表型別名稱，不加 `net.`，值為非空陣列。可只提供部分表格，省略的內容不會從舊版複製。
- 各筆資料需提供對照表中 LocalKey 等於 1 的所有欄位，相同組合在同一份快照不可重複。排名僅按輸入順序記錄。這些唯一性條件只用於本機對照。
- 省略其他欄位會保留未知狀態。明示 0 與未知狀態不同。只接受已對應的整數，拒絕布林、null、未知欄位、重複 JSON 鍵及超界值。欄位範圍來自 [DTO Schema](../Contracts/schema.json)。沒有為欄位推測額外的遊戲規則。超出 SQLite 有號整數範圍的 ulong、不定長清單和字串不在這份對照內。
- 每次寫入使用單次交易。若任一列驗證失敗，該次輸入已有的資料也會回滾。工具只接受空白新資料庫或本工具同版本專用檔。資料庫不會接收網路請求、判定抽卡結果、執行購買或發放獎勵。
- 如需重建 SQL 和欄位對照，可執行 `python3 Unity/Tools/client_store.py --generate`。這只會更新兩份文字檔，沒有資料庫遷移功能。
