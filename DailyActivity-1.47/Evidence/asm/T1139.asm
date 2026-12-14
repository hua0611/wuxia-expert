; 12280  C4Game.UpPoolNetMgr::NotifyLoginActCfg
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x53a]
L0007  ldr      x21, [x21, #0x2c0]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0065
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0x140]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0005
L0016  ldr      x0, [x0, #0xbb8]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0006
L0019  ldr      x0, [x0, #0x1f0]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0x2c0]
L0023  bl       ext_0004
L0024  adrp     x0, ext_0006
L0025  ldr      x0, [x0, #0x7b0]
L0026  bl       ext_0004
L0027  adrp     x0, ext_0007
L0028  ldr      x0, [x0, #0xc80]
L0029  bl       ext_0004
L0030  adrp     x0, ext_0008
L0031  ldr      x0, [x0, #0xaa0]
L0032  bl       ext_0004
L0033  adrp     x0, ext_0007
L0034  ldr      x0, [x0, #0xd08]
L0035  bl       ext_0004
L0036  adrp     x0, ext_0007
L0037  ldr      x0, [x0, #0xd10]
L0038  bl       ext_0004
L0039  adrp     x0, ext_0003
L0040  ldr      x0, [x0, #0x398]
L0041  bl       ext_0004
L0042  adrp     x0, ext_0003
L0043  ldr      x0, [x0, #0x260]
L0044  bl       ext_0004
L0045  adrp     x0, ext_0009
L0046  ldr      x0, [x0, #0xf70]
L0047  bl       ext_0004
L0048  adrp     x0, ext_0003
L0049  ldr      x0, [x0, #0x418]
L0050  bl       ext_0004
L0051  adrp     x0, ext_0005
L0052  ldr      x0, [x0, #0xbc0]
L0053  bl       ext_0004
L0054  adrp     x0, ext_0003
L0055  ldr      x0, [x0, #0x568]
L0056  bl       ext_0004
L0057  adrp     x0, ext_0010
L0058  ldr      x0, [x0, #0x998]
L0059  bl       ext_0004
L0060  adrp     x0, ext_0002
L0061  ldr      x0, [x0, #0xe08]
L0062  bl       ext_0004
L0063  mov      w8, #1
L0064  strb     w8, [x23, #0x53a]
L0065  ldr      x0, [x22]
L0066  adrp     x22, ext_0010
L0067  ldr      x21, [x21]
L0068  ldr      w8, [x0, #0xe0]
L0069  ldr      x22, [x22, #0x998]
L0070  cbnz     w8, L0072
L0071  bl       ext_0011
L0072  mov      x0, x21
L0073  mov      x1, xzr
L0074  bl       ext_0012
L0075  ldr      x8, [x22]
L0076  mov      x21, x0
L0077  ldr      w9, [x8, #0xe0]
L0078  cbnz     w9, L0081
L0079  mov      x0, x8
L0080  bl       ext_0011
L0081  mov      w0, w20
L0082  mov      x1, x19
L0083  mov      x2, x21
L0084  mov      x3, xzr
L0085  bl       DodUtil::CheckHaveError@M2462
L0086  tbnz     w0, #0, L0110
L0087  cbz      x19, L0330
L0088  ldr      x8, [x19, #0x18]
L0089  cbz      x8, L0330
L0090  ldr      x19, [x8, #0x16e0]
L0091  cbz      x19, L0110
L0092  adrp     x20, ext_0006
L0093  ldr      x20, [x20, #0x7b0]
L0094  ldr      x0, [x20]
L0095  bl       ext_0013
L0096  cbz      x0, L0330
L0097  ldr      w1, [x19, #0x10]
L0098  mov      x2, xzr
L0099  bl       NormalPoolSaleDataMgr::IsNormalPool@M9078
L0100  tbz      w0, #0, L0114
L0101  ldr      x0, [x20]
L0102  bl       ext_0013
L0103  cbz      x0, L0330
L0104  mov      x1, x19
L0105  ldp      x19, x30, [sp, #0x20]
L0106  ldp      x21, x20, [sp, #0x10]
L0107  mov      x2, xzr
L0108  ldp      x23, x22, [sp], #0x30
L0109  b        NormalPoolSaleDataMgr::UpdateCfg@M9083
L0110  ldp      x19, x30, [sp, #0x20]
L0111  ldp      x21, x20, [sp, #0x10]
L0112  ldp      x23, x22, [sp], #0x30
L0113  ret
L0114  ldr      w8, [x19, #0x10]
L0115  adrp     x9, ext_0005
L0116  ldr      x9, [x9, #0xbb8]
L0117  cmp      w8, #0xc9
L0118  b.gt     L0142
L0119  adrp     x10, ext_0007
L0120  ldr      x10, [x10, #0xd08]
L0121  cmp      w8, #0x8c
L0122  b.le     L0163
L0123  cmp      w8, #0xa8
L0124  b.gt     L0184
L0125  cmp      w8, #0x8d
L0126  b.eq     L0221
L0127  cmp      w8, #0x94
L0128  b.eq     L0245
L0129  cmp      w8, #0xa0
L0130  b.ne     L0320
L0131  adrp     x8, ext_0003
L0132  ldr      x8, [x8, #0x568]
L0133  ldr      x0, [x8]
L0134  bl       ext_0013
L0135  cbz      x0, L0330
L0136  mov      x1, x19
L0137  ldp      x19, x30, [sp, #0x20]
L0138  ldp      x21, x20, [sp, #0x10]
L0139  mov      x2, xzr
L0140  ldp      x23, x22, [sp], #0x30
L0141  b        MidAutumnFestivalActDataMgr::UpdateBattlePassConfig@M8509
L0142  cmp      w8, #0x11c
L0143  b.le     L0172
L0144  cmp      w8, #0x15a
L0145  b.gt     L0191
L0146  cmp      w8, #0x11d
L0147  b.eq     L0256
L0148  cmp      w8, #0x138
L0149  b.eq     L0267
L0150  cmp      w8, #0x14b
L0151  b.ne     L0320
L0152  adrp     x8, ext_0009
L0153  ldr      x8, [x8, #0xf70]
L0154  ldr      x0, [x8]
L0155  bl       ext_0013
L0156  cbz      x0, L0330
L0157  mov      x1, x19
L0158  ldp      x19, x30, [sp, #0x20]
L0159  ldp      x21, x20, [sp, #0x10]
L0160  mov      x2, xzr
L0161  ldp      x23, x22, [sp], #0x30
L0162  b        AncientTreasureDataMgr::UpdateBattlePassConfig@M2951
L0163  cmp      w8, #0x6a
L0164  b.le     L0232
L0165  cmp      w8, #0x6b
L0166  b.eq     L0278
L0167  cmp      w8, #0x74
L0168  b.eq     L0289
L0169  cmp      w8, #0x85
L0170  b.eq     L0212
L0171  b        L0320
L0172  sub      w10, w8, #0xec
L0173  cmp      w10, #3
L0174  b.hs     L0208
L0175  ldr      x0, [x9]
L0176  bl       ext_0014
L0177  cbz      x0, L0330
L0178  mov      x1, x19
L0179  ldp      x19, x30, [sp, #0x20]
L0180  ldp      x21, x20, [sp, #0x10]
L0181  mov      x2, xzr
L0182  ldp      x23, x22, [sp], #0x30
L0183  b        WelfareDataMgr::UpdatNewFirstLoginActCfg@M14519
L0184  cmp      w8, #0xa9
L0185  b.eq     L0221
L0186  cmp      w8, #0xb2
L0187  b.eq     L0212
L0188  cmp      w8, #0xc1
L0189  b.eq     L0236
L0190  b        L0320
L0191  cmp      w8, #0x15b
L0192  b.eq     L0300
L0193  cmp      w8, #0x17c
L0194  b.eq     L0221
L0195  cmp      w8, #0x195
L0196  b.ne     L0320
L0197  adrp     x8, ext_0007
L0198  ldr      x8, [x8, #0xd10]
L0199  ldr      x0, [x8]
L0200  bl       ext_0013
L0201  cbz      x0, L0330
L0202  mov      x1, x19
L0203  ldp      x19, x30, [sp, #0x20]
L0204  ldp      x21, x20, [sp, #0x10]
L0205  mov      x2, xzr
L0206  ldp      x23, x22, [sp], #0x30
L0207  b        ProgressiveWheelDataMgr::UpdatePassCfg@M13907
L0208  cmp      w8, #0xca
L0209  b.eq     L0221
L0210  cmp      w8, #0xd3
L0211  b.ne     L0320
L0212  ldr      x0, [x9]
L0213  bl       ext_0014
L0214  cbz      x0, L0330
L0215  mov      x1, x19
L0216  ldp      x19, x30, [sp, #0x20]
L0217  ldp      x21, x20, [sp, #0x10]
L0218  mov      x2, xzr
L0219  ldp      x23, x22, [sp], #0x30
L0220  b        WelfareDataMgr::UpdateLinkageLoginActCfg@M14509
L0221  adrp     x8, ext_0006
L0222  ldr      x8, [x8, #0x1f0]
L0223  ldr      x0, [x8]
L0224  bl       ext_0014
L0225  cbz      x0, L0330
L0226  mov      x1, x19
L0227  ldp      x19, x30, [sp, #0x20]
L0228  ldp      x21, x20, [sp, #0x10]
L0229  mov      x2, xzr
L0230  ldp      x23, x22, [sp], #0x30
L0231  b        BladesOfTheGuardiansActDataMgr::UpdateCfg@M12929
L0232  cmp      w8, #0x38
L0233  b.eq     L0311
L0234  cmp      w8, #0x67
L0235  b.ne     L0320
L0236  ldr      x0, [x10]
L0237  bl       ext_0013
L0238  cbz      x0, L0330
L0239  mov      x1, x19
L0240  ldp      x19, x30, [sp, #0x20]
L0241  ldp      x21, x20, [sp, #0x10]
L0242  mov      x2, xzr
L0243  ldp      x23, x22, [sp], #0x30
L0244  b        FaBaoUpPoolDataMgr::UpdateLoginActCfg@M6887
L0245  adrp     x8, ext_0007
L0246  ldr      x8, [x8, #0xc80]
L0247  ldr      x0, [x8]
L0248  bl       ext_0013
L0249  cbz      x0, L0330
L0250  mov      x1, x19
L0251  ldp      x19, x30, [sp, #0x20]
L0252  ldp      x21, x20, [sp, #0x10]
L0253  mov      x2, xzr
L0254  ldp      x23, x22, [sp], #0x30
L0255  b        XianJunBaoKuDataMgr::UpdateBattlePassConfig@M15066
L0256  adrp     x8, ext_0008
L0257  ldr      x8, [x8, #0xaa0]
L0258  ldr      x0, [x8]
L0259  bl       ext_0013
L0260  cbz      x0, L0330
L0261  mov      x1, x19
L0262  ldp      x19, x30, [sp, #0x20]
L0263  ldp      x21, x20, [sp, #0x10]
L0264  mov      x2, xzr
L0265  ldp      x23, x22, [sp], #0x30
L0266  b        EnChouLuDataMgr::UpdateBattlePassConfig@M5798
L0267  adrp     x8, ext_0003
L0268  ldr      x8, [x8, #0x418]
L0269  ldr      x0, [x8]
L0270  bl       ext_0013
L0271  cbz      x0, L0330
L0272  mov      x1, x19
L0273  ldp      x19, x30, [sp, #0x20]
L0274  ldp      x21, x20, [sp, #0x10]
L0275  mov      x2, xzr
L0276  ldp      x23, x22, [sp], #0x30
L0277  b        WuHuaTianBaoDataMgr::UpdateBattlePassConfig@M14886
L0278  adrp     x8, ext_0003
L0279  ldr      x8, [x8, #0x140]
L0280  ldr      x0, [x8]
L0281  bl       ext_0014
L0282  cbz      x0, L0330
L0283  mov      x1, x19
L0284  ldp      x19, x30, [sp, #0x20]
L0285  ldp      x21, x20, [sp, #0x10]
L0286  mov      x2, xzr
L0287  ldp      x23, x22, [sp], #0x30
L0288  b        MonopolyActDataMgr::UpdateBattlePassConfig@M13394
L0289  adrp     x8, ext_0003
L0290  ldr      x8, [x8, #0x260]
L0291  ldr      x0, [x8]
L0292  bl       ext_0013
L0293  cbz      x0, L0330
L0294  mov      x1, x19
L0295  ldp      x19, x30, [sp, #0x20]
L0296  ldp      x21, x20, [sp, #0x10]
L0297  mov      x2, xzr
L0298  ldp      x23, x22, [sp], #0x30
L0299  b        PeakActDataMgr::UpdateBattlePassConfig@M13749
L0300  adrp     x8, ext_0003
L0301  ldr      x8, [x8, #0x398]
L0302  ldr      x0, [x8]
L0303  bl       ext_0013
L0304  cbz      x0, L0330
L0305  mov      x1, x19
L0306  ldp      x19, x30, [sp, #0x20]
L0307  ldp      x21, x20, [sp, #0x10]
L0308  mov      x2, xzr
L0309  ldp      x23, x22, [sp], #0x30
L0310  b        SpCheatsDataMgr::UpdateBattlePassConfig@M11077
L0311  ldr      x0, [x9]
L0312  bl       ext_0014
L0313  cbz      x0, L0330
L0314  mov      x1, x19
L0315  ldp      x19, x30, [sp, #0x20]
L0316  ldp      x21, x20, [sp, #0x10]
L0317  mov      x2, xzr
L0318  ldp      x23, x22, [sp], #0x30
L0319  b        WelfareDataMgr::UpdateSevenDayLoginActCfg@M14298
L0320  adrp     x8, ext_0005
L0321  ldr      x8, [x8, #0xbc0]
L0322  ldr      x0, [x8]
L0323  bl       ext_0013
L0324  cbz      x0, L0330
L0325  mov      x1, x19
L0326  ldp      x19, x30, [sp, #0x20]
L0327  ldp      x21, x20, [sp, #0x10]
L0328  ldp      x23, x22, [sp], #0x30
L0329  b        UpPoolDataMgr::UpdateLoginActCfg@M12236
L0330  bl       ext_0015

; 12281  C4Game.UpPoolNetMgr::NotifyLoginActData
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x53b]
L0007  ldr      x21, [x21, #0x2c8]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0065
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0x140]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0005
L0016  ldr      x0, [x0, #0xbb8]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0006
L0019  ldr      x0, [x0, #0x1f0]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0x2c8]
L0023  bl       ext_0004
L0024  adrp     x0, ext_0006
L0025  ldr      x0, [x0, #0x7b0]
L0026  bl       ext_0004
L0027  adrp     x0, ext_0007
L0028  ldr      x0, [x0, #0xc80]
L0029  bl       ext_0004
L0030  adrp     x0, ext_0008
L0031  ldr      x0, [x0, #0xaa0]
L0032  bl       ext_0004
L0033  adrp     x0, ext_0007
L0034  ldr      x0, [x0, #0xd08]
L0035  bl       ext_0004
L0036  adrp     x0, ext_0007
L0037  ldr      x0, [x0, #0xd10]
L0038  bl       ext_0004
L0039  adrp     x0, ext_0003
L0040  ldr      x0, [x0, #0x398]
L0041  bl       ext_0004
L0042  adrp     x0, ext_0003
L0043  ldr      x0, [x0, #0x260]
L0044  bl       ext_0004
L0045  adrp     x0, ext_0009
L0046  ldr      x0, [x0, #0xf70]
L0047  bl       ext_0004
L0048  adrp     x0, ext_0003
L0049  ldr      x0, [x0, #0x418]
L0050  bl       ext_0004
L0051  adrp     x0, ext_0005
L0052  ldr      x0, [x0, #0xbc0]
L0053  bl       ext_0004
L0054  adrp     x0, ext_0003
L0055  ldr      x0, [x0, #0x568]
L0056  bl       ext_0004
L0057  adrp     x0, ext_0010
L0058  ldr      x0, [x0, #0x998]
L0059  bl       ext_0004
L0060  adrp     x0, ext_0002
L0061  ldr      x0, [x0, #0xe08]
L0062  bl       ext_0004
L0063  mov      w8, #1
L0064  strb     w8, [x23, #0x53b]
L0065  ldr      x0, [x22]
L0066  adrp     x22, ext_0010
L0067  ldr      x21, [x21]
L0068  ldr      w8, [x0, #0xe0]
L0069  ldr      x22, [x22, #0x998]
L0070  cbnz     w8, L0072
L0071  bl       ext_0011
L0072  mov      x0, x21
L0073  mov      x1, xzr
L0074  bl       ext_0012
L0075  ldr      x8, [x22]
L0076  mov      x21, x0
L0077  ldr      w9, [x8, #0xe0]
L0078  cbnz     w9, L0081
L0079  mov      x0, x8
L0080  bl       ext_0011
L0081  mov      w0, w20
L0082  mov      x1, x19
L0083  mov      x2, x21
L0084  mov      x3, xzr
L0085  bl       DodUtil::CheckHaveError@M2462
L0086  tbnz     w0, #0, L0110
L0087  cbz      x19, L0330
L0088  ldr      x8, [x19, #0x18]
L0089  cbz      x8, L0330
L0090  ldr      x19, [x8, #0x16e8]
L0091  cbz      x19, L0110
L0092  adrp     x20, ext_0006
L0093  ldr      x20, [x20, #0x7b0]
L0094  ldr      x0, [x20]
L0095  bl       ext_0013
L0096  cbz      x0, L0330
L0097  ldr      w1, [x19, #0x10]
L0098  mov      x2, xzr
L0099  bl       NormalPoolSaleDataMgr::IsNormalPool@M9078
L0100  tbz      w0, #0, L0114
L0101  ldr      x0, [x20]
L0102  bl       ext_0013
L0103  cbz      x0, L0330
L0104  mov      x1, x19
L0105  ldp      x19, x30, [sp, #0x20]
L0106  ldp      x21, x20, [sp, #0x10]
L0107  mov      x2, xzr
L0108  ldp      x23, x22, [sp], #0x30
L0109  b        NormalPoolSaleDataMgr::UpdateData@M9084
L0110  ldp      x19, x30, [sp, #0x20]
L0111  ldp      x21, x20, [sp, #0x10]
L0112  ldp      x23, x22, [sp], #0x30
L0113  ret
L0114  ldr      w8, [x19, #0x10]
L0115  adrp     x9, ext_0005
L0116  ldr      x9, [x9, #0xbb8]
L0117  cmp      w8, #0xc9
L0118  b.gt     L0140
L0119  cmp      w8, #0x8c
L0120  b.le     L0161
L0121  cmp      w8, #0xa8
L0122  b.gt     L0182
L0123  cmp      w8, #0x8d
L0124  b.eq     L0219
L0125  cmp      w8, #0x94
L0126  b.eq     L0245
L0127  cmp      w8, #0xa0
L0128  b.ne     L0320
L0129  adrp     x8, ext_0003
L0130  ldr      x8, [x8, #0x568]
L0131  ldr      x0, [x8]
L0132  bl       ext_0013
L0133  cbz      x0, L0330
L0134  mov      x1, x19
L0135  ldp      x19, x30, [sp, #0x20]
L0136  ldp      x21, x20, [sp, #0x10]
L0137  mov      x2, xzr
L0138  ldp      x23, x22, [sp], #0x30
L0139  b        MidAutumnFestivalActDataMgr::UpdateBattlePassData@M8510
L0140  cmp      w8, #0x11c
L0141  b.le     L0170
L0142  cmp      w8, #0x15a
L0143  b.gt     L0189
L0144  cmp      w8, #0x11d
L0145  b.eq     L0256
L0146  cmp      w8, #0x138
L0147  b.eq     L0267
L0148  cmp      w8, #0x14b
L0149  b.ne     L0320
L0150  adrp     x8, ext_0009
L0151  ldr      x8, [x8, #0xf70]
L0152  ldr      x0, [x8]
L0153  bl       ext_0013
L0154  cbz      x0, L0330
L0155  mov      x1, x19
L0156  ldp      x19, x30, [sp, #0x20]
L0157  ldp      x21, x20, [sp, #0x10]
L0158  mov      x2, xzr
L0159  ldp      x23, x22, [sp], #0x30
L0160  b        AncientTreasureDataMgr::UpdateBattlePassData@M2952
L0161  cmp      w8, #0x6a
L0162  b.le     L0230
L0163  cmp      w8, #0x6b
L0164  b.eq     L0278
L0165  cmp      w8, #0x74
L0166  b.eq     L0289
L0167  cmp      w8, #0x85
L0168  b.eq     L0210
L0169  b        L0320
L0170  sub      w10, w8, #0xec
L0171  cmp      w10, #3
L0172  b.hs     L0206
L0173  ldr      x0, [x9]
L0174  bl       ext_0014
L0175  cbz      x0, L0330
L0176  mov      x1, x19
L0177  ldp      x19, x30, [sp, #0x20]
L0178  ldp      x21, x20, [sp, #0x10]
L0179  mov      x2, xzr
L0180  ldp      x23, x22, [sp], #0x30
L0181  b        WelfareDataMgr::UpdateNewFirstLoginActData@M14520
L0182  cmp      w8, #0xa9
L0183  b.eq     L0219
L0184  cmp      w8, #0xb2
L0185  b.eq     L0210
L0186  cmp      w8, #0xc1
L0187  b.eq     L0234
L0188  b        L0320
L0189  cmp      w8, #0x15b
L0190  b.eq     L0300
L0191  cmp      w8, #0x17c
L0192  b.eq     L0219
L0193  cmp      w8, #0x195
L0194  b.ne     L0320
L0195  adrp     x8, ext_0007
L0196  ldr      x8, [x8, #0xd10]
L0197  ldr      x0, [x8]
L0198  bl       ext_0013
L0199  cbz      x0, L0330
L0200  mov      x1, x19
L0201  ldp      x19, x30, [sp, #0x20]
L0202  ldp      x21, x20, [sp, #0x10]
L0203  mov      x2, xzr
L0204  ldp      x23, x22, [sp], #0x30
L0205  b        ProgressiveWheelDataMgr::UpdatePassData@M13908
L0206  cmp      w8, #0xca
L0207  b.eq     L0219
L0208  cmp      w8, #0xd3
L0209  b.ne     L0320
L0210  ldr      x0, [x9]
L0211  bl       ext_0014
L0212  cbz      x0, L0330
L0213  mov      x1, x19
L0214  ldp      x19, x30, [sp, #0x20]
L0215  ldp      x21, x20, [sp, #0x10]
L0216  mov      x2, xzr
L0217  ldp      x23, x22, [sp], #0x30
L0218  b        WelfareDataMgr::UpdateLinkageLoginData@M14510
L0219  adrp     x8, ext_0006
L0220  ldr      x8, [x8, #0x1f0]
L0221  ldr      x0, [x8]
L0222  bl       ext_0014
L0223  cbz      x0, L0330
L0224  mov      x1, x19
L0225  ldp      x19, x30, [sp, #0x20]
L0226  ldp      x21, x20, [sp, #0x10]
L0227  mov      x2, xzr
L0228  ldp      x23, x22, [sp], #0x30
L0229  b        BladesOfTheGuardiansActDataMgr::UpdateData@M12930
L0230  cmp      w8, #0x38
L0231  b.eq     L0311
L0232  cmp      w8, #0x67
L0233  b.ne     L0320
L0234  adrp     x8, ext_0007
L0235  ldr      x8, [x8, #0xd08]
L0236  ldr      x0, [x8]
L0237  bl       ext_0013
L0238  cbz      x0, L0330
L0239  mov      x1, x19
L0240  ldp      x19, x30, [sp, #0x20]
L0241  ldp      x21, x20, [sp, #0x10]
L0242  mov      x2, xzr
L0243  ldp      x23, x22, [sp], #0x30
L0244  b        FaBaoUpPoolDataMgr::UpdateLoginActData@M6888
L0245  adrp     x8, ext_0007
L0246  ldr      x8, [x8, #0xc80]
L0247  ldr      x0, [x8]
L0248  bl       ext_0013
L0249  cbz      x0, L0330
L0250  mov      x1, x19
L0251  ldp      x19, x30, [sp, #0x20]
L0252  ldp      x21, x20, [sp, #0x10]
L0253  mov      x2, xzr
L0254  ldp      x23, x22, [sp], #0x30
L0255  b        XianJunBaoKuDataMgr::UpdateBattlePassData@M15067
L0256  adrp     x8, ext_0008
L0257  ldr      x8, [x8, #0xaa0]
L0258  ldr      x0, [x8]
L0259  bl       ext_0013
L0260  cbz      x0, L0330
L0261  mov      x1, x19
L0262  ldp      x19, x30, [sp, #0x20]
L0263  ldp      x21, x20, [sp, #0x10]
L0264  mov      x2, xzr
L0265  ldp      x23, x22, [sp], #0x30
L0266  b        EnChouLuDataMgr::UpdateBattlePassData@M5799
L0267  adrp     x8, ext_0003
L0268  ldr      x8, [x8, #0x418]
L0269  ldr      x0, [x8]
L0270  bl       ext_0013
L0271  cbz      x0, L0330
L0272  mov      x1, x19
L0273  ldp      x19, x30, [sp, #0x20]
L0274  ldp      x21, x20, [sp, #0x10]
L0275  mov      x2, xzr
L0276  ldp      x23, x22, [sp], #0x30
L0277  b        WuHuaTianBaoDataMgr::UpdateBattlePassData@M14887
L0278  adrp     x8, ext_0003
L0279  ldr      x8, [x8, #0x140]
L0280  ldr      x0, [x8]
L0281  bl       ext_0014
L0282  cbz      x0, L0330
L0283  mov      x1, x19
L0284  ldp      x19, x30, [sp, #0x20]
L0285  ldp      x21, x20, [sp, #0x10]
L0286  mov      x2, xzr
L0287  ldp      x23, x22, [sp], #0x30
L0288  b        MonopolyActDataMgr::UpdateBattlePassData@M13395
L0289  adrp     x8, ext_0003
L0290  ldr      x8, [x8, #0x260]
L0291  ldr      x0, [x8]
L0292  bl       ext_0013
L0293  cbz      x0, L0330
L0294  mov      x1, x19
L0295  ldp      x19, x30, [sp, #0x20]
L0296  ldp      x21, x20, [sp, #0x10]
L0297  mov      x2, xzr
L0298  ldp      x23, x22, [sp], #0x30
L0299  b        PeakActDataMgr::UpdateBattlePassData@M13750
L0300  adrp     x8, ext_0003
L0301  ldr      x8, [x8, #0x398]
L0302  ldr      x0, [x8]
L0303  bl       ext_0013
L0304  cbz      x0, L0330
L0305  mov      x1, x19
L0306  ldp      x19, x30, [sp, #0x20]
L0307  ldp      x21, x20, [sp, #0x10]
L0308  mov      x2, xzr
L0309  ldp      x23, x22, [sp], #0x30
L0310  b        SpCheatsDataMgr::UpdateBattlePassData@M11078
L0311  ldr      x0, [x9]
L0312  bl       ext_0014
L0313  cbz      x0, L0330
L0314  mov      x1, x19
L0315  ldp      x19, x30, [sp, #0x20]
L0316  ldp      x21, x20, [sp, #0x10]
L0317  mov      x2, xzr
L0318  ldp      x23, x22, [sp], #0x30
L0319  b        WelfareDataMgr::UpdateSevenDayLoginActData@M14299
L0320  adrp     x8, ext_0005
L0321  ldr      x8, [x8, #0xbc0]
L0322  ldr      x0, [x8]
L0323  bl       ext_0013
L0324  cbz      x0, L0330
L0325  mov      x1, x19
L0326  ldp      x19, x30, [sp, #0x20]
L0327  ldp      x21, x20, [sp, #0x10]
L0328  ldp      x23, x22, [sp], #0x30
L0329  b        UpPoolDataMgr::UpdateLoginActData@M12237
L0330  bl       ext_0015

; 12284  C4Game.UpPoolNetMgr::LoginActSignReq
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x23, ext_0001
L0005  ldrb     w8, [x22, #0x53e]
L0006  ldr      x23, [x23, #0xe28]
L0007  mov      w20, w2
L0008  mov      w21, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xed0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xe28]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0xe38]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0003
L0021  ldr      x0, [x0, #0x2e0]
L0022  bl       ext_0002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0x53e]
L0025  ldr      x0, [x23]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_0004
L0029  mov      w0, #0x27ba
L0030  mov      x1, xzr
L0031  bl       ProtoUtil::BuildCSMsg@M19366
L0032  cbz      x0, L0067
L0033  ldr      x8, [x0, #0x18]
L0034  mov      x22, x0
L0035  cbz      x8, L0067
L0036  ldr      x8, [x8, #0x16f0]
L0037  cbz      x8, L0067
L0038  adrp     x9, ext_0001
L0039  ldr      x9, [x9, #0xe38]
L0040  stp      w21, w20, [x8, #0x10]
L0041  adrp     x20, ext_0001
L0042  adrp     x21, ext_0003
L0043  ldr      x0, [x9]
L0044  ldr      x20, [x20, #0xed0]
L0045  ldr      x21, [x21, #0x2e0]
L0046  bl       ext_0005
L0047  ldr      x8, [x20]
L0048  mov      x20, x0
L0049  mov      x0, x8
L0050  bl       ext_0006
L0051  ldr      x2, [x21]
L0052  mov      x1, x19
L0053  mov      x3, xzr
L0054  mov      x21, x0
L0055  bl       CSMsgDelegate::.ctor@M19291
L0056  cbz      x20, L0067
L0057  mov      x0, x20
L0058  mov      x3, x21
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  mov      w2, #0x27bb
L0062  mov      w4, #1
L0063  mov      x1, x22
L0064  mov      x5, xzr
L0065  ldp      x23, x22, [sp], #0x30
L0066  b        GameClient::SendCSMsg@M19309
L0067  bl       ext_0007

; 12285  C4Game.UpPoolNetMgr::LoginActSignRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x53f]
L0007  ldr      x21, [x21, #0x2e8]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x2e8]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x9d0]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0x5e0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0004
L0025  ldr      x0, [x0, #0x9d8]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0002
L0028  ldr      x0, [x0, #0xe08]
L0029  bl       ext_0003
L0030  mov      w8, #1
L0031  strb     w8, [x23, #0x53f]
L0032  ldr      x0, [x22]
L0033  adrp     x22, ext_0004
L0034  ldr      x21, [x21]
L0035  ldr      w8, [x0, #0xe0]
L0036  ldr      x22, [x22, #0x998]
L0037  cbnz     w8, L0039
L0038  bl       ext_0005
L0039  mov      x0, x21
L0040  mov      x1, xzr
L0041  bl       ext_0006
L0042  ldr      x8, [x22]
L0043  mov      x21, x0
L0044  ldr      w9, [x8, #0xe0]
L0045  cbnz     w9, L0048
L0046  mov      x0, x8
L0047  bl       ext_0005
L0048  mov      w0, w20
L0049  mov      x1, x19
L0050  mov      x2, x21
L0051  mov      x3, xzr
L0052  bl       DodUtil::CheckHaveError@M2462
L0053  tbz      w0, #0, L0058
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldp      x23, x22, [sp], #0x30
L0057  ret
L0058  cbz      x19, L0121
L0059  ldr      x8, [x19, #0x18]
L0060  cbz      x8, L0121
L0061  ldr      x20, [x8, #0x16f8]
L0062  cbz      x20, L0121
L0063  ldr      x8, [x20, #0x18]
L0064  cbz      x8, L0121
L0065  ldr      w8, [x8, #0x10]
L0066  cbz      w8, L0076
L0067  mov      x0, xzr
L0068  bl       UISys::get_Mgr@M26000
L0069  cbz      x0, L0121
L0070  ldr      x1, [x20, #0x18]
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldp      x21, x20, [sp, #0x10]
L0073  mov      x2, xzr
L0074  ldp      x23, x22, [sp], #0x30
L0075  b        UIManager::ShowTipMsg@M305
L0076  adrp     x8, ext_0004
L0077  ldr      x8, [x8, #0x5e0]
L0078  adrp     x19, ext_0004
L0079  ldr      x0, [x8]
L0080  ldr      w8, [x0, #0xe0]
L0081  ldr      x19, [x19, #0x9d0]
L0082  cbnz     w8, L0084
L0083  bl       ext_0005
L0084  ldr      x0, [x19]
L0085  bl       ext_0007
L0086  cbz      x0, L0121
L0087  adrp     x10, ext_0004
L0088  ldr      x8, [x0]
L0089  ldr      x10, [x10, #0x9d8]
L0090  ldr      x20, [x20, #0x20]
L0091  mov      x19, x0
L0092  ldrh     w9, [x8, #0x12e]
L0093  ldr      x1, [x10]
L0094  cbz      x9, L0103
L0095  ldr      x10, [x8, #0xb0]
L0096  add      x10, x10, #8
L0097  ldur     x11, [x10, #-8]
L0098  cmp      x11, x1
L0099  b.eq     L0107
L0100  subs     x9, x9, #1
L0101  add      x10, x10, #0x10
L0102  b.ne     L0097
L0103  mov      w2, #0xe
L0104  mov      x0, x19
L0105  bl       ext_0008
L0106  b        L0111
L0107  ldr      w9, [x10]
L0108  add      w9, w9, #0xe
L0109  add      x8, x8, w9, sxtw #4
L0110  add      x0, x8, #0x138
L0111  ldp      x6, x5, [x0]
L0112  mov      x0, x19
L0113  mov      x1, x20
L0114  ldp      x19, x30, [sp, #0x20]
L0115  ldp      x21, x20, [sp, #0x10]
L0116  mov      w3, #1
L0117  mov      w4, #1
L0118  mov      w2, wzr
L0119  ldp      x23, x22, [sp], #0x30
L0120  br       x6
L0121  bl       ext_0009
