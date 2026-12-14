; 42565  C4Game.MissionPageUIItem::OnClickGetBtn
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x21, #0xe4b]
L0005  ldr      x20, [x20, #0x948]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_0002
L0009  ldr      x0, [x0, #0x4d0]
L0010  bl       ext_0003
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x948]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0002
L0015  ldr      x0, [x0, #0xcc8]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0002
L0018  ldr      x0, [x0, #0x5e8]
L0019  bl       ext_0003
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xe4b]
L0022  ldr      x0, [x20]
L0023  bl       ext_0004
L0024  cbz      x0, L0077
L0025  ldr      w8, [x0, #0x38]
L0026  cbz      w8, L0031
L0027  ldr      x8, [x19, #0x1c0]
L0028  cbz      x8, L0077
L0029  ldr      w8, [x8, #0x10]
L0030  cbz      w8, L0048
L0031  adrp     x8, ext_0002
L0032  ldr      x8, [x8, #0x4d0]
L0033  ldr      x0, [x8]
L0034  bl       ext_0004
L0035  cbz      x0, L0077
L0036  mov      x1, xzr
L0037  bl       MissionDataMgr::IsQuickGetDailyAward@M8789
L0038  tbz      w0, #0, L0074
L0039  adrp     x8, ext_0002
L0040  ldr      x8, [x8, #0x5e8]
L0041  ldr      x0, [x8]
L0042  bl       ext_0005
L0043  cbz      x0, L0077
L0044  ldp      x19, x30, [sp, #0x10]
L0045  mov      x1, xzr
L0046  ldp      x21, x20, [sp], #0x20
L0047  b        MissionNetMgr::RequestDailyAllAward@M8842
L0048  ldr      x0, [x20]
L0049  bl       ext_0004
L0050  cbz      x0, L0077
L0051  mov      x1, xzr
L0052  bl       DYShareDataMgr::GetDailyShareTaskRealCfg@M5708
L0053  cbz      x0, L0074
L0054  adrp     x8, ext_0002
L0055  ldr      x8, [x8, #0xcc8]
L0056  mov      x19, x0
L0057  ldr      x0, [x8]
L0058  bl       ext_0004
L0059  ldr      x8, [x20]
L0060  mov      x20, x0
L0061  mov      x0, x8
L0062  bl       ext_0004
L0063  cbz      x0, L0077
L0064  cbz      x20, L0077
L0065  ldr      w1, [x0, #0x38]
L0066  ldr      w3, [x19, #0x40]
L0067  ldr      w2, [x19, #0x10]
L0068  ldp      x19, x30, [sp, #0x10]
L0069  mov      w4, #1
L0070  mov      x0, x20
L0071  mov      x5, xzr
L0072  ldp      x21, x20, [sp], #0x20
L0073  b        DYShareNetMgr::SendGetDYShareAwardReq@M5714
L0074  ldp      x19, x30, [sp, #0x10]
L0075  ldp      x21, x20, [sp], #0x20
L0076  ret
L0077  bl       ext_0006

; 42571  C4Game.MissionPageUIItem::SetValue
L0000  stp      d9, d8, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_0000
L0006  adrp     x21, ext_0001
L0007  ldrb     w8, [x22, #0xe4e]
L0008  ldr      x21, [x21, #0x948]
L0009  mov      x20, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0050
L0012  adrp     x0, ext_0002
L0013  ldr      x0, [x0, #0x508]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x948]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x170]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xc48]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0002
L0025  ldr      x0, [x0, #0xc50]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0004
L0028  ldr      x0, [x0, #0x178]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0005
L0031  ldr      x0, [x0, #0xe28]
L0032  bl       ext_0003
L0033  adrp     x0, ext_0004
L0034  ldr      x0, [x0, #0x160]
L0035  bl       ext_0003
L0036  adrp     x0, ext_0005
L0037  ldr      x0, [x0, #0x640]
L0038  bl       ext_0003
L0039  adrp     x0, ext_0002
L0040  ldr      x0, [x0, #0xc58]
L0041  bl       ext_0003
L0042  adrp     x0, ext_0006
L0043  ldr      x0, [x0, #0x840]
L0044  bl       ext_0003
L0045  adrp     x0, ext_0007
L0046  ldr      x0, [x0, #0xaf0]
L0047  bl       ext_0003
L0048  mov      w8, #1
L0049  strb     w8, [x22, #0xe4e]
L0050  str      x20, [x19, #0x1c0]
L0051  str      xzr, [x19, #0x1d0]
L0052  ldr      x0, [x21]
L0053  bl       ext_0008
L0054  cbz      x0, L0379
L0055  ldr      w8, [x0, #0x38]
L0056  cbz      w8, L0061
L0057  ldr      x8, [x19, #0x1c0]
L0058  cbz      x8, L0379
L0059  ldr      w8, [x8, #0x10]
L0060  cbz      w8, L0072
L0061  adrp     x8, ext_0002
L0062  ldr      x8, [x8, #0x508]
L0063  ldr      x0, [x8]
L0064  bl       ext_0009
L0065  cbz      x20, L0379
L0066  cbz      x0, L0379
L0067  ldr      w1, [x20, #0x10]
L0068  mov      x2, xzr
L0069  bl       MissionAchieveConfigMgr::GetDailyMissionCfg@M5183
L0070  mov      w23, wzr
L0071  b        L0078
L0072  ldr      x0, [x21]
L0073  bl       ext_0008
L0074  cbz      x0, L0379
L0075  mov      x1, xzr
L0076  bl       DYShareDataMgr::GetDailyShareTaskCfg@M5706
L0077  mov      w23, #1
L0078  str      x0, [x19, #0x1d0]
L0079  cbz      x0, L0149
L0080  cbz      x20, L0379
L0081  ldr      w8, [x20, #0x1c]
L0082  cmp      w8, #0
L0083  cset     w8, ne
L0084  strb     w8, [x19, #0x1b9]
L0085  ldrb     w9, [x20, #0x20]
L0086  ldr      x8, [x19, #0x110]
L0087  cmp      w9, #0
L0088  cset     w9, ne
L0089  strb     w9, [x19, #0x1b8]
L0090  cbz      x8, L0379
L0091  ldr      x9, [x8]
L0092  ldr      x1, [x0, #0x18]
L0093  adrp     x22, ext_0002
L0094  adrp     x24, ext_0002
L0095  ldr      x10, [x9, #0x5e8]
L0096  ldr      x2, [x9, #0x5f0]
L0097  ldr      x22, [x22, #0xc58]
L0098  ldr      x24, [x24, #0xc50]
L0099  mov      x0, x8
L0100  blr      x10
L0101  cbz      w23, L0155
L0102  ldr      x0, [x21]
L0103  bl       ext_0008
L0104  cbz      x0, L0379
L0105  mov      x1, xzr
L0106  bl       DYShareDataMgr::GetDailyShareTaskRealCfg@M5708
L0107  cbz      x0, L0205
L0108  ldr      x21, [x0, #0x48]
L0109  cbz      x21, L0205
L0110  ldr      w2, [x21, #0x10]
L0111  cmp      w2, #1
L0112  b.lt     L0205
L0113  ldr      x1, [x19, #0x1c8]
L0114  ldr      x3, [x19, #0x140]
L0115  ldr      x4, [x19, #0x150]
L0116  ldr      x5, [x22]
L0117  mov      x0, x19
L0118  bl       ext_0010
L0119  ldr      x0, [x19, #0x1c8]
L0120  cbz      x0, L0379
L0121  adrp     x25, ext_0005
L0122  ldr      x25, [x25, #0xe28]
L0123  mov      w22, wzr
L0124  ldr      w8, [x0, #0x18]
L0125  cmp      w22, w8
L0126  b.ge     L0205
L0127  ldr      x2, [x24]
L0128  mov      w1, w22
L0129  bl       ext_0011
L0130  ldr      x8, [x25]
L0131  mov      x23, x0
L0132  ldr      w9, [x8, #0xe0]
L0133  cbnz     w9, L0136
L0134  mov      x0, x8
L0135  bl       ext_0012
L0136  mov      w2, #1
L0137  mov      x0, x21
L0138  mov      w1, w22
L0139  mov      x3, xzr
L0140  bl       ProtoUtil::GetAwardItemByIdx@M19375
L0141  cbz      x23, L0379
L0142  mov      x1, x0
L0143  mov      x0, x23
L0144  bl       TaskRewardItemNew::SetValue@M42583
L0145  ldr      x0, [x19, #0x1c8]
L0146  add      w22, w22, #1
L0147  cbnz     x0, L0124
L0148  b        L0379
L0149  ldp      x19, x30, [sp, #0x40]
L0150  ldp      x21, x20, [sp, #0x30]
L0151  ldp      x23, x22, [sp, #0x20]
L0152  ldp      x25, x24, [sp, #0x10]
L0153  ldp      d9, d8, [sp], #0x50
L0154  ret
L0155  ldr      x8, [x19, #0x1d0]
L0156  cbz      x8, L0379
L0157  ldr      w8, [x8, #0x2c]
L0158  cbz      w8, L0205
L0159  adrp     x8, ext_0004
L0160  ldr      x8, [x8, #0x160]
L0161  ldr      x0, [x8]
L0162  bl       ext_0013
L0163  ldr      x8, [x19, #0x1d0]
L0164  cbz      x8, L0379
L0165  cbz      x0, L0379
L0166  ldr      w1, [x8, #0x2c]
L0167  mov      x2, xzr
L0168  bl       BootyConfigMgr::GetBootyConfigByBootyID@M4755
L0169  cbz      x0, L0205
L0170  ldr      x1, [x19, #0x1c8]
L0171  ldr      w2, [x0, #0x18]
L0172  ldr      x3, [x19, #0x140]
L0173  ldr      x4, [x19, #0x150]
L0174  ldr      x5, [x22]
L0175  mov      x21, x0
L0176  mov      x0, x19
L0177  bl       ext_0010
L0178  ldr      x0, [x19, #0x1c8]
L0179  cbz      x0, L0379
L0180  adrp     x25, ext_0004
L0181  ldr      x25, [x25, #0x178]
L0182  mov      w22, wzr
L0183  fmov     s8, #1.00000000
L0184  ldr      w8, [x0, #0x18]
L0185  cmp      w22, w8
L0186  b.ge     L0205
L0187  ldr      x2, [x24]
L0188  mov      w1, w22
L0189  bl       ext_0011
L0190  ldr      x2, [x25]
L0191  mov      x23, x0
L0192  mov      x0, x21
L0193  mov      w1, w22
L0194  bl       ext_0011
L0195  cbz      x23, L0379
L0196  mov      x1, x0
L0197  mov      w2, #0x20
L0198  mov      x0, x23
L0199  mov      v0.16b, v8.16b
L0200  bl       TaskRewardItemNew::SetValue@M42582
L0201  ldr      x0, [x19, #0x1c8]
L0202  add      w22, w22, #1
L0203  cbnz     x0, L0184
L0204  b        L0379
L0205  ldrb     w8, [x19, #0x1b9]
L0206  cbz      w8, L0240
L0207  ldr      x0, [x19, #0x158]
L0208  cbz      x0, L0379
L0209  ldrb     w21, [x19, #0x1b8]
L0210  mov      x1, xzr
L0211  bl       ext_0014
L0212  cbz      x0, L0379
L0213  cbz      w21, L0276
L0214  mov      w1, wzr
L0215  mov      x2, xzr
L0216  bl       ext_0015
L0217  ldr      x0, [x19, #0x170]
L0218  cbz      x0, L0379
L0219  mov      x1, xzr
L0220  bl       ext_0014
L0221  cbz      x0, L0379
L0222  mov      w1, wzr
L0223  mov      x2, xzr
L0224  bl       ext_0015
L0225  ldr      x0, [x19, #0x130]
L0226  cbz      x0, L0379
L0227  mov      x1, xzr
L0228  bl       ext_0014
L0229  cbz      x0, L0379
L0230  mov      w1, #1
L0231  mov      x2, xzr
L0232  bl       ext_0015
L0233  ldr      x0, [x19, #0x118]
L0234  cbz      x0, L0379
L0235  mov      x1, xzr
L0236  bl       ext_0014
L0237  cbz      x0, L0379
L0238  mov      w1, wzr
L0239  b        L0270
L0240  ldr      x0, [x19, #0x158]
L0241  cbz      x0, L0379
L0242  mov      x1, xzr
L0243  bl       ext_0014
L0244  cbz      x0, L0379
L0245  mov      w1, wzr
L0246  mov      x2, xzr
L0247  bl       ext_0015
L0248  ldr      x0, [x19, #0x170]
L0249  cbz      x0, L0379
L0250  mov      x1, xzr
L0251  bl       ext_0014
L0252  cbz      x0, L0379
L0253  mov      w1, #1
L0254  mov      x2, xzr
L0255  bl       ext_0015
L0256  ldr      x0, [x19, #0x130]
L0257  cbz      x0, L0379
L0258  mov      x1, xzr
L0259  bl       ext_0014
L0260  cbz      x0, L0379
L0261  mov      w1, wzr
L0262  mov      x2, xzr
L0263  bl       ext_0015
L0264  ldr      x0, [x19, #0x118]
L0265  cbz      x0, L0379
L0266  mov      x1, xzr
L0267  bl       ext_0014
L0268  cbz      x0, L0379
L0269  mov      w1, #1
L0270  mov      x2, xzr
L0271  bl       ext_0015
L0272  ldr      x0, [x19, #0x1d8]
L0273  cbz      x0, L0317
L0274  mov      w1, wzr
L0275  b        L0315
L0276  mov      w1, #1
L0277  mov      x2, xzr
L0278  bl       ext_0015
L0279  ldr      x0, [x19, #0x170]
L0280  cbz      x0, L0379
L0281  mov      x1, xzr
L0282  bl       ext_0014
L0283  cbz      x0, L0379
L0284  mov      w1, wzr
L0285  mov      x2, xzr
L0286  bl       ext_0015
L0287  ldr      x0, [x19, #0x130]
L0288  cbz      x0, L0379
L0289  mov      x1, xzr
L0290  bl       ext_0014
L0291  cbz      x0, L0379
L0292  mov      w1, wzr
L0293  mov      x2, xzr
L0294  bl       ext_0015
L0295  ldr      x0, [x19, #0x118]
L0296  cbz      x0, L0379
L0297  mov      x1, xzr
L0298  bl       ext_0014
L0299  cbz      x0, L0379
L0300  mov      w1, #1
L0301  mov      x2, xzr
L0302  bl       ext_0015
L0303  ldr      x0, [x19, #0x1d8]
L0304  cbnz     x0, L0314
L0305  adrp     x8, ext_0006
L0306  ldr      x8, [x8, #0x840]
L0307  ldr      x1, [x19, #0x168]
L0308  mov      w2, #1
L0309  mov      x0, x19
L0310  ldr      x3, [x8]
L0311  bl       ext_0016
L0312  str      x0, [x19, #0x1d8]
L0313  cbz      x0, L0317
L0314  mov      w1, #1
L0315  mov      x2, xzr
L0316  bl       RedNoteIcon::ShowRedNode@M31157
L0317  adrp     x21, ext_0005
L0318  ldr      x21, [x21, #0x640]
L0319  ldr      w8, [x20, #0x18]
L0320  ldr      s0, [x20, #0x14]
L0321  ldr      x20, [x19, #0x128]
L0322  ldr      x0, [x21]
L0323  cmp      w8, #1
L0324  csinc    w8, w8, wzr, gt
L0325  scvtf    s8, w8
L0326  scvtf    s0, s0
L0327  fcmp     s8, s0
L0328  fcsel    s9, s8, s0, mi
L0329  bl       ext_0013
L0330  cbz      x0, L0379
L0331  mov      v0.16b, v9.16b
L0332  mov      x1, xzr
L0333  bl       TextConfigMgr::Numdispose@M19668
L0334  ldr      x8, [x21]
L0335  mov      x21, x0
L0336  mov      x0, x8
L0337  bl       ext_0013
L0338  cbz      x0, L0379
L0339  adrp     x22, ext_0007
L0340  ldr      x22, [x22, #0xaf0]
L0341  mov      v0.16b, v8.16b
L0342  mov      x1, xzr
L0343  bl       TextConfigMgr::Numdispose@M19668
L0344  ldr      x8, [x22]
L0345  mov      x2, x0
L0346  mov      x1, x21
L0347  mov      x3, xzr
L0348  mov      x0, x8
L0349  bl       ext_0017
L0350  cbz      x20, L0379
L0351  ldr      x8, [x20]
L0352  mov      x1, x0
L0353  mov      x0, x20
L0354  ldr      x9, [x8, #0x5e8]
L0355  ldr      x2, [x8, #0x5f0]
L0356  blr      x9
L0357  ldr      x0, [x19, #0x120]
L0358  cbz      x0, L0379
L0359  ldr      x8, [x0]
L0360  fdiv     s0, s9, s8
L0361  ldr      x9, [x8, #0x428]
L0362  ldr      x1, [x8, #0x430]
L0363  blr      x9
L0364  ldr      x0, [x19, #0x180]
L0365  cbz      x0, L0379
L0366  mov      w1, wzr
L0367  mov      x2, xzr
L0368  bl       ext_0015
L0369  ldr      x0, [x19, #0x198]
L0370  cbz      x0, L0379
L0371  ldp      x19, x30, [sp, #0x40]
L0372  ldp      x21, x20, [sp, #0x30]
L0373  ldp      x23, x22, [sp, #0x20]
L0374  ldp      x25, x24, [sp, #0x10]
L0375  mov      w1, wzr
L0376  mov      x2, xzr
L0377  ldp      d9, d8, [sp], #0x50
L0378  b        ext_0015
L0379  bl       ext_0018
