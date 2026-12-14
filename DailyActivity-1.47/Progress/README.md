# 任務清單、紅點與寶箱按鈕

從 [MissionView.cs](MissionView.cs) 跟著 2001 號每日任務走一遍。這是 1.47 客戶端處理通知的 C# 推演。程式完全離線，使用合成狀態，不會送出請求或修改帳號。

## 先驗證一個反直覺的例子

```csharp
var view = new Activity147.MissionView();
var a = new Activity147.MissionView.Day(2001, 2, 2, 0, 0);
view.UpdateMissionData(1, new[] { a });
bool before = view.CheckDailyMissionRedPoint(true); // false
var b = new Activity147.MissionView.Day(2001, 2, 2, 123, 0);
view.UpdateMissionData(0, new[] { b });
bool after = view.CheckDailyMissionRedPoint(true);  // true
```

這兩筆的顯示進度同為 2／2。第二筆將 CompleteTime 從 0 換成示意值 123，未領取欄位 HaveDrawn 仍為 0。M8789 L0026–L0029 和 M8796 L0059–L0062 只檢查這兩欄，於是紅點亮起。此例假設功能 301 已開放、其他任務與寶箱都沒有待領項目。[設定表](../Missions/missions.tsv)可查到「快速遊歷2次」。沒有取得正式服務如何把單次遊歷認列為有效事件的實作。

## 收到資料後怎麼更新？

| 資料 | 入口及呼叫 | 依實際分支推演的更新方式 |
|---|---|---|
| 每日任務 | M8837 → M8790 | FullList 恰為 1 時清空清單後逐筆加入。其他值按 MissionID 找第一筆更新，缺少時新增。沿用傳入進度，重播同一筆不會累加。接著排序並呼叫 M8796 |
| 每日寶箱 | M8838 → M8793 | 單獨覆寫當日活躍度，重建寶箱清單，跳過空項，再呼叫 M8796。單純更新每日任務不會同步累加此欄 |
| 每週任務及寶箱 | M8859 → M8825 | 覆寫當週活躍度。WeekMissionCnt 有正值時逐筆更新字典，未提到的舊鍵保留。小於 1 時推定清空字典。每次重建已領門檻集合，最後呼叫 M8828 |

三個通知入口在 L0046 先呼叫 CheckHaveError，成功且有相應內容才在 L0062 轉交管理器。M8790、M8793 的尾段介面槽 1 與 IMissionUI.RefreshMissionPage 相符。M8825 尾段槽 9 與 RefreshWeeklyMissionPage 相符。複製、字典和集合操作由型別、分支、欄位及迴圈推演，個別外部函式名未解析。教學版參數使用已裁到實際筆數的陣列，並由讀者手動查紅點，省略事件派發。

M8833 比較器推定先將 HaveDrawn 等於 1 的項目排到後面，再將有完成時間的項目排前，同組依任務編號遞增。紅點判斷對 HaveDrawn 的要求是「等於 0」。若讀到 2，兩個判斷會有差別。

## 何時會提醒？點下去做什麼？

兩種紅點都先檢查功能 301。未開時呼叫 SetNotifyValue 清除對應狀態。下表中的數字來自 M8796 L0114 和 M8828 L0158。畫面、入口與路由另見 [Home](../Home/)。

| 提醒 | 判斷順序 | 按鈕分支 |
|---|---|---|
| 每日 41 | 先看每日任務，再看當日活躍度達到門檻且 HaveDrawn 為 0 的寶箱，最後另查 DYShare 的每日分享項目 | M42565 的一般分支在有可領普通任務時呼叫 M8842 整批領取。分享走獨立分支。M42591 按活躍度和已領狀態決定呼叫 M8840 或顯示預覽 |
| 每週 45 | 逐項依 ID 查 M5183，Progress ≥ MaxProgress 且 HaveDrawn 為 0 即符合。否則找當週活躍度已達標且 ActiveAwardRecord 未包含該門檻的寶箱 | M42620 檢查被點選任務再呼叫 M8860 整批領取。M42630 呼叫 M8862 或顯示預覽 |

M8828 若已通過功能檢查、無任務可領，又在 L0128 取得空的週門檻清單參考，會直接離開而未呼叫 SetNotifyValue。程式用可空布林值的 null 表示保留狀態。若得到的是有效但長度為 0 的清單，則會主動關閉提醒。

## 每日與每週寶箱的來源不同

- 每日欄位 F73099–F73101 是 CSDailyMissionActiveDataNotify 的目前活躍度、清單長度與清單本身。F73094–F73098 是**每個箱子**的 ActiveDegree、CompleteTime、HaveDrawn、BootyAwardList、Exp。M42596 L0040–L0085 直接以傳入清單顯示。M42591 使用門檻及 HaveDrawn，沒有另以該箱 CompleteTime 當作按鈕條件。未取得玩家收到的實際每日清單，因此無法列出正式門檻與逐箱物品。
- 每週 M5187 L0046–L0058 依等級選取第一個符合閉區間的 DangWei，未找到回傳 0。M5188 查對應清單，M42635 用 BootyID 取預覽。[每週表](../Missions/weekly.tsv)的 22 個區間每組門檻均為 30、50、100、150、200，獎勵由[獎勵表](../Missions/rewards.tsv)連接。這些門檻只供每週使用。
- M8841、M8843、M8861、M8863 都先處理 CheckHaveError，然後看 ProtoResult.Ret。非零呼叫 ShowTipMsg。成功路徑取 BootyList，傳給介面槽 14。型別和參數與 ICommUI.ShowGetRewardUI 相符。兩個寶箱回應把第一個布林參數設為 true，兩個整批回應設為 false。這只能支持「顯示獎勵」的解讀。無法由畫面展示推知資產已寫入，也不能確定伺服器的重試去重方式。連點測試特意驗證同一份尚未更新的狀態仍可再次選擇領取。
- M8788 的登出分支清除兩個活躍值、每日清單、每日寶箱和週任務字典。該方法未見直接清掉週領取集合的步驟，M8825 會在通知到達後重建。M8790 未使用 CSDailyMissionNotify.EndTime 計算換日。客戶端清單本身不提供離線儲存、跨日或重新登入後的進度保證。

## 重跑與反查

[flow.tsv](flow.tsv) 整理 26 段流程的起訖指令。[fields.tsv](fields.tsv) 收錄 80 個欄位宣告。[calls.tsv](calls.tsv) 補充用於比對的直接呼叫與三個介面槽位候選。M 和 F 分別是此版的方法、欄位編號。偏移只用來核對實例的欄位，不能用作線上欄號。依上層專案方式執行 C# 檢查，或加入 MissionView.cs 後呼叫 `Activity147.ProgressChecks.Run(Console.WriteLine)`。25 個測試包含相同通知重播、空週清單、單項更新、跨等級、負進度、門檻前後及錯誤結果。

若在完整研究儲存庫中，執行 `python3 DailyActivity-1.47/Progress/export_fields.py` 可從 Unity/Reference/Metadata 重建欄位和呼叫宣告。壓縮檔內已提供匯出結果，閱讀與執行測試時無需額外來源。
