# 客戶端資料結構與方法關聯

這份資料整理 1.47 客戶端中可辨識的遊戲資料傳輸物件（DTO）。可查每種物件宣告的欄位、內含的其他型別，以及哪些方法的參數或回傳型別提到它。資料來自 [IL2CPP 成員索引](../../Metadata/)，沒有擷取玩家資料或連線至遊戲服務。

## 範例　抽卡累積次數和保底設定在哪裡

1. 在 [欄位比較](resource-diff.tsv) 篩選 `BootyPoolConfig`。本機資源型別 6706 的 40 個欄位中，有 27 個與客戶端通訊型別 7742 同名。僅在本機宣告看到的 13 個欄位包括 `ProbabilityDesc`、`EnsureID`、`EnsureType`、`EnsureHeroID`、`EnsureCnt`。其中 `ProbabilityDesc` 的型別是字串，不能直接用來抽樣。
2. 在 [欄位](fields.tsv) 篩選 TypeID 7744。其 `BootyPoolCfgList` 是 7742 的陣列。[方法關聯](links.tsv) 可查到 5639 `DrawCardDataMgr.UpdateChouKaBootyPoolCfg` 接受 7744。
3. 另查 TypeID 7732。其 `ChouKaBootyPoolList` 指向 7731，包含 `ChouKaCnt`、`EnsureCnt`、`EnsureID`、`IsTopBaodi`。5641 `UpdateChouKaBootyPool` 接受 7732。設定資料和當前累積狀態各有獨立的型別。
4. 個別活動另有 7433 `BaoDiThreshold`、9349 `PityCnt` 或 9571 `MaxDrawCnt`。需按活動與池別分開研究。光靠欄位名稱無法確認計數的增加、歸零、跨池共用、真正中獎率或哪一端決定抽卡結果。

## 其他可直接查閱的關聯

下表編號皆為本版 metadata 的列號識別碼。請以 TypeID 查 [型別表](types.tsv)，以 MethodID 查 [原始簽名表](../../Metadata/methods.tsv)。同名欄位和方法參數能證明靜態關聯，實際呼叫順序仍需獨立驗證。

| 範圍 | 型別及關聯欄位 | 方法例子 |
|---|---|---|
| 進入關卡 | 7583 `CSLevelNotifyEnterStage` 的 LevelInfo、MapID、GamePlayData | 2049 StartLevel |
| 關卡結算 | 7579 `CSLevelFinStageRes` 的 LevelID、IsFinChapter。7574 `CSNotifyFinChapter` 的 BattleStar、KillBossCnt、BootyAwardList | 2073 ProcessStageDisplayData、2039 OnBattleFinish、28395 ShowBattleResultUI |
| 背包 | 10454 ItemData → 10453 ItemID、StackCnt、ItemType | 9453 UpdateRoleBagData |
| 淬鍊 | 7961 PosList → 7960 PosCuiLianLevel、CuiLianFailCnt。7966 另有 OldPosCuiLianLevel 與 NewPosCuiLianLevel | 32794 EquipCuiLianTipsUI.Init 接受 7966 |
| 每日任務與成就 | 7924 DailyMissionList → 7923，7334 ArrAchieve → 7333。兩者都有 Progress、ProgressMax、HaveDrawn | 8790 UpdateMissionData、8799 UpdateIncrement |
| 公會 | 8176 TaskList → 8174 TaskID、Progress、MaxProgress | 3090 UpdateTaskData |
| 排行 | 9770 RankList → 10495 RankInfoData → 10494 AgoRanking、CurrRanking | 10047 UpdataRankInfo |
| 商店 | 10072 ShopItemList → 10071 CurrencyType、CurrencyNum、Discount、LeftBuyCnt | 10736 UpdateShopItemData |

## 有哪些通訊證據

`GameProto.dll` 的 `net` 命名空間共 3,261 個型別，其中 3,201 個同時宣告 `pack` 與 `unpack`，參數分別包含 `ProtoBase.PbWriteBuf` 與 `ProtoBase.PbReadBuf`。例如 `CSBagData` 對應方法 70722、70723。[支援類別](transport.tsv) 可另查 HTTP、WebSocket、TCP、UDP。這些類別只表示客戶端包含相關程式，無法判定某筆作業必定走哪種通道。

名字中的 Pb 無法證明使用標準 Google Protocol Buffers。原始 .proto、欄位標籤、線上封包布局、服務路由、伺服器驗證、道具發放與資料庫結構都未由此索引取得。TypeID、FieldID 和 MethodID 只用於本機查表，不是線上操作編號或 Protobuf 標籤。

## 資料範圍

- [統計](coverage.json) 涵蓋 13 個分類、463 個選定型別。按名稱整理請求、回覆、通知及其他記錄。[108 對](pairs.tsv) 只依相同名稱主體加 Req / Res 配對。名稱含 Notify 的型別歸為通知。
- 1,682 份欄位宣告中列出 1,640 份，其中 376 份含巢狀型別。排除身分、連線及其他範圍外的欄位與未選入的相依型別。欄位表的 RelatedTypeID 為 `-` 時代表基本型別或其陣列。PublishedFields 小於 DeclaredFields 的型別只有部分欄位。
- [方法關聯](links.tsv) 含 725 個客戶端方法的 738 條關聯。只列 `GameLogic.dll` 中可直接辨識名稱的 C4Game 類別與方法。Position 標記來自參數或回傳型別，包含泛型內引用。沒有攔截執行時呼叫。
- [資源比較](resource-diff.tsv) 比對 9 組 `ResDef.X` 與 `net.CSX` 同名型別。Seen 為 both 只表示欄位同名，兩側的宣告型別可分別查閱。
- [JSON Schema](schema.json) 使用 Draft 2020-12 的 `$defs` 描述可供本機研究的部分記錄。選取一個定義後才會檢查欄位。各欄位皆允許省略，會檢查已列欄位的型別和整數範圍，拒絕未知欄位。未推測必要欄位、陣列長度、null 規則或業務條件。整數超過 2⁵³ 時請用支援精確整數的工具讀取。

## 離線重建與驗證

從儲存庫根目錄使用 Python 3.10 以上。工具核對三個成員索引的 SHA-256，並在記憶體中重建比對。以下兩行只讀檔，省略選項執行時會重寫本目錄中的衍生表格。

```sh
python3 Unity/Tools/contracts.py --verify-only
python3 Unity/Tools/contracts.py --inspect CSChouKaBootyPoolEntry
```

選用的 JSON Schema 測試需要 Python 套件 `jsonschema` 4.x。`--schema-tests` 為每個型別建立一個合成範例和一個未知欄位反例，另測背包陣列、負數與位元組界限。也可以檢查本機自製的資料。以下範例中的編號與數量都是測試值。

```sh
python3 Unity/Tools/contracts.py --schema-tests
printf '%s\n' '{"ItemCnt":1,"ItemData":[{"ItemID":99,"StackCnt":2}]}' > sample-bag.json
python3 Unity/Tools/contracts.py --check-record CSBagData sample-bag.json
```
