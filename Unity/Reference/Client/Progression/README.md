# 1.47 局外養成與獎勵設定

從同版資源分包的 72 份表讀出 71,524 筆設定。另有兩份整理表，共 273 筆，由原表的說明欄擷取。檔案以 Tab 分隔，欄名依 `GameProto.dll` 的 `ResDef` 型別，陣列從 0 起算。匯出保留數字，省略名稱、描述、路徑等文字。浮點欄以可還原為原單精度的值呈現。

[索引](index.json) 可查型別 ID、建構方法 ID、陣列長度、跳過的文字欄、原始資料長度、輸出列數及檔案雜湊。可到 [方法索引](../../Metadata/methods.tsv) 查方法編號。每個資料列均按原欄位順序讀取，可變長文字依長度與結尾記號跳過，確認筆數與整份表位元組耗盡。

## 招募、保底與機率

1. [BootyPoolConfig](BootyPoolConfig.tsv) 的 61 個池中，33 個 `EnsureCnt` 為 100，另 28 個為 0。0 只表示本地欄位值。抽數選項和折扣在 `ChouKaInfoList`。幣別與價格可查 `CostCurrentyType`、`CostCurrentyCnt`、`CostItemID`。欄名保留原拼法。
2. [ChouKaPreviewRewardConfig](ChouKaPreviewRewardConfig.tsv) 含 212 組顯示獎勵。`DisplayPercent` 為描述中的百分數，例如 1.5 代表 1.5%。`IncludesPity=1` 代表有明示包含保底效果，共 178 組。0 表示未明示。這些數值不能直接當成每次獨立抽取的基礎機率。
3. [PoolRates](PoolRates.tsv) 把預覽機率依分母分類。`Scope=0` 為整體，1 為以極品俠客為分母，2 為以極品或絕品俠客為分母。54 個池各自只加總整體欄，均為 100%。另有 22 列條件機率。例 503 池整體為 57%、35%、4.5%、3.5%，另列的 50% 是極品內的占比。把五列加成 150% 再正規化會導致錯誤。600、601、603、604、605、606、901 池缺本地機率預覽。
4. [PoolRules](PoolRules.tsv) 依 `RuleDesc` 與 `ProbabilityDesc` 抽取明示條件。46 池提到十次招募的最低品質，21 池提到重置，18 池提到下次保障。**代碼 0 表示未找到相應文字證據**。文字可能共用或受到伺服器更新，請分開看待數值與說明。
5. [ChouKaAccumulativeAwardConfig](ChouKaAccumulativeAwardConfig.tsv) 有 232 筆累計抽數獎勵，依 `DrawCardPoolID` 與 `AccumulativeCnt` 關聯。[ChouKaSelectEnsureIDConfig](ChouKaSelectEnsureIDConfig.tsv) 只有表頭，本地 0 筆。

| PoolRules 欄位 | 整理方式 |
|---|---|
| BatchSize、MinSuperior | 描述明示的抽數與至少獲得優品以上的數量 |
| RewardCategory | 1 俠客，2 秘笈 |
| ResetOn | 1 大獎，2 極品俠客，3 絕品俠客，4 指定俠客，5 宗師俠客 |
| NextGuarantee | 1 未中 UP 後下次極品為 UP，2 未中限定後下次極品或絕品為限定，3 保底未中指定俠客後下次保底必得該俠客，4 極品未中宗師後下次極品為宗師 |

**500 池實例**　`EnsureCnt=100`、`EnsureID=20802`。預覽組 5005 顯示含保底 1%。說明提到提前獲得大獎時重置。另有累計 10 次的獎勵 300010101，查 [BootyConfig](BootyConfig.tsv) 得到 `ItemType=1`、`ItemID=32005`、`ItemCnt=2`。累計獎勵與抽取保底是不同欄位，不能由此推出伺服器抽樣程式或跨池繼承規則。

## 任務、裝備與社交

| 功能 | 可追查的資料 |
|---|---|
| 物品與錢包 | [GoodsConfig](GoodsConfig.tsv) 的 2,017 種物品含堆疊、背包上限、售出、使用與分解參數。另查 [取得途徑](GetGoodsWayConfig.tsv)、[貨幣](CurrencyTypeConfig.tsv)、[回復](CurrencyRecoverConfig.tsv) |
| 任務和成就 | [MissionConfig](MissionConfig.tsv) 20 筆和 [AchieveBaseConfig](AchieveBaseConfig.tsv) 345 筆，保留 `Behavior.ID`、`Behavior.Type`、三個參數與進度。任務 2001 要求進度 2，指向 31001。10 筆任務的 RewardID 為 0，另查 ActiveDegree。成就 40101 的首筆獎勵為 33001。[RewardMissionConfig](RewardMissionConfig.tsv) 本地 0 筆 |
| 裝備 | [基礎裝備](EquipBaseConfig.tsv)、[額外屬性](EquipExtraAttrConfig.tsv)、[部位升級](EquipPosLevelConfig.tsv)、[淬鍊](EquipPosCuiLianConfig.tsv)、[分解](EquipDecomposeConfig.tsv)、[成長](EquipGrowConfig.tsv)。例如淬鍊 49 級列成功率約 0.30，失敗加成 0，SuccessAfterFailCnt 為 6。無法據此確定伺服器檢查次序 |
| 角色 | [角色升級](LevelUpConsumedConfig.tsv)、[玩家等級](PlayerExpConfig.tsv)、[升星回退](HeroStarRollbackConfig.tsv)、[星級](StarQualityConfig.tsv) |
| 公會 | [等級](GuildLevelConfig.tsv)、[職級](GuildRankConfig.tsv)、[任務](GuildTaskConfig.tsv)、[週活躍](GuildWeeklyActiveTaskConfig.tsv)、[捐贈](GuildDonateConfig.tsv)、[技能](GuildSkillConfig.tsv) |
| 排行與商城 | [排行](RankConfig.tsv)、[名次獎勵](RankAwardCfg.tsv)、[商店分類](ShopTypeConfig.tsv)、[商店商品](ShopItemConfig.tsv)、[階梯價格](LadderPriceConfig.tsv)。191 筆名次獎勵列的 MinRank 數字大於 MaxRank，保留兩個原值 |

獎勵表共有 55,363 列、26,792 個不同的 BootyID。同一個 ID 可能有多筆，必須保留 `BootyType`、`RandParam`、`AwardCnt` 與等級條件才不會遺失選項。這些表沒有玩家資料庫內容、抽樣種子、交易提交邏輯或即時排行。

## 重新核對

從儲存庫根目錄使用 Python 3.10 以上。第一行只用標準函式庫，檢查索引、檔案雜湊、欄名、筆數、機率分母及獎勵關聯。第二行需有同版資源分包與 UnityPy 1.25.4。第三行使用配對的本機分析快取與 Capstone，再核對 33 個型別的建構方法陣列長度。版本檢查不符時程式停止。請將本機資源路徑替換為實際路徑。

```sh
python3 Unity/Tools/progression.py --verify-only
python3 Unity/Tools/progression.py --init /path/to/init.apk --out .cache/progression-check
python3 Unity/Tools/progression.py --verify-only --check-arrays .cache/rea
```
