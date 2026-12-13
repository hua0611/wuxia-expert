; 98667  BuffFuncAttackTimesAddBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xcaf]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xae0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0x558]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xcaf]
L0021  ldr      x8, [x19, #0x18]
L0022  cbz      x8, L0390
L0023  ldr      x20, [x8, #0x18]
L0024  cbz      x20, L0390
L0025  adrp     x21, ext_00001
L0026  ldr      x21, [x21, #0x698]
L0027  ldr      x0, [x21]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  ldr      w8, [x20, #0x18]
L0032  cbz      w8, L0391
L0033  add      x0, x20, #0x20
L0034  mov      x1, xzr
L0035  bl       FP::AsInt
L0036  ldr      x8, [x19, #0x18]
L0037  str      w0, [x19, #0x38]
L0038  cbz      x8, L0390
L0039  ldr      x8, [x8, #0x18]
L0040  cbz      x8, L0390
L0041  ldr      w9, [x8, #0x18]
L0042  cmp      w9, #1
L0043  b.ls     L0391
L0044  add      x0, x8, #0x28
L0045  mov      x1, xzr
L0046  bl       FP::AsInt
L0047  ldr      x8, [x19, #0x18]
L0048  str      w0, [x19, #0x3c]
L0049  cbz      x8, L0390
L0050  ldr      x8, [x8, #0x18]
L0051  cbz      x8, L0390
L0052  ldr      w9, [x8, #0x18]
L0053  cmp      w9, #2
L0054  b.ls     L0391
L0055  ldr      x20, [x8, #0x30]
L0056  mov      w0, #0x2710
L0057  mov      x1, xzr
L0058  bl       FP::op_Implicit
L0059  mov      x1, x0
L0060  mov      x0, x20
L0061  mov      x2, xzr
L0062  bl       FP::op_Division
L0063  ldr      x8, [x19, #0x18]
L0064  str      x0, [x19, #0x40]
L0065  cbz      x8, L0390
L0066  ldr      x8, [x8, #0x18]
L0067  cbz      x8, L0390
L0068  ldr      w9, [x8, #0x18]
L0069  cmp      w9, #3
L0070  b.ls     L0391
L0071  adrp     x20, ext_00023
L0072  ldr      x20, [x20, #0x558]
L0073  add      x0, x8, #0x38
L0074  mov      x1, xzr
L0075  bl       FP::AsInt
L0076  cmp      w0, #1
L0077  b.lt     L0100
L0078  mov      w1, w0
L0079  ldr      x0, [x19, #0x48]
L0080  cbz      x0, L0390
L0081  ldr      w10, [x0, #0x1c]
L0082  ldr      x8, [x0, #0x10]
L0083  ldr      x9, [x20]
L0084  add      w10, w10, #1
L0085  str      w10, [x0, #0x1c]
L0086  cbz      x8, L0390
L0087  ldrsw    x10, [x0, #0x18]
L0088  ldr      w11, [x8, #0x18]
L0089  cmp      w10, w11
L0090  b.hs     L0096
L0091  add      w9, w10, #1
L0092  add      x8, x8, x10, lsl #2
L0093  str      w9, [x0, #0x18]
L0094  str      w1, [x8, #0x20]
L0095  b        L0100
L0096  ldr      x8, [x9, #0x20]
L0097  ldr      x8, [x8, #0xc0]
L0098  ldr      x2, [x8, #0x70]
L0099  bl       ext_00088
L0100  ldr      x8, [x19, #0x18]
L0101  cbz      x8, L0390
L0102  ldr      x22, [x8, #0x18]
L0103  cbz      x22, L0390
L0104  ldr      x0, [x21]
L0105  ldr      w8, [x0, #0xe0]
L0106  cbnz     w8, L0108
L0107  bl       ext_00016
L0108  ldr      w8, [x22, #0x18]
L0109  cmp      w8, #4
L0110  b.ls     L0391
L0111  add      x0, x22, #0x40
L0112  mov      x1, xzr
L0113  bl       FP::AsInt
L0114  cmp      w0, #1
L0115  b.lt     L0138
L0116  mov      w1, w0
L0117  ldr      x0, [x19, #0x48]
L0118  cbz      x0, L0390
L0119  ldr      w10, [x0, #0x1c]
L0120  ldr      x8, [x0, #0x10]
L0121  ldr      x9, [x20]
L0122  add      w10, w10, #1
L0123  str      w10, [x0, #0x1c]
L0124  cbz      x8, L0390
L0125  ldrsw    x10, [x0, #0x18]
L0126  ldr      w11, [x8, #0x18]
L0127  cmp      w10, w11
L0128  b.hs     L0134
L0129  add      w9, w10, #1
L0130  add      x8, x8, x10, lsl #2
L0131  str      w9, [x0, #0x18]
L0132  str      w1, [x8, #0x20]
L0133  b        L0138
L0134  ldr      x8, [x9, #0x20]
L0135  ldr      x8, [x8, #0xc0]
L0136  ldr      x2, [x8, #0x70]
L0137  bl       ext_00088
L0138  ldr      x8, [x19, #0x18]
L0139  cbz      x8, L0390
L0140  ldr      x22, [x8, #0x18]
L0141  cbz      x22, L0390
L0142  ldr      x0, [x21]
L0143  ldr      w8, [x0, #0xe0]
L0144  cbnz     w8, L0146
L0145  bl       ext_00016
L0146  ldr      w8, [x22, #0x18]
L0147  cmp      w8, #5
L0148  b.ls     L0391
L0149  add      x0, x22, #0x48
L0150  mov      x1, xzr
L0151  bl       FP::AsInt
L0152  cmp      w0, #1
L0153  b.lt     L0176
L0154  mov      w1, w0
L0155  ldr      x0, [x19, #0x48]
L0156  cbz      x0, L0390
L0157  ldr      w10, [x0, #0x1c]
L0158  ldr      x8, [x0, #0x10]
L0159  ldr      x9, [x20]
L0160  add      w10, w10, #1
L0161  str      w10, [x0, #0x1c]
L0162  cbz      x8, L0390
L0163  ldrsw    x10, [x0, #0x18]
L0164  ldr      w11, [x8, #0x18]
L0165  cmp      w10, w11
L0166  b.hs     L0172
L0167  add      w9, w10, #1
L0168  add      x8, x8, x10, lsl #2
L0169  str      w9, [x0, #0x18]
L0170  str      w1, [x8, #0x20]
L0171  b        L0176
L0172  ldr      x8, [x9, #0x20]
L0173  ldr      x8, [x8, #0xc0]
L0174  ldr      x2, [x8, #0x70]
L0175  bl       ext_00088
L0176  ldr      x8, [x19, #0x18]
L0177  cbz      x8, L0390
L0178  ldr      x22, [x8, #0x18]
L0179  cbz      x22, L0390
L0180  ldr      x0, [x21]
L0181  ldr      w8, [x0, #0xe0]
L0182  cbnz     w8, L0184
L0183  bl       ext_00016
L0184  ldr      w8, [x22, #0x18]
L0185  cmp      w8, #6
L0186  b.ls     L0391
L0187  add      x0, x22, #0x50
L0188  mov      x1, xzr
L0189  bl       FP::AsInt
L0190  cmp      w0, #1
L0191  b.lt     L0214
L0192  mov      w1, w0
L0193  ldr      x0, [x19, #0x48]
L0194  cbz      x0, L0390
L0195  ldr      w10, [x0, #0x1c]
L0196  ldr      x8, [x0, #0x10]
L0197  ldr      x9, [x20]
L0198  add      w10, w10, #1
L0199  str      w10, [x0, #0x1c]
L0200  cbz      x8, L0390
L0201  ldrsw    x10, [x0, #0x18]
L0202  ldr      w11, [x8, #0x18]
L0203  cmp      w10, w11
L0204  b.hs     L0210
L0205  add      w9, w10, #1
L0206  add      x8, x8, x10, lsl #2
L0207  str      w9, [x0, #0x18]
L0208  str      w1, [x8, #0x20]
L0209  b        L0214
L0210  ldr      x8, [x9, #0x20]
L0211  ldr      x8, [x8, #0xc0]
L0212  ldr      x2, [x8, #0x70]
L0213  bl       ext_00088
L0214  ldr      x8, [x19, #0x18]
L0215  cbz      x8, L0390
L0216  ldr      x22, [x8, #0x18]
L0217  cbz      x22, L0390
L0218  ldr      x0, [x21]
L0219  ldr      w8, [x0, #0xe0]
L0220  cbnz     w8, L0222
L0221  bl       ext_00016
L0222  ldr      w8, [x22, #0x18]
L0223  cmp      w8, #7
L0224  b.ls     L0391
L0225  add      x0, x22, #0x58
L0226  mov      x1, xzr
L0227  bl       FP::AsInt
L0228  cmp      w0, #1
L0229  b.lt     L0252
L0230  mov      w1, w0
L0231  ldr      x0, [x19, #0x48]
L0232  cbz      x0, L0390
L0233  ldr      w10, [x0, #0x1c]
L0234  ldr      x8, [x0, #0x10]
L0235  ldr      x9, [x20]
L0236  add      w10, w10, #1
L0237  str      w10, [x0, #0x1c]
L0238  cbz      x8, L0390
L0239  ldrsw    x10, [x0, #0x18]
L0240  ldr      w11, [x8, #0x18]
L0241  cmp      w10, w11
L0242  b.hs     L0248
L0243  add      w9, w10, #1
L0244  add      x8, x8, x10, lsl #2
L0245  str      w9, [x0, #0x18]
L0246  str      w1, [x8, #0x20]
L0247  b        L0252
L0248  ldr      x8, [x9, #0x20]
L0249  ldr      x8, [x8, #0xc0]
L0250  ldr      x2, [x8, #0x70]
L0251  bl       ext_00088
L0252  ldr      x8, [x19, #0x18]
L0253  cbz      x8, L0390
L0254  ldr      x20, [x8, #0x18]
L0255  cbz      x20, L0390
L0256  ldr      w9, [x20, #0x18]
L0257  cmp      w9, #9
L0258  b.lt     L0272
L0259  ldr      x0, [x21]
L0260  ldr      w8, [x0, #0xe0]
L0261  cbnz     w8, L0266
L0262  bl       ext_00016
L0263  ldr      w8, [x20, #0x18]
L0264  cmp      w8, #8
L0265  b.ls     L0391
L0266  add      x0, x20, #0x60
L0267  mov      x1, xzr
L0268  bl       FP::AsInt
L0269  ldr      x8, [x19, #0x18]
L0270  str      w0, [x19, #0x54]
L0271  cbz      x8, L0390
L0272  ldr      x9, [x8, #0x18]
L0273  cbz      x9, L0390
L0274  ldr      w10, [x9, #0x18]
L0275  cmp      w10, #0xa
L0276  b.lt     L0292
L0277  ldr      x0, [x21]
L0278  ldr      x20, [x9, #0x68]
L0279  ldr      w8, [x0, #0xe0]
L0280  cbnz     w8, L0282
L0281  bl       ext_00016
L0282  mov      w0, #0x2710
L0283  mov      x1, xzr
L0284  bl       FP::op_Implicit
L0285  mov      x1, x0
L0286  mov      x0, x20
L0287  mov      x2, xzr
L0288  bl       FP::op_Division
L0289  ldr      x8, [x19, #0x18]
L0290  str      x0, [x19, #0x58]
L0291  cbz      x8, L0390
L0292  ldr      x9, [x8, #0x18]
L0293  cbz      x9, L0390
L0294  ldr      w10, [x9, #0x18]
L0295  cmp      w10, #0xb
L0296  b.lt     L0312
L0297  ldr      x0, [x21]
L0298  ldr      x20, [x9, #0x70]
L0299  ldr      w8, [x0, #0xe0]
L0300  cbnz     w8, L0302
L0301  bl       ext_00016
L0302  mov      w0, #0x2710
L0303  mov      x1, xzr
L0304  bl       FP::op_Implicit
L0305  mov      x1, x0
L0306  mov      x0, x20
L0307  mov      x2, xzr
L0308  bl       FP::op_Division
L0309  ldr      x8, [x19, #0x18]
L0310  str      x0, [x19, #0x60]
L0311  cbz      x8, L0390
L0312  ldr      x9, [x8, #0x18]
L0313  cbz      x9, L0390
L0314  ldr      w10, [x9, #0x18]
L0315  cmp      w10, #0xc
L0316  b.lt     L0332
L0317  ldr      x0, [x21]
L0318  ldr      x20, [x9, #0x78]
L0319  ldr      w8, [x0, #0xe0]
L0320  cbnz     w8, L0322
L0321  bl       ext_00016
L0322  mov      w0, #0x2710
L0323  mov      x1, xzr
L0324  bl       FP::op_Implicit
L0325  mov      x1, x0
L0326  mov      x0, x20
L0327  mov      x2, xzr
L0328  bl       FP::op_Division
L0329  ldr      x8, [x19, #0x18]
L0330  str      x0, [x19, #0x68]
L0331  cbz      x8, L0390
L0332  ldr      x20, [x8, #0x18]
L0333  cbz      x20, L0390
L0334  ldr      w9, [x20, #0x18]
L0335  cmp      w9, #0xd
L0336  b.lt     L0350
L0337  ldr      x0, [x21]
L0338  ldr      w8, [x0, #0xe0]
L0339  cbnz     w8, L0344
L0340  bl       ext_00016
L0341  ldr      w8, [x20, #0x18]
L0342  cmp      w8, #0xc
L0343  b.ls     L0391
L0344  add      x0, x20, #0x80
L0345  mov      x1, xzr
L0346  bl       FP::AsInt
L0347  ldr      x8, [x19, #0x18]
L0348  str      w0, [x19, #0x70]
L0349  cbz      x8, L0390
L0350  ldr      x20, [x8, #0x18]
L0351  cbz      x20, L0390
L0352  ldr      w8, [x20, #0x18]
L0353  cmp      w8, #0xe
L0354  b.lt     L0366
L0355  ldr      x0, [x21]
L0356  ldr      w8, [x0, #0xe0]
L0357  cbnz     w8, L0362
L0358  bl       ext_00016
L0359  ldr      w8, [x20, #0x18]
L0360  cmp      w8, #0xd
L0361  b.ls     L0391
L0362  add      x0, x20, #0x88
L0363  mov      x1, xzr
L0364  bl       FP::AsInt
L0365  str      w0, [x19, #0x74]
L0366  ldr      x8, [x19, #0x20]
L0367  cbz      x8, L0390
L0368  adrp     x9, ext_00023
L0369  ldr      x9, [x9, #0xb28]
L0370  adrp     x21, ext_00184
L0371  ldr      x20, [x8, #0x200]
L0372  ldr      x0, [x9]
L0373  ldr      x21, [x21, #0xae0]
L0374  bl       ext_00004
L0375  ldr      x2, [x21]
L0376  mov      x1, x19
L0377  mov      x3, xzr
L0378  mov      x21, x0
L0379  bl       ext_00024
L0380  cbz      x20, L0390
L0381  ldr      x3, [x19, #0x20]
L0382  mov      x0, x20
L0383  mov      x2, x21
L0384  ldp      x19, x30, [sp, #0x20]
L0385  ldp      x21, x20, [sp, #0x10]
L0386  mov      w1, #0x10
L0387  mov      x4, xzr
L0388  ldr      x22, [sp], #0x30
L0389  b        ActorEntityEventDispatcher::AddEventListener
L0390  bl       ext_00011
L0391  bl       ext_00012

; 98668  BuffFuncAttackTimesAddBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcb0]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0xb28]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xae0]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xcb0]
L0014  ldr      x8, [x19, #0x20]
L0015  cbz      x8, L0036
L0016  adrp     x9, ext_00023
L0017  ldr      x9, [x9, #0xb28]
L0018  adrp     x21, ext_00184
L0019  ldr      x20, [x8, #0x200]
L0020  ldr      x0, [x9]
L0021  ldr      x21, [x21, #0xae0]
L0022  bl       ext_00004
L0023  ldr      x2, [x21]
L0024  mov      x1, x19
L0025  mov      x3, xzr
L0026  mov      x21, x0
L0027  bl       ext_00024
L0028  cbz      x20, L0036
L0029  ldp      x19, x30, [sp, #0x10]
L0030  mov      w1, #0x10
L0031  mov      x0, x20
L0032  mov      x2, x21
L0033  mov      x3, xzr
L0034  ldp      x21, x20, [sp], #0x20
L0035  b        ActorEntityEventDispatcher::RemoveEventListener
L0036  bl       ext_00011

; 98669  BuffFuncAttackTimesAddBuff::OnHeroAttackSuccess()
L0000  ldr      w8, [x0, #0x50]
L0001  ldr      w9, [x0, #0x38]
L0002  add      w10, w8, #1
L0003  subs     w8, w10, w9
L0004  str      w10, [x0, #0x50]
L0005  b.ge     L0007
L0006  ret
L0007  str      w8, [x0, #0x50]
L0008  b        BuffFuncAttackTimesAddBuff::TryTriggerBuff

; 98670  BuffFuncAttackTimesAddBuff::TryTriggerBuff()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xcb1]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xaa0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xcb1]
L0016  ldr      w1, [x19, #0x54]
L0017  adrp     x23, ext_00001
L0018  ldr      x20, [x19, #0x40]
L0019  ldr      x23, [x23, #0x698]
L0020  cmp      w1, #1
L0021  b.lt     L0060
L0022  ldr      x8, [x19, #0x20]
L0023  cbz      x8, L0106
L0024  ldr      x8, [x8, #0x188]
L0025  cbz      x8, L0106
L0026  ldr      x0, [x8, #0x28]
L0027  cbz      x0, L0106
L0028  adrp     x24, ext_00001
L0029  ldr      x24, [x24, #0xaa0]
L0030  mov      x2, xzr
L0031  bl       ActorAttrData::GetAttr
L0032  ldr      x8, [x23]
L0033  ldr      x21, [x19, #0x58]
L0034  mov      x22, x0
L0035  ldr      w9, [x8, #0xe0]
L0036  cbnz     w9, L0039
L0037  mov      x0, x8
L0038  bl       ext_00016
L0039  mov      x0, x22
L0040  mov      x1, x21
L0041  mov      x2, xzr
L0042  bl       FP::op_Multiply
L0043  mov      x1, x0
L0044  mov      x0, x20
L0045  mov      x2, xzr
L0046  bl       FP::op_Addition
L0047  ldr      x8, [x24]
L0048  ldp      x21, x20, [x19, #0x60]
L0049  mov      x22, x0
L0050  ldr      w9, [x8, #0xe0]
L0051  cbnz     w9, L0054
L0052  mov      x0, x8
L0053  bl       ext_00016
L0054  mov      x0, x22
L0055  mov      x1, x21
L0056  mov      x2, x20
L0057  mov      x3, xzr
L0058  bl       TSMath::Clamp
L0059  mov      x20, x0
L0060  ldr      x0, [x19, #0x20]
L0061  mov      x1, x20
L0062  bl       BuffFuncHelper::CanTrigger
L0063  tbz      w0, #0, L0088
L0064  ldr      w8, [x19, #0x3c]
L0065  cmp      w8, #3
L0066  b.ne     L0093
L0067  ldr      x20, [x19, #0x20]
L0068  cbz      x20, L0106
L0069  ldr      x8, [x20, #0x10]
L0070  cbz      x8, L0106
L0071  ldr      x0, [x23]
L0072  ldr      x21, [x8, #0x40]
L0073  ldr      w9, [x0, #0xe0]
L0074  cbnz     w9, L0076
L0075  bl       ext_00016
L0076  mov      w0, #0x63
L0077  mov      x1, xzr
L0078  bl       FP::op_Implicit
L0079  cbz      x21, L0106
L0080  mov      x2, x0
L0081  mov      x0, x21
L0082  mov      x1, x20
L0083  mov      x3, xzr
L0084  bl       ActorEntityMgr::GetNearestTarget
L0085  ldr      w8, [x19, #0x3c]
L0086  mov      x3, x0
L0087  b        L0094
L0088  ldp      x19, x30, [sp, #0x30]
L0089  ldp      x21, x20, [sp, #0x20]
L0090  ldp      x23, x22, [sp, #0x10]
L0091  ldr      x24, [sp], #0x40
L0092  ret
L0093  mov      x3, xzr
L0094  ldr      x1, [x19, #0x48]
L0095  ldr      x2, [x19, #0x20]
L0096  mov      w4, #0xfab
L0097  mov      w0, w8
L0098  mov      w5, wzr
L0099  bl       BuffFuncHelper::TriggerBuff
L0100  mov      x0, x19
L0101  ldp      x19, x30, [sp, #0x30]
L0102  ldp      x21, x20, [sp, #0x20]
L0103  ldp      x23, x22, [sp, #0x10]
L0104  ldr      x24, [sp], #0x40
L0105  b        BuffFuncAttackTimesAddBuff::TryTriggerPlaySkill
L0106  bl       ext_00011

; 98671  BuffFuncAttackTimesAddBuff::TryTriggerPlaySkill()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      w8, [x0, #0x70]
L0002  mov      x19, x0
L0003  cmp      w8, #1
L0004  b.lt     L0020
L0005  ldr      x8, [x19, #0x20]
L0006  cbz      x8, L0041
L0007  ldr      x0, [x8, #0x90]
L0008  cbz      x0, L0041
L0009  mov      x1, xzr
L0010  bl       BattlePlayer::get_Context
L0011  cbz      x0, L0041
L0012  ldr      x8, [x19, #0x20]
L0013  cbz      x8, L0041
L0014  ldr      x0, [x0, #0x78]
L0015  cbz      x0, L0041
L0016  ldr      w1, [x19, #0x70]
L0017  ldr      x2, [x8, #0x90]
L0018  mov      x3, xzr
L0019  bl       BattleLevelLogic::AddPlaySkillCfg
L0020  ldr      w8, [x19, #0x74]
L0021  cmp      w8, #1
L0022  b.lt     L0039
L0023  ldr      x8, [x19, #0x20]
L0024  cbz      x8, L0041
L0025  ldr      x0, [x8, #0x90]
L0026  cbz      x0, L0041
L0027  mov      x1, xzr
L0028  bl       BattlePlayer::get_Context
L0029  cbz      x0, L0041
L0030  ldr      x8, [x19, #0x20]
L0031  cbz      x8, L0041
L0032  ldr      x0, [x0, #0x78]
L0033  cbz      x0, L0041
L0034  ldr      w1, [x19, #0x74]
L0035  ldr      x2, [x8, #0x90]
L0036  mov      x3, xzr
L0037  ldp      x19, x30, [sp], #0x10
L0038  b        BattleLevelLogic::AddPlaySkillCfg
L0039  ldp      x19, x30, [sp], #0x10
L0040  ret
L0041  bl       ext_00011

; 98672  BuffFuncAttackTimesAddBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00194
L0006  ldrb     w8, [x21, #0xcb2]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x20, [x20, #0x1a0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00194
L0012  ldr      x0, [x0, #0x1a0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xcb2]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x20]
L0022  mov      w1, #3
L0023  mov      x20, x0
L0024  bl       ext_00195
L0025  str      x20, [x19, #0x48]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  mov      x1, xzr
L0030  ldr      x22, [sp], #0x30
L0031  b        BuffBaseFunc::.ctor
