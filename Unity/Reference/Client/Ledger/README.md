# 1.47 局外養成與抽卡帳本

[LedgerBook.cs](../../../Assets/BattleLab/Core/LedgerBook.cs) 讀取 [Progression](../Progression/) 中的本版數值。所有變更只在記憶體內生效。抽取結果、保底重置、扣款、淬鍊成功和任務進度都由呼叫者輸入。程式不連線，不會更動帳號、抽取真實獎品或發放道具。

## 看一次重播

在 C# 呼叫 [LedgerLab.Replay](../../../Assets/BattleLab/Core/LedgerLab.cs) 並傳入儲存庫根目錄及卡池編號。輸出前段列出表格設定，後段用合成結果示範帳本。每次呼叫都重新讀檔，請在切換卡池時執行，避免每幀重複讀取。

```csharp
string report = BattleStudy.LedgerLab.Replay(repoRoot, 500);
```

| 池 | 可以核對的資料 |
|---|---|
| 500 | EnsureID 20802、EnsureCnt 100。5 組展示值為 70%、22.5%、4.5%、2%、1%，均標示含保底。獲得大獎的重置說明和累計 100 抽獎勵 300010104 各自記錄 |
| 503 | 57%、35%、4.5%、3.5% 合計 100%。組 5035 的 50% 限「極品之中」。不能將它視為每抽另有 50% 機會 |
| 901 | 保留卡池設定。缺少機率預覽時，MarginalTotal 為空 |

[PoolRates](../Progression/PoolRates.tsv) 按池和原始列讀取，不會用 CardGroupID 在所有池間去重。只有 Scope 為 0 的列納入整體合計。共 61 池，有 54 池可核對整體展示合計，22 池另有條件機率。顯示百分比無法決定單抽亂數分布，尤其含保底的展示值無法直接推出未保底時的抽中率。

[PoolRules](../Progression/PoolRules.tsv) 記錄說明中的批次保障、重置和下次保障條件。欄位 0 表示沒有辨認出對應說明。[BootyPoolConfig](../Progression/BootyPoolConfig.tsv) 的 EnsureCnt 為 0 時，程式不估算距離門檻的抽數。累計獎勵另查 [ChouKaAccumulativeAwardConfig](../Progression/ChouKaAccumulativeAwardConfig.tsv)。

```csharp
var book = new BattleStudy.LedgerBook(repoRoot);
var pool = book.GetPool(500);
pool.SetSnapshot(99, 99, null);
int? milestone = pool.ObserveDraw(confirmedReset: false, pendingAfter: null);
// 累計 100，距欄位門檻 0，傳回累計獎勵 ID 300010104。帳本沒有自行重置。
pool.ObserveDraw(confirmedReset: true, pendingAfter: null);
// 累計 101，距欄位門檻 100。下次保障狀態仍未知。
```

以上是刻意分開測試門檻和重置的合成紀錄。Total 為累計抽數，SinceReset 為上次確認重置後的抽數，若歷史不詳應先用已知快照初始化。PendingGuarantee 使用三種狀態，分別為有、無或未知。活動週期切換和卡池共用次數需另外提供快照。

## 部位、背包與任務

- 強化和淬鍊的 `Quote(track, from, to)` 依目前列至目標前一列加總，以每階一次成功為假設。強化 0 → 2 要貨幣 17 共 3、貨幣 2 共 7,500。淬鍊 5 → 6 是突破列，改為貨幣 19 共 5、貨幣 18 共 5。原始欄位見 [強化](../Progression/EquipPosLevelConfig.tsv) 與 [淬鍊](../Progression/EquipPosCuiLianConfig.tsv)。
- 先以 `SetPosition` 設定部位與等級，再用 `ObserveAttempt` 輸入裝備級別、成功與扣款。示範模型要求級別達到 EquipLevelLimit，成功升一級並清除本地連敗數，失敗維持等級並記一次連敗。只有 charged 為真時才完整扣除該列費用，任一餘額不足則全部保持原狀。SuccessRatio、FailAddRatio 和 SuccessAfterFailCnt 僅供讀取，尚無法確認實際亂數、失敗補償或返還規則。
- 背包依 [GoodsConfig](../Progression/GoodsConfig.tsv) 的 2,017 個 ItemID 記錄 `ObserveItems` 的有號增減量，按 MaxStack 估算最少堆數。貨幣餘額依 [CurrencyType](../Progression/CurrencyTypeConfig.tsv) 單獨記錄，避免一份收入同時計入貨幣和道具。未自動套用背包容量、逾期、出售或合成。
- [20 個任務](../Progression/MissionConfig.tsv) 和 [345 個成就](../Progression/AchieveBaseConfig.tsv) 保留行為 ID、類型、三個參數、目標值及獎勵索引。用 `ObserveProgress` 設定該筆的絕對進度與領取狀態。完成僅表示進度已達 MaxProgress。未自動推斷行為觸發、重置週期或獎勵內容，領取不會自動加物品。

[LedgerChecks.cs](../../../Checks/LedgerChecks.cs) 核對 61 個卡池、500 個強化步驟、50 個淬鍊步驟、跨貨幣扣款、未扣款失敗、條件機率與合成快照。從儲存庫根目錄執行整合檢查。

```sh
dotnet run --project Unity/Checks/Verify.csproj -c Release
```
