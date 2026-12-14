# 主線敵人 AI 和路徑試算

[AgentRunner.cs](../../../Assets/BattleLab/Core/AgentRunner.cs) 可直接執行 [ai-trees.jsonl](../../../../data/1.47/combat/ai-trees.jsonl) 的 91 棵主線行為樹。它把動作交給外層執行，外層負責選定目標、移動、技能播放及回報完成。每位敵人建立一個 runner，每個邏輯幀呼叫一次 `Step`。設定使用原表拼字 `SequeneceType`。

- [tasks.tsv](tasks.tsv) 對照 [798 列 AITaskConfig](../../../../data/1.47/combat/tables/AITaskConfig.jsonl)。91 棵樹共 876 筆節點記錄，去重後涵蓋 296 個任務 ID、10 種任務和 2 種條件。原表合計 18 種任務。其他模式的任務沒有全部實作。
- [skills.tsv](skills.tsv) 將 5,598 個怪物編號、節點、技能槽、技能 ID 和顯示 ID 串成 9,767 筆靜態關聯。同一節點在樹中出現多次也只計一筆。每筆是可能的選擇，無法由筆數推算實際施放次數。對照原本的十格 Skills 陣列，主線已輸出的技能皆連續，沒有中間空槽。
- [AgentNavigation.cs](../../../Assets/BattleLab/Core/AgentNavigation.cs) 提供目標座標、折線移動、圓形及長方形碰撞、線段相交和實驗用的格子尋路。

## 免傷怪的下一步

在 [enemies.csv](../../../../data/1.47/combat/enemies.csv) 查 136322，第 71 棵樹的根是 910371。以 30 Hz、距離 2.5、抽樣固定為 0.5，假設移動和技能均於開始時完成。以下示範取用 Unity 已讀取的 JSONL 第 71 行，輸入一行完整 JSON。

```csharp
var tree = UnityEngine.JsonUtility.FromJson<BattleStudy.AgentTree>(line);
var runner = new BattleStudy.AgentRunner(tree);
var input = new BattleStudy.AgentFrame { Distance = 2.5, HealthRatio = 1, Delta = 1.0 / 30 };
int[] skills = { 910371, 910372 };
for (int tick = 1; tick <= 90; tick++)
{
    var a = runner.Step(input);
    if (a.Started)
        UnityEngine.Debug.Log($"{tick}  {a.Node}  {a.Kind}  {a.SkillId(skills)}");
}
```

| 邏輯幀 | 節點 | 行為 |
|---:|---:|---|
| 1 | 1000 | 水平移動，取 X 為 1.25 |
| 2 | 1004 | 接近目標，保留 2 單位距離 |
| 3 | 702 | 分支 1021 選第一個子項 900002，使用第 2 槽，對應 910372 |
| 4 | 604 | 開始等待 2.5 秒 |
| 79 | 604 | 第 75 次時間增量後結束等待 |
| 80–81 | 900002、1021 | 子序列及距離判定依次返回 |
| 82 | 702 | 循環再次施放 |

這張表刻意固定每幀輸入距離，用於觀察分支。若要觀察逐步移動，可把 `AtDestination` 設為 false，在動作開始時用 `AgentNavigation.Destination` 取得目標，逐步更新座標和距離，抵達後再設為 true。讓 `SkillFinished` 對應角色是否離開技能狀態，只有 `Started` 為 true 時才派送技能，防止每幀重發。等待中的 `Value` 是秒數，水平移動時是 X，接近任務則是與目標保留的距離。死亡目標重選、水平投影、無法移動及停止 AI 的判斷由外部提供。示範的即時完成、固定抽樣與固定距離不代表實機時間。

## 判讀依據

| 方法 ID | 可查證的分支 |
|---|---|
| [98282](../../../../battle/arm64/14565_AIBaseTask.asm#L130)、98284 | 子項讀到第一個 0 就停止。條件逐項檢查，任一失敗會阻止進入 |
| [98365](../../../../battle/arm64/14580_AISequeneceTask.asm#L42) | 順序與重複子項都要保留。Param[0] 非零會循環，每次更新只處理一個子項 |
| [98270、98273、98274、98276](../../../../battle/arm64/14563_AIBasedPlayerDistanceTask.asm#L73) | 比較距離平方。距離 ≤ 第一門檻選第 1 項，小於第二門檻選第 2 項，其餘選第 3 項。所有主線距離任務都設定執行 1 次 |
| [98243、98245](../../../../battle/arm64/14549__c.asm)、98259、98261、98369 | 比較編號 1 為相等，3 為小於或等於。樹 910271 在進入節點 910273 時檢查自訂屬性與生命比例，生命剛好 50% 也會通過。已經執行中的技能不會因這個條件立即中斷 |
| [98354、98356](../../../../battle/arm64/14578_AIRandomSelectTask.asm) | 取第一個累計權重大於等於抽樣值的項目，執行中不重抽。呼叫端提供範圍 [0, 1) 的 Draw |
| [98372、98373](../../../../battle/arm64/14582_AISkillAttackTask.asm#L99)、[99453](../../../../battle/arm64/14746_MonsterEntity.asm#L1397) | 技能槽減一後查怪物技能陣列。離開角色狀態 3 後任務完成 |
| [98397、98398](../../../../battle/arm64/14586_AIWaitTask.asm#L44) | 等待時間為抽樣秒數加上該秒數乘 IdleTimeRate，當前時間達到截止時間即完成 |
| [98350](../../../../battle/arm64/14577_AIMovePathTask.asm)、[99485、99486](../../../../battle/arm64/14752_ActorMoveCmpt.asm#L784) | PathType 首欄是點數，後續每兩欄為 X、Z。程式用速度與經過秒數沿折線推進，測試涵蓋 33 列路徑，這些路徑在主線 91 棵樹以外 |
| [98176、98190](../../../../battle/arm64/14535_ActorPhysics.asm#L4009)、[102001](../../../../battle/arm64/15148_LevelMapHelper.asm) | 圓形與圓形、軸對齊矩形與圓形相切也計入重疊。非平行線段包含端點，平行分支直接返回 false |

雖然原表的 981071、981072、981083、981111 在 0 後尚有數字，依 98282 的 L0035 不將這些欄位作為子節點。981102 直接引用自身，未出現在主線樹。runner 對成環的輸入明確報錯，未推測其用途。

時間和接觸計算轉為 Q32.32，資料輸入源是已匯出的十進位數。路徑插值、亂數示範和位置採 double，極小差值仍可能與原始定點數不同。守衛重疊事件僅接收外部結果，沒有自動重建視錐、障礙物、完整物理世界或原始 TSRandom 狀態。原程式另有小遊戲的 TowerDefensePathfinder 簽名 94449–94455，尚無證據顯示主線使用相同策略。`GridRoute` 是獨立的四方向等成本廣度搜尋，格子通行性須由呼叫端給定。

## 複查

從儲存庫根目錄執行。加上 `--check-cache` 可另外核對本機原十格技能陣列，需有對應版本的私有快取。省略 `--verify-only` 會更新兩份 TSV。

```sh
python3 Unity/Tools/agent_index.py --verify-only
dotnet run --project Unity/Checks/Verify.csproj -c Release
```

[檢查程式](../../../Checks/AgentChecks.cs) 在每棵樹上分別使用距離 1、6、100 與生命比例 100%、50%，各跑最多 900 次更新，另測非同步動作完成、等於門檻、重複子項、等待、路徑邊界、移到指定距離後施放與拒絕成環輸入。這些是可重複的模型測試，沒有連接原伺服器或手機客戶端。
