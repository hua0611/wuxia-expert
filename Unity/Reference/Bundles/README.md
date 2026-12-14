# Unity 資源目錄與本機階層匯入

[目錄](catalog.tsv) 把每個資源包或序列化資料檔編成一列。[分類](categories.tsv) 可找角色、場景、特效等項目的數量，[類型](types.tsv) 列出物件總數。資料以 Tab 分隔，UTF-8 編碼。三份表格只需文字編輯器即可查閱。

## 本版涵蓋範圍

本版檔頭記錄的引擎版本為 2022.3.62f2c1。盤點範圍含資源分包內的 12,114 個 Unity 資源包，以及主分包的 29 個 Unity 序列化資料單元。分成 13 段的 sharedassets0.assets 先按數字排序再合併為一個單元。程式只讀取來源檔案，不會安裝或啟動應用程式。

此次 12,143 個資料單元全部讀取成功，共列出 74 種、616,990 個序列化物件。127,595 個 GameObject 對應 55,450 個 Transform 與 72,145 個 RectTransform。目錄另列出 28,351 個 Sprite、17,025 個 Texture2D、4,007 個 AudioClip、1,173 個 Mesh 與 971 個 AnimationClip。這些數字代表掃描結果，媒體僅抽樣驗證本機轉換。

- Id 是分包內邏輯路徑的 SHA-256 前 12 個十六進位字元，供本工具選取。相同路徑在不同版本可能有不同內容。
- Source 將主分包資料與資源包區分為 base 和 bundle。Category 依檔名分組。Label 是縮短並移除部分識別字的提示，請以 Id 為主。
- Bytes 是包內檔案大小。物件數包含共用項、容器、腳本描述及其他內部物件。Status 為 ok 表示能列出物件，無法據此判斷每個物件都能成功轉換。
- 角色、戰場與場景三組共 784 個候選，其中 783 個可輸出節點，共 7,082 個 Transform 或 RectTransform。689d2131b81f 未取得階層節點。所有已輸出的父子關聯已檢查，最深為 25 層。

## 離線使用

若已有本機原始分包，可自行選取要轉換的項目。目錄本身不依賴原始分包。以下範例均在 Unity 專案根目錄操作，請將路徑換成實際位置。使用 Python 3.10 以上與 UnityPy 1.25.4，安裝套件可沿用上一層的 requirements.txt。建議先把匯出資料放在專案與版本控制目錄以外。

```sh
python -m pip install UnityPy==1.25.4
python Tools/bundles_check.py
python Tools/bundles.py scan /path/game.xapk --out /path/new-index
python Tools/bundles.py export /path/game.xapk --out /path/new-tree --id 6cc02a4714c6 --kinds hierarchy --plain-names
python Tools/bundles_check.py --export /path/new-tree
```

已有分包時，可把單一 XAPK 路徑替換成並列的 base.apk 和 init.apk 路徑。每次指定新的輸出目錄，避免覆蓋舊結果。只選取一個或多個 `--id` 或 `--category`，也可以用 `--all` 逐包處理指定類型。完整解碼的媒體可能遠大於輸入檔，宜先按分類試跑。

```sh
python Tools/bundles.py export /path/init.apk --out /path/new-layouts --category model --category battleground --category scenes --kinds hierarchy --plain-names
python Tools/bundles.py export /path/init.apk --out /path/new-media --id 518bc85b2e11 --id ee54d8ac0775 --id 11a35185bb4d --kinds texture,sprite,mesh,audio
```

在 Unity 編輯器選 **Battle Lab → Import Hierarchy**，選取輸出目錄下的 `<Id>/hierarchy.json`。工具會在當前場景新增一個根節點，可用 Undo 還原。先在 Hierarchy 選取子節點，再從 Inspector 比較本地座標、旋轉或比例。若需要保存，將新增的根節點拖曳至自訂的 Assets 子目錄，建立自己的 Prefab。

