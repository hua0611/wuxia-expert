# 戰鬥研究室 · 1.47

這是一個可用 Unity 開啟的離線研究專案。可以逐幀觀察出手、蓄力、換彈和受擊，沿著關卡記錄查怪物、技能與 AI，也可以把物件階層產生為可編輯的 Prefab。

**先保留完整的資料夾結構。** `Unity/`、`data/1.47/` 和 `battle/` 要放在同一層。只複製 `Unity/` 會缺少關卡表與 ARM64 指令。一般查閱、試算及產生階層不需要安裝包或 Python。

## 開啟專案

1. 將專案壓縮檔完整解壓縮，或複製整個儲存庫。在 Unity Hub 選 **Add → Add project from disk**，選取含有 `Assets`、`Packages`、`ProjectSettings` 的 **Unity** 資料夾。
2. 使用 **Unity 2022.3.62f2** 開啟。原始檔頭為 2022.3.62f2c1。本專案選用可取得對應 API 的國際版 2022.3.62f2。初次開啟要等候套件匯入及腳本編譯。
3. 選 **Battle Lab → Start Here → 01 開啟逐幀研究場景**，按 **Play**，切到 **Game**。也能直接開啟 [BattleLab.unity](Assets/BattleLab/Scenes/BattleLab.unity)。建議橫向視窗。若中文字顯示為方框，請先安裝繁中字型，例如 Noto Sans CJK TC，再重開編輯器。
4. 停止播放後，從 **Battle Lab** 選單查閱關卡、程式與版面。兩個 BaseLayout 場景是載入介面的骨架，請用 **Hierarchy** 和 **Inspector** 查看。

手機可以先讀 [攻速、受擊與絕學研究筆記](Reference/Study/guide.pdf) 和 [彈道與蓄力研究筆記](Reference/Study/flight.pdf)。對應的 [互動手冊](Reference/Study/guide.html) 和 [彈道試算](Reference/Study/flight.html) 可下載後用瀏覽器離線開啟。

## 從大廳進關並回到結算畫面

在研究場景切到 **關卡流程**，選擇本機身分和關卡，逐幀觀察補怪或用測試擊殺事件推進。另可在 **Battle Lab → Client Inspector** 查閱與重播流程、敵人 AI、Buff、局外養成及通訊欄位。參閱[客戶端研究說明及免傷怪案例](Reference/Client/)，了解各項輸入、可執行範圍與缺口。

## 第一個實驗，為什麼只差 1% 就變成另一招

選 **慕楚 6 星**、局內等級 1、30 Hz。關閉「暈眩」和「沒有目標」。每次調整後按「到下一擊」，看畫面中的幀數和實際技能編號。

| 攻速加成 | 蓄力縮減 | 下次出手 | 技能 | 分支 |
|---:|---:|---:|---:|---|
| 0% | 40% | 第 39 幀 | 403111 | 未滿 |
| 0% | 41% | 第 39 幀 | 403211 | 蓄滿 |
| 30% | 54% | 第 30 幀 | 403111 | 未滿 |
| 30% | 55% | 第 30 幀 | 403211 | 蓄滿 |

攻速越高，下一次出手前能計入的蓄力時間越短。試算從前一次成功出手開始，假設蓄力歸零、每幀先計時、彈匣空時立即開始換彈。模型按 Q32.32 定點數計算，邏輯幀可選 15 或 30 Hz，Unity 的 Fixed Timestep 另為約 0.02 秒。特殊連擊、換彈動畫和回程可能改變實際時序。

要在 C# 下中斷點，可從 [BattleConsole.Advance](Assets/BattleLab/Player/BattleConsole.cs) 進入 [Trial.Step](Assets/BattleLab/Core/StudyData.cs)，追蹤 [Frame.Simulate](Assets/BattleLab/Core/Frame.cs)、[Charge.Tick](Assets/BattleLab/Core/Charge.cs) 與 [PlayRules.Attempt](Assets/BattleLab/Core/PlayRules.cs)。切到「技能與倍率」可查看彈道欄位與 [傷害算式](Assets/BattleLab/Core/CombatMath.cs)。示範使用固定抽樣 0.5，未帶入完整隊伍狀態。

## 從問題找到資料

