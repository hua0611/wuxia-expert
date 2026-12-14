# 基礎場景版面

在 Unity 編輯器的 Project 視窗開啟 `Assets/BattleLab/RecoveredScenes/` 內的任一場景，展開 Hierarchy 中的 `UIRoot`。切換到 Scene 視窗的 2D 模式，選一個具有 RectTransform 的節點，按 F 置中。可在 Inspector 比較錨點、支點、相對位置、大小、縮放、旋轉、圖層與顯示順序。

| 場景 | 物件 | RectTransform | Transform | Canvas | CanvasRenderer | Camera |
|---|---:|---:|---:|---:|---:|---:|
| BaseLayout0 | 35 | 32 | 3 | 2 | 22 | 1 |
| BaseLayout1 | 30 | 27 | 3 | 2 | 19 | 1 |

兩個場景保留載入與確認介面的實際節點結構。物件名稱只使用通用介面標籤。沒有加入原本的 90 個 MonoBehaviour、圖片、字型、文字、按鈕事件或初始化程式。Game 視窗可能只顯示空白背景。請以 Scene 與 Inspector 研究版面。這些場景沒有取代戰鬥研究的啟動場景。

[PlayerLayout.json](PlayerLayout.json) 提供選取的玩家設定與節點對照。場景內的本地 fileID 為原始數字 ID 加 100000，父節點 0 表示根。BuildSettings 僅驗證原始場景數和檔名格式，未輸出其路徑。UI 載入場景以外動態建立或另外載入的場景不計入此數量。

Unity 的 Fixed Timestep 約為 0.02 秒。這是引擎固定更新設定，戰鬥邏輯的 15 或 30 Hz 另由戰鬥上下文決定。PlayerLayout 只記錄選定的設定供查閱，匯出工具不會修改 ProjectSettings。

## 重新建立

僅在需要從相同版本的 base APK 重新匯出這兩個檔案時使用。已安裝 UnityPy 的 Python 環境可從 Unity 專案根目錄執行下列命令。執行後將覆寫上述場景與 JSON。

```sh
python Tools/scene_export.py base.apk
```

匯出時會檢查雙向父子關係、元件所屬物件、節點可達性及場景內引用。原始分包需另行提供。
