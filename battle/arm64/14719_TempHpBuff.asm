; 99017  TempHpBuff::OnCreate()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xda6]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xde0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xda6]
L0020  ldr      x8, [x19, #0x18]
L0021  str      wzr, [x19, #0x80]
L0022  cbz      x8, L0366
L0023  ldr      x8, [x8, #0x18]
L0024  cbz      x8, L0366
L0025  ldr      w9, [x8, #0x18]
L0026  cbz      w9, L0367
L0027  ldr      x9, [x8, #0x20]
L0028  ldr      x8, [x19, #0x20]
L0029  str      x9, [x19, #0x38]
L0030  cbz      x8, L0366
L0031  ldr      x0, [x8, #0x188]
L0032  cbz      x0, L0366
L0033  adrp     x27, ext_00001
L0034  ldr      x27, [x27, #0xa50]
L0035  mov      x1, xzr
L0036  bl       ActorData::get_MaxHp
L0037  mov      x20, x0
L0038  ldr      x0, [x27]
L0039  ldr      x21, [x19, #0x38]
L0040  mov      x22, x1
L0041  ldr      w8, [x0, #0xe0]
L0042  cbnz     w8, L0044
L0043  bl       ext_00016
L0044  mov      x0, x20
L0045  mov      x1, x22
L0046  mov      x2, x21
L0047  mov      x3, xzr
L0048  bl       Int128::op_Multiply
L0049  ldr      x8, [x19, #0x20]
L0050  cbz      x8, L0366
L0051  mov      x20, x0
L0052  ldr      x0, [x8, #0x188]
L0053  cbz      x0, L0366
L0054  mov      x21, x1
L0055  mov      x1, xzr
L0056  bl       ActorData::get_MaxHpCount
L0057  mov      w2, w0
L0058  mov      x0, x20
L0059  mov      x1, x21
L0060  mov      x3, xzr
L0061  bl       Int128::op_Multiply
L0062  ldr      x8, [x19, #0x20]
L0063  stp      x0, x1, [x19, #0x40]
L0064  cbz      x8, L0366
L0065  ldr      x0, [x8, #0x188]
L0066  cbz      x0, L0366
L0067  mov      x1, xzr
L0068  bl       ActorData::get_CurHpBarHp
L0069  ldr      x8, [x19, #0x20]
L0070  cbz      x8, L0366
L0071  ldr      x22, [x8, #0x188]
L0072  cbz      x22, L0366
L0073  mov      x20, x0
L0074  mov      x21, x1
L0075  ldp      x0, x1, [x22, #0x68]
L0076  ldp      x2, x3, [x19, #0x40]
L0077  mov      x4, xzr
L0078  bl       Int128::op_Addition
L0079  mov      x2, x0
L0080  mov      x3, x1
L0081  mov      x0, x22
L0082  mov      x1, x2
L0083  mov      x2, x3
L0084  mov      x3, xzr
L0085  bl       ActorData::set_MaxTempHp
L0086  ldp      x22, x23, [x19, #0x40]
L0087  mov      w0, wzr
L0088  mov      x1, xzr
L0089  bl       Int128::op_Implicit
L0090  mov      x2, x0
L0091  mov      x3, x1
L0092  mov      x0, x22
L0093  mov      x1, x23
L0094  mov      x4, xzr
L0095  bl       Int128::op_GreaterThan
L0096  tbz      w0, #0, L0165
L0097  ldr      x8, [x19, #0x20]
L0098  cbz      x8, L0366
L0099  ldr      x22, [x8, #0x188]
L0100  cbz      x22, L0366
L0101  ldr      x0, [x27]
L0102  ldp      x26, x25, [x22, #0x58]
L0103  ldp      x24, x23, [x19, #0x40]
L0104  ldr      w8, [x0, #0xe0]
L0105  cbnz     w8, L0107
L0106  bl       ext_00016
L0107  mov      x0, x26
L0108  mov      x1, x25
L0109  mov      x2, x24
L0110  mov      x3, x23
L0111  mov      x4, xzr
L0112  bl       Int128::op_Addition
L0113  mov      x2, x0
L0114  mov      x3, x1
L0115  mov      x0, x22
L0116  mov      x1, x2
L0117  mov      x2, x3
L0118  mov      x3, xzr
L0119  bl       ActorData::set_TempHp
L0120  ldr      x8, [x19, #0x20]
L0121  cbz      x8, L0366
L0122  ldr      x0, [x8, #0x188]
L0123  cbz      x0, L0366
L0124  mov      x1, xzr
L0125  bl       ActorData::get_CurHpBarHp
L0126  mov      x2, x20
L0127  mov      x3, x21
L0128  mov      x4, xzr
L0129  bl       Int128::op_Subtraction
L0130  mov      x20, x0
L0131  mov      x21, x1
L0132  mov      w0, wzr
L0133  mov      x1, xzr
L0134  bl       Int128::op_Implicit
L0135  mov      x2, x0
L0136  mov      x3, x1
L0137  mov      x0, x20
L0138  mov      x1, x21
L0139  mov      x4, xzr
L0140  bl       Int128::op_GreaterThan
L0141  tbz      w0, #0, L0150
L0142  ldr      x0, [x19, #0x20]
L0143  cbz      x0, L0366
L0144  ldr      x8, [x0]
L0145  mov      x1, x20
L0146  mov      x2, x21
L0147  ldr      x9, [x8, #0x398]
L0148  ldr      x3, [x8, #0x3a0]
L0149  blr      x9
L0150  mov      x0, x19
L0151  mov      x1, xzr
L0152  bl       BuffBaseFunc::get_Context
L0153  cbz      x0, L0366
L0154  ldr      x8, [x0, #0x60]
L0155  cbz      x8, L0366
L0156  ldr      x20, [x8, #0x18]
L0157  cbz      x20, L0366
L0158  mov      x0, x20
L0159  mov      x1, xzr
L0160  bl       DamageInfo::ResetAll
L0161  adrp     x8, ext_00160
L0162  ldr      d0, [x8, #0x88]
L0163  mov      w8, #8
L0164  b        L0258
L0165  ldr      x0, [x27]
L0166  ldp      x23, x22, [x19, #0x40]
L0167  ldr      w8, [x0, #0xe0]
L0168  cbnz     w8, L0170
L0169  bl       ext_00016
L0170  mov      w0, wzr
L0171  mov      x1, xzr
L0172  bl       Int128::op_Implicit
L0173  mov      x2, x0
L0174  mov      x3, x1
L0175  mov      x0, x23
L0176  mov      x1, x22
L0177  mov      x4, xzr
L0178  bl       Int128::op_LessThan
L0179  tbz      w0, #0, L0289
L0180  ldr      x8, [x19, #0x20]
L0181  cbz      x8, L0366
L0182  ldr      x22, [x8, #0x188]
L0183  cbz      x22, L0366
L0184  ldr      x0, [x27]
L0185  ldp      x26, x25, [x22, #0x58]
L0186  ldp      x24, x23, [x19, #0x40]
L0187  ldr      w8, [x0, #0xe0]
L0188  cbnz     w8, L0190
L0189  bl       ext_00016
L0190  mov      x0, x26
L0191  mov      x1, x25
L0192  mov      x2, x24
L0193  mov      x3, x23
L0194  mov      x4, xzr
L0195  bl       Int128::op_Addition
L0196  mov      x2, x0
L0197  mov      x3, x1
L0198  mov      x0, x22
L0199  mov      x1, x2
L0200  mov      x2, x3
L0201  mov      x3, xzr
L0202  bl       ActorData::set_TempHp
L0203  ldr      x8, [x19, #0x20]
L0204  cbz      x8, L0366
L0205  ldr      x0, [x8, #0x188]
L0206  cbz      x0, L0366
L0207  mov      x1, xzr
L0208  bl       ActorData::get_CurHpBarHp
L0209  mov      x2, x0
L0210  mov      x3, x1
L0211  mov      x0, x20
L0212  mov      x1, x21
L0213  mov      x4, xzr
L0214  bl       Int128::op_Subtraction
L0215  mov      x20, x0
L0216  ldr      x0, [x19, #0x28]
L0217  mov      x21, x1
L0218  mov      x1, xzr
L0219  mov      x2, xzr
L0220  bl       ActorEntity::op_Inequality
L0221  tbz      w0, #0, L0244
L0222  ldr      x0, [x27]
L0223  ldr      w8, [x0, #0xe0]
L0224  cbnz     w8, L0226
L0225  bl       ext_00016
L0226  mov      w0, wzr
L0227  mov      x1, xzr
L0228  bl       Int128::op_Implicit
L0229  mov      x2, x0
L0230  mov      x3, x1
L0231  mov      x0, x20
L0232  mov      x1, x21
L0233  mov      x4, xzr
L0234  bl       Int128::op_GreaterThan
L0235  tbz      w0, #0, L0244
L0236  ldr      x0, [x19, #0x28]
L0237  cbz      x0, L0366
L0238  ldr      x8, [x0]
L0239  mov      x1, x20
L0240  mov      x2, x21
L0241  ldr      x9, [x8, #0x378]
L0242  ldr      x3, [x8, #0x380]
L0243  blr      x9
L0244  mov      x0, x19
L0245  mov      x1, xzr
L0246  bl       BuffBaseFunc::get_Context
L0247  cbz      x0, L0366
L0248  ldr      x8, [x0, #0x60]
L0249  cbz      x8, L0366
L0250  ldr      x20, [x8, #0x18]
L0251  cbz      x20, L0366
L0252  mov      x0, x20
L0253  mov      x1, xzr
L0254  bl       DamageInfo::ResetAll
L0255  adrp     x8, ext_00255
L0256  ldr      d0, [x8, #0x178]
L0257  mov      w8, #9
L0258  stur     d0, [x20, #0x8c]
L0259  ldr      q0, [x19, #0x40]
L0260  str      w8, [x20, #0xa8]
L0261  str      q0, [x20, #0xb0]
L0262  ldr      x21, [x19, #0x20]
L0263  cbz      x21, L0366
L0264  ldr      x22, [x21, #0x200]
L0265  mov      x0, x19
L0266  mov      x1, xzr
L0267  bl       BuffBaseFunc::get_Context
L0268  cbz      x0, L0366
L0269  ldr      x8, [x0, #0x60]
L0270  cbz      x8, L0366
L0271  ldr      x23, [x8, #0x20]
L0272  mov      x0, x19
L0273  mov      x1, xzr
L0274  bl       BuffBaseFunc::get_Context
L0275  cbz      x0, L0366
L0276  ldr      x8, [x0, #0x60]
L0277  cbz      x8, L0366
L0278  cbz      x22, L0366
L0279  adrp     x9, ext_00001
L0280  ldr      x9, [x9, #0xde0]
L0281  ldr      x5, [x8, #0x28]
L0282  mov      w1, #0x12
L0283  mov      x0, x22
L0284  ldr      x6, [x9]
L0285  mov      x2, x21
L0286  mov      x3, x20
L0287  mov      x4, x23
L0288  bl       ext_00100
L0289  ldr      x0, [x27]
L0290  ldr      w8, [x0, #0xe0]
L0291  cbnz     w8, L0293
L0292  bl       ext_00016
L0293  mov      w0, wzr
L0294  mov      x1, xzr
L0295  bl       Int128::op_Implicit
L0296  ldr      x8, [x19, #0x18]
L0297  stp      x0, x1, [x19, #0x70]
L0298  cbz      x8, L0366
L0299  ldr      x8, [x8, #0x18]
L0300  cbz      x8, L0366
L0301  ldr      w9, [x8, #0x18]
L0302  cmp      w9, #1
L0303  b.ls     L0367
L0304  adrp     x21, ext_00001
L0305  ldr      x21, [x21, #0x698]
L0306  ldr      x20, [x8, #0x28]
L0307  ldr      x0, [x21]
L0308  ldr      w9, [x0, #0xe0]
L0309  cbnz     w9, L0312
L0310  bl       ext_00016
L0311  ldr      x0, [x21]
L0312  ldr      x8, [x0, #0xb8]
L0313  mov      x0, x20
L0314  mov      x2, xzr
L0315  ldr      x1, [x8, #0x30]
L0316  bl       FP::op_Inequality
L0317  and      w8, w0, #1
L0318  strb     w8, [x19, #0x50]
L0319  tbz      w0, #0, L0360
L0320  ldr      x8, [x19, #0x18]
L0321  cbz      x8, L0366
L0322  ldr      x9, [x8, #0x18]
L0323  cbz      x9, L0366
L0324  ldr      w10, [x9, #0x18]
L0325  cmp      w10, #2
L0326  b.ls     L0367
L0327  ldr      x9, [x9, #0x30]
L0328  str      x9, [x19, #0x58]
L0329  ldr      x9, [x8, #0x18]
L0330  cbz      x9, L0366
L0331  ldr      w10, [x9, #0x18]
L0332  cmp      w10, #3
L0333  b.ls     L0367
L0334  ldr      x9, [x9, #0x38]
L0335  str      x9, [x19, #0x60]
L0336  ldr      x20, [x8, #0x18]
L0337  cbz      x20, L0366
L0338  ldr      x0, [x21]
L0339  ldr      w8, [x0, #0xe0]
L0340  cbnz     w8, L0342
L0341  bl       ext_00016
L0342  ldr      w8, [x20, #0x18]
L0343  cmp      w8, #4
L0344  b.ls     L0367
L0345  add      x0, x20, #0x40
L0346  mov      x1, xzr
L0347  bl       FP::AsInt
L0348  ldr      x8, [x19, #0x18]
L0349  str      w0, [x19, #0x68]
L0350  cbz      x8, L0366
L0351  ldr      x8, [x8, #0x18]
L0352  cbz      x8, L0366
L0353  ldr      w9, [x8, #0x18]
L0354  cmp      w9, #5
L0355  b.ls     L0367
L0356  add      x0, x8, #0x48
L0357  mov      x1, xzr
L0358  bl       FP::AsInt
L0359  str      w0, [x19, #0x6c]
L0360  ldp      x19, x30, [sp, #0x40]
L0361  ldp      x21, x20, [sp, #0x30]
L0362  ldp      x23, x22, [sp, #0x20]
L0363  ldp      x25, x24, [sp, #0x10]
L0364  ldp      x27, x26, [sp], #0x50
L0365  ret
L0366  bl       ext_00011
L0367  bl       ext_00012

; 99018  TempHpBuff::CanDiedInTempHpBuff(caster)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xda7]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xde0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xda7]
L0016  ldrb     w8, [x19, #0x50]
L0017  cbz      w8, L0070
L0018  ldr      x8, [x19, #0x20]
L0019  cbz      x8, L0221
L0020  ldr      x0, [x8, #0x188]
L0021  cbz      x0, L0221
L0022  adrp     x24, ext_00001
L0023  ldr      x24, [x24, #0xa50]
L0024  mov      x1, xzr
L0025  bl       ActorData::get_MaxHp
L0026  mov      x20, x0
L0027  ldr      x0, [x24]
L0028  ldr      x21, [x19, #0x58]
L0029  mov      x22, x1
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  mov      x0, x20
L0034  mov      x1, x22
L0035  mov      x2, x21
L0036  mov      x3, xzr
L0037  bl       Int128::op_Multiply
L0038  ldr      x8, [x19, #0x20]
L0039  cbz      x8, L0221
L0040  mov      x20, x0
L0041  ldr      x0, [x8, #0x188]
L0042  cbz      x0, L0221
L0043  mov      x21, x1
L0044  mov      x1, xzr
L0045  bl       ActorData::get_RealMaxHp
L0046  mov      x2, x20
L0047  mov      x3, x21
L0048  mov      x4, xzr
L0049  bl       Int128::op_Subtraction
L0050  mov      x22, x0
L0051  mov      x23, x1
L0052  mov      w0, wzr
L0053  mov      x1, xzr
L0054  bl       Int128::op_Implicit
L0055  mov      x2, x0
L0056  mov      x3, x1
L0057  mov      x0, x22
L0058  mov      x1, x23
L0059  mov      x4, xzr
L0060  bl       Int128::op_LessThanOrEqual
L0061  tbz      w0, #0, L0072
L0062  ldr      x9, [x19, #0x20]
L0063  cbz      x9, L0221
L0064  ldr      x8, [x19, #0x10]
L0065  cbz      x8, L0221
L0066  ldr      x0, [x9, #0xa0]
L0067  cbz      x0, L0221
L0068  ldr      w1, [x8, #0x14]
L0069  bl       BuffManger::RmvBuff
L0070  mov      w0, #1
L0071  b        L0216
L0072  ldr      w22, [x19, #0x80]
L0073  mov      x0, x19
L0074  mov      x1, xzr
L0075  bl       BuffBaseFunc::get_Context
L0076  cbz      x0, L0221
L0077  ldr      x8, [x0, #0x28]
L0078  cbz      x8, L0221
L0079  ldr      w8, [x8, #0x54]
L0080  cmp      w22, w8
L0081  b.eq     L0215
L0082  mov      x0, x19
L0083  mov      x1, xzr
L0084  bl       BuffBaseFunc::get_Context
L0085  cbz      x0, L0221
L0086  ldr      x8, [x0, #0x28]
L0087  cbz      x8, L0221
L0088  ldr      w8, [x8, #0x54]
L0089  mov      x0, x19
L0090  mov      x1, xzr
L0091  str      w8, [x19, #0x80]
L0092  bl       BuffBaseFunc::get_Context
L0093  cbz      x0, L0221
L0094  ldr      x8, [x0, #0x60]
L0095  cbz      x8, L0221
L0096  ldr      x22, [x8, #0x18]
L0097  cbz      x22, L0221
L0098  mov      x0, x22
L0099  mov      x1, xzr
L0100  bl       DamageInfo::ResetAll
L0101  adrp     x8, ext_00255
L0102  ldr      d0, [x8, #0x178]
L0103  stur     d0, [x22, #0x8c]
L0104  ldr      x0, [x24]
L0105  ldr      w8, [x0, #0xe0]
L0106  cbnz     w8, L0108
L0107  bl       ext_00016
L0108  mov      x0, x20
L0109  mov      x1, x21
L0110  mov      x2, xzr
L0111  bl       Int128::op_UnaryNegation
L0112  mov      w8, #9
L0113  stp      x0, x1, [x22, #0xb0]
L0114  str      w8, [x22, #0xa8]
L0115  ldr      x23, [x19, #0x20]
L0116  cbz      x23, L0221
L0117  ldr      x24, [x23, #0x200]
L0118  mov      x0, x19
L0119  mov      x1, xzr
L0120  bl       BuffBaseFunc::get_Context
L0121  cbz      x0, L0221
L0122  ldr      x8, [x0, #0x60]
L0123  cbz      x8, L0221
L0124  ldr      x25, [x8, #0x20]
L0125  mov      x0, x19
L0126  mov      x1, xzr
L0127  bl       BuffBaseFunc::get_Context
L0128  cbz      x0, L0221
L0129  ldr      x8, [x0, #0x60]
L0130  cbz      x8, L0221
L0131  cbz      x24, L0221
L0132  adrp     x9, ext_00001
L0133  ldr      x9, [x9, #0xde0]
L0134  ldr      x5, [x8, #0x28]
L0135  mov      w1, #0x12
L0136  mov      x0, x24
L0137  ldr      x6, [x9]
L0138  mov      x2, x23
L0139  mov      x3, x22
L0140  mov      x4, x25
L0141  bl       ext_00100
L0142  ldr      x8, [x19, #0x20]
L0143  cbz      x8, L0221
L0144  ldr      x22, [x8, #0x188]
L0145  cbz      x22, L0221
L0146  ldp      x0, x1, [x22, #0x68]
L0147  mov      x2, x20
L0148  mov      x3, x21
L0149  mov      x4, xzr
L0150  bl       Int128::op_Subtraction
L0151  mov      x2, x0
L0152  mov      x3, x1
L0153  mov      x0, x22
L0154  mov      x1, x2
L0155  mov      x2, x3
L0156  mov      x3, xzr
L0157  bl       ActorData::set_MaxTempHp
L0158  ldp      x0, x1, [x19, #0x70]
L0159  mov      x2, x20
L0160  mov      x3, x21
L0161  mov      x4, xzr
L0162  bl       Int128::op_Addition
L0163  ldr      x8, [x19, #0x20]
L0164  stp      x0, x1, [x19, #0x70]
L0165  cbz      x8, L0221
L0166  ldr      x0, [x8, #0x188]
L0167  cbz      x0, L0221
L0168  mov      x1, xzr
L0169  bl       ActorData::get_RealMaxHp
L0170  ldr      x2, [x19, #0x60]
L0171  mov      x3, xzr
L0172  bl       Int128::op_Multiply
L0173  ldr      x8, [x19, #0x20]
L0174  cbz      x8, L0221
L0175  mov      x20, x0
L0176  ldr      x0, [x8, #0x188]
L0177  cbz      x0, L0221
L0178  mov      x21, x1
L0179  mov      x1, x20
L0180  mov      x2, x21
L0181  mov      x3, xzr
L0182  bl       ActorData::set_HP
L0183  ldr      x0, [x19, #0x20]
L0184  cbz      x0, L0221
L0185  ldr      x8, [x0]
L0186  mov      x1, x20
L0187  mov      x2, x21
L0188  ldr      x9, [x8, #0x398]
L0189  ldr      x3, [x8, #0x3a0]
L0190  blr      x9
L0191  ldr      w1, [x19, #0x68]
L0192  cmp      w1, #1
L0193  b.lt     L0203
L0194  ldr      x2, [x19, #0x20]
L0195  cbz      x2, L0221
L0196  ldr      x0, [x2, #0xa0]
L0197  cbz      x0, L0221
L0198  mov      w3, wzr
L0199  mov      w4, wzr
L0200  mov      w5, wzr
L0201  mov      w6, wzr
L0202  bl       BuffManger::AddBuff
L0203  ldr      w1, [x19, #0x6c]
L0204  cmp      w1, #1
L0205  b.lt     L0215
L0206  ldr      x2, [x19, #0x20]
L0207  cbz      x2, L0221
L0208  ldr      x0, [x2, #0xa0]
L0209  cbz      x0, L0221
L0210  mov      w3, wzr
L0211  mov      w4, wzr
L0212  mov      w5, wzr
L0213  mov      w6, wzr
L0214  bl       BuffManger::AddBuff
L0215  mov      w0, wzr
L0216  ldp      x19, x30, [sp, #0x30]
L0217  ldp      x21, x20, [sp, #0x20]
L0218  ldp      x23, x22, [sp, #0x10]
L0219  ldp      x25, x24, [sp], #0x40
L0220  ret
L0221  bl       ext_00011

; 99019  TempHpBuff::OnDestroy()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xda8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xa50]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xda8]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       BuffBaseFunc::OnDestroy
L0016  ldr      x8, [x19, #0x20]
L0017  cbz      x8, L0152
L0018  ldr      x20, [x8, #0x188]
L0019  cbz      x20, L0152
L0020  adrp     x25, ext_00001
L0021  ldr      x25, [x25, #0xa50]
L0022  ldp      x24, x23, [x20, #0x68]
L0023  ldp      x22, x21, [x19, #0x40]
L0024  ldr      x0, [x25]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  mov      x0, x24
L0029  mov      x1, x23
L0030  mov      x2, x22
L0031  mov      x3, x21
L0032  mov      x4, xzr
L0033  bl       Int128::op_Subtraction
L0034  mov      x2, x0
L0035  mov      x3, x1
L0036  mov      x0, x20
L0037  mov      x1, x2
L0038  mov      x2, x3
L0039  mov      x3, xzr
L0040  bl       ActorData::set_MaxTempHp
L0041  ldr      x8, [x19, #0x20]
L0042  cbz      x8, L0152
L0043  ldr      x20, [x8, #0x188]
L0044  cbz      x20, L0152
L0045  ldp      x0, x1, [x20, #0x68]
L0046  ldp      x2, x3, [x19, #0x70]
L0047  mov      x4, xzr
L0048  bl       Int128::op_Addition
L0049  mov      x2, x0
L0050  mov      x3, x1
L0051  mov      x0, x20
L0052  mov      x1, x2
L0053  mov      x2, x3
L0054  mov      x3, xzr
L0055  bl       ActorData::set_MaxTempHp
L0056  ldr      x8, [x19, #0x20]
L0057  cbz      x8, L0152
L0058  ldr      x8, [x8, #0x188]
L0059  cbz      x8, L0152
L0060  ldp      x20, x21, [x8, #0x68]
L0061  mov      w0, wzr
L0062  mov      x1, xzr
L0063  bl       Int128::op_Implicit
L0064  mov      x2, x0
L0065  mov      x3, x1
L0066  mov      x0, x20
L0067  mov      x1, x21
L0068  mov      x4, xzr
L0069  bl       Int128::op_LessThanOrEqual
L0070  ldr      x8, [x19, #0x20]
L0071  cbz      x8, L0152
L0072  ldr      x20, [x8, #0x188]
L0073  tbz      w0, #0, L0083
L0074  ldr      x0, [x25]
L0075  ldr      w8, [x0, #0xe0]
L0076  cbnz     w8, L0078
L0077  bl       ext_00016
L0078  mov      w0, wzr
L0079  mov      x1, xzr
L0080  bl       Int128::op_Implicit
L0081  cbnz     x20, L0103
L0082  b        L0152
L0083  cbz      x20, L0152
L0084  ldr      x0, [x25]
L0085  ldp      x22, x21, [x20, #0x58]
L0086  ldr      w8, [x0, #0xe0]
L0087  cbnz     w8, L0089
L0088  bl       ext_00016
L0089  mov      w0, wzr
L0090  mov      x1, xzr
L0091  bl       Int128::op_Implicit
L0092  ldr      x8, [x19, #0x20]
L0093  cbz      x8, L0152
L0094  ldr      x8, [x8, #0x188]
L0095  cbz      x8, L0152
L0096  ldp      x4, x5, [x8, #0x68]
L0097  mov      x2, x0
L0098  mov      x3, x1
L0099  mov      x0, x22
L0100  mov      x1, x21
L0101  mov      x6, xzr
L0102  bl       Int128::Clamp
L0103  mov      x2, x0
L0104  mov      x3, x1
L0105  mov      x0, x20
L0106  mov      x1, x2
L0107  mov      x2, x3
L0108  mov      x3, xzr
L0109  bl       ActorData::set_TempHp
L0110  ldr      x8, [x19, #0x20]
L0111  cbz      x8, L0152
L0112  ldr      x0, [x8, #0x188]
L0113  cbz      x0, L0152
L0114  mov      x1, xzr
L0115  bl       ActorData::get_RealHp
L0116  mov      x20, x0
L0117  ldr      x0, [x25]
L0118  mov      x21, x1
L0119  ldr      w8, [x0, #0xe0]
L0120  cbnz     w8, L0122
L0121  bl       ext_00016
L0122  mov      w0, wzr
L0123  mov      x1, xzr
L0124  bl       Int128::op_Implicit
L0125  mov      x2, x0
L0126  mov      x3, x1
L0127  mov      x0, x20
L0128  mov      x1, x21
L0129  mov      x4, xzr
L0130  bl       Int128::op_LessThanOrEqual
L0131  tbz      w0, #0, L0138
L0132  mov      x0, x19
L0133  mov      x1, xzr
L0134  bl       BuffBaseFunc::get_Context
L0135  cbz      x0, L0152
L0136  ldrb     w8, [x0, #0xa8]
L0137  cbz      w8, L0143
L0138  ldp      x19, x30, [sp, #0x30]
L0139  ldp      x21, x20, [sp, #0x20]
L0140  ldp      x23, x22, [sp, #0x10]
L0141  ldp      x25, x24, [sp], #0x40
L0142  ret
L0143  ldr      x0, [x19, #0x20]
L0144  cbz      x0, L0152
L0145  ldp      x19, x30, [sp, #0x30]
L0146  ldp      x21, x20, [sp, #0x20]
L0147  ldp      x23, x22, [sp, #0x10]
L0148  mov      w1, #1
L0149  mov      x2, xzr
L0150  ldp      x25, x24, [sp], #0x40
L0151  b        ActorEntity::TriggerDie
L0152  bl       ext_00011

; 99020  TempHpBuff::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
