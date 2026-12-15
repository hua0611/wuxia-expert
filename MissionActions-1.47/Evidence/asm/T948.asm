; 9450  C4Game.PlayerData::UpdateRoleBaseData
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x22, ext_0000
L0007  ldrb     w8, [x22, #0xc9a]
L0008  mov      w21, w2
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xde0]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xf28]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0003
L0019  ldr      x0, [x0, #0xa58]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0xee0]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0005
L0025  ldr      x0, [x0, #0x5e0]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0004
L0028  ldr      x0, [x0, #0xee8]
L0029  bl       ext_0002
L0030  mov      w8, #1
L0031  strb     w8, [x22, #0xc9a]
L0032  cbz      x19, L0899
L0033  ldr      x8, [x19, #0x18]
L0034  ldr      w9, [x20, #0x244]
L0035  adrp     x27, ext_0005
L0036  adrp     x26, ext_0004
L0037  str      x8, [x20, #0x18]
L0038  ldr      w8, [x19, #0xb8]
L0039  adrp     x25, ext_0004
L0040  str      w8, [x20, #0x34]
L0041  ldr      w8, [x19, #0x68]
L0042  str      w8, [x20, #0x24]
L0043  ldrh     w8, [x19, #0xa8]
L0044  str      w8, [x20, #0x240]
L0045  ldr      w8, [x19, #0xac]
L0046  ldr      x27, [x27, #0x5e0]
L0047  ldr      x26, [x26, #0xee0]
L0048  ldr      x25, [x25, #0xee8]
L0049  cmp      w9, w8
L0050  b.eq     L0083
L0051  str      w8, [x20, #0x244]
L0052  ldr      x0, [x27]
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0056
L0055  bl       ext_0006
L0056  ldr      x0, [x26]
L0057  bl       ext_0007
L0058  cbz      x0, L0899
L0059  ldr      x8, [x0]
L0060  ldr      x1, [x25]
L0061  mov      x22, x0
L0062  ldrh     w9, [x8, #0x12e]
L0063  cbz      x9, L0072
L0064  ldr      x10, [x8, #0xb0]
L0065  add      x10, x10, #8
L0066  ldur     x11, [x10, #-8]
L0067  cmp      x11, x1
L0068  b.eq     L0076
L0069  subs     x9, x9, #1
L0070  add      x10, x10, #0x10
L0071  b.ne     L0066
L0072  mov      w2, #0x20
L0073  mov      x0, x22
L0074  bl       ext_0008
L0075  b        L0080
L0076  ldr      w9, [x10]
L0077  add      w9, w9, #0x20
L0078  add      x8, x8, w9, sxtw #4
L0079  add      x0, x8, #0x138
L0080  ldp      x8, x1, [x0]
L0081  mov      x0, x22
L0082  blr      x8
L0083  ldr      x0, [x20, #0x28]
L0084  mov      x1, xzr
L0085  bl       ext_0009
L0086  tbnz     w0, #0, L0093
L0087  ldr      x0, [x20, #0x28]
L0088  cbz      x0, L0899
L0089  ldr      x1, [x19, #0x28]
L0090  mov      x2, xzr
L0091  bl       ext_0010
L0092  tbnz     w0, #0, L0125
L0093  ldr      x8, [x19, #0x28]
L0094  str      x8, [x20, #0x28]
L0095  ldr      x0, [x27]
L0096  ldr      w8, [x0, #0xe0]
L0097  cbnz     w8, L0099
L0098  bl       ext_0006
L0099  ldr      x0, [x26]
L0100  bl       ext_0007
L0101  cbz      x0, L0899
L0102  ldr      x8, [x0]
L0103  ldr      x1, [x25]
L0104  mov      x22, x0
L0105  ldrh     w9, [x8, #0x12e]
L0106  cbz      x9, L0115
L0107  ldr      x10, [x8, #0xb0]
L0108  add      x10, x10, #8
L0109  ldur     x11, [x10, #-8]
L0110  cmp      x11, x1
L0111  b.eq     L0119
L0112  subs     x9, x9, #1
L0113  add      x10, x10, #0x10
L0114  b.ne     L0109
L0115  mov      x0, x22
L0116  mov      w2, wzr
L0117  bl       ext_0008
L0118  b        L0122
L0119  ldrsw    x9, [x10]
L0120  add      x8, x8, x9, lsl #4
L0121  add      x0, x8, #0x138
L0122  ldp      x8, x1, [x0]
L0123  mov      x0, x22
L0124  blr      x8
L0125  ldr      w8, [x19, #0x20]
L0126  adrp     x28, ext_0001
L0127  str      w8, [x20, #0x10]
L0128  ldr      w8, [x20, #0x30]
L0129  ldrh     w1, [x19, #0x36]
L0130  ldr      x28, [x28, #0xde0]
L0131  cmp      w8, w1
L0132  b.eq     L0178
L0133  mov      x0, x20
L0134  bl       PlayerData::set_Level@M9224
L0135  ldr      x0, [x27]
L0136  ldr      w8, [x0, #0xe0]
L0137  cbnz     w8, L0139
L0138  bl       ext_0006
L0139  ldr      x0, [x26]
L0140  bl       ext_0007
L0141  cbz      x0, L0899
L0142  ldr      x8, [x0]
L0143  ldr      x1, [x25]
L0144  mov      x22, x0
L0145  ldrh     w9, [x8, #0x12e]
L0146  cbz      x9, L0155
L0147  ldr      x10, [x8, #0xb0]
L0148  add      x10, x10, #8
L0149  ldur     x11, [x10, #-8]
L0150  cmp      x11, x1
L0151  b.eq     L0159
L0152  subs     x9, x9, #1
L0153  add      x10, x10, #0x10
L0154  b.ne     L0149
L0155  mov      w2, #1
L0156  mov      x0, x22
L0157  bl       ext_0008
L0158  b        L0163
L0159  ldr      w9, [x10]
L0160  add      w9, w9, #1
L0161  add      x8, x8, w9, sxtw #4
L0162  add      x0, x8, #0x138
L0163  ldp      x8, x1, [x0]
L0164  mov      x0, x22
L0165  blr      x8
L0166  ldr      x0, [x28]
L0167  bl       ext_0011
L0168  cbz      x0, L0899
L0169  adrp     x22, ext_0001
L0170  ldr      x22, [x22, #0xf28]
L0171  mov      x1, xzr
L0172  bl       TalentDataMgr::RefreshTalentRedNode@M11482
L0173  ldr      x0, [x22]
L0174  bl       ext_0012
L0175  cbz      x0, L0899
L0176  mov      x1, xzr
L0177  bl       PVPDataMgr::CheckPVPLineUpRedPoint@M9859
L0178  ldr      x9, [x20, #0x1c0]
L0179  ldr      x8, [x19, #0x40]
L0180  cmp      x9, x8
L0181  b.eq     L0220
L0182  tbz      w21, #0, L0219
L0183  ldr      x0, [x27]
L0184  ldr      w8, [x0, #0xe0]
L0185  cbnz     w8, L0187
L0186  bl       ext_0006
L0187  ldr      x0, [x26]
L0188  bl       ext_0007
L0189  cbz      x0, L0899
L0190  ldr      x8, [x0]
L0191  ldr      x24, [x20, #0x1c0]
L0192  ldr      x23, [x19, #0x40]
L0193  ldr      x1, [x25]
L0194  ldrh     w9, [x8, #0x12e]
L0195  mov      x22, x0
L0196  cbz      x9, L0205
L0197  ldr      x10, [x8, #0xb0]
L0198  add      x10, x10, #8
L0199  ldur     x11, [x10, #-8]
L0200  cmp      x11, x1
L0201  b.eq     L0209
L0202  subs     x9, x9, #1
L0203  add      x10, x10, #0x10
L0204  b.ne     L0199
L0205  mov      w2, #0x11
L0206  mov      x0, x22
L0207  bl       ext_0008
L0208  b        L0213
L0209  ldr      w9, [x10]
L0210  add      w9, w9, #0x11
L0211  add      x8, x8, w9, sxtw #4
L0212  add      x0, x8, #0x138
L0213  ldp      x8, x3, [x0]
L0214  mov      x0, x22
L0215  mov      x1, x24
L0216  mov      x2, x23
L0217  blr      x8
L0218  ldr      x8, [x19, #0x40]
L0219  str      x8, [x20, #0x1c0]
L0220  ldr      x9, [x20, #0x1c8]
L0221  ldr      x8, [x19, #0x48]
L0222  cmp      x9, x8
L0223  b.eq     L0262
L0224  tbz      w21, #0, L0261
L0225  ldr      x0, [x27]
L0226  ldr      w8, [x0, #0xe0]
L0227  cbnz     w8, L0229
L0228  bl       ext_0006
L0229  ldr      x0, [x26]
L0230  bl       ext_0007
L0231  cbz      x0, L0899
L0232  ldr      x8, [x0]
L0233  ldr      x24, [x20, #0x1c0]
L0234  ldr      x23, [x19, #0x40]
L0235  ldr      x1, [x25]
L0236  ldrh     w9, [x8, #0x12e]
L0237  mov      x22, x0
L0238  cbz      x9, L0247
L0239  ldr      x10, [x8, #0xb0]
L0240  add      x10, x10, #8
L0241  ldur     x11, [x10, #-8]
L0242  cmp      x11, x1
L0243  b.eq     L0251
L0244  subs     x9, x9, #1
L0245  add      x10, x10, #0x10
L0246  b.ne     L0241
L0247  mov      w2, #0x11
L0248  mov      x0, x22
L0249  bl       ext_0008
L0250  b        L0255
L0251  ldr      w9, [x10]
L0252  add      w9, w9, #0x11
L0253  add      x8, x8, w9, sxtw #4
L0254  add      x0, x8, #0x138
L0255  ldp      x8, x3, [x0]
L0256  mov      x0, x22
L0257  mov      x1, x24
L0258  mov      x2, x23
L0259  blr      x8
L0260  ldr      x8, [x19, #0x48]
L0261  str      x8, [x20, #0x1c8]
L0262  ldr      x9, [x20, #0x1d0]
L0263  ldr      x8, [x19, #0xe8]
L0264  cmp      x9, x8
L0265  b.eq     L0304
L0266  tbz      w21, #0, L0303
L0267  ldr      x0, [x27]
L0268  ldr      w8, [x0, #0xe0]
L0269  cbnz     w8, L0271
L0270  bl       ext_0006
L0271  ldr      x0, [x26]
L0272  bl       ext_0007
L0273  cbz      x0, L0899
L0274  ldr      x8, [x0]
L0275  ldr      x23, [x20, #0x1d0]
L0276  ldr      x22, [x19, #0xe8]
L0277  ldr      x1, [x25]
L0278  ldrh     w9, [x8, #0x12e]
L0279  mov      x21, x0
L0280  cbz      x9, L0289
L0281  ldr      x10, [x8, #0xb0]
L0282  add      x10, x10, #8
L0283  ldur     x11, [x10, #-8]
L0284  cmp      x11, x1
L0285  b.eq     L0293
L0286  subs     x9, x9, #1
L0287  add      x10, x10, #0x10
L0288  b.ne     L0283
L0289  mov      w2, #0x12
L0290  mov      x0, x21
L0291  bl       ext_0008
L0292  b        L0297
L0293  ldr      w9, [x10]
L0294  add      w9, w9, #0x12
L0295  add      x8, x8, w9, sxtw #4
L0296  add      x0, x8, #0x138
L0297  ldp      x8, x3, [x0]
L0298  mov      x0, x21
L0299  mov      x1, x23
L0300  mov      x2, x22
L0301  blr      x8
L0302  ldr      x8, [x19, #0xe8]
L0303  str      x8, [x20, #0x1d0]
L0304  ldr      w9, [x20, #0x1d8]
L0305  ldr      w8, [x19, #0x50]
L0306  cmp      w9, w8
L0307  b.eq     L0309
L0308  str      w8, [x20, #0x1d8]
L0309  ldr      x0, [x20, #0x1e0]
L0310  ldr      x1, [x19, #0x70]
L0311  mov      x2, xzr
L0312  bl       ext_0013
L0313  tbz      w0, #0, L0347
L0314  ldr      x8, [x19, #0x70]
L0315  str      x8, [x20, #0x1e0]
L0316  ldr      x0, [x27]
L0317  ldr      w8, [x0, #0xe0]
L0318  cbnz     w8, L0320
L0319  bl       ext_0006
L0320  ldr      x0, [x26]
L0321  bl       ext_0007
L0322  cbz      x0, L0899
L0323  ldr      x8, [x0]
L0324  ldr      x1, [x25]
L0325  mov      x21, x0
L0326  ldrh     w9, [x8, #0x12e]
L0327  cbz      x9, L0336
L0328  ldr      x10, [x8, #0xb0]
L0329  add      x10, x10, #8
L0330  ldur     x11, [x10, #-8]
L0331  cmp      x11, x1
L0332  b.eq     L0340
L0333  subs     x9, x9, #1
L0334  add      x10, x10, #0x10
L0335  b.ne     L0330
L0336  mov      w2, #9
L0337  mov      x0, x21
L0338  bl       ext_0008
L0339  b        L0344
L0340  ldr      w9, [x10]
L0341  add      w9, w9, #9
L0342  add      x8, x8, w9, sxtw #4
L0343  add      x0, x8, #0x138
L0344  ldp      x8, x1, [x0]
L0345  mov      x0, x21
L0346  blr      x8
L0347  ldrb     w8, [x19, #0x6c]
L0348  ldr      w9, [x20, #0x1b8]
L0349  cmp      w8, #1
L0350  cset     w8, eq
L0351  strb     w8, [x20, #0x1ec]
L0352  ldr      w8, [x19, #0x90]
L0353  cmp      w9, w8
L0354  b.eq     L0356
L0355  str      w8, [x20, #0x1b8]
L0356  ldr      w9, [x20, #0x1bc]
L0357  ldr      w8, [x19, #0x94]
L0358  cmp      w9, w8
L0359  b.eq     L0361
L0360  str      w8, [x20, #0x1bc]
L0361  ldr      w9, [x20, #0x220]
L0362  ldrb     w8, [x19, #0x34]
L0363  cmp      w9, w8
L0364  b.eq     L0397
L0365  str      w8, [x20, #0x220]
L0366  ldr      x0, [x27]
L0367  ldr      w8, [x0, #0xe0]
L0368  cbnz     w8, L0370
L0369  bl       ext_0006
L0370  ldr      x0, [x26]
L0371  bl       ext_0007
L0372  cbz      x0, L0899
L0373  ldr      x8, [x0]
L0374  ldr      x1, [x25]
L0375  mov      x21, x0
L0376  ldrh     w9, [x8, #0x12e]
L0377  cbz      x9, L0386
L0378  ldr      x10, [x8, #0xb0]
L0379  add      x10, x10, #8
L0380  ldur     x11, [x10, #-8]
L0381  cmp      x11, x1
L0382  b.eq     L0390
L0383  subs     x9, x9, #1
L0384  add      x10, x10, #0x10
L0385  b.ne     L0380
L0386  mov      w2, #0xa
L0387  mov      x0, x21
L0388  bl       ext_0008
L0389  b        L0394
L0390  ldr      w9, [x10]
L0391  add      w9, w9, #0xa
L0392  add      x8, x8, w9, sxtw #4
L0393  add      x0, x8, #0x138
L0394  ldp      x8, x1, [x0]
L0395  mov      x0, x21
L0396  blr      x8
L0397  ldr      w21, [x20, #0x3c]
L0398  ldr      w8, [x19, #0x58]
L0399  cmp      w21, w8
L0400  b.eq     L0495
L0401  str      w8, [x20, #0x3c]
L0402  ldr      x0, [x27]
L0403  ldr      w8, [x0, #0xe0]
L0404  cbnz     w8, L0406
L0405  bl       ext_0006
L0406  ldr      x0, [x26]
L0407  bl       ext_0007
L0408  cbz      x0, L0899
L0409  ldr      x8, [x0]
L0410  ldr      w23, [x20, #0x3c]
L0411  ldr      x1, [x25]
L0412  mov      x22, x0
L0413  ldrh     w9, [x8, #0x12e]
L0414  cbz      x9, L0423
L0415  ldr      x10, [x8, #0xb0]
L0416  add      x10, x10, #8
L0417  ldur     x11, [x10, #-8]
L0418  cmp      x11, x1
L0419  b.eq     L0427
L0420  subs     x9, x9, #1
L0421  add      x10, x10, #0x10
L0422  b.ne     L0417
L0423  mov      w2, #3
L0424  mov      x0, x22
L0425  bl       ext_0008
L0426  b        L0431
L0427  ldr      w9, [x10]
L0428  add      w9, w9, #3
L0429  add      x8, x8, w9, sxtw #4
L0430  add      x0, x8, #0x138
L0431  ldp      x8, x3, [x0]
L0432  mov      x0, x22
L0433  mov      w1, w21
L0434  mov      w2, w23
L0435  blr      x8
L0436  ldr      x0, [x26]
L0437  bl       ext_0007
L0438  cbz      x0, L0899
L0439  ldr      x8, [x0]
L0440  ldr      w23, [x20, #0x3c]
L0441  ldr      x1, [x25]
L0442  mov      x22, x0
L0443  ldrh     w9, [x8, #0x12e]
L0444  cbz      x9, L0453
L0445  ldr      x10, [x8, #0xb0]
L0446  add      x10, x10, #8
L0447  ldur     x11, [x10, #-8]
L0448  cmp      x11, x1
L0449  b.eq     L0457
L0450  subs     x9, x9, #1
L0451  add      x10, x10, #0x10
L0452  b.ne     L0447
L0453  mov      w2, #5
L0454  mov      x0, x22
L0455  bl       ext_0008
L0456  b        L0461
L0457  ldr      w9, [x10]
L0458  add      w9, w9, #5
L0459  add      x8, x8, w9, sxtw #4
L0460  add      x0, x8, #0x138
L0461  ldp      x8, x4, [x0]
L0462  mov      w1, #3
L0463  mov      x0, x22
L0464  mov      w2, w21
L0465  mov      w3, w23
L0466  blr      x8
L0467  ldr      x0, [x26]
L0468  bl       ext_0007
L0469  cbz      x0, L0899
L0470  ldr      x8, [x0]
L0471  ldr      x1, [x25]
L0472  mov      x21, x0
L0473  ldrh     w9, [x8, #0x12e]
L0474  cbz      x9, L0483
L0475  ldr      x10, [x8, #0xb0]
L0476  add      x10, x10, #8
L0477  ldur     x11, [x10, #-8]
L0478  cmp      x11, x1
L0479  b.eq     L0487
L0480  subs     x9, x9, #1
L0481  add      x10, x10, #0x10
L0482  b.ne     L0477
L0483  mov      w2, #0x21
L0484  mov      x0, x21
L0485  bl       ext_0008
L0486  b        L0491
L0487  ldr      w9, [x10]
L0488  add      w9, w9, #0x21
L0489  add      x8, x8, w9, sxtw #4
L0490  add      x0, x8, #0x138
L0491  ldp      x8, x2, [x0]
L0492  mov      w1, #3
L0493  mov      x0, x21
L0494  blr      x8
L0495  ldr      w21, [x20, #0x40]
L0496  ldr      w8, [x19, #0x5c]
L0497  cmp      w21, w8
L0498  b.eq     L0598
L0499  str      w8, [x20, #0x40]
L0500  ldr      x0, [x27]
L0501  ldr      w8, [x0, #0xe0]
L0502  cbnz     w8, L0504
L0503  bl       ext_0006
L0504  ldr      x0, [x26]
L0505  bl       ext_0007
L0506  cbz      x0, L0899
L0507  ldr      x8, [x0]
L0508  ldr      w23, [x20, #0x40]
L0509  ldr      x1, [x25]
L0510  mov      x22, x0
L0511  ldrh     w9, [x8, #0x12e]
L0512  cbz      x9, L0521
L0513  ldr      x10, [x8, #0xb0]
L0514  add      x10, x10, #8
L0515  ldur     x11, [x10, #-8]
L0516  cmp      x11, x1
L0517  b.eq     L0525
L0518  subs     x9, x9, #1
L0519  add      x10, x10, #0x10
L0520  b.ne     L0515
L0521  mov      w2, #2
L0522  mov      x0, x22
L0523  bl       ext_0008
L0524  b        L0529
L0525  ldr      w9, [x10]
L0526  add      w9, w9, #2
L0527  add      x8, x8, w9, sxtw #4
L0528  add      x0, x8, #0x138
L0529  ldp      x8, x3, [x0]
L0530  mov      x0, x22
L0531  mov      w1, w21
L0532  mov      w2, w23
L0533  blr      x8
L0534  ldr      x0, [x26]
L0535  bl       ext_0007
L0536  cbz      x0, L0899
L0537  ldr      x8, [x0]
L0538  ldr      w23, [x20, #0x40]
L0539  ldr      x1, [x25]
L0540  mov      x22, x0
L0541  ldrh     w9, [x8, #0x12e]
L0542  cbz      x9, L0551
L0543  ldr      x10, [x8, #0xb0]
L0544  add      x10, x10, #8
L0545  ldur     x11, [x10, #-8]
L0546  cmp      x11, x1
L0547  b.eq     L0555
L0548  subs     x9, x9, #1
L0549  add      x10, x10, #0x10
L0550  b.ne     L0545
L0551  mov      w2, #5
L0552  mov      x0, x22
L0553  bl       ext_0008
L0554  b        L0559
L0555  ldr      w9, [x10]
L0556  add      w9, w9, #5
L0557  add      x8, x8, w9, sxtw #4
L0558  add      x0, x8, #0x138
L0559  ldp      x8, x4, [x0]
L0560  mov      w1, #2
L0561  mov      x0, x22
L0562  mov      w2, w21
L0563  mov      w3, w23
L0564  blr      x8
L0565  ldr      x0, [x26]
L0566  bl       ext_0007
L0567  cbz      x0, L0899
L0568  ldr      x8, [x0]
L0569  ldr      x1, [x25]
L0570  mov      x21, x0
L0571  ldrh     w9, [x8, #0x12e]
L0572  cbz      x9, L0581
L0573  ldr      x10, [x8, #0xb0]
L0574  add      x10, x10, #8
L0575  ldur     x11, [x10, #-8]
L0576  cmp      x11, x1
L0577  b.eq     L0585
L0578  subs     x9, x9, #1
L0579  add      x10, x10, #0x10
L0580  b.ne     L0575
L0581  mov      w2, #0x21
L0582  mov      x0, x21
L0583  bl       ext_0008
L0584  b        L0589
L0585  ldr      w9, [x10]
L0586  add      w9, w9, #0x21
L0587  add      x8, x8, w9, sxtw #4
L0588  add      x0, x8, #0x138
L0589  ldp      x8, x2, [x0]
L0590  mov      w1, #2
L0591  mov      x0, x21
L0592  blr      x8
L0593  ldr      x0, [x28]
L0594  bl       ext_0011
L0595  cbz      x0, L0899
L0596  mov      x1, xzr
L0597  bl       TalentDataMgr::RefreshTalentRedNode@M11482
L0598  ldr      w21, [x20, #0x44]
L0599  ldr      w8, [x19, #0x60]
L0600  cmp      w21, w8
L0601  b.eq     L0703
L0602  str      w8, [x20, #0x44]
L0603  ldr      x0, [x27]
L0604  ldr      w8, [x0, #0xe0]
L0605  cbnz     w8, L0607
L0606  bl       ext_0006
L0607  ldr      x0, [x26]
L0608  bl       ext_0007
L0609  cbz      x0, L0899
L0610  ldr      x8, [x0]
L0611  ldr      w23, [x20, #0x44]
L0612  ldr      x1, [x25]
L0613  mov      x22, x0
L0614  ldrh     w9, [x8, #0x12e]
L0615  cbz      x9, L0624
L0616  ldr      x10, [x8, #0xb0]
L0617  add      x10, x10, #8
L0618  ldur     x11, [x10, #-8]
L0619  cmp      x11, x1
L0620  b.eq     L0628
L0621  subs     x9, x9, #1
L0622  add      x10, x10, #0x10
L0623  b.ne     L0618
L0624  mov      w2, #7
L0625  mov      x0, x22
L0626  bl       ext_0008
L0627  b        L0632
L0628  ldr      w9, [x10]
L0629  add      w9, w9, #7
L0630  add      x8, x8, w9, sxtw #4
L0631  add      x0, x8, #0x138
L0632  ldp      x8, x3, [x0]
L0633  mov      x0, x22
L0634  mov      w1, w21
L0635  mov      w2, w23
L0636  blr      x8
L0637  ldr      x0, [x26]
L0638  bl       ext_0007
L0639  cbz      x0, L0899
L0640  ldr      x8, [x0]
L0641  ldr      w23, [x20, #0x44]
L0642  ldr      x1, [x25]
L0643  mov      x22, x0
L0644  ldrh     w9, [x8, #0x12e]
L0645  cbz      x9, L0654
L0646  ldr      x10, [x8, #0xb0]
L0647  add      x10, x10, #8
L0648  ldur     x11, [x10, #-8]
L0649  cmp      x11, x1
L0650  b.eq     L0658
L0651  subs     x9, x9, #1
L0652  add      x10, x10, #0x10
L0653  b.ne     L0648
L0654  mov      w2, #5
L0655  mov      x0, x22
L0656  bl       ext_0008
L0657  b        L0662
L0658  ldr      w9, [x10]
L0659  add      w9, w9, #5
L0660  add      x8, x8, w9, sxtw #4
L0661  add      x0, x8, #0x138
L0662  ldp      x8, x4, [x0]
L0663  mov      w1, #1
L0664  mov      x0, x22
L0665  mov      w2, w21
L0666  mov      w3, w23
L0667  blr      x8
L0668  ldr      x0, [x26]
L0669  bl       ext_0007
L0670  cbz      x0, L0899
L0671  ldr      x8, [x0]
L0672  adrp     x22, ext_0003
L0673  ldr      x1, [x25]
L0674  mov      x21, x0
L0675  ldrh     w9, [x8, #0x12e]
L0676  ldr      x22, [x22, #0xa58]
L0677  cbz      x9, L0686
L0678  ldr      x10, [x8, #0xb0]
L0679  add      x10, x10, #8
L0680  ldur     x11, [x10, #-8]
L0681  cmp      x11, x1
L0682  b.eq     L0690
L0683  subs     x9, x9, #1
L0684  add      x10, x10, #0x10
L0685  b.ne     L0680
L0686  mov      w2, #0x21
L0687  mov      x0, x21
L0688  bl       ext_0008
L0689  b        L0694
L0690  ldr      w9, [x10]
L0691  add      w9, w9, #0x21
L0692  add      x8, x8, w9, sxtw #4
L0693  add      x0, x8, #0x138
L0694  ldp      x8, x2, [x0]
L0695  mov      w1, #1
L0696  mov      x0, x21
L0697  blr      x8
L0698  ldr      x0, [x22]
L0699  bl       ext_0012
L0700  cbz      x0, L0899
L0701  mov      x1, xzr
L0702  bl       DailyChallengeDataMgr::UpdateRedNoteState@M5531
L0703  ldr      w21, [x20, #0x38]
L0704  ldr      w8, [x19, #0x3c]
L0705  cmp      w21, w8
L0706  b.eq     L0742
L0707  str      w8, [x20, #0x38]
L0708  ldr      x0, [x27]
L0709  ldr      w8, [x0, #0xe0]
L0710  cbnz     w8, L0712
L0711  bl       ext_0006
L0712  ldr      x0, [x26]
L0713  bl       ext_0007
L0714  cbz      x0, L0899
L0715  ldr      x8, [x0]
L0716  ldr      w23, [x20, #0x38]
L0717  ldr      x1, [x25]
L0718  mov      x22, x0
L0719  ldrh     w9, [x8, #0x12e]
L0720  cbz      x9, L0729
L0721  ldr      x10, [x8, #0xb0]
L0722  add      x10, x10, #8
L0723  ldur     x11, [x10, #-8]
L0724  cmp      x11, x1
L0725  b.eq     L0733
L0726  subs     x9, x9, #1
L0727  add      x10, x10, #0x10
L0728  b.ne     L0723
L0729  mov      w2, #8
L0730  mov      x0, x22
L0731  bl       ext_0008
L0732  b        L0737
L0733  ldr      w9, [x10]
L0734  add      w9, w9, #8
L0735  add      x8, x8, w9, sxtw #4
L0736  add      x0, x8, #0x138
L0737  ldp      x8, x3, [x0]
L0738  mov      x0, x22
L0739  mov      w1, w21
L0740  mov      w2, w23
L0741  blr      x8
L0742  ldr      w9, [x20, #0x1ac]
L0743  ldr      w8, [x19, #0xa4]
L0744  cmp      w9, w8
L0745  b.eq     L0806
L0746  str      w8, [x20, #0x1ac]
L0747  ldr      x0, [x27]
L0748  ldr      w8, [x0, #0xe0]
L0749  cbnz     w8, L0751
L0750  bl       ext_0006
L0751  ldr      x0, [x26]
L0752  bl       ext_0007
L0753  cbz      x0, L0899
L0754  ldr      x8, [x0]
L0755  ldr      x1, [x25]
L0756  mov      x21, x0
L0757  ldrh     w9, [x8, #0x12e]
L0758  cbz      x9, L0767
L0759  ldr      x10, [x8, #0xb0]
L0760  add      x10, x10, #8
L0761  ldur     x11, [x10, #-8]
L0762  cmp      x11, x1
L0763  b.eq     L0771
L0764  subs     x9, x9, #1
L0765  add      x10, x10, #0x10
L0766  b.ne     L0761
L0767  mov      w2, #0xf
L0768  mov      x0, x21
L0769  bl       ext_0008
L0770  b        L0775
L0771  ldr      w9, [x10]
L0772  add      w9, w9, #0xf
L0773  add      x8, x8, w9, sxtw #4
L0774  add      x0, x8, #0x138
L0775  ldp      x8, x1, [x0]
L0776  mov      x0, x21
L0777  blr      x8
L0778  ldr      x0, [x26]
L0779  bl       ext_0007
L0780  cbz      x0, L0899
L0781  ldr      x8, [x0]
L0782  ldr      x1, [x25]
L0783  mov      x21, x0
L0784  ldrh     w9, [x8, #0x12e]
L0785  cbz      x9, L0794
L0786  ldr      x10, [x8, #0xb0]
L0787  add      x10, x10, #8
L0788  ldur     x11, [x10, #-8]
L0789  cmp      x11, x1
L0790  b.eq     L0798
L0791  subs     x9, x9, #1
L0792  add      x10, x10, #0x10
L0793  b.ne     L0788
L0794  mov      w2, #0x21
L0795  mov      x0, x21
L0796  bl       ext_0008
L0797  b        L0802
L0798  ldr      w9, [x10]
L0799  add      w9, w9, #0x21
L0800  add      x8, x8, w9, sxtw #4
L0801  add      x0, x8, #0x138
L0802  ldp      x8, x2, [x0]
L0803  mov      w1, #1
L0804  mov      x0, x21
L0805  blr      x8
L0806  ldr      w9, [x20, #0x238]
L0807  ldr      w8, [x19, #0x94]
L0808  cmp      w9, w8
L0809  b.eq     L0811
L0810  str      w8, [x20, #0x238]
L0811  ldr      w9, [x20, #0x1b0]
L0812  ldr      w8, [x19, #0x9c]
L0813  cmp      w9, w8
L0814  b.eq     L0847
L0815  str      w8, [x20, #0x1b0]
L0816  ldr      x0, [x27]
L0817  ldr      w8, [x0, #0xe0]
L0818  cbnz     w8, L0820
L0819  bl       ext_0006
L0820  ldr      x0, [x26]
L0821  bl       ext_0007
L0822  cbz      x0, L0899
L0823  ldr      x8, [x0]
L0824  ldr      x1, [x25]
L0825  mov      x21, x0
L0826  ldrh     w9, [x8, #0x12e]
L0827  cbz      x9, L0836
L0828  ldr      x10, [x8, #0xb0]
L0829  add      x10, x10, #8
L0830  ldur     x11, [x10, #-8]
L0831  cmp      x11, x1
L0832  b.eq     L0840
L0833  subs     x9, x9, #1
L0834  add      x10, x10, #0x10
L0835  b.ne     L0830
L0836  mov      w2, #0xd
L0837  mov      x0, x21
L0838  bl       ext_0008
L0839  b        L0844
L0840  ldr      w9, [x10]
L0841  add      w9, w9, #0xd
L0842  add      x8, x8, w9, sxtw #4
L0843  add      x0, x8, #0x138
L0844  ldp      x8, x1, [x0]
L0845  mov      x0, x21
L0846  blr      x8
L0847  ldr      w9, [x20, #0x1b4]
L0848  ldr      w8, [x19, #0xa0]
L0849  cmp      w9, w8
L0850  b.eq     L0883
L0851  str      w8, [x20, #0x1b4]
L0852  ldr      x0, [x27]
L0853  ldr      w8, [x0, #0xe0]
L0854  cbnz     w8, L0856
L0855  bl       ext_0006
L0856  ldr      x0, [x26]
L0857  bl       ext_0007
L0858  cbz      x0, L0899
L0859  ldr      x8, [x0]
L0860  ldr      x1, [x25]
L0861  mov      x21, x0
L0862  ldrh     w9, [x8, #0x12e]
L0863  cbz      x9, L0872
L0864  ldr      x10, [x8, #0xb0]
L0865  add      x10, x10, #8
L0866  ldur     x11, [x10, #-8]
L0867  cmp      x11, x1
L0868  b.eq     L0876
L0869  subs     x9, x9, #1
L0870  add      x10, x10, #0x10
L0871  b.ne     L0866
L0872  mov      w2, #0xe
L0873  mov      x0, x21
L0874  bl       ext_0008
L0875  b        L0880
L0876  ldr      w9, [x10]
L0877  add      w9, w9, #0xe
L0878  add      x8, x8, w9, sxtw #4
L0879  add      x0, x8, #0x138
L0880  ldp      x8, x1, [x0]
L0881  mov      x0, x21
L0882  blr      x8
L0883  ldr      w9, [x20, #0x1e8]
L0884  ldr      w8, [x19, #0xe0]
L0885  cmp      w9, w8
L0886  b.eq     L0888
L0887  str      w8, [x20, #0x1e8]
L0888  mov      w8, #1
L0889  strb     w8, [x20, #0x1f8]
L0890  mov      x0, x20
L0891  mov      x1, x19
L0892  ldp      x19, x30, [sp, #0x50]
L0893  ldp      x21, x20, [sp, #0x40]
L0894  ldp      x23, x22, [sp, #0x30]
L0895  ldp      x25, x24, [sp, #0x20]
L0896  ldp      x27, x26, [sp, #0x10]
L0897  ldr      x28, [sp], #0x60
L0898  b        PlayerData::UpdatePlayerHeadInfo@M9473
L0899  bl       ext_0014

; 9474  C4Game.PlayerData::GetMoney
L0000  sub      w9, w1, #1
L0001  mov      x8, x0
L0002  cmp      w9, #0x72
L0003  mov      w0, wzr
L0004  b.hi     L0198
L0005  adrp     x10, ext_0000
L0006  add      x10, x10, #0xe2e
L0007  adr      x11, L0011
L0008  ldrh     w12, [x10, x9, lsl #1]
L0009  add      x11, x11, x12, lsl #2
L0010  br       x11
L0011  ldr      w0, [x8, #0x44]
L0012  ret
L0013  ldr      w0, [x8, #0x40]
L0014  ret
L0015  ldr      w0, [x8, #0x3c]
L0016  ret
L0017  ldr      w0, [x8, #0x38]
L0018  ret
L0019  ldr      w0, [x8, #0x48]
L0020  ret
L0021  b        PlayerData::get_TalentPoint@M9238
L0022  ldr      w0, [x8, #0x54]
L0023  ret
L0024  ldr      w0, [x8, #0x58]
L0025  ret
L0026  ldr      w0, [x8, #0x5c]
L0027  ret
L0028  ldr      w0, [x8, #0x60]
L0029  ret
L0030  ldr      w0, [x8, #0x50]
L0031  ret
L0032  ldr      w0, [x8, #0x4c]
L0033  ret
L0034  ldr      w0, [x8, #0x64]
L0035  ret
L0036  ldr      w0, [x8, #0x68]
L0037  ret
L0038  ldr      w0, [x8, #0x6c]
L0039  ret
L0040  ldr      w0, [x8, #0x70]
L0041  ret
L0042  ldr      w0, [x8, #0x74]
L0043  ret
L0044  ldr      w0, [x8, #0x124]
L0045  ret
L0046  ldr      w0, [x8, #0x118]
L0047  ret
L0048  ldr      w0, [x8, #0x12c]
L0049  ret
L0050  ldr      w0, [x8, #0x114]
L0051  ret
L0052  ldr      w0, [x8, #0x140]
L0053  ret
L0054  ldr      w0, [x8, #0x14c]
L0055  ret
L0056  ldr      w0, [x8, #0x130]
L0057  ret
L0058  ldr      w0, [x8, #0x150]
L0059  ret
L0060  ldr      w0, [x8, #0x138]
L0061  ret
L0062  ldr      w0, [x8, #0x13c]
L0063  ret
L0064  ldr      w0, [x8, #0x144]
L0065  ret
L0066  ldr      w0, [x8, #0x78]
L0067  ret
L0068  ldr      w0, [x8, #0x84]
L0069  ret
L0070  ldr      w0, [x8, #0xb0]
L0071  ret
L0072  ldr      w0, [x8, #0x88]
L0073  ret
L0074  ldr      w0, [x8, #0xb4]
L0075  ret
L0076  ldr      w0, [x8, #0xb8]
L0077  ret
L0078  ldr      w0, [x8, #0xbc]
L0079  ret
L0080  ldr      w0, [x8, #0xc0]
L0081  ret
L0082  ldr      w0, [x8, #0xc4]
L0083  ret
L0084  ldr      w0, [x8, #0xc8]
L0085  ret
L0086  ldr      w0, [x8, #0xcc]
L0087  ret
L0088  ldr      w0, [x8, #0x148]
L0089  ret
L0090  ldr      w0, [x8, #0xd8]
L0091  ret
L0092  ldr      w0, [x8, #0x110]
L0093  ret
L0094  ldr      w0, [x8, #0x7c]
L0095  ret
L0096  ldr      w0, [x8, #0x80]
L0097  ret
L0098  ldr      w0, [x8, #0xd0]
L0099  ret
L0100  ldr      w0, [x8, #0xd4]
L0101  ret
L0102  ldr      w0, [x8, #0x11c]
L0103  ret
L0104  ldr      w0, [x8, #0xdc]
L0105  ret
L0106  ldr      w0, [x8, #0xa4]
L0107  ret
L0108  ldr      w0, [x8, #0x8c]
L0109  ret
L0110  ldr      w0, [x8, #0x90]
L0111  ret
L0112  ldr      w0, [x8, #0xe8]
L0113  ret
L0114  ldr      w0, [x8, #0x108]
L0115  ret
L0116  ldr      w0, [x8, #0xa8]
L0117  ret
L0118  ldr      w0, [x8, #0x104]
L0119  ret
L0120  ldr      w0, [x8, #0xec]
L0121  ret
L0122  ldr      w0, [x8, #0x154]
L0123  ret
L0124  ldr      w0, [x8, #0x19c]
L0125  ret
L0126  ldr      w0, [x8, #0x1a0]
L0127  ret
L0128  ldr      w0, [x8, #0x194]
L0129  ret
L0130  ldr      w0, [x8, #0x198]
L0131  ret
L0132  ldr      w0, [x8, #0x1a4]
L0133  ret
L0134  ldr      w0, [x8, #0x1a8]
L0135  ret
L0136  b        PlayerData::get_SeasonTributeCoreValue@M9413
L0137  ldr      w0, [x8, #0xe0]
L0138  ret
L0139  ldr      w0, [x8, #0x10c]
L0140  ret
L0141  ldr      w0, [x8, #0xe4]
L0142  ret
L0143  ldr      w0, [x8, #0x128]
L0144  ret
L0145  ldr      w0, [x8, #0x94]
L0146  ret
L0147  ldr      w0, [x8, #0x98]
L0148  ret
L0149  ldr      w0, [x8, #0xf4]
L0150  ret
L0151  ldr      w0, [x8, #0x158]
L0152  ret
L0153  ldr      w0, [x8, #0x15c]
L0154  ret
L0155  ldr      w0, [x8, #0x160]
L0156  ret
L0157  ldr      w0, [x8, #0xf0]
L0158  ret
L0159  ldr      w0, [x8, #0x100]
L0160  ret
L0161  ldr      w0, [x8, #0x164]
L0162  ret
L0163  ldr      w0, [x8, #0xf8]
L0164  ret
L0165  ldr      w0, [x8, #0x120]
L0166  ret
L0167  ldr      w0, [x8, #0xac]
L0168  ret
L0169  ldr      w0, [x8, #0xfc]
L0170  ret
L0171  ldr      w0, [x8, #0x170]
L0172  ret
L0173  ldr      w0, [x8, #0x134]
L0174  ret
L0175  ldr      w0, [x8, #0x168]
L0176  ret
L0177  ldr      w0, [x8, #0x16c]
L0178  ret
L0179  ldr      w0, [x8, #0x174]
L0180  ret
L0181  ldr      w0, [x8, #0x17c]
L0182  ret
L0183  ldr      w0, [x8, #0x180]
L0184  ret
L0185  ldr      w0, [x8, #0x184]
L0186  ret
L0187  ldr      w0, [x8, #0x18c]
L0188  ret
L0189  ldr      w0, [x8, #0xa0]
L0190  ret
L0191  ldr      w0, [x8, #0x9c]
L0192  ret
L0193  ldr      w0, [x8, #0x190]
L0194  ret
L0195  ldr      w0, [x8, #0x178]
L0196  ret
L0197  ldr      w0, [x8, #0x188]
L0198  ret

; 9476  C4Game.PlayerData::GetCurUnlockLevelID
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x218]
L0002  cbz      x0, L0008
L0003  bl       PlayerLevelData::GetChapterGroupInfo@M9519
L0004  cbz      x0, L0006
L0005  ldr      w0, [x0, #0x14]
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  bl       ext_0000

; 9477  C4Game.PlayerData::GetMaxClearanceLevelID
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x23, ext_0001
L0005  ldrb     w8, [x22, #0xcb0]
L0006  ldr      x23, [x23, #0xd8]
L0007  mov      w19, w2
L0008  mov      w20, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_0002
L0012  ldr      x0, [x0, #0xc70]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0002
L0015  ldr      x0, [x0, #0xc80]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0xd8]
L0019  bl       ext_0003
L0020  mov      w8, #1
L0021  strb     w8, [x22, #0xcb0]
L0022  ldr      x0, [x23]
L0023  bl       ext_0004
L0024  cbz      x0, L0054
L0025  mov      x1, xzr
L0026  bl       LevelCfgMgr::GetAllLevelCfgs@M2151
L0027  mov      x22, x0
L0028  mov      x0, x21
L0029  mov      w1, w20
L0030  mov      w2, w19
L0031  bl       PlayerData::GetCurUnlockLevelID@M9476
L0032  cbz      x22, L0054
L0033  ldr      w8, [x22, #0x18]
L0034  adrp     x20, ext_0002
L0035  ldr      x20, [x20, #0xc80]
L0036  sxtw     x21, w0
L0037  sub      w19, w8, #1
L0038  tbnz     w19, #0x1f, L0049
L0039  ldr      x2, [x20]
L0040  mov      x0, x22
L0041  mov      w1, w19
L0042  bl       ext_0005
L0043  cbz      x0, L0054
L0044  ldr      w0, [x0, #0x10]
L0045  sub      w19, w19, #1
L0046  cmp      x0, x21
L0047  b.ge     L0038
L0048  b        L0050
L0049  mov      w0, wzr
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldp      x23, x22, [sp], #0x30
L0053  ret
L0054  bl       ext_0006

; 9483  C4Game.PlayerData::CheckCurrencyEnough
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_0000
L0005  adrp     x24, ext_0001
L0006  ldrb     w8, [x20, #0xcb2]
L0007  ldr      x24, [x24, #0x468]
L0008  mov      w21, w3
L0009  mov      w22, w2
L0010  mov      w19, w1
L0011  mov      x23, x0
L0012  tbnz     w8, #0, L0048
L0013  adrp     x0, ext_0002
L0014  ldr      x0, [x0, #0xd0]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0002
L0017  ldr      x0, [x0, #0xd8]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0xd78]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0002
L0023  ldr      x0, [x0, #0x5e0]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0004
L0026  ldr      x0, [x0, #0xd80]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0002
L0029  ldr      x0, [x0, #0x110]
L0030  bl       ext_0003
L0031  adrp     x0, ext_0002
L0032  ldr      x0, [x0, #0x108]
L0033  bl       ext_0003
L0034  adrp     x0, ext_0001
L0035  ldr      x0, [x0, #0x470]
L0036  bl       ext_0003
L0037  adrp     x0, ext_0001
L0038  ldr      x0, [x0, #0x468]
L0039  bl       ext_0003
L0040  adrp     x0, ext_0002
L0041  ldr      x0, [x0, #0xf8]
L0042  bl       ext_0003
L0043  adrp     x0, ext_0005
L0044  ldr      x0, [x0, #0xf40]
L0045  bl       ext_0003
L0046  mov      w8, #1
L0047  strb     w8, [x20, #0xcb2]
L0048  ldr      x0, [x24]
L0049  bl       ext_0006
L0050  mov      x1, xzr
L0051  mov      x20, x0
L0052  bl       ext_0007
L0053  cbz      x20, L0249
L0054  mov      x0, x23
L0055  mov      w1, w19
L0056  str      wzr, [x20, #0x10]
L0057  bl       PlayerData::GetMoney@M9474
L0058  cmp      w0, w22
L0059  str      w0, [x20, #0x10]
L0060  cset     w0, hs
L0061  b.hs     L0244
L0062  tbz      w21, #0, L0244
L0063  adrp     x8, ext_0002
L0064  ldr      x8, [x8, #0xd8]
L0065  ldr      x0, [x8]
L0066  bl       ext_0008
L0067  cbz      x0, L0249
L0068  adrp     x8, ext_0002
L0069  ldr      x8, [x8, #0x110]
L0070  cmp      w19, #0xe
L0071  b.le     L0085
L0072  sub      w9, w19, #0x11
L0073  cmp      w9, #3
L0074  b.lo     L0120
L0075  cmp      w19, #0x69
L0076  b.ne     L0158
L0077  mov      x0, xzr
L0078  bl       UISys::get_Mgr@M26000
L0079  cbz      x0, L0249
L0080  mov      w1, #0x3dee
L0081  movk     w1, #0x141, lsl #16
L0082  mov      x2, xzr
L0083  bl       UIManager::ShowTipMsg@M307
L0084  b        L0243
L0085  adrp     x22, ext_0002
L0086  adrp     x21, ext_0004
L0087  adrp     x20, ext_0004
L0088  ldr      x22, [x22, #0x5e0]
L0089  ldr      x21, [x21, #0xd78]
L0090  ldr      x20, [x20, #0xd80]
L0091  cmp      w19, #1
L0092  b.eq     L0173
L0093  cmp      w19, #2
L0094  b.eq     L0211
L0095  cmp      w19, #3
L0096  b.ne     L0158
L0097  ldr      x0, [x22]
L0098  ldr      w8, [x0, #0xe0]
L0099  cbnz     w8, L0101
L0100  bl       ext_0009
L0101  ldr      x0, [x21]
L0102  bl       ext_0010
L0103  cbz      x0, L0249
L0104  ldr      x8, [x0]
L0105  ldr      x1, [x20]
L0106  mov      x19, x0
L0107  ldrh     w9, [x8, #0x12e]
L0108  cbz      x9, L0117
L0109  ldr      x10, [x8, #0xb0]
L0110  add      x10, x10, #8
L0111  ldur     x11, [x10, #-8]
L0112  cmp      x11, x1
L0113  b.eq     L0222
L0114  subs     x9, x9, #1
L0115  add      x10, x10, #0x10
L0116  b.ne     L0111
L0117  mov      w2, #1
L0118  mov      x0, x19
L0119  b        L0209
L0120  ldr      x0, [x8]
L0121  bl       ext_0011
L0122  cbz      x0, L0249
L0123  mov      w1, w19
L0124  mov      x2, xzr
L0125  bl       ItemConfigMgr::GetCurrencyTypeCfg@M5129
L0126  str      x0, [x20, #0x18]
L0127  cbz      x0, L0244
L0128  mov      x0, xzr
L0129  bl       UISys::get_Mgr@M26000
L0130  ldr      x8, [x20, #0x18]
L0131  cbz      x8, L0249
L0132  cbz      x0, L0249
L0133  ldr      x1, [x8, #0x38]
L0134  adrp     x19, ext_0002
L0135  adrp     x21, ext_0001
L0136  ldr      x19, [x19, #0xd0]
L0137  ldr      x21, [x21, #0x470]
L0138  mov      x2, xzr
L0139  bl       UIManager::ShowTipMsg@M311
L0140  mov      x0, xzr
L0141  bl       UISys::get_Mgr@M26000
L0142  ldr      x8, [x19]
L0143  mov      x19, x0
L0144  mov      x0, x8
L0145  bl       ext_0006
L0146  ldr      x2, [x21]
L0147  mov      x1, x20
L0148  mov      x3, xzr
L0149  mov      x21, x0
L0150  bl       ext_0012
L0151  cbz      x19, L0249
L0152  adrp     x8, ext_0002
L0153  ldr      x8, [x8, #0xf8]
L0154  mov      w3, #1
L0155  mov      x0, x19
L0156  mov      x1, x21
L0157  b        L0218
L0158  ldr      x0, [x8]
L0159  bl       ext_0011
L0160  cbz      x0, L0249
L0161  mov      w1, w19
L0162  mov      x2, xzr
L0163  bl       ItemConfigMgr::GetCurrencyTypeCfg@M5129
L0164  cbz      x0, L0244
L0165  mov      x19, x0
L0166  mov      x0, xzr
L0167  bl       UISys::get_Mgr@M26000
L0168  cbz      x0, L0249
L0169  ldr      x1, [x19, #0x38]
L0170  mov      x2, xzr
L0171  bl       UIManager::ShowTipMsg@M311
L0172  b        L0243
L0173  ldr      x19, [x0, #0x48]
L0174  cbz      x19, L0243
L0175  adrp     x8, ext_0002
L0176  ldr      x8, [x8, #0x108]
L0177  ldr      x0, [x8]
L0178  bl       ext_0011
L0179  cbz      x0, L0249
L0180  mov      w1, #0x6b
L0181  mov      x2, xzr
L0182  bl       ParamConfigMgr::GetIntParam@M5216
L0183  ldr      w8, [x19, #0x1b0]
L0184  sub      w8, w0, w8
L0185  cmp      w8, #1
L0186  b.lt     L0226
L0187  ldr      x0, [x22]
L0188  ldr      w8, [x0, #0xe0]
L0189  cbnz     w8, L0191
L0190  bl       ext_0009
L0191  ldr      x0, [x21]
L0192  bl       ext_0010
L0193  cbz      x0, L0249
L0194  ldr      x8, [x0]
L0195  ldr      x1, [x20]
L0196  mov      x19, x0
L0197  ldrh     w9, [x8, #0x12e]
L0198  cbz      x9, L0207
L0199  ldr      x10, [x8, #0xb0]
L0200  add      x10, x10, #8
L0201  ldur     x11, [x10, #-8]
L0202  cmp      x11, x1
L0203  b.eq     L0237
L0204  subs     x9, x9, #1
L0205  add      x10, x10, #0x10
L0206  b.ne     L0201
L0207  mov      x0, x19
L0208  mov      w2, wzr
L0209  bl       ext_0013
L0210  b        L0240
L0211  mov      x0, xzr
L0212  bl       UISys::get_Mgr@M26000
L0213  cbz      x0, L0249
L0214  adrp     x8, ext_0005
L0215  ldr      x8, [x8, #0xf40]
L0216  mov      w3, #1
L0217  mov      x1, xzr
L0218  ldr      x4, [x8]
L0219  mov      w2, wzr
L0220  bl       ext_0014
L0221  b        L0243
L0222  ldr      w9, [x10]
L0223  add      w9, w9, #1
L0224  add      x8, x8, w9, sxtw #4
L0225  b        L0239
L0226  mov      x0, xzr
L0227  bl       UISys::get_Mgr@M26000
L0228  mov      x19, x0
L0229  mov      w0, #0xf6c
L0230  movk     w0, #0x141, lsl #16
L0231  mov      x1, xzr
L0232  bl       G::R@M201
L0233  cbz      x19, L0249
L0234  mov      x1, x0
L0235  mov      x0, x19
L0236  b        L0170
L0237  ldrsw    x9, [x10]
L0238  add      x8, x8, x9, lsl #4
L0239  add      x0, x8, #0x138
L0240  ldp      x8, x1, [x0]
L0241  mov      x0, x19
L0242  blr      x8
L0243  mov      w0, wzr
L0244  ldp      x19, x30, [sp, #0x30]
L0245  ldp      x21, x20, [sp, #0x20]
L0246  ldp      x23, x22, [sp, #0x10]
L0247  ldr      x24, [sp], #0x40
L0248  ret
L0249  bl       ext_0015
