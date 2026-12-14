; 47995  C4Game.NoviceSevenDaySignInUI::OnCreate
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x20, ext_0001
L0005  ldrb     w8, [x21, #0xea0]
L0006  ldr      x20, [x20, #0xde8]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0035
L0009  adrp     x0, ext_0002
L0010  ldr      x0, [x0, #0x318]
L0011  bl       ext_0003
L0012  adrp     x0, ext_0004
L0013  ldr      x0, [x0, #0x760]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0005
L0016  ldr      x0, [x0, #0xf90]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0006
L0019  ldr      x0, [x0, #0x570]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0xde8]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0007
L0025  ldr      x0, [x0, #0xfc8]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0008
L0028  ldr      x0, [x0, #0x4f8]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0005
L0031  ldr      x0, [x0, #0xc70]
L0032  bl       ext_0003
L0033  mov      w8, #1
L0034  strb     w8, [x21, #0xea0]
L0035  ldr      x0, [x20]
L0036  ldp      x21, x22, [x19, #0xe0]
L0037  bl       ext_0009
L0038  mov      x1, x22
L0039  mov      x2, x21
L0040  mov      x3, x19
L0041  mov      x4, xzr
L0042  mov      x20, x0
L0043  bl       SwitchPageMgr::.ctor@M48282
L0044  str      x20, [x19, #0xf8]
L0045  cbz      x20, L0195
L0046  adrp     x8, ext_0005
L0047  adrp     x9, ext_0006
L0048  ldr      x8, [x8, #0xc70]
L0049  ldr      x9, [x9, #0x570]
L0050  mov      w1, #5
L0051  mov      x0, x20
L0052  ldr      x2, [x8]
L0053  ldr      x4, [x9]
L0054  mov      x3, xzr
L0055  bl       ext_0010
L0056  ldr      x0, [x19, #0xf8]
L0057  cbz      x0, L0195
L0058  ldr      x8, [x0]
L0059  adrp     x20, ext_0004
L0060  mov      w1, #5
L0061  ldp      x9, x2, [x8, #0x178]
L0062  ldr      x20, [x20, #0x760]
L0063  blr      x9
L0064  ldr      x0, [x20]
L0065  bl       ext_0011
L0066  cbz      x0, L0195
L0067  adrp     x23, ext_0008
L0068  adrp     x22, ext_0007
L0069  adrp     x21, ext_0005
L0070  ldr      x23, [x23, #0x4f8]
L0071  ldr      x22, [x22, #0xfc8]
L0072  ldr      x21, [x21, #0xf90]
L0073  mov      x1, xzr
L0074  bl       LocalizationManager::IsThaAndVn@M19521
L0075  tbz      w0, #0, L0097
L0076  ldr      x1, [x23]
L0077  ldr      x2, [x22]
L0078  mov      x0, x19
L0079  bl       ext_0012
L0080  ldr      x8, [x21]
L0081  mov      x20, x0
L0082  ldr      w9, [x8, #0xe0]
L0083  cbnz     w9, L0086
L0084  mov      x0, x8
L0085  bl       ext_0013
L0086  mov      x0, x20
L0087  mov      x1, xzr
L0088  mov      x2, xzr
L0089  bl       ext_0014
L0090  tbz      w0, #0, L0097
L0091  cbz      x20, L0195
L0092  ldr      x8, [x20]
L0093  mov      x0, x20
L0094  ldr      x9, [x8, #0x408]
L0095  ldr      x1, [x8, #0x410]
L0096  blr      x9
L0097  adrp     x8, ext_0002
L0098  ldr      x8, [x8, #0x318]
L0099  ldr      x8, [x8]
L0100  ldr      x8, [x8, #0xb8]
L0101  ldr      w8, [x8, #0x2c]
L0102  cmp      w8, #6
L0103  b.eq     L0146
L0104  cmp      w8, #5
L0105  b.ne     L0191
L0106  ldr      x1, [x23]
L0107  ldr      x2, [x22]
L0108  mov      x0, x19
L0109  bl       ext_0012
L0110  ldr      x8, [x21]
L0111  mov      x19, x0
L0112  ldr      w9, [x8, #0xe0]
L0113  cbnz     w9, L0116
L0114  mov      x0, x8
L0115  bl       ext_0013
L0116  mov      x0, x19
L0117  mov      x1, xzr
L0118  mov      x2, xzr
L0119  bl       ext_0014
L0120  tbz      w0, #0, L0191
L0121  cbz      x19, L0195
L0122  mov      x0, x19
L0123  mov      x1, xzr
L0124  bl       ext_0015
L0125  mov      x20, x0
L0126  mov      x0, x19
L0127  mov      x1, xzr
L0128  bl       ext_0015
L0129  cbz      x0, L0195
L0130  mov      x1, xzr
L0131  bl       ext_0016
L0132  cbz      x20, L0195
L0133  mov      w8, #0x429d0000
L0134  fmov     s0, w8
L0135  mov      x0, x20
L0136  mov      x1, xzr
L0137  bl       ext_0017
L0138  ldr      x8, [x19]
L0139  mov      x0, x19
L0140  ldp      x19, x30, [sp, #0x20]
L0141  ldp      x21, x20, [sp, #0x10]
L0142  ldr      x2, [x8, #0x408]
L0143  ldr      x1, [x8, #0x410]
L0144  ldp      x23, x22, [sp], #0x30
L0145  br       x2
L0146  ldr      x1, [x23]
L0147  ldr      x2, [x22]
L0148  mov      x0, x19
L0149  bl       ext_0012
L0150  ldr      x8, [x21]
L0151  mov      x19, x0
L0152  ldr      w9, [x8, #0xe0]
L0153  cbnz     w9, L0156
L0154  mov      x0, x8
L0155  bl       ext_0013
L0156  mov      x0, x19
L0157  mov      x1, xzr
L0158  mov      x2, xzr
L0159  bl       ext_0014
L0160  tbz      w0, #0, L0191
L0161  cbz      x19, L0195
L0162  mov      x0, x19
L0163  mov      x1, xzr
L0164  bl       ext_0015
L0165  mov      x20, x0
L0166  mov      x0, x19
L0167  mov      x1, xzr
L0168  bl       ext_0015
L0169  cbz      x0, L0195
L0170  mov      x1, xzr
L0171  bl       ext_0016
L0172  cbz      x20, L0195
L0173  mov      w8, #0x42b60000
L0174  fmov     s0, w8
L0175  mov      x0, x20
L0176  mov      x1, xzr
L0177  bl       ext_0017
L0178  mov      x0, x19
L0179  mov      x1, xzr
L0180  bl       ext_0015
L0181  cbz      x0, L0195
L0182  ldp      x19, x30, [sp, #0x20]
L0183  ldp      x21, x20, [sp, #0x10]
L0184  mov      w8, #0x43a20000
L0185  mov      w9, #0x42be0000
L0186  fmov     s0, w8
L0187  fmov     s1, w9
L0188  mov      x1, xzr
L0189  ldp      x23, x22, [sp], #0x30
L0190  b        ext_0018
L0191  ldp      x19, x30, [sp, #0x20]
L0192  ldp      x21, x20, [sp, #0x10]
L0193  ldp      x23, x22, [sp], #0x30
L0194  ret
L0195  bl       ext_0019
