; 46678  C4Game.ShopDiamondUIItem::Refresh
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_0000
L0006  ldrb     w8, [x20, #0xa3a]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0035
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x760]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0x758]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0xbf0]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0xc80]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0xb58]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0x640]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0001
L0028  ldr      x0, [x0, #0x708]
L0029  bl       ext_0002
L0030  adrp     x0, ext_0004
L0031  ldr      x0, [x0, #0xc70]
L0032  bl       ext_0002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0xa3a]
L0035  str      xzr, [sp, #8]
L0036  ldr      x23, [x19, #0x1a0]
L0037  cbz      x23, L0186
L0038  ldr      x0, [x19, #0x108]
L0039  cbz      x0, L0192
L0040  ldr      x8, [x0]
L0041  ldr      x1, [x23, #0x18]
L0042  ldr      x9, [x8, #0x5e8]
L0043  ldr      x2, [x8, #0x5f0]
L0044  blr      x9
L0045  ldr      x20, [x19, #0x120]
L0046  add      x0, x23, #0x38
L0047  mov      x1, xzr
L0048  bl       ext_0005
L0049  cbz      x20, L0192
L0050  ldr      x8, [x20]
L0051  adrp     x22, ext_0001
L0052  adrp     x21, ext_0001
L0053  mov      x1, x0
L0054  ldr      x9, [x8, #0x5e8]
L0055  ldr      x2, [x8, #0x5f0]
L0056  ldr      x22, [x22, #0x708]
L0057  ldr      x21, [x21, #0xc80]
L0058  mov      x0, x20
L0059  blr      x9
L0060  ldr      x0, [x22]
L0061  ldr      x20, [x19, #0x118]
L0062  ldr      w8, [x0, #0xe0]
L0063  cbnz     w8, L0065
L0064  bl       ext_0006
L0065  mov      w0, #3
L0066  mov      w1, wzr
L0067  mov      x2, xzr
L0068  bl       UICommonCfg::GetCurrencyIconName@M22330
L0069  mov      x1, x0
L0070  mov      x0, x20
L0071  mov      w2, wzr
L0072  mov      x3, xzr
L0073  bl       UICommonCfg::SetSprite@M22325
L0074  ldr      x0, [x21]
L0075  ldr      x20, [x19, #0x110]
L0076  ldr      w8, [x0, #0xe0]
L0077  cbnz     w8, L0079
L0078  bl       ext_0006
L0079  mov      x0, x20
L0080  mov      x1, xzr
L0081  bl       ext_0007
L0082  ldr      x0, [x19, #0x180]
L0083  cbz      x0, L0192
L0084  adrp     x24, ext_0003
L0085  ldr      x24, [x24, #0x758]
L0086  mov      w1, wzr
L0087  mov      x2, xzr
L0088  bl       ext_0008
L0089  ldr      x0, [x24]
L0090  bl       ext_0009
L0091  cbz      x0, L0192
L0092  ldr      w1, [x23, #0x20]
L0093  adrp     x20, ext_0001
L0094  adrp     x21, ext_0004
L0095  adrp     x25, ext_0004
L0096  ldr      x20, [x20, #0x640]
L0097  ldr      x21, [x21, #0xb58]
L0098  ldr      x25, [x25, #0xbf0]
L0099  mov      x2, xzr
L0100  bl       ShopDataMgr::GetPayShowPrice@M10733
L0101  mov      x1, xzr
L0102  bl       UICommonCfg::GetDYDiamondCnt@M22327
L0103  ldr      x8, [x20]
L0104  mov      w22, w0
L0105  mov      x0, x8
L0106  bl       ext_0010
L0107  ldr      x8, [x21]
L0108  mov      x20, x0
L0109  mov      w1, #1
L0110  mov      x0, x8
L0111  bl       ext_0011
L0112  mov      x21, x0
L0113  ldr      x0, [x25]
L0114  add      x1, sp, #4
L0115  str      w22, [sp, #4]
L0116  bl       ext_0012
L0117  cbz      x21, L0192
L0118  mov      x22, x0
L0119  cbz      x0, L0125
L0120  ldr      x8, [x21]
L0121  mov      x0, x22
L0122  ldr      x1, [x8, #0x40]
L0123  bl       ext_0013
L0124  cbz      x0, L0194
L0125  ldr      w8, [x21, #0x18]
L0126  cbz      w8, L0193
L0127  str      x22, [x21, #0x20]
L0128  cbz      x20, L0192
L0129  adrp     x22, ext_0001
L0130  ldr      x22, [x22, #0x760]
L0131  mov      w1, #0x8867
L0132  movk     w1, #0x134, lsl #16
L0133  mov      x0, x20
L0134  mov      x2, x21
L0135  mov      x3, xzr
L0136  bl       TextConfigMgr::GetText@M19654
L0137  ldr      x8, [x22]
L0138  str      x0, [sp, #8]
L0139  mov      x0, x8
L0140  bl       ext_0014
L0141  cbz      x0, L0192
L0142  ldp      x2, x3, [x23, #0x40]
L0143  add      x1, sp, #8
L0144  mov      x4, xzr
L0145  bl       LocalizationManager::GetMoneyShowText@M19542
L0146  ldr      x0, [x19, #0x190]
L0147  cbz      x0, L0192
L0148  ldr      x8, [x0]
L0149  ldr      x1, [sp, #8]
L0150  ldr      x9, [x8, #0x5e8]
L0151  ldr      x2, [x8, #0x5f0]
L0152  blr      x9
L0153  ldr      x0, [x19, #0x190]
L0154  fmov     s0, wzr
L0155  fmov     s1, wzr
L0156  mov      x1, xzr
L0157  mov      x2, xzr
L0158  bl       UICommonCfg::CreateDYDiamond@M22326
L0159  ldr      x0, [x19, #0x178]
L0160  mov      x1, xzr
L0161  bl       ext_0007
L0162  ldr      x0, [x19, #0x128]
L0163  ldr      x1, [x23, #0x30]
L0164  mov      w2, wzr
L0165  mov      x3, xzr
L0166  bl       UICommonCfg::SetSprite@M22325
L0167  ldr      x0, [x24]
L0168  bl       ext_0009
L0169  cbz      x0, L0192
L0170  ldr      w1, [x23, #0x10]
L0171  mov      x2, xzr
L0172  bl       ShopDataMgr::IsFirstBuy@M10746
L0173  tbz      w0, #0, L0179
L0174  add      x0, x23, #0x3c
L0175  mov      x1, xzr
L0176  bl       ext_0005
L0177  mov      x1, x0
L0178  b        L0182
L0179  adrp     x8, ext_0004
L0180  ldr      x8, [x8, #0xc70]
L0181  ldr      x1, [x8]
L0182  ldr      x3, [x23, #0x28]
L0183  mov      w2, #3
L0184  mov      x0, x19
L0185  bl       ShopGroupCommonUIItem::SetFirstExtra@M46711
L0186  ldp      x19, x30, [sp, #0x40]
L0187  ldp      x21, x20, [sp, #0x30]
L0188  ldp      x23, x22, [sp, #0x20]
L0189  ldp      x25, x24, [sp, #0x10]
L0190  add      sp, sp, #0x50
L0191  ret
L0192  bl       ext_0015
L0193  bl       ext_0016
L0194  bl       ext_0017
L0195  mov      x1, xzr
L0196  bl       ext_0018
