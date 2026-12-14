# 從一次 Update 到一個邏輯幀

先讀 [BattleStep.cs](../Assets/Study/Loop/BattleStep.cs)，再讀 [LoopCheck.cs](../Checks/LoopCheck.cs)。BattleStep 在 1.47 的型別編號為 15127。十二個方法上方的 M 編號對應方法索引，L 是從該方法第一條指令起算的位置。重寫時省略暫存器存取、型別初始化和例外輔助函式。

## 先動手走一幀

以下使用手動時鐘，能在普通 C# 程式裡執行。若改在 Unity 中用畫面時間，建立 Battle 時可將第二個參數換成 `() => UnityEngine.Time.time`。

```csharp
float now = 10f;
var battle = new BattleCore.Battle(BattleCore.FP.FromRatio(1, 8), () => now);
var step = new BattleCore.BattleStep();
step.Init(battle);
step.SetLateStepAction(frame => System.Console.WriteLine($"{frame}  {step.Context.time.Raw}"));

step.UpdateStep();    // 第 1 幀
now = 10.0625f;
step.UpdateStep();    // 不足一步，沒有回呼
now = 10.375f;
step.UpdateStep();    // 依序完成第 2、3、4 幀
```

範例選擇 1/8 秒，方便看清楚等號的效果。第一次更新直接完成一幀並記住外部時間 10 秒。接下來的三個時間點是 10.125、10.250、10.375 秒。當外部時鐘正好到 10.375 秒，最後一幀也會執行。此時戰鬥時間等於 4 × 0.125 = 0.5 秒，和外部時鐘經過的 0.375 秒有一幀差距。

## 三個值得放中斷點的位置

1. **UpdateStep**（M101842）。先查戰鬥是否開始，再讀一次外部時鐘。第一次，或步長轉成 float 後不超過 0.01 秒，都直接推進一幀。其餘情形每輪檢查時間是否到達、戰鬥是否結束。每次成功追幀後，外部時間基準只增加一個步長，保留還沒用完的時間。
2. **UpdateContextTime**（M101845）。用定點數步長乘以已經遞增的幀號。30 Hz 時，1/30 秒轉成 Q32.32 後為 143165577，乘以 30 得到 4294967310，比精確一秒多 14 個最低單位。這裡不要把幀號除以畫面更新率，也不要用 float 累加戰鬥時間。
3. **Simulate**（M101844）。寫入時間後，依序執行 BeginFrame、RunCmd、FixedUpdate、EndFrame、最後回呼。可以讓 FixedUpdate 將 IsBattleFinish 設為 true，觀察這一幀仍會執行 EndFrame 及最後回呼，下一輪追幀才會停止。

手動 **StepNext**（M101843）不讀時鐘或檢查旗標。暫停後若希望略過等待期間的積欠，可先呼叫 **RecoverFrameTime**（M101846）。它只移動外部時間基準，幀號保持不變。**RealFps** 的基底實作回傳 0，實際步長要從 Context.deltaTime 讀取。

## 從哪裡確認，哪些部分另行接線

- 時鐘取值對照 IBattleCoreDriver 的虛擬槽 2（方法 101082 GetUnityTime）。另有槽 3 GetUnityRealTime，這裡沒有選用它。更新步長、邏輯時間、輸入和結束旗標依序對照 BattleContext 的欄位 101055、101057、101062、101076。
- M101842 L0079 讀取的單精度常數已從相符版本核對為 0x3c23d70a。方法 120463 AsFloat 的換算順序是整數轉 float 再乘 2 的負 32 次方。這兩個細節可能影響剛好到達門檻時的結果。
- [LoopAdapters.cs](../Assets/Study/Loop/LoopAdapters.cs) 是教學用相依物件。將靜態服務改成每場可傳入的時鐘，將原本由關卡邏輯是否存在決定的開始狀態簡化為 Started。BattleInput 和 Battle.FixedUpdate 留出回呼，沒有重建指令佇列、角色、技能或伺服器。沒有接上回呼時，範例只會推進時間。
- 另加一項保護。當外部時鐘的值過大，單精度加完步長仍是原值時，程式會報錯，避免無限迴圈。這個例外是教學版新增的。極端時長、重播和衍生類別的分支未在原手機客戶端核對。
