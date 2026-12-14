# 什麼時候能開始下一波？

先看 [WaveFuncByTime](../Assets/Study/Waves/WaveFuncByTime.cs)。一個波次條件接收當前時間，回傳允許或等待。建立怪物、決定每批數量和消耗這次觸發的工作交給外層。本章只重建判斷條件。

將這段放在引用 `BattleCore` 的方法中，逐行觀察三個布林值。

```csharp
var cfg = new LevelWaveConfig { TriggerType = 1, TriggerTime = FP.FromInt(3) };
var controller = new WaveFuncCtr(null, null);
WaveFuncBase condition = controller.CreateWaveFunc(cfg);

bool before = condition.Trigger(FP.FromRaw(cfg.TriggerTime.Raw - 1)); // false
bool at = condition.Trigger(FP.FromInt(3));                           // true
bool rewind = condition.Trigger(FP.Zero);                             // false
```

這裡以 3 秒為教學設定。第一行測的是比門檻少一個 Q32.32 最小單位，約 0.23 奈秒。M102088 的 L0016 讀取設定偏移 0x20，對應 TriggerTime。L0026 呼叫大於或等於，所以時間恰好到達就通過。反覆傳入同一個已到期時間會反覆得到 true。

## 三種不同的記憶方式

| TriggerType | 呼叫時發生什麼事 | 把時間調回 0 的效果 |
|---|---|---|
| 1 [時間](../Assets/Study/Waves/WaveFuncByTime.cs) | 每次都重新比較當前時間與門檻 | 門檻為正時恢復等待 |
| 2 [指定角色施放技能](../Assets/Study/Waves/WaveFuncByMonsterPlaySkill.cs) | 角色設定 ID 和技能 ID 都吻合，才會記住事件 | 已記住的事件仍然有效 |
| 3 [另一波的狀態](../Assets/Study/Waves/WaveFuncByWaveState.cs) | 指定的第一波完成或第二波已建立，任一條件成立就記住 | 不會消除已成立的條件 |

在 [WavesCheck](../Checks/WavesCheck.cs) 找到 `sticky event flag`。測試先送角色 77 使用技能 42，再送技能 41。第二次的 `TriggerSkillEvent` 回傳 false，緊接著的 `Trigger` 仍然回傳 true。前者回答本次事件是否吻合，後者回答這個條件自初始化後有沒有成立過。再呼叫一次 [OnCreate](../Assets/Study/Waves/WaveFuncBase.cs) 就會透過虛擬方法 Init 重設旗標。

再看 `first condition short circuits`。測試設定第一波編號 7、第二波編號 8。只有第一波存在、IsReplenishMonster 為 0 且 EndType 為 2 才查是否完成。第二波只要存在就能查是否已建立。初始化 M102090 會各自查詢，即使第一個條件已成立。後續 M102091 的 L0019 可以直接跳到 L0031，省去第二次查詢。比較前後的 CreateCalls 就能觀察差別。

## 能確認哪些細節？

- 五個類別的欄位與方法名稱來自型別 15153 至 15157。方法上方的 M 是方法編號，L 是該方法內的指令範圍。範例保留 `CreteFunc` 和 `actror` 的原有拼字。
- M102086 透過虛擬槽 7 取角色編號。型別 14514 的 M97821 對應 ActorConfigId。兩次比較都將設定的有號 int 擴成 long，角色和技能的 uint 則補零，故 −1 不會與 uint.MaxValue 相等。
- [WaveFuncCtr](../Assets/Study/Waves/WaveFuncCtr.cs) 的 M102094 直接存兩個參考再呼叫 Init，這裡復用 OnCreate 表達同一流程。M102095 可見 1 至 3 三個分支及預設分支。依列舉 15325 和各類別行為配對，未知值回傳基底類別屬推定。編譯後的跳表未直接標示各個建構式名稱。
- [WaveContracts](../Assets/Study/Waves/WaveContracts.cs) 保留必要欄位及相依方法的簽名。測試中的時間、角色、技能與波次事件是人工輸入。時間條件可傳空管理器，狀態條件則需要有效管理器。兩種事件條件的 TriggerParams 應備妥兩個值。缺少必要參考或陣列過短時，沿用 C# 的例外行為。
