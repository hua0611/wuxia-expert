# 一次命中如何結算

對照版本為 Android ARM64 1.47 組建 47。可直接讀 [C#](CombatMath.cs)、[測試案例](tests/Program.cs)、[欄位偏移表](fields.tsv) 和 [FuncParamConfig](../data/1.47/combat/tables/FuncParamConfig.jsonl)。下文 L 編號從方法內第 0 條指令起算。倍率以十進位表示，實際試算應保留整數與定點數的運算順序。

## 暴擊與護甲試算

假設攻擊 20,000、暴擊點數 25,000、目標護甲 20,000，抗暴、破防、穿甲與其他加減成皆為零。命中後，點數提供 50% 暴擊率。暴擊時基礎傷害為 30,000，護甲減掉一半，得到 15,000。未暴擊時為 10,000。這組輸入收錄在測試中。

[CalWeaponDamage](arm64/14802_SkillDamageHelper.asm#L137) 先將傳入倍率乘上全域倍率。屬性類型 1 走下列 [DoCalcWeaponDamage](arm64/14802_SkillDamageHelper.asm#L395) 路徑，3 和 4 另走其他分支。C# 的 Hit.AddRatio 接收已合併的值。

| 指令段 | 處理方式 |
|---|---|
| L0063–0145 | 可受傷檢查失敗回傳 0。命中率為 clamp(1 + HitRate − DodgeRate, 0, 2)，未命中回傳 0。Param1 為 0 使用原攻擊，否則乘上 Param1。 |
| L0147–0275 | 暴擊率為 CritAtkRatio + min(5 × EN1, max(點數 − 抗暴, 0) ÷ (點數 + 抗暴 + 25000))，再交給 ProcessCritRatio 和 TestRate。暴擊倍率為 max(1, 1 + ProcessCritDamage(0.5 + CritAtkMulti) − CritReduceRatio)。點數項約以 50% 為限，總暴擊率還會加上其他來源。 |
| L0300–0479 | 奧義通過判定或強制觸發時乘以 1.5 + ProfoundMeaningDM。若三階開啟且機率大於 2，再測機率減 2，成功乘以 1 + Lv2DM + Lv3DM。未成功時仍可在二階開啟且機率大於 1 時測機率減 1，成功乘以 1 + Lv2DM。 |
| L0480–0606 | 先乘 1 − clamp(GeDang, 0, 0.7)。有效護甲 D = 護甲 × (1 − PoFangRatio) − ArmorPenetration。再乘 1 − GetPercent(max(D, 0), D + 攻擊整除 2 + 10000)。分母使用未取 max 的有號 D，攻擊用原屬性值。分母為 0 時 GetPercent 回傳 1。 |
| L0607–0734 | PvP 額外加減項只在對應場景帶入。乘 clamp(1 + ProcessDamageAdditiveRate(一般增傷 + PvP 增傷) − 一般減傷 − PvP 減傷, 5 × EN1, 10)，再乘 clamp(AddRatio, 0, 10)。 |
| L0735–0838 | 先算 (1 + DamageRatio − 修正後的 DamageReduce) × 額外增傷倍率 × 額外減傷倍率，再乘到整數傷害。章節類型 23、24 加乘 1 + SFEDamageRatio − SFEDamageReduce。接著都乘 1 + SpecDamageRatio − SpecDamageReduce。 |
| L0839–1078、L1155–1172 | 依序乘 1 加四象倍率平均值、職業倍率及技能倍率。雙方皆為英雄時職業倍率為 clamp(1 + (克制 − 抗性) ÷ 1, 0.5, 1.5)。SkillPositionTypeList 首項 1、2、3 分別取屬性 26、27、35 加 1。第 2 類可能另有藏品修正。 |
| L1080–1146 | 依次執行 ProcessDamage、ProcessPrecisionDamage、ProcessBeDamage。取 max(1, 傷害) 後再乘彈回倍率並執行 ProcessSaveDamage。最後比較正的 RealHp 和結果。因此保底 1 仍可能在後段變成 0。 |

### 減傷上限與隨機數

[ProcessDamageReduceRatio](arm64/14722_BuffManger.asm#L3931) 按順序將同一倍率交給各 Buff 修改。[FixAttrValue 類型 4](arm64/14648_BuffFuncFixAttrValue.asm#L959) 將 GetFixValue 加回去。這個迴圈沒有統一上限。格擋上限 70%、一般增減傷這一段的約 0.5 倍下限、職業上下限各有自己的位置。參數來自 225–228、554–557。

[TestRate](arm64/14802_SkillDamageHelper.asm#L2235) 在機率小於等於 EN3（約 0.001）時直接失敗，否則比較抽樣值是否嚴格小於機率。未在這條主路徑找到每擊固定的隨機浮動區間。[RandomReviseDamage](arm64/14675_BuffFuncRandomReviseDamage.asm) 另受 Buff 和命中條件控制。第 1、3 個 FuncParam 是兩個增量的萬分值，第 2、4 個是權重。先用兩權重之和抽整數，小於第一權重時選第一支，第二支還會乘 GetExtraRate。例如 Buff 7980 的兩個增量是 −20% 與 +30%，權重各 5,000。這只適用於該效果生效時。

## 持續傷害

[BuffDot.Init](arm64/14595_BuffDot.asm#L115) 根據 TickTime 建立循環計時器，TickWhenAdd 控制加入時的觸發。ReverseTickTime 將施放者和持有者的修正依序累積為 r，候選間隔為 TickTime × (1 + r)，非正值沿用原間隔。[ReplaceAdd](arm64/14720_BufferItem.asm#L1972) 另有加時、共存、堆層處理。

[ProcessDamageInfo](arm64/14595_BuffDot.asm#L1062) 通過 CanTrigger 後先算單跳值 × 跳數。有 m_isHaveDefend 時才經過 [CalcBuffDamage](arm64/14802_SkillDamageHelper.asm#L2132)。類型 4 把原值反號，9 把非負值反號，其餘負傷害歸零並檢查可否受傷。這個組建的 [CanBeDamaged](arm64/14722_BuffManger.asm#L1678) 本體直接返回真，其他免傷路徑仍須分開處理。再乘 GetDotAddivite 取得的小計，9 寫入盾值，其他寫入傷害欄。C# 的 DotSubtotal 接收已計算的單跳值、CanTrigger 結果和倍率，尚未重建所有 UpdateDotVal 分支與後續事件。

## 幀率與精度

[InitBattle 摘錄](timing.asm) 搭配 [BattleContext.Init](arm64/15023_BattleContext.asm#L95) 與 [UpdateContextTime](arm64/15127_BattleStep.asm#L197) 可核對以下規則。

- 有 RelayBattleStartParam 時依 m_slowMode 選擇，開啟為 15 Hz，關閉為 30 Hz。沒有此參數而有 VisitStartParam 時，Fps 小於 16 選 15 Hz。其餘為 30 Hz。
- Q32.32 的 One 是 4294967296。deltaTime = FP.One ÷ fps，15 Hz、30 Hz 的原始步長分別為 286331153、143165577。時間為步長乘 frameId。30 Hz 時第 30 幀比定點數 1 秒多 14 個最小單位。skipFrameMode 為 2 時初始化跳幀倍率 4，否則為 2。冷卻跨幀還要看具體比較條件和跳幀流程。
- [Int128 × FP](arm64/14906_Int128.asm#L763) 先拆整數和小數，將小數截到百萬分位再與傷害相乘並整除。每一步都可能捨去餘數。[DivideToFP](arm64/14906_Int128.asm#L1011) 的一般正數路徑先取餘數比例的萬分值。5 × EN1 的原始值是 2147483650，比正好 0.5 多 2 個最小單位。

## 適用範圍

測試使用人工指定的屬性、抽樣值和回呼。C# 使用 BigInteger 模擬正常範圍的整數傷害，未模擬 Int128 溢位或所有極端除法。戰鬥中途屬性變化、各 Buff 的實際回呼、額外倍率、藏品、完整亂數狀態、最終護盾與跳字顯示仍需實戰資料。尚未用手機逐幀比對。
