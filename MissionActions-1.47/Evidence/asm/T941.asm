; 9172  C4Game.RetrivePageDataMgr::UpdataRetriveData
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x23, ext_0000
L0008  adrp     x21, ext_0001
L0009  adrp     x22, ext_0002
L0010  ldrb     w8, [x23, #0xc78]
L0011  ldr      x21, [x21, #0x2c0]
L0012  ldr      x22, [x22, #0xe28]
L0013  mov      x20, x1
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0048
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0x2c0]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0x2c8]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0002
L0023  ldr      x0, [x0, #0x5e0]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0x2d0]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0001
L0029  ldr      x0, [x0, #0x2d8]
L0030  bl       ext_0003
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0x2e0]
L0033  bl       ext_0003
L0034  adrp     x0, ext_0001
L0035  ldr      x0, [x0, #0x2e8]
L0036  bl       ext_0003
L0037  adrp     x0, ext_0002
L0038  ldr      x0, [x0, #0xe28]
L0039  bl       ext_0003
L0040  adrp     x0, ext_0001
L0041  ldr      x0, [x0, #0x2f0]
L0042  bl       ext_0003
L0043  adrp     x0, ext_0001
L0044  ldr      x0, [x0, #0x2f8]
L0045  bl       ext_0003
L0046  mov      w8, #1
L0047  strb     w8, [x23, #0xc78]
L0048  ldr      x0, [x21]
L0049  adrp     x23, ext_0001
L0050  ldr      x23, [x23, #0x2e8]
L0051  bl       ext_0004
L0052  mov      x1, xzr
L0053  mov      x21, x0
L0054  bl       ext_0005
L0055  ldr      x0, [x22]
L0056  str      x21, [sp, #8]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0060
L0059  bl       ext_0006
L0060  ldr      x2, [x23]
L0061  add      x1, sp, #8
L0062  mov      x0, x20
L0063  bl       ext_0007
L0064  ldr      x8, [x19, #0x10]
L0065  cbz      x8, L0181
L0066  ldp      w2, w9, [x8, #0x18]
L0067  add      w9, w9, #1
L0068  cmp      w2, #1
L0069  stp      wzr, w9, [x8, #0x18]
L0070  b.lt     L0075
L0071  ldr      x0, [x8, #0x10]
L0072  mov      w1, wzr
L0073  mov      x3, xzr
L0074  bl       ext_0008
L0075  ldr      x8, [sp, #8]
L0076  cbz      x8, L0189
L0077  adrp     x25, ext_0001
L0078  adrp     x26, ext_0001
L0079  adrp     x28, ext_0001
L0080  adrp     x27, ext_0002
L0081  adrp     x24, ext_0001
L0082  ldr      x25, [x25, #0x2f8]
L0083  ldr      x26, [x26, #0x2f0]
L0084  ldr      x28, [x28, #0x2d8]
L0085  ldr      x27, [x27, #0x5e0]
L0086  ldr      x24, [x24, #0x2c8]
L0087  mov      w22, wzr
L0088  ldr      w9, [x8, #0x10]
L0089  sxtw     x29, w22
L0090  cmp      x29, x9
L0091  b.ge     L0149
L0092  ldr      x8, [x8, #0x18]
L0093  cbz      x8, L0189
L0094  ldr      w9, [x8, #0x18]
L0095  cmp      w29, w9
L0096  b.hs     L0190
L0097  add      x8, x8, x29, lsl #3
L0098  ldr      x0, [x25]
L0099  ldr      x20, [x19, #0x10]
L0100  ldr      x23, [x8, #0x20]
L0101  bl       ext_0009
L0102  ldr      x8, [sp, #8]
L0103  cbz      x8, L0189
L0104  ldr      x8, [x8, #0x18]
L0105  cbz      x8, L0189
L0106  ldr      w9, [x8, #0x18]
L0107  cmp      w29, w9
L0108  b.hs     L0190
L0109  add      x8, x8, x29, lsl #3
L0110  ldr      x8, [x8, #0x20]
L0111  cbz      x8, L0189
L0112  cbz      x0, L0189
L0113  ldr      w1, [x8, #0x10]
L0114  bl       RetriveConfigMgr::GetNarrativeCfgByID@M9164
L0115  ldr      x8, [x26]
L0116  mov      x22, x0
L0117  mov      x0, x8
L0118  bl       ext_0004
L0119  mov      x1, xzr
L0120  mov      x21, x0
L0121  bl       ext_0010
L0122  stp      x23, x22, [x21, #0x10]
L0123  cbz      x20, L0189
L0124  ldr      w10, [x20, #0x1c]
L0125  ldr      x8, [x20, #0x10]
L0126  ldr      x9, [x28]
L0127  add      w10, w10, #1
L0128  str      w10, [x20, #0x1c]
L0129  cbz      x8, L0189
L0130  ldrsw    x10, [x20, #0x18]
L0131  ldr      w11, [x8, #0x18]
L0132  add      w22, w29, #1
L0133  cmp      w10, w11
L0134  b.hs     L0140
L0135  add      w9, w10, #1
L0136  add      x8, x8, x10, lsl #3
L0137  str      w9, [x20, #0x18]
L0138  str      x21, [x8, #0x20]
L0139  b        L0146
L0140  ldr      x8, [x9, #0x20]
L0141  mov      x0, x20
L0142  mov      x1, x21
L0143  ldr      x8, [x8, #0xc0]
L0144  ldr      x2, [x8, #0x70]
L0145  bl       ext_0011
L0146  ldr      x8, [sp, #8]
L0147  cbnz     x8, L0088
L0148  b        L0189
L0149  ldr      x0, [x27]
L0150  ldr      w8, [x0, #0xe0]
L0151  cbnz     w8, L0153
L0152  bl       ext_0006
L0153  ldr      x0, [x24]
L0154  bl       ext_0012
L0155  cbz      x0, L0189
L0156  ldr      x8, [x0]
L0157  adrp     x10, ext_0001
L0158  mov      x19, x0
L0159  ldrh     w9, [x8, #0x12e]
L0160  ldr      x10, [x10, #0x2d0]
L0161  ldr      x1, [x10]
L0162  cbz      x9, L0171
L0163  ldr      x10, [x8, #0xb0]
L0164  add      x10, x10, #8
L0165  ldur     x11, [x10, #-8]
L0166  cmp      x11, x1
L0167  b.eq     L0175
L0168  subs     x9, x9, #1
L0169  add      x10, x10, #0x10
L0170  b.ne     L0165
L0171  mov      x0, x19
L0172  mov      w2, wzr
L0173  bl       ext_0013
L0174  b        L0178
L0175  ldrsw    x9, [x10]
L0176  add      x8, x8, x9, lsl #4
L0177  add      x0, x8, #0x138
L0178  ldp      x8, x1, [x0]
L0179  mov      x0, x19
L0180  blr      x8
L0181  ldp      x29, x30, [sp, #0x60]
L0182  ldp      x20, x19, [sp, #0x50]
L0183  ldp      x22, x21, [sp, #0x40]
L0184  ldp      x24, x23, [sp, #0x30]
L0185  ldp      x26, x25, [sp, #0x20]
L0186  ldp      x28, x27, [sp, #0x10]
L0187  add      sp, sp, #0x70
L0188  ret
L0189  bl       ext_0014
L0190  bl       ext_0015
