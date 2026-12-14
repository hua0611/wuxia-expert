# 推關手冊

在手機或電腦上查詢俠客、技能與主線關卡，比對功法，試算強化成本。

## Unity C# 程式閱讀室

[開啟教學專案](UnityCSharpStudy-1.47/) · [C# 程式碼](UnityCSharpStudy-1.47/Assets/Study/) · [方法對照表](UnityCSharpStudy-1.47/Evidence/map.tsv) · [測試](UnityCSharpStudy-1.47/Checks/)

依 1.47 的編譯結果推演 17 個型別、117 個方法，附繁體中文註解與逐幀實驗。用 Unity Hub 加入獨立的 `UnityCSharpStudy-1.47/` 資料夾，或到 [Read.html](UnityCSharpStudy-1.47/Read.html) 選擇 **Download raw file**，下載後用瀏覽器閱讀。

## 1.47 客戶端流程與離線實驗

[從免傷怪的 90 幀紀錄開始](Unity/Reference/Client/) · [波次](Unity/Reference/Client/Waves/) · [AI](Unity/Reference/Client/AI/) · [技能與狀態](Unity/Reference/Client/Effects/) · [養成與抽卡](Unity/Reference/Client/Progression/) · [通訊型別](Unity/Reference/Client/Contracts/) · [本機資料庫](Unity/Reference/Client/Store/)

可在 Unity 的「關卡流程」重播 574 關的出怪與補怪，並用測試擊殺事件推進至本機結算。原版的連線登入、伺服器結算及正式資料庫未取得。[驗證紀錄](Unity/Reference/Client/Verification/) 附有已執行的檢查與條件。

## Unity 戰鬥研究室

[開啟專案與操作說明](Unity/) · [逐幀計算程式](Unity/Assets/BattleLab/Core/) · [程式索引](Unity/Reference/Metadata/) · [階層與資源](Unity/Reference/Bundles/) · [動畫](Unity/Reports/Layouts.md)

保留整份儲存庫，用 Unity Hub 加入 `Unity/`，選 2022.3.62f2。編譯完成後從 **Battle Lab → Start Here** 開啟研究場景，按 Play 比較不同攻速與蓄力設定下的出手幀。這個專案包含可試算的戰鬥分支、關卡與 AI 查詢工具，以及可編輯的場景骨架。完整客戶端和伺服器邏輯尚未還原。

## 查詢資料

- [17 張數值表](data/1.47/)共 165,743 筆記錄，涵蓋俠客、技能、功法、裝備、主線敵人與出怪波次。
- [戰鬥資料與精英怪範例](data/1.47/combat/) · [彈道](data/1.47/combat/bullets.csv) · [技能時間軸](data/1.47/combat/timeline.csv) · [Buff](data/1.47/combat/buffs.csv) · [AI 行為樹](data/1.47/combat/ai-trees.jsonl) · [UI 版面索引](data/1.47/combat/ui-index.csv)
- [暴擊、護甲、減傷、持續傷害與幀率](battle/formulas.md) · [計算範例](battle/) · [C# 試算程式](battle/CombatMath.cs)

## 離線使用

表格可直接下載。若已有完整的本機資料快取，在專案根目錄執行 `python build.py`，即可用瀏覽器開啟 `output/guide.html`。手機若只顯示預覽，請先下載再以瀏覽器開啟。解壓 `output/tables.zip` 後可用試算表篩選數值。

## 範圍與限制

- 59 位俠客、177 筆技能、8 套內建陣容。升星表只展示有解鎖說明的項目。星等與局內功力分開。100 個功法名稱對應 417 筆設定，排除測試 ID 101。
- 480 件裝備、1,392 筆附加屬性、部位強化、淬鍊、大師及等級消耗。升級試算以起始列至目標前一列加總。權重、成功率欄與實際結算須分別解讀。
- 主線採章節 ID 1001 至 1180，574 關、5,598 個怪物 ID、105,177 筆出怪記錄。圖鑑以模型 ID 對照，類型 2 當作首領候選。章節減免表僅涵蓋前 115 章，是否啟用未驗證。第 161 章起可另查關卡增傷與減傷欄。
- 手冊中的試算限於技能敘述明示的條件。戰鬥公式尚未逐筆核對實戰結果，技能參數須配合個別效果解讀。

## 測試

在專案根目錄執行 `python -m research.verify` 可檢查表格、索引和行為樹。計算案例見[戰鬥測試](battle/#測試)。

若要測試離線手冊，請先安裝 Playwright Python 套件及 Chromium，再於建置完成後執行 `python verify.py`。測試會檢查 ZIP 完整性、手機和桌面版的查詢與試算功能。

第三方程式的授權與聲明保留在各自的目錄中。
