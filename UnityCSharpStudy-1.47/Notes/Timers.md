# 同時到期，誰先執行？

先看 [TimersCheck.cs](../Checks/TimersCheck.cs)。甲和乙都在第 1 秒到期。甲先登記，執行順序卻是「乙 → 甲 → 週期 → 每幀 → 收尾」。要解釋這個結果，可以把中斷點放在 [AddSorted](../Assets/Study/Timers/FTimerList.cs) 和 [FixedUpdate](../Assets/Study/Timers/FTimerMgr.cs)。

## 一個邏輯幀內的四個階段

M100509 依序讀取管理器偏移 0x20、0x18、0x28、0x30。對照欄位表，便能找到四條串列。

|順序|建立方法|串列|何時執行|
|---|---|---|---|
|1|CreateOnceTimer|m_delayRunningList|時間到，執行一次|
|2|CreateLoopTimer|m_runningList|時間到，執行並重新排程|
|3|CreateLoopFrameTimer|m_frameUpdateList|每個邏輯幀依加入順序執行|
|4|CreateOnceFrameTimer|m_frameOnceUpdateList|本階段開始時已登記的項目執行一次|

1. M100498 L0027–L0033 從尾端往回找「嚴格早於新時間」的節點。插入乙時，甲和乙時間相同，搜尋會越過甲。接著加入第 3 秒到期的丙，順序就成了乙、甲、丙。
2. M100510 L0037–L0059 把所有到期節點切下來，剩下的串列只含丙。這時回呼再加入零延遲計時器，會等下一幀。若它加入的是第四階段的工作，則當幀就能執行。
3. 從第 1 秒直接跳到第 4 秒，先執行丙，再執行一次週期工作。M100510 L0083–L0097 的新期限是「本次時間 + 週期間隔」，所以排在第 5 秒。最短週期取 FP.EN3，來源為 M100504 L0045–L0052 和 FP 靜態初始化 M120480 L0044–L0053，值為定點數的千分之一。
4. M100511 L0014–L0016 在回呼之後才拿下一個節點。每幀工作若再追加每幀工作，後者有機會當幀執行。避免讓回呼無條件持續追加自己。

## 取消與到期

[FTimer](../Assets/Study/Timers/FTimer.cs) 自己保存前後節點。請在建立它的管理器上呼叫 `DestroyTimer(ref timer)`，別直接清除節點。C# 的 `ref` 讓管理器可以把呼叫端的變數設成 `null`。M100508 若遇到已失效的計時器會直接返回，請用 `FTimer.IsNull` 同時判斷空參考及失效標記。

自然到期時 M100513 只標記失效與清除回呼。主動取消才會一併設置 `m_isFree`，M100515 會檢查此旗標才進入回收流程。已排入整批執行的節點可以被前一個回呼取消，M100512 L0015–L0019 對這種單次幀節點直接跳過。不要假設所有失效節點都會進入物件池，取消後也請丟棄舊參考，避免誤用已重複分配的物件。

## 教學版如何接線

```csharp
var timers = new BattleCore.FTimerMgr();
timers.CreateOnceTimer("提示", BattleCore.FP.FromRatio(1, 2), () => log("到期"));
timers.AdvanceTo(BattleCore.FP.FromRatio(1, 4));
timers.AdvanceTo(BattleCore.FP.FromRatio(1, 2)); // 此幀印出「到期」
```

範例的 `log` 是接收字串的函式。原本由 BattleSystem 提供 BattleContext.time（欄位 101057），這裡以 `Now` 代替。新增的 `AdvanceTo` 接收單調不減的累計時間，每次主動呼叫一次 FixedUpdate。這是一般 C# 類別，需要外層驅動。不要在回呼內再次推進時間。

型別 14902–14905 和方法 M100492–M100516 保留可辨識的名稱與分支。M100508 的跳轉表依建立方法與欄位對應推定。M100514、M100515 的外部配置及回收服務改用管理器自己的 Stack，並在取用與歸還時呼叫初始化及清理方法。重複建立循環計時器會保留原項目，省略未解析的外部通知。測試中的秒數與回呼內容為教學輸入。
