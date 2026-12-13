; 98751  BuffFuncContinuousDamage::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xce1]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x980]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xc78]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xce1]
L0017  ldr      x8, [x19, #0x18]
L0018  cbz      x8, L0190
L0019  ldr      x20, [x8, #0x18]
L0020  cbz      x20, L0190
L0021  adrp     x21, ext_00001
L0022  ldr      x21, [x21, #0x698]
L0023  ldr      x0, [x21]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  ldr      w8, [x20, #0x18]
L0028  cbz      w8, L0191
L0029  add      x0, x20, #0x20
L0030  mov      x1, xzr
L0031  bl       FP::AsInt
L0032  ldr      x8, [x19, #0x18]
L0033  str      w0, [x19, #0x38]
L0034  cbz      x8, L0190
L0035  ldr      x8, [x8, #0x18]
L0036  cbz      x8, L0190
L0037  ldr      w9, [x8, #0x18]
L0038  cmp      w9, #1
L0039  b.ls     L0191
L0040  add      x0, x8, #0x28
L0041  mov      x1, xzr
L0042  bl       FP::AsInt
L0043  ldr      x8, [x19, #0x18]
L0044  str      w0, [x19, #0x3c]
L0045  cbz      x8, L0190
L0046  ldr      x8, [x8, #0x18]
L0047  cbz      x8, L0190
L0048  ldr      w9, [x8, #0x18]
L0049  cmp      w9, #2
L0050  b.ls     L0191
L0051  add      x0, x8, #0x30
L0052  mov      x1, xzr
L0053  bl       FP::AsInt
L0054  ldr      x8, [x19, #0x18]
L0055  str      w0, [x19, #0x40]
L0056  cbz      x8, L0190
L0057  ldr      x8, [x8, #0x18]
L0058  cbz      x8, L0190
L0059  ldr      w9, [x8, #0x18]
L0060  cmp      w9, #3
L0061  b.ls     L0191
L0062  add      x0, x8, #0x38
L0063  mov      x1, xzr
L0064  bl       FP::AsInt
L0065  ldr      x8, [x19, #0x18]
L0066  str      w0, [x19, #0x44]
L0067  cbz      x8, L0190
L0068  ldr      x8, [x8, #0x18]
L0069  cbz      x8, L0190
L0070  ldr      w9, [x8, #0x18]
L0071  cmp      w9, #4
L0072  b.ls     L0191
L0073  add      x0, x8, #0x40
L0074  mov      x1, xzr
L0075  bl       FP::AsInt
L0076  ldr      x8, [x19, #0x18]
L0077  str      w0, [x19, #0x48]
L0078  cbz      x8, L0190
L0079  ldr      x20, [x8, #0x18]
L0080  cbz      x20, L0190
L0081  ldr      w9, [x20, #0x18]
L0082  cmp      w9, #8
L0083  b.lt     L0129
L0084  ldr      x0, [x21]
L0085  ldr      w8, [x0, #0xe0]
L0086  cbnz     w8, L0091
L0087  bl       ext_00016
L0088  ldr      w8, [x20, #0x18]
L0089  cmp      w8, #5
L0090  b.ls     L0191
L0091  add      x0, x20, #0x48
L0092  mov      x1, xzr
L0093  bl       FP::AsInt
L0094  ldr      x8, [x19, #0x18]
L0095  str      w0, [x19, #0x4c]
L0096  cbz      x8, L0190
L0097  ldr      x8, [x8, #0x18]
L0098  cbz      x8, L0190
L0099  ldr      w9, [x8, #0x18]
L0100  cmp      w9, #6
L0101  b.ls     L0191
L0102  ldr      x20, [x8, #0x50]
L0103  mov      w0, #0x2710
L0104  mov      x1, xzr
L0105  bl       FP::op_Implicit
L0106  mov      x1, x0
L0107  mov      x0, x20
L0108  mov      x2, xzr
L0109  bl       FP::op_Division
L0110  ldr      x8, [x19, #0x18]
L0111  str      x0, [x19, #0x50]
L0112  cbz      x8, L0190
L0113  ldr      x8, [x8, #0x18]
L0114  cbz      x8, L0190
L0115  ldr      w9, [x8, #0x18]
L0116  cmp      w9, #7
L0117  b.ls     L0191
L0118  ldr      x20, [x8, #0x58]
L0119  mov      w0, #0x2710
L0120  mov      x1, xzr
L0121  bl       FP::op_Implicit
L0122  mov      x1, x0
L0123  mov      x0, x20
L0124  mov      x2, xzr
L0125  bl       FP::op_Division
L0126  ldr      x8, [x19, #0x18]
L0127  str      x0, [x19, #0x58]
L0128  cbz      x8, L0190
L0129  ldr      x20, [x8, #0x18]
L0130  cbz      x20, L0190
L0131  ldr      w8, [x20, #0x18]
L0132  cmp      w8, #0xb
L0133  b.lt     L0167
L0134  ldr      x0, [x21]
L0135  ldr      w8, [x0, #0xe0]
L0136  cbnz     w8, L0141
L0137  bl       ext_00016
L0138  ldr      w8, [x20, #0x18]
L0139  cmp      w8, #8
L0140  b.ls     L0191
L0141  add      x0, x20, #0x60
L0142  mov      x1, xzr
L0143  bl       FP::AsInt
L0144  ldr      x8, [x19, #0x18]
L0145  str      w0, [x19, #0x60]
L0146  cbz      x8, L0190
L0147  ldr      x8, [x8, #0x18]
L0148  cbz      x8, L0190
L0149  ldr      w9, [x8, #0x18]
L0150  cmp      w9, #9
L0151  b.ls     L0191
L0152  add      x0, x8, #0x68
L0153  mov      x1, xzr
L0154  bl       FP::AsInt
L0155  ldr      x8, [x19, #0x18]
L0156  str      w0, [x19, #0x64]
L0157  cbz      x8, L0190
L0158  ldr      x8, [x8, #0x18]
L0159  cbz      x8, L0190
L0160  ldr      w9, [x8, #0x18]
L0161  cmp      w9, #0xa
L0162  b.ls     L0191
L0163  add      x0, x8, #0x70
L0164  mov      x1, xzr
L0165  bl       FP::AsInt
L0166  str      w0, [x19, #0x68]
L0167  ldr      x8, [x19, #0x20]
L0168  cbz      x8, L0190
L0169  ldr      x8, [x8, #0x10]
L0170  cbz      x8, L0190
L0171  adrp     x9, ext_00001
L0172  ldr      x9, [x9, #0x980]
L0173  adrp     x21, ext_00184
L0174  ldr      x20, [x8, #0x40]
L0175  ldr      x0, [x9]
L0176  ldr      x21, [x21, #0xc78]
L0177  bl       ext_00004
L0178  ldr      x2, [x21]
L0179  mov      x1, x19
L0180  mov      x3, xzr
L0181  mov      x21, x0
L0182  bl       ext_00028
L0183  cbz      x20, L0190
L0184  ldp      x19, x30, [sp, #0x10]
L0185  mov      x0, x20
L0186  mov      x1, x21
L0187  mov      x2, xzr
L0188  ldp      x21, x20, [sp], #0x20
L0189  b        ActorEntityMgr::add_OnActorDieAction
L0190  bl       ext_00011
L0191  bl       ext_00012

; 98752  BuffFuncContinuousDamage::IsValidTarget(target)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x1
L0003  mov      x20, x0
L0004  mov      x0, x1
L0005  mov      x1, xzr
L0006  mov      x2, xzr
L0007  bl       ActorEntity::op_Equality
L0008  tbz      w0, #0, L0011
L0009  mov      w0, wzr
L0010  b        L0034
L0011  ldr      w8, [x20, #0x38]
L0012  cmp      w8, #2
L0013  b.ne     L0022
L0014  cbz      x19, L0037
L0015  ldr      x8, [x19]
L0016  mov      x0, x19
L0017  ldr      x9, [x8, #0x248]
L0018  ldr      x1, [x8, #0x250]
L0019  blr      x9
L0020  tbz      w0, #0, L0009
L0021  ldr      w8, [x20, #0x38]
L0022  cmp      w8, #3
L0023  b.ne     L0033
L0024  cbz      x19, L0037
L0025  mov      x0, x19
L0026  mov      x1, xzr
L0027  bl       ActorEntity::get_IsHero
L0028  tbnz     w0, #0, L0033
L0029  mov      x0, x19
L0030  mov      x1, xzr
L0031  bl       ActorEntity::get_IsWarPartner
L0032  tbz      w0, #0, L0009
L0033  mov      w0, #1
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldr      x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 98753  BuffFuncContinuousDamage::GetAttrReviseValue(target, includeCurrentHit)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xce2]
L0006  mov      w20, w2
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x3c8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xce2]
L0018  str      wzr, [sp, #0xc]
L0019  adrp     x23, ext_00001
L0020  ldr      w8, [x19, #0x4c]
L0021  ldr      x23, [x23, #0x698]
L0022  cbz      w8, L0063
L0023  mov      x0, x19
L0024  mov      x1, x21
L0025  bl       BuffFuncContinuousDamage::IsValidTarget
L0026  tbz      w0, #0, L0063
L0027  str      wzr, [sp, #0xc]
L0028  cbz      x21, L0077
L0029  ldr      x22, [x19, #0x70]
L0030  mov      x0, x21
L0031  mov      x1, xzr
L0032  bl       ActorEntity::get_ActorID
L0033  cbz      x22, L0077
L0034  adrp     x8, ext_00202
L0035  ldr      x8, [x8, #0x3c8]
L0036  mov      w1, w0
L0037  add      x2, sp, #0xc
L0038  mov      x0, x22
L0039  ldr      x3, [x8]
L0040  bl       ext_00231
L0041  ldr      w21, [sp, #0xc]
L0042  tbz      w20, #0, L0046
L0043  add      w21, w21, #1
L0044  str      w21, [sp, #0xc]
L0045  b        L0047
L0046  cbz      w21, L0063
L0047  ldr      x0, [x23]
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0051
L0050  bl       ext_00016
L0051  mov      w0, w21
L0052  mov      x1, xzr
L0053  bl       FP::op_Implicit
L0054  ldr      x1, [x19, #0x50]
L0055  mov      x2, xzr
L0056  bl       FP::op_Multiply
L0057  ldr      x1, [x19, #0x58]!
L0058  mov      x2, xzr
L0059  mov      x20, x0
L0060  bl       FP::op_GreaterThan
L0061  tbnz     w0, #0, L0070
L0062  b        L0071
L0063  ldr      x0, [x23]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0068
L0066  bl       ext_00016
L0067  ldr      x0, [x23]
L0068  ldr      x8, [x0, #0xb8]
L0069  add      x19, x8, #0x30
L0070  ldr      x20, [x19]
L0071  mov      x0, x20
L0072  ldp      x19, x30, [sp, #0x30]
L0073  ldp      x21, x20, [sp, #0x20]
L0074  ldp      x23, x22, [sp, #0x10]
L0075  add      sp, sp, #0x40
L0076  ret
L0077  bl       ext_00011

; 98754  BuffFuncContinuousDamage::ProcessDamage(target, damageInfo)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xce3]
L0006  mov      x19, x2
L0007  mov      x21, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x428]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x3c8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xc80]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xa50]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00023
L0023  ldr      x0, [x0, #0x40]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xe20]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x22, #0xce3]
L0030  mov      x0, x20
L0031  mov      x1, x21
L0032  str      wzr, [sp, #0xc]
L0033  bl       BuffFuncContinuousDamage::IsValidTarget
L0034  tbz      w0, #0, L0189
L0035  str      wzr, [sp, #0xc]
L0036  cbz      x21, L0194
L0037  ldr      x22, [x20, #0x70]
L0038  mov      x0, x21
L0039  mov      x1, xzr
L0040  bl       ActorEntity::get_ActorID
L0041  cbz      x22, L0194
L0042  adrp     x8, ext_00202
L0043  ldr      x8, [x8, #0x3c8]
L0044  mov      w1, w0
L0045  add      x2, sp, #0xc
L0046  mov      x0, x22
L0047  ldr      x3, [x8]
L0048  bl       ext_00231
L0049  tbz      w0, #0, L0065
L0050  ldr      x22, [x20, #0x70]
L0051  mov      x0, x21
L0052  mov      x1, xzr
L0053  bl       ActorEntity::get_ActorID
L0054  ldr      w8, [sp, #0xc]
L0055  add      w2, w8, #1
L0056  str      w2, [sp, #0xc]
L0057  cbz      x22, L0194
L0058  adrp     x8, ext_00184
L0059  ldr      x8, [x8, #0xc80]
L0060  mov      w1, w0
L0061  mov      x0, x22
L0062  ldr      x3, [x8]
L0063  bl       ext_00232
L0064  b        L0079
L0065  mov      w8, #1
L0066  str      w8, [sp, #0xc]
L0067  ldr      x22, [x20, #0x70]
L0068  mov      x0, x21
L0069  mov      x1, xzr
L0070  bl       ActorEntity::get_ActorID
L0071  cbz      x22, L0194
L0072  adrp     x8, ext_00202
L0073  ldr      x8, [x8, #0x428]
L0074  ldr      w2, [sp, #0xc]
L0075  mov      w1, w0
L0076  mov      x0, x22
L0077  ldr      x3, [x8]
L0078  bl       ext_00233
L0079  ldr      w9, [x20, #0x60]
L0080  ldr      w8, [sp, #0xc]
L0081  cmp      w9, #1
L0082  b.lt     L0109
L0083  sdiv     w22, w8, w9
L0084  msub     w8, w22, w9, w8
L0085  cbnz     w8, L0110
L0086  ldr      w1, [x20, #0x64]
L0087  cbz      w1, L0097
L0088  ldr      x0, [x21, #0xa0]
L0089  cbz      x0, L0194
L0090  ldr      x2, [x20, #0x20]
L0091  mov      w3, wzr
L0092  mov      w4, wzr
L0093  mov      w5, wzr
L0094  mov      w6, wzr
L0095  mov      x7, xzr
L0096  bl       BuffManger::AddBuff
L0097  ldr      w1, [x20, #0x68]
L0098  cbz      w1, L0110
L0099  ldr      x0, [x21, #0xa0]
L0100  cbz      x0, L0194
L0101  ldr      x2, [x20, #0x20]
L0102  mov      w3, wzr
L0103  mov      w4, wzr
L0104  mov      w5, wzr
L0105  mov      w6, wzr
L0106  mov      x7, xzr
L0107  bl       BuffManger::AddBuff
L0108  b        L0110
L0109  mov      w22, w8
L0110  ldr      w8, [x20, #0x3c]
L0111  ldr      w1, [x20, #0x44]
L0112  mul      w22, w8, w22
L0113  cbz      w1, L0154
L0114  ldr      w8, [x20, #0x40]
L0115  cmp      w22, w8
L0116  b.lt     L0154
L0117  ldr      x0, [x21, #0xa0]
L0118  cbz      x0, L0194
L0119  ldr      x2, [x20, #0x20]
L0120  adrp     x23, ext_00001
L0121  ldr      x23, [x23, #0xe20]
L0122  mov      w3, wzr
L0123  mov      w4, wzr
L0124  mov      w5, wzr
L0125  mov      w6, wzr
L0126  mov      x7, xzr
L0127  bl       BuffManger::AddBuff
L0128  ldr      x8, [x21]
L0129  ldr      x9, [x23]
L0130  ldrb     w11, [x8, #0x130]
L0131  ldrb     w10, [x9, #0x130]
L0132  cmp      w11, w10
L0133  b.lo     L0154
L0134  ldr      x11, [x8, #0xc8]
L0135  add      x10, x11, x10, lsl #3
L0136  ldur     x10, [x10, #-8]
L0137  cmp      x10, x9
L0138  b.ne     L0154
L0139  ldr      x9, [x8, #0x258]
L0140  ldr      x1, [x8, #0x260]
L0141  mov      x0, x21
L0142  blr      x9
L0143  tbz      w0, #0, L0154
L0144  ldr      x0, [x21, #0xa0]
L0145  cbz      x0, L0194
L0146  ldr      x2, [x20, #0x20]
L0147  ldr      w1, [x20, #0x48]
L0148  mov      w3, wzr
L0149  mov      w4, wzr
L0150  mov      w5, wzr
L0151  mov      w6, wzr
L0152  mov      x7, xzr
L0153  bl       BuffManger::AddBuff
L0154  adrp     x8, ext_00023
L0155  ldr      x8, [x8, #0x40]
L0156  ldr      w20, [x20, #0x40]
L0157  ldr      x0, [x8]
L0158  ldr      w8, [x0, #0xe0]
L0159  cbnz     w8, L0161
L0160  bl       ext_00016
L0161  mov      w0, w22
L0162  mov      w1, w20
L0163  mov      x2, xzr
L0164  bl       ext_00226
L0165  cbz      x19, L0194
L0166  adrp     x8, ext_00001
L0167  ldr      x8, [x8, #0xa50]
L0168  mov      w20, w0
L0169  ldp      x22, x21, [x19, #0x10]
L0170  ldr      x0, [x8]
L0171  ldr      w8, [x0, #0xe0]
L0172  cbnz     w8, L0174
L0173  bl       ext_00016
L0174  mov      x0, x22
L0175  mov      x1, x21
L0176  mov      w2, w20
L0177  mov      x3, xzr
L0178  bl       Int128::op_Multiply
L0179  mov      w2, #0x2710
L0180  mov      x3, xzr
L0181  bl       Int128::op_Division
L0182  mov      x2, x0
L0183  ldp      x0, x8, [x19, #0x10]
L0184  mov      x3, x1
L0185  mov      x4, xzr
L0186  mov      x1, x8
L0187  bl       Int128::op_Addition
L0188  stp      x0, x1, [x19, #0x10]
L0189  ldp      x19, x30, [sp, #0x30]
L0190  ldp      x21, x20, [sp, #0x20]
L0191  ldp      x23, x22, [sp, #0x10]
L0192  add      sp, sp, #0x40
L0193  ret
L0194  bl       ext_00011

; 98755  BuffFuncContinuousDamage::ProcessCritRatio(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xce4]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x22, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xce4]
L0014  ldr      w8, [x22, #0x4c]
L0015  cmp      w8, #1
L0016  b.ne     L0035
L0017  adrp     x23, ext_00001
L0018  ldr      x21, [x19]
L0019  ldr      x23, [x23, #0x698]
L0020  mov      w2, #1
L0021  mov      x0, x22
L0022  mov      x1, x20
L0023  bl       BuffFuncContinuousDamage::GetAttrReviseValue
L0024  ldr      x8, [x23]
L0025  mov      x20, x0
L0026  ldr      w9, [x8, #0xe0]
L0027  cbnz     w9, L0030
L0028  mov      x0, x8
L0029  bl       ext_00016
L0030  mov      x0, x21
L0031  mov      x1, x20
L0032  mov      x2, xzr
L0033  bl       FP::op_Addition
L0034  str      x0, [x19]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  ret

; 98756  BuffFuncContinuousDamage::ProcessCritDamage(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xce5]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x22, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xce5]
L0014  ldr      w8, [x22, #0x4c]
L0015  cmp      w8, #2
L0016  b.ne     L0035
L0017  adrp     x23, ext_00001
L0018  ldr      x21, [x19]
L0019  ldr      x23, [x23, #0x698]
L0020  mov      w2, #1
L0021  mov      x0, x22
L0022  mov      x1, x20
L0023  bl       BuffFuncContinuousDamage::GetAttrReviseValue
L0024  ldr      x8, [x23]
L0025  mov      x20, x0
L0026  ldr      w9, [x8, #0xe0]
L0027  cbnz     w9, L0030
L0028  mov      x0, x8
L0029  bl       ext_00016
L0030  mov      x0, x21
L0031  mov      x1, x20
L0032  mov      x2, xzr
L0033  bl       FP::op_Addition
L0034  str      x0, [x19]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  ret

; 98757  BuffFuncContinuousDamage::ProcessProfoundMeaningRatio(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xce6]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x22, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xce6]
L0014  ldr      w8, [x22, #0x4c]
L0015  cmp      w8, #3
L0016  b.ne     L0035
L0017  adrp     x23, ext_00001
L0018  ldr      x21, [x19]
L0019  ldr      x23, [x23, #0x698]
L0020  mov      w2, #1
L0021  mov      x0, x22
L0022  mov      x1, x20
L0023  bl       BuffFuncContinuousDamage::GetAttrReviseValue
L0024  ldr      x8, [x23]
L0025  mov      x20, x0
L0026  ldr      w9, [x8, #0xe0]
L0027  cbnz     w9, L0030
L0028  mov      x0, x8
L0029  bl       ext_00016
L0030  mov      x0, x21
L0031  mov      x1, x20
L0032  mov      x2, xzr
L0033  bl       FP::op_Addition
L0034  str      x0, [x19]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  ret

; 98758  BuffFuncContinuousDamage::ProcessCollateralDamage(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xce7]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x22, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xce7]
L0014  ldr      w8, [x22, #0x4c]
L0015  cmp      w8, #4
L0016  b.ne     L0035
L0017  adrp     x23, ext_00001
L0018  ldr      x21, [x19]
L0019  ldr      x23, [x23, #0x698]
L0020  mov      x0, x22
L0021  mov      x1, x20
L0022  mov      w2, wzr
L0023  bl       BuffFuncContinuousDamage::GetAttrReviseValue
L0024  ldr      x8, [x23]
L0025  mov      x20, x0
L0026  ldr      w9, [x8, #0xe0]
L0027  cbnz     w9, L0030
L0028  mov      x0, x8
L0029  bl       ext_00016
L0030  mov      x0, x21
L0031  mov      x1, x20
L0032  mov      x2, xzr
L0033  bl       FP::op_Addition
L0034  str      x0, [x19]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  ret

; 98759  BuffFuncContinuousDamage::ProcessDamageAdditiveRate(target, ratio)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xce8]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x22, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xce8]
L0014  ldr      w8, [x22, #0x4c]
L0015  cmp      w8, #5
L0016  b.ne     L0035
L0017  adrp     x23, ext_00001
L0018  ldr      x21, [x19]
L0019  ldr      x23, [x23, #0x698]
L0020  mov      w2, #1
L0021  mov      x0, x22
L0022  mov      x1, x20
L0023  bl       BuffFuncContinuousDamage::GetAttrReviseValue
L0024  ldr      x8, [x23]
L0025  mov      x20, x0
L0026  ldr      w9, [x8, #0xe0]
L0027  cbnz     w9, L0030
L0028  mov      x0, x8
L0029  bl       ext_00016
L0030  mov      x0, x21
L0031  mov      x1, x20
L0032  mov      x2, xzr
L0033  bl       FP::op_Addition
L0034  str      x0, [x19]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  ret

; 98760  BuffFuncContinuousDamage::OnActorDie(actor)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xce9]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0xc88]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xce9]
L0012  cbz      x19, L0026
L0013  ldr      x20, [x20, #0x70]
L0014  mov      x0, x19
L0015  mov      x1, xzr
L0016  bl       ActorEntity::get_ActorID
L0017  cbz      x20, L0026
L0018  adrp     x8, ext_00184
L0019  ldr      x8, [x8, #0xc88]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  mov      w1, w0
L0022  mov      x0, x20
L0023  ldr      x2, [x8]
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        ext_00234
L0026  bl       ext_00011

; 98761  BuffFuncContinuousDamage::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcea]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x980]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xc78]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xcea]
L0014  ldr      x8, [x19, #0x20]
L0015  cbz      x8, L0037
L0016  ldr      x8, [x8, #0x10]
L0017  cbz      x8, L0037
L0018  adrp     x9, ext_00001
L0019  ldr      x9, [x9, #0x980]
L0020  adrp     x21, ext_00184
L0021  ldr      x20, [x8, #0x40]
L0022  ldr      x0, [x9]
L0023  ldr      x21, [x21, #0xc78]
L0024  bl       ext_00004
L0025  ldr      x2, [x21]
L0026  mov      x1, x19
L0027  mov      x3, xzr
L0028  mov      x21, x0
L0029  bl       ext_00028
L0030  cbz      x20, L0037
L0031  ldp      x19, x30, [sp, #0x10]
L0032  mov      x0, x20
L0033  mov      x1, x21
L0034  mov      x2, xzr
L0035  ldp      x21, x20, [sp], #0x20
L0036  b        ActorEntityMgr::remove_OnActorDieAction
L0037  bl       ext_00011

; 98762  BuffFuncContinuousDamage::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00202
L0005  adrp     x20, ext_00202
L0006  ldrb     w8, [x21, #0xceb]
L0007  ldr      x22, [x22, #0x2c0]
L0008  ldr      x20, [x20, #0x2c8]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x2c8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x2c0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xceb]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00235
L0024  str      x20, [x19, #0x70]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        BuffBaseFunc::.ctor
