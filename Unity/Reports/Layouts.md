# 介面層級與動畫數值

用 Unity 2022.3 開啟專案，選 **Battle Lab → Layout and Animation**。工具讀取專案內的 `Reference/Layouts/`，不必另外安裝 Python 或取得分包。

## 查看介面與戰場

1. 在「介面」輸入 `battleautoselectskillui`，或在「戰場」搜尋 `battlegridmask`。可依根節點名稱、檔名或 `Reference/Bundles/catalog.tsv` 的 12 碼來源 ID 搜尋。
2. 從節點選單查看路徑、物件 ID、位置、縮放、錨點與尺寸。標示「字」和「時間」的節點另有字級、間距或速度等資料。
3. 按「產生這筆 Prefab」，雙擊輸出檔後選取子節點，用 Rect 工具查看尺寸。也可批次產生符合搜尋的所有項目。中途取消會保留已產生的項目。
4. 檔案寫入 `Assets/Generated/Layouts`，重複輸出會使用新檔名。每份 Prefab 旁會產生同一組節點的 JSON。JSON 中的 `parent` 是本列陣列中的零起始索引，根節點為 −1。原始物件 ID 以字串儲存，避免精度損失。

| 內容 | 核對結果 |
|---|---:|
| UI 階層 | 1,507 |
| 戰場階層 | 69 |
| RectTransform | 59,892 |
| 一般 Transform | 476 |
| 初始停用節點 | 8,460 |
| 含字體參數節點 | 12,595 |
| 含時間參數節點 | 4,899 |

共 60,368 個節點。舊 UI 資料只列 RectTransform，本次從原分包補上 70 個一般 Transform，包括先前 35 個無法直接連回父項的節點所需的階層。依原始子項次序建立節點，保留啟用狀態、圖層數字、旋轉、比例與位置。RectTransform 以錨點和 anchoredPosition 還原，最終顯示位置會受外層尺寸影響。

此工具只建立布局骨架。字體與時間欄位保留在節點檢視和 JSON。原圖、字型檔、互動元件、事件回呼、版面自動調整與執行時生成內容不在這些 Prefab 裡。空白畫面時請在 Hierarchy 中選取節點看幾何資料。

## 查看動畫

「動畫」可搜尋 `duizhang_02` 查看具名 Transform 軌，或搜尋 `babutianzhong` 查看串流數值。選取軌道後可逐筆查看時間和值。曲線預覽採線性連接。符合條件的片段可按「產生 Transform 曲線 .anim」，其餘可輸出 JSON。

- 逐一核對分包目錄中含 AnimationClip 的 387 個來源檔，共 971 筆片段，包含舊版 582 筆動畫索引。保存 28 個事件時間，沒有掛載事件函式。
- 共 64,587 個數值。6,146 條串流軌保留有限時間點的值，3,419 條常數軌保留常數，553 條具名純量軌保留分量與時間。串流與常數軌編號只在各自儲存區內有意義。
- 51 筆片段共含 247 條可輸出的具名 Transform 軌。匯出範圍只包括原始路徑已知的位置、旋轉與縮放。有 3 條軌道的路徑以斜線開頭，僅保留在 JSON。無法定名的壓縮軌道不猜綁定節點。9 筆片段只有時間等資訊，沒有可讀取的數值軌。
- 尚未還原模型骨架、 Animator Controller、原始曲線切線、貼圖與完整特效。時間軸的密集幀計數不表示每幀都有可綁定的數值。

## 驗證與重新產生

從儲存庫根目錄執行標準函式庫檢查。程式會比對原有 UI、戰場及動畫表與各分包的 AnimationClip 數量，檢查上下層對應、陣列維度、時間次序和欄位數值。

```sh
python3 Unity/Tools/layout_check.py
```

另備 Unity Editor 煙霧測試。使用 Unity 的 `-executeMethod BattleStudy.EditorTools.LayoutBrowser.VerifyInEditor`，會在臨時預覽場景建立一筆 UI、一筆戰場並檢查一份具名動畫。完成後會移除臨時物件。

若要從匹配的本機 1.47 資源分包再整理數值，需有原資料表、分包目錄 `Reference/Bundles/catalog.tsv` 和 UnityPy。以下指令會更新三份索引資料。

```sh
python3 Unity/Tools/layout_export.py /path/to/init.apk
python3 Unity/Tools/layout_check.py
```
