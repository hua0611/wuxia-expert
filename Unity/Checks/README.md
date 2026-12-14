# 戰鬥核心驗證

從 Unity 專案根目錄，用 .NET 8 SDK 執行以下命令。

```sh
dotnet run --project Checks/Verify.csproj -c Release
```

驗證工具直接編譯 `Assets/BattleLab/Core` 中的 C#。核心專案以 C# 9 和 .NET Standard 2.1 為目標，命令列程式使用 .NET 8。過程不需要 APK、網路服務或 Unity 授權。

在 Unity 程式碼內呼叫原有的核心斷言時，傳入負責顯示訊息的函式。

```csharp
BattleStudy.BattleChecks.Run(line => UnityEngine.Debug.Log(line));
```

任一項結果與預期不符時會擲出例外，命令列程式也會傳回失敗狀態。

| 輸出 | 驗證內容 |
| --- | --- |
| Core checks passed | 10,000 組帶符號的 Q32.32 乘法和 87 次傷害、選敵、控場、計時等斷言 |
| Flight checks passed | 94 次發射、行進、命中、反射與蓄力等斷言，包含 42 次逐步射程檢查 |
| All checks passed | 以上共 10,181 次斷言均通過 |

測試中的角色狀態、命中順序及隨機抽樣由範例提供。通過這些檢查只能確認模型符合指定輸入和預期結果。場景匯入、UI、Unity Player 以及實戰逐幀對照需另外驗證。

核心斷言通過後，工具會讀取六份試算 CSV，驗證 15,983 組俠客設定、6,411 組傷害索引與 560 組絕學。接著測試四個蓄力臨界點與無目標時的延遲出手，最後從儲存庫的 `data/1.47` 讀取關卡和敵人資料，核對搜尋與索引。

命令列版本使用 `TableJson.cs` 以 System.Text.Json 讀取欄位，與 Unity 編輯器使用的 JsonUtility 分開。若要測試 Unity 自身的解析器，請在編輯器選 **Battle Lab → Verify Stages and AI**。

## 客戶端檢查

主程式接著執行 [主線流程](ClientLoopChecks.cs)、[AI](AgentChecks.cs)、[狀態](EffectChecks.cs)、[帳本](LedgerChecks.cs) 和 [免傷怪情境](EncounterChecks.cs)。若只想重播免傷怪，從 Unity 目錄執行下列第一行。第二行獨立測試[校準工具](../Reference/Client/Calibration/)。

```sh
dotnet run --project Checks/Verify.csproj -c Release -- --encounter 103603 3
dotnet run --project Checks/Calibration -c Release -- --self-test
```

[讀取每一項實驗的條件與限制](../Reference/Client/)
