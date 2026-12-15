; 46438  C4Game.DrawCardHelper::DrawCardReq
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_0000
L0005  adrp     x24, ext_0001
L0006  ldrb     w8, [x23, #0x9a6]
L0007  ldr      x24, [x24, #0x590]
L0008  mov      w20, w3
L0009  mov      x19, x2
L0010  mov      w21, w1
L0011  mov      w22, w0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x590]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x23, #0x9a6]
L0018  ldr      x0, [x24]
L0019  bl       ext_0003
L0020  cbz      x0, L0035
L0021  mov      w1, w22
L0022  mov      x2, xzr
L0023  bl       DrawCardConfigMgr::GetBootyPoolConfig@M5624
L0024  cbz      x0, L0029
L0025  and      w1, w21, #1
L0026  and      w3, w20, #1
L0027  mov      x2, x19
L0028  bl       DrawCardHelper::DoDrawCard@M46439
L0029  ldp      x19, x30, [sp, #0x30]
L0030  ldp      x21, x20, [sp, #0x20]
L0031  ldp      x23, x22, [sp, #0x10]
L0032  mov      w0, wzr
L0033  ldr      x24, [sp], #0x40
L0034  ret
L0035  bl       ext_0004

; 46439  C4Game.DrawCardHelper::DoDrawCard
L0000  sub      sp, sp, #0x80
L0001  str      d8, [sp, #0x10]
L0002  stp      x28, x27, [sp, #0x20]
L0003  stp      x26, x25, [sp, #0x30]
L0004  stp      x24, x23, [sp, #0x40]
L0005  stp      x22, x21, [sp, #0x50]
L0006  stp      x20, x19, [sp, #0x60]
L0007  stp      x29, x30, [sp, #0x70]
L0008  adrp     x19, ext_0000
L0009  adrp     x24, ext_0001
L0010  ldrb     w8, [x19, #0x9a7]
L0011  ldr      x24, [x24, #0x598]
L0012  mov      w22, w3
L0013  mov      x20, x2
L0014  mov      w21, w1
L0015  mov      x23, x0
L0016  tbnz     w8, #0, L0097
L0017  adrp     x0, ext_0002
L0018  ldr      x0, [x0, #0xd0]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0004
L0021  ldr      x0, [x0, #0xb28]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0002
L0024  ldr      x0, [x0, #0x100]
L0025  bl       ext_0003
L0026  adrp     x0, ext_0002
L0027  ldr      x0, [x0, #0xd8]
L0028  bl       ext_0003
L0029  adrp     x0, ext_0005
L0030  ldr      x0, [x0, #0x700]
L0031  bl       ext_0003
L0032  adrp     x0, ext_0006
L0033  ldr      x0, [x0, #0xc60]
L0034  bl       ext_0003
L0035  adrp     x0, ext_0007
L0036  ldr      x0, [x0, #0x8c8]
L0037  bl       ext_0003
L0038  adrp     x0, ext_0001
L0039  ldr      x0, [x0, #0x5a0]
L0040  bl       ext_0003
L0041  adrp     x0, ext_0002
L0042  ldr      x0, [x0, #0x9d0]
L0043  bl       ext_0003
L0044  adrp     x0, ext_0008
L0045  ldr      x0, [x0, #0xbb0]
L0046  bl       ext_0003
L0047  adrp     x0, ext_0002
L0048  ldr      x0, [x0, #0x5e0]
L0049  bl       ext_0003
L0050  adrp     x0, ext_0002
L0051  ldr      x0, [x0, #0x9d8]
L0052  bl       ext_0003
L0053  adrp     x0, ext_0008
L0054  ldr      x0, [x0, #0xbb8]
L0055  bl       ext_0003
L0056  adrp     x0, ext_0009
L0057  ldr      x0, [x0, #0xbf0]
L0058  bl       ext_0003
L0059  adrp     x0, ext_0010
L0060  ldr      x0, [x0, #0x168]
L0061  bl       ext_0003
L0062  adrp     x0, ext_0009
L0063  ldr      x0, [x0, #0xb58]
L0064  bl       ext_0003
L0065  adrp     x0, ext_0002
L0066  ldr      x0, [x0, #0x640]
L0067  bl       ext_0003
L0068  adrp     x0, ext_0001
L0069  ldr      x0, [x0, #0x5a8]
L0070  bl       ext_0003
L0071  adrp     x0, ext_0001
L0072  ldr      x0, [x0, #0x598]
L0073  bl       ext_0003
L0074  adrp     x0, ext_0001
L0075  ldr      x0, [x0, #0x5b0]
L0076  bl       ext_0003
L0077  adrp     x0, ext_0001
L0078  ldr      x0, [x0, #0x5b8]
L0079  bl       ext_0003
L0080  adrp     x0, ext_0002
L0081  ldr      x0, [x0, #0x708]
L0082  bl       ext_0003
L0083  adrp     x0, ext_0002
L0084  ldr      x0, [x0, #0xf8]
L0085  bl       ext_0003
L0086  adrp     x0, ext_0011
L0087  ldr      x0, [x0, #0x148]
L0088  bl       ext_0003
L0089  adrp     x0, ext_0012
L0090  ldr      x0, [x0, #0xbf0]
L0091  bl       ext_0003
L0092  adrp     x0, ext_0001
L0093  ldr      x0, [x0, #0x5c0]
L0094  bl       ext_0003
L0095  mov      w8, #1
L0096  strb     w8, [x19, #0x9a7]
L0097  ldr      x0, [x24]
L0098  bl       ext_0013
L0099  mov      x1, xzr
L0100  mov      x19, x0
L0101  bl       ext_0014
L0102  cbz      x19, L0691
L0103  adrp     x25, ext_0001
L0104  ldr      x25, [x25, #0x5a0]
L0105  str      x23, [x19, #0x10]
L0106  ldr      x8, [x25]
L0107  ldr      x8, [x8, #0xb8]
L0108  str      x20, [x8]
L0109  str      wzr, [x19, #0x1c]
L0110  cbz      x23, L0691
L0111  adrp     x24, ext_0002
L0112  ldr      x24, [x24, #0x100]
L0113  ldr      w23, [x23, #0xa4]
L0114  ldr      x0, [x24]
L0115  ldr      w8, [x0, #0xe0]
L0116  cbnz     w8, L0118
L0117  bl       ext_0015
L0118  mov      w0, w23
L0119  mov      x1, xzr
L0120  bl       ActorHelper::GetItemCountByItemId@M16
L0121  ldr      x8, [x19, #0x10]
L0122  mov      w23, w0
L0123  tbz      w21, #0, L0134
L0124  cbz      x8, L0691
L0125  ldr      x9, [x8, #0xb8]
L0126  cbz      x9, L0691
L0127  ldr      w8, [x9, #0x18]
L0128  tbz      w22, #0, L0144
L0129  cmp      w8, #2
L0130  b.ls     L0692
L0131  ldr      x8, [x9, #0x30]
L0132  cbnz     x8, L0148
L0133  b        L0691
L0134  cbz      x8, L0691
L0135  ldr      x8, [x8, #0xb8]
L0136  cbz      x8, L0691
L0137  ldr      w9, [x8, #0x18]
L0138  cbz      w9, L0692
L0139  ldr      x9, [x8, #0x20]
L0140  cbz      x9, L0691
L0141  ldr      w8, [x9, #0x10]
L0142  str      w8, [x19, #0x1c]
L0143  b        L0152
L0144  cmp      w8, #1
L0145  b.ls     L0692
L0146  ldr      x8, [x9, #0x28]
L0147  cbz      x8, L0691
L0148  ldr      w8, [x8, #0x10]
L0149  str      w8, [x19, #0x1c]
L0150  ldr      x9, [x9, #0x28]
L0151  cbz      x9, L0691
L0152  adrp     x22, ext_0006
L0153  ldr      x22, [x22, #0xc60]
L0154  ldr      s0, [x9, #0x14]
L0155  sub      w28, w8, w23
L0156  scvtf    s1, w8
L0157  scvtf    s2, w28
L0158  fmul     s0, s0, s1
L0159  cmp      w23, #0
L0160  fcsel    s8, s0, s2, eq
L0161  tbnz     w21, #0, L0174
L0162  adrp     x8, ext_0007
L0163  ldr      x8, [x8, #0x8c8]
L0164  ldr      x0, [x8]
L0165  bl       ext_0016
L0166  ldr      x8, [x19, #0x10]
L0167  cbz      x8, L0691
L0168  cbz      x0, L0691
L0169  ldr      w1, [x8, #0x10]
L0170  mov      x2, xzr
L0171  bl       DrawCardDataMgr::IsBootyPoolFree@M5647
L0172  tbnz     w0, #0, L0443
L0173  ldr      w8, [x19, #0x1c]
L0174  cmp      w23, w8
L0175  b.ge     L0443
L0176  ldr      x8, [x19, #0x10]
L0177  cbz      x8, L0691
L0178  ldr      s0, [x8, #0xac]
L0179  mov      x21, x19
L0180  scvtf    s0, s0
L0181  fmul     s0, s8, s0
L0182  fcvtzs   w9, s0
L0183  fcvtzu   w10, s0
L0184  fcmp     s0, #0.0
L0185  csel     w9, w9, w10, mi
L0186  str      w9, [x21, #0x18]!
L0187  ldr      w9, [x8, #0xa4]
L0188  cbz      w9, L0427
L0189  ldr      w9, [x8, #0xa8]
L0190  adrp     x29, ext_0002
L0191  adrp     x10, ext_0002
L0192  ldr      x29, [x29, #0x640]
L0193  ldr      x10, [x10, #0x5e0]
L0194  cmp      w9, #1
L0195  b.lt     L0460
L0196  adrp     x8, ext_0005
L0197  ldr      x8, [x8, #0x700]
L0198  ldr      x0, [x8]
L0199  bl       ext_0013
L0200  mov      x1, xzr
L0201  mov      x20, x0
L0202  bl       ButtonTipTitleConfirmUIParam::.ctor@M351
L0203  ldr      x0, [x29]
L0204  bl       ext_0017
L0205  cbz      x0, L0691
L0206  mov      w8, #0x5411
L0207  movk     w8, #0x131, lsl #16
L0208  add      w1, w8, #0x1c
L0209  mov      x2, xzr
L0210  bl       TextConfigMgr::GetText@M19652
L0211  cbz      x20, L0691
L0212  str      x0, [x20, #0x48]
L0213  ldr      x8, [x19, #0x10]
L0214  cbz      x8, L0691
L0215  adrp     x9, ext_0002
L0216  ldr      x9, [x9, #0x708]
L0217  ldr      w22, [x8, #0xa8]
L0218  ldr      x0, [x9]
L0219  ldr      w9, [x0, #0xe0]
L0220  cbnz     w9, L0222
L0221  bl       ext_0015
L0222  mov      w0, w22
L0223  mov      x1, xzr
L0224  bl       UICommonCfg::GetCurrencyName@M22331
L0225  ldr      x8, [x19, #0x10]
L0226  cbz      x8, L0691
L0227  mov      x26, x0
L0228  ldr      w0, [x8, #0xa8]
L0229  mov      w1, wzr
L0230  mov      x2, xzr
L0231  bl       UICommonCfg::GetCurrencyIconName@M22330
L0232  ldr      x8, [x29]
L0233  mov      x22, x0
L0234  mov      x0, x8
L0235  bl       ext_0017
L0236  ldr      x8, [x19, #0x10]
L0237  cbz      x8, L0691
L0238  adrp     x9, ext_0009
L0239  ldr      x9, [x9, #0xb58]
L0240  mov      x23, x0
L0241  adrp     x27, ext_0011
L0242  ldr      w24, [x8, #0xe0]
L0243  ldr      x0, [x9]
L0244  ldr      x27, [x27, #0x148]
L0245  mov      w1, #4
L0246  bl       ext_0018
L0247  mov      x25, x0
L0248  ldr      w8, [x21]
L0249  ldr      x0, [x27]
L0250  add      x1, sp, #0x1c
L0251  str      w8, [sp, #0x1c]
L0252  bl       ext_0019
L0253  cbz      x25, L0691
L0254  mov      x27, x0
L0255  cbz      x0, L0261
L0256  ldr      x8, [x25]
L0257  mov      x0, x27
L0258  ldr      x1, [x8, #0x40]
L0259  bl       ext_0020
L0260  cbz      x0, L0693
L0261  ldr      w8, [x25, #0x18]
L0262  cbz      w8, L0692
L0263  str      x27, [x25, #0x20]
L0264  cbz      x26, L0271
L0265  ldr      x8, [x25]
L0266  mov      x0, x26
L0267  ldr      x1, [x8, #0x40]
L0268  bl       ext_0020
L0269  cbz      x0, L0693
L0270  ldr      w8, [x25, #0x18]
L0271  cmp      w8, #1
L0272  b.ls     L0692
L0273  adrp     x27, ext_0009
L0274  ldr      x27, [x27, #0xbf0]
L0275  str      x26, [x25, #0x28]
L0276  add      x1, sp, #0x18
L0277  str      w28, [sp, #0x18]
L0278  ldr      x0, [x27]
L0279  bl       ext_0019
L0280  mov      x26, x0
L0281  cbz      x0, L0287
L0282  ldr      x8, [x25]
L0283  mov      x0, x26
L0284  ldr      x1, [x8, #0x40]
L0285  bl       ext_0020
L0286  cbz      x0, L0693
L0287  ldr      w8, [x25, #0x18]
L0288  cmp      w8, #2
L0289  b.ls     L0692
L0290  str      x26, [x25, #0x30]
L0291  ldr      w8, [x19, #0x1c]
L0292  ldr      x0, [x27]
L0293  add      x1, sp, #0xc
L0294  str      w8, [sp, #0xc]
L0295  bl       ext_0019
L0296  mov      x26, x0
L0297  cbz      x0, L0303
L0298  ldr      x8, [x25]
L0299  mov      x0, x26
L0300  ldr      x1, [x8, #0x40]
L0301  bl       ext_0020
L0302  cbz      x0, L0693
L0303  ldr      w8, [x25, #0x18]
L0304  cmp      w8, #3
L0305  b.ls     L0692
L0306  str      x26, [x25, #0x38]
L0307  cbz      x23, L0691
L0308  mov      x0, x23
L0309  mov      w1, w24
L0310  mov      x2, x25
L0311  mov      x3, xzr
L0312  bl       TextConfigMgr::GetText@M19654
L0313  mov      w8, #3
L0314  str      x0, [x20, #0x40]
L0315  str      w8, [x20, #0x6c]
L0316  ldr      x0, [x29]
L0317  ldr      x23, [x20, #0x10]
L0318  bl       ext_0017
L0319  cbz      x0, L0691
L0320  mov      w24, #0x5411
L0321  movk     w24, #0x131, lsl #16
L0322  add      w1, w24, #1
L0323  mov      x2, xzr
L0324  bl       TextConfigMgr::GetText@M19652
L0325  cbz      x23, L0691
L0326  ldr      w8, [x23, #0x18]
L0327  cbz      w8, L0692
L0328  str      x0, [x23, #0x20]
L0329  ldr      x0, [x29]
L0330  ldr      x23, [x20, #0x10]
L0331  bl       ext_0017
L0332  cbz      x0, L0691
L0333  mov      w1, #0x5411
L0334  movk     w1, #0x131, lsl #16
L0335  mov      x2, xzr
L0336  bl       TextConfigMgr::GetText@M19652
L0337  cbz      x23, L0691
L0338  ldr      w8, [x23, #0x18]
L0339  cmp      w8, #1
L0340  b.ls     L0692
L0341  str      x0, [x23, #0x28]
L0342  ldr      x8, [x20, #0x20]
L0343  cbz      x8, L0691
L0344  ldr      w9, [x8, #0x18]
L0345  cmp      w9, #1
L0346  b.ls     L0692
L0347  str      x22, [x8, #0x28]
L0348  adrp     x23, ext_0012
L0349  ldr      x22, [x20, #0x28]
L0350  ldr      x23, [x23, #0xbf0]
L0351  mov      x0, x21
L0352  mov      x1, xzr
L0353  bl       ext_0021
L0354  ldr      x8, [x23]
L0355  mov      x1, x0
L0356  mov      x2, xzr
L0357  mov      x0, x8
L0358  bl       ext_0022
L0359  cbz      x22, L0691
L0360  ldr      w8, [x22, #0x18]
L0361  cmp      w8, #1
L0362  b.ls     L0692
L0363  str      x0, [x22, #0x28]
L0364  ldr      x8, [x20, #0x30]
L0365  cbz      x8, L0691
L0366  ldr      w9, [x8, #0x18]
L0367  cmp      w9, #1
L0368  b.ls     L0692
L0369  adrp     x9, ext_0004
L0370  ldr      x9, [x9, #0xb28]
L0371  mov      w10, #1
L0372  strb     w10, [x8, #0x21]
L0373  adrp     x21, ext_0001
L0374  ldr      x0, [x9]
L0375  ldr      x22, [x20, #0x38]
L0376  ldr      x21, [x21, #0x5a8]
L0377  bl       ext_0013
L0378  ldr      x2, [x21]
L0379  mov      x1, x19
L0380  mov      x3, xzr
L0381  mov      x21, x0
L0382  bl       ext_0023
L0383  cbz      x22, L0691
L0384  ldr      w8, [x22, #0x18]
L0385  cmp      w8, #1
L0386  b.ls     L0692
L0387  adrp     x8, ext_0001
L0388  ldr      x8, [x8, #0x5c0]
L0389  str      x21, [x22, #0x28]
L0390  ldr      x8, [x8]
L0391  str      x8, [x20, #0x78]
L0392  ldr      x0, [x29]
L0393  bl       ext_0017
L0394  cbz      x0, L0691
L0395  add      w1, w24, #0x3e
L0396  mov      x2, xzr
L0397  bl       TextConfigMgr::GetText@M19652
L0398  mov      w8, #1
L0399  str      x0, [x20, #0x80]
L0400  strb     wzr, [x20, #0x90]
L0401  strb     w8, [x20, #0xa8]
L0402  str      w8, [x20, #0x68]
L0403  ldr      x8, [x19, #0x10]
L0404  cbz      x8, L0691
L0405  ldr      w1, [x8, #0xa8]
L0406  cmp      w1, #3
L0407  b.eq     L0477
L0408  ldr      x0, [x20, #0xb0]
L0409  cbz      x0, L0691
L0410  adrp     x9, ext_0010
L0411  ldr      x9, [x9, #0x168]
L0412  ldr      w10, [x0, #0x1c]
L0413  ldr      x8, [x0, #0x10]
L0414  ldr      x9, [x9]
L0415  add      w10, w10, #1
L0416  str      w10, [x0, #0x1c]
L0417  cbz      x8, L0691
L0418  ldrsw    x10, [x0, #0x18]
L0419  ldr      w11, [x8, #0x18]
L0420  cmp      w10, w11
L0421  b.hs     L0473
L0422  add      w9, w10, #1
L0423  add      x8, x8, x10, lsl #2
L0424  str      w9, [x0, #0x18]
L0425  str      w1, [x8, #0x20]
L0426  b        L0477
L0427  adrp     x8, ext_0002
L0428  ldr      x8, [x8, #0xd8]
L0429  ldr      x0, [x8]
L0430  bl       ext_0024
L0431  cbz      x0, L0691
L0432  ldr      x8, [x19, #0x10]
L0433  cbz      x8, L0691
L0434  ldr      x0, [x0, #0x48]
L0435  cbz      x0, L0691
L0436  ldr      w2, [x21]
L0437  ldr      w1, [x8, #0xa8]
L0438  mov      w3, #1
L0439  mov      x4, xzr
L0440  mov      x5, xzr
L0441  bl       PlayerData::CheckCurrencyEnough@M9483
L0442  tbz      w0, #0, L0515
L0443  ldr      x0, [x22]
L0444  bl       ext_0016
L0445  ldr      x8, [x19, #0x10]
L0446  cbz      x8, L0691
L0447  cbz      x0, L0691
L0448  ldr      w2, [x19, #0x1c]
L0449  ldr      w1, [x8, #0x10]
L0450  ldp      x29, x30, [sp, #0x70]
L0451  ldp      x20, x19, [sp, #0x60]
L0452  ldp      x22, x21, [sp, #0x50]
L0453  ldp      x24, x23, [sp, #0x40]
L0454  ldp      x26, x25, [sp, #0x30]
L0455  ldp      x28, x27, [sp, #0x20]
L0456  ldr      d8, [sp, #0x10]
L0457  mov      x3, xzr
L0458  add      sp, sp, #0x80
L0459  b        DrawCardNetMgr::DrawCardReq@M5666
L0460  cbz      x20, L0524
L0461  ldr      x2, [x20, #0x18]
L0462  ldr      x0, [x20, #0x40]
L0463  ldr      x1, [x20, #0x28]
L0464  ldp      x29, x30, [sp, #0x70]
L0465  ldp      x20, x19, [sp, #0x60]
L0466  ldp      x22, x21, [sp, #0x50]
L0467  ldp      x24, x23, [sp, #0x40]
L0468  ldp      x26, x25, [sp, #0x30]
L0469  ldp      x28, x27, [sp, #0x20]
L0470  ldr      d8, [sp, #0x10]
L0471  add      sp, sp, #0x80
L0472  br       x2
L0473  ldr      x8, [x9, #0x20]
L0474  ldr      x8, [x8, #0xc0]
L0475  ldr      x2, [x8, #0x70]
L0476  bl       ext_0025
L0477  adrp     x8, ext_0002
L0478  ldr      x8, [x8, #0x5e0]
L0479  adrp     x19, ext_0002
L0480  ldr      x0, [x8]
L0481  ldr      w8, [x0, #0xe0]
L0482  ldr      x19, [x19, #0x9d0]
L0483  cbnz     w8, L0485
L0484  bl       ext_0015
L0485  ldr      x0, [x19]
L0486  bl       ext_0026
L0487  cbz      x0, L0691
L0488  adrp     x10, ext_0002
L0489  ldr      x8, [x0]
L0490  ldr      x10, [x10, #0x9d8]
L0491  mov      x19, x0
L0492  ldrh     w9, [x8, #0x12e]
L0493  ldr      x1, [x10]
L0494  cbz      x9, L0503
L0495  ldr      x10, [x8, #0xb0]
L0496  add      x10, x10, #8
L0497  ldur     x11, [x10, #-8]
L0498  cmp      x11, x1
L0499  b.eq     L0507
L0500  subs     x9, x9, #1
L0501  add      x10, x10, #0x10
L0502  b.ne     L0497
L0503  mov      w2, #0xb
L0504  mov      x0, x19
L0505  bl       ext_0027
L0506  b        L0511
L0507  ldr      w9, [x10]
L0508  add      w9, w9, #0xb
L0509  add      x8, x8, w9, sxtw #4
L0510  add      x0, x8, #0x138
L0511  ldp      x8, x2, [x0]
L0512  mov      x0, x19
L0513  mov      x1, x20
L0514  blr      x8
L0515  ldp      x29, x30, [sp, #0x70]
L0516  ldp      x20, x19, [sp, #0x60]
L0517  ldp      x22, x21, [sp, #0x50]
L0518  ldp      x24, x23, [sp, #0x40]
L0519  ldp      x26, x25, [sp, #0x30]
L0520  ldp      x28, x27, [sp, #0x20]
L0521  ldr      d8, [sp, #0x10]
L0522  add      sp, sp, #0x80
L0523  ret
L0524  ldr      w9, [x8, #0x1c]
L0525  orr      w9, w9, #2
L0526  cmp      w9, #0x67
L0527  b.ne     L0576
L0528  adrp     x8, ext_0001
L0529  ldr      x8, [x8, #0x5b8]
L0530  ldr      x0, [x8]
L0531  bl       ext_0013
L0532  mov      x1, xzr
L0533  mov      x19, x0
L0534  bl       ext_0014
L0535  ldr      x0, [x24]
L0536  ldr      w8, [x0, #0xe0]
L0537  cbnz     w8, L0539
L0538  bl       ext_0015
L0539  mov      w0, #0x8ca2
L0540  mov      x1, xzr
L0541  bl       ActorHelper::GetItemCountByItemId@M16
L0542  cbz      x19, L0691
L0543  adrp     x20, ext_0002
L0544  adrp     x21, ext_0001
L0545  ldr      x20, [x20, #0xd0]
L0546  ldr      x21, [x21, #0x5b0]
L0547  str      w0, [x19, #0x10]
L0548  mov      x0, xzr
L0549  bl       UISys::get_Mgr@M26000
L0550  ldr      x8, [x20]
L0551  mov      x20, x0
L0552  mov      x0, x8
L0553  bl       ext_0013
L0554  ldr      x2, [x21]
L0555  mov      x1, x19
L0556  mov      x3, xzr
L0557  mov      x21, x0
L0558  bl       ext_0028
L0559  cbz      x20, L0691
L0560  adrp     x8, ext_0002
L0561  ldr      x8, [x8, #0xf8]
L0562  mov      x0, x20
L0563  mov      x1, x21
L0564  ldp      x29, x30, [sp, #0x70]
L0565  ldr      x4, [x8]
L0566  ldp      x20, x19, [sp, #0x60]
L0567  ldp      x22, x21, [sp, #0x50]
L0568  ldp      x24, x23, [sp, #0x40]
L0569  ldp      x26, x25, [sp, #0x30]
L0570  ldp      x28, x27, [sp, #0x20]
L0571  ldr      d8, [sp, #0x10]
L0572  mov      w3, #1
L0573  mov      w2, wzr
L0574  add      sp, sp, #0x80
L0575  b        ext_0029
L0576  ldr      x9, [x25]
L0577  ldr      x9, [x9, #0xb8]
L0578  ldr      x9, [x9]
L0579  cbz      x9, L0584
L0580  ldr      x2, [x9, #0x18]
L0581  ldr      x0, [x9, #0x40]
L0582  ldr      x1, [x9, #0x28]
L0583  b        L0464
L0584  ldrb     w8, [x8, #0x14]
L0585  adrp     x21, ext_0008
L0586  adrp     x20, ext_0008
L0587  ldr      x21, [x21, #0xbb0]
L0588  ldr      x20, [x20, #0xbb8]
L0589  cmp      w8, #6
L0590  b.eq     L0617
L0591  cmp      w8, #5
L0592  b.ne     L0641
L0593  ldr      x0, [x10]
L0594  ldr      w8, [x0, #0xe0]
L0595  cbnz     w8, L0597
L0596  bl       ext_0015
L0597  ldr      x0, [x21]
L0598  bl       ext_0026
L0599  cbz      x0, L0691
L0600  ldr      x8, [x0]
L0601  ldr      x1, [x20]
L0602  mov      x19, x0
L0603  ldrh     w9, [x8, #0x12e]
L0604  cbz      x9, L0613
L0605  ldr      x10, [x8, #0xb0]
L0606  add      x10, x10, #8
L0607  ldur     x11, [x10, #-8]
L0608  cmp      x11, x1
L0609  b.eq     L0666
L0610  subs     x9, x9, #1
L0611  add      x10, x10, #0x10
L0612  b.ne     L0607
L0613  mov      w2, #0x11
L0614  mov      x0, x19
L0615  bl       ext_0027
L0616  b        L0670
L0617  ldr      x0, [x10]
L0618  ldr      w8, [x0, #0xe0]
L0619  cbnz     w8, L0621
L0620  bl       ext_0015
L0621  ldr      x0, [x21]
L0622  bl       ext_0026
L0623  cbz      x0, L0691
L0624  ldr      x8, [x0]
L0625  ldr      x1, [x20]
L0626  mov      x19, x0
L0627  ldrh     w9, [x8, #0x12e]
L0628  cbz      x9, L0637
L0629  ldr      x10, [x8, #0xb0]
L0630  add      x10, x10, #8
L0631  ldur     x11, [x10, #-8]
L0632  cmp      x11, x1
L0633  b.eq     L0674
L0634  subs     x9, x9, #1
L0635  add      x10, x10, #0x10
L0636  b.ne     L0631
L0637  mov      w2, #0x11
L0638  mov      x0, x19
L0639  bl       ext_0027
L0640  b        L0678
L0641  mov      x0, xzr
L0642  bl       UISys::get_Mgr@M26000
L0643  ldr      x8, [x29]
L0644  mov      x20, x0
L0645  mov      x0, x8
L0646  bl       ext_0017
L0647  ldr      x8, [x19, #0x10]
L0648  cbz      x8, L0691
L0649  cbz      x0, L0691
L0650  ldr      w1, [x8, #0xe0]
L0651  mov      x2, xzr
L0652  bl       TextConfigMgr::GetText@M19652
L0653  cbz      x20, L0691
L0654  mov      x1, x0
L0655  mov      x0, x20
L0656  ldp      x29, x30, [sp, #0x70]
L0657  ldp      x20, x19, [sp, #0x60]
L0658  ldp      x22, x21, [sp, #0x50]
L0659  ldp      x24, x23, [sp, #0x40]
L0660  ldp      x26, x25, [sp, #0x30]
L0661  ldp      x28, x27, [sp, #0x20]
L0662  ldr      d8, [sp, #0x10]
L0663  mov      x2, xzr
L0664  add      sp, sp, #0x80
L0665  b        UIManager::ShowTipMsg@M311
L0666  ldr      w9, [x10]
L0667  add      w9, w9, #0x11
L0668  add      x8, x8, w9, sxtw #4
L0669  add      x0, x8, #0x138
L0670  ldp      x4, x3, [x0]
L0671  mov      w1, #6
L0672  mov      w2, #1
L0673  b        L0681
L0674  ldr      w9, [x10]
L0675  add      w9, w9, #0x11
L0676  add      x8, x8, w9, sxtw #4
L0677  add      x0, x8, #0x138
L0678  ldp      x4, x3, [x0]
L0679  mov      w1, #6
L0680  mov      w2, #2
L0681  mov      x0, x19
L0682  ldp      x29, x30, [sp, #0x70]
L0683  ldp      x20, x19, [sp, #0x60]
L0684  ldp      x22, x21, [sp, #0x50]
L0685  ldp      x24, x23, [sp, #0x40]
L0686  ldp      x26, x25, [sp, #0x30]
L0687  ldp      x28, x27, [sp, #0x20]
L0688  ldr      d8, [sp, #0x10]
L0689  add      sp, sp, #0x80
L0690  br       x4
L0691  bl       ext_0030
L0692  bl       ext_0031
L0693  bl       ext_0032
L0694  mov      x1, xzr
L0695  bl       ext_0033
