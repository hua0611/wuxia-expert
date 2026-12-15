# 重建與核對

單獨下載時，使用專案根目錄的兩個驗證命令。原始資料重建另需完整研究庫、自己的同版離線輸入和私人暫存目錄。使用工作副本進行重新匯出。建議使用 Python 3.12、REA 7.0.0、UnityPy 1.25.4、Capstone 5.0.7、Unicorn 2.1.4。Python 驗收只需要標準庫。

在專案目錄設定環境變數。ARCHIVE 是外層 XAPK，INIT 是同版資源分包，CACHE 是 REA 快取，包含 base.apk、arm64.apk、meta.dat 與 inventory.json。REA_REPORT 是以同版 REA 對 base 分包 metadata 掃描的 inventory.py 摘要，欄位含 metadata_sha256、metadata_version、type_count 及 matches。此次使用 rea-unity-research 的 inventory.py，依序匹配 Mission、Sign、Tour、Activity、Home、Guild、Team、Rank、Fish、Booty、PlayerData。若只要重讀本機設定，不需這份摘要。

```sh
WORK=$(mktemp -d)
python3 Tools/provenance.py --archive "$ARCHIVE" --init "$INIT" --cache "$CACHE" --inventory "$REA_REPORT"
python3 ../SystemAtlas-1.47/Tools/tables.py --init "$INIT" --raw "$WORK/raw" --cache "$CACHE" --out "$WORK/tables"
python3 ../SystemAtlas-1.47/Tools/logic.py --cache "$CACHE" --out "$WORK/logic"
python3 Tools/index.py --raw "$WORK/raw" --inventory "$REA_REPORT" --logic "$WORK/logic"
python3 Tools/missions.py --raw "$WORK/raw"
python3 Evidence/Chests/extract.py --raw "$WORK/raw" --cache "$CACHE"
python3 Evidence/Presentation/extract.py --cache "$CACHE"
python3 Evidence/Social/extract.py --raw "$WORK/raw"
for d in Sign Events Home Tour; do python3 "Evidence/$d/extract.py" --raw "$WORK/raw" --out "$WORK/$d"; done
python3 Tools/native.py --cache "$CACHE" --out "$WORK/native"
cmp "$WORK/native/Vectors.tsv" Evidence/Native/Vectors.tsv
python3 Tools/check.py
```

Tools/index.py 同時逐份核對 1,326 個單表雜湊，與程式索引的呼叫位置。各專題另有自己的欄位與限制說明。Native 的原始指令只在私人輸入上取用，交付包只保留輸入、結果和方法片段雜湊。

若有 Unity 2022.3.62f2 配套的 .NET Standard 2.1、Player 與 Editor 受控參考組件，先跑一次一般 .NET 驗收，再從 Linux 上執行下列指令。三個參考目錄應分別存放對應的 DLL。請使用空白輸出目錄。

```sh
dotnet run --project Checks/Run.csproj -c Release
bash Tools/compile.sh "$NET_REFS" "$PLAYER_REFS" "$EDITOR_REFS" "$(mktemp -d)"
python3 Tools/reader.py Reader.html
```

編輯器可直接執行 SixFlows.Editor.RunChecks.Execute。這個入口讀取 Assets/Resources 的匯出副本，.NET 驗收讀取同三份資料，Tools/scene.py 會核對它們和證據表逐位元組相同。
