; 41421  C4Game.MainLevelPageBtnBase::Init
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x22, #0xb4e]
L0006  ldr      x21, [x21, #0x7e8]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0xec8]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0004
L0014  ldr      x0, [x0, #0x318]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0005
L0017  ldr      x0, [x0, #0x760]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0006
L0020  ldr      x0, [x0, #0xf90]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0001
L0023  ldr      x0, [x0, #0x7e8]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0002
L0026  ldr      x0, [x0, #0xed0]
L0027  bl       ext_0003
L0028  mov      w8, #1
L0029  strb     w8, [x22, #0xb4e]
L0030  str      w20, [x19, #0xfc]
L0031  ldr      x0, [x21]
L0032  bl       ext_0007
L0033  cbz      x0, L0204
L0034  ldr      w1, [x19, #0xfc]
L0035  adrp     x20, ext_0002
L0036  adrp     x21, ext_0002
L0037  adrp     x22, ext_0005
L0038  ldr      x20, [x20, #0xec8]
L0039  ldr      x21, [x21, #0xed0]
L0040  ldr      x22, [x22, #0x760]
L0041  mov      x2, xzr
L0042  bl       FuncOpenCfgMgr::GetFuncOpenCfg@M4938
L0043  str      x0, [x19, #0x108]
L0044  ldr      x0, [x20]
L0045  bl       ext_0008
L0046  ldr      x8, [x19]
L0047  mov      x1, x19
L0048  mov      x3, xzr
L0049  mov      x20, x0
L0050  ldr      x2, [x8, #0x340]
L0051  bl       ext_0009
L0052  ldr      x5, [x21]
L0053  mov      x0, x19
L0054  mov      x1, x20
L0055  mov      x2, xzr
L0056  mov      x3, xzr
L0057  mov      x4, xzr
L0058  bl       ext_0010
L0059  ldr      x8, [x19]
L0060  mov      x0, x19
L0061  ldr      x9, [x8, #0x2a8]
L0062  ldr      x1, [x8, #0x2b0]
L0063  blr      x9
L0064  ldr      x8, [x19]
L0065  mov      x0, x19
L0066  ldr      x9, [x8, #0x2c8]
L0067  ldr      x1, [x8, #0x2d0]
L0068  blr      x9
L0069  ldr      x0, [x22]
L0070  bl       ext_0011
L0071  cbz      x0, L0204
L0072  mov      x1, xzr
L0073  bl       LocalizationManager::IsThaAndVn@M19521
L0074  adrp     x21, ext_0012
L0075  tbz      w0, #0, L0081
L0076  ldr      x0, [x19, #0x170]
L0077  cbz      x0, L0204
L0078  ldr      s0, [x21, #0xcb8]
L0079  mov      x1, xzr
L0080  bl       ext_0013
L0081  adrp     x8, ext_0004
L0082  ldr      x8, [x8, #0x318]
L0083  ldr      x8, [x8]
L0084  ldr      x8, [x8, #0xb8]
L0085  ldr      w8, [x8, #0x2c]
L0086  cmp      w8, #4
L0087  b.eq     L0118
L0088  cmp      w8, #5
L0089  b.ne     L0128
L0090  ldr      x0, [x19, #0x170]
L0091  cbz      x0, L0204
L0092  mov      x1, xzr
L0093  bl       ext_0014
L0094  ldr      x8, [x19, #0x170]
L0095  cbz      x8, L0204
L0096  mov      x20, x0
L0097  mov      x0, x8
L0098  mov      x1, xzr
L0099  bl       ext_0014
L0100  cbz      x0, L0204
L0101  mov      x1, xzr
L0102  bl       ext_0015
L0103  cbz      x20, L0204
L0104  mov      w8, #0x42ee0000
L0105  fmov     s0, w8
L0106  mov      x0, x20
L0107  mov      x1, xzr
L0108  bl       ext_0016
L0109  ldr      x0, [x19, #0x170]
L0110  cbz      x0, L0204
L0111  ldr      s0, [x21, #0xcb8]
L0112  mov      x1, xzr
L0113  bl       ext_0013
L0114  ldr      x0, [x19, #0x170]
L0115  cbz      x0, L0204
L0116  mov      w1, #0x14
L0117  b        L0126
L0118  ldr      x0, [x19, #0x170]
L0119  cbz      x0, L0204
L0120  ldr      s0, [x21, #0xcb8]
L0121  mov      x1, xzr
L0122  bl       ext_0013
L0123  ldr      x0, [x19, #0x170]
L0124  cbz      x0, L0204
L0125  mov      w1, #0x12
L0126  mov      x2, xzr
L0127  bl       ext_0017
L0128  ldr      x8, [x19]
L0129  adrp     x21, ext_0006
L0130  mov      x0, x19
L0131  ldr      x9, [x8, #0x318]
L0132  ldr      x1, [x8, #0x320]
L0133  ldr      x21, [x21, #0xf90]
L0134  blr      x9
L0135  ldr      x8, [x19]
L0136  mov      x0, x19
L0137  ldr      x9, [x8, #0x328]
L0138  ldr      x1, [x8, #0x330]
L0139  blr      x9
L0140  mov      x0, x19
L0141  mov      w1, wzr
L0142  bl       MainLevelPageBtnBase::SetIsShowBubble@M41426
L0143  ldr      x0, [x21]
L0144  ldr      x20, [x19, #0x178]
L0145  ldr      w8, [x0, #0xe0]
L0146  cbnz     w8, L0148
L0147  bl       ext_0018
L0148  mov      x0, x20
L0149  mov      x1, xzr
L0150  mov      x2, xzr
L0151  bl       ext_0019
L0152  tbz      w0, #0, L0161
L0153  ldr      x0, [x19, #0x178]
L0154  cbz      x0, L0204
L0155  mov      x1, xzr
L0156  bl       ext_0020
L0157  cbz      x0, L0204
L0158  mov      w1, wzr
L0159  mov      x2, xzr
L0160  bl       ext_0021
L0161  ldr      x0, [x21]
L0162  ldr      x20, [x19, #0x188]
L0163  ldr      w8, [x0, #0xe0]
L0164  cbnz     w8, L0166
L0165  bl       ext_0018
L0166  mov      x0, x20
L0167  mov      x1, xzr
L0168  mov      x2, xzr
L0169  bl       ext_0019
L0170  tbz      w0, #0, L0179
L0171  ldr      x0, [x19, #0x188]
L0172  cbz      x0, L0204
L0173  mov      x1, xzr
L0174  bl       ext_0020
L0175  cbz      x0, L0204
L0176  mov      w1, wzr
L0177  mov      x2, xzr
L0178  bl       ext_0021
L0179  ldr      x0, [x21]
L0180  ldr      x20, [x19, #0x1a0]
L0181  ldr      w8, [x0, #0xe0]
L0182  cbnz     w8, L0184
L0183  bl       ext_0018
L0184  mov      x0, x20
L0185  mov      x1, xzr
L0186  mov      x2, xzr
L0187  bl       ext_0019
L0188  tbz      w0, #0, L0200
L0189  ldr      x0, [x19, #0x1a0]
L0190  cbz      x0, L0204
L0191  mov      x1, xzr
L0192  bl       ext_0020
L0193  cbz      x0, L0204
L0194  ldp      x19, x30, [sp, #0x20]
L0195  ldp      x21, x20, [sp, #0x10]
L0196  mov      w1, wzr
L0197  mov      x2, xzr
L0198  ldr      x22, [sp], #0x30
L0199  b        ext_0021
L0200  ldp      x19, x30, [sp, #0x20]
L0201  ldp      x21, x20, [sp, #0x10]
L0202  ldr      x22, [sp], #0x30
L0203  ret
L0204  bl       ext_0022
