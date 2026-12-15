; 31587  C4Game.GiftCommodityCardItem::OnClickClickBtn
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  adrp     x20, ext_0001
L0007  ldrb     w8, [x21, #0x7d9]
L0008  ldr      x20, [x20, #0xb30]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0064
L0011  adrp     x0, ext_0002
L0012  ldr      x0, [x0, #0xb28]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0004
L0015  ldr      x0, [x0, #0x100]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0005
L0018  ldr      x0, [x0, #0xf98]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0006
L0021  ldr      x0, [x0, #0xb80]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0007
L0024  ldr      x0, [x0, #0xb8]
L0025  bl       ext_0003
L0026  adrp     x0, ext_0008
L0027  ldr      x0, [x0, #0x758]
L0028  bl       ext_0003
L0029  adrp     x0, ext_0009
L0030  ldr      x0, [x0, #0xae8]
L0031  bl       ext_0003
L0032  adrp     x0, ext_0004
L0033  ldr      x0, [x0, #0x9d0]
L0034  bl       ext_0003
L0035  adrp     x0, ext_0004
L0036  ldr      x0, [x0, #0x5e0]
L0037  bl       ext_0003
L0038  adrp     x0, ext_0004
L0039  ldr      x0, [x0, #0x9d8]
L0040  bl       ext_0003
L0041  adrp     x0, ext_0010
L0042  ldr      x0, [x0, #0xb58]
L0043  bl       ext_0003
L0044  adrp     x0, ext_0011
L0045  ldr      x0, [x0, #0x948]
L0046  bl       ext_0003
L0047  adrp     x0, ext_0001
L0048  ldr      x0, [x0, #0xb30]
L0049  bl       ext_0003
L0050  adrp     x0, ext_0012
L0051  ldr      x0, [x0, #0x668]
L0052  bl       ext_0003
L0053  adrp     x0, ext_0012
L0054  ldr      x0, [x0, #0x670]
L0055  bl       ext_0003
L0056  adrp     x0, ext_0013
L0057  ldr      x0, [x0, #0x148]
L0058  bl       ext_0003
L0059  adrp     x0, ext_0011
L0060  ldr      x0, [x0, #0x9e0]
L0061  bl       ext_0003
L0062  mov      w8, #1
L0063  strb     w8, [x21, #0x7d9]
L0064  ldr      x0, [x20]
L0065  str      wzr, [sp, #0xc]
L0066  bl       ext_0014
L0067  cbz      x0, L0331
L0068  ldr      w1, [x19, #0x154]
L0069  mov      x2, xzr
L0070  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0071  tbz      w0, #0, L0135
L0072  ldr      x8, [x19, #0x148]
L0073  cbz      x8, L0142
L0074  ldrb     w9, [x19, #0x140]
L0075  cbz      w9, L0148
L0076  ldr      x0, [x8, #0x30]
L0077  mov      x1, xzr
L0078  bl       ItemHelper::CheckAttachDropHeroIsEligible@M8378
L0079  tbz      w0, #0, L0154
L0080  ldr      w8, [x19, #0x150]
L0081  adrp     x22, ext_0009
L0082  ldr      x22, [x22, #0xae8]
L0083  cmp      w8, #2
L0084  b.eq     L0269
L0085  cmp      w8, #1
L0086  b.eq     L0246
L0087  cbnz     w8, L0142
L0088  ldr      w8, [x19, #0x17c]
L0089  cbz      w8, L0285
L0090  adrp     x21, ext_0011
L0091  ldr      x21, [x21, #0x948]
L0092  ldr      x0, [x21]
L0093  bl       ext_0014
L0094  cbz      x0, L0331
L0095  ldr      w1, [x19, #0x17c]
L0096  mov      w2, #1
L0097  mov      w3, wzr
L0098  mov      x4, xzr
L0099  bl       AdDataMgr::IsCanWatchAD@M2792
L0100  tbz      w0, #0, L0285
L0101  adrp     x8, ext_0006
L0102  ldr      x8, [x8, #0xb80]
L0103  ldr      x0, [x8]
L0104  bl       ext_0015
L0105  mov      x1, xzr
L0106  mov      x20, x0
L0107  bl       ext_0016
L0108  ldr      w8, [x19, #0x17c]
L0109  add      x0, sp, #0xc
L0110  mov      x1, xzr
L0111  str      w8, [sp, #0xc]
L0112  bl       ext_0017
L0113  cbz      x20, L0331
L0114  adrp     x8, ext_0011
L0115  ldr      x8, [x8, #0x9e0]
L0116  mov      x2, x0
L0117  mov      x0, x20
L0118  mov      x3, xzr
L0119  ldr      x1, [x8]
L0120  bl       ext_0018
L0121  mov      x0, x20
L0122  mov      x1, xzr
L0123  bl       ext_0019
L0124  ldr      x8, [x21]
L0125  mov      x20, x0
L0126  mov      x0, x8
L0127  bl       ext_0014
L0128  cbz      x0, L0331
L0129  ldr      w1, [x19, #0x17c]
L0130  mov      x2, x20
L0131  mov      w3, wzr
L0132  mov      x4, xzr
L0133  bl       AdDataMgr::ShowAd@M2767
L0134  b        L0142
L0135  mov      x0, xzr
L0136  bl       UISys::get_Mgr@M26000
L0137  cbz      x0, L0331
L0138  mov      w1, #0x547f
L0139  movk     w1, #0x131, lsl #16
L0140  mov      x2, xzr
L0141  bl       UIManager::ShowTipMsg@M307
L0142  ldp      x19, x30, [sp, #0x40]
L0143  ldp      x21, x20, [sp, #0x30]
L0144  ldp      x23, x22, [sp, #0x20]
L0145  ldp      x25, x24, [sp, #0x10]
L0146  ldr      x26, [sp], #0x50
L0147  ret
L0148  mov      x0, xzr
L0149  bl       UISys::get_Mgr@M26000
L0150  cbz      x0, L0331
L0151  mov      w1, #0x1813
L0152  movk     w1, #0x13b, lsl #16
L0153  b        L0140
L0154  adrp     x23, ext_0012
L0155  ldr      x23, [x23, #0x670]
L0156  mov      w0, #0x10f2
L0157  movk     w0, #0x141, lsl #16
L0158  mov      w19, #0x10f2
L0159  mov      x1, xzr
L0160  movk     w19, #0x141, lsl #16
L0161  bl       G::R@M201
L0162  mov      x20, x0
L0163  orr      w0, w19, #1
L0164  mov      x1, xzr
L0165  bl       G::R@M201
L0166  ldr      x8, [x23]
L0167  mov      x21, x0
L0168  ldr      w9, [x8, #0xe0]
L0169  cbnz     w9, L0173
L0170  mov      x0, x8
L0171  bl       ext_0020
L0172  ldr      x8, [x23]
L0173  ldr      x9, [x8, #0xb8]
L0174  adrp     x25, ext_0005
L0175  adrp     x24, ext_0004
L0176  ldr      x22, [x9, #8]
L0177  ldr      x25, [x25, #0xf98]
L0178  ldr      x24, [x24, #0x5e0]
L0179  cbnz     x22, L0201
L0180  adrp     x26, ext_0002
L0181  adrp     x22, ext_0012
L0182  ldr      w9, [x8, #0xe0]
L0183  ldr      x26, [x26, #0xb28]
L0184  ldr      x22, [x22, #0x668]
L0185  cbnz     w9, L0189
L0186  mov      x0, x8
L0187  bl       ext_0020
L0188  ldr      x8, [x23]
L0189  ldr      x8, [x8, #0xb8]
L0190  ldr      x0, [x26]
L0191  ldr      x19, [x8]
L0192  bl       ext_0015
L0193  ldr      x2, [x22]
L0194  mov      x1, x19
L0195  mov      x3, xzr
L0196  mov      x22, x0
L0197  bl       ext_0021
L0198  ldr      x8, [x23]
L0199  ldr      x8, [x8, #0xb8]
L0200  str      x22, [x8, #8]
L0201  ldr      x0, [x25]
L0202  adrp     x23, ext_0004
L0203  ldr      x23, [x23, #0x9d0]
L0204  bl       ext_0015
L0205  mov      x1, x20
L0206  mov      x2, x21
L0207  mov      x3, x22
L0208  mov      x4, xzr
L0209  mov      x19, x0
L0210  bl       CommonButtonTipUIParam::.ctor@M30171
L0211  ldr      x0, [x24]
L0212  ldr      w8, [x0, #0xe0]
L0213  cbnz     w8, L0215
L0214  bl       ext_0020
L0215  ldr      x0, [x23]
L0216  bl       ext_0022
L0217  cbz      x0, L0331
L0218  adrp     x10, ext_0004
L0219  ldr      x8, [x0]
L0220  ldr      x10, [x10, #0x9d8]
L0221  mov      x20, x0
L0222  ldrh     w9, [x8, #0x12e]
L0223  ldr      x1, [x10]
L0224  cbz      x9, L0233
L0225  ldr      x10, [x8, #0xb0]
L0226  add      x10, x10, #8
L0227  ldur     x11, [x10, #-8]
L0228  cmp      x11, x1
L0229  b.eq     L0237
L0230  subs     x9, x9, #1
L0231  add      x10, x10, #0x10
L0232  b.ne     L0227
L0233  mov      w2, #0x1e
L0234  mov      x0, x20
L0235  bl       ext_0023
L0236  b        L0241
L0237  ldr      w9, [x10]
L0238  add      w9, w9, #0x1e
L0239  add      x8, x8, w9, sxtw #4
L0240  add      x0, x8, #0x138
L0241  ldp      x8, x2, [x0]
L0242  mov      x0, x20
L0243  mov      x1, x19
L0244  blr      x8
L0245  b        L0142
L0246  ldr      x8, [x19, #0x148]
L0247  cbz      x8, L0331
L0248  adrp     x9, ext_0008
L0249  ldr      x9, [x9, #0x758]
L0250  ldr      w21, [x8, #0x10]
L0251  ldr      x0, [x9]
L0252  bl       ext_0024
L0253  cbz      x0, L0331
L0254  mov      w1, w21
L0255  mov      x2, xzr
L0256  bl       ShopDataMgr::GetGoodInfo@M10742
L0257  cbz      x0, L0297
L0258  adrp     x8, ext_0007
L0259  ldr      x8, [x8, #0xb8]
L0260  mov      x19, x0
L0261  ldr      x0, [x8]
L0262  bl       ext_0024
L0263  cbz      x0, L0331
L0264  ldr      w1, [x19, #0x14]
L0265  mov      w2, #1
L0266  mov      x3, xzr
L0267  bl       ShopNetMgr::ChargeCheckReq@M10785
L0268  b        L0142
L0269  ldr      x8, [x19, #0x148]
L0270  cbz      x8, L0331
L0271  adrp     x9, ext_0004
L0272  ldr      x9, [x9, #0x100]
L0273  ldp      w20, w21, [x8, #0x28]
L0274  ldr      x0, [x9]
L0275  ldr      w9, [x0, #0xe0]
L0276  cbnz     w9, L0278
L0277  bl       ext_0020
L0278  mov      w2, #1
L0279  mov      w0, w20
L0280  mov      w1, w21
L0281  mov      x3, xzr
L0282  mov      x4, xzr
L0283  bl       ActorHelper::CheckCurrencyEnough@M10
L0284  tbz      w0, #0, L0142
L0285  ldr      x0, [x22]
L0286  bl       ext_0024
L0287  ldr      x8, [x19, #0x148]
L0288  cbz      x8, L0331
L0289  cbz      x0, L0331
L0290  ldr      w1, [x19, #0x154]
L0291  ldr      w3, [x8, #0x18]
L0292  ldr      w2, [x8, #0x24]
L0293  mov      w4, #1
L0294  mov      x5, xzr
L0295  bl       WelfareNetMgr::SendLevelLimitGiftBuyReq@M14593
L0296  b        L0142
L0297  adrp     x19, ext_0010
L0298  adrp     x22, ext_0013
L0299  ldr      x19, [x19, #0xb58]
L0300  ldr      x22, [x22, #0x148]
L0301  bl       UISys::get_Mgr@M26000
L0302  ldr      x8, [x19]
L0303  mov      x19, x0
L0304  mov      w1, #1
L0305  mov      x0, x8
L0306  bl       ext_0025
L0307  mov      x20, x0
L0308  ldr      x0, [x22]
L0309  add      x1, sp, #8
L0310  str      w21, [sp, #8]
L0311  bl       ext_0026
L0312  cbz      x20, L0331
L0313  mov      x21, x0
L0314  cbz      x0, L0320
L0315  ldr      x8, [x20]
L0316  mov      x0, x21
L0317  ldr      x1, [x8, #0x40]
L0318  bl       ext_0027
L0319  cbz      x0, L0333
L0320  ldr      w8, [x20, #0x18]
L0321  cbz      w8, L0332
L0322  str      x21, [x20, #0x20]
L0323  cbz      x19, L0331
L0324  mov      w1, #0xa235
L0325  movk     w1, #0x131, lsl #16
L0326  mov      x0, x19
L0327  mov      x2, x20
L0328  mov      x3, xzr
L0329  bl       UIManager::ShowTipMsg@M308
L0330  b        L0142
L0331  bl       ext_0028
L0332  bl       ext_0029
L0333  bl       ext_0030
L0334  mov      x1, xzr
L0335  bl       ext_0031

; 31591  C4Game.GiftCommodityCardItem::SetValue
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_0000
L0006  ldrb     w8, [x22, #0x7dc]
L0007  mov      w21, w3
L0008  mov      w23, w2
L0009  mov      x20, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xaf8]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0xbf0]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0003
L0019  ldr      x0, [x0, #0xb58]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0x838]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0005
L0025  ldr      x0, [x0, #0x640]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0001
L0028  ldr      x0, [x0, #0xb38]
L0029  bl       ext_0002
L0030  mov      w8, #1
L0031  strb     w8, [x22, #0x7dc]
L0032  tbnz     w21, #0x1f, L0050
L0033  ldrb     w8, [x19, #0x178]
L0034  cbnz     w8, L0050
L0035  ldr      x0, [x19, #0x138]
L0036  cbz      x0, L0181
L0037  adrp     x8, ext_0006
L0038  adrp     x9, ext_0007
L0039  ldr      s0, [x8, #0x1e4]
L0040  ldr      s1, [x9, #0xf2c]
L0041  mov      x1, xzr
L0042  bl       ScrollViewAnimatorMgr::SetAnimeTime@M25897
L0043  ldr      x0, [x19, #0x138]
L0044  cbz      x0, L0181
L0045  mov      w1, w21
L0046  mov      x2, xzr
L0047  bl       ScrollViewAnimatorMgr::PlayAnime@M25892
L0048  mov      w8, #1
L0049  strb     w8, [x19, #0x178]
L0050  ldr      x8, [x19]
L0051  mov      x0, x19
L0052  mov      w1, w23
L0053  ldr      x9, [x8, #0x288]
L0054  ldr      x2, [x8, #0x290]
L0055  blr      x9
L0056  ldr      x8, [x19]
L0057  str      w0, [x19, #0x154]
L0058  mov      x0, x19
L0059  mov      x1, x20
L0060  ldr      x9, [x8, #0x298]
L0061  ldr      x3, [x8, #0x2a0]
L0062  mov      w2, w23
L0063  blr      x9
L0064  mov      w24, w0
L0065  mov      x0, x19
L0066  mov      x1, x20
L0067  mov      w2, w24
L0068  bl       GiftCommodityCardItem::FillData@M31598
L0069  tbz      w0, #0, L0175
L0070  ldr      x8, [x19]
L0071  mov      x0, x19
L0072  mov      w1, w23
L0073  ldr      x9, [x8, #0x2c8]
L0074  ldr      x2, [x8, #0x2d0]
L0075  blr      x9
L0076  ldr      x8, [x19]
L0077  mov      w22, w0
L0078  mov      x0, x19
L0079  mov      w1, w23
L0080  ldr      x9, [x8, #0x2d8]
L0081  ldr      x2, [x8, #0x2e0]
L0082  blr      x9
L0083  ldr      x8, [x19, #0x170]
L0084  mov      x21, x0
L0085  cbz      x8, L0118
L0086  ldr      x8, [x19]
L0087  adrp     x25, ext_0001
L0088  mov      x0, x19
L0089  mov      w1, w23
L0090  ldr      x9, [x8, #0x2a8]
L0091  ldr      x2, [x8, #0x2b0]
L0092  ldr      x25, [x25, #0xaf8]
L0093  blr      x9
L0094  ldr      x8, [x25]
L0095  mov      w23, w0
L0096  mov      x0, x8
L0097  bl       ext_0008
L0098  cbz      x0, L0181
L0099  mov      w1, w23
L0100  mov      x2, xzr
L0101  bl       RedNoteMgr::GetRedNoteItem@M19514
L0102  cbz      x20, L0181
L0103  cbz      x0, L0181
L0104  adrp     x8, ext_0001
L0105  ldr      x8, [x8, #0xb38]
L0106  ldr      w1, [x20, #0x10]
L0107  mov      x3, xzr
L0108  ldr      x2, [x8]
L0109  bl       RedNoteBaseItem::GetDynamicChild@M19481
L0110  ldr      x8, [x19, #0x170]
L0111  cbz      x8, L0181
L0112  mov      x1, x0
L0113  mov      w2, #3
L0114  mov      x0, x8
L0115  mov      x3, xzr
L0116  bl       RedNoteIcon::Bind@M31153
L0117  b        L0119
L0118  cbz      x20, L0181
L0119  adrp     x8, ext_0005
L0120  ldr      x8, [x8, #0x640]
L0121  adrp     x23, ext_0003
L0122  ldr      x23, [x23, #0xb58]
L0123  ldr      w9, [x20, #0x38]
L0124  ldr      x0, [x8]
L0125  adrp     x25, ext_0003
L0126  ldr      x20, [x19, #0xd8]
L0127  ldr      x25, [x25, #0xbf0]
L0128  sub      w8, w9, w24
L0129  bic      w26, w8, w8, asr #31
L0130  bl       ext_0009
L0131  ldr      x8, [x23]
L0132  mov      x23, x0
L0133  mov      w1, #1
L0134  mov      x0, x8
L0135  bl       ext_0010
L0136  mov      x24, x0
L0137  ldr      x0, [x25]
L0138  add      x1, sp, #0xc
L0139  str      w26, [sp, #0xc]
L0140  bl       ext_0011
L0141  cbz      x24, L0181
L0142  mov      x25, x0
L0143  cbz      x0, L0149
L0144  ldr      x8, [x24]
L0145  mov      x0, x25
L0146  ldr      x1, [x8, #0x40]
L0147  bl       ext_0012
L0148  cbz      x0, L0183
L0149  ldr      w8, [x24, #0x18]
L0150  cbz      w8, L0182
L0151  str      x25, [x24, #0x20]
L0152  cbz      x23, L0181
L0153  mov      x0, x23
L0154  mov      w1, w22
L0155  mov      x2, x24
L0156  mov      x3, xzr
L0157  bl       TextConfigMgr::GetText@M19654
L0158  cbz      x20, L0181
L0159  ldr      x8, [x20]
L0160  adrp     x22, ext_0004
L0161  mov      x1, x0
L0162  mov      x0, x20
L0163  ldr      x9, [x8, #0x5e8]
L0164  ldr      x2, [x8, #0x5f0]
L0165  ldr      x22, [x22, #0x838]
L0166  blr      x9
L0167  ldr      x0, [x22]
L0168  bl       ext_0009
L0169  cbz      x0, L0181
L0170  ldr      x1, [x19, #0xb0]
L0171  mov      x2, x21
L0172  mov      w3, wzr
L0173  mov      x4, xzr
L0174  bl       UISpriteHelper::SetSprite@M222
L0175  ldp      x19, x30, [sp, #0x40]
L0176  ldp      x21, x20, [sp, #0x30]
L0177  ldp      x23, x22, [sp, #0x20]
L0178  ldp      x25, x24, [sp, #0x10]
L0179  ldr      x26, [sp], #0x50
L0180  ret
L0181  bl       ext_0013
L0182  bl       ext_0014
L0183  bl       ext_0015
L0184  mov      x1, xzr
L0185  bl       ext_0016

; 31592  C4Game.GiftCommodityCardItem::GetActivityTypeByGiftType
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0x7dd]
L0005  ldr      x21, [x21, #0xbb8]
L0006  mov      w19, w1
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xbb8]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x7dd]
L0013  ldr      x0, [x21]
L0014  bl       ext_0003
L0015  cbz      x0, L0021
L0016  mov      w1, w19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      x2, xzr
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        WelfareDataMgr::GetActivityTypeByGiftType@M14226
L0021  bl       ext_0004

; 31593  C4Game.GiftCommodityCardItem::GetGiftBuyCount
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0x7de]
L0005  ldr      x21, [x21, #0xbb8]
L0006  mov      x19, x1
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xbb8]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x7de]
L0013  ldr      x0, [x21]
L0014  bl       ext_0003
L0015  cbz      x19, L0022
L0016  cbz      x0, L0022
L0017  ldr      w1, [x19, #0x10]
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      x2, xzr
L0020  ldp      x21, x20, [sp], #0x20
L0021  b        WelfareDataMgr::GetBuyCntByGoodsID@M14222
L0022  bl       ext_0004

; 31598  C4Game.GiftCommodityCardItem::FillData
L0000  sub      sp, sp, #0x80
L0001  str      d8, [sp, #0x10]
L0002  stp      x28, x27, [sp, #0x20]
L0003  stp      x26, x25, [sp, #0x30]
L0004  stp      x24, x23, [sp, #0x40]
L0005  stp      x22, x21, [sp, #0x50]
L0006  stp      x20, x19, [sp, #0x60]
L0007  stp      x29, x30, [sp, #0x70]
L0008  adrp     x22, ext_0000
L0009  ldrb     w8, [x22, #0x7e0]
L0010  mov      w21, w2
L0011  mov      x19, x1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0109
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x8c8]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0x318]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0004
L0021  ldr      x0, [x0, #0x760]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0003
L0024  ldr      x0, [x0, #0x930]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0005
L0027  ldr      x0, [x0, #0x1b8]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0006
L0030  ldr      x0, [x0, #0x758]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0007
L0033  ldr      x0, [x0, #0xaf8]
L0034  bl       ext_0002
L0035  adrp     x0, ext_0008
L0036  ldr      x0, [x0, #0xd68]
L0037  bl       ext_0002
L0038  adrp     x0, ext_0009
L0039  ldr      x0, [x0, #0xbf0]
L0040  bl       ext_0002
L0041  adrp     x0, ext_0006
L0042  ldr      x0, [x0, #0x520]
L0043  bl       ext_0002
L0044  adrp     x0, ext_0006
L0045  ldr      x0, [x0, #0x528]
L0046  bl       ext_0002
L0047  adrp     x0, ext_0001
L0048  ldr      x0, [x0, #0x168]
L0049  bl       ext_0002
L0050  adrp     x0, ext_0010
L0051  ldr      x0, [x0, #0x60]
L0052  bl       ext_0002
L0053  adrp     x0, ext_0010
L0054  ldr      x0, [x0, #0x68]
L0055  bl       ext_0002
L0056  adrp     x0, ext_0001
L0057  ldr      x0, [x0, #0x180]
L0058  bl       ext_0002
L0059  adrp     x0, ext_0009
L0060  ldr      x0, [x0, #0xb58]
L0061  bl       ext_0002
L0062  adrp     x0, ext_0009
L0063  ldr      x0, [x0, #0xf90]
L0064  bl       ext_0002
L0065  adrp     x0, ext_0004
L0066  ldr      x0, [x0, #0xe28]
L0067  bl       ext_0002
L0068  adrp     x0, ext_0003
L0069  ldr      x0, [x0, #0x4a8]
L0070  bl       ext_0002
L0071  adrp     x0, ext_0011
L0072  ldr      x0, [x0, #0x948]
L0073  bl       ext_0002
L0074  adrp     x0, ext_0012
L0075  ldr      x0, [x0, #0x838]
L0076  bl       ext_0002
L0077  adrp     x0, ext_0004
L0078  ldr      x0, [x0, #0x640]
L0079  bl       ext_0002
L0080  adrp     x0, ext_0013
L0081  ldr      x0, [x0, #0x678]
L0082  bl       ext_0002
L0083  adrp     x0, ext_0013
L0084  ldr      x0, [x0, #0x680]
L0085  bl       ext_0002
L0086  adrp     x0, ext_0013
L0087  ldr      x0, [x0, #0x688]
L0088  bl       ext_0002
L0089  adrp     x0, ext_0013
L0090  ldr      x0, [x0, #0x690]
L0091  bl       ext_0002
L0092  adrp     x0, ext_0004
L0093  ldr      x0, [x0, #0x708]
L0094  bl       ext_0002
L0095  adrp     x0, ext_0001
L0096  ldr      x0, [x0, #0x8d8]
L0097  bl       ext_0002
L0098  adrp     x0, ext_0001
L0099  ldr      x0, [x0, #0x188]
L0100  bl       ext_0002
L0101  adrp     x0, ext_0014
L0102  ldr      x0, [x0, #0x7f0]
L0103  bl       ext_0002
L0104  adrp     x0, ext_0007
L0105  ldr      x0, [x0, #0xb38]
L0106  bl       ext_0002
L0107  mov      w8, #1
L0108  strb     w8, [x22, #0x7e0]
L0109  str      xzr, [sp, #0x18]
L0110  cbz      x19, L0533
L0111  ldr      x8, [x20, #0x170]
L0112  cbz      x8, L0143
L0113  ldr      x8, [x20]
L0114  ldr      w1, [x19, #0x18]
L0115  adrp     x22, ext_0007
L0116  mov      x0, x20
L0117  ldr      x9, [x8, #0x2a8]
L0118  ldr      x2, [x8, #0x2b0]
L0119  ldr      x22, [x22, #0xaf8]
L0120  blr      x9
L0121  ldr      x8, [x22]
L0122  mov      w22, w0
L0123  mov      x0, x8
L0124  bl       ext_0015
L0125  cbz      x0, L0668
L0126  mov      w1, w22
L0127  mov      x2, xzr
L0128  bl       RedNoteMgr::GetRedNoteItem@M19514
L0129  cbz      x0, L0668
L0130  adrp     x8, ext_0007
L0131  ldr      x8, [x8, #0xb38]
L0132  ldr      w1, [x19, #0x10]
L0133  mov      x3, xzr
L0134  ldr      x2, [x8]
L0135  bl       RedNoteBaseItem::GetDynamicChild@M19481
L0136  ldr      x8, [x20, #0x170]
L0137  cbz      x8, L0668
L0138  mov      x1, x0
L0139  mov      w2, #3
L0140  mov      x0, x8
L0141  mov      x3, xzr
L0142  bl       RedNoteIcon::Bind@M31153
L0143  ldr      x0, [x20, #0xb8]
L0144  str      x19, [x20, #0x148]
L0145  cbz      x0, L0668
L0146  ldr      x8, [x0]
L0147  ldr      x1, [x19, #0x40]
L0148  ldr      x9, [x8, #0x5e8]
L0149  ldr      x2, [x8, #0x5f0]
L0150  blr      x9
L0151  ldr      w8, [x19, #0x14]
L0152  ldr      x0, [x20, #0x118]
L0153  str      wzr, [x20, #0x17c]
L0154  str      w8, [x20, #0x150]
L0155  cbz      x0, L0668
L0156  mov      x1, xzr
L0157  bl       ext_0016
L0158  cbz      x0, L0668
L0159  mov      w1, wzr
L0160  mov      x2, xzr
L0161  bl       ext_0017
L0162  ldr      x0, [x20, #0xe0]
L0163  cbz      x0, L0668
L0164  mov      x1, xzr
L0165  bl       ext_0018
L0166  cbz      x0, L0668
L0167  mov      w1, #1
L0168  mov      x2, xzr
L0169  bl       ext_0017
L0170  ldr      x0, [x20, #0xe8]
L0171  cbz      x0, L0668
L0172  mov      x1, xzr
L0173  bl       ext_0018
L0174  cbz      x0, L0668
L0175  adrp     x23, ext_0004
L0176  ldr      x23, [x23, #0x708]
L0177  mov      w1, wzr
L0178  mov      x2, xzr
L0179  bl       ext_0017
L0180  ldr      w8, [x19, #0x14]
L0181  cmp      w8, #2
L0182  b.eq     L0277
L0183  adrp     x24, ext_0004
L0184  ldr      x24, [x24, #0x640]
L0185  cmp      w8, #1
L0186  b.eq     L0197
L0187  cbnz     w8, L0393
L0188  ldr      w8, [x20, #0x154]
L0189  cmp      w8, #0x29
L0190  b.le     L0320
L0191  cmp      w8, #0x2a
L0192  b.eq     L0330
L0193  cmp      w8, #0xe6
L0194  b.ne     L0326
L0195  mov      w8, #0x2f
L0196  b        L0333
L0197  adrp     x8, ext_0006
L0198  ldr      x8, [x8, #0x758]
L0199  ldr      w22, [x19, #0x10]
L0200  ldr      x0, [x8]
L0201  bl       ext_0015
L0202  cbz      x0, L0668
L0203  mov      w1, w22
L0204  mov      x2, xzr
L0205  bl       ShopDataMgr::GetGoodInfo@M10742
L0206  cbz      x0, L0393
L0207  mov      x22, x0
L0208  ldr      x0, [x23]
L0209  adrp     x27, ext_0009
L0210  adrp     x26, ext_0009
L0211  ldr      w23, [x22, #0x58]
L0212  ldr      w8, [x0, #0xe0]
L0213  ldr      x27, [x27, #0xb58]
L0214  ldr      x26, [x26, #0xbf0]
L0215  cbnz     w8, L0217
L0216  bl       ext_0019
L0217  mov      w0, w23
L0218  mov      x1, xzr
L0219  bl       UICommonCfg::GetDYDiamondCnt@M22327
L0220  ldr      x8, [x24]
L0221  mov      w25, w0
L0222  mov      x0, x8
L0223  bl       ext_0020
L0224  ldr      x8, [x27]
L0225  mov      x23, x0
L0226  mov      w1, #1
L0227  mov      x0, x8
L0228  bl       ext_0021
L0229  mov      x24, x0
L0230  ldr      x0, [x26]
L0231  add      x1, sp, #0xc
L0232  str      w25, [sp, #0xc]
L0233  bl       ext_0022
L0234  cbz      x24, L0668
L0235  mov      x25, x0
L0236  cbz      x0, L0242
L0237  ldr      x8, [x24]
L0238  mov      x0, x25
L0239  ldr      x1, [x8, #0x40]
L0240  bl       ext_0023
L0241  cbz      x0, L0734
L0242  ldr      w8, [x24, #0x18]
L0243  cbz      w8, L0733
L0244  str      x25, [x24, #0x20]
L0245  cbz      x23, L0668
L0246  adrp     x25, ext_0004
L0247  ldr      x25, [x25, #0x760]
L0248  mov      w1, #0x8867
L0249  movk     w1, #0x134, lsl #16
L0250  mov      x0, x23
L0251  mov      x2, x24
L0252  mov      x3, xzr
L0253  bl       TextConfigMgr::GetText@M19654
L0254  ldr      x8, [x25]
L0255  str      x0, [sp, #0x18]
L0256  mov      x0, x8
L0257  bl       ext_0024
L0258  cbz      x0, L0668
L0259  ldp      x2, x3, [x22, #0x88]
L0260  add      x1, sp, #0x18
L0261  mov      x4, xzr
L0262  bl       LocalizationManager::GetMoneyShowText@M19542
L0263  ldr      x0, [x20, #0xe0]
L0264  cbz      x0, L0668
L0265  ldr      x8, [x0]
L0266  ldr      x1, [sp, #0x18]
L0267  ldr      x9, [x8, #0x5e8]
L0268  ldr      x2, [x8, #0x5f0]
L0269  blr      x9
L0270  ldr      x0, [x20, #0xe0]
L0271  fmov     s0, wzr
L0272  fmov     s1, wzr
L0273  mov      x1, xzr
L0274  mov      x2, xzr
L0275  bl       UICommonCfg::CreateDYDiamond@M22326
L0276  b        L0393
L0277  adrp     x8, ext_0012
L0278  ldr      x8, [x8, #0x838]
L0279  ldr      x0, [x8]
L0280  bl       ext_0020
L0281  ldr      x8, [x23]
L0282  ldr      x22, [x20, #0xe8]
L0283  ldr      w24, [x19, #0x28]
L0284  mov      x23, x0
L0285  ldr      w9, [x8, #0xe0]
L0286  cbnz     w9, L0289
L0287  mov      x0, x8
L0288  bl       ext_0019
L0289  mov      w0, w24
L0290  mov      w1, wzr
L0291  mov      x2, xzr
L0292  bl       UICommonCfg::GetCurrencyIconName@M22330
L0293  cbz      x23, L0668
L0294  mov      x2, x0
L0295  mov      x0, x23
L0296  mov      x1, x22
L0297  mov      w3, wzr
L0298  mov      x4, xzr
L0299  bl       UISpriteHelper::SetSprite@M222
L0300  ldr      x22, [x20, #0xe0]
L0301  add      x0, x19, #0x2c
L0302  mov      x1, xzr
L0303  bl       ext_0025
L0304  cbz      x22, L0668
L0305  ldr      x8, [x22]
L0306  mov      x1, x0
L0307  mov      x0, x22
L0308  ldr      x9, [x8, #0x5e8]
L0309  ldr      x2, [x8, #0x5f0]
L0310  blr      x9
L0311  ldr      x0, [x20, #0xe8]
L0312  cbz      x0, L0668
L0313  mov      x1, xzr
L0314  bl       ext_0018
L0315  cbz      x0, L0668
L0316  mov      w1, #1
L0317  mov      x2, xzr
L0318  bl       ext_0017
L0319  b        L0393
L0320  cmp      w8, #8
L0321  b.eq     L0332
L0322  cmp      w8, #0x29
L0323  b.ne     L0326
L0324  mov      w8, #0xd
L0325  b        L0333
L0326  ldr      w8, [x20, #0x17c]
L0327  cbnz     w8, L0334
L0328  mov      w22, wzr
L0329  b        L0343
L0330  mov      w8, #0xe
L0331  b        L0333
L0332  mov      w8, #0xc
L0333  str      w8, [x20, #0x17c]
L0334  adrp     x8, ext_0011
L0335  ldr      x8, [x8, #0x948]
L0336  ldr      x0, [x8]
L0337  bl       ext_0020
L0338  cbz      x0, L0668
L0339  ldr      w1, [x20, #0x17c]
L0340  mov      x2, xzr
L0341  bl       AdDataMgr::CanShowAd@M2780
L0342  mov      w22, w0
L0343  ldr      x0, [x20, #0x118]
L0344  cbz      x0, L0668
L0345  mov      x1, xzr
L0346  bl       ext_0016
L0347  cbz      x0, L0668
L0348  and      w1, w22, #1
L0349  mov      x2, xzr
L0350  bl       ext_0017
L0351  ldr      x0, [x20, #0xe0]
L0352  cbz      x0, L0668
L0353  mov      x1, xzr
L0354  bl       ext_0018
L0355  cbz      x0, L0668
L0356  mvn      w8, w22
L0357  and      w1, w8, #1
L0358  mov      x2, xzr
L0359  bl       ext_0017
L0360  ldr      x0, [x24]
L0361  ldr      x23, [x20, #0xe0]
L0362  bl       ext_0020
L0363  cbz      x0, L0668
L0364  mov      w1, #0x15e4
L0365  movk     w1, #0x141, lsl #16
L0366  mov      x2, xzr
L0367  bl       TextConfigMgr::GetText@M19652
L0368  cbz      x23, L0668
L0369  ldr      x8, [x23]
L0370  mov      x1, x0
L0371  mov      x0, x23
L0372  ldr      x9, [x8, #0x5e8]
L0373  ldr      x2, [x8, #0x5f0]
L0374  blr      x9
L0375  tbz      w22, #0, L0393
L0376  adrp     x8, ext_0003
L0377  ldr      x8, [x8, #0x318]
L0378  ldr      x8, [x8]
L0379  ldr      x8, [x8, #0xb8]
L0380  ldr      w8, [x8, #0x2c]
L0381  cmp      w8, #5
L0382  b.ne     L0393
L0383  ldr      x0, [x20, #0x118]
L0384  cbz      x0, L0668
L0385  adrp     x8, ext_0008
L0386  ldr      x8, [x8, #0xd68]
L0387  ldr      x1, [x8]
L0388  bl       ext_0026
L0389  cbz      x0, L0668
L0390  mov      w1, #1
L0391  mov      x2, xzr
L0392  bl       ext_0027
L0393  adrp     x22, ext_0005
L0394  ldr      x22, [x22, #0x1b8]
L0395  mov      x0, x20
L0396  mov      w1, w21
L0397  mov      x2, x19
L0398  bl       GiftCommodityCardItem::SetGoodsSaleStatus@M31599
L0399  ldr      x0, [x22]
L0400  bl       ext_0015
L0401  cbz      x0, L0668
L0402  mov      x1, xzr
L0403  bl       NewServerRevelryDataMgr::GetActivityDay@M13685
L0404  ldrb     w9, [x20, #0x140]
L0405  ldr      x8, [x20, #0x128]
L0406  cbz      w9, L0412
L0407  ldrsw    x9, [x19, #0x60]
L0408  cmp      x9, w0, uxtw
L0409  cset     w1, lt
L0410  cbnz     x8, L0414
L0411  b        L0668
L0412  mov      w1, wzr
L0413  cbz      x8, L0668
L0414  mov      x0, x8
L0415  mov      x2, xzr
L0416  bl       ext_0017
L0417  ldr      x8, [x20, #0x160]
L0418  cbz      x8, L0668
L0419  ldp      w2, w9, [x8, #0x18]
L0420  add      w9, w9, #1
L0421  cmp      w2, #1
L0422  stp      wzr, w9, [x8, #0x18]
L0423  b.lt     L0428
L0424  ldr      x0, [x8, #0x10]
L0425  mov      w1, wzr
L0426  mov      x3, xzr
L0427  bl       ext_0028
L0428  ldr      x0, [x20, #0x168]
L0429  cbz      x0, L0433
L0430  mov      x1, xzr
L0431  bl       UIWindowBase::Destroy@M22518
L0432  str      xzr, [x20, #0x168]
L0433  ldr      x8, [x19, #0x30]
L0434  cbz      x8, L0533
L0435  adrp     x25, ext_0013
L0436  adrp     x29, ext_0004
L0437  adrp     x27, ext_0001
L0438  adrp     x28, ext_0001
L0439  adrp     x26, ext_0006
L0440  ldr      x25, [x25, #0x680]
L0441  ldr      x29, [x29, #0xe28]
L0442  ldr      x27, [x27, #0x8c8]
L0443  ldr      x28, [x28, #0x8d8]
L0444  ldr      x26, [x26, #0x520]
L0445  mov      w21, wzr
L0446  ldr      w8, [x8, #0x10]
L0447  cmp      w21, w8
L0448  b.ge     L0535
L0449  ldr      x0, [x25]
L0450  bl       ext_0029
L0451  mov      x1, xzr
L0452  mov      x22, x0
L0453  bl       ext_0030
L0454  ldr      x0, [x29]
L0455  ldr      x23, [x19, #0x30]
L0456  ldr      w8, [x0, #0xe0]
L0457  cbnz     w8, L0459
L0458  bl       ext_0019
L0459  mov      w2, #1
L0460  mov      x0, x23
L0461  mov      w1, w21
L0462  mov      x3, xzr
L0463  bl       ProtoUtil::GetAwardItemByIdx@M19375
L0464  cbz      x22, L0668
L0465  mov      x1, x0
L0466  str      x0, [x22, #0x10]
L0467  cbz      x0, L0668
L0468  ldr      w8, [x19, #0x58]
L0469  ldrsw    x9, [x1, #0x14]
L0470  cmp      x8, x9
L0471  b.ne     L0474
L0472  ldr      x8, [x20, #0x168]
L0473  cbz      x8, L0496
L0474  ldr      x0, [x20, #0x160]
L0475  cbz      x0, L0668
L0476  ldr      w10, [x0, #0x1c]
L0477  ldr      x8, [x0, #0x10]
L0478  ldr      x9, [x26]
L0479  add      w10, w10, #1
L0480  str      w10, [x0, #0x1c]
L0481  cbz      x8, L0668
L0482  ldrsw    x10, [x0, #0x18]
L0483  ldr      w11, [x8, #0x18]
L0484  cmp      w10, w11
L0485  b.hs     L0491
L0486  add      w9, w10, #1
L0487  add      x8, x8, x10, lsl #3
L0488  str      w9, [x0, #0x18]
L0489  str      x1, [x8, #0x20]
L0490  b        L0529
L0491  ldr      x8, [x9, #0x20]
L0492  ldr      x8, [x8, #0xc0]
L0493  ldr      x2, [x8, #0x70]
L0494  bl       ext_0031
L0495  b        L0529
L0496  adrp     x8, ext_0014
L0497  ldr      x1, [x20, #0xc8]
L0498  ldr      x8, [x8, #0x7f0]
L0499  mov      w2, #1
L0500  mov      x0, x20
L0501  ldr      x3, [x8]
L0502  bl       ext_0032
L0503  str      x0, [x20, #0x168]
L0504  cbz      x0, L0668
L0505  ldr      x1, [x22, #0x10]
L0506  mov      w2, #1
L0507  mov      w3, #1
L0508  mov      w4, wzr
L0509  mov      x5, xzr
L0510  bl       RewardItemNew::InitItem@M31326
L0511  ldr      x0, [x27]
L0512  ldr      x23, [x20, #0x168]
L0513  bl       ext_0029
L0514  adrp     x8, ext_0013
L0515  ldr      x8, [x8, #0x678]
L0516  mov      x1, x22
L0517  mov      x3, xzr
L0518  mov      x24, x0
L0519  ldr      x2, [x8]
L0520  bl       ext_0033
L0521  cbz      x23, L0668
L0522  ldr      x5, [x28]
L0523  mov      x0, x23
L0524  mov      x1, x24
L0525  mov      x2, xzr
L0526  mov      x3, xzr
L0527  mov      x4, xzr
L0528  bl       ext_0034
L0529  ldr      x8, [x19, #0x30]
L0530  add      w21, w21, #1
L0531  cbnz     x8, L0446
L0532  b        L0668
L0533  mov      w0, wzr
L0534  b        L0724
L0535  ldr      x8, [x20, #0xc8]
L0536  cbz      x8, L0544
L0537  adrp     x9, ext_0003
L0538  ldr      x9, [x9, #0x4a8]
L0539  ldr      x10, [x8]
L0540  ldr      x9, [x9]
L0541  cmp      x10, x9
L0542  csel     x21, x8, xzr, eq
L0543  b        L0545
L0544  mov      x21, xzr
L0545  adrp     x8, ext_0009
L0546  ldr      x8, [x8, #0xf90]
L0547  ldr      x0, [x8]
L0548  ldr      w8, [x0, #0xe0]
L0549  cbnz     w8, L0551
L0550  bl       ext_0019
L0551  mov      x0, x21
L0552  mov      x1, xzr
L0553  mov      x2, xzr
L0554  bl       ext_0035
L0555  tbz      w0, #0, L0571
L0556  ldr      x8, [x20, #0x160]
L0557  cbz      x8, L0668
L0558  ldr      w8, [x8, #0x18]
L0559  cmp      w8, #0
L0560  b.le     L0565
L0561  cbz      x21, L0668
L0562  adrp     x8, ext_0036
L0563  ldr      s1, [x8, #0x8e8]
L0564  b        L0567
L0565  cbz      x21, L0668
L0566  fmov     s1, #10.00000000
L0567  fmov     s0, wzr
L0568  mov      x0, x21
L0569  mov      x1, xzr
L0570  bl       ext_0037
L0571  ldr      x0, [x20, #0xd0]
L0572  cbz      x0, L0668
L0573  mov      x1, xzr
L0574  bl       ext_0018
L0575  cbz      x0, L0668
L0576  mov      w1, #1
L0577  mov      x2, xzr
L0578  bl       ext_0017
L0579  ldr      x8, [x20, #0x160]
L0580  cbz      x8, L0668
L0581  ldr      w2, [x8, #0x18]
L0582  adrp     x8, ext_0001
L0583  ldr      x1, [x20, #0x158]
L0584  ldr      x3, [x20, #0xd0]
L0585  ldr      x8, [x8, #0x188]
L0586  mov      x0, x20
L0587  mov      x4, xzr
L0588  ldr      x5, [x8]
L0589  bl       ext_0038
L0590  ldr      x8, [x20, #0x158]
L0591  cbz      x8, L0668
L0592  adrp     x22, ext_0003
L0593  ldr      x22, [x22, #0xb0]
L0594  mov      w21, wzr
L0595  mov      w26, #1
L0596  adrp     x29, ext_0039
L0597  fmov     s8, #0.50000000
L0598  ldr      w8, [x8, #0x18]
L0599  cmp      w21, w8
L0600  b.ge     L0669
L0601  adrp     x8, ext_0013
L0602  ldr      x8, [x8, #0x690]
L0603  ldr      x0, [x8]
L0604  bl       ext_0029
L0605  mov      x1, xzr
L0606  mov      x23, x0
L0607  bl       ext_0030
L0608  ldr      x0, [x20, #0x160]
L0609  cbz      x0, L0668
L0610  adrp     x8, ext_0010
L0611  ldr      x8, [x8, #0x68]
L0612  mov      w1, w21
L0613  ldr      x2, [x8]
L0614  bl       ext_0040
L0615  cbz      x23, L0668
L0616  str      x0, [x23, #0x10]
L0617  ldr      x0, [x20, #0x158]
L0618  cbz      x0, L0668
L0619  adrp     x8, ext_0001
L0620  ldr      x8, [x8, #0x180]
L0621  mov      w1, w21
L0622  ldr      x2, [x8]
L0623  bl       ext_0040
L0624  cbz      x0, L0668
L0625  ldr      x1, [x23, #0x10]
L0626  mov      w2, #1
L0627  mov      w3, #1
L0628  mov      w4, wzr
L0629  mov      x5, xzr
L0630  mov      x24, x0
L0631  bl       RewardItemNew::InitItem@M31326
L0632  ldr      x0, [x27]
L0633  bl       ext_0029
L0634  adrp     x8, ext_0013
L0635  ldr      x8, [x8, #0x688]
L0636  mov      x1, x23
L0637  mov      x3, xzr
L0638  mov      x25, x0
L0639  ldr      x2, [x8]
L0640  bl       ext_0033
L0641  ldr      x5, [x28]
L0642  mov      x0, x24
L0643  mov      x1, x25
L0644  mov      x2, xzr
L0645  mov      x3, xzr
L0646  mov      x4, xzr
L0647  bl       ext_0034
L0648  ldrb     w8, [x29, #0x9aa]
L0649  ldr      x23, [x24, #0x18]
L0650  cbnz     w8, L0654
L0651  mov      x0, x22
L0652  bl       ext_0002
L0653  strb     w26, [x29, #0x9aa]
L0654  cbz      x23, L0668
L0655  ldr      x8, [x22]
L0656  mov      x0, x23
L0657  mov      x1, xzr
L0658  ldr      x8, [x8, #0xb8]
L0659  ldp      s0, s1, [x8, #0xc]
L0660  ldr      s2, [x8, #0x14]
L0661  fmul     s0, s0, s8
L0662  fmul     s1, s1, s8
L0663  fmul     s2, s2, s8
L0664  bl       ext_0041
L0665  ldr      x8, [x20, #0x158]
L0666  add      w21, w21, #1
L0667  cbnz     x8, L0598
L0668  bl       ext_0042
L0669  mov      x21, x19
L0670  ldr      s0, [x21, #0x50]!
L0671  fcmp     s0, #0.0
L0672  b.le     L0677
L0673  ldrb     w8, [x20, #0x140]
L0674  cmp      w8, #0
L0675  cset     w22, ne
L0676  b        L0678
L0677  mov      w22, wzr
L0678  ldr      x0, [x20, #0xf0]
L0679  cbz      x0, L0668
L0680  mov      w1, w22
L0681  mov      x2, xzr
L0682  bl       ext_0017
L0683  cbz      w22, L0704
L0684  adrp     x8, ext_0003
L0685  ldr      x8, [x8, #0x930]
L0686  ldr      x22, [x20, #0xf8]
L0687  ldr      x0, [x8]
L0688  ldr      w8, [x0, #0xe0]
L0689  cbnz     w8, L0691
L0690  bl       ext_0019
L0691  mov      x0, xzr
L0692  bl       ext_0043
L0693  mov      x1, x0
L0694  mov      x0, x21
L0695  mov      x2, xzr
L0696  bl       ext_0044
L0697  cbz      x22, L0668
L0698  ldr      x8, [x22]
L0699  mov      x1, x0
L0700  mov      x0, x22
L0701  ldr      x9, [x8, #0x5e8]
L0702  ldr      x2, [x8, #0x5f0]
L0703  blr      x9
L0704  ldr      x0, [x19, #0x48]
L0705  mov      x1, xzr
L0706  bl       ext_0045
L0707  ldr      x8, [x20, #0x100]
L0708  cbz      x8, L0668
L0709  mvn      w9, w0
L0710  mov      w21, w0
L0711  and      w1, w9, #1
L0712  mov      x0, x8
L0713  mov      x2, xzr
L0714  bl       ext_0017
L0715  tbnz     w21, #0, L0723
L0716  ldr      x0, [x20, #0x108]
L0717  cbz      x0, L0668
L0718  ldr      x8, [x0]
L0719  ldr      x1, [x19, #0x48]
L0720  ldr      x9, [x8, #0x5e8]
L0721  ldr      x2, [x8, #0x5f0]
L0722  blr      x9
L0723  mov      w0, #1
L0724  ldp      x29, x30, [sp, #0x70]
L0725  ldp      x20, x19, [sp, #0x60]
L0726  ldp      x22, x21, [sp, #0x50]
L0727  ldp      x24, x23, [sp, #0x40]
L0728  ldp      x26, x25, [sp, #0x30]
L0729  ldp      x28, x27, [sp, #0x20]
L0730  ldr      d8, [sp, #0x10]
L0731  add      sp, sp, #0x80
L0732  ret
L0733  bl       ext_0046
L0734  bl       ext_0047
L0735  mov      x1, xzr
L0736  bl       ext_0048

; 31599  C4Game.GiftCommodityCardItem::SetGoodsSaleStatus
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  ldrb     w8, [x22, #0x7e1]
L0005  mov      x21, x2
L0006  mov      w20, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x948]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0x7e1]
L0014  ldr      w8, [x19, #0x17c]
L0015  cbz      w8, L0034
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0x948]
L0018  ldr      x0, [x8]
L0019  bl       ext_0003
L0020  cbz      x0, L0055
L0021  ldr      w1, [x19, #0x17c]
L0022  mov      w2, #1
L0023  mov      w3, wzr
L0024  mov      x4, xzr
L0025  bl       AdDataMgr::IsCanWatchAD@M2792
L0026  tbz      w0, #0, L0039
L0027  cbz      x21, L0055
L0028  ldr      w8, [x21, #0x38]
L0029  cmp      w8, w20
L0030  b.ls     L0040
L0031  mov      w8, #1
L0032  cbnz     x19, L0044
L0033  b        L0055
L0034  cbz      x21, L0055
L0035  ldr      w8, [x21, #0x38]
L0036  cmp      w8, w20
L0037  cset     w8, hi
L0038  b        L0044
L0039  cbz      x21, L0055
L0040  ldr      w8, [x21, #0x38]
L0041  cmp      w8, w20
L0042  cset     w8, hi
L0043  cbz      x19, L0055
L0044  ldr      x0, [x19, #0x120]
L0045  strb     w8, [x19, #0x140]
L0046  cbz      x0, L0055
L0047  ldrb     w8, [x19, #0x140]
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  mov      x2, xzr
L0051  cmp      w8, #0
L0052  cset     w1, eq
L0053  ldr      x22, [sp], #0x30
L0054  b        ext_0004
L0055  bl       ext_0005
