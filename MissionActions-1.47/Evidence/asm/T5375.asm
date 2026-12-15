; 46354  C4Game.BuyPowerDetialUI::RefreshDiamond
L0000  sub      sp, sp, #0x50
L0001  str      x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  adrp     x20, ext_0001
L0007  ldrb     w8, [x21, #0x976]
L0008  ldr      x20, [x20, #0xd8]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xd8]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0xbf0]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0xb58]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0x108]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0001
L0024  ldr      x0, [x0, #0x640]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0004
L0027  ldr      x0, [x0, #0x148]
L0028  bl       ext_0002
L0029  mov      w8, #1
L0030  strb     w8, [x21, #0x976]
L0031  ldr      x0, [x20]
L0032  str      wzr, [sp, #0x1c]
L0033  str      xzr, [sp, #8]
L0034  bl       ext_0005
L0035  cbz      x0, L0207
L0036  ldr      x8, [x0, #0x48]
L0037  cbz      x8, L0207
L0038  ldr      w8, [x8, #0x1b4]
L0039  adrp     x9, ext_0001
L0040  ldr      x9, [x9, #0x640]
L0041  adrp     x21, ext_0003
L0042  str      w8, [x19, #0x194]
L0043  adrp     x23, ext_0004
L0044  ldr      x0, [x9]
L0045  ldr      x20, [x19, #0x120]
L0046  ldr      x21, [x21, #0xb58]
L0047  ldr      x23, [x23, #0x148]
L0048  bl       ext_0006
L0049  ldr      x8, [x21]
L0050  mov      x21, x0
L0051  mov      w1, #2
L0052  mov      x0, x8
L0053  bl       ext_0007
L0054  mov      x22, x0
L0055  ldr      w8, [x19, #0x194]
L0056  ldr      x0, [x23]
L0057  add      x1, sp, #0x18
L0058  str      w8, [sp, #0x18]
L0059  bl       ext_0008
L0060  cbz      x22, L0207
L0061  mov      x23, x0
L0062  cbz      x0, L0068
L0063  ldr      x8, [x22]
L0064  mov      x0, x23
L0065  ldr      x1, [x8, #0x40]
L0066  bl       ext_0009
L0067  cbz      x0, L0209
L0068  ldr      w8, [x22, #0x18]
L0069  cbz      w8, L0208
L0070  adrp     x24, ext_0001
L0071  ldr      x24, [x24, #0x108]
L0072  str      x23, [x22, #0x20]
L0073  ldr      x0, [x24]
L0074  bl       ext_0006
L0075  cbz      x0, L0207
L0076  adrp     x23, ext_0003
L0077  ldr      x23, [x23, #0xbf0]
L0078  mov      w1, #0xd8
L0079  mov      x2, xzr
L0080  bl       ParamConfigMgr::GetIntParam@M5216
L0081  ldr      x8, [x23]
L0082  str      w0, [sp, #4]
L0083  add      x1, sp, #4
L0084  mov      x0, x8
L0085  bl       ext_0008
L0086  mov      x23, x0
L0087  cbz      x0, L0093
L0088  ldr      x8, [x22]
L0089  mov      x0, x23
L0090  ldr      x1, [x8, #0x40]
L0091  bl       ext_0009
L0092  cbz      x0, L0209
L0093  ldr      w8, [x22, #0x18]
L0094  cmp      w8, #1
L0095  b.ls     L0208
L0096  str      x23, [x22, #0x28]
L0097  cbz      x21, L0207
L0098  mov      w1, #0x16e3
L0099  movk     w1, #0x141, lsl #16
L0100  mov      x0, x21
L0101  mov      x2, x22
L0102  mov      x3, xzr
L0103  bl       TextConfigMgr::GetText@M19654
L0104  cbz      x20, L0207
L0105  ldr      x8, [x20]
L0106  mov      x1, x0
L0107  mov      x0, x20
L0108  ldr      x9, [x8, #0x5e8]
L0109  ldr      x2, [x8, #0x5f0]
L0110  blr      x9
L0111  ldr      x0, [x24]
L0112  ldr      x20, [x19, #0x110]
L0113  bl       ext_0006
L0114  cbz      x0, L0207
L0115  mov      w1, #0x6c
L0116  mov      x2, xzr
L0117  bl       ParamConfigMgr::GetIntParam@M5216
L0118  str      w0, [sp, #0x1c]
L0119  add      x0, sp, #0x1c
L0120  mov      x1, xzr
L0121  bl       ext_0010
L0122  cbz      x20, L0207
L0123  ldr      x8, [x20]
L0124  mov      x1, x0
L0125  mov      x0, x20
L0126  ldr      x9, [x8, #0x5e8]
L0127  ldr      x2, [x8, #0x5f0]
L0128  blr      x9
L0129  ldr      x0, [x19, #0x160]
L0130  cbz      x0, L0207
L0131  ldr      w20, [x19, #0x194]
L0132  mov      x1, xzr
L0133  bl       ext_0011
L0134  cbz      x0, L0207
L0135  cbz      w20, L0172
L0136  mov      w1, #1
L0137  mov      x2, xzr
L0138  bl       ext_0012
L0139  ldr      x0, [x19, #0x178]
L0140  cbz      x0, L0207
L0141  mov      x1, xzr
L0142  bl       ext_0011
L0143  cbz      x0, L0207
L0144  mov      w1, wzr
L0145  mov      x2, xzr
L0146  bl       ext_0012
L0147  ldr      w20, [x19, #0x190]
L0148  ldr      w8, [x19, #0x194]
L0149  cmp      w20, w8
L0150  csel     w8, w20, w8, lo
L0151  cbz      w8, L0153
L0152  b.lo     L0156
L0153  cmp      w8, #0
L0154  csinc    w20, w8, wzr, ne
L0155  str      w20, [x19, #0x190]
L0156  ldr      x0, [x24]
L0157  ldr      x19, [x19, #0x170]
L0158  bl       ext_0006
L0159  cbz      x0, L0207
L0160  mov      w1, #0xd9
L0161  mov      x2, xzr
L0162  bl       ParamConfigMgr::GetIntParam@M5216
L0163  mov      w8, w20
L0164  sxtw     x9, w0
L0165  mul      x8, x9, x8
L0166  add      x0, sp, #8
L0167  mov      x1, xzr
L0168  str      x8, [sp, #8]
L0169  bl       ext_0013
L0170  cbnz     x19, L0195
L0171  b        L0207
L0172  mov      w1, wzr
L0173  mov      x2, xzr
L0174  bl       ext_0012
L0175  ldr      x0, [x19, #0x178]
L0176  cbz      x0, L0207
L0177  mov      x1, xzr
L0178  bl       ext_0011
L0179  cbz      x0, L0207
L0180  mov      w1, #1
L0181  mov      x2, xzr
L0182  bl       ext_0012
L0183  ldr      x0, [x24]
L0184  ldr      x19, [x19, #0x180]
L0185  bl       ext_0006
L0186  cbz      x0, L0207
L0187  mov      w1, #0xd9
L0188  mov      x2, xzr
L0189  bl       ParamConfigMgr::GetIntParam@M5216
L0190  str      w0, [sp, #0x1c]
L0191  add      x0, sp, #0x1c
L0192  mov      x1, xzr
L0193  bl       ext_0010
L0194  cbz      x19, L0207
L0195  ldr      x8, [x19]
L0196  mov      x1, x0
L0197  mov      x0, x19
L0198  ldr      x9, [x8, #0x5e8]
L0199  ldr      x2, [x8, #0x5f0]
L0200  blr      x9
L0201  ldp      x19, x30, [sp, #0x40]
L0202  ldp      x21, x20, [sp, #0x30]
L0203  ldp      x23, x22, [sp, #0x20]
L0204  ldr      x24, [sp, #0x10]
L0205  add      sp, sp, #0x50
L0206  ret
L0207  bl       ext_0014
L0208  bl       ext_0015
L0209  bl       ext_0016
L0210  mov      x1, xzr
L0211  bl       ext_0017

; 46355  C4Game.BuyPowerDetialUI::OnClickDiamondBuyBtn
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0x977]
L0005  ldr      x21, [x21, #0x108]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x100]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0xb8]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x108]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x977]
L0019  ldr      x0, [x21]
L0020  bl       ext_0004
L0021  cbz      x0, L0054
L0022  adrp     x20, ext_0001
L0023  ldr      x20, [x20, #0x100]
L0024  mov      w1, #0x6d
L0025  mov      x2, xzr
L0026  bl       ParamConfigMgr::GetIntParam@M5216
L0027  ldr      x8, [x20]
L0028  mov      w20, w0
L0029  ldr      w9, [x8, #0xe0]
L0030  cbnz     w9, L0033
L0031  mov      x0, x8
L0032  bl       ext_0005
L0033  mov      w0, #3
L0034  mov      w2, #1
L0035  mov      w1, w20
L0036  mov      x3, xzr
L0037  mov      x4, xzr
L0038  bl       ActorHelper::CheckCurrencyEnough@M10
L0039  tbz      w0, #0, L0051
L0040  adrp     x8, ext_0003
L0041  ldr      x8, [x8, #0xb8]
L0042  ldr      x0, [x8]
L0043  bl       ext_0006
L0044  cbz      x0, L0054
L0045  ldr      w2, [x19, #0x18c]
L0046  ldp      x19, x30, [sp, #0x10]
L0047  mov      w1, #1
L0048  mov      x3, xzr
L0049  ldp      x21, x20, [sp], #0x20
L0050  b        ShopNetMgr::BuyStmaReq@M10801
L0051  ldp      x19, x30, [sp, #0x10]
L0052  ldp      x21, x20, [sp], #0x20
L0053  ret
L0054  bl       ext_0007
