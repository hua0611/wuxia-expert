; 42592  C4Game.MissionPageBoxItem::SetValue
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_0000
L0005  ldrb     w8, [x23, #0xe57]
L0006  mov      x22, x3
L0007  mov      w21, w2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x4d0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0x838]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0xc60]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0xc68]
L0022  bl       ext_0002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0xe57]
L0025  cbz      x20, L0159
L0026  ldr      x24, [x19, #0xd0]
L0027  add      x23, x20, #0x10
L0028  mov      x0, x23
L0029  mov      x1, xzr
L0030  bl       ext_0004
L0031  cbz      x24, L0159
L0032  ldr      x8, [x24]
L0033  adrp     x25, ext_0001
L0034  mov      x1, x0
L0035  mov      x0, x24
L0036  ldr      x9, [x8, #0x5e8]
L0037  ldr      x2, [x8, #0x5f0]
L0038  ldr      x25, [x25, #0x4d0]
L0039  blr      x9
L0040  str      x22, [x19, #0xe0]
L0041  str      x20, [x19, #0xf0]
L0042  str      w21, [x19, #0xe8]
L0043  ldr      x0, [x25]
L0044  bl       ext_0005
L0045  cbz      x0, L0159
L0046  ldr      w21, [x0, #0x18]
L0047  ldr      w22, [x23]
L0048  adrp     x23, ext_0003
L0049  adrp     x25, ext_0001
L0050  ldr      x23, [x23, #0x838]
L0051  ldr      x25, [x25, #0xc60]
L0052  cmp      w21, w22
L0053  b.lo     L0074
L0054  ldr      x0, [x23]
L0055  ldrb     w24, [x20, #0x18]
L0056  bl       ext_0006
L0057  cbz      x0, L0159
L0058  adrp     x8, ext_0001
L0059  ldr      x8, [x8, #0xc68]
L0060  cmp      w24, #1
L0061  ldr      x1, [x19, #0xb8]
L0062  mov      w3, #1
L0063  csel     x8, x8, x25, eq
L0064  ldr      x2, [x8]
L0065  mov      x4, xzr
L0066  bl       UISpriteHelper::SetSprite@M222
L0067  ldr      x0, [x23]
L0068  bl       ext_0006
L0069  cbz      x0, L0159
L0070  ldr      x1, [x19, #0xb8]
L0071  cmp      w24, #1
L0072  cset     w2, eq
L0073  b        L0087
L0074  ldr      x0, [x23]
L0075  bl       ext_0006
L0076  cbz      x0, L0159
L0077  ldr      x1, [x19, #0xb8]
L0078  ldr      x2, [x25]
L0079  mov      w3, #1
L0080  mov      x4, xzr
L0081  bl       UISpriteHelper::SetSprite@M222
L0082  ldr      x0, [x23]
L0083  bl       ext_0006
L0084  cbz      x0, L0159
L0085  ldr      x1, [x19, #0xb8]
L0086  mov      w2, wzr
L0087  mov      x3, xzr
L0088  bl       UISpriteHelper::SetGray@M230
L0089  ldr      x0, [x19, #0xd8]
L0090  cbz      x0, L0159
L0091  mov      x1, xzr
L0092  bl       ext_0007
L0093  mov      x8, x0
L0094  cmp      w21, w22
L0095  csel     x0, x0, xzr, hs
L0096  csel     x8, xzr, x8, hs
L0097  b.lo     L0135
L0098  cbz      x0, L0159
L0099  ldrb     w8, [x20, #0x18]
L0100  mov      x2, xzr
L0101  cmp      w8, #0
L0102  cset     w1, eq
L0103  bl       ext_0008
L0104  ldrb     w8, [x20, #0x18]
L0105  cbnz     w8, L0140
L0106  ldr      x0, [x19, #0xf8]
L0107  mov      x1, xzr
L0108  mov      x2, xzr
L0109  bl       UIEffectGo::op_Equality@M22623
L0110  tbz      w0, #0, L0120
L0111  ldr      x2, [x19, #0xc0]
L0112  mov      w1, #0x103
L0113  mov      x0, x19
L0114  mov      x3, xzr
L0115  mov      w4, wzr
L0116  mov      x5, xzr
L0117  mov      x6, xzr
L0118  bl       UIWindowBase::CreateUIEffect@M22547
L0119  str      x0, [x19, #0xf8]
L0120  ldr      x0, [x19, #0x100]
L0121  mov      x1, xzr
L0122  mov      x2, xzr
L0123  bl       UIEffectGo::op_Equality@M22623
L0124  tbz      w0, #0, L0154
L0125  ldr      x2, [x19, #0xc8]
L0126  mov      w1, #0x104
L0127  mov      x0, x19
L0128  mov      x3, xzr
L0129  mov      w4, wzr
L0130  mov      x5, xzr
L0131  mov      x6, xzr
L0132  bl       UIWindowBase::CreateUIEffect@M22547
L0133  str      x0, [x19, #0x100]
L0134  b        L0154
L0135  cbz      x8, L0159
L0136  mov      x0, x8
L0137  mov      w1, wzr
L0138  mov      x2, xzr
L0139  bl       ext_0008
L0140  ldr      x0, [x19, #0xf8]
L0141  cbz      x0, L0145
L0142  mov      w1, wzr
L0143  mov      x2, xzr
L0144  bl       UIEffectGo::SetActive@M22628
L0145  ldr      x0, [x19, #0x100]
L0146  cbz      x0, L0154
L0147  ldp      x19, x30, [sp, #0x30]
L0148  ldp      x21, x20, [sp, #0x20]
L0149  ldp      x23, x22, [sp, #0x10]
L0150  mov      w1, wzr
L0151  mov      x2, xzr
L0152  ldp      x25, x24, [sp], #0x40
L0153  b        UIEffectGo::SetActive@M22628
L0154  ldp      x19, x30, [sp, #0x30]
L0155  ldp      x21, x20, [sp, #0x20]
L0156  ldp      x23, x22, [sp, #0x10]
L0157  ldp      x25, x24, [sp], #0x40
L0158  ret
L0159  bl       ext_0009
