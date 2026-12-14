# 讀懂一幀 · Unity C# 程式閱讀室

在離線的 [Read.html](Read.html) 選「物件相等」，猜猜為什麼一個剛建立、仍有參考的物件也可能通過 `a == null`。按「ARM64 指令」可對照 C# 的判斷順序。手機可直接下載這份 HTML，以瀏覽器開啟。

教材根據 1.47 的 IL2CPP 成員資料與 ARM64 指令，選了 **17 個型別的 117 個方法**，包括建構式、屬性存取方法、運算子及部分空的基底方法。C# 由可觀察的行為推演，包含繁體中文註解和可執行測試。這是獨立的小型 Unity 專案，沒有開發者的原始檔、註解、完整專案、商業素材或線上服務。

## 三種讀法

1. **先看結果**。打開 [閱讀頁](Read.html)，試試第 15 幀和第 16 幀。七個問題提供示範，頁面下方可查全部方法。互動由本機 JavaScript 實現。
2. **直接改 C#**。電腦裝有 .NET 8 SDK 時，在這個資料夾執行下方第一行即可跑測試。第二行是選用的索引檢查，需要 Python 3.10 以上。兩者均無需安裝包。
3. **在 Unity 設中斷點**。Unity Hub 加入解壓後含 Assets、ProjectSettings 和 Packages 的資料夾。使用 Unity 2022.3.62f2 開啟 [OneSecond.unity](Assets/Study/OneSecond.unity)，按 Play。按 **To 15 / 30** 直接到該幀，按 **Step +1** 再走一幀。按 **Reset 30 Hz** 切換頻率，試試 **Run**。到第 16 或 31 幀就停止。偵錯器可停在 [FrameExperiment.Tick](Assets/Study/App/FrameExperiment.cs)。

```sh
dotnet run --project Checks/Study.csproj -c Release
python3 Tools/check.py
```

## 建議閱讀順序

| 問題 | 先讀哪裡 | 進一步實驗 |
|---|---|---|
| 大於與大於等於差在哪裡？ | [WaveFuncByTime.cs](Assets/Study/Waves/WaveFuncByTime.cs) | [觸發條件與繼承](Notes/Waves.md) |
| 物件仍存在，卻等於 null？ | [ActorEntity.cs](Assets/Study/Ai/ActorEntity.cs) | [運算子、狀態與 AI 任務](Notes/Ai.md) |
| 多個系統如何接收更新？ | [GameApp.cs](Assets/Study/App/GameApp.cs) | [介面、清單與迴圈](Notes/App.md) |
| 一次畫面更新可以推進幾幀？ | [BattleStep.cs](Assets/Study/Loop/BattleStep.cs) | [外部時鐘與邏輯時間](Notes/Loop.md) |
| 同時到期時誰先執行？ | [FTimerList.cs](Assets/Study/Timers/FTimerList.cs) | [雙向串列、委派與物件池](Notes/Timers.md) |
| 一秒為什麼會差一格？ | [FP.cs](Assets/Study/Math/FP.cs) | [結構、定點數和捨入](Notes/Math.md) |

## 如何知道每一段是從哪裡推回來的

找一次 M102088。先看[方法對照表](Evidence/map.tsv)裡的型別、簽名、C# 行號和指令檔。打開 [WaveFuncByTime 的指令](Evidence/15155_WaveFuncByTime.asm)，按下列順序找出欄位和分支。

| 指令 | 解讀 |
|---|---|
| L0012–L0013 | 從實例偏移 0x10 取參考。對照[欄位表](Evidence/fields.tsv) F101888 是基底類別的 m_cfg。空參考往 L0027 走，回傳 false |
| L0016 | 從設定偏移 0x20 取值。F103320 對應 TriggerTime |
| L0021–L0026 | 將時間與門檻交給 FP.op_GreaterThanOrEqual。可再查 [M120447](Evidence/17977_FP.asm) |

合起來就能寫成 `return m_cfg != null && time >= m_cfg.TriggerTime;`。原作者也可能用兩行 if 與 return。兩種寫法編譯後可能相同，無法唯一判定。M 是本版本的方法編號，L 是該方法內從零開始的指令標號，和原作者檔案行號無關。

- **直接資料**。[型別](Evidence/types.tsv)、[宣告與槽位](Evidence/declarations.tsv)、[欄位](Evidence/fields.tsv)、[列舉](Evidence/enums.tsv) 為本教材相關的節選。宣告表還有未重建的方法。只有 map.tsv 的 117 筆有對應 C# 與指令。指令以符號代替外部位址，未解析的 api 或 ext 名稱僅供檔內比對。
- **推演**。方法前的 M、L 註解指向該方法原生指令的範圍。分支、欄位讀寫和呼叫位置可以比對。編譯器會內聯方法、改寫條件或加入執行時檢查，不能按指令數換算 C# 行數或還原率。未知的外部副作用和簡化的服務在各章標出。
- **新寫的程式**。[StudyConsole](Assets/Study/Player/StudyConsole.cs)、FrameExperiment、各模組的教學介面、測試、場景及閱讀頁均為本次製作。將它們接成一個範例，是為了讓三種時間判斷能在相同輸入下比較。

[測試輸出](Notes/Checks.txt) 和 [編譯與結構紀錄](Notes/Build.txt) 隨附。已執行 .NET 測試及 Unity 參考組件編譯。此環境缺少可用的 Editor 授權，沒有執行 Unity Play Mode 或手機實測。編號與行號對應這份下載檔的版本，練習時可另存一份再改。修改程式碼後若要更新閱讀頁，需同步更新 map.tsv 的行號，再執行 `python3 Tools/reader.py`。
