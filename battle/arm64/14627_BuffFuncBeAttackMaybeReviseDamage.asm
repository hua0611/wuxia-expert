; 98673  BuffFuncBeAttackMaybeReviseDamage::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcb3]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xcb3]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0223
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0223
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0224
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  str      w0, [x19, #0x38]
L0028  cbz      x8, L0223
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0223
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0224
L0034  ldr      x20, [x8, #0x28]
L0035  mov      w0, #0x2710
L0036  mov      x1, xzr
L0037  bl       FP::op_Implicit
L0038  mov      x1, x0
L0039  mov      x0, x20
L0040  mov      x2, xzr
L0041  bl       FP::op_Division
L0042  ldr      x8, [x19, #0x18]
L0043  str      x0, [x19, #0x40]
L0044  cbz      x8, L0223
L0045  ldr      x8, [x8, #0x18]
L0046  cbz      x8, L0223
L0047  ldr      w9, [x8, #0x18]
L0048  cmp      w9, #2
L0049  b.ls     L0224
L0050  ldr      x20, [x8, #0x30]
L0051  mov      w0, #0x2710
L0052  mov      x1, xzr
L0053  bl       FP::op_Implicit
L0054  mov      x1, x0
L0055  mov      x0, x20
L0056  mov      x2, xzr
L0057  bl       FP::op_Division
L0058  ldr      x8, [x19, #0x18]
L0059  str      x0, [x19, #0x48]
L0060  cbz      x8, L0223
L0061  ldr      x8, [x8, #0x18]
L0062  cbz      x8, L0223
L0063  ldr      w9, [x8, #0x18]
L0064  cmp      w9, #3
L0065  b.ls     L0224
L0066  ldr      x20, [x8, #0x38]
L0067  mov      w0, #0x2710
L0068  mov      x1, xzr
L0069  bl       FP::op_Implicit
L0070  mov      x1, x0
L0071  mov      x0, x20
L0072  mov      x2, xzr
L0073  bl       FP::op_Division
L0074  ldr      x8, [x19, #0x18]
L0075  str      x0, [x19, #0x50]
L0076  cbz      x8, L0223
L0077  ldr      x8, [x8, #0x18]
L0078  cbz      x8, L0223
L0079  ldr      w9, [x8, #0x18]
L0080  cmp      w9, #4
L0081  b.ls     L0224
L0082  ldr      x20, [x8, #0x40]
L0083  mov      w0, #0x2710
L0084  mov      x1, xzr
L0085  bl       FP::op_Implicit
L0086  mov      x1, x0
L0087  mov      x0, x20
L0088  mov      x2, xzr
L0089  bl       FP::op_Division
L0090  ldr      x8, [x19, #0x18]
L0091  str      x0, [x19, #0x58]
L0092  cbz      x8, L0223
L0093  ldr      x8, [x8, #0x18]
L0094  cbz      x8, L0223
L0095  ldr      w9, [x8, #0x18]
L0096  cmp      w9, #5
L0097  b.ls     L0224
L0098  add      x0, x8, #0x48
L0099  mov      x1, xzr
L0100  bl       FP::AsInt
L0101  ldr      x8, [x19, #0x18]
L0102  str      w0, [x19, #0x60]
L0103  cbz      x8, L0223
L0104  ldr      x8, [x8, #0x18]
L0105  cbz      x8, L0223
L0106  ldr      w9, [x8, #0x18]
L0107  cmp      w9, #6
L0108  b.ls     L0224
L0109  ldr      x20, [x8, #0x50]
L0110  mov      w0, #0x2710
L0111  mov      x1, xzr
L0112  bl       FP::op_Implicit
L0113  mov      x1, x0
L0114  mov      x0, x20
L0115  mov      x2, xzr
L0116  bl       FP::op_Division
L0117  ldr      x8, [x19, #0x18]
L0118  str      x0, [x19, #0x68]
L0119  cbz      x8, L0223
L0120  ldr      x8, [x8, #0x18]
L0121  cbz      x8, L0223
L0122  ldr      w9, [x8, #0x18]
L0123  cmp      w9, #7
L0124  b.ls     L0224
L0125  add      x0, x8, #0x58
L0126  mov      x1, xzr
L0127  bl       FP::AsInt
L0128  ldr      x8, [x19, #0x18]
L0129  str      w0, [x19, #0x70]
L0130  cbz      x8, L0223
L0131  ldr      x8, [x8, #0x18]
L0132  cbz      x8, L0223
L0133  ldr      w9, [x8, #0x18]
L0134  cmp      w9, #8
L0135  b.ls     L0224
L0136  ldr      x20, [x8, #0x60]
L0137  mov      w0, #0x2710
L0138  mov      x1, xzr
L0139  bl       FP::op_Implicit
L0140  mov      x1, x0
L0141  mov      x0, x20
L0142  mov      x2, xzr
L0143  bl       FP::op_Division
L0144  ldr      x8, [x19, #0x18]
L0145  str      x0, [x19, #0x78]
L0146  cbz      x8, L0223
L0147  ldr      x8, [x8, #0x18]
L0148  cbz      x8, L0223
L0149  ldr      w9, [x8, #0x18]
L0150  cmp      w9, #9
L0151  b.ls     L0224
L0152  ldr      x20, [x8, #0x68]
L0153  mov      w0, #0x2710
L0154  mov      x1, xzr
L0155  bl       FP::op_Implicit
L0156  mov      x1, x0
L0157  mov      x0, x20
L0158  mov      x2, xzr
L0159  bl       FP::op_Division
L0160  ldr      x8, [x19, #0x18]
L0161  str      x0, [x19, #0x80]
L0162  cbz      x8, L0223
L0163  ldr      x8, [x8, #0x18]
L0164  cbz      x8, L0223
L0165  ldr      w9, [x8, #0x18]
L0166  cmp      w9, #0xa
L0167  b.ls     L0224
L0168  add      x0, x8, #0x70
L0169  mov      x1, xzr
L0170  bl       FP::AsInt
L0171  ldr      x8, [x19, #0x18]
L0172  str      w0, [x19, #0x88]
L0173  cbz      x8, L0223
L0174  ldr      x8, [x8, #0x18]
L0175  cbz      x8, L0223
L0176  ldr      w9, [x8, #0x18]
L0177  cmp      w9, #0xb
L0178  b.ls     L0224
L0179  ldr      x20, [x8, #0x78]
L0180  mov      w0, #0x2710
L0181  mov      x1, xzr
L0182  bl       FP::op_Implicit
L0183  mov      x1, x0
L0184  mov      x0, x20
L0185  mov      x2, xzr
L0186  bl       FP::op_Division
L0187  ldr      x8, [x19, #0x18]
L0188  str      x0, [x19, #0x90]
L0189  cbz      x8, L0223
L0190  ldr      x8, [x8, #0x18]
L0191  cbz      x8, L0223
L0192  ldr      w9, [x8, #0x18]
L0193  cmp      w9, #0xc
L0194  b.ls     L0224
L0195  ldr      x20, [x8, #0x80]
L0196  mov      w0, #0x2710
L0197  mov      x1, xzr
L0198  bl       FP::op_Implicit
L0199  mov      x1, x0
L0200  mov      x0, x20
L0201  mov      x2, xzr
L0202  bl       FP::op_Division
L0203  ldr      x8, [x19, #0x18]
L0204  str      x0, [x19, #0x98]
L0205  cbz      x8, L0223
L0206  ldr      x8, [x8, #0x18]
L0207  cbz      x8, L0223
L0208  ldr      w9, [x8, #0x18]
L0209  cmp      w9, #0xd
L0210  b.ls     L0224
L0211  ldr      x20, [x8, #0x88]
L0212  mov      w0, #0x2710
L0213  mov      x1, xzr
L0214  bl       FP::op_Implicit
L0215  mov      x1, x0
L0216  mov      x0, x20
L0217  mov      x2, xzr
L0218  bl       FP::op_Division
L0219  str      x0, [x19, #0xa0]
L0220  ldp      x19, x30, [sp, #0x10]
L0221  ldr      x20, [sp], #0x20
L0222  ret
L0223  bl       ext_00011
L0224  bl       ext_00012

; 98674  BuffFuncBeAttackMaybeReviseDamage::TryReviseDamage(caster, damageInfo)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xcb4]
L0007  mov      x21, x2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xaa0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x22, #0xcb4]
L0022  ldr      w1, [x19, #0x70]
L0023  adrp     x26, ext_00001
L0024  adrp     x27, ext_00001
L0025  ldp      x23, x22, [x19, #0x40]
L0026  ldr      x26, [x26, #0x698]
L0027  ldr      x27, [x27, #0xaa0]
L0028  cmp      w1, #1
L0029  b.lt     L0069
L0030  ldr      x8, [x19, #0x20]
L0031  cbz      x8, L0252
L0032  ldr      x8, [x8, #0x188]
L0033  cbz      x8, L0252
L0034  ldr      x0, [x8, #0x28]
L0035  cbz      x0, L0252
L0036  mov      x2, xzr
L0037  bl       ActorAttrData::GetAttr
L0038  ldr      x8, [x26]
L0039  ldr      x24, [x19, #0x78]
L0040  mov      x25, x0
L0041  ldr      w9, [x8, #0xe0]
L0042  cbnz     w9, L0045
L0043  mov      x0, x8
L0044  bl       ext_00016
L0045  mov      x0, x25
L0046  mov      x1, x24
L0047  mov      x2, xzr
L0048  bl       FP::op_Multiply
L0049  mov      x1, x0
L0050  mov      x0, x23
L0051  mov      x2, xzr
L0052  bl       FP::op_Addition
L0053  ldr      x9, [x26]
L0054  ldr      x8, [x27]
L0055  ldr      x23, [x19, #0x80]
L0056  mov      x25, x0
L0057  ldr      x9, [x9, #0xb8]
L0058  ldr      w10, [x8, #0xe0]
L0059  ldr      x24, [x9, #0x30]
L0060  cbnz     w10, L0063
L0061  mov      x0, x8
L0062  bl       ext_00016
L0063  mov      x0, x25
L0064  mov      x1, x24
L0065  mov      x2, x23
L0066  mov      x3, xzr
L0067  bl       TSMath::Clamp
L0068  mov      x23, x0
L0069  ldr      w1, [x19, #0x88]
L0070  cmp      w1, #1
L0071  b.lt     L0108
L0072  ldr      x8, [x19, #0x20]
L0073  cbz      x8, L0252
L0074  ldr      x8, [x8, #0x188]
L0075  cbz      x8, L0252
L0076  ldr      x0, [x8, #0x28]
L0077  cbz      x0, L0252
L0078  mov      x2, xzr
L0079  bl       ActorAttrData::GetAttr
L0080  ldr      x8, [x26]
L0081  ldr      x24, [x19, #0x90]
L0082  mov      x25, x0
L0083  ldr      w9, [x8, #0xe0]
L0084  cbnz     w9, L0087
L0085  mov      x0, x8
L0086  bl       ext_00016
L0087  mov      x0, x25
L0088  mov      x1, x24
L0089  mov      x2, xzr
L0090  bl       FP::op_Multiply
L0091  mov      x1, x0
L0092  mov      x0, x22
L0093  mov      x2, xzr
L0094  bl       FP::op_Addition
L0095  ldr      x8, [x27]
L0096  ldp      x24, x22, [x19, #0x98]
L0097  mov      x25, x0
L0098  ldr      w9, [x8, #0xe0]
L0099  cbnz     w9, L0102
L0100  mov      x0, x8
L0101  bl       ext_00016
L0102  mov      x0, x25
L0103  mov      x1, x24
L0104  mov      x2, x22
L0105  mov      x3, xzr
L0106  bl       TSMath::Clamp
L0107  mov      x22, x0
L0108  mov      x0, x19
L0109  mov      x1, xzr
L0110  bl       BuffBaseFunc::get_Context
L0111  cbz      x0, L0252
L0112  ldr      x0, [x0, #0x30]
L0113  cbz      x0, L0252
L0114  mov      x1, xzr
L0115  bl       TSRandom::Next01
L0116  ldr      x8, [x26]
L0117  mov      x24, x0
L0118  ldr      w9, [x8, #0xe0]
L0119  cbnz     w9, L0122
L0120  mov      x0, x8
L0121  bl       ext_00016
L0122  mov      x0, x23
L0123  mov      x1, x24
L0124  mov      x2, xzr
L0125  bl       FP::op_GreaterThanOrEqual
L0126  tbz      w0, #0, L0246
L0127  cbz      x21, L0252
L0128  ldr      x0, [x26]
L0129  adrp     x25, ext_00001
L0130  ldp      x24, x23, [x21, #0x10]
L0131  ldr      w8, [x0, #0xe0]
L0132  ldr      x25, [x25, #0xa50]
L0133  cbnz     w8, L0136
L0134  bl       ext_00016
L0135  ldr      x0, [x26]
L0136  ldr      x8, [x0, #0xb8]
L0137  mov      x1, x22
L0138  mov      x2, xzr
L0139  ldr      x0, [x8, #0x18]
L0140  bl       FP::op_Addition
L0141  ldr      x8, [x25]
L0142  mov      x22, x0
L0143  ldr      w9, [x8, #0xe0]
L0144  cbnz     w9, L0147
L0145  mov      x0, x8
L0146  bl       ext_00016
L0147  mov      x0, x24
L0148  mov      x1, x23
L0149  mov      x2, x22
L0150  mov      x3, xzr
L0151  bl       Int128::op_Multiply
L0152  mov      x22, x0
L0153  mov      x23, x1
L0154  stp      x0, x1, [x21, #0x10]
L0155  mov      w0, wzr
L0156  mov      x1, xzr
L0157  bl       Int128::op_Implicit
L0158  mov      x2, x0
L0159  mov      x3, x1
L0160  mov      x0, x22
L0161  mov      x1, x23
L0162  mov      x4, xzr
L0163  bl       Int128::op_Equality
L0164  tbz      w0, #0, L0167
L0165  mov      w8, #1
L0166  str      w8, [x21, #0xa8]
L0167  ldr      x0, [x26]
L0168  ldr      x22, [x19, #0x58]
L0169  ldr      w8, [x0, #0xe0]
L0170  cbnz     w8, L0172
L0171  bl       ext_00016
L0172  mov      w0, wzr
L0173  mov      x1, xzr
L0174  bl       FP::op_Implicit
L0175  mov      x1, x0
L0176  mov      x0, x22
L0177  mov      x2, xzr
L0178  bl       FP::op_GreaterThan
L0179  tbz      w0, #0, L0208
L0180  ldr      x8, [x19, #0x20]
L0181  cbz      x8, L0252
L0182  ldr      x0, [x8, #0x188]
L0183  cbz      x0, L0252
L0184  mov      x1, xzr
L0185  bl       ActorData::get_SingleHpRealMaxHp
L0186  mov      x22, x0
L0187  ldr      x0, [x25]
L0188  ldr      x23, [x19, #0x58]
L0189  mov      x24, x1
L0190  ldr      w8, [x0, #0xe0]
L0191  cbnz     w8, L0193
L0192  bl       ext_00016
L0193  mov      x0, x22
L0194  mov      x1, x24
L0195  mov      x2, x23
L0196  mov      x3, xzr
L0197  bl       Int128::op_Multiply
L0198  mov      x22, x0
L0199  ldp      x0, x8, [x21, #0x10]
L0200  mov      x23, x1
L0201  mov      x2, x22
L0202  mov      x3, x23
L0203  mov      x1, x8
L0204  mov      x4, xzr
L0205  bl       Int128::op_GreaterThan
L0206  tbz      w0, #0, L0208
L0207  stp      x22, x23, [x21, #0x10]
L0208  ldr      x0, [x26]
L0209  ldr      x21, [x19, #0x68]
L0210  ldr      w8, [x0, #0xe0]
L0211  cbnz     w8, L0214
L0212  bl       ext_00016
L0213  ldr      x0, [x26]
L0214  ldr      x8, [x0, #0xb8]
L0215  mov      x0, x21
L0216  mov      x2, xzr
L0217  ldr      x1, [x8, #0x30]
L0218  bl       FP::op_GreaterThan
L0219  tbz      w0, #0, L0246
L0220  mov      x0, x19
L0221  mov      x1, xzr
L0222  bl       BuffBaseFunc::get_Context
L0223  cbz      x0, L0252
L0224  ldr      x0, [x0, #0x60]
L0225  cbz      x0, L0252
L0226  ldr      x1, [x19, #0x68]
L0227  mov      x2, xzr
L0228  bl       SkillDamageHelper::TestRate
L0229  tbz      w0, #0, L0246
L0230  cbz      x20, L0252
L0231  ldr      x0, [x20, #0xa0]
L0232  cbz      x0, L0252
L0233  ldr      x2, [x19, #0x20]
L0234  ldr      w1, [x19, #0x60]
L0235  ldp      x19, x30, [sp, #0x40]
L0236  ldp      x21, x20, [sp, #0x30]
L0237  ldp      x23, x22, [sp, #0x20]
L0238  ldp      x25, x24, [sp, #0x10]
L0239  mov      w3, wzr
L0240  mov      w4, wzr
L0241  mov      w5, wzr
L0242  mov      w6, wzr
L0243  mov      x7, xzr
L0244  ldp      x27, x26, [sp], #0x50
L0245  b        BuffManger::AddBuff
L0246  ldp      x19, x30, [sp, #0x40]
L0247  ldp      x21, x20, [sp, #0x30]
L0248  ldp      x23, x22, [sp, #0x20]
L0249  ldp      x25, x24, [sp, #0x10]
L0250  ldp      x27, x26, [sp], #0x50
L0251  ret
L0252  bl       ext_00011

; 98675  BuffFuncBeAttackMaybeReviseDamage::ProcessBeDamage(caster, damageInfo)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xcb5]
L0006  mov      x19, x2
L0007  mov      x20, x1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xcb5]
L0015  ldr      w8, [x21, #0x38]
L0016  sub      w8, w8, #1
L0017  cmp      w8, #3
L0018  b.hi     L0067
L0019  adrp     x9, ext_00114
L0020  add      x9, x9, #0xbc2
L0021  adr      x10, L0025
L0022  ldrb     w11, [x9, x8]
L0023  add      x10, x10, x11, lsl #2
L0024  br       x10
L0025  cbz      x19, L0072
L0026  ldrb     w8, [x19, #0x20]
L0027  cbnz     w8, L0032
L0028  b        L0067
L0029  cbz      x19, L0072
L0030  ldrb     w8, [x19, #0x21]
L0031  cbz      w8, L0067
L0032  mov      x0, x21
L0033  mov      x1, x20
L0034  mov      x2, x19
L0035  ldp      x19, x30, [sp, #0x30]
L0036  ldp      x21, x20, [sp, #0x20]
L0037  ldp      x23, x22, [sp, #0x10]
L0038  ldr      x24, [sp], #0x40
L0039  b        BuffFuncBeAttackMaybeReviseDamage::TryReviseDamage
L0040  ldr      x8, [x21, #0x20]
L0041  cbz      x8, L0072
L0042  ldr      x0, [x8, #0x188]
L0043  cbz      x0, L0072
L0044  adrp     x23, ext_00001
L0045  ldr      x23, [x23, #0xa50]
L0046  mov      x1, xzr
L0047  bl       ActorData::get_SingleHpRealMaxHp
L0048  mov      x22, x0
L0049  ldr      x0, [x23]
L0050  ldr      x23, [x21, #0x50]
L0051  mov      x24, x1
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  mov      x0, x22
L0056  mov      x1, x24
L0057  mov      x2, x23
L0058  mov      x3, xzr
L0059  bl       Int128::op_Multiply
L0060  cbz      x19, L0072
L0061  mov      x2, x0
L0062  mov      x3, x1
L0063  ldp      x0, x1, [x19, #0x10]
L0064  mov      x4, xzr
L0065  bl       Int128::op_GreaterThanOrEqual
L0066  tbnz     w0, #0, L0032
L0067  ldp      x19, x30, [sp, #0x30]
L0068  ldp      x21, x20, [sp, #0x20]
L0069  ldp      x23, x22, [sp, #0x10]
L0070  ldr      x24, [sp], #0x40
L0071  ret
L0072  bl       ext_00011

; 98676  BuffFuncBeAttackMaybeReviseDamage::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
