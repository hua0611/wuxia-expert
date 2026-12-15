# 六項流程研究室 · Unity C# 1.47

這份獨立的 Unity 2022.3 專案，從 1.47 安裝包的設定、REA 成員資料與 ARM64 方法推演客戶端行為。可沿著 [11 步整合回放](Assets/Study/Replay/Scenario.cs)追蹤同一個測試角色。每一步都會檢查哪些狀態該更新、哪些應保持原值。手機可下載 [Reader.html](Reader.html) 離線查表或讀程式。

**先看快速遊歷的例子。** [100201 關](Evidence/Tour/Slots.tsv#L14)有兩欄都列請酒令 × 1，但 BootyTime 分別為 14,400 和 54,000。按鈕另查體力與次數。成功回覆交給獎勵畫面，背包和任務進度各自隨通知更新。只看到兩個欄位，還不能說一次會給兩張請酒令。回放的第 2 至 4 步專門驗證這個區別。

## 六個主題能查到哪裡

|主題|本次可以查證的內容|仍需外部資料或進一步查證|
|---|---|---|
|[每日寶箱](Evidence/Chests/README.md) · [C#](Assets/Study/Chests/DailyChests.cs)|110 組候選共 237 筆。311 與 312 同尾碼的 22 對內容完全相同。領取傳入門檻，提示箭頭的五個數字是座標|當日各門檻與獎品的實際對應，不能移用每週級距|
|[普通、新手七日簽到](Evidence/Sign/README.md) · [C#](Assets/Study/Sign/SignSession.cs)|兩份清單、格子狀態、今日資格、輪次、紅點、首件英雄及新手預告。已對回 24 筆文案|兩套正式七天物品與數量，當期時間與每位玩家實際紀錄|
|[快速遊歷](Evidence/Tour/README.md) · [C#](Assets/Study/Tour/TourClient.cs)|657 關有體力成本，576 關有非空掉落。2,770 個非空位置對應 520 個獎組、4 種物品。C# 直接讀入兩張表|BootyTime 如何累積、取整與抽取，單次實領依回覆|
|[限時活動](Evidence/Events/README.md) · [C#](Assets/Study/Events/EventSchedule.cs)|21 份設定、487 處活動常數檢查。物華天寶、運鏢與爭霸首領有本機條件。378 個候選編號中 377 個對上獎組|當期區服起訖與玩家資格。69 筆首領偏移有 48 筆缺階段對應。131016 未對上獎組|
|[角色、任務與結算](Evidence/State/README.md) · [C#](Assets/Study/State/PlayerMirror.cs)|角色資料更新、任務覆寫、日週紅點、背包堆疊、錢包及[32 處獎勵介面呼叫](Evidence/Presentation/README.md)|正式帳號驗證、伺服器計次、資產交易、持久化及防重領。沒有推定登入憑證或原廠後端|
|[家園、釣魚](Evidence/Home/README.md) · [幫會、組隊、排行](Evidence/Social/README.md)|收成狀態、856 條漁場與魚種關聯、36 組釣魚任務、幫會任務與活躍、42 筆組隊關卡、99 個榜別|伺服器抽取、多人同步、排行計分與跨區實際結果|

## 如何執行

在專案目錄執行下列兩行。下載包有驗證所需的 TSV、中間結果與 C#，不需要 APK 或正式帳號。第一行用 Python 3.10 以上標準庫，第二行用 .NET 8 SDK。

```sh
python3 Tools/check.py
dotnet run --project Checks/Run.csproj -c Release
```

在 Unity Hub 開啟本資料夾，選用 2022.3.62f2。開啟 [Replay.unity](Assets/Study/Replay.unity) 後按 Play，以 Next notification group 單步前進，或 Run to end 跑完整個案例。Check all 會把檢查輸出放在 Console。亦可用 Tools → Six Flows → Run all checks。場景使用英文標示，避免依賴額外中文字型。

回放使用真實本機設定，帳號標籤 A、B、個人進度、伺服器回覆、簽到物品、40 與 100 點日箱門檻及活動時鐘均為**合成輸入**。角色切換時拒收前一工作階段的延遲事件，是本研究的隔離設計。沒有從遊歷成功自行增加日週進度，亦沒有把畫面顯示的獎品當成背包入帳。

## 實測與限制

- [執行結果](Checks/results.txt)包含 311 項模組檢查、11 步共 56 項跨模組斷言。包含失敗回覆、重播相同背包通知、跨日保留週進度、換週清空、切換角色和延遲事件。
- [ARM64 對照](Evidence/Native/README.md)將 8 個獨立方法與 4 段判斷送進離線 CPU 模擬器，C# 對相同輸入逐筆核對 2,815 筆結果。2,575 筆集中於排行榜編號。抽樣通過無法證明整個客戶端等價。
- [編譯紀錄](Checks/compile.txt)包含 Unity 2022.3.62f2 的獨立播放器、編輯器執行階段及 Editor 工具參考組件編譯。另用 .NET 8 載入兩份執行階段 DLL，重跑核心程式並逐字比對輸出。此環境沒有 Unity Editor，未執行場景、渲染、Unity Player 或官方服務。
- 原廠 C# 的區域變數、註解與完整結構無法從成品逐字取回。此處的類別和整合器依已查證的行為重寫，並留下外部資料入口。只有 [原始輸入雜湊](Evidence/InputHashes.json)與研究結果隨附，未包含 APK、原生可執行檔或帳號資料。

## 證據索引

[347 個方法](Evidence/Methods.tsv)中有 343 個具完整指令範圍、3 個只保留請求介面、1 個為抽象介面。共對照 [931 處直接分支](Evidence/Branches.tsv)。M 是方法號，L 是從 0 開始的指令號。AtlasListing 和 HeaderLine 對應研究庫 SystemAtlas-1.47/Logic 下解壓後的檔案及標題行。可在完整研究庫的根目錄執行 `python3 SystemAtlas-1.47/Tools/method.py M42591 --count 60`。

[統計](Evidence/Summary.json)中的 PriorFocus 依 DailyActivity、MissionActions 的 Evidence/methods.tsv 和 SystemAtlas 的 Logic/focus-methods.tsv 比對。166 個方法未列於這三份舊專題清單，部分已在前次全量指令庫中。方法數不代表已逐行轉寫的 C# 數量。[重建說明](Tools/README.md)列出重讀輸入和重跑條件。
