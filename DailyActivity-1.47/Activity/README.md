# 限時活動從開放到領獎

先看 [ActivityWindows.cs](ActivityWindows.cs) 和 [ActivityDataMgr 指令](../Evidence/asm/T357.asm)。決定某一期活動是否開放的主要資料來自 **CSNotifyActivityOpenConfig** 的活動清單，另有暫時關閉的類型集合。取得了客戶端時間判斷、預告配置、任務組、領獎與兌換回覆的處理路徑。這份安裝包未包含玩家登入時收到的當期活動清單與實際發獎結果。

## 結束那一秒能不能看到入口？

M2698 L0043–L0060 重設活動和預告清單，L0098–L0164 加入各活動，保留非零的 ActPreviewID，再更新預告紅點。M2699 處理暫時關閉通知。以下假設單一活動的 OpenTime 為 100，EndTime 為 200，DelayTime 為 10，未暫停。輸入值是示範用的伺服器秒數。

| 秒數 | M2701 一般開放 | M2710 含延長 | M2708 查詢延期資料 | M2711 依類型倒數 | M2712 依 ID 倒數 |
|---:|---|---|---|---:|---:|
| 99 | 否 | 否 | 無 | 0 | 101 |
| 100 | 是 | 是 | 無 | 100 | 100 |
| 200 | 是 | 是 | 無 | 0 | 0 |
| 201 | 否 | 是 | 有 | 0 | −1 |
| 210 | 否 | 是 | 有 | 0 | −10 |
| 211 | 否 | 否 | 有 | 0 | −11 |

- M2701 L0020–L0023 先排除暫停類型。L0046–L0074 遇 OpenTime 為 0 直接放行，否則分兩次呼叫 M2622 GetServerSeconds，分別測試大於等於起點和小於等於終點。M2702 依 ID 找到後再測暫停類型。剩餘秒數為零時仍可能開放。
- M2710 L0070–L0074 改用 EndTime 加 DelayTime 的 32 位元和。M2708 L0046–L0052 只查已過 EndTime 且 DelayTime 非零的記錄，沒有在此判斷延長期是否已過。M2705 先按類型查開放記錄，再退回 M2708。單憑取到延期資料無法判斷能否兌獎。
- M2701 一遇同類型條目便測試並回傳。M2704 L0052、L0062–L0064 在該筆尚未開放時會繼續搜尋下一筆。重複類型時必須保留順序。M2711 L0014–L0025 用 M2704 篩過的結果，M2712 L0034–L0049 直接用 ID 查原清單，未檢查暫時關閉，倒數可能為負。

## 預告、任務組與兌換怎麼更新？

[欄位表](runtime-fields.tsv) 可依 TypeID 查名稱和客戶端記憶體偏移。這些編號用來閱讀程式。封包傳輸格式、實際輸入及伺服器判定尚未取得。

| 流程 | 客戶端可核對的呼叫 | 從何取得資料 |
|---|---|---|
| 活動預告 | [M14691、M14692](../Evidence/asm/T1246.asm) L0066 分別轉至 M2715、M2716。M2715 L0028–L0030 在通知為空或數量為零時返回，L0071–L0075 以 PreviewID 寫入字典。M2716 清除原紀錄、加入已領 ID，再呼叫 M2717 | TypeID 9266–9270 包含預告 ID、時間字串、可領起訖、IsDailyAward、獎勵清單和已領 ID。M2717 L0060–L0073 對有配置且未領的項目設定提醒 |
| 預告頁 | [M50732](../Evidence/asm/T5944.asm) L0023–L0025 將 ViewCfgID 交給 M4626 查本機座標。[M50725](../Evidence/asm/T5944.asm) L0022 轉給 M14693。M14694 L0075–L0103 分流錯誤與獎勵清單 | 有獎勵時段欄位，未證明所有入口都會在本地依這兩欄擋下請求 |
| 任務組 | M14733 L0063 → M2727。M2727 L0071–L0084 讀第一筆 ActID 找該活動的容器，L0091–L0117 清舊或建新，L0123 起按 CfgNum 填入。M2731 比較 GroupTaskID | TypeID 7460、7461 含任務清單、組別、RefreshType、TaskTotalCnt 和 BootyList。不能假定所有組別採完全相同的刷新與合格條件 |
| 任務進度 | M12890、M12891 L0065 分別轉至 M12779、M12780。M12892、M12893 L0065 分別轉至翻牌任務 M12785、M12786，後者 L0160 呼叫 M12794 更新提醒 | TypeID 9247、9248 提供任務說明、行為、目標、前置和獎勵。TypeID 9211、9225、9226 提供進度、完成時間、已領時間及組紀錄。通用 M2469 L0002–L0007 要求配置與狀態都存在，並比較 ProgressValue ≥ MaxProgress |
| 領取組獎 | M51070 L0141 查 M2728。[M51091](../Evidence/asm/T5987.asm) L0022–L0025 查類型 268，查不到則返回。L0044 轉至 M14734。另一入口 M19901 L0053 也轉至 M14734。M14735 讀取結果與獎勵 | TypeID 9411、9412 用 ActivityID 和 GroupTaskID 區分，回覆有 Result 和 BootyAwardList |
| 週年兌換 | M12885、M12886 L0065 → M12769、M12770。M12773 L0031–L0041 以 ExchangeID 取兌換紀錄，確認 ExchangeCnt ≥ CanExchangeCount。M50768 L0027 → M12888。M12889 L0071–L0123 處理結果、提示及獎勵清單 | TypeID 9413–9419 有兌換次數、消耗陣列、獎勵清單和回覆結果。客戶端顯示獎勵不能證明背包已成功寫入 |

