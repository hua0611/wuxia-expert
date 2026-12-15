# 波次分包完整性核對

**現有三個檔案已涵蓋這個分包的全部 16,722 個 TextAsset。** 本次讀取原始 `fp_levelwaveconfig.ab`，從舊庫的 450,894 列記錄重建每份資料，連表頭共 58,948,740 位元組，逐一與相同編號的原始內容比對，沒有缺表、漏列或位元組差異。本目錄只新增查詢索引與核對工具。

|舊庫位置|表數|記錄數|每列位元組|與關卡表同編號|
|---|---:|---:|---:|---:|
|`Unity/Assets/BattleLab/Resources/ClientMain.bytes`|574|105,177|130|574|
|`Unity/Reference/Client/Waves/extra.tsv.gz`|16,134|345,237|130|5,964|
|`Unity/Reference/Client/Waves/inferred.tsv.gz`|14|480|126|0|

## 查詢方式

解壓 [TextAssets.tsv.gz](TextAssets.tsv.gz) 後，按 `LevelID` 查找。資源名稱由 `LevelWaveConfig` 加編號組成。`Archive` 分別用 main、extra、inferred 指向上表三檔。三檔皆以 gzip 壓縮。以 100101 為例，查到 main、起始行 2、共 63 列。解壓後的第 1 行是表頭，因此要讀第 2 至 64 行。`AssetBytes` 含該資源的 20 位元組表頭，`SHA256` 也涵蓋表頭。

交叉核對 [關卡表](../Modes/Levels.tsv) 中的 6,617 筆 `LevelID`，6,538 筆直接對上波次表。[NoDirect.tsv](NoDirect.tsv) 列出其餘 79 筆，其中 68 筆的 `LevelGroupID` 恰好也有同號波次表，標為 `GroupIDExists = 1`。編號相同不足以證明執行時會改讀該組。反向比對則有 10,184 份波次表在關卡表中沒有同號記錄，索引中保留空白的章節、類別與群組欄。兩邊都保留原始編號。

## 如何驗證

從本目錄執行 `python3 extract.py` 即可離線檢查。僅有本目錄時會驗證 [兩份 TSV 解壓後的雜湊](hashes.tsv)、表數、記錄數、長度及行號連續性。若相鄰有 Modes 目錄，另核對關卡的直接對應。在完整研究庫中，腳本還會對照舊索引並重新編碼三檔所有記錄，逐份核對 SHA-256。以上步驟只需 Python 標準函式庫。

有相符分包與 UnityPy 時，在完整研究庫執行 `python3 extract.py --init-apk /path/to/init.apk`，會另讀原始 TextAsset 並逐位元組比較。加上 `--write` 可重新產生本目錄的索引及檢查碼。舊庫的檔案維持不變。

- 分包路徑為 `assets/ab/assets_resources_config_resbin_fp_levelwaveconfig.ab`，SHA-256 為 `4c50794b08c906313bff276b5cce0b49ded69cc6c5fa683b6a7ce90ad3891df3`。
- 每份原始資料開頭是 5 個大端序 32 位元整數，依序為 11759、總長度、1、記錄數、9999。長版依舊庫 30 欄寫回。短版略去舊表中留白的 `ShowWaveID` 欄，寫回其餘 29 欄。
- 比對結果證實內容能完整重建。短版的 14 份表、480 列仍沿用舊庫的推定欄位解讀，未證實少掉的欄位一定是 `ShowWaveID`。這項檢查也無法確認每份表是否仍由遊戲採用。
