# 看懂「施放一次，再等一下」

先讀 [AiCheck.cs](../Checks/AiCheck.cs) 的第一段。1.47 設定表中，序列 900002 依序指向 702、604。以下保留實際用到的欄位，略去尾端的零。

| 任務 ID | Type | Param | 讀法 |
|---|---:|---|---|
| 900002 | 101 | 0 | 子任務依序執行一輪 |
| 702 | 8 | 0、1、2 | 固定選第一個候選項，候選項共一個，指定第 2 槽 |
| 604 | 2 | 2.5、2.5 | 等待下限和上限都是 2.5 秒 |

[三筆原始設定的數值](../Evidence/AiExample.json)保留尾端空槽。示範程式只傳入本章用到的部分。

## 跟著偵錯器走

1. 在 [AISequeneceTask.OnUpdate](../Assets/Study/Ai/AISequeneceTask.cs) 的 `child.Enter` 設中斷點。先看 `m_index`，再進入 [AIBaseTask.Enter](../Assets/Study/Ai/AIBaseTask.cs)。只有通過條件才會設定執行中狀態。已在執行的子項直接更新。
2. 在 [AISkillAttackTask.OnEnter](../Assets/Study/Ai/AISkillAttackTask.cs) 觀察兩次索引。先取候選陣列第 0 項得到 2，再取角色技能陣列第 1 項得到 910372。範例角色留在狀態 3 時，下一幀不會重播。切回狀態 1 才結束，父序列的索引加一。
3. 下一幀進入 [AIWaitTask.OnEnter](../Assets/Study/Ai/AIWaitTask.cs)。測試刻意將時鐘設為 10 秒、修正率設為 0.5，截止時間為 `10 + (2.5 + 2.5 × 0.5) = 13.75` 秒。試著將比較式的 `>=` 改為 `>`，再跑檢查，恰好到期的案例就會失敗。記得改回去。
4. 等待結束當幀只有子項退出。再呼叫一次序列的 `Update()`，它才發現沒有下一項並退出。若循環參數非零，這一步會回到第一項。空序列即使設定循環也會退出。

## 如何辨識證據

型別表 14565、14580、14582、14586 提供欄位與方法名稱，包括 `Sequenece` 這個拼字。方法前的 M 是方法編號，L 是該方法內的指令標記。以 M98398 為例，L0017–L0018 讀取目前時間和截止時間，L0026 比較大於或等於，L0029–L0037 清狀態、執行退出回呼、送出事件。這段與 M98288 一致，因此以共用的 `Exit()` 表達。原作者是否直接寫了這個呼叫，無法從內聯後的指令確定。

[教學介面](../Assets/Study/Ai/AiServices.cs) 由範例提供時鐘、目標搜尋、條件、抽樣、技能與事件。任務透過 `Configure` 手動組裝，沒有載入器和物件池。隨機分支假設抽樣落在左閉右開區間，對非負 Q32.32 取整數部分作索引，未復原亂數序列。演示中的施放時間和修正率是測試輸入，沒有模擬動畫或命中傷害。這些類別是一般 C# 物件，外層需主動呼叫執行中任務的 `Update()`。

## 空清單和空參考有什麼差別

試試將 M98284 裡的 `return false` 改成 `break` 再跑測試。L0057 在走完整份清單時跳到 L0073，將結果設為 1。L0062 遇到空參考時直接跳到 L0076，跳過設值，暫存器 x0 仍為 0。若用 break 跳出迴圈，就會把後一種情況錯判為通過。

## 一個很容易看漏的 C# 細節

M98284 的 L0017 呼叫 [ActorEntity 的相等運算子](../Assets/Study/Ai/ActorEntity.cs)，再用 L0024 檢查死亡。你能猜出下面三行的結果嗎？

```csharp
var a = new BattleCore.AiStudy.Actor { IsDestroyed = true };
var b = new BattleCore.AiStudy.Actor { IsDestroyed = true };
Console.WriteLine(a == null);
Console.WriteLine(a is null);
Console.WriteLine(a == b && !a.Equals(b));
```

依序是 True、False、True。第一行會呼叫 M97901，第二行檢查真正的空參考。第三行分別呼叫 M97901 和 M97903。兩個不同物件都被銷毀時，前者放行，後者仍然檢查是否同一個物件。這是這個類別自己的規則。它還會讓同一個物件在狀態變化前後有不同的比較結果。寫新專案時，可把失效狀態命名為 IsDestroyed，呼叫者就不需要猜測運算子的含義。
