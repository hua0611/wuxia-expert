; 42635  C4Game.WeeklyMissionUIBoxTip::SetValue
L0000  str      d8, [sp, #-0x70]!
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x22, ext_0000
L0008  ldrb     w8, [x22, #0xe77]
L0009  mov      w19, w2
L0010  mov      x21, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0045
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x528]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0003
L0017  ldr      x0, [x0, #0xc80]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0xe40]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0005
L0023  ldr      x0, [x0, #0x170]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0005
L0026  ldr      x0, [x0, #0x178]
L0027  bl       ext_0002
L0028  adrp     x0, ext_0004
L0029  ldr      x0, [x0, #0xe48]
L0030  bl       ext_0002
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0xd0]
L0033  bl       ext_0002
L0034  adrp     x0, ext_0005
L0035  ldr      x0, [x0, #0x160]
L0036  bl       ext_0002
L0037  adrp     x0, ext_0004
L0038  ldr      x0, [x0, #0xd38]
L0039  bl       ext_0002
L0040  adrp     x0, ext_0004
L0041  ldr      x0, [x0, #0xe50]
L0042  bl       ext_0002
L0043  mov      w8, #1
L0044  strb     w8, [x22, #0xe77]
L0045  cbz      x21, L0098
L0046  adrp     x8, ext_0005
L0047  ldr      x8, [x8, #0x160]
L0048  ldr      x0, [x8]
L0049  bl       ext_0006
L0050  cbz      x0, L0097
L0051  ldr      w1, [x21, #0x18]
L0052  mov      x2, xzr
L0053  bl       BootyConfigMgr::GetBootyConfigByBootyID@M4755
L0054  cbz      x0, L0098
L0055  adrp     x8, ext_0004
L0056  ldr      x8, [x8, #0xe50]
L0057  ldr      x1, [x20, #0xd0]
L0058  ldr      w2, [x0, #0x18]
L0059  ldp      x3, x4, [x20, #0xb8]
L0060  ldr      x5, [x8]
L0061  mov      x21, x0
L0062  mov      x0, x20
L0063  bl       ext_0007
L0064  ldr      x0, [x20, #0xd0]
L0065  cbz      x0, L0097
L0066  adrp     x28, ext_0004
L0067  adrp     x29, ext_0005
L0068  adrp     x24, ext_0001
L0069  adrp     x27, ext_0003
L0070  adrp     x26, ext_0001
L0071  adrp     x25, ext_0004
L0072  ldr      x28, [x28, #0xe48]
L0073  ldr      x29, [x29, #0x178]
L0074  ldr      x24, [x24, #0x528]
L0075  ldr      x27, [x27, #0xc80]
L0076  ldr      x26, [x26, #0xd0]
L0077  ldr      x25, [x25, #0xd38]
L0078  mov      w22, wzr
L0079  ldr      w8, [x0, #0x18]
L0080  cmp      w22, w8
L0081  b.ge     L0106
L0082  ldr      x2, [x28]
L0083  mov      w1, w22
L0084  bl       ext_0008
L0085  ldr      x2, [x29]
L0086  mov      x23, x0
L0087  mov      x0, x21
L0088  mov      w1, w22
L0089  bl       ext_0008
L0090  cbz      x23, L0097
L0091  mov      x1, x0
L0092  mov      x0, x23
L0093  bl       WeeklyMissionBoxTipItem::SetValue@M42639
L0094  ldr      x0, [x20, #0xd0]
L0095  add      w22, w22, #1
L0096  cbnz     x0, L0079
L0097  bl       ext_0009
L0098  ldp      x29, x30, [sp, #0x60]
L0099  ldp      x20, x19, [sp, #0x50]
L0100  ldp      x22, x21, [sp, #0x40]
L0101  ldp      x24, x23, [sp, #0x30]
L0102  ldp      x26, x25, [sp, #0x20]
L0103  ldp      x28, x27, [sp, #0x10]
L0104  ldr      d8, [sp], #0x70
L0105  ret
L0106  ldr      x0, [x20, #0xb8]
L0107  cbz      x0, L0097
L0108  ldr      x1, [x24]
L0109  bl       ext_0010
L0110  ldr      x8, [x27]
L0111  mov      x21, x0
L0112  ldr      w9, [x8, #0xe0]
L0113  cbnz     w9, L0116
L0114  mov      x0, x8
L0115  bl       ext_0011
L0116  mov      x0, x21
L0117  mov      x1, xzr
L0118  bl       ext_0012
L0119  ldr      x0, [x26]
L0120  mov      w1, #5
L0121  bl       ext_0013
L0122  ldr      x1, [x25]
L0123  mov      x2, xzr
L0124  mov      x21, x0
L0125  bl       ext_0014
L0126  cbz      x21, L0097
L0127  ldr      w8, [x21, #0x18]
L0128  cmp      w8, w19
L0129  b.ls     L0176
L0130  ldr      x0, [x20, #0xb0]
L0131  cbz      x0, L0097
L0132  add      x8, x21, w19, sxtw #2
L0133  ldr      x1, [x24]
L0134  ldr      s8, [x8, #0x20]
L0135  bl       ext_0010
L0136  cbz      x0, L0097
L0137  mov      x1, xzr
L0138  mov      x21, x0
L0139  bl       ext_0015
L0140  mov      x0, x21
L0141  mov      v0.16b, v8.16b
L0142  mov      x1, xzr
L0143  bl       ext_0016
L0144  ldr      x0, [x20, #0xb8]
L0145  cbz      x0, L0097
L0146  ldr      x1, [x24]
L0147  bl       ext_0010
L0148  cbz      x0, L0097
L0149  mov      x20, x0
L0150  cmp      w19, #4
L0151  b.ge     L0156
L0152  mov      x1, xzr
L0153  bl       ext_0015
L0154  fmov     s0, wzr
L0155  b        L0166
L0156  mov      x1, xzr
L0157  bl       ext_0017
L0158  mov      x0, x20
L0159  mov      x1, xzr
L0160  mov      v8.16b, v0.16b
L0161  bl       ext_0015
L0162  fmov     s0, #-0.50000000
L0163  fmul     s0, s8, s0
L0164  fmov     s2, #20.00000000
L0165  fadd     s0, s0, s2
L0166  mov      x0, x20
L0167  ldp      x29, x30, [sp, #0x60]
L0168  ldp      x20, x19, [sp, #0x50]
L0169  ldp      x22, x21, [sp, #0x40]
L0170  ldp      x24, x23, [sp, #0x30]
L0171  ldp      x26, x25, [sp, #0x20]
L0172  ldp      x28, x27, [sp, #0x10]
L0173  mov      x1, xzr
L0174  ldr      d8, [sp], #0x70
L0175  b        ext_0016
L0176  bl       ext_0018
