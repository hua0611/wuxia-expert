; 98926  BuffFuncTimeAddBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd63]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x30]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0x558]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x38]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xd63]
L0024  ldr      x8, [x19, #0x18]
L0025  cbz      x8, L0395
L0026  ldr      x9, [x8, #0x18]
L0027  cbz      x9, L0395
L0028  ldr      w10, [x9, #0x18]
L0029  cbz      w10, L0396
L0030  ldr      x9, [x9, #0x20]
L0031  str      x9, [x19, #0x38]
L0032  ldr      x20, [x8, #0x18]
L0033  cbz      x20, L0395
L0034  adrp     x21, ext_00001
L0035  ldr      x21, [x21, #0x698]
L0036  ldr      x0, [x21]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  ldr      w8, [x20, #0x18]
L0041  cmp      w8, #1
L0042  b.ls     L0396
L0043  add      x0, x20, #0x28
L0044  mov      x1, xzr
L0045  bl       FP::AsInt
L0046  ldr      x8, [x19, #0x18]
L0047  str      w0, [x19, #0x40]
L0048  cbz      x8, L0395
L0049  ldr      x8, [x8, #0x18]
L0050  cbz      x8, L0395
L0051  ldr      w9, [x8, #0x18]
L0052  cmp      w9, #2
L0053  b.ls     L0396
L0054  ldr      x20, [x8, #0x30]
L0055  mov      w0, #0x2710
L0056  mov      x1, xzr
L0057  bl       FP::op_Implicit
L0058  mov      x1, x0
L0059  mov      x0, x20
L0060  mov      x2, xzr
L0061  bl       FP::op_Division
L0062  ldr      x8, [x19, #0x18]
L0063  str      x0, [x19, #0x48]
L0064  cbz      x8, L0395
L0065  ldr      x8, [x8, #0x18]
L0066  cbz      x8, L0395
L0067  ldr      w9, [x8, #0x18]
L0068  cmp      w9, #3
L0069  b.ls     L0396
L0070  adrp     x20, ext_00023
L0071  ldr      x20, [x20, #0x558]
L0072  add      x0, x8, #0x38
L0073  mov      x1, xzr
L0074  bl       FP::AsInt
L0075  cmp      w0, #1
L0076  b.lt     L0099
L0077  mov      w1, w0
L0078  ldr      x0, [x19, #0x50]
L0079  cbz      x0, L0395
L0080  ldr      w10, [x0, #0x1c]
L0081  ldr      x8, [x0, #0x10]
L0082  ldr      x9, [x20]
L0083  add      w10, w10, #1
L0084  str      w10, [x0, #0x1c]
L0085  cbz      x8, L0395
L0086  ldrsw    x10, [x0, #0x18]
L0087  ldr      w11, [x8, #0x18]
L0088  cmp      w10, w11
L0089  b.hs     L0095
L0090  add      w9, w10, #1
L0091  add      x8, x8, x10, lsl #2
L0092  str      w9, [x0, #0x18]
L0093  str      w1, [x8, #0x20]
L0094  b        L0099
L0095  ldr      x8, [x9, #0x20]
L0096  ldr      x8, [x8, #0xc0]
L0097  ldr      x2, [x8, #0x70]
L0098  bl       ext_00088
L0099  ldr      x8, [x19, #0x18]
L0100  cbz      x8, L0395
L0101  ldr      x22, [x8, #0x18]
L0102  cbz      x22, L0395
L0103  ldr      x0, [x21]
L0104  ldr      w8, [x0, #0xe0]
L0105  cbnz     w8, L0107
L0106  bl       ext_00016
L0107  ldr      w8, [x22, #0x18]
L0108  cmp      w8, #4
L0109  b.ls     L0396
L0110  add      x0, x22, #0x40
L0111  mov      x1, xzr
L0112  bl       FP::AsInt
L0113  cmp      w0, #1
L0114  b.lt     L0137
L0115  mov      w1, w0
L0116  ldr      x0, [x19, #0x50]
L0117  cbz      x0, L0395
L0118  ldr      w10, [x0, #0x1c]
L0119  ldr      x8, [x0, #0x10]
L0120  ldr      x9, [x20]
L0121  add      w10, w10, #1
L0122  str      w10, [x0, #0x1c]
L0123  cbz      x8, L0395
L0124  ldrsw    x10, [x0, #0x18]
L0125  ldr      w11, [x8, #0x18]
L0126  cmp      w10, w11
L0127  b.hs     L0133
L0128  add      w9, w10, #1
L0129  add      x8, x8, x10, lsl #2
L0130  str      w9, [x0, #0x18]
L0131  str      w1, [x8, #0x20]
L0132  b        L0137
L0133  ldr      x8, [x9, #0x20]
L0134  ldr      x8, [x8, #0xc0]
L0135  ldr      x2, [x8, #0x70]
L0136  bl       ext_00088
L0137  ldr      x8, [x19, #0x18]
L0138  cbz      x8, L0395
L0139  ldr      x22, [x8, #0x18]
L0140  cbz      x22, L0395
L0141  ldr      x0, [x21]
L0142  ldr      w8, [x0, #0xe0]
L0143  cbnz     w8, L0145
L0144  bl       ext_00016
L0145  ldr      w8, [x22, #0x18]
L0146  cmp      w8, #5
L0147  b.ls     L0396
L0148  add      x0, x22, #0x48
L0149  mov      x1, xzr
L0150  bl       FP::AsInt
L0151  cmp      w0, #1
L0152  b.lt     L0175
L0153  mov      w1, w0
L0154  ldr      x0, [x19, #0x50]
L0155  cbz      x0, L0395
L0156  ldr      w10, [x0, #0x1c]
L0157  ldr      x8, [x0, #0x10]
L0158  ldr      x9, [x20]
L0159  add      w10, w10, #1
L0160  str      w10, [x0, #0x1c]
L0161  cbz      x8, L0395
L0162  ldrsw    x10, [x0, #0x18]
L0163  ldr      w11, [x8, #0x18]
L0164  cmp      w10, w11
L0165  b.hs     L0171
L0166  add      w9, w10, #1
L0167  add      x8, x8, x10, lsl #2
L0168  str      w9, [x0, #0x18]
L0169  str      w1, [x8, #0x20]
L0170  b        L0175
L0171  ldr      x8, [x9, #0x20]
L0172  ldr      x8, [x8, #0xc0]
L0173  ldr      x2, [x8, #0x70]
L0174  bl       ext_00088
L0175  ldr      x8, [x19, #0x18]
L0176  cbz      x8, L0395
L0177  ldr      x22, [x8, #0x18]
L0178  cbz      x22, L0395
L0179  ldr      x0, [x21]
L0180  ldr      w8, [x0, #0xe0]
L0181  cbnz     w8, L0183
L0182  bl       ext_00016
L0183  ldr      w8, [x22, #0x18]
L0184  cmp      w8, #6
L0185  b.ls     L0396
L0186  add      x0, x22, #0x50
L0187  mov      x1, xzr
L0188  bl       FP::AsInt
L0189  cmp      w0, #1
L0190  b.lt     L0213
L0191  mov      w1, w0
L0192  ldr      x0, [x19, #0x50]
L0193  cbz      x0, L0395
L0194  ldr      w10, [x0, #0x1c]
L0195  ldr      x8, [x0, #0x10]
L0196  ldr      x9, [x20]
L0197  add      w10, w10, #1
L0198  str      w10, [x0, #0x1c]
L0199  cbz      x8, L0395
L0200  ldrsw    x10, [x0, #0x18]
L0201  ldr      w11, [x8, #0x18]
L0202  cmp      w10, w11
L0203  b.hs     L0209
L0204  add      w9, w10, #1
L0205  add      x8, x8, x10, lsl #2
L0206  str      w9, [x0, #0x18]
L0207  str      w1, [x8, #0x20]
L0208  b        L0213
L0209  ldr      x8, [x9, #0x20]
L0210  ldr      x8, [x8, #0xc0]
L0211  ldr      x2, [x8, #0x70]
L0212  bl       ext_00088
L0213  ldr      x8, [x19, #0x18]
L0214  cbz      x8, L0395
L0215  ldr      x22, [x8, #0x18]
L0216  cbz      x22, L0395
L0217  ldr      x0, [x21]
L0218  ldr      w8, [x0, #0xe0]
L0219  cbnz     w8, L0221
L0220  bl       ext_00016
L0221  ldr      w8, [x22, #0x18]
L0222  cmp      w8, #7
L0223  b.ls     L0396
L0224  add      x0, x22, #0x58
L0225  mov      x1, xzr
L0226  bl       FP::AsInt
L0227  cmp      w0, #1
L0228  b.lt     L0251
L0229  mov      w1, w0
L0230  ldr      x0, [x19, #0x50]
L0231  cbz      x0, L0395
L0232  ldr      w10, [x0, #0x1c]
L0233  ldr      x8, [x0, #0x10]
L0234  ldr      x9, [x20]
L0235  add      w10, w10, #1
L0236  str      w10, [x0, #0x1c]
L0237  cbz      x8, L0395
L0238  ldrsw    x10, [x0, #0x18]
L0239  ldr      w11, [x8, #0x18]
L0240  cmp      w10, w11
L0241  b.hs     L0247
L0242  add      w9, w10, #1
L0243  add      x8, x8, x10, lsl #2
L0244  str      w9, [x0, #0x18]
L0245  str      w1, [x8, #0x20]
L0246  b        L0251
L0247  ldr      x8, [x9, #0x20]
L0248  ldr      x8, [x8, #0xc0]
L0249  ldr      x2, [x8, #0x70]
L0250  bl       ext_00088
L0251  ldr      x8, [x19, #0x18]
L0252  cbz      x8, L0395
L0253  ldr      x20, [x8, #0x18]
L0254  cbz      x20, L0395
L0255  ldr      w9, [x20, #0x18]
L0256  cmp      w9, #9
L0257  b.lt     L0271
L0258  ldr      x0, [x21]
L0259  ldr      w8, [x0, #0xe0]
L0260  cbnz     w8, L0265
L0261  bl       ext_00016
L0262  ldr      w8, [x20, #0x18]
L0263  cmp      w8, #8
L0264  b.ls     L0396
L0265  add      x0, x20, #0x60
L0266  mov      x1, xzr
L0267  bl       FP::AsInt
L0268  ldr      x8, [x19, #0x18]
L0269  str      w0, [x19, #0x60]
L0270  cbz      x8, L0395
L0271  ldr      x9, [x8, #0x18]
L0272  cbz      x9, L0395
L0273  ldr      w10, [x9, #0x18]
L0274  cmp      w10, #0xa
L0275  b.lt     L0291
L0276  ldr      x0, [x21]
L0277  ldr      x20, [x9, #0x68]
L0278  ldr      w8, [x0, #0xe0]
L0279  cbnz     w8, L0281
L0280  bl       ext_00016
L0281  mov      w0, #0x2710
L0282  mov      x1, xzr
L0283  bl       FP::op_Implicit
L0284  mov      x1, x0
L0285  mov      x0, x20
L0286  mov      x2, xzr
L0287  bl       FP::op_Division
L0288  ldr      x8, [x19, #0x18]
L0289  str      x0, [x19, #0x68]
L0290  cbz      x8, L0395
L0291  ldr      x9, [x8, #0x18]
L0292  cbz      x9, L0395
L0293  ldr      w10, [x9, #0x18]
L0294  cmp      w10, #0xb
L0295  b.lt     L0311
L0296  ldr      x0, [x21]
L0297  ldr      x20, [x9, #0x70]
L0298  ldr      w8, [x0, #0xe0]
L0299  cbnz     w8, L0301
L0300  bl       ext_00016
L0301  mov      w0, #0x2710
L0302  mov      x1, xzr
L0303  bl       FP::op_Implicit
L0304  mov      x1, x0
L0305  mov      x0, x20
L0306  mov      x2, xzr
L0307  bl       FP::op_Division
L0308  ldr      x8, [x19, #0x18]
L0309  str      x0, [x19, #0x70]
L0310  cbz      x8, L0395
L0311  ldr      x9, [x8, #0x18]
L0312  cbz      x9, L0395
L0313  ldr      w10, [x9, #0x18]
L0314  cmp      w10, #0xc
L0315  b.lt     L0331
L0316  ldr      x0, [x21]
L0317  ldr      x20, [x9, #0x78]
L0318  ldr      w8, [x0, #0xe0]
L0319  cbnz     w8, L0321
L0320  bl       ext_00016
L0321  mov      w0, #0x2710
L0322  mov      x1, xzr
L0323  bl       FP::op_Implicit
L0324  mov      x1, x0
L0325  mov      x0, x20
L0326  mov      x2, xzr
L0327  bl       FP::op_Division
L0328  ldr      x8, [x19, #0x18]
L0329  str      x0, [x19, #0x78]
L0330  cbz      x8, L0395
L0331  ldr      x20, [x8, #0x18]
L0332  cbz      x20, L0395
L0333  ldr      w9, [x20, #0x18]
L0334  cmp      w9, #0xd
L0335  b.lt     L0349
L0336  ldr      x0, [x21]
L0337  ldr      w8, [x0, #0xe0]
L0338  cbnz     w8, L0343
L0339  bl       ext_00016
L0340  ldr      w8, [x20, #0x18]
L0341  cmp      w8, #0xc
L0342  b.ls     L0396
L0343  add      x0, x20, #0x80
L0344  mov      x1, xzr
L0345  bl       FP::AsInt
L0346  ldr      x8, [x19, #0x18]
L0347  str      w0, [x19, #0x80]
L0348  cbz      x8, L0395
L0349  ldr      x20, [x8, #0x18]
L0350  cbz      x20, L0395
L0351  ldr      w8, [x20, #0x18]
L0352  cmp      w8, #0xe
L0353  b.lt     L0365
L0354  ldr      x0, [x21]
L0355  ldr      w8, [x0, #0xe0]
L0356  cbnz     w8, L0361
L0357  bl       ext_00016
L0358  ldr      w8, [x20, #0x18]
L0359  cmp      w8, #0xd
L0360  b.ls     L0396
L0361  add      x0, x20, #0x88
L0362  mov      x1, xzr
L0363  bl       FP::AsInt
L0364  str      w0, [x19, #0x84]
L0365  mov      x0, x19
L0366  mov      x1, xzr
L0367  bl       BuffBaseFunc::get_Context
L0368  cbz      x0, L0395
L0369  adrp     x8, ext_00023
L0370  ldr      x8, [x8, #0xb28]
L0371  ldr      x21, [x0, #0x58]
L0372  adrp     x22, ext_00241
L0373  ldr      x20, [x19, #0x38]
L0374  ldr      x0, [x8]
L0375  ldr      x22, [x22, #0x30]
L0376  bl       ext_00004
L0377  ldr      x2, [x22]
L0378  mov      x1, x19
L0379  mov      x3, xzr
L0380  mov      x22, x0
L0381  bl       ext_00024
L0382  cbz      x21, L0395
L0383  adrp     x8, ext_00241
L0384  ldr      x8, [x8, #0x38]
L0385  add      x1, x19, #0x58
L0386  mov      x0, x21
L0387  mov      x3, x20
L0388  ldr      x2, [x8]
L0389  ldp      x19, x30, [sp, #0x20]
L0390  ldp      x21, x20, [sp, #0x10]
L0391  mov      x4, x22
L0392  mov      x5, xzr
L0393  ldr      x22, [sp], #0x30
L0394  b        FTimerMgr::CreateLoopTimer
L0395  bl       ext_00011
L0396  bl       ext_00012

; 98927  BuffFuncTimeAddBuff::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       BuffBaseFunc::get_Context
L0004  cbz      x0, L0011
L0005  ldr      x0, [x0, #0x58]
L0006  cbz      x0, L0011
L0007  add      x1, x19, #0x58
L0008  mov      x2, xzr
L0009  ldp      x19, x30, [sp], #0x10
L0010  b        FTimerMgr::DestroyTimer
L0011  bl       ext_00011

; 98928  BuffFuncTimeAddBuff::TryTriggerBuff()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd64]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xaa0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xd64]
L0015  ldr      x0, [x19, #0x20]
L0016  cbz      x0, L0089
L0017  mov      x1, xzr
L0018  bl       ActorEntity::get_IsDied
L0019  tbnz     w0, #0, L0085
L0020  ldr      x8, [x19, #0x20]
L0021  cbz      x8, L0089
L0022  ldrb     w9, [x8, #0x89]
L0023  cbz      w9, L0085
L0024  ldr      w1, [x19, #0x60]
L0025  ldr      x20, [x19, #0x48]
L0026  cmp      w1, #1
L0027  b.lt     L0067
L0028  ldr      x8, [x8, #0x188]
L0029  cbz      x8, L0089
L0030  ldr      x0, [x8, #0x28]
L0031  cbz      x0, L0089
L0032  adrp     x21, ext_00001
L0033  adrp     x23, ext_00001
L0034  ldr      x21, [x21, #0x698]
L0035  ldr      x23, [x23, #0xaa0]
L0036  mov      x2, xzr
L0037  bl       ActorAttrData::GetAttr
L0038  ldr      x8, [x21]
L0039  ldr      x21, [x19, #0x68]
L0040  mov      x22, x0
L0041  ldr      w9, [x8, #0xe0]
L0042  cbnz     w9, L0045
L0043  mov      x0, x8
L0044  bl       ext_00016
L0045  mov      x0, x22
L0046  mov      x1, x21
L0047  mov      x2, xzr
L0048  bl       FP::op_Multiply
L0049  mov      x1, x0
L0050  mov      x0, x20
L0051  mov      x2, xzr
L0052  bl       FP::op_Addition
L0053  ldr      x8, [x23]
L0054  ldp      x21, x20, [x19, #0x70]
L0055  mov      x22, x0
L0056  ldr      w9, [x8, #0xe0]
L0057  cbnz     w9, L0060
L0058  mov      x0, x8
L0059  bl       ext_00016
L0060  mov      x0, x22
L0061  mov      x1, x21
L0062  mov      x2, x20
L0063  mov      x3, xzr
L0064  bl       TSMath::Clamp
L0065  ldr      x8, [x19, #0x20]
L0066  mov      x20, x0
L0067  mov      x0, x8
L0068  mov      x1, x20
L0069  mov      x2, xzr
L0070  bl       BuffFuncHelper::CanTrigger
L0071  tbz      w0, #0, L0085
L0072  ldr      w0, [x19, #0x40]
L0073  ldr      x1, [x19, #0x50]
L0074  ldr      x2, [x19, #0x20]
L0075  mov      w4, #0xfab
L0076  mov      x3, xzr
L0077  mov      w5, wzr
L0078  mov      x6, xzr
L0079  bl       BuffFuncHelper::TriggerBuff
L0080  mov      x0, x19
L0081  ldp      x19, x30, [sp, #0x20]
L0082  ldp      x21, x20, [sp, #0x10]
L0083  ldp      x23, x22, [sp], #0x30
L0084  b        BuffFuncTimeAddBuff::TryTriggerPlaySkill
L0085  ldp      x19, x30, [sp, #0x20]
L0086  ldp      x21, x20, [sp, #0x10]
L0087  ldp      x23, x22, [sp], #0x30
L0088  ret
L0089  bl       ext_00011

; 98929  BuffFuncTimeAddBuff::TryTriggerPlaySkill()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      w8, [x0, #0x80]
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
L0016  ldr      w1, [x19, #0x80]
L0017  ldr      x2, [x8, #0x90]
L0018  mov      x3, xzr
L0019  bl       BattleLevelLogic::AddPlaySkillCfg
L0020  ldr      w8, [x19, #0x84]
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
L0034  ldr      w1, [x19, #0x84]
L0035  ldr      x2, [x8, #0x90]
L0036  mov      x3, xzr
L0037  ldp      x19, x30, [sp], #0x10
L0038  b        BattleLevelLogic::AddPlaySkillCfg
L0039  ldp      x19, x30, [sp], #0x10
L0040  ret
L0041  bl       ext_00011

; 98930  BuffFuncTimeAddBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00194
L0006  ldrb     w8, [x21, #0xd65]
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
L0018  strb     w8, [x21, #0xd65]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x20]
L0022  mov      w1, #3
L0023  mov      x20, x0
L0024  bl       ext_00195
L0025  str      x20, [x19, #0x50]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  mov      x1, xzr
L0030  ldr      x22, [sp], #0x30
L0031  b        BuffBaseFunc::.ctor
