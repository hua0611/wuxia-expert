; 42596  C4Game.DailyMissionUIBoxTip::SetValue
L0000  str      d8, [sp, #-0x70]!
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x22, ext_0000
L0008  ldrb     w8, [x22, #0xe59]
L0009  mov      w19, w2
L0010  mov      x21, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0039
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x528]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0003
L0017  ldr      x0, [x0, #0xc80]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0x690]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0004
L0023  ldr      x0, [x0, #0x698]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0003
L0026  ldr      x0, [x0, #0xe28]
L0027  bl       ext_0002
L0028  adrp     x0, ext_0001
L0029  ldr      x0, [x0, #0xd0]
L0030  bl       ext_0002
L0031  adrp     x0, ext_0005
L0032  ldr      x0, [x0, #0xd38]
L0033  bl       ext_0002
L0034  adrp     x0, ext_0004
L0035  ldr      x0, [x0, #0x6a8]
L0036  bl       ext_0002
L0037  mov      w8, #1
L0038  strb     w8, [x22, #0xe59]
L0039  cbz      x21, L0090
L0040  ldr      x21, [x21, #0x20]
L0041  cbz      x21, L0090
L0042  adrp     x8, ext_0004
L0043  ldr      x8, [x8, #0x6a8]
L0044  ldr      x1, [x20, #0xd0]
L0045  ldr      w2, [x21, #0x10]
L0046  ldp      x3, x4, [x20, #0xb8]
L0047  ldr      x5, [x8]
L0048  mov      x0, x20
L0049  bl       ext_0006
L0050  ldr      x0, [x20, #0xd0]
L0051  cbz      x0, L0089
L0052  adrp     x28, ext_0004
L0053  adrp     x29, ext_0003
L0054  adrp     x24, ext_0001
L0055  adrp     x27, ext_0003
L0056  adrp     x26, ext_0001
L0057  adrp     x25, ext_0005
L0058  ldr      x28, [x28, #0x698]
L0059  ldr      x29, [x29, #0xe28]
L0060  ldr      x24, [x24, #0x528]
L0061  ldr      x27, [x27, #0xc80]
L0062  ldr      x26, [x26, #0xd0]
L0063  ldr      x25, [x25, #0xd38]
L0064  mov      w22, wzr
L0065  ldr      w8, [x0, #0x18]
L0066  cmp      w22, w8
L0067  b.ge     L0098
L0068  ldr      x2, [x28]
L0069  mov      w1, w22
L0070  bl       ext_0007
L0071  ldr      x8, [x29]
L0072  mov      x23, x0
L0073  ldr      w9, [x8, #0xe0]
L0074  cbnz     w9, L0077
L0075  mov      x0, x8
L0076  bl       ext_0008
L0077  mov      w2, #1
L0078  mov      x0, x21
L0079  mov      w1, w22
L0080  mov      x3, xzr
L0081  bl       ProtoUtil::GetAwardItemByIdx@M19375
L0082  cbz      x23, L0089
L0083  mov      x1, x0
L0084  mov      x0, x23
L0085  bl       DailyMissionBoxTipItem::SetValue@M42600
L0086  ldr      x0, [x20, #0xd0]
L0087  add      w22, w22, #1
L0088  cbnz     x0, L0065
L0089  bl       ext_0009
L0090  ldp      x29, x30, [sp, #0x60]
L0091  ldp      x20, x19, [sp, #0x50]
L0092  ldp      x22, x21, [sp, #0x40]
L0093  ldp      x24, x23, [sp, #0x30]
L0094  ldp      x26, x25, [sp, #0x20]
L0095  ldp      x28, x27, [sp, #0x10]
L0096  ldr      d8, [sp], #0x70
L0097  ret
L0098  ldr      x0, [x20, #0xb8]
L0099  cbz      x0, L0089
L0100  ldr      x1, [x24]
L0101  bl       ext_0010
L0102  ldr      x8, [x27]
L0103  mov      x21, x0
L0104  ldr      w9, [x8, #0xe0]
L0105  cbnz     w9, L0108
L0106  mov      x0, x8
L0107  bl       ext_0008
L0108  mov      x0, x21
L0109  mov      x1, xzr
L0110  bl       ext_0011
L0111  ldr      x0, [x26]
L0112  mov      w1, #5
L0113  bl       ext_0012
L0114  ldr      x1, [x25]
L0115  mov      x2, xzr
L0116  mov      x21, x0
L0117  bl       ext_0013
L0118  cbz      x21, L0089
L0119  ldr      w8, [x21, #0x18]
L0120  cmp      w8, w19
L0121  b.ls     L0168
L0122  ldr      x0, [x20, #0xb0]
L0123  cbz      x0, L0089
L0124  add      x8, x21, w19, sxtw #2
L0125  ldr      x1, [x24]
L0126  ldr      s8, [x8, #0x20]
L0127  bl       ext_0010
L0128  cbz      x0, L0089
L0129  mov      x1, xzr
L0130  mov      x21, x0
L0131  bl       ext_0014
L0132  mov      x0, x21
L0133  mov      v0.16b, v8.16b
L0134  mov      x1, xzr
L0135  bl       ext_0015
L0136  ldr      x0, [x20, #0xb8]
L0137  cbz      x0, L0089
L0138  ldr      x1, [x24]
L0139  bl       ext_0010
L0140  cbz      x0, L0089
L0141  mov      x20, x0
L0142  cmp      w19, #4
L0143  b.ge     L0148
L0144  mov      x1, xzr
L0145  bl       ext_0014
L0146  fmov     s0, wzr
L0147  b        L0158
L0148  mov      x1, xzr
L0149  bl       ext_0016
L0150  mov      x0, x20
L0151  mov      x1, xzr
L0152  mov      v8.16b, v0.16b
L0153  bl       ext_0014
L0154  fmov     s0, #-0.50000000
L0155  fmul     s0, s8, s0
L0156  fmov     s2, #20.00000000
L0157  fadd     s0, s0, s2
L0158  mov      x0, x20
L0159  ldp      x29, x30, [sp, #0x60]
L0160  ldp      x20, x19, [sp, #0x50]
L0161  ldp      x22, x21, [sp, #0x40]
L0162  ldp      x24, x23, [sp, #0x30]
L0163  ldp      x26, x25, [sp, #0x20]
L0164  ldp      x28, x27, [sp, #0x10]
L0165  mov      x1, xzr
L0166  ldr      d8, [sp], #0x70
L0167  b        ext_0015
L0168  bl       ext_0017
