; 49568  C4Game.BuyPowerPage::OnClickBuyLostPowerBtn
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  adrp     x19, ext_0000
L0002  ldrb     w8, [x19, #0x36a]
L0003  tbnz     w8, #0, L0009
L0004  adrp     x0, ext_0001
L0005  ldr      x0, [x0, #0x8e8]
L0006  bl       ext_0002
L0007  mov      w8, #1
L0008  strb     w8, [x19, #0x36a]
L0009  mov      x0, xzr
L0010  bl       UISys::get_Mgr@M26000
L0011  cbz      x0, L0020
L0012  adrp     x8, ext_0001
L0013  ldr      x8, [x8, #0x8e8]
L0014  mov      w3, #1
L0015  mov      x1, xzr
L0016  mov      w2, wzr
L0017  ldr      x4, [x8]
L0018  ldp      x19, x30, [sp], #0x10
L0019  b        ext_0003
L0020  bl       ext_0004

; 49569  C4Game.BuyPowerPage::OnClickDiamondBuyBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x19, #0x36b]
L0005  ldr      x20, [x20, #0x108]
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x100]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0xb8]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x108]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x19, #0x36b]
L0018  ldr      x0, [x20]
L0019  bl       ext_0004
L0020  cbz      x0, L0051
L0021  adrp     x19, ext_0001
L0022  ldr      x19, [x19, #0x100]
L0023  mov      w1, #0x6d
L0024  mov      x2, xzr
L0025  bl       ParamConfigMgr::GetIntParam@M5216
L0026  ldr      x8, [x19]
L0027  mov      w19, w0
L0028  ldr      w9, [x8, #0xe0]
L0029  cbnz     w9, L0032
L0030  mov      x0, x8
L0031  bl       ext_0005
L0032  mov      w0, #3
L0033  mov      w2, #1
L0034  mov      w1, w19
L0035  mov      x3, xzr
L0036  mov      x4, xzr
L0037  bl       ActorHelper::CheckCurrencyEnough@M10
L0038  tbz      w0, #0, L0048
L0039  adrp     x8, ext_0003
L0040  ldr      x8, [x8, #0xb8]
L0041  ldr      x0, [x8]
L0042  bl       ext_0006
L0043  cbz      x0, L0051
L0044  ldp      x19, x30, [sp, #0x10]
L0045  mov      x1, xzr
L0046  ldr      x20, [sp], #0x20
L0047  b        ShopNetMgr::BuyStmaReq@M10800
L0048  ldp      x19, x30, [sp, #0x10]
L0049  ldr      x20, [sp], #0x20
L0050  ret
L0051  bl       ext_0007

; 49570  C4Game.BuyPowerPage::OnClickADBuyBtn
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0x36c]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xb80]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0x948]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0x9e0]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0x36c]
L0018  str      wzr, [sp, #0xc]
L0019  ldrb     w8, [x19, #0x158]
L0020  cbnz     w8, L0078
L0021  adrp     x20, ext_0003
L0022  ldr      x20, [x20, #0x948]
L0023  ldr      x0, [x20]
L0024  bl       ext_0004
L0025  cbz      x0, L0082
L0026  mov      w1, #1
L0027  mov      w2, wzr
L0028  mov      w3, wzr
L0029  mov      x4, xzr
L0030  bl       AdDataMgr::IsCanWatchAD@M2792
L0031  tbz      w0, #0, L0076
L0032  ldr      x0, [x20]
L0033  bl       ext_0004
L0034  cbz      x0, L0082
L0035  adrp     x22, ext_0001
L0036  ldr      x22, [x22, #0xb80]
L0037  mov      w1, #1
L0038  mov      w3, #1
L0039  mov      w2, wzr
L0040  mov      x4, xzr
L0041  mov      w21, #1
L0042  bl       AdDataMgr::IsCanWatchAD@M2792
L0043  tbz      w0, #0, L0045
L0044  strb     w21, [x19, #0x158]
L0045  ldr      x0, [x22]
L0046  bl       ext_0005
L0047  mov      x1, xzr
L0048  mov      x19, x0
L0049  bl       ext_0006
L0050  add      x0, sp, #0xc
L0051  mov      x1, xzr
L0052  str      w21, [sp, #0xc]
L0053  bl       ext_0007
L0054  cbz      x19, L0082
L0055  adrp     x8, ext_0003
L0056  ldr      x8, [x8, #0x9e0]
L0057  mov      x2, x0
L0058  mov      x0, x19
L0059  mov      x3, xzr
L0060  ldr      x1, [x8]
L0061  bl       ext_0008
L0062  mov      x0, x19
L0063  mov      x1, xzr
L0064  bl       ext_0009
L0065  ldr      x8, [x20]
L0066  mov      x19, x0
L0067  mov      x0, x8
L0068  bl       ext_0004
L0069  cbz      x0, L0082
L0070  mov      w1, #1
L0071  mov      x2, x19
L0072  mov      w3, wzr
L0073  mov      x4, xzr
L0074  bl       AdDataMgr::ShowAd@M2767
L0075  b        L0078
L0076  mov      x0, x19
L0077  bl       BuyPowerPage::RefreshAD@M49581
L0078  ldp      x19, x30, [sp, #0x20]
L0079  ldp      x21, x20, [sp, #0x10]
L0080  ldr      x22, [sp], #0x30
L0081  ret
L0082  bl       ext_0010

; 49580  C4Game.BuyPowerPage::RefreshDiamond
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  adrp     x20, ext_0001
L0007  ldrb     w8, [x21, #0x372]
L0008  ldr      x20, [x20, #0xd8]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0046
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xd8]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0x1b8]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x528]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #0xb60]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0006
L0024  ldr      x0, [x0, #0xbf0]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0001
L0027  ldr      x0, [x0, #0xc80]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0004
L0030  ldr      x0, [x0, #0x40]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0006
L0033  ldr      x0, [x0, #0xb58]
L0034  bl       ext_0002
L0035  adrp     x0, ext_0001
L0036  ldr      x0, [x0, #0x108]
L0037  bl       ext_0002
L0038  adrp     x0, ext_0001
L0039  ldr      x0, [x0, #0x640]
L0040  bl       ext_0002
L0041  adrp     x0, ext_0001
L0042  ldr      x0, [x0, #0x708]
L0043  bl       ext_0002
L0044  mov      w8, #1
L0045  strb     w8, [x21, #0x372]
L0046  str      wzr, [sp, #0xc]
L0047  str      wzr, [x19, #0x168]
L0048  ldr      x0, [x20]
L0049  bl       ext_0007
L0050  cbz      x0, L0297
L0051  adrp     x22, ext_0001
L0052  adrp     x24, ext_0006
L0053  ldr      x25, [x0, #0x48]
L0054  ldr      x22, [x22, #0x108]
L0055  ldr      x24, [x24, #0xbf0]
L0056  cbz      x25, L0105
L0057  adrp     x8, ext_0005
L0058  ldr      x8, [x8, #0xb60]
L0059  ldr      x0, [x8]
L0060  bl       ext_0008
L0061  cbz      x0, L0297
L0062  mov      w1, #5
L0063  mov      x2, xzr
L0064  bl       PrivilegeDataMgr::GetPrivilegeUIntVal@M9531
L0065  ldr      x8, [x22]
L0066  mov      w20, w0
L0067  mov      x0, x8
L0068  bl       ext_0009
L0069  cbz      x0, L0297
L0070  adrp     x23, ext_0004
L0071  ldr      x23, [x23, #0x40]
L0072  mov      w1, #0x6b
L0073  mov      x2, xzr
L0074  bl       ParamConfigMgr::GetIntParam@M5216
L0075  ldr      w8, [x25, #0x1b0]
L0076  sub      w8, w0, w8
L0077  add      w21, w8, w20
L0078  str      w21, [x19, #0x168]
L0079  ldr      x0, [x23]
L0080  ldr      x20, [x19, #0x120]
L0081  ldr      w8, [x0, #0xe0]
L0082  cbnz     w8, L0084
L0083  bl       ext_0010
L0084  mov      w0, wzr
L0085  mov      w1, w21
L0086  mov      x2, xzr
L0087  bl       ext_0011
L0088  ldr      x8, [x24]
L0089  str      w0, [sp, #8]
L0090  add      x1, sp, #8
L0091  mov      x0, x8
L0092  bl       ext_0012
L0093  mov      x1, x0
L0094  mov      w0, #0x9171
L0095  movk     w0, #0x139, lsl #16
L0096  mov      x2, xzr
L0097  bl       G::R@M202
L0098  cbz      x20, L0297
L0099  ldr      x8, [x20]
L0100  mov      x1, x0
L0101  mov      x0, x20
L0102  ldr      x9, [x8, #0x5e8]
L0103  ldr      x2, [x8, #0x5f0]
L0104  blr      x9
L0105  adrp     x23, ext_0001
L0106  ldr      x23, [x23, #0x708]
L0107  adrp     x20, ext_0003
L0108  ldr      x0, [x23]
L0109  ldr      w8, [x0, #0xe0]
L0110  ldr      x20, [x20, #0x1b8]
L0111  cbnz     w8, L0113
L0112  bl       ext_0010
L0113  mov      w0, #3
L0114  mov      w1, wzr
L0115  mov      x2, xzr
L0116  bl       UICommonCfg::GetCurrencyIconName@M22330
L0117  ldr      x8, [x20]
L0118  mov      x20, x0
L0119  mov      x0, x8
L0120  bl       ext_0013
L0121  ldr      x8, [x22]
L0122  mov      x21, x0
L0123  mov      x0, x8
L0124  bl       ext_0009
L0125  cbz      x0, L0297
L0126  mov      w1, #0x6d
L0127  mov      x2, xzr
L0128  bl       ParamConfigMgr::GetIntParam@M5216
L0129  cbz      x25, L0297
L0130  cbz      x21, L0297
L0131  ldr      w8, [x25, #0x1b0]
L0132  mov      w1, w0
L0133  mov      x0, x21
L0134  mov      x3, xzr
L0135  add      w2, w8, #1
L0136  bl       LadderPriceCfgMgr::GetLadderPriceCfg@M5163
L0137  str      wzr, [sp, #0xc]
L0138  cbz      x0, L0152
L0139  mov      x21, x0
L0140  ldr      x0, [x23]
L0141  ldr      w20, [x21, #0x18]
L0142  ldr      w8, [x0, #0xe0]
L0143  cbnz     w8, L0145
L0144  bl       ext_0010
L0145  mov      w0, w20
L0146  mov      w1, wzr
L0147  mov      x2, xzr
L0148  bl       UICommonCfg::GetCurrencyIconName@M22330
L0149  ldr      w8, [x21, #0x1c]
L0150  mov      x20, x0
L0151  str      w8, [sp, #0xc]
L0152  ldr      x21, [x19, #0x138]
L0153  add      x0, sp, #0xc
L0154  mov      x1, xzr
L0155  bl       ext_0014
L0156  cbz      x21, L0297
L0157  ldr      x8, [x21]
L0158  mov      x1, x0
L0159  mov      x0, x21
L0160  ldr      x9, [x8, #0x5e8]
L0161  ldr      x2, [x8, #0x5f0]
L0162  blr      x9
L0163  ldr      x0, [x23]
L0164  ldr      x21, [x19, #0x130]
L0165  ldr      w8, [x0, #0xe0]
L0166  cbnz     w8, L0168
L0167  bl       ext_0010
L0168  mov      x0, x21
L0169  mov      x1, x20
L0170  mov      w2, wzr
L0171  mov      x3, xzr
L0172  bl       UICommonCfg::SetSprite@M22325
L0173  ldr      x0, [x19, #0x128]
L0174  cbz      x0, L0297
L0175  adrp     x21, ext_0004
L0176  ldr      x21, [x21, #0x528]
L0177  adrp     x20, ext_0001
L0178  ldr      x1, [x21]
L0179  ldr      x20, [x20, #0xc80]
L0180  bl       ext_0015
L0181  ldr      x8, [x20]
L0182  mov      x20, x0
L0183  ldr      w9, [x8, #0xe0]
L0184  cbnz     w9, L0187
L0185  mov      x0, x8
L0186  bl       ext_0010
L0187  mov      x0, x20
L0188  mov      x1, xzr
L0189  bl       ext_0016
L0190  ldr      x0, [x19, #0x140]
L0191  cbz      x0, L0297
L0192  ldr      x1, [x21]
L0193  adrp     x21, ext_0001
L0194  adrp     x23, ext_0006
L0195  ldr      x21, [x21, #0x640]
L0196  ldr      x23, [x23, #0xb58]
L0197  bl       ext_0015
L0198  mov      x1, xzr
L0199  bl       ext_0016
L0200  ldr      x0, [x21]
L0201  ldr      x20, [x19, #0x118]
L0202  bl       ext_0009
L0203  ldr      x8, [x23]
L0204  mov      x21, x0
L0205  mov      w1, #1
L0206  mov      x0, x8
L0207  bl       ext_0017
L0208  ldr      x8, [x22]
L0209  mov      x22, x0
L0210  mov      x0, x8
L0211  bl       ext_0009
L0212  cbz      x0, L0297
L0213  mov      w1, #0x6c
L0214  mov      x2, xzr
L0215  bl       ParamConfigMgr::GetIntParam@M5216
L0216  ldr      x8, [x24]
L0217  str      w0, [sp, #8]
L0218  add      x1, sp, #8
L0219  mov      x0, x8
L0220  bl       ext_0012
L0221  cbz      x22, L0297
L0222  mov      x23, x0
L0223  cbz      x0, L0229
L0224  ldr      x8, [x22]
L0225  mov      x0, x23
L0226  ldr      x1, [x8, #0x40]
L0227  bl       ext_0018
L0228  cbz      x0, L0299
L0229  ldr      w8, [x22, #0x18]
L0230  cbz      w8, L0298
L0231  str      x23, [x22, #0x20]
L0232  cbz      x21, L0297
L0233  mov      w1, #0x3521
L0234  movk     w1, #0x141, lsl #16
L0235  mov      x0, x21
L0236  mov      x2, x22
L0237  mov      x3, xzr
L0238  bl       TextConfigMgr::GetText@M19654
L0239  cbz      x20, L0297
L0240  ldr      x8, [x20]
L0241  mov      x1, x0
L0242  mov      x0, x20
L0243  ldr      x9, [x8, #0x5e8]
L0244  ldr      x2, [x8, #0x5f0]
L0245  blr      x9
L0246  ldr      x0, [x19, #0x128]
L0247  cbz      x0, L0297
L0248  ldr      w20, [x19, #0x168]
L0249  mov      x1, xzr
L0250  bl       ext_0019
L0251  cbz      x0, L0297
L0252  cmp      w20, #0
L0253  cset     w1, gt
L0254  mov      x2, xzr
L0255  bl       ext_0020
L0256  ldr      x0, [x19, #0x140]
L0257  cbz      x0, L0297
L0258  mov      x1, xzr
L0259  bl       ext_0019
L0260  cbz      x0, L0297
L0261  cmp      w20, #1
L0262  cset     w1, lt
L0263  mov      w20, #0x162a
L0264  mov      x2, xzr
L0265  movk     w20, #0x141, lsl #16
L0266  bl       ext_0020
L0267  ldr      w8, [x25, #0x1b4]
L0268  ldr      x19, [x19, #0x150]
L0269  cmp      w8, #1
L0270  b.lt     L0292
L0271  ldr      x0, [x24]
L0272  add      x1, sp, #8
L0273  str      w8, [sp, #8]
L0274  bl       ext_0012
L0275  mov      x1, x0
L0276  add      w0, w20, #1
L0277  mov      x2, xzr
L0278  bl       G::R@M202
L0279  cbz      x19, L0297
L0280  ldr      x8, [x19]
L0281  mov      x1, x0
L0282  mov      x0, x19
L0283  ldr      x9, [x8, #0x5e8]
L0284  ldr      x2, [x8, #0x5f0]
L0285  blr      x9
L0286  ldp      x19, x30, [sp, #0x40]
L0287  ldp      x21, x20, [sp, #0x30]
L0288  ldp      x23, x22, [sp, #0x20]
L0289  ldp      x25, x24, [sp, #0x10]
L0290  add      sp, sp, #0x50
L0291  ret
L0292  mov      w0, #0x162a
L0293  movk     w0, #0x141, lsl #16
L0294  mov      x1, xzr
L0295  bl       G::R@M201
L0296  cbnz     x19, L0280
L0297  bl       ext_0021
L0298  bl       ext_0022
L0299  bl       ext_0023
L0300  mov      x1, xzr
L0301  bl       ext_0024
