; 48027  C4Game.SevenDaySignInPage::OnPageShowed
L0000  cmp      w2, #5
L0001  cset     w8, eq
L0002  strb     w8, [x0, #0x138]
L0003  b        SevenDaySignInPage::RefreshSevenDaySignIn@M48030

; 48030  C4Game.SevenDaySignInPage::RefreshSevenDaySignIn
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x22, ext_0000
L0007  adrp     x20, ext_0001
L0008  adrp     x21, ext_0001
L0009  adrp     x25, ext_0002
L0010  ldrb     w8, [x22, #0xeba]
L0011  ldr      x20, [x20, #0x828]
L0012  ldr      x21, [x21, #0x830]
L0013  ldr      x25, [x25, #0x838]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0066
L0016  adrp     x0, ext_0003
L0017  ldr      x0, [x0, #0x518]
L0018  bl       ext_0004
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0x838]
L0021  bl       ext_0004
L0022  adrp     x0, ext_0003
L0023  ldr      x0, [x0, #0x528]
L0024  bl       ext_0004
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0x840]
L0027  bl       ext_0004
L0028  adrp     x0, ext_0003
L0029  ldr      x0, [x0, #0x530]
L0030  bl       ext_0004
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0x848]
L0033  bl       ext_0004
L0034  adrp     x0, ext_0005
L0035  ldr      x0, [x0, #0xe28]
L0036  bl       ext_0004
L0037  adrp     x0, ext_0002
L0038  ldr      x0, [x0, #0x838]
L0039  bl       ext_0004
L0040  adrp     x0, ext_0005
L0041  ldr      x0, [x0, #0x118]
L0042  bl       ext_0004
L0043  adrp     x0, ext_0005
L0044  ldr      x0, [x0, #0x708]
L0045  bl       ext_0004
L0046  adrp     x0, ext_0001
L0047  ldr      x0, [x0, #0x850]
L0048  bl       ext_0004
L0049  adrp     x0, ext_0001
L0050  ldr      x0, [x0, #0x858]
L0051  bl       ext_0004
L0052  adrp     x0, ext_0001
L0053  ldr      x0, [x0, #0x828]
L0054  bl       ext_0004
L0055  adrp     x0, ext_0001
L0056  ldr      x0, [x0, #0x830]
L0057  bl       ext_0004
L0058  adrp     x0, ext_0001
L0059  ldr      x0, [x0, #0x860]
L0060  bl       ext_0004
L0061  adrp     x0, ext_0001
L0062  ldr      x0, [x0, #0x868]
L0063  bl       ext_0004
L0064  mov      w8, #1
L0065  strb     w8, [x22, #0xeba]
L0066  ldr      x0, [x25]
L0067  ldrb     w22, [x19, #0x138]
L0068  ldr      x20, [x20]
L0069  ldr      x21, [x21]
L0070  bl       ext_0006
L0071  cbz      x0, L0347
L0072  adrp     x23, ext_0001
L0073  ldr      x23, [x23, #0x860]
L0074  ldr      x1, [x19, #0xc0]
L0075  adrp     x24, ext_0001
L0076  ldr      x24, [x24, #0x868]
L0077  cmp      w22, #0
L0078  csel     x2, x20, x21, eq
L0079  mov      w3, wzr
L0080  mov      x4, xzr
L0081  bl       UISpriteHelper::SetSprite@M222
L0082  ldr      x0, [x25]
L0083  ldrb     w20, [x19, #0x138]
L0084  ldr      x21, [x23]
L0085  ldr      x22, [x24]
L0086  bl       ext_0006
L0087  cbz      x0, L0347
L0088  ldr      x1, [x19, #0xc8]
L0089  cmp      w20, #0
L0090  csel     x2, x21, x22, eq
L0091  mov      w3, #1
L0092  mov      x4, xzr
L0093  bl       UISpriteHelper::SetSprite@M222
L0094  ldr      x0, [x19, #0xf8]
L0095  cbz      x0, L0347
L0096  ldrb     w1, [x19, #0x138]
L0097  mov      x2, xzr
L0098  bl       ext_0007
L0099  ldr      x0, [x19, #0xd8]
L0100  cbz      x0, L0347
L0101  ldrb     w1, [x19, #0x138]
L0102  adrp     x21, ext_0003
L0103  ldr      x21, [x21, #0x518]
L0104  mov      x2, xzr
L0105  bl       ext_0007
L0106  ldr      x0, [x21]
L0107  ldrb     w20, [x19, #0x138]
L0108  bl       ext_0008
L0109  cbz      x0, L0347
L0110  adrp     x8, ext_0001
L0111  adrp     x27, ext_0001
L0112  adrp     x28, ext_0001
L0113  ldr      x8, [x8, #0x850]
L0114  ldr      x27, [x27, #0x858]
L0115  ldr      x28, [x28, #0x840]
L0116  cbz      w20, L0210
L0117  ldr      x20, [x0, #0x20]
L0118  cbz      x20, L0252
L0119  ldr      w29, [x20, #0x18]
L0120  subs     w21, w29, #1
L0121  b.lt     L0252
L0122  ldr      x1, [x19, #0x130]
L0123  ldp      x3, x4, [x19, #0xe0]
L0124  ldr      x5, [x8]
L0125  adrp     x26, ext_0003
L0126  ldr      x26, [x26, #0x530]
L0127  mov      x0, x19
L0128  mov      w2, w21
L0129  bl       ext_0009
L0130  cmp      w21, #1
L0131  b.lt     L0153
L0132  mov      w22, #1
L0133  ldr      x0, [x19, #0x130]
L0134  cbz      x0, L0347
L0135  ldr      x2, [x28]
L0136  sub      w24, w22, #1
L0137  mov      w1, w24
L0138  bl       ext_0010
L0139  ldr      x2, [x26]
L0140  mov      x23, x0
L0141  mov      x0, x20
L0142  mov      w1, w24
L0143  bl       ext_0010
L0144  cbz      x0, L0347
L0145  cbz      x23, L0347
L0146  ldr      x2, [x0, #0x18]
L0147  mov      x0, x23
L0148  mov      w1, w22
L0149  bl       DaySignInItem::InitNoviceSevenDaySignInDta@M48043
L0150  add      w22, w22, #1
L0151  cmp      w29, w22
L0152  b.ne     L0133
L0153  ldr      x8, [x19, #0x128]
L0154  cbnz     x8, L0161
L0155  ldr      x1, [x19, #0xf0]
L0156  ldr      x3, [x27]
L0157  mov      w2, #1
L0158  mov      x0, x19
L0159  bl       ext_0011
L0160  str      x0, [x19, #0x128]
L0161  ldr      x2, [x26]
L0162  mov      x0, x20
L0163  mov      w1, w21
L0164  bl       ext_0010
L0165  cbz      x0, L0347
L0166  mov      x8, x0
L0167  ldr      x0, [x19, #0x128]
L0168  cbz      x0, L0347
L0169  ldr      x2, [x8, #0x18]
L0170  mov      w1, #7
L0171  bl       DaySignInItem::InitNoviceSevenDaySignInDta@M48043
L0172  ldr      w8, [x20, #0x18]
L0173  cmp      w8, #1
L0174  b.lt     L0275
L0175  adrp     x27, ext_0005
L0176  adrp     x24, ext_0005
L0177  adrp     x23, ext_0005
L0178  ldr      x27, [x27, #0xe28]
L0179  ldr      x24, [x24, #0x118]
L0180  ldr      x23, [x23, #0x708]
L0181  mov      w21, wzr
L0182  ldr      x2, [x26]
L0183  mov      x0, x20
L0184  mov      w1, w21
L0185  bl       ext_0010
L0186  cbz      x0, L0347
L0187  ldr      x22, [x0, #0x18]
L0188  cbz      x22, L0205
L0189  ldr      w8, [x22, #0x10]
L0190  cmp      w8, #1
L0191  b.lt     L0205
L0192  ldr      x0, [x27]
L0193  ldr      w8, [x0, #0xe0]
L0194  cbnz     w8, L0196
L0195  bl       ext_0012
L0196  mov      w2, #1
L0197  mov      x0, x22
L0198  mov      w1, wzr
L0199  mov      x3, xzr
L0200  bl       ProtoUtil::GetAwardItemByIdx@M19375
L0201  cbz      x0, L0347
L0202  ldr      w8, [x0, #0x10]
L0203  cmp      w8, #5
L0204  b.eq     L0283
L0205  ldr      w8, [x20, #0x18]
L0206  add      w21, w21, #1
L0207  cmp      w21, w8
L0208  b.lt     L0182
L0209  b        L0275
L0210  ldr      x20, [x0, #0x10]
L0211  cbz      x20, L0252
L0212  ldr      w26, [x20, #0x18]
L0213  subs     w21, w26, #1
L0214  b.lt     L0252
L0215  ldr      x1, [x19, #0x130]
L0216  ldp      x3, x4, [x19, #0xe0]
L0217  ldr      x5, [x8]
L0218  adrp     x25, ext_0001
L0219  ldr      x25, [x25, #0x848]
L0220  mov      x0, x19
L0221  mov      w2, w21
L0222  bl       ext_0009
L0223  cmp      w21, #1
L0224  b.lt     L0245
L0225  mov      w22, #1
L0226  ldr      x0, [x19, #0x130]
L0227  cbz      x0, L0347
L0228  ldr      x2, [x28]
L0229  sub      w24, w22, #1
L0230  mov      w1, w24
L0231  bl       ext_0010
L0232  ldr      x2, [x25]
L0233  mov      x23, x0
L0234  mov      x0, x20
L0235  mov      w1, w24
L0236  bl       ext_0010
L0237  cbz      x23, L0347
L0238  mov      x2, x0
L0239  mov      x0, x23
L0240  mov      w1, w22
L0241  bl       DaySignInItem::InitSevenDaySignInDta@M48045
L0242  add      w22, w22, #1
L0243  cmp      w26, w22
L0244  b.ne     L0226
L0245  ldr      x22, [x19, #0x128]
L0246  cbz      x22, L0259
L0247  ldr      x2, [x25]
L0248  mov      x0, x20
L0249  mov      w1, w21
L0250  bl       ext_0010
L0251  b        L0271
L0252  ldp      x29, x30, [sp, #0x50]
L0253  ldp      x20, x19, [sp, #0x40]
L0254  ldp      x22, x21, [sp, #0x30]
L0255  ldp      x24, x23, [sp, #0x20]
L0256  ldp      x26, x25, [sp, #0x10]
L0257  ldp      x28, x27, [sp], #0x60
L0258  ret
L0259  ldr      x1, [x19, #0xf0]
L0260  ldr      x3, [x27]
L0261  mov      w2, #1
L0262  mov      x0, x19
L0263  bl       ext_0011
L0264  str      x0, [x19, #0x128]
L0265  ldr      x2, [x25]
L0266  mov      x22, x0
L0267  mov      x0, x20
L0268  mov      w1, w21
L0269  bl       ext_0010
L0270  cbz      x22, L0347
L0271  mov      x2, x0
L0272  mov      w1, #7
L0273  mov      x0, x22
L0274  bl       DaySignInItem::InitSevenDaySignInDta@M48045
L0275  mov      x0, x19
L0276  ldp      x29, x30, [sp, #0x50]
L0277  ldp      x20, x19, [sp, #0x40]
L0278  ldp      x22, x21, [sp, #0x30]
L0279  ldp      x24, x23, [sp, #0x20]
L0280  ldp      x26, x25, [sp, #0x10]
L0281  ldp      x28, x27, [sp], #0x60
L0282  b        SevenDaySignInPage::StartTimer@M48032
L0283  ldr      x0, [x27]
L0284  ldr      w8, [x0, #0xe0]
L0285  cbnz     w8, L0287
L0286  bl       ext_0012
L0287  mov      w2, #1
L0288  mov      x0, x22
L0289  mov      w1, wzr
L0290  mov      x3, xzr
L0291  bl       ProtoUtil::GetAwardItemByIdx@M19375
L0292  cbz      x0, L0347
L0293  ldr      w8, [x0, #0x14]
L0294  str      w8, [x19, #0x13c]
L0295  ldr      x0, [x24]
L0296  bl       ext_0006
L0297  cbz      x0, L0347
L0298  ldr      w1, [x19, #0x13c]
L0299  mov      x2, xzr
L0300  bl       HeroConfigMgr::GetHeroBaseConfig@M5040
L0301  cbz      x0, L0275
L0302  mov      x20, x0
L0303  ldr      x0, [x25]
L0304  bl       ext_0006
L0305  ldr      x8, [x23]
L0306  ldr      x21, [x19, #0x110]
L0307  ldr      w23, [x20, #0x80]
L0308  mov      x22, x0
L0309  ldr      w9, [x8, #0xe0]
L0310  cbnz     w9, L0313
L0311  mov      x0, x8
L0312  bl       ext_0012
L0313  mov      w0, w23
L0314  mov      x1, xzr
L0315  bl       UICommonCfg::GetHeroProfessionIcon@M22382
L0316  cbz      x22, L0347
L0317  mov      x2, x0
L0318  mov      x0, x22
L0319  mov      x1, x21
L0320  mov      w3, wzr
L0321  mov      x4, xzr
L0322  bl       UISpriteHelper::SetSprite@M222
L0323  ldr      x0, [x25]
L0324  bl       ext_0006
L0325  ldr      w8, [x20, #0x10]
L0326  ldr      x21, [x19, #0x108]
L0327  mov      x22, x0
L0328  mov      w1, wzr
L0329  mov      w0, w8
L0330  mov      x2, xzr
L0331  bl       UICommonCfg::GetHeroGradingIcon@M22375
L0332  cbz      x22, L0347
L0333  mov      x2, x0
L0334  mov      x0, x22
L0335  mov      x1, x21
L0336  mov      w3, wzr
L0337  mov      x4, xzr
L0338  bl       UISpriteHelper::SetSprite@M222
L0339  ldr      x0, [x19, #0x100]
L0340  cbz      x0, L0347
L0341  ldr      x8, [x0]
L0342  ldr      x1, [x20, #0x18]
L0343  ldr      x9, [x8, #0x5e8]
L0344  ldr      x2, [x8, #0x5f0]
L0345  blr      x9
L0346  b        L0275
L0347  bl       ext_0013
