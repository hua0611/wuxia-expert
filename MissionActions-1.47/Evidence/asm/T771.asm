; 6781  C4Game.FaBaoNewDataMgr::UpdateFaBaoData
L0000  sub      sp, sp, #0x60
L0001  str      x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_0000
L0007  ldrb     w8, [x21, #0x143]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0064
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xd8]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0x428]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0x430]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0003
L0021  ldr      x0, [x0, #0x438]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0003
L0024  ldr      x0, [x0, #0x440]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0003
L0027  ldr      x0, [x0, #0x3c8]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0003
L0030  ldr      x0, [x0, #0x400]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0001
L0033  ldr      x0, [x0, #0x5e0]
L0034  bl       ext_0002
L0035  adrp     x0, ext_0003
L0036  ldr      x0, [x0, #0x408]
L0037  bl       ext_0002
L0038  adrp     x0, ext_0003
L0039  ldr      x0, [x0, #0x448]
L0040  bl       ext_0002
L0041  adrp     x0, ext_0003
L0042  ldr      x0, [x0, #0x450]
L0043  bl       ext_0002
L0044  adrp     x0, ext_0003
L0045  ldr      x0, [x0, #0x3d8]
L0046  bl       ext_0002
L0047  adrp     x0, ext_0003
L0048  ldr      x0, [x0, #0x3e0]
L0049  bl       ext_0002
L0050  adrp     x0, ext_0003
L0051  ldr      x0, [x0, #0x458]
L0052  bl       ext_0002
L0053  adrp     x0, ext_0003
L0054  ldr      x0, [x0, #0x460]
L0055  bl       ext_0002
L0056  adrp     x0, ext_0003
L0057  ldr      x0, [x0, #0x468]
L0058  bl       ext_0002
L0059  adrp     x0, ext_0001
L0060  ldr      x0, [x0, #0xe28]
L0061  bl       ext_0002
L0062  mov      w8, #1
L0063  strb     w8, [x21, #0x143]
L0064  str      xzr, [sp, #0x18]
L0065  stp      xzr, xzr, [sp]
L0066  cbz      x20, L0334
L0067  ldrb     w8, [x20, #0x10]
L0068  cmp      w8, #1
L0069  b.ne     L0271
L0070  ldr      x0, [x19, #0x10]
L0071  cbz      x0, L0341
L0072  adrp     x8, ext_0003
L0073  ldr      x8, [x8, #0x3c8]
L0074  adrp     x22, ext_0001
L0075  ldr      x1, [x8]
L0076  ldr      x22, [x22, #0xe28]
L0077  bl       ext_0004
L0078  ldr      w8, [x20, #0x14]
L0079  cbz      w8, L0127
L0080  adrp     x23, ext_0003
L0081  adrp     x24, ext_0003
L0082  adrp     x26, ext_0003
L0083  ldr      x23, [x23, #0x430]
L0084  ldr      x24, [x24, #0x460]
L0085  ldr      x26, [x26, #0x440]
L0086  mov      x25, xzr
L0087  ldr      x0, [x23]
L0088  bl       ext_0005
L0089  mov      x1, xzr
L0090  mov      x21, x0
L0091  bl       ext_0006
L0092  str      x21, [sp, #0x18]
L0093  ldr      x8, [x20, #0x18]
L0094  cbz      x8, L0341
L0095  ldr      w9, [x8, #0x18]
L0096  cmp      w25, w9
L0097  b.hs     L0342
L0098  ldr      x0, [x22]
L0099  add      x8, x8, x25, lsl #3
L0100  ldr      x21, [x8, #0x20]
L0101  ldr      w9, [x0, #0xe0]
L0102  cbnz     w9, L0104
L0103  bl       ext_0007
L0104  ldr      x2, [x24]
L0105  add      x1, sp, #0x18
L0106  mov      x0, x21
L0107  bl       ext_0008
L0108  ldr      x8, [x20, #0x18]
L0109  cbz      x8, L0341
L0110  ldr      w9, [x8, #0x18]
L0111  cmp      w25, w9
L0112  b.hs     L0342
L0113  add      x8, x8, x25, lsl #3
L0114  ldr      x8, [x8, #0x20]
L0115  cbz      x8, L0341
L0116  ldr      x0, [x19, #0x10]
L0117  cbz      x0, L0341
L0118  ldr      x2, [sp, #0x18]
L0119  ldr      w1, [x8, #0x10]
L0120  ldr      x3, [x26]
L0121  bl       ext_0009
L0122  ldr      w8, [x20, #0x14]
L0123  add      w9, w25, #1
L0124  sxtw     x25, w9
L0125  cmp      x25, x8
L0126  b.lt     L0087
L0127  ldr      x8, [x19, #0x18]
L0128  cbz      x8, L0341
L0129  ldp      w2, w9, [x8, #0x18]
L0130  add      w9, w9, #1
L0131  cmp      w2, #1
L0132  stp      wzr, w9, [x8, #0x18]
L0133  b.lt     L0138
L0134  ldr      x0, [x8, #0x10]
L0135  mov      w1, wzr
L0136  mov      x3, xzr
L0137  bl       ext_0010
L0138  ldr      w8, [x20, #0x28]
L0139  cbz      w8, L0198
L0140  adrp     x23, ext_0003
L0141  adrp     x24, ext_0003
L0142  adrp     x26, ext_0003
L0143  ldr      x23, [x23, #0x428]
L0144  ldr      x24, [x24, #0x458]
L0145  ldr      x26, [x26, #0x448]
L0146  mov      x25, xzr
L0147  ldr      x0, [x23]
L0148  bl       ext_0005
L0149  mov      x1, xzr
L0150  mov      x21, x0
L0151  bl       ext_0011
L0152  str      x21, [sp, #8]
L0153  ldr      x8, [x20, #0x30]
L0154  cbz      x8, L0341
L0155  ldr      w9, [x8, #0x18]
L0156  cmp      w25, w9
L0157  b.hs     L0342
L0158  ldr      x0, [x22]
L0159  add      x8, x8, x25, lsl #3
L0160  ldr      x21, [x8, #0x20]
L0161  ldr      w9, [x0, #0xe0]
L0162  cbnz     w9, L0164
L0163  bl       ext_0007
L0164  ldr      x2, [x24]
L0165  add      x1, sp, #8
L0166  mov      x0, x21
L0167  bl       ext_0008
L0168  ldr      x1, [sp, #8]
L0169  cbz      x1, L0341
L0170  ldr      w8, [x1, #0x10]
L0171  cbz      w8, L0193
L0172  ldr      x0, [x19, #0x18]
L0173  cbz      x0, L0341
L0174  ldr      w10, [x0, #0x1c]
L0175  ldr      x8, [x0, #0x10]
L0176  ldr      x9, [x26]
L0177  add      w10, w10, #1
L0178  str      w10, [x0, #0x1c]
L0179  cbz      x8, L0341
L0180  ldrsw    x10, [x0, #0x18]
L0181  ldr      w11, [x8, #0x18]
L0182  cmp      w10, w11
L0183  b.hs     L0189
L0184  add      w9, w10, #1
L0185  add      x8, x8, x10, lsl #3
L0186  str      w9, [x0, #0x18]
L0187  str      x1, [x8, #0x20]
L0188  b        L0193
L0189  ldr      x8, [x9, #0x20]
L0190  ldr      x8, [x8, #0xc0]
L0191  ldr      x2, [x8, #0x70]
L0192  bl       ext_0012
L0193  ldr      w8, [x20, #0x28]
L0194  add      w9, w25, #1
L0195  sxtw     x25, w9
L0196  cmp      x25, x8
L0197  b.lt     L0147
L0198  ldr      x8, [x19, #0x20]
L0199  cbz      x8, L0341
L0200  ldp      w2, w9, [x8, #0x18]
L0201  add      w9, w9, #1
L0202  cmp      w2, #1
L0203  stp      wzr, w9, [x8, #0x18]
L0204  b.lt     L0209
L0205  ldr      x0, [x8, #0x10]
L0206  mov      w1, wzr
L0207  mov      x3, xzr
L0208  bl       ext_0010
L0209  ldr      w8, [x20, #0x38]
L0210  cbz      w8, L0266
L0211  adrp     x23, ext_0003
L0212  adrp     x24, ext_0003
L0213  adrp     x26, ext_0003
L0214  ldr      x23, [x23, #0x438]
L0215  ldr      x24, [x24, #0x468]
L0216  ldr      x26, [x26, #0x450]
L0217  mov      x25, xzr
L0218  ldr      x0, [x23]
L0219  bl       ext_0005
L0220  mov      x1, xzr
L0221  mov      x21, x0
L0222  bl       ext_0013
L0223  str      x21, [sp]
L0224  ldr      x8, [x20, #0x40]
L0225  cbz      x8, L0341
L0226  ldr      w9, [x8, #0x18]
L0227  cmp      w25, w9
L0228  b.hs     L0342
L0229  ldr      x0, [x22]
L0230  add      x8, x8, x25, lsl #3
L0231  ldr      x21, [x8, #0x20]
L0232  ldr      w9, [x0, #0xe0]
L0233  cbnz     w9, L0235
L0234  bl       ext_0007
L0235  ldr      x2, [x24]
L0236  mov      x1, sp
L0237  mov      x0, x21
L0238  bl       ext_0008
L0239  ldr      x0, [x19, #0x20]
L0240  cbz      x0, L0341
L0241  ldr      w10, [x0, #0x1c]
L0242  ldr      x1, [sp]
L0243  ldr      x8, [x0, #0x10]
L0244  ldr      x9, [x26]
L0245  add      w10, w10, #1
L0246  str      w10, [x0, #0x1c]
L0247  cbz      x8, L0341
L0248  ldrsw    x10, [x0, #0x18]
L0249  ldr      w11, [x8, #0x18]
L0250  cmp      w10, w11
L0251  b.hs     L0257
L0252  add      w9, w10, #1
L0253  add      x8, x8, x10, lsl #3
L0254  str      w9, [x0, #0x18]
L0255  str      x1, [x8, #0x20]
L0256  b        L0261
L0257  ldr      x8, [x9, #0x20]
L0258  ldr      x8, [x8, #0xc0]
L0259  ldr      x2, [x8, #0x70]
L0260  bl       ext_0012
L0261  ldr      w8, [x20, #0x38]
L0262  add      w9, w25, #1
L0263  sxtw     x25, w9
L0264  cmp      x25, x8
L0265  b.lt     L0218
L0266  ldr      x8, [x20, #0x20]
L0267  str      x8, [x19, #0x50]
L0268  ldr      x8, [x20, #0x48]
L0269  str      x8, [x19, #0x58]
L0270  b        L0284
L0271  ldr      x8, [x20, #0x20]
L0272  mov      x0, x19
L0273  mov      x1, x20
L0274  str      x8, [x19, #0x50]
L0275  ldr      x8, [x20, #0x48]
L0276  str      x8, [x19, #0x58]
L0277  bl       FaBaoNewDataMgr::UpdateFaBaoNewList@M6794
L0278  mov      x0, x19
L0279  mov      x1, x20
L0280  bl       FaBaoNewDataMgr::UpdateFaBaoNewBattleList@M6795
L0281  mov      x0, x19
L0282  mov      x1, x20
L0283  bl       FaBaoNewDataMgr::UpdateFaBaoNewSuitList@M6796
L0284  adrp     x21, ext_0001
L0285  adrp     x20, ext_0003
L0286  ldr      x21, [x21, #0x5e0]
L0287  ldr      x20, [x20, #0x400]
L0288  mov      x0, x19
L0289  bl       FaBaoNewDataMgr::UpdateFaBaoRed@M6784
L0290  ldr      x0, [x21]
L0291  ldr      w8, [x0, #0xe0]
L0292  cbnz     w8, L0294
L0293  bl       ext_0007
L0294  ldr      x0, [x20]
L0295  bl       ext_0014
L0296  cbz      x0, L0341
L0297  adrp     x10, ext_0003
L0298  ldr      x8, [x0]
L0299  ldr      x10, [x10, #0x408]
L0300  adrp     x20, ext_0001
L0301  mov      x19, x0
L0302  ldrh     w9, [x8, #0x12e]
L0303  ldr      x1, [x10]
L0304  ldr      x20, [x20, #0xd8]
L0305  cbz      x9, L0314
L0306  ldr      x10, [x8, #0xb0]
L0307  add      x10, x10, #8
L0308  ldur     x11, [x10, #-8]
L0309  cmp      x11, x1
L0310  b.eq     L0318
L0311  subs     x9, x9, #1
L0312  add      x10, x10, #0x10
L0313  b.ne     L0308
L0314  mov      w2, #1
L0315  mov      x0, x19
L0316  bl       ext_0015
L0317  b        L0322
L0318  ldr      w9, [x10]
L0319  add      w9, w9, #1
L0320  add      x8, x8, w9, sxtw #4
L0321  add      x0, x8, #0x138
L0322  ldp      x8, x1, [x0]
L0323  mov      x0, x19
L0324  blr      x8
L0325  ldr      x0, [x20]
L0326  bl       ext_0016
L0327  cbz      x0, L0341
L0328  ldr      x8, [x0, #0x48]
L0329  cbz      x8, L0334
L0330  ldr      x0, [x8, #0x200]
L0331  cbz      x0, L0341
L0332  mov      x1, xzr
L0333  bl       HeroDataMgr::FightPlanHeroUpdateAttr@M18861
L0334  ldp      x19, x30, [sp, #0x50]
L0335  ldp      x21, x20, [sp, #0x40]
L0336  ldp      x23, x22, [sp, #0x30]
L0337  ldp      x25, x24, [sp, #0x20]
L0338  ldr      x26, [sp, #0x10]
L0339  add      sp, sp, #0x60
L0340  ret
L0341  bl       ext_0017
L0342  bl       ext_0018

; 6794  C4Game.FaBaoNewDataMgr::UpdateFaBaoNewList
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x21, ext_0000
L0008  ldrb     w8, [x21, #0x150]
L0009  mov      x20, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0050
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x430]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x440]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0x470]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0x478]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0x400]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0003
L0028  ldr      x0, [x0, #0x5e0]
L0029  bl       ext_0002
L0030  adrp     x0, ext_0001
L0031  ldr      x0, [x0, #0x408]
L0032  bl       ext_0002
L0033  adrp     x0, ext_0004
L0034  ldr      x0, [x0, #0xa58]
L0035  bl       ext_0002
L0036  adrp     x0, ext_0004
L0037  ldr      x0, [x0, #0xa80]
L0038  bl       ext_0002
L0039  adrp     x0, ext_0004
L0040  ldr      x0, [x0, #0xa88]
L0041  bl       ext_0002
L0042  adrp     x0, ext_0001
L0043  ldr      x0, [x0, #0x460]
L0044  bl       ext_0002
L0045  adrp     x0, ext_0003
L0046  ldr      x0, [x0, #0xe28]
L0047  bl       ext_0002
L0048  mov      w8, #1
L0049  strb     w8, [x21, #0x150]
L0050  stp      xzr, xzr, [sp]
L0051  cbz      x20, L0245
L0052  ldr      w8, [x20, #0x14]
L0053  cbz      w8, L0186
L0054  adrp     x23, ext_0001
L0055  adrp     x24, ext_0001
L0056  adrp     x26, ext_0004
L0057  adrp     x27, ext_0003
L0058  adrp     x28, ext_0001
L0059  ldr      x23, [x23, #0x478]
L0060  ldr      x24, [x24, #0x470]
L0061  ldr      x26, [x26, #0xa58]
L0062  ldr      x27, [x27, #0xe28]
L0063  ldr      x28, [x28, #0x460]
L0064  mov      x25, xzr
L0065  ldr      x8, [x20, #0x18]
L0066  cbz      x8, L0245
L0067  ldr      w9, [x8, #0x18]
L0068  cmp      w25, w9
L0069  b.hs     L0246
L0070  ldr      x0, [x19, #0x10]
L0071  cbz      x0, L0245
L0072  add      x8, x8, x25, lsl #3
L0073  ldr      x21, [x8, #0x20]
L0074  mov      w29, wzr
L0075  mov      w22, #-1
L0076  ldr      x1, [x23]
L0077  bl       ext_0005
L0078  add      w22, w22, #1
L0079  cmp      w22, w0
L0080  b.ge     L0130
L0081  cbz      x21, L0245
L0082  ldr      x0, [x19, #0x10]
L0083  cbz      x0, L0245
L0084  ldr      w1, [x21, #0x10]
L0085  ldr      x3, [x24]
L0086  add      x2, sp, #8
L0087  bl       ext_0006
L0088  tbz      w0, #0, L0127
L0089  ldr      x8, [sp, #8]
L0090  cbz      x8, L0245
L0091  ldrb     w8, [x8, #0x1c]
L0092  cbnz     w8, L0118
L0093  ldrb     w8, [x21, #0x1c]
L0094  cmp      w8, #1
L0095  b.ne     L0118
L0096  ldr      x0, [x19, #0x68]
L0097  cbz      x0, L0245
L0098  ldr      w10, [x0, #0x1c]
L0099  ldr      w1, [x21, #0x10]
L0100  ldr      x8, [x0, #0x10]
L0101  ldr      x9, [x26]
L0102  add      w10, w10, #1
L0103  str      w10, [x0, #0x1c]
L0104  cbz      x8, L0245
L0105  ldrsw    x10, [x0, #0x18]
L0106  ldr      w11, [x8, #0x18]
L0107  cmp      w10, w11
L0108  b.hs     L0114
L0109  add      w9, w10, #1
L0110  add      x8, x8, x10, lsl #2
L0111  str      w9, [x0, #0x18]
L0112  str      w1, [x8, #0x20]
L0113  b        L0118
L0114  ldr      x8, [x9, #0x20]
L0115  ldr      x8, [x8, #0xc0]
L0116  ldr      x2, [x8, #0x70]
L0117  bl       ext_0007
L0118  ldr      x0, [x27]
L0119  ldr      w8, [x0, #0xe0]
L0120  cbnz     w8, L0122
L0121  bl       ext_0008
L0122  ldr      x2, [x28]
L0123  add      x1, sp, #8
L0124  mov      x0, x21
L0125  bl       ext_0009
L0126  mov      w29, #1
L0127  ldr      x0, [x19, #0x10]
L0128  cbnz     x0, L0076
L0129  b        L0245
L0130  tbnz     w29, #0, L0181
L0131  adrp     x8, ext_0001
L0132  ldr      x8, [x8, #0x430]
L0133  ldr      x0, [x8]
L0134  bl       ext_0010
L0135  mov      x1, xzr
L0136  mov      x22, x0
L0137  bl       ext_0011
L0138  ldr      x0, [x27]
L0139  str      x22, [sp]
L0140  ldr      w8, [x0, #0xe0]
L0141  cbnz     w8, L0143
L0142  bl       ext_0008
L0143  ldr      x2, [x28]
L0144  mov      x1, sp
L0145  mov      x0, x21
L0146  bl       ext_0009
L0147  cbz      x21, L0245
L0148  ldr      x0, [x19, #0x10]
L0149  cbz      x0, L0245
L0150  adrp     x8, ext_0001
L0151  ldr      x2, [sp]
L0152  ldr      w1, [x21, #0x10]
L0153  ldr      x8, [x8, #0x440]
L0154  ldr      x3, [x8]
L0155  bl       ext_0012
L0156  ldrb     w8, [x21, #0x1c]
L0157  cmp      w8, #1
L0158  b.ne     L0181
L0159  ldr      x0, [x19, #0x68]
L0160  cbz      x0, L0245
L0161  ldr      w10, [x0, #0x1c]
L0162  ldr      w1, [x21, #0x10]
L0163  ldr      x8, [x0, #0x10]
L0164  ldr      x9, [x26]
L0165  add      w10, w10, #1
L0166  str      w10, [x0, #0x1c]
L0167  cbz      x8, L0245
L0168  ldrsw    x10, [x0, #0x18]
L0169  ldr      w11, [x8, #0x18]
L0170  cmp      w10, w11
L0171  b.hs     L0177
L0172  add      w9, w10, #1
L0173  add      x8, x8, x10, lsl #2
L0174  str      w9, [x0, #0x18]
L0175  str      w1, [x8, #0x20]
L0176  b        L0181
L0177  ldr      x8, [x9, #0x20]
L0178  ldr      x8, [x8, #0xc0]
L0179  ldr      x2, [x8, #0x70]
L0180  bl       ext_0007
L0181  ldr      w8, [x20, #0x14]
L0182  add      w9, w25, #1
L0183  sxtw     x25, w9
L0184  cmp      x25, x8
L0185  b.lt     L0065
L0186  ldr      x8, [x19, #0x68]
L0187  cbz      x8, L0245
L0188  ldr      w8, [x8, #0x18]
L0189  cmp      w8, #1
L0190  b.lt     L0237
L0191  adrp     x8, ext_0003
L0192  ldr      x8, [x8, #0x5e0]
L0193  adrp     x20, ext_0001
L0194  ldr      x0, [x8]
L0195  ldr      w8, [x0, #0xe0]
L0196  ldr      x20, [x20, #0x400]
L0197  cbnz     w8, L0199
L0198  bl       ext_0008
L0199  ldr      x0, [x20]
L0200  bl       ext_0013
L0201  ldr      x8, [x19, #0x68]
L0202  cbz      x8, L0245
L0203  adrp     x9, ext_0004
L0204  ldr      x9, [x9, #0xa88]
L0205  mov      x19, x0
L0206  mov      x0, x8
L0207  mov      w1, wzr
L0208  ldr      x2, [x9]
L0209  bl       ext_0014
L0210  cbz      x19, L0245
L0211  adrp     x10, ext_0001
L0212  ldr      x8, [x19]
L0213  ldr      x10, [x10, #0x408]
L0214  mov      w20, w0
L0215  ldrh     w9, [x8, #0x12e]
L0216  ldr      x1, [x10]
L0217  cbz      x9, L0226
L0218  ldr      x10, [x8, #0xb0]
L0219  add      x10, x10, #8
L0220  ldur     x11, [x10, #-8]
L0221  cmp      x11, x1
L0222  b.eq     L0230
L0223  subs     x9, x9, #1
L0224  add      x10, x10, #0x10
L0225  b.ne     L0220
L0226  mov      x0, x19
L0227  mov      w2, wzr
L0228  bl       ext_0015
L0229  b        L0233
L0230  ldrsw    x9, [x10]
L0231  add      x8, x8, x9, lsl #4
L0232  add      x0, x8, #0x138
L0233  ldp      x8, x2, [x0]
L0234  mov      x0, x19
L0235  mov      w1, w20
L0236  blr      x8
L0237  ldp      x29, x30, [sp, #0x60]
L0238  ldp      x20, x19, [sp, #0x50]
L0239  ldp      x22, x21, [sp, #0x40]
L0240  ldp      x24, x23, [sp, #0x30]
L0241  ldp      x26, x25, [sp, #0x20]
L0242  ldp      x28, x27, [sp, #0x10]
L0243  add      sp, sp, #0x70
L0244  ret
L0245  bl       ext_0016
L0246  bl       ext_0017

; 6802  C4Game.FaBaoNewDataMgr::GetFaBaoNewData
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x158]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x470]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x158]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x10]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0x470]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_0003
L0022  ldr      x8, [sp, #8]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     x0, x8, xzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_0004

; 6813  C4Game.FaBaoNewDataMgr::IsLevelMax
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x163]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x140]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x163]
L0013  mov      x0, x20
L0014  mov      w1, w19
L0015  bl       FaBaoNewDataMgr::GetFaBaoNewData@M6802
L0016  cbz      x0, L0056
L0017  adrp     x22, ext_0001
L0018  ldr      x22, [x22, #0x140]
L0019  mov      x20, x0
L0020  ldr      x0, [x22]
L0021  bl       ext_0003
L0022  cbz      x0, L0060
L0023  mov      w1, w19
L0024  mov      x2, xzr
L0025  bl       FaBaoNewConfigMgr::GetMaxLevel@M4917
L0026  ldr      x8, [x22]
L0027  mov      w21, w0
L0028  mov      x0, x8
L0029  bl       ext_0003
L0030  cbz      x0, L0060
L0031  mov      w1, w19
L0032  mov      x2, xzr
L0033  bl       FaBaoNewConfigMgr::GetFaBaoBaseConfig@M4898
L0034  ldr      x8, [x22]
L0035  mov      x22, x0
L0036  mov      x0, x8
L0037  bl       ext_0003
L0038  cbz      x22, L0060
L0039  cbz      x0, L0060
L0040  ldrh     w8, [x20, #0x16]
L0041  ldr      w1, [x22, #0x24]
L0042  mov      w2, w19
L0043  mov      x4, xzr
L0044  add      w3, w8, #1
L0045  bl       FaBaoNewConfigMgr::GetFaBaoUpgradeConfig@M4905
L0046  cbz      x0, L0053
L0047  ldr      w8, [x0, #0x1c]
L0048  ldrh     w9, [x20, #0x14]
L0049  cmp      w8, w9
L0050  b.ls     L0053
L0051  mov      w0, #1
L0052  b        L0056
L0053  ldrh     w8, [x20, #0x16]
L0054  cmp      w21, w8
L0055  cset     w0, le
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  ldr      x22, [sp], #0x30
L0059  ret
L0060  bl       ext_0004

; 6817  C4Game.FaBaoNewDataMgr::CanLvUp
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x23, ext_0001
L0005  ldrb     w8, [x21, #0x167]
L0006  ldr      x23, [x23, #0x140]
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0x100]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0002
L0014  ldr      x0, [x0, #0xd8]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0x140]
L0018  bl       ext_0003
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0x167]
L0021  mov      x0, x20
L0022  mov      w1, w19
L0023  bl       FaBaoNewDataMgr::GetFaBaoNewData@M6802
L0024  ldr      x8, [x23]
L0025  mov      x21, x0
L0026  mov      x0, x8
L0027  bl       ext_0004
L0028  cbz      x0, L0118
L0029  mov      w1, w19
L0030  mov      x2, xzr
L0031  bl       FaBaoNewConfigMgr::GetFaBaoBaseConfig@M4898
L0032  mov      x22, x0
L0033  mov      w0, wzr
L0034  cbz      x21, L0043
L0035  cbz      x22, L0043
L0036  ldrb     w8, [x21, #0x1c]
L0037  cbz      w8, L0042
L0038  mov      x0, x20
L0039  mov      w1, w19
L0040  bl       FaBaoNewDataMgr::IsLevelMax@M6813
L0041  tbz      w0, #0, L0047
L0042  mov      w0, wzr
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldp      x23, x22, [sp], #0x30
L0046  ret
L0047  ldr      x0, [x23]
L0048  bl       ext_0004
L0049  cbz      x0, L0118
L0050  ldrh     w3, [x21, #0x16]
L0051  ldr      w1, [x22, #0x24]
L0052  mov      w2, w19
L0053  mov      x4, xzr
L0054  bl       FaBaoNewConfigMgr::GetFaBaoUpgradeConfig@M4905
L0055  cbz      x0, L0043
L0056  adrp     x20, ext_0002
L0057  ldr      x20, [x20, #0xd8]
L0058  mov      x19, x0
L0059  ldr      x0, [x20]
L0060  bl       ext_0005
L0061  cbz      x0, L0118
L0062  ldr      x8, [x0, #0x48]
L0063  cbz      x8, L0042
L0064  ldr      x0, [x20]
L0065  bl       ext_0005
L0066  cbz      x0, L0118
L0067  ldr      x0, [x0, #0x48]
L0068  cbz      x0, L0118
L0069  ldr      w1, [x19, #0x20]
L0070  mov      x2, xzr
L0071  bl       PlayerData::GetMoney@M9474
L0072  ldr      w8, [x19, #0x24]
L0073  cmp      w0, w8
L0074  b.lo     L0042
L0075  ldr      x8, [x19, #0x28]
L0076  cbz      x8, L0118
L0077  adrp     x22, ext_0002
L0078  ldr      x22, [x22, #0x100]
L0079  mov      w23, #4
L0080  ldr      w9, [x8, #0x18]
L0081  sub      x21, x23, #4
L0082  cmp      w21, w9
L0083  b.ge     L0119
L0084  cmp      w21, w9
L0085  b.hs     L0121
L0086  ldr      x8, [x8, x23, lsl #3]
L0087  cbz      x8, L0118
L0088  ldr      w20, [x8, #0x10]
L0089  cbz      w20, L0104
L0090  ldr      x0, [x22]
L0091  ldr      w21, [x8, #0x14]
L0092  ldr      w9, [x0, #0xe0]
L0093  cbnz     w9, L0095
L0094  bl       ext_0006
L0095  mov      w0, w20
L0096  mov      w1, w21
L0097  mov      w2, wzr
L0098  mov      x3, xzr
L0099  mov      x4, xzr
L0100  bl       ActorHelper::CheckItemEnough@M7
L0101  tbz      w0, #0, L0042
L0102  ldr      x8, [x19, #0x28]
L0103  b        L0116
L0104  bl       FaBaoNewDataMgr::GetAllChipCount@M6837
L0105  ldr      x8, [x19, #0x28]
L0106  cbz      x8, L0118
L0107  ldr      w9, [x8, #0x18]
L0108  cmp      w21, w9
L0109  b.hs     L0121
L0110  ldr      x9, [x8, x23, lsl #3]
L0111  cbz      x9, L0118
L0112  ldr      w9, [x9, #0x14]
L0113  sxtw     x10, w0
L0114  cmp      x10, x9
L0115  b.lt     L0042
L0116  add      x23, x23, #1
L0117  cbnz     x8, L0080
L0118  bl       ext_0007
L0119  mov      w0, #1
L0120  b        L0043
L0121  bl       ext_0008

; 6832  C4Game.FaBaoNewDataMgr::get_SelectCostIDDict
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x173]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x420]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0x978]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x173]
L0014  ldr      x0, [x19, #0x40]
L0015  cbnz     x0, L0027
L0016  adrp     x8, ext_0003
L0017  ldr      x8, [x8, #0x978]
L0018  ldr      x0, [x8]
L0019  bl       ext_0004
L0020  cbz      x0, L0031
L0021  adrp     x8, ext_0001
L0022  ldr      x8, [x8, #0x420]
L0023  ldr      x1, [x8]
L0024  bl       ext_0005
L0025  str      x0, [x19, #0x40]
L0026  cbz      x0, L0031
L0027  ldr      x0, [x0, #0x18]
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldr      x20, [sp], #0x20
L0030  ret
L0031  bl       ext_0006

; 6834  C4Game.FaBaoNewDataMgr::GetCostSum
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x175]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x658]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x540]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x660]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x668]
L0019  bl       ext_0002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0x175]
L0022  mov      x0, x20
L0023  str      xzr, [sp, #8]
L0024  bl       FaBaoNewDataMgr::get_SelectCostIDDict@M6832
L0025  cbz      x0, L0057
L0026  adrp     x8, ext_0003
L0027  ldr      x8, [x8, #0x540]
L0028  add      x2, sp, #8
L0029  mov      w1, w19
L0030  ldr      x3, [x8]
L0031  bl       ext_0004
L0032  tbz      w0, #0, L0052
L0033  adrp     x8, ext_0001
L0034  ldr      x8, [x8, #0x668]
L0035  adrp     x20, ext_0001
L0036  adrp     x21, ext_0001
L0037  ldr      x19, [sp, #8]
L0038  ldr      x0, [x8]
L0039  ldr      x20, [x20, #0x658]
L0040  ldr      x21, [x21, #0x660]
L0041  bl       ext_0005
L0042  ldr      x2, [x20]
L0043  mov      x1, xzr
L0044  mov      x3, xzr
L0045  mov      x20, x0
L0046  bl       ext_0006
L0047  ldr      x2, [x21]
L0048  mov      x0, x19
L0049  mov      x1, x20
L0050  bl       ext_0007
L0051  b        L0053
L0052  mov      w0, wzr
L0053  ldp      x19, x30, [sp, #0x20]
L0054  ldp      x21, x20, [sp, #0x10]
L0055  add      sp, sp, #0x30
L0056  ret
L0057  bl       ext_0008

; 6837  C4Game.FaBaoNewDataMgr::GetAllChipCount
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x19, ext_0000
L0005  adrp     x20, ext_0001
L0006  ldrb     w8, [x19, #0x178]
L0007  ldr      x20, [x20, #0x140]
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_0002
L0010  ldr      x0, [x0, #0x5f0]
L0011  bl       ext_0003
L0012  adrp     x0, ext_0002
L0013  ldr      x0, [x0, #0x5f8]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x140]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0002
L0019  ldr      x0, [x0, #0x600]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0x5a0]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x19, #0x178]
L0026  ldr      x0, [x20]
L0027  bl       ext_0004
L0028  cbz      x0, L0074
L0029  adrp     x22, ext_0002
L0030  ldr      x22, [x22, #0x5a0]
L0031  mov      x1, xzr
L0032  bl       FaBaoNewConfigMgr::GetJueUpFragmentConfigs@M4874
L0033  ldr      x8, [x22]
L0034  mov      x19, x0
L0035  ldr      w9, [x8, #0xe0]
L0036  cbnz     w9, L0040
L0037  mov      x0, x8
L0038  bl       ext_0005
L0039  ldr      x8, [x22]
L0040  ldr      x9, [x8, #0xb8]
L0041  adrp     x23, ext_0002
L0042  ldr      x20, [x9, #0x10]
L0043  ldr      x23, [x23, #0x5f0]
L0044  cbnz     x20, L0066
L0045  adrp     x24, ext_0002
L0046  adrp     x20, ext_0002
L0047  ldr      w9, [x8, #0xe0]
L0048  ldr      x24, [x24, #0x5f8]
L0049  ldr      x20, [x20, #0x600]
L0050  cbnz     w9, L0054
L0051  mov      x0, x8
L0052  bl       ext_0005
L0053  ldr      x8, [x22]
L0054  ldr      x8, [x8, #0xb8]
L0055  ldr      x0, [x24]
L0056  ldr      x21, [x8]
L0057  bl       ext_0006
L0058  ldr      x2, [x20]
L0059  mov      x1, x21
L0060  mov      x3, xzr
L0061  mov      x20, x0
L0062  bl       ext_0007
L0063  ldr      x8, [x22]
L0064  ldr      x8, [x8, #0xb8]
L0065  str      x20, [x8, #0x10]
L0066  ldr      x2, [x23]
L0067  mov      x0, x19
L0068  mov      x1, x20
L0069  ldp      x19, x30, [sp, #0x30]
L0070  ldp      x21, x20, [sp, #0x20]
L0071  ldp      x23, x22, [sp, #0x10]
L0072  ldr      x24, [sp], #0x40
L0073  b        ext_0008
L0074  bl       ext_0009
