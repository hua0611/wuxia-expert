# 1.47 每日與每週任務

從同版資源包讀回 20 筆任務說明，補上 MissionConfig 先前略過的文字。每天有哪些任務出現在某個玩家的介面、哪些行為實際增加進度、何時發獎，仍需觀察該玩家收到的資料。本文所列為靜態設定。

| 檔案 | 內容 | 查詢方式 |
|---|---|---|
| [missions.tsv](missions.tsv) | 20 筆原始設定。9 個頂層欄位，展開 Behavior 後共 13 欄 | 依 MissionID 查說明、目標、活躍度與獎勵編號 |
| [behaviors.tsv](behaviors.tsv) | 20 筆任務對應的行為代號、參數、跳轉來源及功能開放欄位 | JumpID 與 GetGoodsWayConfig.WayId 對照。以任務自身非零 FuncID 對照 FuncOpenConfig |
| [weekly.tsv](weekly.tsv) | 22 個等級區間和 110 筆每週活躍度門檻 | 先選 MinLevel ≤ 玩家等級 ≤ MaxLevel 的五列，再查 ActiveDegree 與 BootyID |
| [rewards.tsv](rewards.tsv) | 40 組獎勵共 97 列。保留 BootyConfig 全部欄位，另接上物品名稱與相符貨幣 | 以非零 RewardID 或週獎勵 BootyID 查出所有同編號列。相同門檻可共用獎勵組 |

## 以 2001 為例

1. 任務說明為「快速遊歷2次」。Behavior.ID 為 29，Type 為 2，三個 Param 均為 0，MaxProgress 為 2。完成門檻可從欄位讀出，何時認列一次遊歷仍待驗證。
2. JumpID 100 對應「遊歷」，Way.EventType 為 1，參數為 [100, 0, 0]。FuncID 334 的開放設定含 OpenLevel 1、OpenDifficult 1、OpenLevelID 100201 和 ParentFuncID 3。未推定實際判斷順序及條件組合。任務的 FuncID 和跳轉來源的 Way.FuncID 有時不同，例如 2004 分別為 0 和 120。
3. RewardID 31001 對應 ItemType 12、ItemID 99006、ItemCnt 40，物品名稱為「活躍度」。CurrencyTypeConfig 同時以 ItemId 和 BootyType 對上貨幣 8。任務本身的 ActiveDegree 也是 40。這兩處資料一致，不應直接加總成 80。其他九個每日任務也符合這一關係。
4. 若只看畫面收到的進度，CSDailyMissionEntry 的欄位是 MissionID、Progress、ProgressMax、CompleteTime、HaveDrawn、ActiveDegree，對應型別 7923。ProgressMax 和本機 MaxProgress 可分欄比較。實際完成日與領取日不能從本機任務表推知。

## 行為代號如何解讀

ResBehaviorRule 的三個欄位分別是 int ID、int Type 和 int[] Param，見型別 7042、欄位 66367–66369。未找到定義這些 ID 的具名行為列舉。下表只歸納本版任務文字與參數，不補造事件名稱、封包或觸發時機。

| Behavior.ID / Type | 任務 | 可核對的行為與差異 |
|---|---|---|
| 29 / 2、58 / 2 | 2001、3004 | 說明都是快速遊歷，分別要求 2 和 20 次，代號不同，不能直接合併 |
| 23 / 2 | 2003、3005、2004、3003、3009 | Param.0 依序為 1、2、3、4、6，說明依序指向主線關卡、冠絕一戰、江湖紀事、九霄雲塔、試刀大會 |
| 78 / 0 | 2010、3001 | 第一筆「任意招募1次」三個參數為 [0,0,0]，第二筆「秘笈尋經10次」為 [0,2,0]，只用 ID 無法區分 |
| 28 / 1、32 / 0、108 / 0 | 2002、2006、2011 | 世界頻道發言、購買體力、秘笈研習 |
| 97 / 0、46 / 0、76 / 0 | 2005 和 3002、2007 和 3008、2009 和 3007 | 四時演武、贈送友情值、坊市購買商品，日與週需求數各自獨立 |
| 107 / 0、22 / 0 | 3006、3010 | 強化裝備、任意儲值 |

行為 23 的五個首參數與 ResDef.ChapterType 和 BattleCore.ChapterType 的 NORMAL、WORLDBOSS、REPLICA、CLIMB_TOWER、DAILY 數值吻合。兩份列舉常數已交叉核對，實際是否以此列舉作篩選仍屬推定，因此標成 ChapterTypeCandidate。沒有證據可將「參與」一律換成「通關」。

## 每日、每週與寶箱

- 資源表的 MissionType 是 byte。0 對應 2001 至 2011 中的十筆每日設定，沒有 2008。1 對應 3001 至 3010 的十筆每週設定。UI 的 C4Game.MissionType 是另一組值，欄位 42898 至 42902 依序為 DailyMission 0、OfferReward 1、ChallengeMission 2、Achieve 3、WeeklyMission 4。**請勿用 UI 分頁值 4 篩選資源表。**
- 每日設定的 ActiveDegree 總和為 320，週設定總和為 300。這是各列相加，玩家未必全部解鎖。每週十筆 RewardID 皆為 0，沒有據此建立額外個別獎勵。
- 週活躍獎勵由 MissionActiveDangWeiConfig 和 WeeklyMissionActiveAwardConfig 按 DangWei 關聯。等級 1 到 200 的各區間皆有 30、50、100、150、200 五個門檻。舉例等級 8 對應第一檔，30 點查 34011，可見金綠玉 50 與隨機優秀豪俠碎片 30。ActiveRatio 保留單精度數值，實際用途待確認。參考方法 5187、5188、5189。
- **每日寶箱門檻未從本機固定表取得。** CSDailyMissionActiveDataNotify（7926）有 ActiveDegree、ActiveAwardNum 與 ActiveAwardList。清單項 CSDailyMissionActiveEntry（7925）宣告 ActiveDegree、CompleteTime、HaveDrawn、BootyAwardList、Exp。方法 8793 接受該通知，8795 可取清單。沒有收到的資料就無從列出當天的實際門檻或內容。週門檻未套用到每日。活動專用的 CSActivityDailyMission 系列也另有型別。

## 重新核對

在本目錄使用 Python 3.10 以上。第一行使用已交付的檔案，會檢查 SHA-256、任務說明中的次數、目標值、獎勵關聯、等級連續性和門檻。若原儲存庫的 Unity/Reference/Client/Progression 存在，另外逐欄核對 MissionConfig、MissionActiveDangWeiConfig、WeeklyMissionActiveAwardConfig 與 BootyConfig 的相符數值。亦可傳入 `--reference` 指定該目錄。

```sh
python3 extract.py --verify-only
python3 extract.py --bins /path/to/bins --out /path/to/results
python3 extract.py --init-apk /path/to/init.apk --out /path/to/results
python3 extract.py --verify-only --rea /path/to/rea-cache
```

後三行按現有來源擇用。第二行讀已匯出的八個 gat_ 表，第三行使用 UnityPy 從相符資源分包讀同一批 TextAsset。第四行從同版 meta.dat 及 inventory.json 驗證 UI 分頁與兩份章節列舉。未隨包提供私人來源。[schema.json](schema.json) 記錄每張原表的 SHA-256、列數、型別與建構方法編號及二進位欄位。整數及浮點數採大端序，s 為含結尾零位元組的長度前綴 UTF-8 字串，程式會逐表檢查資料是否恰好用盡。
