# 武俠大明星 1.47 推關手冊

從指定的台港澳 Android XAPK 建立繁中離線手冊和 17 張 CSV。網站可從手機瀏覽器搜尋俠客與技能、比對功法、試算強化成本、查主線首領。所有分析在本機執行，無須安裝遊戲或登入帳號。

## 直接查看 1.47 版資料

- [戰鬥資料與兩隻精英怪的追查範例](data/1.47/combat/) · [彈道](data/1.47/combat/bullets.csv) · [技能時間軸](data/1.47/combat/timeline.csv) · [Buff](data/1.47/combat/buffs.csv) · [AI 行為樹](data/1.47/combat/ai-trees.jsonl) · [UI 版面索引](data/1.47/combat/ui-index.csv)
- [暴擊、護甲、減傷、持續傷害與幀率](battle/formulas.md) · [重跑擴充資料匯出](data/1.47/combat/#重跑)

- [17 張遊戲數值表](data/1.47/) 共 165,743 筆記錄，包含俠客、技能、功法、裝備、主線敵人和出怪波次。
- [BattleCore 戰鬥程式與算式說明](battle/) · [方法索引](battle/methods.tsv) · [傷害計算反組譯](battle/arm64/14802_SkillDamageHelper.asm) · [部分算式的 C# 重建](battle/CombatMath.cs)

## REA 原始碼與本專案的分析程式

- [REA 7.0.0 完整原始碼](vendor/rea/) · [核心程式](vendor/rea/src/) · [繁體中文說明](vendor/rea/docs/readme/README_zh-TW.md)
- [本專案的 REA 分析程式](analyze_rea.py) · [欄位核對](check_rea.py) · [Unity 資源讀取](extract.py) · [資料解碼](read_tables.py) · [手冊產生器](build.py)

`vendor/rea` 收錄 [morluto/rea 的 rea-agents-7.0.0 標籤](https://github.com/morluto/rea/tree/fc6867c5145d81031fe7637a56b75e4b720f20c9) 所指向的完整檔案樹。REA 由 morluto 開發，保留其 [MIT 授權](vendor/rea/LICENSE) 和 [第三方聲明](vendor/rea/THIRD_PARTY_NOTICES.md)。目錄樹識別碼為 `7cd67f4a20ec30b7f742be7cb9396899e68d88dd`。第三方程式沿用上游指定的五個 Git 子模組版本。若需要這些相依專案的內容，請在儲存庫根目錄執行下列指令。

```sh
git submodule update --init --recursive
git rev-parse HEAD:vendor/rea
```

## 建立手冊

使用 Python 3.12，在專案根目錄執行以下指令。請自行準備可合法分析的 1.47 原始檔。解包時約需額外 3 GB 暫存空間。

```sh
python3 -m venv .venv
. .venv/bin/activate
python -m pip install -r requirements.txt
python extract.py /path/to/game.xapk
python build.py
```

開啟 `output/guide.html` 即可離線使用。用瀏覽器開啟並允許 JavaScript。手機若只顯示預覽，請先下載，再用瀏覽器開啟。解壓 `output/tables.zip` 可用試算表篩選原始數值。公開資料限於已整理的數值表、程式清單與工具。請勿將 XAPK、遊戲原生檔或本機快取提交至 Git。

## 重跑 REA 分析

先依上節安裝 Python 相依套件。使用 Node.js 24.22.3 和 npm 安裝與原始碼相符的 REA 7.0.0 發行版至本機快取。以下指令不會修改代理程式的 MCP 設定。

```sh
npm install --prefix .cache/cli --ignore-scripts --no-audit --no-fund rea-agents@7.0.0
python analyze_rea.py /path/to/game.xapk --rea .cache/cli/node_modules/.bin/rea
```

程式會核對指定 XAPK 的 SHA-256，讀取 APK 簽章資訊與 IL2CPP 中繼資料，再以該版本 ARM64 資料中的型別描述核對 34 組結構。簽章資訊只列出宣告內容，不保證來源真實。報告存於本機 `.cache/rea/`，不會加入 Git。

若也要解析 Android Manifest，請準備 Java 21 和 [jadx-headless-mcp 0.8.0 的 all.jar](https://github.com/1013503897/jadx-headless-mcp/releases/tag/v0.8.0)，在上述 Python 指令後加上 `--jadx /path/to/jadx-headless-mcp-0.8.0-all.jar`。程式會在使用前核對 JAR 的 SHA-256。

## 資料核對

- 版本限定為 com.wxdmxtw.android 1.47，組建 47。SHA-256 為 `4cbd071c2d55880a950a036276f1fc64ad14879f116da1e7564e1c0286cca5d2`。其他版本可能改變陣列長度或欄位順序。
- 用 REA 7.0.0 的 IL2CPP 中繼資料盤點欄位名稱、順序，再用 UnityPy 讀取 init_pack.apk 內的 TextAsset。可執行下列非必要的獨立核對，需 Node.js 24.22.3 或相容版本、unzip 及 npm。已驗證 34 組欄位名稱及順序。
- 型別、固定陣列長度與 FP 的 32 位小數解讀由本版資料推定。逐表驗證大小與讀取終點。另核對主線每章關數、波次中的關卡與怪物 ID，以及前後兩套表的模型 ID。這些檢查無法證明所有欄位的遊戲語義。

```sh
mkdir -p .cache
unzip -p /path/to/game.xapk com.wxdmxtw.android.apk > .cache/base.apk
unzip -p .cache/base.apk assets/bin/Data/Managed/Metadata/global-metadata.dat > .cache/meta.dat
npx --yes rea-agents@7.0.0 inspect-il2cpp-metadata "$PWD/.cache/meta.dat" --detail complete --json > .cache/rea.json
python check_rea.py .cache/rea.json
```

## 範圍與限制

- 59 位俠客、177 筆技能、8 套內建陣容。升星表只展示有解鎖說明的項目。星等與局內功力分開。100 個功法名稱對應 417 筆設定，排除測試 ID 101。
- 480 件裝備、1,392 筆附加屬性、部位強化、淬鍊、大師及等級消耗。升級試算以起始列至目標前一列加總。權重、成功率欄與實際結算須分別解讀。
- 主線採章節 ID 1001 至 1180，574 關、5,598 個怪物 ID、105,177 筆出怪記錄。圖鑑以模型 ID 對照，類型 2 當作首領候選。章節減免表僅涵蓋前 115 章，是否啟用未驗證。第 161 章起可另查關卡增傷與減傷欄。
- REA 內建配對未成功，另以原生模組表及函式展開資訊核對到 5,210 個戰鬥方法。已重建暴擊點數換算和武器傷害主路徑，仍未驗證實戰跳字或伺服器熱更新。手冊網頁的試算僅限技能敘述明示的條件。內部技能參數保留原值，未宣稱通用倍率。

## 測試

安裝 Playwright Python 套件及 Chromium 後，在建置完成的目錄執行 `python verify.py`，會驗證 ZIP 完整性與 375、1200 像素寬的查詢及試算功能。
