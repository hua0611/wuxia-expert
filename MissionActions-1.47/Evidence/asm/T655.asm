; 5639  C4Game.DrawCardDataMgr::UpdateChouKaBootyPoolCfg
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_0000
L0007  ldrb     w8, [x21, #0xadc]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0040
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x8c0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x8c8]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x8d0]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0003
L0021  ldr      x0, [x0, #0x768]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0004
L0024  ldr      x0, [x0, #0x5e0]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0003
L0027  ldr      x0, [x0, #0x770]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0001
L0030  ldr      x0, [x0, #0x8d8]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0001
L0033  ldr      x0, [x0, #0x8e0]
L0034  bl       ext_0002
L0035  adrp     x0, ext_0001
L0036  ldr      x0, [x0, #0x8e8]
L0037  bl       ext_0002
L0038  mov      w8, #1
L0039  strb     w8, [x21, #0xadc]
L0040  str      xzr, [sp, #8]
L0041  ldr      x0, [x20, #0x20]
L0042  cbz      x0, L0205
L0043  adrp     x8, ext_0001
L0044  ldr      x8, [x8, #0x8c8]
L0045  ldr      x1, [x8]
L0046  bl       ext_0005
L0047  cbz      x19, L0205
L0048  ldr      w8, [x19, #0x20]
L0049  cmp      w8, #1
L0050  b.lt     L0161
L0051  adrp     x23, ext_0001
L0052  adrp     x24, ext_0001
L0053  adrp     x25, ext_0001
L0054  adrp     x26, ext_0001
L0055  adrp     x27, ext_0001
L0056  ldr      x23, [x23, #0x8d0]
L0057  ldr      x24, [x24, #0x8d8]
L0058  ldr      x25, [x25, #0x8e8]
L0059  ldr      x26, [x26, #0x8e0]
L0060  ldr      x27, [x27, #0x8c0]
L0061  mov      w22, wzr
L0062  str      xzr, [sp, #8]
L0063  ldr      x8, [x19, #0x28]
L0064  cbz      x8, L0205
L0065  ldr      w9, [x8, #0x18]
L0066  cmp      w22, w9
L0067  b.hs     L0206
L0068  sxtw     x28, w22
L0069  add      x8, x8, x28, lsl #3
L0070  ldr      x8, [x8, #0x20]
L0071  cbz      x8, L0205
L0072  ldr      w1, [x8, #0x14]
L0073  cbz      w1, L0157
L0074  ldr      x0, [x20, #0x20]
L0075  cbz      x0, L0205
L0076  ldr      x3, [x23]
L0077  add      x2, sp, #8
L0078  bl       ext_0006
L0079  tbz      w0, #0, L0104
L0080  ldr      x8, [x19, #0x28]
L0081  cbz      x8, L0205
L0082  ldr      w9, [x8, #0x18]
L0083  cmp      w22, w9
L0084  b.hs     L0206
L0085  ldr      x0, [sp, #8]
L0086  cbz      x0, L0205
L0087  add      x8, x8, x28, lsl #3
L0088  ldr      w10, [x0, #0x1c]
L0089  ldr      x1, [x8, #0x20]
L0090  ldr      x8, [x0, #0x10]
L0091  ldr      x9, [x24]
L0092  add      w10, w10, #1
L0093  str      w10, [x0, #0x1c]
L0094  cbz      x8, L0205
L0095  ldrsw    x10, [x0, #0x18]
L0096  ldr      w11, [x8, #0x18]
L0097  cmp      w10, w11
L0098  b.hs     L0132
L0099  add      w9, w10, #1
L0100  add      x8, x8, x10, lsl #3
L0101  str      w9, [x0, #0x18]
L0102  str      x1, [x8, #0x20]
L0103  b        L0157
L0104  ldr      x0, [x25]
L0105  bl       ext_0007
L0106  ldr      x1, [x26]
L0107  mov      x21, x0
L0108  bl       ext_0008
L0109  ldr      x8, [x19, #0x28]
L0110  cbz      x8, L0205
L0111  ldr      w9, [x8, #0x18]
L0112  cmp      w22, w9
L0113  b.hs     L0206
L0114  cbz      x21, L0205
L0115  add      x8, x8, x28, lsl #3
L0116  ldr      w10, [x21, #0x1c]
L0117  ldr      x1, [x8, #0x20]
L0118  ldr      x8, [x21, #0x10]
L0119  ldr      x9, [x24]
L0120  add      w10, w10, #1
L0121  str      w10, [x21, #0x1c]
L0122  cbz      x8, L0205
L0123  ldrsw    x10, [x21, #0x18]
L0124  ldr      w11, [x8, #0x18]
L0125  cmp      w10, w11
L0126  b.hs     L0137
L0127  add      w9, w10, #1
L0128  add      x8, x8, x10, lsl #3
L0129  str      w9, [x21, #0x18]
L0130  str      x1, [x8, #0x20]
L0131  b        L0142
L0132  ldr      x8, [x9, #0x20]
L0133  ldr      x8, [x8, #0xc0]
L0134  ldr      x2, [x8, #0x70]
L0135  bl       ext_0009
L0136  b        L0157
L0137  ldr      x8, [x9, #0x20]
L0138  mov      x0, x21
L0139  ldr      x8, [x8, #0xc0]
L0140  ldr      x2, [x8, #0x70]
L0141  bl       ext_0009
L0142  str      x21, [sp, #8]
L0143  ldr      x8, [x19, #0x28]
L0144  cbz      x8, L0205
L0145  ldr      w9, [x8, #0x18]
L0146  cmp      w22, w9
L0147  b.hs     L0206
L0148  add      x8, x8, x28, lsl #3
L0149  ldr      x8, [x8, #0x20]
L0150  cbz      x8, L0205
L0151  ldr      x0, [x20, #0x20]
L0152  cbz      x0, L0205
L0153  ldr      w1, [x8, #0x14]
L0154  ldr      x3, [x27]
L0155  mov      x2, x21
L0156  bl       ext_0010
L0157  ldr      w8, [x19, #0x20]
L0158  add      w22, w22, #1
L0159  cmp      w22, w8
L0160  b.lt     L0062
L0161  adrp     x8, ext_0004
L0162  ldr      x8, [x8, #0x5e0]
L0163  adrp     x19, ext_0003
L0164  ldr      x0, [x8]
L0165  ldr      w8, [x0, #0xe0]
L0166  ldr      x19, [x19, #0x768]
L0167  cbnz     w8, L0169
L0168  bl       ext_0011
L0169  ldr      x0, [x19]
L0170  bl       ext_0012
L0171  cbz      x0, L0205
L0172  adrp     x10, ext_0003
L0173  ldr      x8, [x0]
L0174  ldr      x10, [x10, #0x770]
L0175  mov      x19, x0
L0176  ldrh     w9, [x8, #0x12e]
L0177  ldr      x1, [x10]
L0178  cbz      x9, L0187
L0179  ldr      x10, [x8, #0xb0]
L0180  add      x10, x10, #8
L0181  ldur     x11, [x10, #-8]
L0182  cmp      x11, x1
L0183  b.eq     L0191
L0184  subs     x9, x9, #1
L0185  add      x10, x10, #0x10
L0186  b.ne     L0181
L0187  mov      w2, #6
L0188  mov      x0, x19
L0189  bl       ext_0013
L0190  b        L0195
L0191  ldr      w9, [x10]
L0192  add      w9, w9, #6
L0193  add      x8, x8, w9, sxtw #4
L0194  add      x0, x8, #0x138
L0195  ldp      x8, x1, [x0]
L0196  mov      x0, x19
L0197  blr      x8
L0198  ldp      x19, x30, [sp, #0x50]
L0199  ldp      x21, x20, [sp, #0x40]
L0200  ldp      x23, x22, [sp, #0x30]
L0201  ldp      x25, x24, [sp, #0x20]
L0202  ldp      x27, x26, [sp, #0x10]
L0203  ldr      x28, [sp], #0x60
L0204  ret
L0205  bl       ext_0014
L0206  bl       ext_0015

; 5641  C4Game.DrawCardDataMgr::UpdateChouKaBootyPool
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  adrp     x21, ext_0000
L0008  ldrb     w8, [x21, #0xade]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0050
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x8f0]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x8f8]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0x900]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0x8a8]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0x908]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0003
L0028  ldr      x0, [x0, #0xab0]
L0029  bl       ext_0002
L0030  adrp     x0, ext_0004
L0031  ldr      x0, [x0, #0x768]
L0032  bl       ext_0002
L0033  adrp     x0, ext_0005
L0034  ldr      x0, [x0, #0x5e0]
L0035  bl       ext_0002
L0036  adrp     x0, ext_0003
L0037  ldr      x0, [x0, #0xab8]
L0038  bl       ext_0002
L0039  adrp     x0, ext_0004
L0040  ldr      x0, [x0, #0x770]
L0041  bl       ext_0002
L0042  adrp     x0, ext_0001
L0043  ldr      x0, [x0, #0x910]
L0044  bl       ext_0002
L0045  adrp     x0, ext_0005
L0046  ldr      x0, [x0, #0xe28]
L0047  bl       ext_0002
L0048  mov      w8, #1
L0049  strb     w8, [x21, #0xade]
L0050  stp      xzr, xzr, [sp, #0x10]
L0051  str      xzr, [sp, #8]
L0052  cbz      x19, L0295
L0053  ldrb     w8, [x19, #0x10]
L0054  adrp     x23, ext_0001
L0055  adrp     x24, ext_0005
L0056  adrp     x25, ext_0001
L0057  adrp     x26, ext_0001
L0058  ldr      x23, [x23, #0x8f0]
L0059  ldr      x24, [x24, #0xe28]
L0060  ldr      x25, [x25, #0x910]
L0061  ldr      x26, [x26, #0x8f8]
L0062  cmp      w8, #1
L0063  b.ne     L0125
L0064  ldr      x0, [x20, #0x10]
L0065  cbz      x0, L0295
L0066  adrp     x8, ext_0001
L0067  ldr      x8, [x8, #0x900]
L0068  ldr      x1, [x8]
L0069  bl       ext_0006
L0070  ldr      w8, [x19, #0x14]
L0071  cmp      w8, #1
L0072  b.lt     L0219
L0073  mov      w22, #4
L0074  ldr      x9, [x19, #0x18]
L0075  cbz      x9, L0295
L0076  ldr      w10, [x9, #0x18]
L0077  sub      x27, x22, #4
L0078  cmp      w27, w10
L0079  b.hs     L0296
L0080  ldr      x9, [x9, x22, lsl #3]
L0081  cbz      x9, L0295
L0082  ldr      w9, [x9, #0x10]
L0083  cbz      w9, L0118
L0084  ldr      x0, [x23]
L0085  bl       ext_0007
L0086  mov      x1, xzr
L0087  mov      x21, x0
L0088  bl       ext_0008
L0089  str      x21, [sp, #0x18]
L0090  ldr      x8, [x19, #0x18]
L0091  cbz      x8, L0295
L0092  ldr      w9, [x8, #0x18]
L0093  cmp      w27, w9
L0094  b.hs     L0296
L0095  ldr      x0, [x24]
L0096  ldr      x21, [x8, x22, lsl #3]
L0097  ldr      w9, [x0, #0xe0]
L0098  cbnz     w9, L0100
L0099  bl       ext_0009
L0100  ldr      x2, [x25]
L0101  add      x1, sp, #0x18
L0102  mov      x0, x21
L0103  bl       ext_0010
L0104  ldr      x8, [x19, #0x18]
L0105  cbz      x8, L0295
L0106  ldr      w9, [x8, #0x18]
L0107  cmp      w27, w9
L0108  b.hs     L0296
L0109  ldr      x8, [x8, x22, lsl #3]
L0110  cbz      x8, L0295
L0111  ldr      x0, [x20, #0x10]
L0112  cbz      x0, L0295
L0113  ldr      x2, [sp, #0x18]
L0114  ldr      w1, [x8, #0x10]
L0115  ldr      x3, [x26]
L0116  bl       ext_0011
L0117  ldr      w8, [x19, #0x14]
L0118  cmp      w27, #0x1e
L0119  b.hi     L0219
L0120  sub      w9, w22, #3
L0121  cmp      w9, w8
L0122  add      x22, x22, #1
L0123  b.lt     L0074
L0124  b        L0219
L0125  ldr      w8, [x19, #0x14]
L0126  cmp      w8, #1
L0127  b.lt     L0219
L0128  adrp     x27, ext_0001
L0129  ldr      x27, [x27, #0x8a8]
L0130  mov      w29, #4
L0131  ldr      x8, [x19, #0x18]
L0132  cbz      x8, L0295
L0133  ldr      w9, [x8, #0x18]
L0134  sub      x28, x29, #4
L0135  cmp      w28, w9
L0136  b.hs     L0296
L0137  ldr      x8, [x8, x29, lsl #3]
L0138  cbz      x8, L0295
L0139  ldr      w1, [x8, #0x10]
L0140  cbz      w1, L0212
L0141  ldr      x0, [x20, #0x10]
L0142  cbz      x0, L0295
L0143  ldr      x2, [x27]
L0144  bl       ext_0012
L0145  ldr      x8, [x23]
L0146  mov      w22, w0
L0147  mov      x0, x8
L0148  bl       ext_0007
L0149  mov      x1, xzr
L0150  mov      x21, x0
L0151  bl       ext_0008
L0152  tbz      w22, #0, L0184
L0153  str      x21, [sp, #0x10]
L0154  ldr      x8, [x19, #0x18]
L0155  cbz      x8, L0295
L0156  ldr      w9, [x8, #0x18]
L0157  cmp      w28, w9
L0158  b.hs     L0296
L0159  ldr      x0, [x24]
L0160  ldr      x21, [x8, x29, lsl #3]
L0161  ldr      w9, [x0, #0xe0]
L0162  cbnz     w9, L0164
L0163  bl       ext_0009
L0164  ldr      x2, [x25]
L0165  add      x1, sp, #0x10
L0166  mov      x0, x21
L0167  bl       ext_0010
L0168  ldr      x8, [x19, #0x18]
L0169  cbz      x8, L0295
L0170  ldr      w9, [x8, #0x18]
L0171  cmp      w28, w9
L0172  b.hs     L0296
L0173  ldr      x8, [x8, x29, lsl #3]
L0174  cbz      x8, L0295
L0175  ldr      x0, [x20, #0x10]
L0176  cbz      x0, L0295
L0177  ldr      w1, [x8, #0x10]
L0178  adrp     x8, ext_0001
L0179  ldr      x2, [sp, #0x10]
L0180  ldr      x8, [x8, #0x908]
L0181  ldr      x3, [x8]
L0182  bl       ext_0013
L0183  b        L0212
L0184  str      x21, [sp, #8]
L0185  ldr      x8, [x19, #0x18]
L0186  cbz      x8, L0295
L0187  ldr      w9, [x8, #0x18]
L0188  cmp      w28, w9
L0189  b.hs     L0296
L0190  ldr      x0, [x24]
L0191  ldr      x21, [x8, x29, lsl #3]
L0192  ldr      w9, [x0, #0xe0]
L0193  cbnz     w9, L0195
L0194  bl       ext_0009
L0195  ldr      x2, [x25]
L0196  add      x1, sp, #8
L0197  mov      x0, x21
L0198  bl       ext_0010
L0199  ldr      x8, [x19, #0x18]
L0200  cbz      x8, L0295
L0201  ldr      w9, [x8, #0x18]
L0202  cmp      w28, w9
L0203  b.hs     L0296
L0204  ldr      x8, [x8, x29, lsl #3]
L0205  cbz      x8, L0295
L0206  ldr      x0, [x20, #0x10]
L0207  cbz      x0, L0295
L0208  ldr      x2, [sp, #8]
L0209  ldr      w1, [x8, #0x10]
L0210  ldr      x3, [x26]
L0211  bl       ext_0011
L0212  cmp      w28, #0x1e
L0213  b.hi     L0219
L0214  ldr      w8, [x19, #0x14]
L0215  sub      w9, w29, #3
L0216  add      x29, x29, #1
L0217  cmp      w9, w8
L0218  b.lt     L0131
L0219  adrp     x8, ext_0005
L0220  ldr      x8, [x8, #0x5e0]
L0221  adrp     x19, ext_0004
L0222  ldr      x0, [x8]
L0223  ldr      w8, [x0, #0xe0]
L0224  ldr      x19, [x19, #0x768]
L0225  cbnz     w8, L0227
L0226  bl       ext_0009
L0227  ldr      x0, [x19]
L0228  bl       ext_0014
L0229  cbz      x0, L0295
L0230  adrp     x10, ext_0004
L0231  ldr      x8, [x0]
L0232  ldr      x10, [x10, #0x770]
L0233  adrp     x20, ext_0003
L0234  mov      x19, x0
L0235  ldrh     w9, [x8, #0x12e]
L0236  ldr      x1, [x10]
L0237  ldr      x20, [x20, #0xab0]
L0238  cbz      x9, L0247
L0239  ldr      x10, [x8, #0xb0]
L0240  add      x10, x10, #8
L0241  ldur     x11, [x10, #-8]
L0242  cmp      x11, x1
L0243  b.eq     L0251
L0244  subs     x9, x9, #1
L0245  add      x10, x10, #0x10
L0246  b.ne     L0241
L0247  mov      w2, #6
L0248  mov      x0, x19
L0249  bl       ext_0015
L0250  b        L0255
L0251  ldr      w9, [x10]
L0252  add      w9, w9, #6
L0253  add      x8, x8, w9, sxtw #4
L0254  add      x0, x8, #0x138
L0255  ldp      x8, x1, [x0]
L0256  mov      x0, x19
L0257  blr      x8
L0258  ldr      x0, [x20]
L0259  bl       ext_0014
L0260  cbz      x0, L0295
L0261  adrp     x10, ext_0003
L0262  ldr      x8, [x0]
L0263  ldr      x10, [x10, #0xab8]
L0264  mov      x19, x0
L0265  ldrh     w9, [x8, #0x12e]
L0266  ldr      x1, [x10]
L0267  cbz      x9, L0276
L0268  ldr      x10, [x8, #0xb0]
L0269  add      x10, x10, #8
L0270  ldur     x11, [x10, #-8]
L0271  cmp      x11, x1
L0272  b.eq     L0280
L0273  subs     x9, x9, #1
L0274  add      x10, x10, #0x10
L0275  b.ne     L0270
L0276  mov      w2, #5
L0277  mov      x0, x19
L0278  bl       ext_0015
L0279  b        L0284
L0280  ldr      w9, [x10]
L0281  add      w9, w9, #5
L0282  add      x8, x8, w9, sxtw #4
L0283  add      x0, x8, #0x138
L0284  ldp      x8, x1, [x0]
L0285  mov      x0, x19
L0286  blr      x8
L0287  ldp      x29, x30, [sp, #0x70]
L0288  ldp      x20, x19, [sp, #0x60]
L0289  ldp      x22, x21, [sp, #0x50]
L0290  ldp      x24, x23, [sp, #0x40]
L0291  ldp      x26, x25, [sp, #0x30]
L0292  ldp      x28, x27, [sp, #0x20]
L0293  add      sp, sp, #0x80
L0294  ret
L0295  bl       ext_0016
L0296  bl       ext_0017

; 5643  C4Game.DrawCardDataMgr::UpdataChoukaCntBootyNotify
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_0000
L0007  ldrb     w8, [x21, #0xae0]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x918]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x920]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x928]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0x930]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0001
L0024  ldr      x0, [x0, #0x938]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0001
L0027  ldr      x0, [x0, #0x940]
L0028  bl       ext_0002
L0029  mov      w8, #1
L0030  strb     w8, [x21, #0xae0]
L0031  str      xzr, [sp, #8]
L0032  cbz      x19, L0158
L0033  ldr      w8, [x19, #0x10]
L0034  cmp      w8, #1
L0035  b.lt     L0151
L0036  ldr      x0, [x20, #0x18]
L0037  cbz      x0, L0158
L0038  adrp     x8, ext_0001
L0039  ldr      x8, [x8, #0x920]
L0040  ldr      x1, [x8]
L0041  bl       ext_0003
L0042  ldr      w8, [x19, #0x10]
L0043  cmp      w8, #1
L0044  b.lt     L0151
L0045  adrp     x22, ext_0001
L0046  adrp     x23, ext_0001
L0047  adrp     x24, ext_0001
L0048  adrp     x25, ext_0001
L0049  adrp     x26, ext_0001
L0050  ldr      x22, [x22, #0x928]
L0051  ldr      x23, [x23, #0x930]
L0052  ldr      x24, [x24, #0x940]
L0053  ldr      x25, [x25, #0x938]
L0054  ldr      x26, [x26, #0x918]
L0055  mov      w27, #4
L0056  str      xzr, [sp, #8]
L0057  ldr      x8, [x19, #0x18]
L0058  cbz      x8, L0158
L0059  ldr      w9, [x8, #0x18]
L0060  sub      x28, x27, #4
L0061  cmp      w28, w9
L0062  b.hs     L0159
L0063  ldr      x8, [x8, x27, lsl #3]
L0064  cbz      x8, L0158
L0065  ldr      x0, [x20, #0x18]
L0066  cbz      x0, L0158
L0067  ldr      w1, [x8, #0x10]
L0068  ldr      x3, [x22]
L0069  add      x2, sp, #8
L0070  bl       ext_0004
L0071  tbz      w0, #0, L0095
L0072  ldr      x8, [x19, #0x18]
L0073  cbz      x8, L0158
L0074  ldr      w9, [x8, #0x18]
L0075  cmp      w28, w9
L0076  b.hs     L0159
L0077  ldr      x0, [sp, #8]
L0078  cbz      x0, L0158
L0079  ldr      w10, [x0, #0x1c]
L0080  ldr      x1, [x8, x27, lsl #3]
L0081  ldr      x8, [x0, #0x10]
L0082  ldr      x9, [x23]
L0083  add      w10, w10, #1
L0084  str      w10, [x0, #0x1c]
L0085  cbz      x8, L0158
L0086  ldrsw    x10, [x0, #0x18]
L0087  ldr      w11, [x8, #0x18]
L0088  cmp      w10, w11
L0089  b.hs     L0122
L0090  add      w9, w10, #1
L0091  add      x8, x8, x10, lsl #3
L0092  str      w9, [x0, #0x18]
L0093  str      x1, [x8, #0x20]
L0094  b        L0146
L0095  ldr      x0, [x24]
L0096  bl       ext_0005
L0097  ldr      x1, [x25]
L0098  mov      x21, x0
L0099  bl       ext_0006
L0100  ldr      x8, [x19, #0x18]
L0101  cbz      x8, L0158
L0102  ldr      w9, [x8, #0x18]
L0103  cmp      w28, w9
L0104  b.hs     L0159
L0105  cbz      x21, L0158
L0106  ldr      w10, [x21, #0x1c]
L0107  ldr      x1, [x8, x27, lsl #3]
L0108  ldr      x8, [x21, #0x10]
L0109  ldr      x9, [x23]
L0110  add      w10, w10, #1
L0111  str      w10, [x21, #0x1c]
L0112  cbz      x8, L0158
L0113  ldrsw    x10, [x21, #0x18]
L0114  ldr      w11, [x8, #0x18]
L0115  cmp      w10, w11
L0116  b.hs     L0127
L0117  add      w9, w10, #1
L0118  add      x8, x8, x10, lsl #3
L0119  str      w9, [x21, #0x18]
L0120  str      x1, [x8, #0x20]
L0121  b        L0132
L0122  ldr      x8, [x9, #0x20]
L0123  ldr      x8, [x8, #0xc0]
L0124  ldr      x2, [x8, #0x70]
L0125  bl       ext_0007
L0126  b        L0146
L0127  ldr      x8, [x9, #0x20]
L0128  mov      x0, x21
L0129  ldr      x8, [x8, #0xc0]
L0130  ldr      x2, [x8, #0x70]
L0131  bl       ext_0007
L0132  str      x21, [sp, #8]
L0133  ldr      x8, [x19, #0x18]
L0134  cbz      x8, L0158
L0135  ldr      w9, [x8, #0x18]
L0136  cmp      w28, w9
L0137  b.hs     L0159
L0138  ldr      x8, [x8, x27, lsl #3]
L0139  cbz      x8, L0158
L0140  ldr      x0, [x20, #0x18]
L0141  cbz      x0, L0158
L0142  ldr      w1, [x8, #0x10]
L0143  ldr      x3, [x26]
L0144  mov      x2, x21
L0145  bl       ext_0008
L0146  ldr      w8, [x19, #0x10]
L0147  add      x27, x27, #1
L0148  sub      w9, w27, #4
L0149  cmp      w9, w8
L0150  b.lt     L0056
L0151  ldp      x19, x30, [sp, #0x50]
L0152  ldp      x21, x20, [sp, #0x40]
L0153  ldp      x23, x22, [sp, #0x30]
L0154  ldp      x25, x24, [sp, #0x20]
L0155  ldp      x27, x26, [sp, #0x10]
L0156  ldr      x28, [sp], #0x60
L0157  ret
L0158  bl       ext_0009
L0159  bl       ext_0010

; 5647  C4Game.DrawCardDataMgr::IsBootyPoolFree
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xae4]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x950]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x590]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0004
L0015  ldr      x0, [x0, #0xff0]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xae4]
L0019  str      xzr, [sp, #8]
L0020  ldr      x0, [x20, #0x10]
L0021  cbz      x0, L0061
L0022  adrp     x8, ext_0001
L0023  ldr      x8, [x8, #0x950]
L0024  add      x2, sp, #8
L0025  mov      w1, w19
L0026  ldr      x3, [x8]
L0027  bl       ext_0005
L0028  tbz      w0, #0, L0054
L0029  adrp     x8, ext_0003
L0030  ldr      x8, [x8, #0x590]
L0031  ldr      x0, [x8]
L0032  bl       ext_0006
L0033  cbz      x0, L0061
L0034  mov      w1, w19
L0035  bl       DrawCardConfigMgr::GetBootyPoolConfig@M5624
L0036  cbz      x0, L0054
L0037  ldr      w19, [x0, #0xb0]
L0038  cbz      w19, L0054
L0039  ldr      x8, [sp, #8]
L0040  cbz      x8, L0061
L0041  adrp     x21, ext_0004
L0042  ldr      x21, [x21, #0xff0]
L0043  ldr      w20, [x8, #0x14]
L0044  ldr      x0, [x21]
L0045  ldr      w9, [x0, #0xe0]
L0046  cbnz     w9, L0049
L0047  bl       ext_0007
L0048  ldr      x0, [x21]
L0049  ldr      x8, [x0, #0xb8]
L0050  add      w9, w20, w19
L0051  ldr      x8, [x8, #8]
L0052  cmp      x8, x9
L0053  b.ge     L0059
L0054  mov      w0, wzr
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  add      sp, sp, #0x30
L0058  ret
L0059  mov      w0, #1
L0060  b        L0055
L0061  bl       ext_0008

; 5648  C4Game.DrawCardDataMgr::GetBootyPoolData
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xae5]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x950]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xae5]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x10]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0x950]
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

; 5650  C4Game.DrawCardDataMgr::GetCurOpenBootyPoolConfigList
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x23, ext_0000
L0007  adrp     x24, ext_0001
L0008  adrp     x21, ext_0001
L0009  ldrb     w8, [x23, #0xae7]
L0010  ldr      x24, [x24, #0x730]
L0011  ldr      x21, [x21, #0x738]
L0012  mov      w19, w2
L0013  mov      w20, w1
L0014  mov      x22, x0
L0015  tbnz     w8, #0, L0054
L0016  adrp     x0, ext_0002
L0017  ldr      x0, [x0, #0x948]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0x440]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0005
L0023  ldr      x0, [x0, #0x558]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0002
L0026  ldr      x0, [x0, #0x898]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0006
L0029  ldr      x0, [x0, #0x540]
L0030  bl       ext_0003
L0031  adrp     x0, ext_0005
L0032  ldr      x0, [x0, #0x588]
L0033  bl       ext_0003
L0034  adrp     x0, ext_0001
L0035  ldr      x0, [x0, #0x738]
L0036  bl       ext_0003
L0037  adrp     x0, ext_0007
L0038  ldr      x0, [x0, #0xa80]
L0039  bl       ext_0003
L0040  adrp     x0, ext_0007
L0041  ldr      x0, [x0, #0xa88]
L0042  bl       ext_0003
L0043  adrp     x0, ext_0005
L0044  ldr      x0, [x0, #0x580]
L0045  bl       ext_0003
L0046  adrp     x0, ext_0001
L0047  ldr      x0, [x0, #0x730]
L0048  bl       ext_0003
L0049  adrp     x0, ext_0001
L0050  ldr      x0, [x0, #0x590]
L0051  bl       ext_0003
L0052  mov      w8, #1
L0053  strb     w8, [x23, #0xae7]
L0054  ldr      x0, [x24]
L0055  bl       ext_0008
L0056  ldr      x1, [x21]
L0057  mov      x21, x0
L0058  bl       ext_0009
L0059  ldr      x0, [x22, #0x10]
L0060  cbz      x0, L0177
L0061  adrp     x8, ext_0002
L0062  ldr      x8, [x8, #0x948]
L0063  adrp     x22, ext_0004
L0064  adrp     x23, ext_0005
L0065  adrp     x24, ext_0005
L0066  ldr      x1, [x8]
L0067  ldr      x22, [x22, #0x440]
L0068  ldr      x23, [x23, #0x580]
L0069  ldr      x24, [x24, #0x588]
L0070  bl       ext_0010
L0071  ldr      x1, [x22]
L0072  bl       ext_0011
L0073  ldr      x8, [x23]
L0074  mov      x22, x0
L0075  mov      x0, x8
L0076  bl       ext_0008
L0077  ldr      x1, [x24]
L0078  mov      x23, x0
L0079  bl       ext_0012
L0080  cbz      x22, L0177
L0081  ldr      w8, [x22, #0x18]
L0082  cmp      w8, #1
L0083  b.lt     L0169
L0084  adrp     x26, ext_0001
L0085  adrp     x27, ext_0007
L0086  adrp     x28, ext_0006
L0087  adrp     x29, ext_0005
L0088  ldr      x26, [x26, #0x590]
L0089  ldr      x27, [x27, #0xa88]
L0090  ldr      x28, [x28, #0x540]
L0091  ldr      x29, [x29, #0x558]
L0092  mov      w24, wzr
L0093  ldr      x0, [x26]
L0094  bl       ext_0013
L0095  ldr      x2, [x27]
L0096  mov      x25, x0
L0097  mov      x0, x22
L0098  mov      w1, w24
L0099  bl       ext_0014
L0100  cbz      x25, L0177
L0101  mov      w1, w0
L0102  mov      x0, x25
L0103  bl       DrawCardConfigMgr::GetBootyPoolConfig@M5624
L0104  cbz      x0, L0165
L0105  ldr      w8, [x0, #0xe4]
L0106  mov      x25, x0
L0107  cmp      w8, w19
L0108  b.ne     L0165
L0109  ldr      w1, [x25, #0x1c]
L0110  cmp      w1, #1
L0111  b.lt     L0165
L0112  cbz      x23, L0177
L0113  ldr      x2, [x28]
L0114  mov      x0, x23
L0115  bl       ext_0015
L0116  tbnz     w0, #0, L0165
L0117  ldrb     w8, [x25, #0x24]
L0118  cmp      w8, w20, uxtb
L0119  b.ne     L0165
L0120  cbz      x21, L0177
L0121  adrp     x9, ext_0002
L0122  ldr      w10, [x21, #0x1c]
L0123  ldr      x8, [x21, #0x10]
L0124  ldr      x9, [x9, #0x898]
L0125  add      w10, w10, #1
L0126  ldr      x9, [x9]
L0127  str      w10, [x21, #0x1c]
L0128  cbz      x8, L0177
L0129  ldrsw    x10, [x21, #0x18]
L0130  ldr      w11, [x8, #0x18]
L0131  cmp      w10, w11
L0132  b.hs     L0138
L0133  add      w9, w10, #1
L0134  add      x8, x8, x10, lsl #3
L0135  str      w9, [x21, #0x18]
L0136  str      x25, [x8, #0x20]
L0137  b        L0144
L0138  ldr      x8, [x9, #0x20]
L0139  mov      x0, x21
L0140  mov      x1, x25
L0141  ldr      x8, [x8, #0xc0]
L0142  ldr      x2, [x8, #0x70]
L0143  bl       ext_0016
L0144  ldr      w10, [x23, #0x1c]
L0145  ldr      w1, [x25, #0x1c]
L0146  ldr      x8, [x23, #0x10]
L0147  ldr      x9, [x29]
L0148  add      w10, w10, #1
L0149  str      w10, [x23, #0x1c]
L0150  cbz      x8, L0177
L0151  ldrsw    x10, [x23, #0x18]
L0152  ldr      w11, [x8, #0x18]
L0153  cmp      w10, w11
L0154  b.hs     L0160
L0155  add      w9, w10, #1
L0156  add      x8, x8, x10, lsl #2
L0157  str      w9, [x23, #0x18]
L0158  str      w1, [x8, #0x20]
L0159  b        L0165
L0160  ldr      x8, [x9, #0x20]
L0161  mov      x0, x23
L0162  ldr      x8, [x8, #0xc0]
L0163  ldr      x2, [x8, #0x70]
L0164  bl       ext_0017
L0165  ldr      w8, [x22, #0x18]
L0166  add      w24, w24, #1
L0167  cmp      w24, w8
L0168  b.lt     L0093
L0169  mov      x0, x21
L0170  ldp      x29, x30, [sp, #0x50]
L0171  ldp      x20, x19, [sp, #0x40]
L0172  ldp      x22, x21, [sp, #0x30]
L0173  ldp      x24, x23, [sp, #0x20]
L0174  ldp      x26, x25, [sp, #0x10]
L0175  ldp      x28, x27, [sp], #0x60
L0176  ret
L0177  bl       ext_0018
