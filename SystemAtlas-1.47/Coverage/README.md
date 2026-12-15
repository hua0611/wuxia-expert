# 如何讀這份盤點

[統計檔](summary.json)記錄對照提交與數量。[差異清單](table-gaps.tsv)每列是一種原始內容，含所有同雜湊的資源名稱、記錄數、讀法、型別及輸出路徑。CurrentTopics 只比對本次各專題 sources.tsv 記錄的來源雜湊，空白時仍可查通用表。Outputs 路徑以 [Tables](../Tables) 為起點。

## 從識別碼追到程式

| 入口 | 讀法 |
|---|---|
| [功能](functions.tsv) | PriorNamed 只看前版 DailyActivity 的首頁表是否已有名稱。PriorWayKey 檢查直接掛在該功能的途徑有沒有使用上次 8 個鍵之一。兩欄都不能判定整個玩法是否已還原 |
| [活動](activities.tsv) | 402 個列舉成員含 MAX 等邊界值，246 個值在所選活動查詢方法前有常數線索 |
| [參數](params.tsv) | 324 筆，308 筆在 ResDef.FuncIdDef 找到同值名稱。GAT 與基礎版資料相同，另列戰鬥版有號定點整數及除以 2 的 32 次方的結果。EqualAsNumber 比較輸出的浮點字串轉成數值後是否完全相等，微小差異可能來自精度 |
| [紅點](red.tsv)與[列舉](enums.tsv) | 紅點 568 個名稱。列舉表只收所查範圍內底層為 int 且有預設值的遊戲成員，保留型別和欄位編號 |
| [介面](ui.tsv) | 從原庫 Layouts 的 ui 類別取 1,501 個可列出的項目，1,358 個與方法索引中的類別短名稱完全相同。LayoutIndex 沿用原庫從 0 開始的索引。名稱相符無法證明實際綁定 |
| [型別使用](type-uses.tsv) | 在有完整指令的方法簽名中查找設定型別的完整名稱，共 577 個型別、2,362 對型別與方法。包含參數、回傳值及泛型，型別出現無法證明已讀取某筆設定 |

[常數所在位置](../Logic/literals.tsv)列出方法內的引數指令和直接呼叫。檢查 M18490、M18491 的功能、M2701 的活動、M11996、M11997 的跳轉、M5216、M5217 的參數與 M19515 的紅點。只向前找最多 9 條指令內寫入 w1 或 x1 的正整數 mov，遇分支即停止。LiteralSites 是候選位置數，MethodIDs 是去重的方法號。這項搜尋可能誤配，也會漏掉變數、間接呼叫與跨區塊傳值。請回查 M 與 L 標號，並優先看各專題逐段核對的結論。

## 設定表的判讀程度

[來源目錄](../Tables/catalog.tsv)保留 base 663 份、gat 557 份、fp 106 份。合計 1,783,228 列含重複版本，按來源雜湊去重為 1,074,986 列。這項統計只計單表資源，另兩個多檔容器見 [Composites](../Composites/README.md) 與 [Waves](../Waves/README.md)。範圍限這版安裝包的 config_resbin 分包，外部下載、平台、圖像、音訊和影片資源未列入。

| Reading | 資源數 | 判讀依據 |
|---|---:|---|
| declared | 1,061 | 同名型別、欄位順序和陣列長度能讀滿所有列且正好到檔尾。這驗證版面，欄位用途仍需查呼叫端 |
| prefix | 13 | 只採同名宣告的一段前綴可讀滿，未採欄位留待核對 |
| counterpart | 24 | 參照戰鬥同名型別，將定點欄換成浮點欄後寬度吻合，名稱屬候選 |
| runs | 73 | 以字串邊界分段，保留各段數值位置 |
| stride | 142 | 只確認固定記錄寬度 |
| empty | 13 | 表頭記錄數為 0，不據此判定玩法停用 |

Run 欄按大端序切成無號 32 位與尾端位元組，可能橫跨實際欄位。缺乏語意時不可直接拿來推算機率、價格或傷害。[欄位目錄](../Tables/columns.tsv)按 Schema 查，Ordinal 從 1 開始。[陣列長度](../Tables/arrays.tsv)來自建構方法的候選長度，並依讀取結果驗證。表中 Row 從 1 開始。文字僅選取短名稱和部分任務說明，過濾後可能為空。全字串表僅列位元組長度。儲存時依原始 SHA-256、Schema 和讀法三項共用，因而產生 972 個輸出檔。較大者以 gzip 壓縮。

PriorReferences 查 Unity 既有養成表、根目錄 extract.py 指定表、data 的戰鬥表、前兩個研究包明列的來源及選定投影。計算 [802 組差異](table-gaps.tsv)時，同雜湊任一名稱有記錄即視為有對照。個別資料有機會在其他整理文件、部分列或提及該表的舊研究中出現。

## 方法與範圍

[方法索引](../Logic/methods.tsv)的 StartLine 是對應 gzip 解壓後從 1 起算的標題行，下一行是 L0000。M 是本版方法編號，L 是方法內從 0 起算的指令編號。ext 只在該方法內有效，不能跨方法連結。[主題方法](../Logic/focus-methods.tsv)共 865 個，有 848 個指令範圍、17 個僅列介面。[主題分支](../Logic/focus.tsv)可對應各專題所標的程式位置。

[型別統計](../Logic/types.tsv)涵蓋 GameLogic、BattleCore、DodFixMinLib、Assembly-CSharp 內的 C4Game、MiniGame_ 與 Framework_GZXH，以及 GameBase 中選用的介面輔助類型。共 65,915 個候選方法，剔除 964 個平台、驗證等範圍外項目。64,951 筆索引中有 62,052 個可完整解碼的指令範圍、2,122 個缺少可靠邊界、777 個僅列介面。指令按方法編號計數，泛型共用與編譯器產生的方法可能重複。方法的完整解碼不代表還原了完整行為。

PriorBody 比對前版 Unity/Reference/Metadata/methods.tsv 有 AsmFile 的方法、UnityCSharpStudy 的 Evidence/map.tsv，以及前兩個專題包的 Evidence/methods.tsv。Additional 只統計本次有完整指令且舊四份索引未列出的方法號。局部節錄未另計。[直接分支](../Logic/calls.tsv.gz)只含可唯一解析的 b 或 bl，虛擬呼叫、委派、原生函式與網路回覆順序皆須另外驗證。

## 重建

完整研究庫中需有同版私人輸入及 REA 快取，含 meta.dat、inventory.json、arm64.apk。重建時使用 UnityPy 1.25.4、Capstone 5.0.7。從 SystemAtlas-1.47 目錄執行。使用乾淨的暫存目錄，先保留交付版以供對照。專題表重讀方式見各目錄說明。

```sh
python3 Tools/tables.py --init /path/to/init.apk --raw /tmp/atlas147/raw --cache /path/to/rea-cache --out Tables
python3 Tools/logic.py --cache /path/to/rea-cache --out Logic
python3 Tools/coverage.py --cache /path/to/rea-cache
python3 Tools/reader.py Reader.html
python3 Tools/check.py
```

check.py 會核對交付檔案的 SHA-256、表頭和列數、共用輸出、方法位置、直接分支、主題清單及各專題檢查。重新壓縮時若工具版本不同，先核對解壓內容再判定差異。
