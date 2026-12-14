# 一次 Update 怎麼傳到不同系統？

先從 [GameApp.Update](../Assets/Study/App/GameApp.cs) 的迴圈開始。A 和 B 都實作 [ILogicSys](../Assets/Study/App/ILogicSys.cs)，它們可以有完全不同的內部狀態。清單中存放的是介面參考，所以管理器只需要知道每個物件都有 OnUpdate。

## 讀懂這個迴圈

```csharp
int count = m_listLogicMgr.Count;
for (int i = 0; i < count; i++)
{
    m_listLogicMgr[i].OnUpdate();
}
```

對照 [GameApp 指令](../Evidence/1802_GameApp.asm) 中的 M18432。L 是這個方法內的指令編號。下表列出還原 C# 的依據。

| 指令 | 可觀察的行為 | C# 中的表達 |
|---|---|---|
| L0019–L0023 | 讀取實例偏移 0x10 的清單，再把長度保留在 w22，空清單直接離開 | 由欄位 F10822 可知是 List&lt;ILogicSys&gt; |
| L0028–L0033 | 計數從零開始，將清單、索引傳給外部方法 | 索引存取的寫法是依用法推定 |
| L0047、L0052、L0057 | 兩條查找路徑均選到介面槽 3，再做間接呼叫 | 依[方法宣告](../Evidence/declarations.tsv) M18452 得到 OnUpdate |
| L0058–L0060 | 索引加一，和先前存的長度比較，未達長度就回 L0029 | for 與 while 都寫得出同樣行為 |

這段有一個適合初學者的重點。迴圈只固定了**元素數量**，沒有複製所有元素。中途加入的新元素會留在清單裡，但本次不會走到它。若刪除元素，先前記住的長度甚至可能超出目前範圍。示範沒有提供刪除介面。

## 改一行程式觀察差別

開啟 [AppCheck.cs](../Checks/AppCheck.cs)。系統 A 的 Hook 在第一輪中註冊 B。把上述迴圈的條件改成 `i < m_listLogicMgr.Count`，再執行測試。此時 B 會提早收到一次 OnUpdate，原本的順序檢查應該失敗。將修改復原就能再次通過。若改用 foreach，在走訪 List 期間更動它，通常會在下一次 MoveNext 觸發 InvalidOperationException。

| 事件 | 原先的 count 寫法 | 每輪重新讀取 Count |
|---|---|---|
| 第一次 Update | A 更新、B 初始化 | A 更新、B 初始化、B 更新 |
| 同一畫面的 LateUpdate | A、B | A、B |
| 第二次 Update | A、B | A、B |

## 哪些地方只能推演？

- [GameLogicMain](../Assets/Study/App/GameLogicMain.cs) 的四個靜態入口，尾端都有轉往 GameApp 同名方法的指令。這些靜態方法在 Unity 不會自動收到 MonoBehaviour 訊息。此處由新寫的 [StudyConsole](../Assets/Study/Player/StudyConsole.cs) 呼叫。
- 原型別繼承 Singleton&lt;GameApp&gt;。教材用 Attach 提供實例，並將清單在建立時初始化。M18430 先以清單與傳入系統呼叫外部函式，這裡推定用 Contains 檢查重複。介面槽 0 是 OnInit，通過才增加元素。錯誤通知、暫停事件尾端呼叫，以及原本 44 處註冊呼叫的具體組裝均未還原。
- 入口與 BattleStep 之間以 [FrameExperiment](../Assets/Study/App/FrameExperiment.cs) 銜接。這使你能單獨測試不同頻率。沒有證據表明原本的所有系統以此順序一起執行。
