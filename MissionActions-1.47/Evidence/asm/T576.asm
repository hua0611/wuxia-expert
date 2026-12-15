; 4874  C4Game.FaBaoNewConfigMgr::GetJueUpFragmentConfigs
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x969]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xe10]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x969]
L0011  ldr      x0, [x19, #0x60]
L0012  cbz      x0, L0019
L0013  adrp     x8, ext_0001
L0014  ldr      x8, [x8, #0xe10]
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x1, [x8]
L0017  ldr      x20, [sp], #0x20
L0018  b        ext_0003
L0019  bl       ext_0004

; 4892  C4Game.FaBaoNewConfigMgr::GetGongFaConfigByFaBaoId
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  ldrb     w8, [x21, #0x978]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x8a8]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x978]
L0012  mov      x0, x20
L0013  mov      w1, w19
L0014  bl       FaBaoNewConfigMgr::GetCurrentFaBaoNewUpStarConfig@M4895
L0015  cbz      x0, L0026
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0x8a8]
L0018  mov      x19, x0
L0019  ldr      x0, [x8]
L0020  bl       ext_0003
L0021  cbz      x0, L0029
L0022  ldr      w1, [x19, #0x14]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        GamePlaySkillCfgMgr::GetGongFaCfg@M4951
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldp      x21, x20, [sp], #0x20
L0028  ret
L0029  bl       ext_0004

; 4898  C4Game.FaBaoNewConfigMgr::GetFaBaoBaseConfig
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x97e]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xe38]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x97e]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x10]
L0015  cbz      x0, L0030
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0xe38]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  mov      w3, wzr
L0021  ldr      x4, [x8]
L0022  bl       ext_0003
L0023  ldr      x8, [sp, #8]
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  tst      w0, #1
L0027  csel     x0, x8, xzr, ne
L0028  add      sp, sp, #0x30
L0029  ret
L0030  bl       ext_0004

; 4900  C4Game.FaBaoNewConfigMgr::SortFaBao
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x19, ext_0000
L0008  adrp     x28, ext_0001
L0009  adrp     x22, ext_0001
L0010  ldrb     w8, [x19, #0x980]
L0011  ldr      x28, [x28, #0xf00]
L0012  ldr      x22, [x22, #0xf08]
L0013  mov      x24, x1
L0014  mov      x20, x0
L0015  tbnz     w8, #0, L0048
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xf10]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0003
L0020  ldr      x0, [x0, #0x3c0]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0001
L0023  ldr      x0, [x0, #0xf18]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0xf20]
L0027  bl       ext_0002
L0028  adrp     x0, ext_0001
L0029  ldr      x0, [x0, #0xf28]
L0030  bl       ext_0002
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0xf30]
L0033  bl       ext_0002
L0034  adrp     x0, ext_0001
L0035  ldr      x0, [x0, #0xf08]
L0036  bl       ext_0002
L0037  adrp     x0, ext_0001
L0038  ldr      x0, [x0, #0xea0]
L0039  bl       ext_0002
L0040  adrp     x0, ext_0001
L0041  ldr      x0, [x0, #0xea8]
L0042  bl       ext_0002
L0043  adrp     x0, ext_0001
L0044  ldr      x0, [x0, #0xf00]
L0045  bl       ext_0002
L0046  mov      w8, #1
L0047  strb     w8, [x19, #0x980]
L0048  ldr      x0, [x28]
L0049  str      x20, [sp, #8]
L0050  bl       ext_0004
L0051  ldr      x1, [x22]
L0052  str      x0, [sp]
L0053  bl       ext_0005
L0054  ldr      x0, [x28]
L0055  bl       ext_0004
L0056  ldr      x1, [x22]
L0057  mov      x21, x0
L0058  bl       ext_0005
L0059  ldr      x0, [x28]
L0060  bl       ext_0004
L0061  ldr      x1, [x22]
L0062  mov      x23, x0
L0063  bl       ext_0005
L0064  ldr      x0, [x28]
L0065  bl       ext_0004
L0066  ldr      x1, [x22]
L0067  mov      x22, x0
L0068  bl       ext_0005
L0069  cbz      x24, L0368
L0070  ldr      w8, [x24, #0x18]
L0071  adrp     x29, ext_0003
L0072  adrp     x19, ext_0001
L0073  adrp     x20, ext_0001
L0074  ldr      x29, [x29, #0x3c0]
L0075  ldr      x19, [x19, #0xea8]
L0076  ldr      x20, [x20, #0xf28]
L0077  cmp      w8, #1
L0078  b.lt     L0188
L0079  mov      w25, wzr
L0080  ldr      x0, [x29]
L0081  bl       ext_0006
L0082  ldr      x2, [x19]
L0083  mov      x26, x0
L0084  mov      x0, x24
L0085  mov      w1, w25
L0086  bl       ext_0007
L0087  cbz      x0, L0368
L0088  cbz      x26, L0368
L0089  ldr      w1, [x0, #0x10]
L0090  mov      x0, x26
L0091  mov      x2, xzr
L0092  bl       FaBaoNewDataMgr::GetFaBaoNewData@M6802
L0093  ldr      x8, [x29]
L0094  mov      x26, x0
L0095  mov      x0, x8
L0096  bl       ext_0006
L0097  ldr      x2, [x19]
L0098  mov      x27, x0
L0099  mov      x0, x24
L0100  mov      w1, w25
L0101  bl       ext_0007
L0102  cbz      x0, L0368
L0103  cbz      x27, L0368
L0104  ldr      w1, [x0, #0x10]
L0105  mov      x0, x27
L0106  mov      x2, xzr
L0107  bl       FaBaoNewDataMgr::CanActive@M6815
L0108  tbz      w0, #0, L0129
L0109  ldr      x2, [x19]
L0110  mov      x0, x24
L0111  mov      w1, w25
L0112  bl       ext_0007
L0113  cbz      x21, L0368
L0114  ldr      w10, [x21, #0x1c]
L0115  ldr      x8, [x21, #0x10]
L0116  ldr      x9, [x20]
L0117  add      w10, w10, #1
L0118  str      w10, [x21, #0x1c]
L0119  cbz      x8, L0368
L0120  ldrsw    x10, [x21, #0x18]
L0121  ldr      w11, [x8, #0x18]
L0122  mov      x1, x0
L0123  cmp      w10, w11
L0124  b.hs     L0173
L0125  add      w9, w10, #1
L0126  add      x8, x8, x10, lsl #3
L0127  str      w9, [x21, #0x18]
L0128  b        L0171
L0129  cbz      x26, L0152
L0130  ldrb     w8, [x26, #0x1c]
L0131  cbz      w8, L0152
L0132  ldr      x2, [x19]
L0133  mov      x0, x24
L0134  mov      w1, w25
L0135  bl       ext_0007
L0136  cbz      x23, L0368
L0137  ldr      w10, [x23, #0x1c]
L0138  ldr      x8, [x23, #0x10]
L0139  ldr      x9, [x20]
L0140  add      w10, w10, #1
L0141  str      w10, [x23, #0x1c]
L0142  cbz      x8, L0368
L0143  ldrsw    x10, [x23, #0x18]
L0144  ldr      w11, [x8, #0x18]
L0145  mov      x1, x0
L0146  cmp      w10, w11
L0147  b.hs     L0179
L0148  add      w9, w10, #1
L0149  add      x8, x8, x10, lsl #3
L0150  str      w9, [x23, #0x18]
L0151  b        L0171
L0152  ldr      x2, [x19]
L0153  mov      x0, x24
L0154  mov      w1, w25
L0155  bl       ext_0007
L0156  cbz      x22, L0368
L0157  ldr      w10, [x22, #0x1c]
L0158  ldr      x8, [x22, #0x10]
L0159  ldr      x9, [x20]
L0160  add      w10, w10, #1
L0161  str      w10, [x22, #0x1c]
L0162  cbz      x8, L0368
L0163  ldrsw    x10, [x22, #0x18]
L0164  ldr      w11, [x8, #0x18]
L0165  mov      x1, x0
L0166  cmp      w10, w11
L0167  b.hs     L0176
L0168  add      w9, w10, #1
L0169  add      x8, x8, x10, lsl #3
L0170  str      w9, [x22, #0x18]
L0171  str      x1, [x8, #0x20]
L0172  b        L0184
L0173  ldr      x8, [x9, #0x20]
L0174  mov      x0, x21
L0175  b        L0181
L0176  ldr      x8, [x9, #0x20]
L0177  mov      x0, x22
L0178  b        L0181
L0179  ldr      x8, [x9, #0x20]
L0180  mov      x0, x23
L0181  ldr      x8, [x8, #0xc0]
L0182  ldr      x2, [x8, #0x70]
L0183  bl       ext_0008
L0184  ldr      w8, [x24, #0x18]
L0185  add      w25, w25, #1
L0186  cmp      w25, w8
L0187  b.lt     L0080
L0188  ldr      x0, [x28]
L0189  bl       ext_0004
L0190  adrp     x8, ext_0001
L0191  ldr      x8, [x8, #0xf08]
L0192  mov      x24, x0
L0193  ldr      x1, [x8]
L0194  mov      x25, x8
L0195  bl       ext_0005
L0196  ldr      x0, [x28]
L0197  bl       ext_0004
L0198  ldr      x1, [x25]
L0199  mov      x25, x0
L0200  bl       ext_0005
L0201  cbz      x23, L0368
L0202  ldr      w8, [x23, #0x18]
L0203  cmp      w8, #1
L0204  b.lt     L0284
L0205  mov      w26, wzr
L0206  ldr      x0, [x29]
L0207  bl       ext_0006
L0208  ldr      x2, [x19]
L0209  mov      x27, x0
L0210  mov      x0, x23
L0211  mov      w1, w26
L0212  bl       ext_0007
L0213  cbz      x0, L0368
L0214  cbz      x27, L0368
L0215  ldr      w1, [x0, #0x10]
L0216  mov      x0, x27
L0217  mov      x2, xzr
L0218  bl       FaBaoNewDataMgr::CanLvUp@M6817
L0219  ldr      x8, [x29]
L0220  mov      w27, w0
L0221  mov      x0, x8
L0222  bl       ext_0006
L0223  ldr      x2, [x19]
L0224  mov      x28, x0
L0225  mov      x0, x23
L0226  mov      w1, w26
L0227  bl       ext_0007
L0228  cbz      x0, L0368
L0229  cbz      x28, L0368
L0230  ldr      w1, [x0, #0x10]
L0231  mov      x0, x28
L0232  mov      x2, xzr
L0233  bl       FaBaoNewDataMgr::CanStarUp@M6818
L0234  ldr      x2, [x19]
L0235  orr      w27, w27, w0
L0236  mov      x0, x23
L0237  mov      w1, w26
L0238  bl       ext_0007
L0239  mov      x1, x0
L0240  tbz      w27, #0, L0256
L0241  cbz      x24, L0368
L0242  ldr      w10, [x24, #0x1c]
L0243  ldr      x8, [x24, #0x10]
L0244  ldr      x9, [x20]
L0245  add      w10, w10, #1
L0246  str      w10, [x24, #0x1c]
L0247  cbz      x8, L0368
L0248  ldrsw    x10, [x24, #0x18]
L0249  ldr      w11, [x8, #0x18]
L0250  cmp      w10, w11
L0251  b.hs     L0272
L0252  add      w9, w10, #1
L0253  add      x8, x8, x10, lsl #3
L0254  str      w9, [x24, #0x18]
L0255  b        L0270
L0256  cbz      x25, L0368
L0257  ldr      w10, [x25, #0x1c]
L0258  ldr      x8, [x25, #0x10]
L0259  ldr      x9, [x20]
L0260  add      w10, w10, #1
L0261  str      w10, [x25, #0x1c]
L0262  cbz      x8, L0368
L0263  ldrsw    x10, [x25, #0x18]
L0264  ldr      w11, [x8, #0x18]
L0265  cmp      w10, w11
L0266  b.hs     L0275
L0267  add      w9, w10, #1
L0268  add      x8, x8, x10, lsl #3
L0269  str      w9, [x25, #0x18]
L0270  str      x1, [x8, #0x20]
L0271  b        L0280
L0272  ldr      x8, [x9, #0x20]
L0273  mov      x0, x24
L0274  b        L0277
L0275  ldr      x8, [x9, #0x20]
L0276  mov      x0, x25
L0277  ldr      x8, [x8, #0xc0]
L0278  ldr      x2, [x8, #0x70]
L0279  bl       ext_0008
L0280  ldr      w8, [x23, #0x18]
L0281  add      w26, w26, #1
L0282  cmp      w26, w8
L0283  b.lt     L0206
L0284  adrp     x20, ext_0001
L0285  ldr      x20, [x20, #0xf10]
L0286  adrp     x19, ext_0001
L0287  ldr      x0, [x20]
L0288  ldr      x19, [x19, #0xf18]
L0289  bl       ext_0004
L0290  ldr      x27, [sp, #8]
L0291  ldr      x2, [x19]
L0292  mov      x3, xzr
L0293  mov      x23, x0
L0294  mov      x1, x27
L0295  bl       ext_0009
L0296  cbz      x21, L0368
L0297  adrp     x26, ext_0001
L0298  ldr      x26, [x26, #0xf30]
L0299  mov      x0, x21
L0300  mov      x1, x23
L0301  ldr      x2, [x26]
L0302  bl       ext_0010
L0303  ldr      x0, [x20]
L0304  bl       ext_0004
L0305  ldr      x2, [x19]
L0306  mov      x1, x27
L0307  mov      x3, xzr
L0308  mov      x23, x0
L0309  bl       ext_0009
L0310  cbz      x24, L0368
L0311  ldr      x2, [x26]
L0312  mov      x0, x24
L0313  mov      x1, x23
L0314  bl       ext_0010
L0315  ldr      x0, [x20]
L0316  bl       ext_0004
L0317  ldr      x2, [x19]
L0318  mov      x1, x27
L0319  mov      x3, xzr
L0320  mov      x23, x0
L0321  bl       ext_0009
L0322  cbz      x25, L0368
L0323  ldr      x2, [x26]
L0324  mov      x0, x25
L0325  mov      x1, x23
L0326  bl       ext_0010
L0327  ldr      x0, [x20]
L0328  bl       ext_0004
L0329  ldr      x2, [x19]
L0330  mov      x1, x27
L0331  mov      x3, xzr
L0332  mov      x23, x0
L0333  bl       ext_0009
L0334  cbz      x22, L0368
L0335  ldr      x2, [x26]
L0336  mov      x0, x22
L0337  mov      x1, x23
L0338  bl       ext_0010
L0339  ldr      x20, [sp]
L0340  cbz      x20, L0368
L0341  adrp     x19, ext_0001
L0342  ldr      x19, [x19, #0xf20]
L0343  mov      x0, x20
L0344  mov      x1, x21
L0345  ldr      x2, [x19]
L0346  bl       ext_0011
L0347  ldr      x2, [x19]
L0348  mov      x0, x20
L0349  mov      x1, x24
L0350  bl       ext_0011
L0351  ldr      x2, [x19]
L0352  mov      x0, x20
L0353  mov      x1, x25
L0354  bl       ext_0011
L0355  ldr      x2, [x19]
L0356  mov      x0, x20
L0357  mov      x1, x22
L0358  bl       ext_0011
L0359  mov      x0, x20
L0360  ldp      x29, x30, [sp, #0x60]
L0361  ldp      x20, x19, [sp, #0x50]
L0362  ldp      x22, x21, [sp, #0x40]
L0363  ldp      x24, x23, [sp, #0x30]
L0364  ldp      x26, x25, [sp, #0x20]
L0365  ldp      x28, x27, [sp, #0x10]
L0366  add      sp, sp, #0x70
L0367  ret
L0368  bl       ext_0012

; 4903  C4Game.FaBaoNewConfigMgr::GetFaBaoBaseConfigListByProfession
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x23, ext_0000
L0008  adrp     x22, ext_0001
L0009  ldrb     w8, [x23, #0x982]
L0010  ldr      x22, [x22, #0x178]
L0011  mov      w19, w2
L0012  mov      w20, w1
L0013  mov      x21, x0
L0014  tbnz     w8, #0, L0038
L0015  adrp     x0, ext_0002
L0016  ldr      x0, [x0, #0x3c0]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0x178]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0xf28]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0004
L0025  ldr      x0, [x0, #0xf08]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0004
L0028  ldr      x0, [x0, #0xea0]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0004
L0031  ldr      x0, [x0, #0xea8]
L0032  bl       ext_0003
L0033  adrp     x0, ext_0004
L0034  ldr      x0, [x0, #0xf00]
L0035  bl       ext_0003
L0036  mov      w8, #1
L0037  strb     w8, [x23, #0x982]
L0038  ldr      x0, [x22]
L0039  bl       ext_0005
L0040  cbz      x0, L0153
L0041  mov      w1, #0x30d
L0042  mov      w2, wzr
L0043  mov      x3, xzr
L0044  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0045  ldr      x8, [x22]
L0046  mov      w22, w0
L0047  mov      x0, x8
L0048  bl       ext_0005
L0049  cbz      x0, L0153
L0050  adrp     x23, ext_0004
L0051  adrp     x24, ext_0004
L0052  ldr      x23, [x23, #0xf00]
L0053  ldr      x24, [x24, #0xf08]
L0054  mov      w1, #0x3b2
L0055  mov      w2, wzr
L0056  mov      x3, xzr
L0057  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0058  ldr      x8, [x23]
L0059  mov      w23, w0
L0060  mov      x0, x8
L0061  bl       ext_0006
L0062  ldr      x1, [x24]
L0063  mov      x24, x0
L0064  bl       ext_0007
L0065  mov      x0, x21
L0066  bl       FaBaoNewConfigMgr::get_FaBaoBaseConfigs@M4885
L0067  cbz      x0, L0153
L0068  adrp     x27, ext_0004
L0069  adrp     x28, ext_0002
L0070  ldr      x27, [x27, #0xea8]
L0071  ldr      x28, [x28, #0x3c0]
L0072  and      w8, w20, #0xff
L0073  mov      w25, wzr
L0074  and      w29, w19, #0xff
L0075  str      w8, [sp, #0xc]
L0076  ldr      w8, [x0, #0x18]
L0077  cmp      w25, w8
L0078  b.ge     L0154
L0079  mov      x0, x21
L0080  bl       FaBaoNewConfigMgr::get_FaBaoBaseConfigs@M4885
L0081  cbz      x0, L0153
L0082  ldr      x2, [x27]
L0083  mov      w1, w25
L0084  bl       ext_0008
L0085  cbz      x0, L0149
L0086  ldr      w8, [x0, #0x24]
L0087  mov      x26, x0
L0088  cmp      w8, #5
L0089  cset     w9, ne
L0090  orr      w9, w23, w9
L0091  tbz      w9, #0, L0149
L0092  tst      w19, #0xff
L0093  b.eq     L0123
L0094  cmp      w8, w29
L0095  b.ne     L0149
L0096  ldr      x0, [x28]
L0097  bl       ext_0005
L0098  cbz      x0, L0153
L0099  ldr      w1, [x26, #0x10]
L0100  mov      x2, xzr
L0101  bl       FaBaoNewDataMgr::GetFaBaoNewData@M6802
L0102  cbnz     x0, L0105
L0103  ldrb     w8, [x26, #0x48]
L0104  cbnz     w8, L0149
L0105  cbz      x24, L0153
L0106  adrp     x9, ext_0004
L0107  ldr      w10, [x24, #0x1c]
L0108  ldr      x8, [x24, #0x10]
L0109  ldr      x9, [x9, #0xf28]
L0110  add      w10, w10, #1
L0111  ldr      x9, [x9]
L0112  str      w10, [x24, #0x1c]
L0113  cbz      x8, L0153
L0114  ldrsw    x10, [x24, #0x18]
L0115  ldr      w11, [x8, #0x18]
L0116  cmp      w10, w11
L0117  b.hs     L0143
L0118  add      w9, w10, #1
L0119  add      x8, x8, x10, lsl #3
L0120  str      w9, [x24, #0x18]
L0121  str      x26, [x8, #0x20]
L0122  b        L0149
L0123  cmp      w8, #5
L0124  b.ne     L0128
L0125  tst      w20, #0xff
L0126  b.ne     L0149
L0127  b        L0096
L0128  ldr      w1, [x26, #0x10]
L0129  mov      x0, x21
L0130  bl       FaBaoNewConfigMgr::GetGongFaConfigByFaBaoId@M4892
L0131  cbz      x0, L0149
L0132  tbnz     w22, #0, L0136
L0133  ldr      w8, [x0, #0x20]
L0134  cmp      w8, #4
L0135  b.eq     L0149
L0136  tst      w20, #0xff
L0137  b.eq     L0096
L0138  ldr      w8, [x0, #0x30]
L0139  ldr      w9, [sp, #0xc]
L0140  cmp      w8, w9
L0141  b.ne     L0149
L0142  b        L0096
L0143  ldr      x8, [x9, #0x20]
L0144  mov      x0, x24
L0145  mov      x1, x26
L0146  ldr      x8, [x8, #0xc0]
L0147  ldr      x2, [x8, #0x70]
L0148  bl       ext_0009
L0149  mov      x0, x21
L0150  add      w25, w25, #1
L0151  bl       FaBaoNewConfigMgr::get_FaBaoBaseConfigs@M4885
L0152  cbnz     x0, L0076
L0153  bl       ext_0010
L0154  mov      x0, x24
L0155  ldp      x29, x30, [sp, #0x60]
L0156  ldp      x20, x19, [sp, #0x50]
L0157  ldp      x22, x21, [sp, #0x40]
L0158  ldp      x24, x23, [sp, #0x30]
L0159  ldp      x26, x25, [sp, #0x20]
L0160  ldp      x28, x27, [sp, #0x10]
L0161  add      sp, sp, #0x70
L0162  ret

; 4904  C4Game.FaBaoNewConfigMgr::GetFaBaoUpgradeConfigs
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_0000
L0005  ldrb     w8, [x22, #0x983]
L0006  mov      w21, w2
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0xf38]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0xf40]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xf48]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0xf50]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0001
L0023  ldr      x0, [x0, #0xf58]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0xf60]
L0027  bl       ext_0002
L0028  mov      w8, #1
L0029  strb     w8, [x22, #0x983]
L0030  mov      x0, x19
L0031  mov      w1, w21
L0032  str      xzr, [sp, #8]
L0033  bl       FaBaoNewConfigMgr::GetGongFaConfigByFaBaoId@M4892
L0034  cbz      x0, L0114
L0035  mov      x8, x0
L0036  ldr      x0, [x19, #0x18]
L0037  cbz      x0, L0110
L0038  adrp     x9, ext_0001
L0039  ldr      x9, [x9, #0xf60]
L0040  ldr      w22, [x8, #0x30]
L0041  ldr      x1, [x9]
L0042  bl       ext_0003
L0043  cbz      x0, L0110
L0044  adrp     x8, ext_0001
L0045  ldr      x8, [x8, #0xf38]
L0046  add      x2, sp, #8
L0047  mov      w1, w20
L0048  ldr      x3, [x8]
L0049  bl       ext_0004
L0050  tbz      w0, #0, L0111
L0051  ldr      x8, [x19, #0x68]
L0052  cbz      x8, L0110
L0053  ldp      w2, w9, [x8, #0x18]
L0054  add      w9, w9, #1
L0055  cmp      w2, #1
L0056  stp      wzr, w9, [x8, #0x18]
L0057  b.lt     L0062
L0058  ldr      x0, [x8, #0x10]
L0059  mov      w1, wzr
L0060  mov      x3, xzr
L0061  bl       ext_0005
L0062  ldr      x0, [sp, #8]
L0063  cbz      x0, L0110
L0064  adrp     x23, ext_0001
L0065  adrp     x24, ext_0001
L0066  ldr      x23, [x23, #0xf58]
L0067  ldr      x24, [x24, #0xf40]
L0068  mov      w20, wzr
L0069  ldr      w8, [x0, #0x18]
L0070  cmp      w20, w8
L0071  b.ge     L0113
L0072  ldr      x2, [x23]
L0073  mov      w1, w20
L0074  bl       ext_0006
L0075  cbz      x0, L0110
L0076  ldrb     w8, [x0, #0x14]
L0077  cmp      w22, w8
L0078  b.ne     L0107
L0079  ldr      x0, [sp, #8]
L0080  cbz      x0, L0110
L0081  ldr      x2, [x23]
L0082  ldr      x21, [x19, #0x68]
L0083  mov      w1, w20
L0084  bl       ext_0006
L0085  cbz      x21, L0110
L0086  ldr      w10, [x21, #0x1c]
L0087  ldr      x8, [x21, #0x10]
L0088  ldr      x9, [x24]
L0089  add      w10, w10, #1
L0090  str      w10, [x21, #0x1c]
L0091  cbz      x8, L0110
L0092  ldrsw    x10, [x21, #0x18]
L0093  ldr      w11, [x8, #0x18]
L0094  mov      x1, x0
L0095  cmp      w10, w11
L0096  b.hs     L0102
L0097  add      w9, w10, #1
L0098  add      x8, x8, x10, lsl #3
L0099  str      w9, [x21, #0x18]
L0100  str      x1, [x8, #0x20]
L0101  b        L0107
L0102  ldr      x8, [x9, #0x20]
L0103  mov      x0, x21
L0104  ldr      x8, [x8, #0xc0]
L0105  ldr      x2, [x8, #0x70]
L0106  bl       ext_0007
L0107  ldr      x0, [sp, #8]
L0108  add      w20, w20, #1
L0109  cbnz     x0, L0069
L0110  bl       ext_0008
L0111  mov      x0, xzr
L0112  b        L0114
L0113  ldr      x0, [x19, #0x68]
L0114  ldp      x19, x30, [sp, #0x30]
L0115  ldp      x21, x20, [sp, #0x20]
L0116  ldp      x23, x22, [sp, #0x10]
L0117  ldr      x24, [sp], #0x40
L0118  ret

; 4905  C4Game.FaBaoNewConfigMgr::GetFaBaoUpgradeConfig
L0000  sub      sp, sp, #0x50
L0001  stp      x23, x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x23, ext_0000
L0005  ldrb     w8, [x23, #0x984]
L0006  mov      w19, w3
L0007  mov      w22, w2
L0008  mov      w20, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xf38]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xf68]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0xf70]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0xf78]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0001
L0024  ldr      x0, [x0, #0xf80]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0001
L0027  ldr      x0, [x0, #0xf60]
L0028  bl       ext_0002
L0029  mov      w8, #1
L0030  strb     w8, [x23, #0x984]
L0031  mov      x0, x21
L0032  mov      w1, w22
L0033  stp      xzr, xzr, [sp, #0x10]
L0034  stp      xzr, xzr, [sp]
L0035  bl       FaBaoNewConfigMgr::GetGongFaConfigByFaBaoId@M4892
L0036  cbz      x0, L0087
L0037  mov      x8, x0
L0038  ldr      x0, [x21, #0x18]
L0039  cbz      x0, L0093
L0040  adrp     x9, ext_0001
L0041  ldr      x9, [x9, #0xf60]
L0042  ldr      w22, [x8, #0x30]
L0043  ldr      x1, [x9]
L0044  bl       ext_0003
L0045  cbz      x0, L0093
L0046  adrp     x8, ext_0001
L0047  ldr      x8, [x8, #0xf38]
L0048  add      x2, sp, #0x18
L0049  mov      w1, w20
L0050  ldr      x3, [x8]
L0051  bl       ext_0004
L0052  tbz      w0, #0, L0078
L0053  ldr      x0, [sp, #0x18]
L0054  cbz      x0, L0093
L0055  adrp     x8, ext_0001
L0056  ldr      x8, [x8, #0xf80]
L0057  adrp     x23, ext_0001
L0058  adrp     x21, ext_0001
L0059  ldr      x1, [x8]
L0060  ldr      x23, [x23, #0xf70]
L0061  ldr      x21, [x21, #0xf68]
L0062  mov      x8, sp
L0063  bl       ext_0005
L0064  ldr      x1, [x23]
L0065  mov      x0, sp
L0066  bl       ext_0006
L0067  tbz      w0, #0, L0080
L0068  ldr      x20, [sp, #0x10]
L0069  cbz      x20, L0092
L0070  ldrb     w8, [x20, #0x14]
L0071  cmp      w22, w8
L0072  b.ne     L0064
L0073  ldr      w8, [x20, #0x18]
L0074  cmp      w8, w19
L0075  b.ne     L0064
L0076  mov      w19, #5
L0077  b        L0082
L0078  mov      x0, xzr
L0079  b        L0087
L0080  mov      x20, xzr
L0081  mov      w19, #2
L0082  ldr      x1, [x21]
L0083  mov      x0, sp
L0084  bl       ext_0007
L0085  cmp      w19, #5
L0086  csel     x0, x20, xzr, eq
L0087  ldp      x19, x30, [sp, #0x40]
L0088  ldp      x21, x20, [sp, #0x30]
L0089  ldp      x23, x22, [sp, #0x20]
L0090  add      sp, sp, #0x50
L0091  ret
L0092  bl       ext_0008
L0093  bl       ext_0008
L0094  b        L0095
L0095  mov      x20, x0
L0096  cmp      w1, #1
L0097  b.ne     L0108
L0098  mov      x0, x20
L0099  bl       ext_0009
L0100  ldr      x19, [x0]
L0101  bl       ext_0010
L0102  ldr      x1, [x21]
L0103  mov      x0, sp
L0104  bl       ext_0007
L0105  cbnz     x19, L0110
L0106  mov      x20, xzr
L0107  b        L0085
L0108  mov      x19, xzr
L0109  b        L0113
L0110  mov      x0, x19
L0111  bl       ext_0011
L0112  mov      x20, x0
L0113  ldr      x1, [x21]
L0114  mov      x0, sp
L0115  bl       ext_0007
L0116  cbnz     x19, L0119
L0117  mov      x0, x20
L0118  bl       ext_0012
L0119  mov      x0, x19
L0120  bl       ext_0011
L0121  bl       ext_0013

; 4917  C4Game.FaBaoNewConfigMgr::GetMaxLevel
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  ldrb     w8, [x21, #0x990]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xf50]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x990]
L0012  mov      x0, x20
L0013  mov      w1, w19
L0014  bl       FaBaoNewConfigMgr::GetFaBaoBaseConfig@M4898
L0015  cbz      x0, L0026
L0016  ldr      w1, [x0, #0x24]
L0017  mov      x0, x20
L0018  mov      w2, w19
L0019  bl       FaBaoNewConfigMgr::GetFaBaoUpgradeConfigs@M4904
L0020  cbz      x0, L0023
L0021  ldr      w8, [x0, #0x18]
L0022  sub      w0, w8, #1
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  ret
L0026  bl       ext_0003