| 想查的問題 | 選單與操作 | 內容 |
|---|---|---|
| 免傷怪在哪一波出現 | **Stages and AI** 搜尋 `136322` | 第一筆對應關卡 103603 第 3 波，AI 910371，Buff 1104。可比對出生位置、技能和行為樹 |
| 碰撞時哪些參數會改變 | **Reference Explorer → 方法** 輸入 `99607` | 查看 CheckBulletHit、所屬類別和指令，搜尋 `type:14767` 可列同類方法 |
| 怎麼查 Buff、技能時間軸和功法 | **Reference Explorer → 表格** 先找檔名再查編號 | 讀取 [1.47 資料](../data/1.47/) 和 [戰鬥設定](../data/1.47/combat/)。長行顯示前 2,000 字元，可開啟原檔位置 |
| 怎麼取出版面與動畫 | **Layout and Animation** 搜尋 `battleautoselectskillui` 或動畫 `duizhang_02` | 可產生 UI、戰場 Prefab，檢視字級、時間與曲線，將有路徑的 Transform 軌輸出為近似 .anim |
| 角色有哪些子物件 | **Reference Explorer → 資源** 搜尋 `6cc02a4714c6` | 可將 20 個節點加入當前場景，也可依搜尋結果批次產生 Prefab，輸出到 `Assets/Generated/Trees` |

## 涵蓋範圍與缺口

- **可執行的部分**包含重寫的戰鬥步進、選敵、傷害、受擊、蓄力、部分彈道與絕學條件。六份試算表涵蓋 59 位俠客的 15,983 組設定和 6,411 組傷害索引。[關卡工具](Assets/BattleLab/Editor/Stage/) 讀取 574 關、105,177 筆出怪、5,598 個敵人編號與 91 棵 AI 樹。[AI 執行器](Reference/Client/AI/) 可以步進主線的 10 種任務，尚未涵蓋其他模式全部任務。技能 910412 缺少對應時間軸。
- **程式索引**包含 11 個組件、13,291 個型別、89,174 個方法簽名及 95,956 個欄位。其中 5,210 個方法可連到現有 ARM64 指令。[簽名和欄位](Reference/Metadata/) 供查閱，沒有方法本體的部分留空。[呼叫對照](Reference/Study/calls.csv) 會列同名候選，無法單靠名稱決定實際呼叫對象。
- **物件結構**涵蓋 [兩個基礎場景](Reference/Scenes/) 的 65 個節點、1,507 份 UI 的 59,962 個節點，以及 [2,335 份其他階層](Reference/Bundles/) 的 67,568 個節點。69 份戰場可從兩個工具開啟，計算時只算一次。總數對應 127,595 個 GameObject。物件數能對上，並不表示元件和行為均已重建。
- **動畫**共 [971 段](Reports/Layouts.md)，其中 51 段具備可輸出的具名 Transform 軌。其餘保留能辨認的數值與時間，包含 9 段只有描述資料的片段。沒有重新綁定事件、完整骨架或 Animator Controller。
- **原始專案缺失**包含開發者的完整 C# 原稿、註解、原始 GUID 與資產關聯、伺服器邏輯、執行時動態內容，以及完整美術和音效。以目前的研究場景無法直接重建原版遊戲或重現每次實機跳字。

[資源目錄及本機工具](Reference/Bundles/README.md) 支援從相符的本機安裝包選取階層、貼圖、圖塊、網格、音訊、Spine 資料和影片。視個別格式和相依資源而定。公開專案不含原安裝包、原版圖像音效、憑證或快取。自行產生的檔案可放在已排除版本控制的 `Unity/LocalRecovery` 或 `Unity/Assets/LocalRecovery`。

## 驗證

從儲存庫根目錄使用 Python 3.10 以上、SQLite 3.37 以上及 .NET 8 SDK 執行以下命令。兩項檢查均不需要安裝包。

```sh
python3 Unity/Tools/project_check.py
dotnet run --project Unity/Checks/Verify.csproj -c Release
```

[命令列測試](Checks/) 包含 10,181 次核心斷言、實際表格關聯、蓄力臨界點與關卡搜尋。已使用 Unity 2022.3.62f2 參考組件編譯編輯器及執行階段 C#，並檢查三個場景的 YAML、物件引用與啟動設定。目前環境缺少有效的 Unity Editor 授權，未完成 Play Mode 或手機測試。新增的[測試紀錄](Reference/Client/Verification/)另含 15 和 30 Hz 的 574 關流程、91 棵行為樹、技能狀態與養成帳本。

在 Unity 可從 **Battle Lab → Start Here** 執行驗證，也能在專案未開啟時透過批次模式測試編輯器載入、表格讀取和臨時物件建立。請將下方的 Unity 換成編輯器執行檔路徑。

```sh
Unity -batchmode -nographics -quit -projectPath "$PWD/Unity" -executeMethod BattleStudy.EditorTools.ProjectCheck.Run -logFile -
```
