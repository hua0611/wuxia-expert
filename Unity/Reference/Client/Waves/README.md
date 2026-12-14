# 波次與補怪

從 1.47 資源分包的 LevelWaveConfig 讀出 16,722 組表，共 450,894 筆記錄。每筆有 30 欄，保存原始整數。先在 [關卡索引](levels.tsv) 查 LevelID，再依 Archive 選檔。FirstDataLine 是解壓後第一筆所在的行號，表頭算第 1 行。Rows 是這組的筆數。

| Archive | 檔案 | 表數 | 筆數 | 解讀 |
|---|---|---:|---:|---|
| main | [ClientMain.bytes](../../../Assets/BattleLab/Resources/ClientMain.bytes) | 574 | 105,177 | 130 位元組。Unity 使用這份主線資料 |
| extra | [extra.tsv.gz](extra.tsv.gz) | 16,134 | 345,237 | 同一版面，未接入主線執行器 |
| inferred | [inferred.tsv.gz](inferred.tsv.gz) | 14 | 480 | 126 位元組。暫按缺少 ShowWaveID 讀取，保留空欄，未接入執行器 |

三份檔案都是 gzip 壓縮的 TSV。[檢查碼](checksums.json) 中的 main.tsv.gz 對應 ClientMain.bytes。短格式中，479 筆非零關卡的波次序號及出生區域吻合，另有一筆關卡 0。短格式只有兩筆怪物編號能對上目前的怪物表，欄位解讀仍屬推定。

## 跟著第 1 關觀察

從儲存庫根目錄執行下列範例可列出第一關的觸發時間和數量。尾碼 Q 代表 Q32.32，時間除以 4,294,967,296 得到秒。WaveID 是波次鍵，顯示用的 ShowWaveID 另列。MonsterNum 為零的記錄也保留。

```python
import csv, gzip
with gzip.open("Unity/Assets/BattleLab/Resources/ClientMain.bytes", "rt", encoding="utf8") as f:
    for row in csv.DictReader(f, delimiter="\t"):
        if row["LevelID"] != "100101":
            break
        print(row["WaveID"], int(row["TriggerTimeQ"]) / (1 << 32), row["MonsterNum"])
```

[ClientLoop.cs](../../../Assets/BattleLab/Core/ClientLoop.cs) 使用 [呼叫位置](../Flow/calls.tsv) 和 [數值參數](../Flow/parameters.tsv) 重寫部分邏輯。查方法 102046、102088、102102 至 102105 可跟進每一步。

- 每幀最多開一筆。第一批可立即出現，後續依 SpawnTimeQ 累積，達標歸零。單批上限 100，補怪另考慮在場數門檻 200。
- EndType 為 1 時依存活時間等條件收尾。為 2 時暫停波次時鐘，等該波死亡數達標。前一波的其他敵人和清場移除均不算本波擊殺。EndWin 使本機流程進入待結算狀態。
- 在 30 Hz 推演關卡 100101，第 30、60 幀生成。測試移除兩名敵人後，第 90 幀補兩名。測試另在第 63 波等待 120 幀，確認未收到擊殺前不會自行結算。
- 關卡 100102 第 68 波是中途首領。擊殺數達標的更新中，[102066 的 L0065](../../../../battle/arm64/15151_LevelWave.asm#L216) 標記結束。下一次更新，[102046 的 L0044 至 L0046](../../../../battle/arm64/15150_LevelMonsterMgr.asm#L1765) 先判斷是否暫停時鐘，之後才在 L0190 至 L0199 釋放。再下一次更新才恢復計時。
- 清場以 0.7 秒延遲及一組待移除清單近似。只計數量，沒有建立每隻怪物的物理實體。出生座標、傷害、掉落、獎勵與勝負驗證沒有在此自動執行。

## 驗證與重新讀取

執行 `python3 Unity/Tools/wave_archive.py` 核對每個索引、檔案雜湊，以及原 [主線 CSV](../../../../data/1.47/16主線出怪.csv) 已有的共同欄位。若另有相符的 1.47 分包及 UnityPy，執行 `python3 Unity/Tools/wave_archive.py --init-apk /path/to/init.apk` 可重新產生三份表、索引與檢查碼。程式會先比對資源包的 SHA-256。
