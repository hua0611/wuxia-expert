; 2059  C4Game.BattleSys::LeaveBattle
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_0000
L0006  adrp     x24, ext_0001
L0007  ldrb     w8, [x25, #0xc0f]
L0008  ldr      x24, [x24, #0x330]
L0009  mov      w21, w4
L0010  mov      x20, x3
L0011  mov      w23, w2
L0012  mov      w22, w1
L0013  mov      x19, x0
L0014  tbnz     w8, #0, L0074
L0015  adrp     x0, ext_0002
L0016  ldr      x0, [x0, #0x68]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0xb50]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0005
L0022  ldr      x0, [x0, #0x120]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0006
L0025  ldr      x0, [x0, #0xf38]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0005
L0028  ldr      x0, [x0, #0x360]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0007
L0031  ldr      x0, [x0, #0x490]
L0032  bl       ext_0003
L0033  adrp     x0, ext_0008
L0034  ldr      x0, [x0, #0xc48]
L0035  bl       ext_0003
L0036  adrp     x0, ext_0005
L0037  ldr      x0, [x0, #0x968]
L0038  bl       ext_0003
L0039  adrp     x0, ext_0005
L0040  ldr      x0, [x0, #0x4a0]
L0041  bl       ext_0003
L0042  adrp     x0, ext_0005
L0043  ldr      x0, [x0, #0x998]
L0044  bl       ext_0003
L0045  adrp     x0, ext_0007
L0046  ldr      x0, [x0, #0x448]
L0047  bl       ext_0003
L0048  adrp     x0, ext_0007
L0049  ldr      x0, [x0, #0x850]
L0050  bl       ext_0003
L0051  adrp     x0, ext_0005
L0052  ldr      x0, [x0, #0x5e0]
L0053  bl       ext_0003
L0054  adrp     x0, ext_0007
L0055  ldr      x0, [x0, #0x858]
L0056  bl       ext_0003
L0057  adrp     x0, ext_0004
L0058  ldr      x0, [x0, #0xf90]
L0059  bl       ext_0003
L0060  adrp     x0, ext_0001
L0061  ldr      x0, [x0, #0x330]
L0062  bl       ext_0003
L0063  adrp     x0, ext_0009
L0064  ldr      x0, [x0, #0x9f8]
L0065  bl       ext_0003
L0066  adrp     x0, ext_0001
L0067  ldr      x0, [x0, #0x338]
L0068  bl       ext_0003
L0069  adrp     x0, ext_0010
L0070  ldr      x0, [x0, #0xb90]
L0071  bl       ext_0003
L0072  mov      w8, #1
L0073  strb     w8, [x25, #0xc0f]
L0074  ldr      x0, [x24]
L0075  bl       ext_0011
L0076  ldr      x8, [x19, #0x10]
L0077  cbz      x8, L0362
L0078  ldr      x8, [x8, #0x10]
L0079  cbz      x8, L0362
L0080  cbz      x0, L0362
L0081  ldr      w1, [x8, #0x14]
L0082  mov      x2, xzr
L0083  bl       StatisticsMgr::Report@M682
L0084  ldr      x0, [x24]
L0085  bl       ext_0011
L0086  cbz      x0, L0362
L0087  mov      x1, xzr
L0088  bl       StatisticsMgr::LeaveMap@M681
L0089  bl       BattleSys::DefaultGameTimeScale@M2014
L0090  ldr      x0, [x19, #0x18]
L0091  cbz      x0, L0362
L0092  mov      x1, xzr
L0093  bl       LevelBuilder::DestroyScrollSceneSys@M2130
L0094  ldr      x0, [x19, #0x18]
L0095  cbz      x0, L0362
L0096  ldr      w1, [x19, #0x3c]
L0097  mov      x2, xzr
L0098  bl       LevelBuilder::OnDestroy@M2120
L0099  ldr      x0, [x19, #0x30]
L0100  cbz      x0, L0362
L0101  mov      x1, xzr
L0102  bl       RelayBattleMgr::Reset@M2220
L0103  tbnz     w23, #0, L0153
L0104  adrp     x8, ext_0006
L0105  ldr      x8, [x8, #0xf38]
L0106  ldr      x0, [x8]
L0107  bl       ext_0012
L0108  cbz      x0, L0362
L0109  mov      x1, xzr
L0110  bl       DropItemMgr::Clear@M19126
L0111  ldr      x0, [x19, #0x58]
L0112  cbz      x0, L0362
L0113  adrp     x24, ext_0005
L0114  adrp     x23, ext_0007
L0115  ldr      x24, [x24, #0x5e0]
L0116  ldr      x23, [x23, #0x850]
L0117  mov      x1, xzr
L0118  bl       ReceiveAndResendCtrl::OnLeaveBattle@M649
L0119  ldr      x0, [x24]
L0120  ldr      w8, [x0, #0xe0]
L0121  cbnz     w8, L0123
L0122  bl       ext_0013
L0123  ldr      x0, [x23]
L0124  bl       ext_0014
L0125  cbz      x0, L0362
L0126  adrp     x10, ext_0007
L0127  ldr      x8, [x0]
L0128  ldr      x10, [x10, #0x858]
L0129  mov      x23, x0
L0130  ldrh     w9, [x8, #0x12e]
L0131  ldr      x1, [x10]
L0132  cbz      x9, L0141
L0133  ldr      x10, [x8, #0xb0]
L0134  add      x10, x10, #8
L0135  ldur     x11, [x10, #-8]
L0136  cmp      x11, x1
L0137  b.eq     L0145
L0138  subs     x9, x9, #1
L0139  add      x10, x10, #0x10
L0140  b.ne     L0135
L0141  mov      w2, #1
L0142  mov      x0, x23
L0143  bl       ext_0015
L0144  b        L0149
L0145  ldr      w9, [x10]
L0146  add      w9, w9, #1
L0147  add      x8, x8, w9, sxtw #4
L0148  add      x0, x8, #0x138
L0149  ldp      x8, x2, [x0]
L0150  mov      w1, #1
L0151  mov      x0, x23
L0152  blr      x8
L0153  adrp     x23, ext_0007
L0154  ldr      x23, [x23, #0x490]
L0155  ldr      x0, [x23]
L0156  bl       ext_0012
L0157  cbz      x0, L0362
L0158  ldr      x8, [x0, #0x20]
L0159  cbz      x8, L0165
L0160  ldr      x0, [x23]
L0161  bl       ext_0012
L0162  cbz      x0, L0362
L0163  mov      x1, xzr
L0164  bl       BattleCoreSys::DestroyBattle@M1804
L0165  mov      x0, xzr
L0166  bl       UISys::get_Mgr@M26000
L0167  cbz      x0, L0362
L0168  adrp     x8, ext_0004
L0169  ldr      x8, [x8, #0xf90]
L0170  ldr      x23, [x0, #0x28]
L0171  ldr      x8, [x8]
L0172  ldr      w9, [x8, #0xe0]
L0173  cbnz     w9, L0176
L0174  mov      x0, x8
L0175  bl       ext_0013
L0176  adrp     x24, ext_0005
L0177  ldr      x24, [x24, #0x998]
L0178  mov      x0, x23
L0179  mov      x1, xzr
L0180  mov      x2, xzr
L0181  bl       ext_0016
L0182  tbz      w0, #0, L0199
L0183  mov      x0, xzr
L0184  bl       UISys::get_Mgr@M26000
L0185  cbz      x0, L0362
L0186  ldr      x0, [x0, #0x28]
L0187  cbz      x0, L0362
L0188  mov      x1, xzr
L0189  bl       ext_0017
L0190  ldr      x8, [x24]
L0191  mov      x23, x0
L0192  ldr      w9, [x8, #0xe0]
L0193  cbnz     w9, L0196
L0194  mov      x0, x8
L0195  bl       ext_0013
L0196  mov      x0, x23
L0197  mov      x1, xzr
L0198  bl       DodUtil::SafeDestroy@M2457
L0199  adrp     x25, ext_0005
L0200  ldr      x25, [x25, #0x360]
L0201  tbz      w22, #0, L0237
L0202  adrp     x8, ext_0004
L0203  ldr      x8, [x8, #0xb50]
L0204  ldr      x23, [x8]
L0205  ldr      x8, [x23, #0x38]
L0206  cbnz     x8, L0210
L0207  mov      x0, x23
L0208  bl       ext_0018
L0209  ldr      x8, [x23, #0x38]
L0210  ldr      x0, [x8, #0x10]
L0211  ldrb     w8, [x0, #0x135]
L0212  tbnz     w8, #0, L0214
L0213  bl       ext_0019
L0214  ldr      w8, [x0, #0xe0]
L0215  cbnz     w8, L0217
L0216  bl       ext_0013
L0217  ldr      x8, [x23, #0x38]
L0218  adrp     x23, ext_0005
L0219  ldr      x0, [x8, #0x10]
L0220  ldrb     w8, [x0, #0x135]
L0221  ldr      x23, [x23, #0x4a0]
L0222  tbnz     w8, #0, L0224
L0223  bl       ext_0019
L0224  ldr      x8, [x23]
L0225  ldr      x9, [x0, #0xb8]
L0226  adrp     x26, ext_0001
L0227  ldr      w10, [x8, #0xe0]
L0228  ldr      x23, [x9]
L0229  ldr      x26, [x26, #0x338]
L0230  cbnz     w10, L0233
L0231  mov      x0, x8
L0232  bl       ext_0013
L0233  ldr      x0, [x26]
L0234  mov      x1, x23
L0235  mov      x2, xzr
L0236  bl       DLogger::Warning@M2415
L0237  ldr      x0, [x25]
L0238  bl       ext_0012
L0239  cbz      x0, L0362
L0240  adrp     x26, ext_0002
L0241  adrp     x23, ext_0007
L0242  ldr      x26, [x26, #0x68]
L0243  ldr      x23, [x23, #0x448]
L0244  mov      w1, wzr
L0245  mov      x2, xzr
L0246  bl       EffectSys::ClearDurEffect@M159
L0247  ldr      x0, [x26]
L0248  ldr      w8, [x0, #0xe0]
L0249  cbnz     w8, L0251
L0250  bl       ext_0013
L0251  mov      x0, xzr
L0252  bl       ActorSortingHelper::ResetSortingOrderDic@M2377
L0253  ldr      x0, [x23]
L0254  ldr      w8, [x0, #0xe0]
L0255  cbnz     w8, L0257
L0256  bl       ext_0013
L0257  mov      x0, xzr
L0258  bl       EntityTransformBinderPool::Clear@M603
L0259  tbz      w22, #0, L0293
L0260  ldr      x0, [x19, #0x80]
L0261  cbz      x0, L0362
L0262  bl       BattleMapEffMgr::Destroy@M1932
L0263  mov      x0, x19
L0264  bl       BattleSys::ForceDestroyRoot@M2025
L0265  ldr      x0, [x19, #0xe8]
L0266  cbz      x0, L0362
L0267  mov      x1, xzr
L0268  bl       BattleCorePreCache::ClearPreloadAsset@M1771
L0269  ldr      x0, [x25]
L0270  bl       ext_0012
L0271  cbz      x0, L0362
L0272  adrp     x22, ext_0008
L0273  ldr      x22, [x22, #0xc48]
L0274  mov      w1, #1
L0275  mov      x2, xzr
L0276  bl       EffectSys::ClearDurEffect@M159
L0277  ldr      x0, [x22]
L0278  bl       ext_0012
L0279  cbz      x0, L0362
L0280  mov      x1, xzr
L0281  bl       FrameSpriteManager::ClearAllCache@M1323
L0282  mov      x0, xzr
L0283  bl       ext_0020
L0284  ldr      x0, [x24]
L0285  ldr      w8, [x0, #0xe0]
L0286  cbnz     w8, L0288
L0287  bl       ext_0013
L0288  mov      x0, xzr
L0289  bl       DodUtil::CollectGC@M2463
L0290  mov      x0, x19
L0291  mov      w1, w21
L0292  bl       BattleSys::LeaveBattleShowGameMainUI@M2068
L0293  ldr      x0, [x19, #0xb8]
L0294  cbz      x0, L0362
L0295  mov      x1, xzr
L0296  bl       CameraMgr::OnLeaveBattle@M638
L0297  ldr      x8, [x19, #0x20]
L0298  cbz      x8, L0308
L0299  adrp     x8, ext_0009
L0300  ldr      x8, [x8, #0x9f8]
L0301  ldr      x0, [x8]
L0302  bl       ext_0011
L0303  cbz      x0, L0362
L0304  ldr      x1, [x19, #0x20]
L0305  mov      x2, xzr
L0306  bl       CoroutineMgr::StopCoroutine@M2403
L0307  str      xzr, [x19, #0x20]
L0308  cbz      x20, L0313
L0309  ldr      x8, [x20, #0x18]
L0310  ldr      x0, [x20, #0x40]
L0311  ldr      x1, [x20, #0x28]
L0312  blr      x8
L0313  adrp     x20, ext_0005
L0314  ldr      x8, [x19, #0xd8]
L0315  ldr      x20, [x20, #0x968]
L0316  cbz      x8, L0324
L0317  ldr      x0, [x20]
L0318  bl       ext_0021
L0319  cbz      x0, L0362
L0320  ldr      x1, [x19, #0xd8]
L0321  mov      x2, xzr
L0322  bl       GameTimerMgr::DestroyTimer@M2521
L0323  str      xzr, [x19, #0xd8]
L0324  ldr      x8, [x19, #0xf8]
L0325  cbz      x8, L0333
L0326  ldr      x0, [x20]
L0327  bl       ext_0021
L0328  cbz      x0, L0362
L0329  ldr      x1, [x19, #0xf8]
L0330  mov      x2, xzr
L0331  bl       GameTimerMgr::DestroyTimer@M2521
L0332  str      xzr, [x19, #0xf8]
L0333  mov      x0, xzr
L0334  bl       ext_0022
L0335  tbz      w0, #0, L0343
L0336  adrp     x8, ext_0005
L0337  ldr      x8, [x8, #0x120]
L0338  ldr      x0, [x8]
L0339  bl       ext_0012
L0340  cbz      x0, L0362
L0341  bl       BattleSys::GetOutH5OrMiniFrameRate@M2077
L0342  b        L0344
L0343  bl       BattleSys::GetOutBattleFrameRate@M2078
L0344  mov      x1, xzr
L0345  bl       ext_0023
L0346  mov      x0, xzr
L0347  bl       ext_0024
L0348  tbz      w0, #0, L0354
L0349  adrp     x8, ext_0010
L0350  ldr      x8, [x8, #0xb90]
L0351  mov      x1, xzr
L0352  ldr      x0, [x8]
L0353  bl       ext_0025
L0354  bl       BattleSys::ClearSysMemory@M2067
L0355  strb     wzr, [x19, #0x39]
L0356  ldp      x19, x30, [sp, #0x40]
L0357  ldp      x21, x20, [sp, #0x30]
L0358  ldp      x23, x22, [sp, #0x20]
L0359  ldp      x25, x24, [sp, #0x10]
L0360  ldr      x26, [sp], #0x50
L0361  ret
L0362  bl       ext_0026

; 2068  C4Game.BattleSys::LeaveBattleShowGameMainUI
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x22, ext_0001
L0005  ldrb     w8, [x21, #0xc12]
L0006  ldr      x22, [x22, #0x480]
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0004
L0014  ldr      x0, [x0, #0x9d0]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x5e0]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0x9d8]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0001
L0023  ldr      x0, [x0, #0x488]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0x480]
L0027  bl       ext_0003
L0028  mov      w8, #1
L0029  strb     w8, [x21, #0xc12]
L0030  ldr      x0, [x22]
L0031  bl       ext_0005
L0032  mov      x1, xzr
L0033  mov      x21, x0
L0034  bl       <>c__DisplayClass160_0::.ctor@M2104
L0035  cbz      x21, L0091
L0036  adrp     x8, ext_0004
L0037  ldr      x8, [x8, #0x5e0]
L0038  str      x20, [x21, #0x10]
L0039  str      w19, [x21, #0x18]
L0040  adrp     x22, ext_0004
L0041  ldr      x0, [x8]
L0042  adrp     x19, ext_0002
L0043  adrp     x20, ext_0001
L0044  ldr      w8, [x0, #0xe0]
L0045  ldr      x22, [x22, #0x9d0]
L0046  ldr      x19, [x19, #0xb28]
L0047  ldr      x20, [x20, #0x488]
L0048  cbnz     w8, L0050
L0049  bl       ext_0006
L0050  ldr      x0, [x22]
L0051  bl       ext_0007
L0052  ldr      x8, [x19]
L0053  mov      x19, x0
L0054  mov      x0, x8
L0055  bl       ext_0005
L0056  ldr      x2, [x20]
L0057  mov      x1, x21
L0058  mov      x3, xzr
L0059  mov      x20, x0
L0060  bl       ext_0008
L0061  cbz      x19, L0091
L0062  adrp     x10, ext_0004
L0063  ldr      x8, [x19]
L0064  ldr      x10, [x10, #0x9d8]
L0065  ldrh     w9, [x8, #0x12e]
L0066  ldr      x1, [x10]
L0067  cbz      x9, L0076
L0068  ldr      x10, [x8, #0xb0]
L0069  add      x10, x10, #8
L0070  ldur     x11, [x10, #-8]
L0071  cmp      x11, x1
L0072  b.eq     L0080
L0073  subs     x9, x9, #1
L0074  add      x10, x10, #0x10
L0075  b.ne     L0070
L0076  mov      w2, #3
L0077  mov      x0, x19
L0078  bl       ext_0009
L0079  b        L0084
L0080  ldr      w9, [x10]
L0081  add      w9, w9, #3
L0082  add      x8, x8, w9, sxtw #4
L0083  add      x0, x8, #0x138
L0084  ldp      x3, x2, [x0]
L0085  mov      x0, x19
L0086  mov      x1, x20
L0087  ldp      x19, x30, [sp, #0x20]
L0088  ldp      x21, x20, [sp, #0x10]
L0089  ldr      x22, [sp], #0x30
L0090  br       x3
L0091  bl       ext_0010

; 2069  C4Game.BattleSys::OnLevelbattleGameMianUIShow
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_0000
L0007  ldrb     w8, [x21, #0xc13]
L0008  mov      w20, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0169
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x3e8]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0x4c0]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0004
L0021  ldr      x0, [x0, #0xf38]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0005
L0024  ldr      x0, [x0, #0xb28]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0006
L0027  ldr      x0, [x0, #0x560]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0007
L0030  ldr      x0, [x0, #0x4b8]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0007
L0033  ldr      x0, [x0, #0x4c0]
L0034  bl       ext_0002
L0035  adrp     x0, ext_0007
L0036  ldr      x0, [x0, #0x4c8]
L0037  bl       ext_0002
L0038  adrp     x0, ext_0008
L0039  ldr      x0, [x0, #0x968]
L0040  bl       ext_0002
L0041  adrp     x0, ext_0009
L0042  ldr      x0, [x0, #0xf70]
L0043  bl       ext_0002
L0044  adrp     x0, ext_0010
L0045  ldr      x0, [x0, #0xa0]
L0046  bl       ext_0002
L0047  adrp     x0, ext_0011
L0048  ldr      x0, [x0, #0x380]
L0049  bl       ext_0002
L0050  adrp     x0, ext_0004
L0051  ldr      x0, [x0, #0x178]
L0052  bl       ext_0002
L0053  adrp     x0, ext_0006
L0054  ldr      x0, [x0, #0xdd0]
L0055  bl       ext_0002
L0056  adrp     x0, ext_0011
L0057  ldr      x0, [x0, #0x1c8]
L0058  bl       ext_0002
L0059  adrp     x0, ext_0012
L0060  ldr      x0, [x0, #0x9f0]
L0061  bl       ext_0002
L0062  adrp     x0, ext_0008
L0063  ldr      x0, [x0, #0x5e0]
L0064  bl       ext_0002
L0065  adrp     x0, ext_0012
L0066  ldr      x0, [x0, #0x9f8]
L0067  bl       ext_0002
L0068  adrp     x0, ext_0013
L0069  ldr      x0, [x0, #0x4d8]
L0070  bl       ext_0002
L0071  adrp     x0, ext_0007
L0072  ldr      x0, [x0, #0x4d0]
L0073  bl       ext_0002
L0074  adrp     x0, ext_0007
L0075  ldr      x0, [x0, #0x4d8]
L0076  bl       ext_0002
L0077  adrp     x0, ext_0007
L0078  ldr      x0, [x0, #0x4e0]
L0079  bl       ext_0002
L0080  adrp     x0, ext_0007
L0081  ldr      x0, [x0, #0x4e8]
L0082  bl       ext_0002
L0083  adrp     x0, ext_0007
L0084  ldr      x0, [x0, #0x4f0]
L0085  bl       ext_0002
L0086  adrp     x0, ext_0007
L0087  ldr      x0, [x0, #0x4f8]
L0088  bl       ext_0002
L0089  adrp     x0, ext_0007
L0090  ldr      x0, [x0, #0x500]
L0091  bl       ext_0002
L0092  adrp     x0, ext_0007
L0093  ldr      x0, [x0, #0x508]
L0094  bl       ext_0002
L0095  adrp     x0, ext_0007
L0096  ldr      x0, [x0, #0x510]
L0097  bl       ext_0002
L0098  adrp     x0, ext_0007
L0099  ldr      x0, [x0, #0x518]
L0100  bl       ext_0002
L0101  adrp     x0, ext_0007
L0102  ldr      x0, [x0, #0x520]
L0103  bl       ext_0002
L0104  adrp     x0, ext_0007
L0105  ldr      x0, [x0, #0x528]
L0106  bl       ext_0002
L0107  adrp     x0, ext_0007
L0108  ldr      x0, [x0, #0x530]
L0109  bl       ext_0002
L0110  adrp     x0, ext_0014
L0111  ldr      x0, [x0, #0x3c8]
L0112  bl       ext_0002
L0113  adrp     x0, ext_0015
L0114  ldr      x0, [x0, #0xec8]
L0115  bl       ext_0002
L0116  adrp     x0, ext_0007
L0117  ldr      x0, [x0, #0x538]
L0118  bl       ext_0002
L0119  adrp     x0, ext_0007
L0120  ldr      x0, [x0, #0x540]
L0121  bl       ext_0002
L0122  adrp     x0, ext_0004
L0123  ldr      x0, [x0, #0xf98]
L0124  bl       ext_0002
L0125  adrp     x0, ext_0016
L0126  ldr      x0, [x0, #0x3e8]
L0127  bl       ext_0002
L0128  adrp     x0, ext_0017
L0129  ldr      x0, [x0, #0xb40]
L0130  bl       ext_0002
L0131  adrp     x0, ext_0004
L0132  ldr      x0, [x0, #0xfa0]
L0133  bl       ext_0002
L0134  adrp     x0, ext_0001
L0135  ldr      x0, [x0, #0x360]
L0136  bl       ext_0002
L0137  adrp     x0, ext_0007
L0138  ldr      x0, [x0, #0x548]
L0139  bl       ext_0002
L0140  adrp     x0, ext_0007
L0141  ldr      x0, [x0, #0x550]
L0142  bl       ext_0002
L0143  adrp     x0, ext_0007
L0144  ldr      x0, [x0, #0x558]
L0145  bl       ext_0002
L0146  adrp     x0, ext_0007
L0147  ldr      x0, [x0, #0x560]
L0148  bl       ext_0002
L0149  adrp     x0, ext_0007
L0150  ldr      x0, [x0, #0x568]
L0151  bl       ext_0002
L0152  adrp     x0, ext_0007
L0153  ldr      x0, [x0, #0x570]
L0154  bl       ext_0002
L0155  adrp     x0, ext_0007
L0156  ldr      x0, [x0, #0x578]
L0157  bl       ext_0002
L0158  adrp     x0, ext_0007
L0159  ldr      x0, [x0, #0x580]
L0160  bl       ext_0002
L0161  adrp     x0, ext_0007
L0162  ldr      x0, [x0, #0x588]
L0163  bl       ext_0002
L0164  adrp     x0, ext_0007
L0165  ldr      x0, [x0, #0x590]
L0166  bl       ext_0002
L0167  mov      w8, #1
L0168  strb     w8, [x21, #0xc13]
L0169  cbz      w20, L0186
L0170  adrp     x8, ext_0013
L0171  ldr      x8, [x8, #0x4d8]
L0172  ldr      x0, [x8]
L0173  bl       ext_0018
L0174  cbz      x0, L0922
L0175  adrp     x8, ext_0019
L0176  ldr      s0, [x8, #0x834]
L0177  mov      w1, w20
L0178  ldp      x19, x30, [sp, #0x50]
L0179  ldp      x21, x20, [sp, #0x40]
L0180  ldp      x23, x22, [sp, #0x30]
L0181  ldp      x25, x24, [sp, #0x20]
L0182  ldp      x27, x26, [sp, #0x10]
L0183  mov      x2, xzr
L0184  ldr      x28, [sp], #0x60
L0185  b        UIJumpMgr::JumpUIWithDelay@M11997
L0186  adrp     x25, ext_0006
L0187  ldr      x25, [x25, #0x560]
L0188  ldr      x0, [x25]
L0189  bl       ext_0020
L0190  cbz      x0, L0922
L0191  adrp     x20, ext_0008
L0192  adrp     x23, ext_0007
L0193  adrp     x24, ext_0005
L0194  ldrb     w8, [x0, #0xf0]
L0195  ldr      x20, [x20, #0x968]
L0196  ldr      x23, [x23, #0x528]
L0197  ldr      x24, [x24, #0xb28]
L0198  cbz      w8, L0244
L0199  ldr      x0, [x20]
L0200  adrp     x20, ext_0007
L0201  ldr      x20, [x20, #0x570]
L0202  bl       ext_0021
L0203  ldr      x8, [x23]
L0204  mov      x19, x0
L0205  ldr      w9, [x8, #0xe0]
L0206  cbnz     w9, L0210
L0207  mov      x0, x8
L0208  bl       ext_0022
L0209  ldr      x8, [x23]
L0210  ldr      x9, [x8, #0xb8]
L0211  ldr      x20, [x20]
L0212  ldr      x21, [x9, #0x18]
L0213  cbnz     x21, L0233
L0214  adrp     x21, ext_0007
L0215  ldr      w9, [x8, #0xe0]
L0216  ldr      x21, [x21, #0x4d0]
L0217  cbnz     w9, L0221
L0218  mov      x0, x8
L0219  bl       ext_0022
L0220  ldr      x8, [x23]
L0221  ldr      x8, [x8, #0xb8]
L0222  ldr      x0, [x24]
L0223  ldr      x22, [x8]
L0224  bl       ext_0023
L0225  ldr      x2, [x21]
L0226  mov      x1, x22
L0227  mov      x3, xzr
L0228  mov      x21, x0
L0229  bl       ext_0024
L0230  ldr      x8, [x23]
L0231  ldr      x8, [x8, #0xb8]
L0232  str      x21, [x8, #0x18]
L0233  cbz      x19, L0922
L0234  mov      x0, x19
L0235  mov      x1, x20
L0236  mov      x2, x21
L0237  mov      x3, xzr
L0238  bl       GameTimerMgr::CreateOnceFrameTimer@M2516
L0239  ldr      x0, [x25]
L0240  bl       ext_0020
L0241  cbz      x0, L0922
L0242  strb     wzr, [x0, #0xf0]
L0243  b        L0295
L0244  adrp     x25, ext_0009
L0245  ldr      x25, [x25, #0xf70]
L0246  ldr      x0, [x25]
L0247  bl       ext_0025
L0248  cbz      x0, L0922
L0249  ldrb     w8, [x0, #0x34]
L0250  cbz      w8, L0302
L0251  ldr      x0, [x20]
L0252  adrp     x20, ext_0007
L0253  ldr      x20, [x20, #0x560]
L0254  bl       ext_0021
L0255  ldr      x8, [x23]
L0256  mov      x19, x0
L0257  ldr      w9, [x8, #0xe0]
L0258  cbnz     w9, L0262
L0259  mov      x0, x8
L0260  bl       ext_0022
L0261  ldr      x8, [x23]
L0262  ldr      x9, [x8, #0xb8]
L0263  ldr      x20, [x20]
L0264  ldr      x21, [x9, #0x20]
L0265  cbnz     x21, L0285
L0266  adrp     x21, ext_0007
L0267  ldr      w9, [x8, #0xe0]
L0268  ldr      x21, [x21, #0x500]
L0269  cbnz     w9, L0273
L0270  mov      x0, x8
L0271  bl       ext_0022
L0272  ldr      x8, [x23]
L0273  ldr      x8, [x8, #0xb8]
L0274  ldr      x0, [x24]
L0275  ldr      x22, [x8]
L0276  bl       ext_0023
L0277  ldr      x2, [x21]
L0278  mov      x1, x22
L0279  mov      x3, xzr
L0280  mov      x21, x0
L0281  bl       ext_0024
L0282  ldr      x8, [x23]
L0283  ldr      x8, [x8, #0xb8]
L0284  str      x21, [x8, #0x20]
L0285  cbz      x19, L0922
L0286  mov      x0, x19
L0287  mov      x1, x20
L0288  mov      x2, x21
L0289  mov      x3, xzr
L0290  bl       GameTimerMgr::CreateOnceFrameTimer@M2516
L0291  ldr      x0, [x25]
L0292  bl       ext_0025
L0293  cbz      x0, L0922
L0294  strb     wzr, [x0, #0x34]
L0295  ldp      x19, x30, [sp, #0x50]
L0296  ldp      x21, x20, [sp, #0x40]
L0297  ldp      x23, x22, [sp, #0x30]
L0298  ldp      x25, x24, [sp, #0x20]
L0299  ldp      x27, x26, [sp, #0x10]
L0300  ldr      x28, [sp], #0x60
L0301  ret
L0302  adrp     x8, ext_0011
L0303  ldr      x8, [x8, #0x380]
L0304  ldr      x0, [x8]
L0305  bl       ext_0025
L0306  cbz      x0, L0922
L0307  mov      x1, xzr
L0308  bl       ExtractionFightDataMgr::IsExtractionBattle@M6673
L0309  tbz      w0, #0, L0364
L0310  adrp     x8, ext_0010
L0311  ldr      x8, [x8, #0xa0]
L0312  ldr      x0, [x8]
L0313  bl       ext_0025
L0314  cbz      x0, L0922
L0315  mov      x1, xzr
L0316  bl       ExtractionDataMgr::CheckSFEEntryOpen@M6607
L0317  tbz      w0, #0, L0364
L0318  adrp     x8, ext_0004
L0319  ldr      x8, [x8, #0x178]
L0320  ldr      x0, [x8]
L0321  bl       ext_0025
L0322  cbz      x0, L0922
L0323  mov      w1, #0x3c0
L0324  mov      w2, #1
L0325  mov      x3, xzr
L0326  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0327  tbz      w0, #0, L0364
L0328  ldr      x0, [x20]
L0329  adrp     x20, ext_0007
L0330  ldr      x20, [x20, #0x578]
L0331  bl       ext_0021
L0332  ldr      x8, [x23]
L0333  mov      x19, x0
L0334  ldr      w9, [x8, #0xe0]
L0335  cbnz     w9, L0339
L0336  mov      x0, x8
L0337  bl       ext_0022
L0338  ldr      x8, [x23]
L0339  ldr      x9, [x8, #0xb8]
L0340  ldr      x20, [x20]
L0341  ldr      x21, [x9, #0x28]
L0342  cbnz     x21, L0799
L0343  adrp     x21, ext_0007
L0344  ldr      w9, [x8, #0xe0]
L0345  ldr      x21, [x21, #0x508]
L0346  cbnz     w9, L0350
L0347  mov      x0, x8
L0348  bl       ext_0022
L0349  ldr      x8, [x23]
L0350  ldr      x8, [x8, #0xb8]
L0351  ldr      x0, [x24]
L0352  ldr      x22, [x8]
L0353  bl       ext_0023
L0354  ldr      x2, [x21]
L0355  mov      x1, x22
L0356  mov      x3, xzr
L0357  mov      x21, x0
L0358  bl       ext_0024
L0359  ldr      x8, [x23]
L0360  ldr      x8, [x8, #0xb8]
L0361  str      x21, [x8, #0x28]
L0362  cbnz     x19, L0800
L0363  b        L0922
L0364  ldr      x8, [x19, #0x10]
L0365  cbz      x8, L0295
L0366  ldr      x8, [x8, #0x10]
L0367  cbz      x8, L0922
L0368  ldr      w9, [x8, #0x40]
L0369  sub      w9, w9, #2
L0370  cmp      w9, #0x19
L0371  b.hi     L0295
L0372  adrp     x10, ext_0026
L0373  adrp     x21, ext_0015
L0374  adrp     x28, ext_0008
L0375  adrp     x27, ext_0012
L0376  adrp     x26, ext_0012
L0377  adrp     x22, ext_0007
L0378  adrp     x25, ext_0001
L0379  add      x10, x10, #0x1c4
L0380  ldr      x21, [x21, #0xec8]
L0381  ldr      x28, [x28, #0x5e0]
L0382  ldr      x27, [x27, #0x9f0]
L0383  ldr      x26, [x26, #0x9f8]
L0384  ldr      x22, [x22, #0x530]
L0385  ldr      x25, [x25, #0x3e8]
L0386  adr      x11, L0295
L0387  ldrh     w12, [x10, x9, lsl #1]
L0388  add      x11, x11, x12, lsl #2
L0389  adrp     x9, ext_0011
L0390  ldr      x9, [x9, #0x1c8]
L0391  br       x11
L0392  adrp     x20, ext_0003
L0393  adrp     x21, ext_0007
L0394  ldr      x20, [x20, #0x4c0]
L0395  ldr      x21, [x21, #0x4b8]
L0396  mov      x0, xzr
L0397  bl       UISys::get_Mgr@M26000
L0398  ldr      x8, [x20]
L0399  mov      x20, x0
L0400  mov      x0, x8
L0401  bl       ext_0023
L0402  ldr      x2, [x21]
L0403  mov      x1, x19
L0404  mov      x3, xzr
L0405  mov      x21, x0
L0406  bl       ext_0027
L0407  cbz      x20, L0922
L0408  adrp     x8, ext_0004
L0409  ldr      x8, [x8, #0xf98]
L0410  mov      w3, #1
L0411  mov      x0, x20
L0412  mov      x1, x21
L0413  ldr      x4, [x8]
L0414  b        L0819
L0415  ldr      x0, [x28]
L0416  ldr      w8, [x0, #0xe0]
L0417  cbnz     w8, L0419
L0418  bl       ext_0022
L0419  ldr      x0, [x27]
L0420  bl       ext_0028
L0421  cbz      x0, L0922
L0422  ldr      x8, [x0]
L0423  ldr      x1, [x26]
L0424  mov      x19, x0
L0425  ldrh     w9, [x8, #0x12e]
L0426  cbz      x9, L0435
L0427  ldr      x10, [x8, #0xb0]
L0428  add      x10, x10, #8
L0429  ldur     x11, [x10, #-8]
L0430  cmp      x11, x1
L0431  b.eq     L0832
L0432  subs     x9, x9, #1
L0433  add      x10, x10, #0x10
L0434  b.ne     L0429
L0435  mov      w2, #0x1f
L0436  mov      x0, x19
L0437  bl       ext_0029
L0438  b        L0836
L0439  ldr      x0, [x20]
L0440  adrp     x20, ext_0007
L0441  ldr      x20, [x20, #0x568]
L0442  bl       ext_0021
L0443  ldr      x8, [x23]
L0444  mov      x19, x0
L0445  ldr      w9, [x8, #0xe0]
L0446  cbnz     w9, L0450
L0447  mov      x0, x8
L0448  bl       ext_0022
L0449  ldr      x8, [x23]
L0450  ldr      x9, [x8, #0xb8]
L0451  ldr      x20, [x20]
L0452  ldr      x21, [x9, #0x58]
L0453  cbnz     x21, L0799
L0454  adrp     x21, ext_0007
L0455  ldr      w9, [x8, #0xe0]
L0456  ldr      x21, [x21, #0x4e8]
L0457  cbnz     w9, L0461
L0458  mov      x0, x8
L0459  bl       ext_0022
L0460  ldr      x8, [x23]
L0461  ldr      x8, [x8, #0xb8]
L0462  ldr      x0, [x24]
L0463  ldr      x22, [x8]
L0464  bl       ext_0023
L0465  ldr      x2, [x21]
L0466  mov      x1, x22
L0467  mov      x3, xzr
L0468  mov      x21, x0
L0469  bl       ext_0024
L0470  ldr      x8, [x23]
L0471  ldr      x8, [x8, #0xb8]
L0472  str      x21, [x8, #0x58]
L0473  cbnz     x19, L0800
L0474  b        L0922
L0475  mov      x0, xzr
L0476  bl       UISys::get_Mgr@M26000
L0477  cbz      x0, L0922
L0478  adrp     x8, ext_0004
L0479  ldr      x8, [x8, #0xfa0]
L0480  b        L0816
L0481  mov      x0, xzr
L0482  bl       UISys::get_Mgr@M26000
L0483  ldr      x8, [x23]
L0484  mov      x19, x0
L0485  ldr      w9, [x8, #0xe0]
L0486  cbnz     w9, L0490
L0487  mov      x0, x8
L0488  bl       ext_0022
L0489  ldr      x8, [x23]
L0490  ldr      x9, [x8, #0xb8]
L0491  ldr      x20, [x9, #0x30]
L0492  cbnz     x20, L0514
L0493  adrp     x22, ext_0004
L0494  adrp     x20, ext_0007
L0495  ldr      w9, [x8, #0xe0]
L0496  ldr      x22, [x22, #0xf38]
L0497  ldr      x20, [x20, #0x510]
L0498  cbnz     w9, L0502
L0499  mov      x0, x8
L0500  bl       ext_0022
L0501  ldr      x8, [x23]
L0502  ldr      x8, [x8, #0xb8]
L0503  ldr      x0, [x22]
L0504  ldr      x21, [x8]
L0505  bl       ext_0023
L0506  ldr      x2, [x20]
L0507  mov      x1, x21
L0508  mov      x3, xzr
L0509  mov      x20, x0
L0510  bl       ext_0027
L0511  ldr      x8, [x23]
L0512  ldr      x8, [x8, #0xb8]
L0513  str      x20, [x8, #0x30]
L0514  cbz      x19, L0922
L0515  adrp     x8, ext_0007
L0516  ldr      x8, [x8, #0x548]
L0517  mov      w3, #1
L0518  mov      x0, x19
L0519  mov      x1, x20
L0520  b        L0564
L0521  ldr      x0, [x20]
L0522  adrp     x20, ext_0007
L0523  ldr      x20, [x20, #0x588]
L0524  bl       ext_0021
L0525  ldr      x8, [x23]
L0526  mov      x19, x0
L0527  ldr      w9, [x8, #0xe0]
L0528  cbnz     w9, L0532
L0529  mov      x0, x8
L0530  bl       ext_0022
L0531  ldr      x8, [x23]
L0532  ldr      x9, [x8, #0xb8]
L0533  ldr      x20, [x20]
L0534  ldr      x21, [x9, #0x38]
L0535  cbnz     x21, L0799
L0536  adrp     x21, ext_0007
L0537  ldr      w9, [x8, #0xe0]
L0538  ldr      x21, [x21, #0x518]
L0539  cbnz     w9, L0543
L0540  mov      x0, x8
L0541  bl       ext_0022
L0542  ldr      x8, [x23]
L0543  ldr      x8, [x8, #0xb8]
L0544  ldr      x0, [x24]
L0545  ldr      x22, [x8]
L0546  bl       ext_0023
L0547  ldr      x2, [x21]
L0548  mov      x1, x22
L0549  mov      x3, xzr
L0550  mov      x21, x0
L0551  bl       ext_0024
L0552  ldr      x8, [x23]
L0553  ldr      x8, [x8, #0xb8]
L0554  str      x21, [x8, #0x38]
L0555  cbnz     x19, L0800
L0556  b        L0922
L0557  mov      x0, xzr
L0558  bl       UISys::get_Mgr@M26000
L0559  cbz      x0, L0922
L0560  adrp     x8, ext_0001
L0561  ldr      x8, [x8, #0x360]
L0562  mov      w3, #1
L0563  mov      x1, xzr
L0564  ldr      x4, [x8]
L0565  ldp      x19, x30, [sp, #0x50]
L0566  ldp      x21, x20, [sp, #0x40]
L0567  ldp      x23, x22, [sp, #0x30]
L0568  ldp      x25, x24, [sp, #0x20]
L0569  ldp      x27, x26, [sp, #0x10]
L0570  mov      w2, wzr
L0571  ldr      x28, [sp], #0x60
L0572  b        ext_0030
L0573  ldr      x0, [x20]
L0574  adrp     x21, ext_0007
L0575  ldr      x21, [x21, #0x4c0]
L0576  bl       ext_0021
L0577  ldr      x8, [x24]
L0578  mov      x20, x0
L0579  mov      x0, x8
L0580  bl       ext_0023
L0581  ldr      x2, [x21]
L0582  mov      x1, x19
L0583  mov      x3, xzr
L0584  mov      x21, x0
L0585  bl       ext_0024
L0586  cbz      x20, L0922
L0587  adrp     x8, ext_0007
L0588  ldr      x8, [x8, #0x590]
L0589  b        L0762
L0590  ldr      x0, [x9]
L0591  bl       ext_0025
L0592  cbz      x0, L0922
L0593  mov      x1, xzr
L0594  bl       AssociationDataMgr::IsJoinAssociation@M3105
L0595  tbz      w0, #0, L0295
L0596  mov      x0, xzr
L0597  bl       UISys::get_Mgr@M26000
L0598  ldr      x8, [x23]
L0599  mov      x19, x0
L0600  ldr      w9, [x8, #0xe0]
L0601  cbnz     w9, L0605
L0602  mov      x0, x8
L0603  bl       ext_0022
L0604  ldr      x8, [x23]
L0605  ldr      x9, [x8, #0xb8]
L0606  ldr      x20, [x9, #0x40]
L0607  cbz      x20, L0855
L0608  cbnz     x19, L0875
L0609  b        L0922
L0610  ldr      x0, [x20]
L0611  adrp     x20, ext_0007
L0612  ldr      x20, [x20, #0x558]
L0613  bl       ext_0021
L0614  ldr      x8, [x23]
L0615  mov      x19, x0
L0616  ldr      w9, [x8, #0xe0]
L0617  cbnz     w9, L0621
L0618  mov      x0, x8
L0619  bl       ext_0022
L0620  ldr      x8, [x23]
L0621  ldr      x9, [x8, #0xb8]
L0622  ldr      x20, [x20]
L0623  ldr      x21, [x9, #0x48]
L0624  cbnz     x21, L0799
L0625  adrp     x21, ext_0007
L0626  ldr      w9, [x8, #0xe0]
L0627  ldr      x21, [x21, #0x4d8]
L0628  cbnz     w9, L0632
L0629  mov      x0, x8
L0630  bl       ext_0022
L0631  ldr      x8, [x23]
L0632  ldr      x8, [x8, #0xb8]
L0633  ldr      x0, [x24]
L0634  ldr      x22, [x8]
L0635  bl       ext_0023
L0636  ldr      x2, [x21]
L0637  mov      x1, x22
L0638  mov      x3, xzr
L0639  mov      x21, x0
L0640  bl       ext_0024
L0641  ldr      x8, [x23]
L0642  ldr      x8, [x8, #0xb8]
L0643  str      x21, [x8, #0x48]
L0644  cbnz     x19, L0800
L0645  b        L0922
L0646  mov      x0, xzr
L0647  bl       UISys::get_Mgr@M26000
L0648  cbz      x0, L0922
L0649  adrp     x8, ext_0007
L0650  ldr      x8, [x8, #0x538]
L0651  b        L0816
L0652  mov      x0, xzr
L0653  bl       UISys::get_Mgr@M26000
L0654  cbz      x0, L0922
L0655  adrp     x8, ext_0014
L0656  ldr      x8, [x8, #0x3c8]
L0657  b        L0816
L0658  ldr      x0, [x9]
L0659  bl       ext_0025
L0660  cbz      x0, L0922
L0661  mov      x1, xzr
L0662  bl       AssociationDataMgr::IsJoinAssociation@M3105
L0663  tbz      w0, #0, L0295
L0664  ldr      x0, [x28]
L0665  ldr      w8, [x0, #0xe0]
L0666  cbnz     w8, L0668
L0667  bl       ext_0022
L0668  ldr      x0, [x27]
L0669  bl       ext_0028
L0670  cbz      x0, L0922
L0671  ldr      x8, [x0]
L0672  ldr      x1, [x26]
L0673  mov      x19, x0
L0674  ldrh     w9, [x8, #0x12e]
L0675  cbz      x9, L0684
L0676  ldr      x10, [x8, #0xb0]
L0677  add      x10, x10, #8
L0678  ldur     x11, [x10, #-8]
L0679  cmp      x11, x1
L0680  b.eq     L0880
L0681  subs     x9, x9, #1
L0682  add      x10, x10, #0x10
L0683  b.ne     L0678
L0684  mov      w2, #0x17
L0685  b        L0436
L0686  ldr      x8, [x8, #0x18]
L0687  cbz      x8, L0295
L0688  adrp     x8, ext_0006
L0689  ldr      x8, [x8, #0xdd0]
L0690  ldr      x0, [x8]
L0691  bl       ext_0025
L0692  ldr      x8, [x19, #0x10]
L0693  cbz      x8, L0922
L0694  ldr      x8, [x8, #0x10]
L0695  cbz      x8, L0922
L0696  ldr      x8, [x8, #0x18]
L0697  cbz      x8, L0922
L0698  cbz      x0, L0922
L0699  ldr      w1, [x8, #0x10]
L0700  mov      x2, xzr
L0701  bl       ActivityWorldBossDataMgr::GetActivityTypeByLevelID@M2737
L0702  cmp      w0, #0xc9
L0703  b.le     L0845
L0704  cmp      w0, #0xea
L0705  b.eq     L0883
L0706  cmp      w0, #0x179
L0707  b.ne     L0295
L0708  mov      x0, xzr
L0709  bl       UISys::get_Mgr@M26000
L0710  ldr      x8, [x23]
L0711  mov      x19, x0
L0712  ldr      w9, [x8, #0xe0]
L0713  cbnz     w9, L0717
L0714  mov      x0, x8
L0715  bl       ext_0022
L0716  ldr      x8, [x23]
L0717  ldr      x9, [x8, #0xb8]
L0718  ldr      x20, [x9, #0x68]
L0719  cbnz     x20, L0743
L0720  adrp     x24, ext_0001
L0721  adrp     x20, ext_0007
L0722  ldr      w9, [x8, #0xe0]
L0723  ldr      x24, [x24, #0x688]
L0724  ldr      x20, [x20, #0x4f8]
L0725  mov      x22, x21
L0726  cbnz     w9, L0730
L0727  mov      x0, x8
L0728  bl       ext_0022
L0729  ldr      x8, [x23]
L0730  ldr      x8, [x8, #0xb8]
L0731  ldr      x0, [x24]
L0732  ldr      x21, [x8]
L0733  bl       ext_0023
L0734  ldr      x2, [x20]
L0735  mov      x1, x21
L0736  mov      x3, xzr
L0737  mov      x20, x0
L0738  bl       ext_0027
L0739  ldr      x8, [x23]
L0740  mov      x21, x22
L0741  ldr      x8, [x8, #0xb8]
L0742  str      x20, [x8, #0x68]
L0743  cbz      x19, L0922
L0744  ldr      x4, [x21]
L0745  b        L0876
L0746  ldr      x0, [x20]
L0747  adrp     x21, ext_0007
L0748  ldr      x21, [x21, #0x4c8]
L0749  bl       ext_0021
L0750  ldr      x8, [x24]
L0751  mov      x20, x0
L0752  mov      x0, x8
L0753  bl       ext_0023
L0754  ldr      x2, [x21]
L0755  mov      x1, x19
L0756  mov      x3, xzr
L0757  mov      x21, x0
L0758  bl       ext_0024
L0759  cbz      x20, L0922
L0760  adrp     x8, ext_0007
L0761  ldr      x8, [x8, #0x550]
L0762  ldr      x1, [x8]
L0763  mov      x0, x20
L0764  b        L0802
L0765  ldr      x0, [x20]
L0766  adrp     x20, ext_0007
L0767  ldr      x20, [x20, #0x580]
L0768  bl       ext_0021
L0769  ldr      x8, [x23]
L0770  mov      x19, x0
L0771  ldr      w9, [x8, #0xe0]
L0772  cbnz     w9, L0776
L0773  mov      x0, x8
L0774  bl       ext_0022
L0775  ldr      x8, [x23]
L0776  ldr      x9, [x8, #0xb8]
L0777  ldr      x20, [x20]
L0778  ldr      x21, [x9, #0x50]
L0779  cbnz     x21, L0799
L0780  adrp     x21, ext_0007
L0781  ldr      w9, [x8, #0xe0]
L0782  ldr      x21, [x21, #0x4e0]
L0783  cbnz     w9, L0787
L0784  mov      x0, x8
L0785  bl       ext_0022
L0786  ldr      x8, [x23]
L0787  ldr      x8, [x8, #0xb8]
L0788  ldr      x0, [x24]
L0789  ldr      x22, [x8]
L0790  bl       ext_0023
L0791  ldr      x2, [x21]
L0792  mov      x1, x22
L0793  mov      x3, xzr
L0794  mov      x21, x0
L0795  bl       ext_0024
L0796  ldr      x8, [x23]
L0797  ldr      x8, [x8, #0xb8]
L0798  str      x21, [x8, #0x50]
L0799  cbz      x19, L0922
L0800  mov      x0, x19
L0801  mov      x1, x20
L0802  mov      x2, x21
L0803  ldp      x19, x30, [sp, #0x50]
L0804  ldp      x21, x20, [sp, #0x40]
L0805  ldp      x23, x22, [sp, #0x30]
L0806  ldp      x25, x24, [sp, #0x20]
L0807  ldp      x27, x26, [sp, #0x10]
L0808  mov      x3, xzr
L0809  ldr      x28, [sp], #0x60
L0810  b        GameTimerMgr::CreateOnceFrameTimer@M2516
L0811  mov      x0, xzr
L0812  bl       UISys::get_Mgr@M26000
L0813  cbz      x0, L0922
L0814  adrp     x8, ext_0007
L0815  ldr      x8, [x8, #0x540]
L0816  ldr      x4, [x8]
L0817  mov      w3, #1
L0818  mov      x1, xzr
L0819  ldp      x19, x30, [sp, #0x50]
L0820  ldp      x21, x20, [sp, #0x40]
L0821  ldp      x23, x22, [sp, #0x30]
L0822  ldp      x25, x24, [sp, #0x20]
L0823  ldp      x27, x26, [sp, #0x10]
L0824  mov      w2, wzr
L0825  ldr      x28, [sp], #0x60
L0826  b        ext_0031
L0827  mov      x0, xzr
L0828  bl       UISys::get_Mgr@M26000
L0829  cbz      x0, L0922
L0830  ldr      x4, [x21]
L0831  b        L0817
L0832  ldr      w9, [x10]
L0833  add      w9, w9, #0x1f
L0834  add      x8, x8, w9, sxtw #4
L0835  add      x0, x8, #0x138
L0836  ldp      x2, x1, [x0]
L0837  mov      x0, x19
L0838  ldp      x19, x30, [sp, #0x50]
L0839  ldp      x21, x20, [sp, #0x40]
L0840  ldp      x23, x22, [sp, #0x30]
L0841  ldp      x25, x24, [sp, #0x20]
L0842  ldp      x27, x26, [sp, #0x10]
L0843  ldr      x28, [sp], #0x60
L0844  br       x2
L0845  cmp      w0, #0xa8
L0846  b.eq     L0916
L0847  cmp      w0, #0xc9
L0848  b.ne     L0295
L0849  mov      x0, xzr
L0850  bl       UISys::get_Mgr@M26000
L0851  cbz      x0, L0922
L0852  adrp     x8, ext_0016
L0853  ldr      x8, [x8, #0x3e8]
L0854  b        L0816
L0855  adrp     x20, ext_0007
L0856  ldr      w9, [x8, #0xe0]
L0857  ldr      x20, [x20, #0x520]
L0858  cbnz     w9, L0862
L0859  mov      x0, x8
L0860  bl       ext_0022
L0861  ldr      x8, [x23]
L0862  ldr      x8, [x8, #0xb8]
L0863  ldr      x0, [x25]
L0864  ldr      x21, [x8]
L0865  bl       ext_0023
L0866  ldr      x2, [x20]
L0867  mov      x1, x21
L0868  mov      x3, xzr
L0869  mov      x20, x0
L0870  bl       ext_0027
L0871  ldr      x8, [x23]
L0872  ldr      x8, [x8, #0xb8]
L0873  str      x20, [x8, #0x40]
L0874  cbz      x19, L0922
L0875  ldr      x4, [x22]
L0876  mov      w3, #1
L0877  mov      x0, x19
L0878  mov      x1, x20
L0879  b        L0819
L0880  ldr      w9, [x10]
L0881  add      w9, w9, #0x17
L0882  b        L0834
L0883  mov      x0, xzr
L0884  bl       UISys::get_Mgr@M26000
L0885  ldr      x8, [x23]
L0886  mov      x19, x0
L0887  ldr      w9, [x8, #0xe0]
L0888  cbnz     w9, L0892
L0889  mov      x0, x8
L0890  bl       ext_0022
L0891  ldr      x8, [x23]
L0892  ldr      x9, [x8, #0xb8]
L0893  ldr      x20, [x9, #0x60]
L0894  cbnz     x20, L0608
L0895  adrp     x20, ext_0007
L0896  ldr      w9, [x8, #0xe0]
L0897  ldr      x20, [x20, #0x4f0]
L0898  cbnz     w9, L0902
L0899  mov      x0, x8
L0900  bl       ext_0022
L0901  ldr      x8, [x23]
L0902  ldr      x8, [x8, #0xb8]
L0903  ldr      x0, [x25]
L0904  ldr      x21, [x8]
L0905  bl       ext_0023
L0906  ldr      x2, [x20]
L0907  mov      x1, x21
L0908  mov      x3, xzr
L0909  mov      x20, x0
L0910  bl       ext_0027
L0911  ldr      x8, [x23]
L0912  ldr      x8, [x8, #0xb8]
L0913  str      x20, [x8, #0x60]
L0914  cbnz     x19, L0875
L0915  b        L0922
L0916  mov      x0, xzr
L0917  bl       UISys::get_Mgr@M26000
L0918  cbz      x0, L0922
L0919  adrp     x8, ext_0017
L0920  ldr      x8, [x8, #0xb40]
L0921  b        L0816
L0922  bl       ext_0032