### 實例　週年翻牌的任務組

[CanGetFlipAward，M12795](../Evidence/asm/T1177.asm) L0059–L0102 以當期活動 ID 取組表，再尋找 GroupTaskID。沒有匹配就返回 false。L0103–L0187 中 Type 1 遍歷已載入的 TaskIDList 陣列，Type 2 遍歷目前的翻牌成就任務配置。每項都必須有進度紀錄，且 CompleteTime 非零。L0188–L0194 排除已記錄的組別。其他 Type 和空集合不經這段逐項完成檢查。此例未見以 TaskTotalCnt 作門檻。這項發現只適用於該方法。

## 本機資料可回答哪些問題？

[來源清單](sources.tsv) 含 11 個表的輸入雜湊、讀取及輸出筆數。共讀 163 筆、保留 120 筆。保留原始文字的簡繁體和欄位拼字，省略美術路徑等字串。

- [類型值](activity-types.tsv) 從同版 metadata 解出 402 筆 ActivityType 定義，含上界標記 ACTIVITY_TYPE_MAX，另有 7 筆預告分類及 2 筆任務分類。例如 83、85 是不同的簽到類型。這些數量不能當作正在營運的活動數。
- [預告頁](ActivityPreviewUIConfig.tsv) 只有兩種版面座標。[挑戰表](ChallengeActivityCfg.tsv) 有 18 筆本機入口與限制。第 1 筆世界 boss 的 SysOpenID 為 101、StartTime 為 18000、EndTime 為 86400。表中另有 104390、241200 等值，保留原值，不當作當期活動的絕對時間。
- [登入活動頁籤](CSLoginActResConfig.tsv) 和 [其他活動資源](CSUpActivityResConfig.tsv) 各 10 筆。前者本機每筆在對話框標題路徑後結束，未讀到通訊類別末尾的 Rule。不能用頁籤代替簽到獎勵。另有[章節活動](ChapterActivityConfig.tsv)與[排行](RankConfig.tsv)，排行僅保留 ActivityType 或 IsActivityRank 非零的 56 筆。
- [古寶](AncientTreasureMiniGameLevelConfig.tsv)、[卡片主題](CollectCardThemeResourceConfig.tsv)、[翻牌關卡](CoverSkyActGameLevelConfig.tsv)、[疊疊樂](JengaGameLevelConfig.tsv)及[其他關卡](WindCloudMiniGameConfig.tsv) 各有活動識別或開關條件。例如 Jenga 的 ActivityID 382002 有五關。ID 只用來連接同名欄位，沒有用 ID 前綴猜測 ActivityType。

## 離線驗證

在本目錄執行 `python3 extract.py`，使用 Python 標準函式庫核對各表筆數與雜湊。若有相符版本的本機快取、已展開的 TextAsset、同層儲存庫 Unity/Reference/Metadata，另可執行 `python3 extract.py --cache /path/to/rea --bins /path/to/bins --out /path/to/new-folder` 重新提取。陣列長度依本版結構與資料長度解讀，每筆依宣告順序讀取，檢查整表讀到底並歸檔輸入雜湊。

C# 測試入口為 `Activity147.ActivityChecks.Run(System.Console.WriteLine)`。25 項測試採用合成清單和時間。實際活動資料由外部提供，沒有對線上服務進行領獎、購買或改動帳號。
