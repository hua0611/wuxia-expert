; 98509  BuffDot::get_Context()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x40]
L0003  mov      x1, xzr
L0004  mov      x2, xzr
L0005  bl       ActorEntity::op_Inequality
L0006  mov      w8, w0
L0007  mov      x0, xzr
L0008  tbz      w8, #0, L0012
L0009  ldr      x8, [x19, #0x40]
L0010  cbz      x8, L0014
L0011  ldr      x0, [x8, #0x10]
L0012  ldp      x19, x30, [sp], #0x10
L0013  ret
L0014  bl       ext_00011

; 98510  BuffDot::get_DamageInfo()
L0000  ldr      x0, [x0, #0x48]
L0001  ret

; 98511  BuffDot::get_ImpactData()
L0000  ldr      x0, [x0, #0x50]
L0001  ret

; 98512  BuffDot::get_Source()
L0000  ldr      x0, [x0, #0x58]
L0001  ret

; 98513  BuffDot::get_TickTime()
L0000  ldr      x0, [x0, #0x70]
L0001  ret

; 98514  BuffDot::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0xc63]
L0006  ldr      x20, [x20, #0xa50]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0x950]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa50]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x7b0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0x988]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xc63]
L0023  ldr      x0, [x20]
L0024  adrp     x20, ext_00184
L0025  adrp     x22, ext_00001
L0026  adrp     x21, ext_00184
L0027  ldr      w8, [x0, #0xe0]
L0028  ldr      x20, [x20, #0x950]
L0029  ldr      x22, [x22, #0x7b0]
L0030  ldr      x21, [x21, #0x988]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  mov      w0, wzr
L0034  mov      x1, xzr
L0035  bl       Int128::op_Implicit
L0036  mov      w8, #1
L0037  stp      x0, x1, [x19, #0x10]
L0038  strb     w8, [x19, #0x20]
L0039  ldr      x0, [x20]
L0040  bl       ext_00004
L0041  mov      x1, xzr
L0042  mov      x20, x0
L0043  bl       DamageInfo::.ctor
L0044  str      x20, [x19, #0x48]
L0045  ldr      x0, [x22]
L0046  bl       ext_00004
L0047  mov      x1, xzr
L0048  mov      x20, x0
L0049  bl       SkillImpactData::.ctor
L0050  str      x20, [x19, #0x50]
L0051  ldr      x0, [x21]
L0052  bl       ext_00004
L0053  mov      x1, xzr
L0054  mov      x20, x0
L0055  bl       SkillImpactSource::.ctor
L0056  mov      x0, x19
L0057  mov      x1, xzr
L0058  str      x20, [x19, #0x58]
L0059  bl       ext_00015
L0060  ldr      x8, [x19, #0x48]
L0061  cbz      x8, L0068
L0062  mov      w9, #4
L0063  str      w9, [x8, #0x8c]
L0064  ldp      x19, x30, [sp, #0x20]
L0065  ldp      x21, x20, [sp, #0x10]
L0066  ldr      x22, [sp], #0x30
L0067  ret
L0068  bl       ext_00011

; 98515  BuffDot::Replace(caster, fromSkillId)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x58]
L0002  str      x1, [x0, #0x38]
L0003  cbz      x8, L0007
L0004  str      w2, [x8, #0x10]
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  bl       ext_00011

; 98516  BuffDot::Init(target, caster, buffId, fromSkillId, attrConfig, buffState)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x26, ext_00000
L0006  ldrb     w8, [x26, #0xc64]
L0007  mov      w21, w6
L0008  mov      x20, x5
L0009  mov      w22, w4
L0010  mov      w23, w3
L0011  mov      x24, x2
L0012  mov      x25, x1
L0013  mov      x19, x0
L0014  tbnz     w8, #0, L0026
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0xb28]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0x990]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00184
L0022  ldr      x0, [x0, #0x998]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x26, #0xc64]
L0026  ldr      x8, [x19, #0x58]
L0027  stp      x24, x25, [x19, #0x38]
L0028  str      w23, [x19, #0x78]
L0029  cbz      x8, L0100
L0030  stp      w22, w23, [x8, #0x10]
L0031  str      w21, [x19, #0x28]
L0032  cbz      x20, L0100
L0033  ldp      x21, x22, [x20, #0x28]
L0034  str      wzr, [x19, #0x68]
L0035  ldr      x8, [x20, #0x18]
L0036  mov      x0, x19
L0037  mov      x1, x21
L0038  str      x8, [x19, #0x60]
L0039  bl       BuffDot::ResetDamage
L0040  mov      x0, x19
L0041  mov      x1, x21
L0042  bl       BuffDot::UpdateDotVal
L0043  cbz      x22, L0100
L0044  ldrb     w8, [x22, #0x18]
L0045  cmp      w8, #0
L0046  cset     w8, ne
L0047  strb     w8, [x19, #0x7c]
L0048  ldr      x8, [x22, #0x10]
L0049  str      x8, [x19, #0x70]
L0050  tbz      w0, #0, L0094
L0051  mov      x0, x19
L0052  bl       BuffDot::get_Context
L0053  cbz      x0, L0094
L0054  mov      x0, x19
L0055  mov      x1, x20
L0056  bl       BuffDot::ReverseTickTime
L0057  mov      x0, x19
L0058  bl       BuffDot::get_Context
L0059  cbz      x0, L0100
L0060  adrp     x8, ext_00023
L0061  ldr      x8, [x8, #0xb28]
L0062  ldr      x21, [x0, #0x58]
L0063  adrp     x22, ext_00184
L0064  ldr      x20, [x19, #0x70]
L0065  ldr      x0, [x8]
L0066  ldr      x22, [x22, #0x990]
L0067  bl       ext_00004
L0068  ldr      x2, [x22]
L0069  mov      x1, x19
L0070  mov      x3, xzr
L0071  mov      x22, x0
L0072  bl       ext_00024
L0073  cbz      x21, L0100
L0074  adrp     x8, ext_00184
L0075  ldr      x8, [x8, #0x998]
L0076  add      x1, x19, #0x30
L0077  mov      x0, x21
L0078  mov      x3, x20
L0079  ldr      x2, [x8]
L0080  mov      x4, x22
L0081  mov      x5, xzr
L0082  bl       FTimerMgr::CreateLoopTimer
L0083  ldrb     w8, [x19, #0x7c]
L0084  cbz      w8, L0094
L0085  mov      x0, x19
L0086  ldp      x19, x30, [sp, #0x40]
L0087  ldp      x21, x20, [sp, #0x30]
L0088  ldp      x23, x22, [sp, #0x20]
L0089  ldp      x25, x24, [sp, #0x10]
L0090  mov      w1, #1
L0091  mov      w2, wzr
L0092  ldr      x26, [sp], #0x50
L0093  b        BuffDot::Dot
L0094  ldp      x19, x30, [sp, #0x40]
L0095  ldp      x21, x20, [sp, #0x30]
L0096  ldp      x23, x22, [sp, #0x20]
L0097  ldp      x25, x24, [sp, #0x10]
L0098  ldr      x26, [sp], #0x50
L0099  ret
L0100  bl       ext_00011

; 98517  BuffDot::TriggerDot()
L0000  mov      w1, #1
L0001  mov      w2, wzr
L0002  b        BuffDot::Dot

; 98518  BuffDot::UpdateDamage(damageConfig)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0021
L0003  ldr      w8, [x1, #0x10]
L0004  mov      x19, x1
L0005  cbz      w8, L0018
L0006  ldr      w9, [x0, #0x24]
L0007  mov      x20, x0
L0008  cmp      w8, w9
L0009  b.eq     L0013
L0010  mov      x0, x20
L0011  mov      x1, x19
L0012  bl       BuffDot::ResetDamage
L0013  mov      x1, x19
L0014  ldp      x19, x30, [sp, #0x10]
L0015  mov      x0, x20
L0016  ldr      x20, [sp], #0x20
L0017  b        BuffDot::UpdateDotVal
L0018  ldp      x19, x30, [sp, #0x10]
L0019  ldr      x20, [sp], #0x20
L0020  ret
L0021  bl       ext_00011

; 98519  BuffDot::UpdateDotVal(damageConfig)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0xc65]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x140]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xa50]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0xc65]
L0021  cbz      x20, L0742
L0022  ldr      x8, [x19, #0x58]
L0023  cbz      x8, L0742
L0024  ldr      x9, [x19, #0x48]
L0025  cbz      x9, L0742
L0026  ldr      w10, [x20, #0x10]
L0027  ldr      w11, [x8, #0x14]
L0028  ldr      x21, [x19, #0x38]
L0029  sub      w8, w10, #2
L0030  cmp      w8, #0xc
L0031  str      w11, [x9, #0xa4]
L0032  b.hi     L0594
L0033  adrp     x9, ext_00114
L0034  adrp     x25, ext_00001
L0035  adrp     x24, ext_00001
L0036  add      x9, x9, #0xb44
L0037  adrp     x26, ext_00137
L0038  ldr      x25, [x25, #0xa50]
L0039  ldr      x24, [x24, #0x698]
L0040  adr      x10, L0045
L0041  ldrh     w11, [x9, x8, lsl #1]
L0042  add      x10, x10, x11, lsl #2
L0043  ldr      x26, [x26, #0x140]
L0044  br       x10
L0045  cbz      x21, L0742
L0046  ldr      x8, [x21, #0x188]
L0047  cbz      x8, L0742
L0048  ldr      x9, [x19, #0x40]
L0049  cbz      x9, L0742
L0050  ldr      x9, [x9, #0x188]
L0051  cbz      x9, L0742
L0052  ldr      x8, [x8, #0x28]
L0053  cbz      x8, L0742
L0054  ldr      x0, [x25]
L0055  ldr      x21, [x20, #0x18]
L0056  ldp      x23, x22, [x8, #0x10]
L0057  ldr      w9, [x0, #0xe0]
L0058  cbnz     w9, L0060
L0059  bl       ext_00016
L0060  mov      x0, x23
L0061  mov      x1, x22
L0062  mov      x2, x21
L0063  mov      x3, xzr
L0064  bl       Int128::op_Multiply
L0065  mov      x21, x0
L0066  ldr      x0, [x24]
L0067  ldr      x23, [x20, #0x20]
L0068  mov      x22, x1
L0069  ldr      w8, [x0, #0xe0]
L0070  cbnz     w8, L0072
L0071  bl       ext_00016
L0072  mov      w0, wzr
L0073  mov      x1, xzr
L0074  bl       FP::op_Implicit
L0075  mov      x1, x0
L0076  mov      x0, x23
L0077  mov      x2, xzr
L0078  bl       FP::op_Inequality
L0079  tbz      w0, #0, L0105
L0080  ldr      x0, [x24]
L0081  add      x20, x20, #0x20
L0082  ldr      w8, [x0, #0xe0]
L0083  cbnz     w8, L0085
L0084  bl       ext_00016
L0085  mov      x0, x20
L0086  mov      x1, xzr
L0087  bl       FP::AsLong
L0088  ldr      x8, [x25]
L0089  mov      x20, x0
L0090  ldr      w9, [x8, #0xe0]
L0091  cbnz     w9, L0094
L0092  mov      x0, x8
L0093  bl       ext_00016
L0094  mov      x0, x20
L0095  mov      x1, xzr
L0096  bl       Int128::op_Implicit
L0097  mov      x2, x0
L0098  mov      x3, x1
L0099  mov      x0, x21
L0100  mov      x1, x22
L0101  mov      x4, xzr
L0102  bl       Int128::op_Addition
L0103  mov      x21, x0
L0104  mov      x22, x1
L0105  ldr      x0, [x25]
L0106  ldr      w8, [x0, #0xe0]
L0107  cbnz     w8, L0109
L0108  bl       ext_00016
L0109  mov      w0, #1
L0110  mov      x1, xzr
L0111  mov      w20, #1
L0112  bl       Int128::op_Implicit
L0113  mov      x2, x21
L0114  mov      x3, x22
L0115  mov      x4, xzr
L0116  bl       Int128::Max
L0117  ldr      x8, [x19, #0x50]
L0118  stp      x0, x1, [x19, #0x10]
L0119  strb     w20, [x19, #0x20]
L0120  cbnz     x8, L0720
L0121  b        L0742
L0122  ldr      x0, [x19, #0x40]
L0123  mov      x1, xzr
L0124  mov      x2, xzr
L0125  bl       ActorEntity::op_Inequality
L0126  tbz      w0, #0, L0594
L0127  mov      x0, x21
L0128  mov      x1, xzr
L0129  mov      x2, xzr
L0130  bl       ActorEntity::op_Inequality
L0131  tbz      w0, #0, L0594
L0132  ldr      x8, [x19, #0x40]
L0133  cbz      x8, L0742
L0134  ldr      x0, [x8, #0x188]
L0135  cbz      x0, L0742
L0136  bl       ActorData::get_RealHp
L0137  mov      x22, x0
L0138  ldr      x0, [x19, #0x40]
L0139  cbz      x0, L0742
L0140  mov      x23, x1
L0141  mov      x1, xzr
L0142  bl       ActorEntity::get_IsMonster
L0143  tbz      w0, #0, L0541
L0144  ldr      x0, [x26]
L0145  bl       ext_00030
L0146  ldr      x8, [x19, #0x40]
L0147  cbz      x8, L0742
L0148  ldr      x9, [x8]
L0149  mov      x24, x0
L0150  mov      x0, x8
L0151  ldp      x10, x1, [x9, #0x1a8]
L0152  blr      x10
L0153  cbz      x24, L0742
L0154  mov      w1, w0
L0155  mov      x0, x24
L0156  mov      x2, xzr
L0157  bl       MonsterConfigMgr::GetMonsterCfg
L0158  cbz      x0, L0541
L0159  ldr      x8, [x19, #0x40]
L0160  cbz      x8, L0742
L0161  ldr      x9, [x8, #0x188]
L0162  cbz      x9, L0742
L0163  ldr      x8, [x25]
L0164  ldr      x24, [x0, #0x70]
L0165  ldr      w26, [x9, #0xa0]
L0166  ldr      w10, [x8, #0xe0]
L0167  cbnz     w10, L0170
L0168  mov      x0, x8
L0169  bl       ext_00016
L0170  sub      w8, w26, #1
L0171  sxtw     x8, w8
L0172  mul      x0, x24, x8
L0173  mov      x1, xzr
L0174  bl       Int128::op_Implicit
L0175  mov      x2, x0
L0176  mov      x3, x1
L0177  mov      x0, x22
L0178  mov      x1, x23
L0179  mov      x4, xzr
L0180  bl       Int128::op_Addition
L0181  b        L0539
L0182  ldr      x8, [x19, #0x40]
L0183  cbz      x8, L0742
L0184  ldr      x8, [x8, #0x188]
L0185  cbz      x8, L0742
L0186  ldr      x8, [x8, #0x28]
L0187  cbz      x8, L0742
L0188  ldr      x0, [x25]
L0189  ldp      x23, x21, [x8, #0x20]
L0190  ldr      x22, [x20, #0x18]
L0191  ldr      w8, [x0, #0xe0]
L0192  cbnz     w8, L0194
L0193  bl       ext_00016
L0194  mov      x0, x23
L0195  mov      x1, x21
L0196  b        L0278
L0197  mov      x0, x21
L0198  mov      x1, xzr
L0199  mov      x2, xzr
L0200  bl       ActorEntity::op_Inequality
L0201  tbz      w0, #0, L0682
L0202  cbz      x21, L0742
L0203  ldr      x8, [x21, #0x188]
L0204  cbz      x8, L0742
L0205  ldr      x8, [x8, #0x28]
L0206  cbz      x8, L0742
L0207  ldr      x0, [x25]
L0208  ldp      x23, x21, [x8, #0x10]
L0209  b        L0218
L0210  ldr      x8, [x19, #0x40]
L0211  cbz      x8, L0742
L0212  ldr      x8, [x8, #0x188]
L0213  cbz      x8, L0742
L0214  ldr      x8, [x8, #0x28]
L0215  cbz      x8, L0742
L0216  ldr      x0, [x25]
L0217  ldp      x23, x21, [x8, #0x20]
L0218  ldr      w8, [x0, #0xe0]
L0219  ldr      x22, [x20, #0x18]
L0220  cbnz     w8, L0222
L0221  bl       ext_00016
L0222  mov      x0, x23
L0223  mov      x1, x21
L0224  mov      x2, x22
L0225  mov      x3, xzr
L0226  bl       Int128::op_Multiply
L0227  mov      x21, x0
L0228  ldr      x0, [x24]
L0229  mov      x22, x1
L0230  add      x20, x20, #0x20
L0231  ldr      w8, [x0, #0xe0]
L0232  cbnz     w8, L0234
L0233  bl       ext_00016
L0234  mov      x0, x20
L0235  mov      x1, xzr
L0236  bl       FP::AsLong
L0237  mov      x1, xzr
L0238  bl       Int128::op_Implicit
L0239  mov      x2, x0
L0240  mov      x3, x1
L0241  mov      x0, x21
L0242  mov      x1, x22
L0243  mov      x4, xzr
L0244  bl       Int128::op_Addition
L0245  b        L0729
L0246  ldr      x8, [x19, #0x40]
L0247  cbz      x8, L0742
L0248  ldr      x0, [x8, #0x188]
L0249  cbnz     x0, L0268
L0250  b        L0742
L0251  cbz      x21, L0742
L0252  ldr      x8, [x21, #0x188]
L0253  cbz      x8, L0742
L0254  ldr      x8, [x8, #0x28]
L0255  cbz      x8, L0742
L0256  ldr      x0, [x25]
L0257  ldr      x21, [x20, #0x18]
L0258  ldp      x23, x22, [x8, #0x10]
L0259  b        L0308
L0260  mov      x0, x21
L0261  mov      x1, xzr
L0262  mov      x2, xzr
L0263  bl       ActorEntity::op_Inequality
L0264  tbz      w0, #0, L0698
L0265  cbz      x21, L0742
L0266  ldr      x0, [x21, #0x188]
L0267  cbz      x0, L0742
L0268  bl       ActorData::get_RealHp
L0269  mov      x21, x0
L0270  ldr      x0, [x25]
L0271  ldr      x22, [x20, #0x18]
L0272  mov      x23, x1
L0273  ldr      w8, [x0, #0xe0]
L0274  cbnz     w8, L0276
L0275  bl       ext_00016
L0276  mov      x0, x21
L0277  mov      x1, x23
L0278  mov      x2, x22
L0279  mov      x3, xzr
L0280  bl       Int128::op_Multiply
L0281  mov      x21, x0
L0282  ldr      x0, [x24]
L0283  mov      x22, x1
L0284  add      x20, x20, #0x20
L0285  ldr      w8, [x0, #0xe0]
L0286  cbnz     w8, L0288
L0287  bl       ext_00016
L0288  mov      x0, x20
L0289  mov      x1, xzr
L0290  bl       FP::AsLong
L0291  mov      x1, xzr
L0292  bl       Int128::op_Implicit
L0293  mov      x2, x0
L0294  mov      x3, x1
L0295  mov      x0, x21
L0296  mov      x1, x22
L0297  mov      x4, xzr
L0298  bl       Int128::op_Addition
L0299  b        L0715
L0300  cbz      x21, L0742
L0301  ldr      x8, [x21, #0x188]
L0302  cbz      x8, L0742
L0303  ldr      x8, [x8, #0x28]
L0304  cbz      x8, L0742
L0305  ldr      x0, [x25]
L0306  ldr      x21, [x20, #0x18]
L0307  ldp      x23, x22, [x8, #0x20]
L0308  ldr      w9, [x0, #0xe0]
L0309  cbnz     w9, L0311
L0310  bl       ext_00016
L0311  mov      x0, x23
L0312  mov      x1, x22
L0313  mov      x2, x21
L0314  mov      x3, xzr
L0315  bl       Int128::op_Multiply
L0316  mov      x21, x0
L0317  ldr      x0, [x24]
L0318  ldr      x23, [x20, #0x20]
L0319  mov      x22, x1
L0320  ldr      w8, [x0, #0xe0]
L0321  cbnz     w8, L0323
L0322  bl       ext_00016
L0323  mov      w0, wzr
L0324  mov      x1, xzr
L0325  bl       FP::op_Implicit
L0326  mov      x1, x0
L0327  mov      x0, x23
L0328  mov      x2, xzr
L0329  bl       FP::op_Inequality
L0330  tbz      w0, #0, L0356
L0331  ldr      x0, [x24]
L0332  add      x20, x20, #0x20
L0333  ldr      w8, [x0, #0xe0]
L0334  cbnz     w8, L0336
L0335  bl       ext_00016
L0336  mov      x0, x20
L0337  mov      x1, xzr
L0338  bl       FP::AsLong
L0339  ldr      x8, [x25]
L0340  mov      x20, x0
L0341  ldr      w9, [x8, #0xe0]
L0342  cbnz     w9, L0345
L0343  mov      x0, x8
L0344  bl       ext_00016
L0345  mov      x0, x20
L0346  mov      x1, xzr
L0347  bl       Int128::op_Implicit
L0348  mov      x2, x0
L0349  mov      x3, x1
L0350  mov      x0, x21
L0351  mov      x1, x22
L0352  mov      x4, xzr
L0353  bl       Int128::op_Addition
L0354  mov      x21, x0
L0355  mov      x22, x1
L0356  ldr      x0, [x25]
L0357  ldr      w8, [x0, #0xe0]
L0358  cbnz     w8, L0360
L0359  bl       ext_00016
L0360  mov      w0, #1
L0361  mov      x1, xzr
L0362  bl       Int128::op_Implicit
L0363  mov      x2, x21
L0364  mov      x3, x22
L0365  mov      x4, xzr
L0366  bl       Int128::Max
L0367  ldr      x8, [x19, #0x50]
L0368  stp      x0, x1, [x19, #0x10]
L0369  strb     wzr, [x19, #0x20]
L0370  cbz      x8, L0742
L0371  mov      w9, #9
L0372  b        L0734
L0373  ldr      x0, [x24]
L0374  ldr      w8, [x0, #0xe0]
L0375  cbnz     w8, L0378
L0376  bl       ext_00016
L0377  ldr      x0, [x24]
L0378  ldr      x8, [x0, #0xb8]
L0379  ldr      x0, [x19, #0x40]
L0380  mov      x1, xzr
L0381  mov      x2, xzr
L0382  ldr      x22, [x8, #0x30]
L0383  bl       ActorEntity::op_Inequality
L0384  tbz      w0, #0, L0409
L0385  ldr      x8, [x19, #0x40]
L0386  cbz      x8, L0742
L0387  ldr      x0, [x24]
L0388  ldr      x22, [x8, #0xa0]
L0389  add      x23, x20, #0x28
L0390  ldr      w9, [x0, #0xe0]
L0391  cbnz     w9, L0393
L0392  bl       ext_00016
L0393  mov      x0, x23
L0394  mov      x1, xzr
L0395  bl       FP::AsInt
L0396  cbz      x22, L0742
L0397  mov      w1, w0
L0398  mov      x0, x22
L0399  mov      x2, xzr
L0400  bl       BuffManger::GetBuffStackCount
L0401  ldr      x22, [x20, #0x20]
L0402  mov      x1, xzr
L0403  bl       FP::op_Implicit
L0404  mov      x1, x0
L0405  mov      x0, x22
L0406  mov      x2, xzr
L0407  bl       FP::op_Multiply
L0408  mov      x22, x0
L0409  cbz      x21, L0742
L0410  ldr      x8, [x21, #0x188]
L0411  cbz      x8, L0742
L0412  ldr      x8, [x8, #0x28]
L0413  cbz      x8, L0742
L0414  ldr      x0, [x24]
L0415  ldp      x23, x21, [x8, #0x10]
L0416  ldr      x20, [x20, #0x18]
L0417  ldr      w8, [x0, #0xe0]
L0418  cbnz     w8, L0420
L0419  bl       ext_00016
L0420  mov      x0, x20
L0421  mov      x1, x22
L0422  mov      x2, xzr
L0423  bl       FP::op_Addition
L0424  ldr      x8, [x25]
L0425  mov      x20, x0
L0426  ldr      w9, [x8, #0xe0]
L0427  cbnz     w9, L0430
L0428  mov      x0, x8
L0429  bl       ext_00016
L0430  mov      x0, x23
L0431  mov      x1, x21
L0432  mov      x2, x20
L0433  mov      x3, xzr
L0434  bl       Int128::op_Multiply
L0435  b        L0715
L0436  ldr      x0, [x19, #0x40]
L0437  mov      x1, xzr
L0438  mov      x2, xzr
L0439  bl       ActorEntity::op_Inequality
L0440  tbz      w0, #0, L0594
L0441  ldr      x8, [x19, #0x40]
L0442  cbz      x8, L0742
L0443  ldr      x8, [x8, #0x188]
L0444  cbz      x8, L0742
L0445  ldr      x0, [x25]
L0446  ldp      x23, x21, [x8, #0x88]
L0447  ldr      x22, [x20, #0x18]
L0448  ldr      w8, [x0, #0xe0]
L0449  cbnz     w8, L0451
L0450  bl       ext_00016
L0451  mov      x0, x23
L0452  mov      x1, x21
L0453  mov      x2, x22
L0454  mov      x3, xzr
L0455  bl       Int128::op_Multiply
L0456  mov      x21, x0
L0457  ldr      x0, [x24]
L0458  mov      x22, x1
L0459  add      x20, x20, #0x20
L0460  ldr      w8, [x0, #0xe0]
L0461  cbnz     w8, L0463
L0462  bl       ext_00016
L0463  mov      x0, x20
L0464  mov      x1, xzr
L0465  bl       FP::AsLong
L0466  mov      x1, xzr
L0467  bl       Int128::op_Implicit
L0468  mov      x2, x0
L0469  mov      x3, x1
L0470  mov      x0, x21
L0471  mov      x1, x22
L0472  mov      x4, xzr
L0473  bl       Int128::op_Addition
L0474  mov      x20, x0
L0475  mov      x21, x1
L0476  mov      w0, wzr
L0477  mov      x1, xzr
L0478  bl       Int128::op_Implicit
L0479  mov      x2, x0
L0480  mov      x3, x1
L0481  mov      x0, x20
L0482  mov      x1, x21
L0483  mov      x4, xzr
L0484  bl       Int128::op_GreaterThan
L0485  mov      w8, w0
L0486  mov      w0, wzr
L0487  tbz      w8, #0, L0736
L0488  ldr      x8, [x19, #0x50]
L0489  mov      w9, #1
L0490  stp      x20, x21, [x19, #0x10]
L0491  strb     w9, [x19, #0x20]
L0492  cbnz     x8, L0371
L0493  b        L0742
L0494  ldr      x0, [x19, #0x40]
L0495  mov      x1, xzr
L0496  mov      x2, xzr
L0497  bl       ActorEntity::op_Inequality
L0498  tbz      w0, #0, L0594
L0499  mov      x0, x21
L0500  mov      x1, xzr
L0501  mov      x2, xzr
L0502  bl       ActorEntity::op_Inequality
L0503  tbz      w0, #0, L0594
L0504  ldr      x0, [x19, #0x40]
L0505  cbz      x0, L0742
L0506  ldr      x8, [x0, #0x188]
L0507  cbz      x8, L0742
L0508  ldr      x8, [x8, #0x28]
L0509  cbz      x8, L0742
L0510  ldp      x22, x23, [x8, #0x20]
L0511  mov      x1, xzr
L0512  bl       ActorEntity::get_IsMonster
L0513  tbz      w0, #0, L0541
L0514  ldr      x0, [x26]
L0515  bl       ext_00030
L0516  ldr      x8, [x19, #0x40]
L0517  cbz      x8, L0742
L0518  ldr      x9, [x8]
L0519  mov      x24, x0
L0520  mov      x0, x8
L0521  ldp      x10, x1, [x9, #0x1a8]
L0522  blr      x10
L0523  cbz      x24, L0742
L0524  mov      w1, w0
L0525  mov      x0, x24
L0526  mov      x2, xzr
L0527  bl       MonsterConfigMgr::GetMonsterCfg
L0528  cbz      x0, L0541
L0529  ldr      x8, [x25]
L0530  ldr      x22, [x0, #0x70]
L0531  ldrsw    x23, [x0, #0x78]
L0532  ldr      w9, [x8, #0xe0]
L0533  cbnz     w9, L0536
L0534  mov      x0, x8
L0535  bl       ext_00016
L0536  mul      x0, x22, x23
L0537  mov      x1, xzr
L0538  bl       Int128::op_Implicit
L0539  mov      x22, x0
L0540  mov      x23, x1
L0541  ldr      x0, [x25]
L0542  ldr      x24, [x20, #0x18]
L0543  ldr      w8, [x0, #0xe0]
L0544  cbnz     w8, L0546
L0545  bl       ext_00016
L0546  mov      x0, x22
L0547  mov      x1, x23
L0548  mov      x2, x24
L0549  mov      x3, xzr
L0550  bl       Int128::op_Multiply
L0551  mov      x23, x0
L0552  mov      x22, x1
L0553  mov      w0, wzr
L0554  mov      x1, xzr
L0555  bl       Int128::op_Implicit
L0556  mov      x2, x0
L0557  mov      x3, x1
L0558  mov      x0, x23
L0559  mov      x1, x22
L0560  mov      x4, xzr
L0561  bl       Int128::op_LessThanOrEqual
L0562  cbz      x21, L0742
L0563  ldr      x8, [x21, #0x188]
L0564  cbz      x8, L0742
L0565  ldr      x8, [x8, #0x28]
L0566  cbz      x8, L0742
L0567  mov      w24, w0
L0568  ldr      x0, [x25]
L0569  ldp      x25, x21, [x8, #0x10]
L0570  ldr      x20, [x20, #0x20]
L0571  ldr      w8, [x0, #0xe0]
L0572  cbnz     w8, L0574
L0573  bl       ext_00016
L0574  mov      x0, x25
L0575  mov      x1, x21
L0576  mov      x2, x20
L0577  mov      x3, xzr
L0578  bl       Int128::op_Multiply
L0579  mov      x20, x0
L0580  mov      x21, x1
L0581  tbnz     w24, #0, L0591
L0582  mov      x0, x23
L0583  mov      x1, x22
L0584  mov      x2, x20
L0585  mov      x3, x21
L0586  mov      x4, xzr
L0587  bl       Int128::op_GreaterThan
L0588  tst      w0, #1
L0589  csel     x20, x20, x23, ne
L0590  csel     x21, x21, x22, ne
L0591  ldr      x8, [x19, #0x50]
L0592  stp      x20, x21, [x19, #0x10]
L0593  b        L0717
L0594  mov      w0, wzr
L0595  b        L0736
L0596  mov      x0, x21
L0597  mov      x1, xzr
L0598  mov      x2, xzr
L0599  bl       ActorEntity::op_Inequality
L0600  tbz      w0, #0, L0722
L0601  ldr      x0, [x24]
L0602  add      x22, x20, #0x20
L0603  ldr      w8, [x0, #0xe0]
L0604  cbnz     w8, L0606
L0605  bl       ext_00016
L0606  mov      x0, x22
L0607  mov      x1, xzr
L0608  bl       FP::AsInt
L0609  cbz      x21, L0742
L0610  ldr      x8, [x21, #0x188]
L0611  cbz      x8, L0742
L0612  mov      w1, w0
L0613  ldr      x0, [x8, #0x28]
L0614  cbz      x0, L0742
L0615  bl       ActorAttrData::GetAttr
L0616  ldr      x1, [x20, #0x28]
L0617  ldr      x22, [x20, #0x18]
L0618  mov      x2, xzr
L0619  bl       FP::op_Multiply
L0620  mov      x1, x0
L0621  mov      x0, x22
L0622  mov      x2, xzr
L0623  bl       FP::op_Addition
L0624  ldr      x8, [x24]
L0625  mov      x22, x0
L0626  mov      x2, xzr
L0627  ldr      x9, [x8, #0xb8]
L0628  ldr      x8, [x20, #0x30]
L0629  ldr      x1, [x9, #0x30]
L0630  mov      x0, x8
L0631  bl       FP::op_Inequality
L0632  tbz      w0, #0, L0644
L0633  ldr      x0, [x24]
L0634  ldr      x23, [x20, #0x30]
L0635  ldr      w8, [x0, #0xe0]
L0636  cbnz     w8, L0638
L0637  bl       ext_00016
L0638  mov      x0, x22
L0639  mov      x1, x23
L0640  mov      x2, xzr
L0641  bl       FP::op_GreaterThan
L0642  tbz      w0, #0, L0644
L0643  ldr      x22, [x20, #0x30]
L0644  ldr      x0, [x24]
L0645  ldr      x23, [x20, #0x38]
L0646  ldr      w8, [x0, #0xe0]
L0647  cbnz     w8, L0650
L0648  bl       ext_00016
L0649  ldr      x0, [x24]
L0650  ldr      x8, [x0, #0xb8]
L0651  mov      x0, x23
L0652  mov      x2, xzr
L0653  ldr      x1, [x8, #0x30]
L0654  bl       FP::op_Inequality
L0655  tbz      w0, #0, L0667
L0656  ldr      x0, [x24]
L0657  ldr      x23, [x20, #0x38]
L0658  ldr      w8, [x0, #0xe0]
L0659  cbnz     w8, L0661
L0660  bl       ext_00016
L0661  mov      x0, x22
L0662  mov      x1, x23
L0663  mov      x2, xzr
L0664  bl       FP::op_LessThan
L0665  tbz      w0, #0, L0667
L0666  ldr      x22, [x20, #0x38]
L0667  ldr      x8, [x21, #0x188]
L0668  cbz      x8, L0742
L0669  ldr      x8, [x8, #0x28]
L0670  cbz      x8, L0742
L0671  ldr      x0, [x25]
L0672  ldp      x21, x20, [x8, #0x10]
L0673  ldr      w9, [x0, #0xe0]
L0674  cbnz     w9, L0676
L0675  bl       ext_00016
L0676  mov      x0, x21
L0677  mov      x1, x20
L0678  mov      x2, x22
L0679  mov      x3, xzr
L0680  bl       Int128::op_Multiply
L0681  b        L0729
L0682  ldr      x0, [x24]
L0683  ldr      x20, [x20, #0x20]
L0684  ldr      w8, [x0, #0xe0]
L0685  cbnz     w8, L0687
L0686  bl       ext_00016
L0687  mov      x0, x20
L0688  mov      x1, xzr
L0689  bl       FP::op_Explicit
L0690  ldr      x8, [x25]
L0691  mov      x20, x0
L0692  ldr      w9, [x8, #0xe0]
L0693  cbnz     w9, L0696
L0694  mov      x0, x8
L0695  bl       ext_00016
L0696  mov      w0, w20
L0697  b        L0727
L0698  ldr      x0, [x24]
L0699  add      x20, x20, #0x20
L0700  ldr      w8, [x0, #0xe0]
L0701  cbnz     w8, L0703
L0702  bl       ext_00016
L0703  mov      x0, x20
L0704  mov      x1, xzr
L0705  bl       FP::AsLong
L0706  ldr      x8, [x25]
L0707  mov      x20, x0
L0708  ldr      w9, [x8, #0xe0]
L0709  cbnz     w9, L0712
L0710  mov      x0, x8
L0711  bl       ext_00016
L0712  mov      x0, x20
L0713  mov      x1, xzr
L0714  bl       Int128::op_Implicit
L0715  ldr      x8, [x19, #0x50]
L0716  stp      x0, x1, [x19, #0x10]
L0717  mov      w9, #1
L0718  strb     w9, [x19, #0x20]
L0719  cbz      x8, L0742
L0720  mov      w9, #6
L0721  b        L0734
L0722  ldr      x0, [x25]
L0723  ldr      w8, [x0, #0xe0]
L0724  cbnz     w8, L0726
L0725  bl       ext_00016
L0726  mov      w0, wzr
L0727  mov      x1, xzr
L0728  bl       Int128::op_Implicit
L0729  ldr      x8, [x19, #0x50]
L0730  stp      x0, x1, [x19, #0x10]
L0731  strb     wzr, [x19, #0x20]
L0732  cbz      x8, L0742
L0733  mov      w9, #4
L0734  str      w9, [x8, #0x14]
L0735  mov      w0, #1
L0736  ldp      x19, x30, [sp, #0x40]
L0737  ldp      x21, x20, [sp, #0x30]
L0738  ldp      x23, x22, [sp, #0x20]
L0739  ldp      x25, x24, [sp, #0x10]
L0740  ldr      x26, [sp], #0x50
L0741  ret
L0742  bl       ext_00011

; 98520  BuffDot::ResetDamage(damageConfig)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #0xc66]
L0006  ldr      x22, [x22, #0xa50]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xc66]
L0015  ldr      x0, [x22]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      w0, wzr
L0020  mov      x1, xzr
L0021  bl       Int128::op_Implicit
L0022  mov      x8, x0
L0023  ldr      x0, [x19, #0x48]
L0024  stp      x8, x1, [x19, #0x10]
L0025  strh     wzr, [x19, #0x20]
L0026  cbz      x0, L0059
L0027  mov      x1, xzr
L0028  bl       DamageInfo::Reset
L0029  ldr      x8, [x19, #0x50]
L0030  cbz      x8, L0059
L0031  mov      w9, #3
L0032  str      w9, [x8, #0x14]
L0033  cbz      x20, L0059
L0034  ldr      w8, [x20, #0x10]
L0035  cmp      w8, #4
L0036  csel     x11, xzr, x19, eq
L0037  b.ne     L0041
L0038  mov      w10, #1
L0039  mov      x9, x19
L0040  b        L0047
L0041  cmp      w8, #5
L0042  csel     x9, xzr, x11, eq
L0043  b.ne     L0053
L0044  mov      w10, #1
L0045  mov      x9, x19
L0046  cbz      x9, L0059
L0047  strb     w10, [x9, #0x21]
L0048  str      w8, [x19, #0x24]
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  ldr      x22, [sp], #0x30
L0052  ret
L0053  cmp      w8, #7
L0054  b.eq     L0060
L0055  cmp      w8, #9
L0056  b.ne     L0064
L0057  mov      w10, #1
L0058  cbnz     x9, L0047
L0059  bl       ext_00011
L0060  mov      w10, #1
L0061  mov      x9, x11
L0062  cbnz     x9, L0047
L0063  b        L0059
L0064  cmp      w8, #0xe
L0065  cset     w10, eq
L0066  cbnz     x9, L0047
L0067  b        L0059

; 98521  BuffDot::ProcessDamageInfo(dotCount)
L0000  sub      sp, sp, #0x70
L0001  str      x26, [sp, #0x20]
L0002  stp      x25, x24, [sp, #0x30]
L0003  stp      x23, x22, [sp, #0x40]
L0004  stp      x21, x20, [sp, #0x50]
L0005  stp      x19, x30, [sp, #0x60]
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0xc67]
L0008  mov      w20, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0034
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x9a0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x9b8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00184
L0024  ldr      x0, [x0, #0x9a8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00184
L0027  ldr      x0, [x0, #0x9b0]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00184
L0030  ldr      x0, [x0, #0x9b8]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x21, #0xc67]
L0034  mov      x0, x19
L0035  stp      xzr, xzr, [sp, #0x10]
L0036  bl       BuffDot::CanTrigger
L0037  tbz      w0, #0, L0381
L0038  adrp     x23, ext_00001
L0039  ldr      x23, [x23, #0xa50]
L0040  ldp      x22, x21, [x19, #0x10]
L0041  ldr      x0, [x23]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_00016
L0045  mov      x0, x22
L0046  mov      x1, x21
L0047  mov      w2, w20
L0048  mov      x3, xzr
L0049  bl       Int128::op_Multiply
L0050  stp      x0, x1, [sp, #0x10]
L0051  ldrb     w8, [x19, #0x21]
L0052  cbz      w8, L0065
L0053  mov      x0, x19
L0054  bl       BuffDot::get_Context
L0055  cbz      x0, L0388
L0056  ldr      x8, [x19, #0x50]
L0057  cbz      x8, L0388
L0058  ldr      x0, [x0, #0x60]
L0059  cbz      x0, L0388
L0060  ldr      x1, [x19, #0x40]
L0061  ldr      w2, [x8, #0x14]
L0062  add      x3, sp, #0x10
L0063  mov      x4, xzr
L0064  bl       SkillDamageHelper::CalcBuffDamage
L0065  mov      x0, x19
L0066  bl       BuffDot::GetDotAddivite
L0067  ldr      x8, [x23]
L0068  ldp      x22, x21, [sp, #0x10]
L0069  mov      x20, x0
L0070  ldr      w9, [x8, #0xe0]
L0071  cbnz     w9, L0074
L0072  mov      x0, x8
L0073  bl       ext_00016
L0074  mov      x0, x22
L0075  mov      x1, x21
L0076  mov      x2, x20
L0077  mov      x3, xzr
L0078  bl       Int128::op_Multiply
L0079  stp      x0, x1, [sp, #0x10]
L0080  ldr      x8, [x19, #0x50]
L0081  cbz      x8, L0388
L0082  ldr      w8, [x8, #0x14]
L0083  ldr      x20, [x19, #0x48]
L0084  cmp      w8, #9
L0085  b.ne     L0092
L0086  ldr      q0, [sp, #0x10]
L0087  str      q0, [sp]
L0088  cbz      x20, L0388
L0089  mov      x8, sp
L0090  add      x9, x20, #0x68
L0091  b        L0107
L0092  ldr      x0, [x23]
L0093  ldr      w8, [x0, #0xe0]
L0094  cbnz     w8, L0096
L0095  bl       ext_00016
L0096  mov      w0, wzr
L0097  mov      x1, xzr
L0098  bl       Int128::op_Implicit
L0099  cbz      x20, L0388
L0100  stp      x0, x1, [x20, #0x68]
L0101  ldr      x9, [x19, #0x48]
L0102  ldr      q0, [sp, #0x10]
L0103  str      q0, [sp]
L0104  cbz      x9, L0388
L0105  mov      x8, sp
L0106  add      x9, x9, #0x10
L0107  ldr      q0, [x8]
L0108  str      q0, [x9]
L0109  ldr      x20, [x19, #0x48]
L0110  cbz      x20, L0388
L0111  mov      w8, #1
L0112  strb     w8, [x20, #0x89]
L0113  ldr      x8, [x19, #0x38]
L0114  cbz      x8, L0123
L0115  adrp     x9, ext_00184
L0116  ldr      x9, [x9, #0x9b0]
L0117  ldr      w1, [x8, #0x58]
L0118  mov      x0, sp
L0119  str      xzr, [sp]
L0120  ldr      x2, [x9]
L0121  bl       ext_00192
L0122  ldr      x8, [sp]
L0123  ldr      x9, [x19, #0x40]
L0124  cbz      x9, L0388
L0125  ldr      w9, [x9, #0x58]
L0126  lsr      x10, x8, #0x20
L0127  tst      w8, #0xff
L0128  cset     w8, ne
L0129  cmp      w9, w10
L0130  cset     w9, eq
L0131  and      w8, w8, w9
L0132  strb     w8, [x20, #0x88]
L0133  ldr      x10, [x19, #0x38]
L0134  cbz      x10, L0388
L0135  ldr      x8, [x19, #0x50]
L0136  cbz      x8, L0388
L0137  ldr      x9, [x19, #0x58]
L0138  cbz      x9, L0388
L0139  ldr      x0, [x10, #0xa0]
L0140  cbz      x0, L0388
L0141  ldr      x1, [x19, #0x48]
L0142  ldr      w2, [x8, #0x14]
L0143  ldr      w3, [x9, #0x14]
L0144  mov      x4, xzr
L0145  bl       BuffManger::ProcessBuffDotCaster
L0146  ldr      x10, [x19, #0x40]
L0147  cbz      x10, L0388
L0148  ldr      x8, [x19, #0x50]
L0149  cbz      x8, L0388
L0150  ldr      x9, [x19, #0x58]
L0151  cbz      x9, L0388
L0152  ldr      x0, [x10, #0xa0]
L0153  cbz      x0, L0388
L0154  ldr      x1, [x19, #0x48]
L0155  ldr      w2, [x8, #0x14]
L0156  ldr      w3, [x9, #0x14]
L0157  adrp     x24, ext_00184
L0158  ldr      x24, [x24, #0x9a0]
L0159  mov      x4, xzr
L0160  bl       BuffManger::ProcessBuffDotOwner
L0161  ldr      x0, [x24]
L0162  bl       ext_00030
L0163  cbz      x0, L0388
L0164  ldr      w1, [x19, #0x78]
L0165  mov      x2, xzr
L0166  bl       BuffConfigMgr::GetBuffConfig
L0167  cbz      x0, L0327
L0168  ldr      x8, [x0, #0x10]
L0169  cbz      x8, L0327
L0170  ldrb     w8, [x8, #0x16]
L0171  cmp      w8, #3
L0172  b.eq     L0327
L0173  ldr      x8, [x19, #0x48]
L0174  cbz      x8, L0388
L0175  ldr      x0, [x23]
L0176  ldp      x21, x20, [x8, #0x10]
L0177  ldr      w9, [x0, #0xe0]
L0178  cbnz     w9, L0180
L0179  bl       ext_00016
L0180  adrp     x22, ext_00001
L0181  adrp     x25, ext_00001
L0182  ldr      x22, [x22, #0x9b8]
L0183  ldr      x25, [x25, #0x698]
L0184  mov      w0, wzr
L0185  mov      x1, xzr
L0186  bl       Int128::op_Implicit
L0187  mov      x2, x0
L0188  mov      x3, x1
L0189  mov      x0, x21
L0190  mov      x1, x20
L0191  mov      x4, xzr
L0192  bl       Int128::op_LessThan
L0193  adrp     x26, ext_00000
L0194  tbz      w0, #0, L0253
L0195  ldr      x8, [x19, #0x40]
L0196  cbz      x8, L0388
L0197  ldr      x8, [x8, #0x188]
L0198  cbz      x8, L0388
L0199  ldr      x20, [x8, #0x28]
L0200  cbz      x20, L0388
L0201  ldrb     w8, [x26, #0xc2d]
L0202  tbnz     w8, #0, L0208
L0203  adrp     x0, ext_00001
L0204  ldr      x0, [x0, #0x698]
L0205  bl       ext_00002
L0206  mov      w8, #1
L0207  strb     w8, [x26, #0xc2d]
L0208  ldr      x0, [x22]
L0209  ldr      x20, [x20, #0x330]
L0210  bl       ext_00030
L0211  cbz      x0, L0388
L0212  mov      w1, #0x234
L0213  mov      x2, xzr
L0214  bl       ParamConfigMgr::GetFloatParam
L0215  ldr      x8, [x25]
L0216  mov      x21, x0
L0217  ldr      w9, [x8, #0xe0]
L0218  cbnz     w9, L0221
L0219  mov      x0, x8
L0220  bl       ext_00016
L0221  mov      x0, x20
L0222  mov      x1, x21
L0223  mov      x2, xzr
L0224  bl       FP::op_LessThan
L0225  ldr      x26, [x19, #0x48]
L0226  tst      w0, #1
L0227  csel     x22, x21, x20, ne
L0228  cbz      x26, L0388
L0229  ldr      x0, [x25]
L0230  ldp      x21, x20, [x26, #0x10]
L0231  ldr      w8, [x0, #0xe0]
L0232  cbnz     w8, L0235
L0233  bl       ext_00016
L0234  ldr      x0, [x25]
L0235  ldr      x8, [x0, #0xb8]
L0236  mov      x1, x22
L0237  mov      x2, xzr
L0238  ldr      x0, [x8, #0x18]
L0239  bl       FP::op_Addition
L0240  ldr      x8, [x23]
L0241  mov      x22, x0
L0242  ldr      w9, [x8, #0xe0]
L0243  cbnz     w9, L0246
L0244  mov      x0, x8
L0245  bl       ext_00016
L0246  mov      x0, x21
L0247  mov      x1, x20
L0248  mov      x2, x22
L0249  mov      x3, xzr
L0250  bl       Int128::op_Multiply
L0251  stp      x0, x1, [x26, #0x10]
L0252  b        L0327
L0253  ldr      x8, [x19, #0x48]
L0254  cbz      x8, L0388
L0255  ldr      x0, [x23]
L0256  ldp      x21, x20, [x8, #0x68]
L0257  ldr      w9, [x0, #0xe0]
L0258  cbnz     w9, L0260
L0259  bl       ext_00016
L0260  mov      w0, wzr
L0261  mov      x1, xzr
L0262  bl       Int128::op_Implicit
L0263  mov      x2, x0
L0264  mov      x3, x1
L0265  mov      x0, x21
L0266  mov      x1, x20
L0267  mov      x4, xzr
L0268  bl       Int128::op_LessThan
L0269  tbz      w0, #0, L0327
L0270  ldr      x8, [x19, #0x40]
L0271  cbz      x8, L0388
L0272  ldr      x8, [x8, #0x188]
L0273  cbz      x8, L0388
L0274  ldr      x20, [x8, #0x28]
L0275  cbz      x20, L0388
L0276  ldrb     w8, [x26, #0xc2d]
L0277  tbnz     w8, #0, L0283
L0278  adrp     x0, ext_00001
L0279  ldr      x0, [x0, #0x698]
L0280  bl       ext_00002
L0281  mov      w8, #1
L0282  strb     w8, [x26, #0xc2d]
L0283  ldr      x0, [x22]
L0284  ldr      x20, [x20, #0x338]
L0285  bl       ext_00030
L0286  cbz      x0, L0388
L0287  mov      w1, #0x235
L0288  mov      x2, xzr
L0289  bl       ParamConfigMgr::GetFloatParam
L0290  ldr      x8, [x25]
L0291  mov      x21, x0
L0292  ldr      w9, [x8, #0xe0]
L0293  cbnz     w9, L0296
L0294  mov      x0, x8
L0295  bl       ext_00016
L0296  mov      x0, x20
L0297  mov      x1, x21
L0298  mov      x2, xzr
L0299  bl       FP::op_LessThan
L0300  ldr      x26, [x19, #0x48]
L0301  tst      w0, #1
L0302  csel     x22, x21, x20, ne
L0303  cbz      x26, L0388
L0304  ldr      x0, [x25]
L0305  ldp      x21, x20, [x26, #0x68]
L0306  ldr      w8, [x0, #0xe0]
L0307  cbnz     w8, L0310
L0308  bl       ext_00016
L0309  ldr      x0, [x25]
L0310  ldr      x8, [x0, #0xb8]
L0311  mov      x1, x22
L0312  mov      x2, xzr
L0313  ldr      x0, [x8, #0x18]
L0314  bl       FP::op_Addition
L0315  ldr      x8, [x23]
L0316  mov      x22, x0
L0317  ldr      w9, [x8, #0xe0]
L0318  cbnz     w9, L0321
L0319  mov      x0, x8
L0320  bl       ext_00016
L0321  mov      x0, x21
L0322  mov      x1, x20
L0323  mov      x2, x22
L0324  mov      x3, xzr
L0325  bl       Int128::op_Multiply
L0326  stp      x0, x1, [x26, #0x68]
L0327  ldr      x10, [x19, #0x38]
L0328  cbz      x10, L0388
L0329  ldr      x8, [x19, #0x50]
L0330  cbz      x8, L0388
L0331  ldr      x9, [x19, #0x58]
L0332  cbz      x9, L0388
L0333  ldr      x0, [x10, #0xa0]
L0334  cbz      x0, L0388
L0335  ldr      x1, [x19, #0x48]
L0336  ldr      w2, [x8, #0x14]
L0337  ldr      w3, [x9, #0x14]
L0338  mov      x4, xzr
L0339  bl       BuffManger::ProcessBuffDotCasterLeftHpReviseDamage
L0340  ldr      x10, [x19, #0x40]
L0341  cbz      x10, L0388
L0342  ldr      x8, [x19, #0x50]
L0343  cbz      x8, L0388
L0344  ldr      x9, [x19, #0x58]
L0345  cbz      x9, L0388
L0346  ldr      x0, [x10, #0xa0]
L0347  cbz      x0, L0388
L0348  ldr      x1, [x19, #0x48]
L0349  ldr      w2, [x8, #0x14]
L0350  ldr      w3, [x9, #0x14]
L0351  mov      x4, xzr
L0352  bl       BuffManger::ProcessBuffDotOwnerLeftHpReviseDamage
L0353  ldr      x8, [x19, #0x50]
L0354  cbz      x8, L0388
L0355  ldr      w8, [x8, #0x14]
L0356  cmp      w8, #4
L0357  b.ne     L0381
L0358  ldr      x0, [x24]
L0359  bl       ext_00030
L0360  ldr      x8, [x19, #0x58]
L0361  cbz      x8, L0388
L0362  cbz      x0, L0388
L0363  ldr      w1, [x8, #0x14]
L0364  mov      x2, xzr
L0365  bl       BuffConfigMgr::GetBuffConfig
L0366  cbz      x0, L0381
L0367  ldr      x8, [x0, #0x10]
L0368  cbz      x8, L0381
L0369  ldrb     w8, [x8, #0x16]
L0370  cmp      w8, #3
L0371  b.eq     L0381
L0372  ldr      x8, [x19, #0x48]
L0373  cbz      x8, L0388
L0374  ldr      x0, [x19, #0x38]
L0375  cbz      x0, L0388
L0376  ldr      x9, [x0]
L0377  ldp      x1, x2, [x8, #0x10]
L0378  ldr      x8, [x9, #0x398]
L0379  ldr      x3, [x9, #0x3a0]
L0380  blr      x8
L0381  ldp      x19, x30, [sp, #0x60]
L0382  ldp      x21, x20, [sp, #0x50]
L0383  ldp      x23, x22, [sp, #0x40]
L0384  ldp      x25, x24, [sp, #0x30]
L0385  ldr      x26, [sp, #0x20]
L0386  add      sp, sp, #0x70
L0387  ret
L0388  bl       ext_00011

; 98522  BuffDot::CanTrigger()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x38]
L0003  mov      x1, xzr
L0004  mov      x2, xzr
L0005  bl       ActorEntity::op_Equality
L0006  tbnz     w0, #0, L0011
L0007  ldr      x0, [x19, #0x40]
L0008  mov      x1, xzr
L0009  bl       ActorEntityHelper::IsDied
L0010  tbz      w0, #0, L0015
L0011  mov      w8, wzr
L0012  and      w0, w8, #1
L0013  ldp      x19, x30, [sp], #0x10
L0014  ret
L0015  ldr      x0, [x19, #0x38]
L0016  cbz      x0, L0030
L0017  ldr      x8, [x0]
L0018  ldp      x9, x1, [x8, #0x1e8]
L0019  blr      x9
L0020  cmp      w0, #4
L0021  b.ne     L0024
L0022  mov      w8, #1
L0023  b        L0012
L0024  ldr      x0, [x19, #0x38]
L0025  cbz      x0, L0030
L0026  mov      x1, xzr
L0027  bl       ActorEntity::get_IsDied
L0028  eor      w8, w0, #1
L0029  b        L0012
L0030  bl       ext_00011

; 98523  BuffDot::Dot(dotCount, jumpTextId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      w8, [x0, #0x68]
L0003  mov      w21, w2
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  add      w8, w8, #1
L0007  str      w8, [x0, #0x68]
L0008  bl       BuffDot::CanTrigger
L0009  tbz      w0, #0, L0023
L0010  ldr      x8, [x19, #0x48]
L0011  cbz      x8, L0026
L0012  mov      x0, x19
L0013  mov      w1, w20
L0014  str      w21, [x8, #0x90]
L0015  bl       BuffDot::ProcessDamageInfo
L0016  ldp      x1, x0, [x19, #0x38]
L0017  ldp      x2, x3, [x19, #0x48]
L0018  ldr      x4, [x19, #0x58]
L0019  ldp      x19, x30, [sp, #0x10]
L0020  mov      x5, xzr
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        ActorEntityEventHelper::SendSkillImpacted
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  ret
L0026  bl       ext_00011

; 98524  BuffDot::TriggerAllRemainDot(isCoexistItem, buffItem, jumpTextId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0xc68]
L0005  mov      w19, w3
L0006  mov      x22, x2
L0007  mov      w21, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0xc68]
L0015  cbnz     x22, L0025
L0016  ldr      x8, [x20, #0x38]
L0017  cbz      x8, L0080
L0018  ldr      x0, [x8, #0xa0]
L0019  cbz      x0, L0080
L0020  ldr      w1, [x20, #0x78]
L0021  mov      x2, xzr
L0022  bl       BuffManger::GetBuffItem
L0023  mov      x22, x0
L0024  cbz      x0, L0071
L0025  adrp     x23, ext_00001
L0026  ldr      x23, [x23, #0x698]
L0027  mov      x0, x22
L0028  mov      x1, xzr
L0029  bl       BufferItem::GetRemainTime
L0030  ldr      x8, [x23]
L0031  mov      x22, x0
L0032  ldr      w9, [x8, #0xe0]
L0033  cbnz     w9, L0037
L0034  mov      x0, x8
L0035  bl       ext_00016
L0036  ldr      x8, [x23]
L0037  ldr      x8, [x8, #0xb8]
L0038  mov      x0, x22
L0039  mov      x2, xzr
L0040  ldr      x1, [x8, #0x30]
L0041  bl       FP::op_LessThanOrEqual
L0042  tbnz     w0, #0, L0071
L0043  mov      x0, x20
L0044  bl       BuffDot::get_Context
L0045  cbz      x0, L0080
L0046  ldr      x0, [x0, #0x58]
L0047  cbz      x0, L0080
L0048  add      x1, x20, #0x30
L0049  mov      x2, xzr
L0050  bl       FTimerMgr::DestroyTimer
L0051  ldr      x0, [x23]
L0052  ldr      x23, [x20, #0x70]
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0056
L0055  bl       ext_00016
L0056  mov      x0, x22
L0057  mov      x1, x23
L0058  mov      x2, xzr
L0059  bl       FP::op_Division
L0060  mov      x1, xzr
L0061  bl       FP::op_Explicit
L0062  mov      x1, x0
L0063  cmp      w1, #1
L0064  b.lt     L0071
L0065  mov      x0, x20
L0066  tbz      w21, #0, L0075
L0067  ldp      x19, x30, [sp, #0x20]
L0068  ldp      x21, x20, [sp, #0x10]
L0069  ldp      x23, x22, [sp], #0x30
L0070  b        BuffDot::ProcessDamageInfo
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldp      x21, x20, [sp, #0x10]
L0073  ldp      x23, x22, [sp], #0x30
L0074  ret
L0075  mov      w2, w19
L0076  ldp      x19, x30, [sp, #0x20]
L0077  ldp      x21, x20, [sp, #0x10]
L0078  ldp      x23, x22, [sp], #0x30
L0079  b        BuffDot::Dot
L0080  bl       ext_00011

; 98525  BuffDot::GetDotAddivite()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc69]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xc69]
L0011  ldr      x8, [x19, #0x38]
L0012  cbz      x8, L0061
L0013  ldr      x9, [x8, #0x188]
L0014  cbz      x9, L0061
L0015  ldr      x8, [x19, #0x58]
L0016  cbz      x8, L0061
L0017  ldr      x0, [x9, #0x40]
L0018  cbz      x0, L0061
L0019  ldr      x1, [x19, #0x40]
L0020  ldr      w2, [x8, #0x14]
L0021  mov      x3, xzr
L0022  bl       BattleGlobalAttrData::GetBuffDotValAdditive
L0023  ldr      x8, [x19, #0x40]
L0024  cbz      x8, L0061
L0025  ldr      x8, [x8, #0x188]
L0026  cbz      x8, L0061
L0027  mov      x20, x0
L0028  ldr      x0, [x8, #0x40]
L0029  cbz      x0, L0061
L0030  ldr      w1, [x19, #0x28]
L0031  adrp     x21, ext_00001
L0032  ldr      x21, [x21, #0x698]
L0033  mov      x2, xzr
L0034  bl       BattleGlobalAttrData::GetAddBuffDotDamageRatio
L0035  ldr      x8, [x21]
L0036  mov      x19, x0
L0037  ldr      w9, [x8, #0xe0]
L0038  cbnz     w9, L0042
L0039  mov      x0, x8
L0040  bl       ext_00016
L0041  ldr      x8, [x21]
L0042  ldr      x8, [x8, #0xb8]
L0043  mov      x1, x20
L0044  mov      x2, xzr
L0045  ldr      x0, [x8, #0x18]
L0046  bl       FP::op_Addition
L0047  ldr      x8, [x21]
L0048  mov      x20, x0
L0049  mov      x1, x19
L0050  mov      x2, xzr
L0051  ldr      x8, [x8, #0xb8]
L0052  ldr      x8, [x8, #0x18]
L0053  mov      x0, x8
L0054  bl       FP::op_Addition
L0055  ldp      x19, x30, [sp, #0x10]
L0056  mov      x1, x0
L0057  mov      x0, x20
L0058  mov      x2, xzr
L0059  ldp      x21, x20, [sp], #0x20
L0060  b        FP::op_Multiply
L0061  bl       ext_00011

; 98526  BuffDot::ReviseDotTriggerInterval(interval, fontStay)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc6a]
L0005  mov      w21, w2
L0006  mov      x22, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0xb28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x990]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xc6a]
L0023  mov      x20, x19
L0024  ldr      x8, [x20, #0x30]!
L0025  cbz      x8, L0037
L0026  mov      x0, x19
L0027  bl       BuffDot::get_Context
L0028  cbz      x0, L0037
L0029  mov      x0, x19
L0030  bl       BuffDot::get_Context
L0031  cbz      x0, L0089
L0032  ldr      x0, [x0, #0x58]
L0033  cbz      x0, L0089
L0034  mov      x1, x20
L0035  mov      x2, xzr
L0036  bl       FTimerMgr::DestroyTimer
L0037  adrp     x23, ext_00001
L0038  ldr      x23, [x23, #0x698]
L0039  ldr      x0, [x23]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0044
L0042  bl       ext_00016
L0043  ldr      x0, [x23]
L0044  ldr      x8, [x0, #0xb8]
L0045  mov      x0, x22
L0046  mov      x2, xzr
L0047  ldr      x1, [x8, #0x30]
L0048  bl       FP::op_GreaterThan
L0049  tbz      w0, #0, L0085
L0050  ldr      x8, [x19, #0x48]
L0051  str      x22, [x19, #0x70]
L0052  cbz      x8, L0089
L0053  and      w9, w21, #1
L0054  mov      x0, x19
L0055  strb     w9, [x8, #0xad]
L0056  strb     w9, [x8, #0xac]
L0057  bl       BuffDot::get_Context
L0058  cbz      x0, L0089
L0059  adrp     x8, ext_00023
L0060  ldr      x8, [x8, #0xb28]
L0061  ldr      x22, [x0, #0x58]
L0062  adrp     x23, ext_00184
L0063  ldr      x21, [x19, #0x70]
L0064  ldr      x0, [x8]
L0065  ldr      x23, [x23, #0x990]
L0066  bl       ext_00004
L0067  ldr      x2, [x23]
L0068  mov      x1, x19
L0069  mov      x3, xzr
L0070  mov      x23, x0
L0071  bl       ext_00024
L0072  cbz      x22, L0089
L0073  adrp     x8, ext_00184
L0074  ldr      x8, [x8, #0x998]
L0075  mov      x1, x20
L0076  mov      x3, x21
L0077  ldp      x19, x30, [sp, #0x20]
L0078  ldr      x2, [x8]
L0079  ldp      x21, x20, [sp, #0x10]
L0080  mov      x0, x22
L0081  mov      x4, x23
L0082  mov      x5, xzr
L0083  ldp      x23, x22, [sp], #0x30
L0084  b        FTimerMgr::CreateLoopTimer
L0085  ldp      x19, x30, [sp, #0x20]
L0086  ldp      x21, x20, [sp, #0x10]
L0087  ldp      x23, x22, [sp], #0x30
L0088  ret
L0089  bl       ext_00011

; 98527  BuffDot::ReverseTickTime(attrConfig)
L0000  sub      sp, sp, #0x40
L0001  str      x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x22, #0xc6b]
L0007  ldr      x21, [x21, #0x698]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0xc6b]
L0016  ldr      x0, [x21]
L0017  str      xzr, [sp, #0x18]
L0018  strb     wzr, [sp, #0xc]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0023
L0021  bl       ext_00016
L0022  ldr      x0, [x21]
L0023  ldr      x8, [x0, #0xb8]
L0024  ldr      x8, [x8, #0x30]
L0025  strb     wzr, [sp, #0xc]
L0026  str      x8, [sp, #0x18]
L0027  ldr      x9, [x19, #0x38]
L0028  cbz      x9, L0093
L0029  ldr      x8, [x19, #0x58]
L0030  cbz      x8, L0093
L0031  ldr      x0, [x9, #0xa0]
L0032  cbz      x0, L0093
L0033  ldr      w1, [x8, #0x14]
L0034  add      x3, sp, #0x18
L0035  add      x4, sp, #0xc
L0036  mov      x2, x20
L0037  mov      x5, xzr
L0038  bl       BuffManger::ProcessReverseBuffTriggerIntervalCaster
L0039  ldr      x9, [x19, #0x40]
L0040  cbz      x9, L0093
L0041  ldr      x8, [x19, #0x58]
L0042  cbz      x8, L0093
L0043  ldr      x0, [x9, #0xa0]
L0044  cbz      x0, L0093
L0045  ldr      w1, [x8, #0x14]
L0046  add      x3, sp, #0x18
L0047  add      x4, sp, #0xc
L0048  mov      x2, x20
L0049  mov      x5, xzr
L0050  bl       BuffManger::ProcessReverseBuffTriggerIntervalOwner
L0051  ldr      x20, [sp, #0x18]
L0052  mov      w0, wzr
L0053  mov      x1, xzr
L0054  bl       FP::op_Implicit
L0055  mov      x1, x0
L0056  mov      x0, x20
L0057  mov      x2, xzr
L0058  bl       FP::op_Inequality
L0059  tbz      w0, #0, L0088
L0060  ldr      x0, [x21]
L0061  ldr      w8, [x0, #0xe0]
L0062  cbnz     w8, L0065
L0063  bl       ext_00016
L0064  ldr      x0, [x21]
L0065  ldr      x8, [x0, #0xb8]
L0066  ldr      x1, [sp, #0x18]
L0067  mov      x2, xzr
L0068  ldr      x0, [x8, #0x18]
L0069  bl       FP::op_Addition
L0070  ldr      x1, [x19, #0x70]
L0071  mov      x2, xzr
L0072  bl       FP::op_Multiply
L0073  mov      x20, x0
L0074  mov      w0, wzr
L0075  mov      x1, xzr
L0076  bl       FP::op_Implicit
L0077  mov      x1, x0
L0078  mov      x0, x20
L0079  mov      x2, xzr
L0080  bl       FP::op_GreaterThan
L0081  tbz      w0, #0, L0088
L0082  ldr      x8, [x19, #0x48]
L0083  str      x20, [x19, #0x70]
L0084  cbz      x8, L0093
L0085  ldrb     w9, [sp, #0xc]
L0086  strb     w9, [x8, #0xad]
L0087  strb     w9, [x8, #0xac]
L0088  ldp      x19, x30, [sp, #0x30]
L0089  ldp      x21, x20, [sp, #0x20]
L0090  ldr      x22, [sp, #0x10]
L0091  add      sp, sp, #0x40
L0092  ret
L0093  bl       ext_00011

; 98528  BuffDot::InitFromPool()
L0000  b        BuffDot::Init

; 98529  BuffDot::Destroy()
L0000  b        BuffDot::Init

; 98530  BuffDot::Init()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc6c]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xa50]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xc6c]
L0014  mov      x20, x19
L0015  ldr      x8, [x20, #0x30]!
L0016  cbz      x8, L0028
L0017  mov      x0, x19
L0018  bl       BuffDot::get_Context
L0019  cbz      x0, L0028
L0020  mov      x0, x19
L0021  bl       BuffDot::get_Context
L0022  cbz      x0, L0079
L0023  ldr      x0, [x0, #0x58]
L0024  cbz      x0, L0079
L0025  mov      x1, x20
L0026  mov      x2, xzr
L0027  bl       FTimerMgr::DestroyTimer
L0028  adrp     x8, ext_00001
L0029  ldr      x8, [x8, #0xa50]
L0030  str      xzr, [x19, #0x30]
L0031  str      wzr, [x19, #0x24]
L0032  ldr      x0, [x8]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0036
L0035  bl       ext_00016
L0036  mov      w0, wzr
L0037  mov      x1, xzr
L0038  bl       Int128::op_Implicit
L0039  stp      x0, x1, [x19, #0x10]
L0040  ldr      x0, [x19, #0x48]
L0041  mov      w8, #1
L0042  strh     w8, [x19, #0x20]
L0043  str      wzr, [x19, #0x28]
L0044  stp      xzr, xzr, [x19, #0x38]
L0045  cbz      x0, L0079
L0046  mov      x1, xzr
L0047  bl       DamageInfo::Reset
L0048  ldr      x8, [x19, #0x48]
L0049  cbz      x8, L0079
L0050  mov      w9, #4
L0051  str      w9, [x8, #0x8c]
L0052  ldr      x0, [x19, #0x58]
L0053  cbz      x0, L0079
L0054  mov      x1, xzr
L0055  bl       SkillImpactSource::Clear
L0056  ldr      x8, [x19, #0x50]
L0057  cbz      x8, L0079
L0058  adrp     x20, ext_00001
L0059  ldr      x20, [x20, #0x698]
L0060  mov      w9, #3
L0061  str      w9, [x8, #0x14]
L0062  str      wzr, [x19, #0x68]
L0063  ldr      x0, [x20]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0068
L0066  bl       ext_00016
L0067  ldr      x0, [x20]
L0068  ldr      x8, [x0, #0xb8]
L0069  ldr      x8, [x8, #0x30]
L0070  str      x8, [x19, #0x60]
L0071  ldr      x8, [x0, #0xb8]
L0072  ldr      x8, [x8, #0x30]
L0073  str      wzr, [x19, #0x78]
L0074  strb     wzr, [x19, #0x7c]
L0075  str      x8, [x19, #0x70]
L0076  ldp      x19, x30, [sp, #0x10]
L0077  ldr      x20, [sp], #0x20
L0078  ret
L0079  bl       ext_00011