| 測試用 ID | 類別 | 可核對的結果 |
|---|---|---|
| 6cc02a4714c6 | 角色 4003 | 20 個節點 |
| dd4b99c8c1f2 | 首領 92001 | 15 個節點 |
| 7b4d2db94011 | 戰場格線 | 3 個節點 |
| 46b2cdc49126 | 場景 1040 | 170 個節點，其中 169 個為 RectTransform |
| d3f4aefeea54 | 主分包 level0 | 35 個節點 |
| 518bc85b2e11 | Texture2D、Sprite | PNG |
| ee54d8ac0775 | Mesh | OBJ |
| 11a35185bb4d | AudioClip | WAV |
| 07063a4afa41 | VideoClip | MP4 |

## 各輸出類型及限制

- **hierarchy** 輸出節點 ID、父節點、順序、啟用狀態、局部變換、矩形錨點及元件類別清單。這些節點保留結構，未建立材質、渲染器、碰撞器或原始 MonoBehaviour。缺少外部父節點時掛在新根下並標記 unresolvedParent。加上 `--plain-names` 會將不符合保守字元範圍的節點名替換為 Node。
- **texture** 與 **sprite** 各自轉為 PNG。來源為圖集或外部紋理時，獨立 Sprite 可能缺圖。匯入 Unity 時請按用途設定 Texture Type、Pivot 和 Pixels Per Unit。
- **mesh** 轉為 OBJ，保留可讀的幾何、UV、法線和三角面。未還原蒙皮、材質連結及原始建模檔。
- **audio** 在 UnityPy 可解碼時輸出 WAV、OGG 或 M4A，依平台可能需要其他解碼依賴。**video** 僅支援可取得 MP4 資料流的 VideoClip。其他二進位容器不會自動解包。
- **spine** 只處理角色、特效、迷你遊戲、UI 及場景分類中成對的 .skel 和 .atlas，並連同可對應的本地紋理頁一起輸出為 .skel.bytes、.atlas.txt 與 PNG。對應檔名會同步改寫。這些資料需另備相容的執行庫。匯入階層工具不會執行此類元件。
- 僅輸出明確選用的類型，沒有一般性二進位或腳本匯出。每個資料單元限制為 256 MiB。跨包相依、格式變更、受保護或平台專屬資源可能無法還原。
- `export.tsv` 逐列記錄成功項和錯誤類別。no-match 指所選包沒有可輸出的指定類型。程式退出碼 2 表示參數不符或有項目轉換失敗，可查看終端訊息和記錄。請先確認使用與再散布權限，再分享本機輸出。

## 直接使用專案內的階層

選 **Battle Lab → Reference Explorer → 資源**，以 ID 或分類搜尋。標記 ◆ 的項目可加入當前場景，也能批次建立搜尋結果中的階層 Prefab。批次輸出位置是 `Assets/Generated/Trees`，建立時會避開現有檔名，中途取消會保留已建立的檔案。可用同一視窗跳到相應 UI、戰場、動畫或兩個載入場景。

[階層索引](trees.tsv) 中 2,335 份資料共 67,568 個節點，包含 69 份戰場。由 `trees.jsonl.gz` 逐行讀取，每行對應一個 ID。[版面工具](../../Reports/Layouts.md) 另存 UI 和戰場的詳細版面。兩套資料以同一組來源 ID 對照。基本場景的 65 個節點保存在 [兩份場景檔](../../Assets/BattleLab/RecoveredScenes/)。

從 Unity 專案目錄執行第一行即可檢查已收錄的資料。若要從相同版本的本機安裝包重做階層，可再執行後兩行，最後一行會更新階層檔案和索引。

```sh
python Tools/pack_trees.py
python Tools/bundles.py export /path/game.xapk --out LocalRecovery/all-trees --all --kinds hierarchy --plain-names
python Tools/pack_trees.py LocalRecovery/all-trees
```
