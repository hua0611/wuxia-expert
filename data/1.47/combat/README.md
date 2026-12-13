# 1.47 戰鬥資料查詢

手機上可先讀下面兩個例子，再用 CSV 的 ID 查原始欄位。GitHub 無法預覽大檔時可按 Raw 下載。JSONL 每行是一筆 JSON，行號從 1 開始。所有資料取自本機組建 47，不含圖片、音訊或線上熱更新。

| 想查的資料 | 從這裡開始 | 用哪個欄位串接 |
|---|---|---|
| 怪物與首領 | [5,598 筆敵人](enemies.csv) · [91 棵行為樹](ai-trees.jsonl) | MonsterID → AIID → root，技能另查 Skills |
| 技能與攻速 | [12,664 筆技能](skills.csv) · [51,989 筆時間軸](timeline.csv) | SkillID → SkillDispID → [分檔與行號](skilldisp/) |
| 飛劍、碰撞與彈射 | [13,097 筆彈道](bullets.csv) | SkillDispID 和同類元素序號 |
| 異常狀態和跳傷 | [23,018 筆 Buff 屬性](buffs.csv) · [列舉值](enums.json) | BuffID 和 StackNum |
| 關卡、波次、出生點 | [105,177 筆出怪位置](spawn.csv) · [主線出怪](../16主線出怪.csv) | LevelID、WaveID 和 MonsterID |
| 局內升級、選技、城牆 | [31 份設定表](tables/) | 依各表的庫、群組和等級欄位查詢 |
| UI 和鏡頭 | [版面索引](ui-index.csv) · [動畫](animations/) · [震動](shake.csv) | Bundle 和節點路徑，震動用 SkillDispID |
| 傷害、減傷與邏輯幀率 | [計算說明](../../../battle/formulas.md) · [C#](../../../battle/CombatMath.cs) | 方法編號和指令段 |

## 從兩隻精英怪開始

**精英怪 37，免傷怪**。查 MonsterID 136322，模型 91037。AIID 910371 的[第 71 行](ai-trees.jsonl#L71)包含水平移動、移動到指定位置、距離分支和技能攻擊。免傷另由 AttachBuffs 連到 [Buff 1104](buffs.csv#L3441)。它給予狀態 25，對應 [Invincible = 1](tables/BuffStateForbidRule.jsonl)。解除方式為受擊，基礎值 3。[OnBeAttack](../../../battle/arm64/14720_BufferItem.asm#L1259) 每收到一次這種事件加 1，達到 3 加 GetBuffParamValue 修正值時移除。一次技能能產生幾次有效事件仍要看實戰流程。

**精英怪 27，自爆炸彈兵**。查 MonsterID 113123，AIID 910271 的[第 58 行](ai-trees.jsonl#L58)包含自訂屬性、距離分支、攻擊和等待。技能 910271 的彈道在約 0.4 秒啟動，初速 10、球形檢測半徑約 0.3。技能 910272 在約 0.63 秒有 ShootPoint 和 Buff 事件，後者引用 [Buff 1005](buffs.csv#L2726)，功能 33 為 ActorDieBuff。[BuffFuncDie](../../../battle/arm64/14645_BuffFuncDie.asm#L121) 包含 TriggerDie。這些資料支持技能觸發死亡的解讀，不能單憑怪名推斷被擊殺後必定爆炸。

AI 任務編號和技能編號分屬不同表。每棵樹按 ID 存一次節點，children 保留原有順序與重複引用。AIConditionConfig 嵌在 [AITaskConfig](tables/AITaskConfig.jsonl) 的 Conditions。條件與任務參數保留位置及 0，尚未逐一還原全部執行器。

## 彈道與時間

4,607 筆 SkillDisp 資產按 Unity 物件名稱索引，原 m_skillDispId 另保留在 idField。SkillElemData 的非空集合在 elements 下，序號從 1 起。下表路徑以 m_allElemBullet 中一個 SkillElemBullet 為起點。

| 欄位 | 意義 |
|---|---|
| m_bulletData.m_initMoveSpeed、m_acceSpeed、m_delayMove | SkillBulletData 初速、加速度和移動延遲 |
| m_bulletTestParam.m_type、m_radius | 檢測方式和半徑 |
| m_bulletData.m_fireGroup | 自動數量、角度間隔、固定方向、順序發射 |
| m_bulletData.m_flyBulletMoveMode.m_bezierPosInfoList | BezierPosInfo 陣列，另有控制點、隨機範圍和速度模式 |
| m_bulletData.m_reflectEnemyDistance、m_hitThroughCount | 反射距離與穿透次數 |
| m_triggleStart、m_triggleStop、m_triggleRepeat | 觸發事件、時間和重複條件，拼字沿用原資料 |

m_allElemAnimation 內 m_animatorTime.m_durTime 是動畫時長。前搖應對照開始與首次有效攻擊事件，後搖還要看可再次行動的條件。時間欄有相對事件與重複觸發，不能全部當成從按鍵起算的秒數。12,377 筆技能找到資產，287 筆缺少對應資產，檔名和行號留空。主線使用的 226 個不同技能 ID 中，只有精英怪 41 的 910412 缺少對應時間軸。

## 設定表與限制

- [BuffConfig](tables/BuffConfig.jsonl) 有 14,493 筆替換、互斥、免疫和清除規則。[BuffAttrConfig](tables/BuffAttrConfig.jsonl) 的 DotTickConfig 是 BuffDotTickConfig，FuncData 是 BuffFuncData。共 1,034 筆 TickTime 非零。693 個屬性表中的 BuffID 無同號基礎規則，查詢表相關欄位留空。
- [BattleLvUpConfig](tables/BattleLvUpConfig.jsonl) 有 80 筆等級經驗資料。[BattleRougeConfig](tables/BattleRougeConfig.jsonl)、[GamePlaySkillCfg](tables/GamePlaySkillCfg.jsonl)、[GamePlaySkillGroupCfg](tables/GamePlaySkillGroupCfg.jsonl) 和 [SkillRandomConfig](tables/SkillRandomConfig.jsonl) 分別列出技能庫、功能、群組與抽選資料。10,306 筆抽選設定保留前置群組和權重，實際機率取決於當次符合條件的候選集。防線從 [FenceBasicConfig](tables/FenceBasicConfig.jsonl) 及同目錄的升級、升星、天賦表查起。
- [BornAreaConfig](tables/BornAreaConfig.jsonl) 包含 190 個區域的 BornPos 和 Radius。[LevelMapConfig](tables/LevelMapConfig.jsonl) 包含 285 張地圖的 HeroGridPos 和門座標。LevelPos 以 X、Y 子物件儲存。spawn 依 LevelGroupID 同號對照 MapID，所有波次均有匹配。出生區域不等於單隻怪物最後隨機落點。[戰場預製物件](battleground/) 有 69 份、406 個局部變換，無法據此確定碰撞邊界和障礙物。
- tables 中 19 份戰鬥表與 5 份 gat_ 顯示表按欄位結構解碼。7 份 layout_ 表只驗證記錄寬度，raw 是暫定格式切出的數值。[MonsterPathConfig](tables/layout_MonsterPathConfig.jsonl) 的 6 對座標是候選解讀。完整移動路徑尚未驗證。設定表定點值轉十進位並四捨五入至小數點後 7 位。

## UI 與特效

[ui](ui/) 包含 1,507 個預製物件、59,892 個 RectTransform、12,595 筆字體設定。id 和 parent 為字串以保留 64 位精度。座標為局部值，需搭配父節點、錨點、Pivot 和 Canvas 縮放。4,899 個節點的 timing 按欄位名稱篩出時間、速度等數值，包含非動畫用途。

UI 預製物件內未發現內嵌 AnimationClip。另收錄共用 assets_animation.ab 的一段動畫，以及 [582 段獨立特效時間軸](animations/001.jsonl)，其中 403 段來自 UI 特效包。streamedSeconds 為串流關鍵時間，dense 的取樣時間為起點加幀索引除以取樣率。curves 記錄其他曲線的鍵時間。沒有建立每段特效與每個 UI 按鈕的一對一關係。

53 個 SkillElemShakeCamera 事件連到 [18 條曲線](shake-curves.json)。shake.csv 列出 X、Y、Size 的鍵值範圍，曲線插值可能超出該範圍。Size 是鏡頭大小欄位。

## 重跑

在儲存庫根目錄先依[主說明](../../../README.md)執行 extract.py、build.py 和 analyze_rea.py，再執行下列指令。已下載本儲存庫的人可直接跑最後一行檢查公開資料。

```sh
python -m pip install capstone==5.0.9
unzip -p /path/to/game.xapk init_pack.apk > .cache/init.apk
python -m research.config .cache/init.apk
python -m research.assets .cache/init.apk
python -m research.links
python -m research.evidence
python -m research.verify
```

新增的[結構定義](../../../research/schema.json)配合原有 schema.json，共核對 69 組欄位的名稱與順序。欄位型別、陣列長度與業務意義仍需配合原生指令判讀。
