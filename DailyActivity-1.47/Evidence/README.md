# 從方法編號找到指令

[methods.tsv](methods.tsv) 依 1.47 的 MethodID 排列，列出型別、簽名、檔案、起始行及指令數。[scope.tsv](scope.tsv) 記錄選取範圍。以下可從任務編號一路查到顯示分支。

| 問題 | 核對點 |
|---|---|
| 日任通知如何傳入？ | [M8837](asm/T910.asm#L1) 的 L0062 直接呼叫 [M8790](asm/T909.asm#L231)，後者更新清單，再檢查 [M8796](asm/T909.asm#L745) |
| 每日寶箱和週任進度從哪裡來？ | [M8838](asm/T910.asm#L71) 轉 [M8793](asm/T909.asm#L575)。[M8859](asm/T910.asm#L521) 轉 [M8825](asm/T909.asm#L866) 後檢查 [M8828](asm/T909.asm#L1123) |
| 何時會走領取分支？ | [M42591](asm/T4889.asm#L1) 比較當前活躍及領取標誌。每日與每週分別走 [M8840](asm/T910.asm#L141) 和 [M8862](asm/T910.asm#L780)。[M8841](asm/T910.asm#L210) 成功後的顯示呼叫為介面派發推定 |
| 週倒數如何讀伺服器時間？ | [M42608](asm/T4893.asm#L62) 配合 [M2632](asm/T345.asm#L268) 的星期索引、[M2624](asm/T345.asm#L153) 的偏移及 [M2622](asm/T345.asm#L77) 的整秒計時 |
| 兩種七日簽到何時有紅點？ | [一般 M10664](asm/T1025.asm#L479) 和[新手 M10665](asm/T1025.asm#L575) 有不同開放條件與清單 |
| 活動何時開放？ | [開放 M2701](asm/T357.asm#L377)、[按類型倒數 M2711](asm/T357.asm#L1002)、[按 ID 倒數 M2712](asm/T357.asm#L1033)、[預告 M2715](asm/T357.asm#L1133)、[任務組 M2727](asm/T357.asm#L1676) |
| 主城如何更新任務入口？ | [綁定 M35757](asm/T4018.asm#L974)、[按鈕 M35804](asm/T4018.asm#L2384)、[刷新 M35823](asm/T4018.asm#L2612) 和 [M19519、M5595 節錄](../Home/relations.asm) |

StartLine 從 1 起算，指向每個方法的標題。指令 L0000 是下一行。例如 M8790 的 L0039 位於 231 + 1 + 39 = [第 271 行](asm/T909.asm#L271)。ext 標籤只在當前方法內有效。相同數字在其他方法可代表不同目標。

- [calls.tsv](calls.tsv) 有 821 筆可辨識的直接 b 或 bl，HasBody 為 1 代表目標方法也收在這裡。[outside-callers.tsv](outside-callers.tsv) 另記錄 9 個從選取範圍外呼叫指定方法的位置。這兩張表未涵蓋所有泛型、回呼、介面或反射派發。
- [messages.tsv](messages.tsv) 記錄 83 個型別的 278 個欄位。OffsetHex 是客戶端物件內偏移。不能據此推定傳輸時的欄位順序。[slots.tsv](slots.tsv) 是顯示獎勵、刷新日任與週任的三個候選介面槽。
- [prompts.tsv](prompts.tsv) 從文字表選取 28 筆提示。2758 至 2762 包含未配置、未達標和已領取等狀態。10024 提及連續登入，缺少對應呼叫時不能將其套用到特定簽到頁。文字編號也不能直接視為正式服務的回傳碼。

## 容易混淆的兩套每日任務

一般每日活躍清單使用型別 7926 與 7925。另有回歸活動專用的 [M13160](asm/T1191.asm#L141) 轉至 [M13112](asm/T1190.asm#L734)。後者在 L0032–L0034 將類型和 0x127 比較，也就是[列舉 295](../Activity/activity-types.tsv#L293)。[M13105](asm/T1190.asm#L92) 與 [M13108](asm/T1190.asm#L449) 也做了相同比較。型別 9444 的 AwardCfg 宣告連到 9443，再到 9442 的 Score 和 BootyList。此處只確認宣告關係，沒有將 OriginalVIP 或 Score 當成一般每日寶箱的篩選條件。

[用途未確認的獎勵](unassigned-rewards.tsv) 來自 BootyConfig 的 31101–31122、31201–31222、31301–31322、31401–31422、31501–31522，合計 110 個編號、237 行物品。編號和數量提供後續查找線索。尚無指向每日門檻、玩家等級或當期活動的獨立對照，已排除於模擬入帳之外。

## 重新產生

在 DailyActivity-1.47 內執行。無來源參數時兩支工具只校驗已交付檔。從來源重新產生時需要同版研究庫中的 Unity/Tools、Unity/Reference、相符的 REA 快取和資源分包。本次採用 Capstone 5.0.7 與 UnityPy 1.25.4。第一行使用上層專案的雜湊檢查驗證中繼資料及 ARM64 映像。第二行重新讀取資源，亦可將來源參數改為 `--bins /path/to/bins`。

```sh
python3 Tools/trace.py --cache /path/to/rea-cache --out /tmp/activity-evidence
python3 Tools/supplement.py --init-apk /path/to/init.apk --out /tmp/activity-evidence
```

跨版本的方法編號及版面可能不同。若要逐項對照，請保留本目錄的 scope.tsv 和 Clock/Calls.tsv，並將重讀結果輸出到另一目錄。
