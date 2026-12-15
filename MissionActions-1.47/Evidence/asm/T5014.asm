; 43460  C4Game.RetriveItem::Init
L0000  str      d8, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x22, ext_0000
L0007  ldrb     w8, [x22, #0x97]
L0008  mov      w20, w2
L0009  mov      x21, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0035
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x168]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x180]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0003
L0019  ldr      x0, [x0, #0xe28]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0x7e8]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0003
L0025  ldr      x0, [x0, #0x640]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0001
L0028  ldr      x0, [x0, #0x188]
L0029  bl       ext_0002
L0030  adrp     x0, ext_0005
L0031  ldr      x0, [x0, #0x148]
L0032  bl       ext_0002
L0033  mov      w8, #1
L0034  strb     w8, [x22, #0x97]
L0035  str      w20, [x19, #0x184]
L0036  cbz      x21, L0288
L0037  ldr      x8, [x21, #0x10]
L0038  cbz      x8, L0288
L0039  ldr      w9, [x8, #0x10]
L0040  mov      x0, x21
L0041  mov      x1, xzr
L0042  str      w9, [x19, #0x174]
L0043  ldr      x9, [x8, #0x18]
L0044  str      x9, [x19, #0x160]
L0045  ldr      w9, [x8, #0x24]
L0046  str      w9, [x19, #0x170]
L0047  ldr      x8, [x8, #0x28]
L0048  str      x8, [x19, #0x168]
L0049  bl       RetriveInfo::get_IsRetrive@M9169
L0050  ldr      x8, [x19, #0x130]
L0051  and      w9, w0, #1
L0052  strb     w9, [x19, #0x180]
L0053  cbz      x8, L0288
L0054  mvn      w9, w0
L0055  and      w1, w9, #1
L0056  mov      x0, x8
L0057  mov      x2, xzr
L0058  bl       ext_0006
L0059  ldr      x0, [x19, #0x158]
L0060  cbz      x0, L0288
L0061  ldrb     w1, [x19, #0x180]
L0062  mov      x2, xzr
L0063  bl       ext_0006
L0064  ldr      x8, [x21, #0x18]
L0065  str      x8, [x19, #0x178]
L0066  cbz      x8, L0289
L0067  ldr      x8, [x8, #0x28]
L0068  cbz      x8, L0288
L0069  ldr      w9, [x8, #0x18]
L0070  cbz      w9, L0296
L0071  ldr      x8, [x8, #0x20]
L0072  cbz      x8, L0288
L0073  ldr      x0, [x19, #0x140]
L0074  cbz      x0, L0288
L0075  ldrb     w21, [x8, #0x10]
L0076  mov      x1, xzr
L0077  bl       ext_0007
L0078  cbz      x0, L0288
L0079  cmp      w21, #0
L0080  cset     w1, ne
L0081  mov      x2, xzr
L0082  bl       ext_0006
L0083  ldr      x8, [x19, #0x178]
L0084  cbz      x8, L0288
L0085  ldr      x8, [x8, #0x28]
L0086  cbz      x8, L0288
L0087  ldr      w9, [x8, #0x18]
L0088  cmp      w9, #1
L0089  b.ls     L0296
L0090  ldr      x8, [x8, #0x28]
L0091  cbz      x8, L0288
L0092  ldr      x0, [x19, #0x148]
L0093  cbz      x0, L0288
L0094  ldrb     w21, [x8, #0x10]
L0095  mov      x1, xzr
L0096  bl       ext_0007
L0097  cbz      x0, L0288
L0098  adrp     x22, ext_0004
L0099  ldr      x22, [x22, #0x7e8]
L0100  cmp      w21, #0
L0101  cset     w1, ne
L0102  mov      x2, xzr
L0103  bl       ext_0006
L0104  ldr      x0, [x22]
L0105  bl       ext_0008
L0106  ldr      x8, [x19, #0x178]
L0107  cbz      x8, L0288
L0108  cbz      x0, L0288
L0109  ldr      w1, [x8, #0x1c]
L0110  mov      x2, xzr
L0111  bl       FuncOpenCfgMgr::GetFuncOpenCfg@M4938
L0112  cbz      x0, L0121
L0113  ldr      x8, [x19, #0x110]
L0114  cbz      x8, L0288
L0115  ldr      x9, [x8]
L0116  ldr      x1, [x0, #0x18]
L0117  mov      x0, x8
L0118  ldr      x10, [x9, #0x5e8]
L0119  ldr      x2, [x9, #0x5f0]
L0120  blr      x10
L0121  ldr      x21, [x19, #0x128]
L0122  add      x22, x19, #0x170
L0123  mov      x0, x22
L0124  mov      x1, xzr
L0125  bl       ext_0009
L0126  cbz      x21, L0288
L0127  ldr      x8, [x21]
L0128  adrp     x23, ext_0003
L0129  mov      x1, x0
L0130  mov      x0, x21
L0131  ldr      x9, [x8, #0x5e8]
L0132  ldr      x2, [x8, #0x5f0]
L0133  ldr      x23, [x23, #0x640]
L0134  blr      x9
L0135  ldr      x0, [x23]
L0136  ldr      x21, [x19, #0x128]
L0137  bl       ext_0008
L0138  cbz      x0, L0288
L0139  adrp     x24, ext_0005
L0140  ldr      x24, [x24, #0x148]
L0141  mov      w1, #0x32d2
L0142  movk     w1, #0x141, lsl #16
L0143  mov      x2, xzr
L0144  bl       TextConfigMgr::GetText@M19652
L0145  mov      x23, x0
L0146  ldr      w8, [x22]
L0147  ldr      x0, [x24]
L0148  add      x1, sp, #0xc
L0149  str      w8, [sp, #0xc]
L0150  bl       ext_0010
L0151  mov      x1, x0
L0152  mov      x0, x23
L0153  mov      x2, xzr
L0154  bl       ext_0011
L0155  cbz      x21, L0288
L0156  ldr      x8, [x21]
L0157  mov      x1, x0
L0158  mov      x0, x21
L0159  ldr      x9, [x8, #0x5e8]
L0160  ldr      x2, [x8, #0x5f0]
L0161  blr      x9
L0162  ldr      x8, [x19, #0x178]
L0163  cbz      x8, L0207
L0164  mov      x22, xzr
L0165  ldr      x9, [x8, #0x28]
L0166  cbz      x9, L0288
L0167  ldr      w10, [x9, #0x18]
L0168  cmp      x22, w10, sxtw
L0169  b.ge     L0200
L0170  cmp      w22, #1
L0171  b.eq     L0180
L0172  cbnz     w22, L0196
L0173  cmp      x22, x10
L0174  b.hs     L0296
L0175  add      x8, x9, x22, lsl #3
L0176  ldr      x8, [x8, #0x20]
L0177  cbz      x8, L0288
L0178  ldr      x21, [x19, #0x138]
L0179  b        L0186
L0180  cmp      x22, x10
L0181  b.hs     L0296
L0182  add      x8, x9, x22, lsl #3
L0183  ldr      x8, [x8, #0x20]
L0184  cbz      x8, L0288
L0185  ldr      x21, [x19, #0x150]
L0186  add      x0, x8, #0x18
L0187  mov      x1, xzr
L0188  bl       ext_0009
L0189  cbz      x21, L0288
L0190  ldr      x8, [x21]
L0191  mov      x1, x0
L0192  mov      x0, x21
L0193  ldr      x9, [x8, #0x5e8]
L0194  ldr      x2, [x8, #0x5f0]
L0195  blr      x9
L0196  ldr      x8, [x19, #0x178]
L0197  add      x22, x22, #1
L0198  cbnz     x8, L0165
L0199  b        L0288
L0200  ldr      x0, [x19, #0x110]
L0201  cbz      x0, L0288
L0202  ldr      x9, [x0]
L0203  ldr      x1, [x8, #0x20]
L0204  ldr      x8, [x9, #0x5e8]
L0205  ldr      x2, [x9, #0x5f0]
L0206  blr      x8
L0207  ldr      x8, [x19, #0x168]
L0208  cbz      x8, L0288
L0209  ldr      w2, [x8, #0x10]
L0210  cmp      w2, #1
L0211  b.lt     L0289
L0212  ldr      w8, [x19, #0x184]
L0213  cmp      w8, w20
L0214  b.ne     L0289
L0215  adrp     x8, ext_0001
L0216  ldr      x8, [x8, #0x188]
L0217  ldr      x1, [x19, #0x188]
L0218  ldr      x3, [x19, #0x118]
L0219  mov      x0, x19
L0220  ldr      x5, [x8]
L0221  mov      x4, xzr
L0222  bl       ext_0012
L0223  ldr      x0, [x19, #0x188]
L0224  cbz      x0, L0288
L0225  adrp     x24, ext_0001
L0226  adrp     x25, ext_0003
L0227  adrp     x8, ext_0013
L0228  adrp     x21, ext_0014
L0229  ldr      x24, [x24, #0x180]
L0230  ldr      x25, [x25, #0xe28]
L0231  ldr      s8, [x8, #0x114]
L0232  ldr      x21, [x21, #0xb0]
L0233  mov      w20, wzr
L0234  mov      w26, #1
L0235  adrp     x27, ext_0015
L0236  ldr      w8, [x0, #0x18]
L0237  cmp      w20, w8
L0238  b.ge     L0289
L0239  ldr      x2, [x24]
L0240  mov      w1, w20
L0241  bl       ext_0016
L0242  ldr      x8, [x25]
L0243  ldr      x23, [x19, #0x168]
L0244  mov      x22, x0
L0245  ldr      w9, [x8, #0xe0]
L0246  cbnz     w9, L0249
L0247  mov      x0, x8
L0248  bl       ext_0017
L0249  mov      w2, #1
L0250  mov      x0, x23
L0251  mov      w1, w20
L0252  mov      x3, xzr
L0253  bl       ProtoUtil::GetAwardItemByIdx@M19375
L0254  cbz      x22, L0288
L0255  mov      x1, x0
L0256  mov      w2, #1
L0257  mov      w3, #1
L0258  mov      x0, x22
L0259  mov      w4, wzr
L0260  mov      x5, xzr
L0261  bl       RewardItemNew::InitItem@M31326
L0262  ldr      x0, [x19, #0x188]
L0263  cbz      x0, L0288
L0264  ldr      x2, [x24]
L0265  mov      w1, w20
L0266  bl       ext_0016
L0267  cbz      x0, L0288
L0268  ldrb     w8, [x27, #0x9aa]
L0269  ldr      x22, [x0, #0x18]
L0270  cbnz     w8, L0274
L0271  mov      x0, x21
L0272  bl       ext_0002
L0273  strb     w26, [x27, #0x9aa]
L0274  cbz      x22, L0288
L0275  ldr      x8, [x21]
L0276  mov      x0, x22
L0277  mov      x1, xzr
L0278  ldr      x8, [x8, #0xb8]
L0279  ldp      s0, s1, [x8, #0xc]
L0280  ldr      s2, [x8, #0x14]
L0281  fmul     s0, s0, s8
L0282  fmul     s1, s1, s8
L0283  fmul     s2, s2, s8
L0284  bl       ext_0018
L0285  ldr      x0, [x19, #0x188]
L0286  add      w20, w20, #1
L0287  cbnz     x0, L0236
L0288  bl       ext_0019
L0289  ldp      x19, x30, [sp, #0x50]
L0290  ldp      x21, x20, [sp, #0x40]
L0291  ldp      x23, x22, [sp, #0x30]
L0292  ldp      x25, x24, [sp, #0x20]
L0293  ldp      x27, x26, [sp, #0x10]
L0294  ldr      d8, [sp], #0x60
L0295  ret
L0296  bl       ext_0020

; 43464  C4Game.RetriveItem::<OnClickPerfectBtn>b__12_0
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x9a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x100]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0x3e8]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x640]
L0014  bl       ext_0002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x9a]
L0017  ldr      x8, [x19, #0x178]
L0018  cbz      x8, L0082
L0019  ldr      x8, [x8, #0x28]
L0020  cbz      x8, L0082
L0021  ldr      w9, [x8, #0x18]
L0022  cmp      w9, #1
L0023  b.ls     L0083
L0024  ldr      x8, [x8, #0x28]
L0025  cbz      x8, L0082
L0026  adrp     x9, ext_0001
L0027  ldr      x9, [x9, #0x100]
L0028  ldr      w20, [x8, #0x18]
L0029  ldr      x0, [x9]
L0030  ldr      w9, [x0, #0xe0]
L0031  cbnz     w9, L0033
L0032  bl       ext_0004
L0033  mov      w0, #3
L0034  mov      w2, #1
L0035  mov      w1, w20
L0036  mov      x3, xzr
L0037  mov      x4, xzr
L0038  bl       ActorHelper::CheckCurrencyEnough@M10
L0039  tbz      w0, #0, L0062
L0040  adrp     x8, ext_0003
L0041  ldr      x8, [x8, #0x3e8]
L0042  ldr      x0, [x8]
L0043  bl       ext_0005
L0044  ldr      x8, [x19, #0x178]
L0045  cbz      x8, L0082
L0046  ldr      x8, [x8, #0x28]
L0047  cbz      x8, L0082
L0048  ldr      w9, [x8, #0x18]
L0049  cmp      w9, #1
L0050  b.ls     L0083
L0051  ldr      x8, [x8, #0x28]
L0052  cbz      x8, L0082
L0053  cbz      x0, L0082
L0054  ldr      w1, [x19, #0x174]
L0055  ldr      x2, [x19, #0x160]
L0056  ldr      w4, [x8, #0x14]
L0057  ldrb     w3, [x8, #0x10]
L0058  ldp      x19, x30, [sp, #0x10]
L0059  mov      x5, xzr
L0060  ldr      x20, [sp], #0x20
L0061  b        RetrivePageNetMgr::RetriveReq@M9181
L0062  adrp     x19, ext_0001
L0063  ldr      x19, [x19, #0x640]
L0064  mov      x0, xzr
L0065  bl       UISys::get_Mgr@M26000
L0066  ldr      x8, [x19]
L0067  mov      x19, x0
L0068  mov      x0, x8
L0069  bl       ext_0006
L0070  cbz      x0, L0082
L0071  mov      w1, #0x1585
L0072  movk     w1, #0x141, lsl #16
L0073  mov      x2, xzr
L0074  bl       TextConfigMgr::GetText@M19652
L0075  cbz      x19, L0082
L0076  mov      x1, x0
L0077  mov      x0, x19
L0078  ldp      x19, x30, [sp, #0x10]
L0079  mov      x2, xzr
L0080  ldr      x20, [sp], #0x20
L0081  b        UIManager::ShowTipMsg@M311
L0082  bl       ext_0007
L0083  bl       ext_0008
