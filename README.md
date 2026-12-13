# 武俠大明星 1.47 推關手冊

從指定的台港澳 Android XAPK 建立繁中離線手冊和 17 張 CSV。網站可從手機瀏覽器搜尋俠客與技能、比對功法、試算強化成本、查主線首領。所有分析在本機執行，無須安裝遊戲或登入帳號。

## 建立手冊

使用 Python 3.12，在專案根目錄執行以下指令。請自行準備可合法分析的 1.47 原始檔。解包時約需額外 3 GB 暫存空間。

```sh
python3 -m venv .venv
. .venv/bin/activate
python -m pip install -r requirements.txt
python extract.py /path/to/game.xapk
python build.py
```

開啟 `output/guide.html` 即可離線使用。用瀏覽器開啟並允許 JavaScript。手機若只顯示預覽，請先下載，再用瀏覽器開啟。解壓 `output/tables.zip` 可用試算表篩選原始數值。儲存庫僅包含工具、欄位定義與手冊範本。請勿將 XAPK、導出檔或本機快取提交至 Git。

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
- REA 無法可靠將這版中繼資料與原生方法位址配對。未確認完整傷害公式、暴擊點數換算或伺服器熱更新。試算僅限技能敘述明示的條件。內部技能參數保留原值，未宣稱通用倍率。

## 測試

安裝 Playwright Python 套件及 Chromium 後，在建置完成的目錄執行 `python verify.py`，會驗證 ZIP 完整性與 375、1200 像素寬的查詢及試算功能。
