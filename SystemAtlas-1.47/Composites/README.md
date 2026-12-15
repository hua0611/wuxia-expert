# 俠客合成等級、技能與狀態

從[俠客統計](heroes.tsv)查 HeroID，再解壓[四欄相符的設定表](composites.tsv.gz)。例如俠客 4008、星級 27、模型 4008 的合成等級由 1 到 2 時，MainSkill 從 408061 變成 408062，BuffIDList 第 8、9 格從 20010、408151 變成 20011、408152，PvpBuffIDList 首格仍為 408015。陣列下標從 0 開始。這是相鄰兩列的設定差異，不能據此斷言戰鬥中一定施加了這些狀態。

## 哪些列可用

舊版[資源目錄](../../Unity/Reference/Bundles/catalog.tsv)有這個多檔資源的清單，另有型別、欄位與指令，未找到同一份完整數值表。本次逐一讀取全部 7,609 份 TextAsset，每份 1 至 88 列，合計 **74,350 列**。同一資源中有多份資料，只保留最後讀到的一份會漏列。

| 投影 | 分組數 | 列數 | 核對方式 |
|---|---:|---:|---|
| [相符](composites.tsv.gz) | 2,315 | 67,435 | 依 HeroID、StarLevel、Level、HeroModel 四欄比對同版 ResDef 表，所有鍵一對一吻合，IsMoreAnimHero 也全部吻合 |
| [待查](unmatched.tsv.gz) | 5,294 | 6,915 | 同樣依 347 位元組展開成 91 欄，但四欄鍵在 ResDef 表找不到。部分數值疑似錯位，保留供排查，不納入技能或屬性統計 |

相符列有 59 個 HeroID、196 個 HeroModel、6,267 種 MainSkill。67,430 列含非零一般 Buff，8,756 列含非零 PvP Buff，8,550 列的 IsMoreAnimHero 非零。四格 AttrList 與 RandLvUpWeight、RefreshWeight 全為零。從這張表無法推出抽取機率或角色最終屬性。

## 如何查回程式

- [M100768、M100769](../../battle/arm64/14949_HeroConfigMgr.asm#L589) 組合查詢鍵。完整鍵為 `(HeroModel << 32) | (HeroID << 12) | (StarLevel << 4) | Level`，分組鍵為 `(HeroID << 32) | StarLevel`，都用 64 位元運算。分組鍵與全部資源名稱的數字尾碼吻合。M100775 L0042–0058 先查完整鍵，未命中才查分組，L0101–0108 再為組中成員建立完整鍵。
- [M102775](../../battle/arm64/15312_HeroCompositeInfoCfg.asm#L242) 順序讀取四欄鍵、4 格屬性、主技能與兩個權重、20 格一般 Buff、6 格 PvP Buff、動畫旗標及 5 格動畫轉換。子欄位見 [M102684](../../battle/arm64/15273_ResAttrImpactData.asm#L42) 與 [M102771](../../battle/arm64/15311_HeroAnimationChangeType.asm#L72)。數值保留原始有號或無號整數，空格的零也保留。
- ValueRaw 與 AnimationTransitionTimeRaw 是有號 64 位元定點整數。依 [M120462](../../UnityCSharpStudy-1.47/Assets/Study/Math/FP.cs#L33) 除以 4,294,967,296。相符列中所有轉換時間的精確十進位值見[時間表](timing.tsv)，Slots 計入空格。例中兩格分別為 2 和約 1.06。此欄不代表整段動作時長。

## 離線驗證

在此目錄執行 `python3 extract.py`，只需 Python 標準庫。程式依分組鍵排序，保留組內順序，把兩張壓縮表的整數投影重新編碼後核對全部分組的 SHA-256。另驗證完整鍵唯一性、ResDef 鍵與動畫旗標雜湊、俠客統計和時間表。

如持有同版資源包與 UnityPy，可用 `python3 extract.py --apk init.apk --out rebuilt` 重建。重建時先比對兩份來源雜湊及每份表頭長度。ResDef 只取鍵與旗標作交叉檢查，不輸出圖示字串。以上只驗證靜態資料，尚未驗證正式對戰的載入與觸發順序。
