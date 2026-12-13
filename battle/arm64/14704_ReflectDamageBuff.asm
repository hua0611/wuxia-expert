; 98976  ReflectDamageBuff::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd87]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd87]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0107
L0013  ldr      x9, [x8, #0x18]
L0014  cbz      x9, L0107
L0015  ldr      w10, [x9, #0x18]
L0016  cmp      w10, #1
L0017  b.ls     L0108
L0018  ldr      x9, [x9, #0x28]
L0019  str      x9, [x19, #0x38]
L0020  ldr      x20, [x8, #0x18]
L0021  cbz      x20, L0107
L0022  adrp     x8, ext_00001
L0023  ldr      x8, [x8, #0x698]
L0024  ldr      x0, [x8]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  ldr      w8, [x20, #0x18]
L0029  cbz      w8, L0108
L0030  add      x0, x20, #0x20
L0031  mov      x1, xzr
L0032  bl       FP::AsInt
L0033  ldr      x8, [x19, #0x18]
L0034  str      w0, [x19, #0x40]
L0035  cbz      x8, L0107
L0036  ldr      x9, [x8, #0x18]
L0037  cbz      x9, L0107
L0038  ldr      w10, [x9, #0x18]
L0039  cmp      w10, #2
L0040  b.ls     L0108
L0041  ldr      x9, [x9, #0x30]
L0042  str      x9, [x19, #0x48]
L0043  ldr      x8, [x8, #0x18]
L0044  cbz      x8, L0107
L0045  ldr      w9, [x8, #0x18]
L0046  cmp      w9, #3
L0047  b.ls     L0108
L0048  ldr      x20, [x8, #0x38]
L0049  mov      w0, #0x2710
L0050  mov      x1, xzr
L0051  bl       FP::op_Implicit
L0052  mov      x1, x0
L0053  mov      x0, x20
L0054  mov      x2, xzr
L0055  bl       FP::op_Division
L0056  ldr      x8, [x19, #0x18]
L0057  str      x0, [x19, #0x50]
L0058  cbz      x8, L0107
L0059  ldr      x8, [x8, #0x18]
L0060  cbz      x8, L0107
L0061  ldr      w9, [x8, #0x18]
L0062  cmp      w9, #4
L0063  b.ls     L0108
L0064  add      x0, x8, #0x40
L0065  mov      x1, xzr
L0066  bl       FP::AsInt
L0067  ldr      x8, [x19, #0x18]
L0068  str      w0, [x19, #0x60]
L0069  cbz      x8, L0107
L0070  ldr      x9, [x8, #0x18]
L0071  cbz      x9, L0107
L0072  ldr      w10, [x9, #0x18]
L0073  cmp      w10, #5
L0074  b.ls     L0108
L0075  ldr      x9, [x9, #0x48]
L0076  str      x9, [x19, #0x68]
L0077  ldr      x9, [x8, #0x18]
L0078  cbz      x9, L0107
L0079  ldr      w10, [x9, #0x18]
L0080  cmp      w10, #6
L0081  b.ls     L0108
L0082  ldr      x9, [x9, #0x50]
L0083  str      x9, [x19, #0x58]
L0084  ldr      x8, [x8, #0x18]
L0085  cbz      x8, L0107
L0086  ldr      w9, [x8, #0x18]
L0087  cmp      w9, #7
L0088  b.ls     L0108
L0089  add      x0, x8, #0x58
L0090  mov      x1, xzr
L0091  bl       FP::AsInt
L0092  ldr      x8, [x19, #0x18]
L0093  str      w0, [x19, #0x7c]
L0094  cbz      x8, L0107
L0095  ldr      x8, [x8, #0x18]
L0096  cbz      x8, L0107
L0097  ldr      w9, [x8, #0x18]
L0098  cmp      w9, #8
L0099  b.ls     L0108
L0100  add      x0, x8, #0x60
L0101  mov      x1, xzr
L0102  bl       FP::AsInt
L0103  str      w0, [x19, #0x78]
L0104  ldp      x19, x30, [sp, #0x10]
L0105  ldr      x20, [sp], #0x20
L0106  ret
L0107  bl       ext_00011
L0108  bl       ext_00012

; 98977  ReflectDamageBuff::ProcessBeDamage(caster, damageInfo)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xd88]
L0007  mov      x21, x2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xde0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa50]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x22, #0xd88]
L0022  mov      x0, x20
L0023  mov      x1, xzr
L0024  mov      x2, xzr
L0025  bl       ActorEntity::op_Equality
L0026  cbz      x21, L0140
L0027  tbnz     w0, #0, L0140
L0028  ldr      w8, [x19, #0x40]
L0029  adrp     x26, ext_00001
L0030  ldr      x26, [x26, #0xa50]
L0031  cmp      w8, #4
L0032  b.eq     L0040
L0033  cmp      w8, #3
L0034  b.eq     L0063
L0035  cmp      w8, #2
L0036  b.ne     L0065
L0037  ldrb     w8, [x21, #0x20]
L0038  cbnz     w8, L0065
L0039  b        L0140
L0040  ldr      x8, [x19, #0x20]
L0041  cbz      x8, L0245
L0042  ldr      x0, [x8, #0x188]
L0043  cbz      x0, L0245
L0044  mov      x1, xzr
L0045  bl       ActorData::get_SingleHpRealMaxHp
L0046  mov      x22, x0
L0047  ldr      x0, [x26]
L0048  ldr      x23, [x19, #0x50]
L0049  mov      x24, x1
L0050  ldr      w8, [x0, #0xe0]
L0051  cbnz     w8, L0053
L0052  bl       ext_00016
L0053  mov      x0, x22
L0054  mov      x1, x24
L0055  mov      x2, x23
L0056  mov      x3, xzr
L0057  bl       Int128::op_Multiply
L0058  ldp      x2, x3, [x21, #0x10]
L0059  mov      x4, xzr
L0060  bl       Int128::op_GreaterThan
L0061  tbz      w0, #0, L0065
L0062  b        L0140
L0063  ldrb     w8, [x21, #0x21]
L0064  cbz      w8, L0140
L0065  mov      x0, x19
L0066  mov      x1, xzr
L0067  bl       BuffBaseFunc::get_Context
L0068  cbz      x0, L0245
L0069  ldr      x0, [x0, #0x60]
L0070  cbz      x0, L0245
L0071  ldr      x1, [x19, #0x38]
L0072  mov      x2, xzr
L0073  bl       SkillDamageHelper::TestRate
L0074  tbz      w0, #0, L0140
L0075  mov      x0, x19
L0076  mov      x1, xzr
L0077  bl       BuffBaseFunc::get_Context
L0078  cbz      x0, L0245
L0079  adrp     x8, ext_00001
L0080  ldr      x8, [x8, #0x698]
L0081  ldr      x22, [x0, #0x20]
L0082  ldr      x23, [x19, #0x70]
L0083  ldr      x24, [x19, #0x58]
L0084  ldr      x8, [x8]
L0085  ldr      w9, [x8, #0xe0]
L0086  cbnz     w9, L0089
L0087  mov      x0, x8
L0088  bl       ext_00016
L0089  mov      x0, x23
L0090  mov      x1, x24
L0091  mov      x2, xzr
L0092  bl       FP::op_Addition
L0093  mov      x1, x0
L0094  mov      x0, x22
L0095  mov      x2, xzr
L0096  bl       FP::op_GreaterThan
L0097  tbz      w0, #0, L0140
L0098  mov      x0, x19
L0099  mov      x1, xzr
L0100  bl       BuffBaseFunc::get_Context
L0101  cbz      x0, L0245
L0102  ldr      x8, [x0, #0x20]
L0103  ldr      x22, [x19, #0x48]
L0104  str      x8, [x19, #0x70]
L0105  ldr      x0, [x26]
L0106  ldp      x23, x21, [x21, #0x10]
L0107  ldr      w8, [x0, #0xe0]
L0108  cbnz     w8, L0110
L0109  bl       ext_00016
L0110  mov      x0, x23
L0111  mov      x1, x21
L0112  mov      x2, x22
L0113  mov      x3, xzr
L0114  bl       Int128::op_Multiply
L0115  ldr      x8, [x19, #0x20]
L0116  cbz      x8, L0245
L0117  ldr      x8, [x8, #0x188]
L0118  cbz      x8, L0245
L0119  mov      x21, x0
L0120  ldr      x0, [x8, #0x28]
L0121  cbz      x0, L0245
L0122  mov      x22, x1
L0123  ldr      w1, [x19, #0x60]
L0124  sub      w8, w1, #1
L0125  cmp      w8, #3
L0126  b.hs     L0146
L0127  mov      x2, xzr
L0128  bl       ActorAttrData::GetBaseAttr
L0129  mov      x23, x0
L0130  ldr      x0, [x26]
L0131  ldr      x24, [x19, #0x68]
L0132  mov      x25, x1
L0133  ldr      w8, [x0, #0xe0]
L0134  cbnz     w8, L0136
L0135  bl       ext_00016
L0136  mov      x0, x23
L0137  mov      x1, x25
L0138  mov      x2, x24
L0139  b        L0158
L0140  ldp      x19, x30, [sp, #0x40]
L0141  ldp      x21, x20, [sp, #0x30]
L0142  ldp      x23, x22, [sp, #0x20]
L0143  ldp      x25, x24, [sp, #0x10]
L0144  ldr      x26, [sp], #0x50
L0145  ret
L0146  mov      x2, xzr
L0147  bl       ActorAttrData::GetAttr
L0148  ldr      x8, [x26]
L0149  mov      x23, x0
L0150  ldr      w9, [x8, #0xe0]
L0151  cbnz     w9, L0154
L0152  mov      x0, x8
L0153  bl       ext_00016
L0154  mov      x0, x23
L0155  mov      x1, xzr
L0156  bl       Int128::op_Explicit
L0157  ldr      x2, [x19, #0x68]
L0158  mov      x3, xzr
L0159  bl       Int128::op_Multiply
L0160  mov      x24, x0
L0161  mov      x25, x1
L0162  mov      x0, x19
L0163  mov      x1, xzr
L0164  bl       BuffBaseFunc::get_Context
L0165  cbz      x0, L0245
L0166  ldr      x8, [x0, #0x60]
L0167  cbz      x8, L0245
L0168  ldr      x23, [x8, #0x18]
L0169  cbz      x23, L0245
L0170  mov      x0, x23
L0171  mov      x1, xzr
L0172  bl       DamageInfo::ResetAll
L0173  ldr      x0, [x26]
L0174  ldr      w8, [x0, #0xe0]
L0175  cbnz     w8, L0177
L0176  bl       ext_00016
L0177  mov      x0, x21
L0178  mov      x1, x22
L0179  mov      x2, x24
L0180  mov      x3, x25
L0181  mov      x4, xzr
L0182  bl       Int128::op_LessThan
L0183  adrp     x8, ext_00160
L0184  ldr      d0, [x8, #0x810]
L0185  tst      w0, #1
L0186  csel     x9, x21, x24, ne
L0187  csel     x8, x22, x25, ne
L0188  stp      x9, x8, [x23, #0x10]
L0189  stur     d0, [x23, #0x8c]
L0190  ldr      x8, [x19, #0x10]
L0191  cbz      x8, L0193
L0192  ldr      w8, [x8, #0x14]
L0193  str      w8, [x23, #0xa4]
L0194  cbz      x20, L0245
L0195  ldr      x21, [x20, #0x200]
L0196  ldr      x22, [x19, #0x20]
L0197  mov      x0, x19
L0198  mov      x1, xzr
L0199  bl       BuffBaseFunc::get_Context
L0200  cbz      x0, L0245
L0201  ldr      x8, [x0, #0x60]
L0202  cbz      x8, L0245
L0203  ldr      x24, [x8, #0x20]
L0204  mov      x0, x19
L0205  mov      x1, xzr
L0206  bl       BuffBaseFunc::get_Context
L0207  cbz      x0, L0245
L0208  ldr      x8, [x0, #0x60]
L0209  cbz      x8, L0245
L0210  cbz      x21, L0245
L0211  adrp     x9, ext_00001
L0212  ldr      x9, [x9, #0xde0]
L0213  ldr      x5, [x8, #0x28]
L0214  mov      w1, #0x12
L0215  mov      x0, x21
L0216  ldr      x6, [x9]
L0217  mov      x2, x22
L0218  mov      x3, x23
L0219  mov      x4, x24
L0220  bl       ext_00100
L0221  ldr      x0, [x20, #0xa0]
L0222  cbz      x0, L0245
L0223  ldr      x2, [x19, #0x20]
L0224  ldr      w1, [x19, #0x7c]
L0225  mov      w3, wzr
L0226  mov      w4, wzr
L0227  mov      w5, wzr
L0228  mov      w6, wzr
L0229  bl       BuffManger::AddBuff
L0230  ldr      x2, [x19, #0x20]
L0231  cbz      x2, L0245
L0232  ldr      x0, [x2, #0xa0]
L0233  cbz      x0, L0245
L0234  ldr      w1, [x19, #0x78]
L0235  ldp      x19, x30, [sp, #0x40]
L0236  ldp      x21, x20, [sp, #0x30]
L0237  ldp      x23, x22, [sp, #0x20]
L0238  ldp      x25, x24, [sp, #0x10]
L0239  mov      w3, wzr
L0240  mov      w4, wzr
L0241  mov      w5, wzr
L0242  mov      w6, wzr
L0243  ldr      x26, [sp], #0x50
L0244  b        BuffManger::AddBuff
L0245  bl       ext_00011

; 98978  ReflectDamageBuff::IsBaseAttr(type)
L0000  cmp      w1, #1
L0001  b.ne     L0004
L0002  mov      w0, #1
L0003  ret
L0004  orr      w8, w1, #1
L0005  cmp      w8, #3
L0006  cset     w0, eq
L0007  ret

; 98979  ReflectDamageBuff::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xd89]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xd89]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  ldr      x8, [x8, #0x30]
L0022  str      x8, [x19, #0x70]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        BuffBaseFunc::.ctor
