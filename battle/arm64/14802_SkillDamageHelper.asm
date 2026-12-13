; 99834  SkillDamageHelper::get_Context()
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 99835  SkillDamageHelper::.ctor(context)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x25, ext_00184
L0006  adrp     x24, ext_00001
L0007  adrp     x23, ext_00184
L0008  adrp     x22, ext_00001
L0009  ldrb     w8, [x21, #0xf83]
L0010  ldr      x25, [x25, #0x950]
L0011  ldr      x24, [x24, #0x7b0]
L0012  ldr      x23, [x23, #0x988]
L0013  ldr      x22, [x22, #0x9b8]
L0014  mov      x19, x1
L0015  mov      x20, x0
L0016  tbnz     w8, #0, L0034
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x950]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x698]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x9b8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0x7b0]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00184
L0030  ldr      x0, [x0, #0x988]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x21, #0xf83]
L0034  ldr      x0, [x25]
L0035  bl       ext_00004
L0036  mov      x21, x0
L0037  bl       DamageInfo::.ctor
L0038  str      x21, [x20, #0x18]
L0039  ldr      x0, [x24]
L0040  bl       ext_00004
L0041  mov      x1, xzr
L0042  mov      x21, x0
L0043  bl       SkillImpactData::.ctor
L0044  str      x21, [x20, #0x20]
L0045  ldr      x0, [x23]
L0046  bl       ext_00004
L0047  mov      x1, xzr
L0048  mov      x21, x0
L0049  bl       SkillImpactSource::.ctor
L0050  str      x21, [x20, #0x28]
L0051  ldr      x0, [x22]
L0052  bl       ext_00030
L0053  cbz      x0, L0110
L0054  mov      w1, #0xe1
L0055  mov      x2, xzr
L0056  bl       ParamConfigMgr::GetIntParam
L0057  str      w0, [x20, #0x34]
L0058  ldr      x0, [x22]
L0059  bl       ext_00030
L0060  cbz      x0, L0110
L0061  mov      w1, #0xe2
L0062  mov      x2, xzr
L0063  bl       ParamConfigMgr::GetIntParam
L0064  str      w0, [x20, #0x38]
L0065  ldr      x0, [x22]
L0066  bl       ext_00030
L0067  cbz      x0, L0110
L0068  mov      w1, #0xe3
L0069  mov      x2, xzr
L0070  bl       ParamConfigMgr::GetIntParam
L0071  str      w0, [x20, #0x3c]
L0072  ldr      x0, [x22]
L0073  bl       ext_00030
L0074  cbz      x0, L0110
L0075  mov      w1, #0xe4
L0076  mov      x2, xzr
L0077  bl       ParamConfigMgr::GetFloatParam
L0078  str      x0, [x20, #0x40]
L0079  ldr      x0, [x22]
L0080  bl       ext_00030
L0081  cbz      x0, L0110
L0082  adrp     x21, ext_00001
L0083  ldr      x21, [x21, #0x698]
L0084  mov      w1, #0x22a
L0085  mov      x2, xzr
L0086  bl       ParamConfigMgr::GetFloatParam
L0087  str      x0, [x20, #0x48]
L0088  ldr      x0, [x21]
L0089  ldr      w8, [x0, #0xe0]
L0090  cbnz     w8, L0092
L0091  bl       ext_00016
L0092  mov      w0, #5
L0093  mov      x1, xzr
L0094  bl       FP::op_Implicit
L0095  ldr      x8, [x21]
L0096  mov      x2, xzr
L0097  ldr      x8, [x8, #0xb8]
L0098  ldr      x1, [x8, #0x50]
L0099  bl       FP::op_Multiply
L0100  str      x0, [x20, #0x50]
L0101  mov      x0, x20
L0102  mov      x1, xzr
L0103  bl       ext_00015
L0104  str      x19, [x20, #0x10]
L0105  ldp      x19, x30, [sp, #0x30]
L0106  ldp      x21, x20, [sp, #0x20]
L0107  ldp      x23, x22, [sp, #0x10]
L0108  ldp      x25, x24, [sp], #0x40
L0109  ret
L0110  bl       ext_00011

; 99836  SkillDamageHelper::SourceActorCanDamage(sourceActor, damageParam)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x2
L0002  mov      x0, x1
L0003  mov      x1, xzr
L0004  mov      x2, xzr
L0005  bl       ActorEntity::op_Equality
L0006  tbz      w0, #0, L0012
L0007  cbz      x19, L0014
L0008  ldrb     w8, [x19, #0x10]
L0009  cmp      w8, #0
L0010  cset     w0, ne
L0011  b        L0015
L0012  mov      w0, #1
L0013  b        L0015
L0014  mov      w0, wzr
L0015  ldp      x19, x30, [sp], #0x10
L0016  ret

; 99837  SkillDamageHelper::CalWeaponDamage(hitInfo, info, ratio, damageAttr, isMustProfoundMeaning, damageParam)
L0000  sub      sp, sp, #0x70
L0001  str      x26, [sp, #0x20]
L0002  stp      x25, x24, [sp, #0x30]
L0003  stp      x23, x22, [sp, #0x40]
L0004  stp      x21, x20, [sp, #0x50]
L0005  stp      x19, x30, [sp, #0x60]
L0006  adrp     x26, ext_00000
L0007  ldrb     w8, [x26, #0xf84]
L0008  mov      x24, x6
L0009  mov      w25, w5
L0010  mov      x21, x4
L0011  mov      x23, x3
L0012  mov      x19, x2
L0013  mov      x20, x1
L0014  mov      x22, x0
L0015  tbnz     w8, #0, L0024
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xa50]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x26, #0xf84]
L0024  cbz      x19, L0127
L0025  mov      x0, x19
L0026  and      w25, w25, #1
L0027  bl       DamageInfo::Reset
L0028  strb     w25, [x19, #0x24]
L0029  cbz      x24, L0032
L0030  ldr      x8, [x24, #0x18]
L0031  str      x8, [x19, #0x80]
L0032  cbz      x20, L0127
L0033  ldp      x0, x25, [x20, #0x18]
L0034  mov      x1, xzr
L0035  mov      x2, xzr
L0036  bl       ActorEntity::op_Equality
L0037  tbz      w0, #0, L0041
L0038  cbz      x24, L0120
L0039  ldrb     w8, [x24, #0x10]
L0040  cbz      w8, L0120
L0041  mov      x0, x25
L0042  mov      x1, xzr
L0043  mov      x2, xzr
L0044  bl       ActorEntity::op_Equality
L0045  tbnz     w0, #0, L0120
L0046  ldr      w8, [x20, #0x10]
L0047  adrp     x26, ext_00001
L0048  mov      x3, x19
L0049  str      w8, [x19, #0xa0]
L0050  ldp      x1, x2, [x20, #0x18]
L0051  ldr      x26, [x26, #0x698]
L0052  bl       SkillDamageHelper::GetGlobalAttrRatio
L0053  ldr      x8, [x26]
L0054  mov      x24, x0
L0055  ldr      w9, [x8, #0xe0]
L0056  cbnz     w9, L0059
L0057  mov      x0, x8
L0058  bl       ext_00016
L0059  mov      x0, x23
L0060  mov      x1, x24
L0061  mov      x2, xzr
L0062  bl       FP::op_Multiply
L0063  cbz      x21, L0127
L0064  ldr      w8, [x21, #0x10]
L0065  adrp     x25, ext_00001
L0066  ldr      x25, [x25, #0xa50]
L0067  mov      x23, x0
L0068  cmp      w8, #4
L0069  b.eq     L0082
L0070  cmp      w8, #3
L0071  b.eq     L0082
L0072  cmp      w8, #1
L0073  b.ne     L0120
L0074  ldp      x1, x2, [x20, #0x18]
L0075  ldr      x6, [x21, #0x18]
L0076  mov      x0, x22
L0077  mov      x3, x20
L0078  mov      x4, x19
L0079  mov      x5, x23
L0080  bl       SkillDamageHelper::DoCalcWeaponDamage
L0081  b        L0120
L0082  ldr      x0, [x26]
L0083  ldr      x22, [x21, #0x18]
L0084  ldr      w8, [x0, #0xe0]
L0085  cbnz     w8, L0087
L0086  bl       ext_00016
L0087  mov      x0, x23
L0088  mov      x1, x22
L0089  mov      x2, xzr
L0090  bl       FP::op_Multiply
L0091  ldr      x8, [x21, #0x20]
L0092  ldr      x23, [x20, #0x20]
L0093  mov      x22, x0
L0094  mov      x1, xzr
L0095  mov      x0, x8
L0096  bl       FP::op_Explicit
L0097  mov      x1, xzr
L0098  bl       FP::op_Implicit
L0099  mov      x24, x0
L0100  add      x0, x21, #0x28
L0101  mov      x1, xzr
L0102  bl       FP::AsLong
L0103  ldr      x8, [x25]
L0104  mov      x21, x0
L0105  ldr      w9, [x8, #0xe0]
L0106  cbnz     w9, L0109
L0107  mov      x0, x8
L0108  bl       ext_00016
L0109  mov      x0, x21
L0110  mov      x1, xzr
L0111  bl       Int128::op_Implicit
L0112  mov      x2, x23
L0113  mov      x3, x20
L0114  mov      x4, x19
L0115  mov      w5, wzr
L0116  mov      x6, x22
L0117  mov      x7, x24
L0118  stp      x0, x1, [sp]
L0119  bl       SkillDamageHelper::DoCalcWeaponDamageWithPercent
L0120  ldp      x19, x30, [sp, #0x60]
L0121  ldp      x21, x20, [sp, #0x50]
L0122  ldp      x23, x22, [sp, #0x40]
L0123  ldp      x25, x24, [sp, #0x30]
L0124  ldr      x26, [sp, #0x20]
L0125  add      sp, sp, #0x70
L0126  ret
L0127  bl       ext_00011

; 99838  SkillDamageHelper::GetGlobalAttrRatio(sourceActor, targetActor, info)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  adrp     x24, ext_00001
L0006  ldrb     w8, [x22, #0xf85]
L0007  ldr      x24, [x24, #0x698]
L0008  mov      x20, x3
L0009  mov      x19, x2
L0010  mov      x21, x1
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xf85]
L0017  ldr      x0, [x24]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0022
L0020  bl       ext_00016
L0021  ldr      x0, [x24]
L0022  cbz      x21, L0125
L0023  ldr      x8, [x21, #0x188]
L0024  cbz      x8, L0125
L0025  ldr      x22, [x8, #0x40]
L0026  cbz      x22, L0114
L0027  mov      x0, x22
L0028  mov      x1, x19
L0029  mov      x2, xzr
L0030  bl       BattleGlobalAttrData::GetRatioByTarget
L0031  ldr      x8, [x24]
L0032  mov      x21, x0
L0033  ldr      w9, [x8, #0xe0]
L0034  cbnz     w9, L0037
L0035  mov      x0, x8
L0036  bl       ext_00016
L0037  mov      w0, wzr
L0038  mov      x1, xzr
L0039  bl       FP::op_Implicit
L0040  mov      x1, x0
L0041  mov      x0, x21
L0042  mov      x2, xzr
L0043  bl       FP::op_GreaterThan
L0044  tbz      w0, #0, L0048
L0045  cbz      x20, L0125
L0046  mov      w8, #0x65
L0047  str      w8, [x20, #0x54]
L0048  mov      x0, x22
L0049  mov      x1, x19
L0050  mov      x2, xzr
L0051  bl       BattleGlobalAttrData::GetHPPercentByTarget
L0052  mov      x23, x0
L0053  mov      x0, x22
L0054  mov      x1, x19
L0055  mov      x2, xzr
L0056  bl       BattleGlobalAttrData::GetDistanceHuntRatio
L0057  mov      x20, x0
L0058  mov      x0, x22
L0059  mov      x1, x19
L0060  mov      x2, xzr
L0061  bl       BattleGlobalAttrData::GetNearHuntRatio
L0062  ldr      x8, [x24]
L0063  mov      x19, x0
L0064  ldr      w9, [x8, #0xe0]
L0065  cbnz     w9, L0069
L0066  mov      x0, x8
L0067  bl       ext_00016
L0068  ldr      x8, [x24]
L0069  ldr      x8, [x8, #0xb8]
L0070  mov      x1, x21
L0071  mov      x2, xzr
L0072  ldr      x0, [x8, #0x18]
L0073  bl       FP::op_Addition
L0074  ldr      x8, [x24]
L0075  mov      x21, x0
L0076  mov      x1, x23
L0077  mov      x2, xzr
L0078  ldr      x8, [x8, #0xb8]
L0079  ldr      x8, [x8, #0x18]
L0080  mov      x0, x8
L0081  bl       FP::op_Addition
L0082  mov      x1, x0
L0083  mov      x0, x21
L0084  mov      x2, xzr
L0085  bl       FP::op_Multiply
L0086  ldr      x8, [x24]
L0087  mov      x21, x0
L0088  mov      x1, x20
L0089  mov      x2, xzr
L0090  ldr      x8, [x8, #0xb8]
L0091  ldr      x8, [x8, #0x18]
L0092  mov      x0, x8
L0093  bl       FP::op_Addition
L0094  mov      x1, x0
L0095  mov      x0, x21
L0096  mov      x2, xzr
L0097  bl       FP::op_Multiply
L0098  ldr      x8, [x24]
L0099  mov      x20, x0
L0100  mov      x1, x19
L0101  mov      x2, xzr
L0102  ldr      x8, [x8, #0xb8]
L0103  ldr      x8, [x8, #0x18]
L0104  mov      x0, x8
L0105  bl       FP::op_Addition
L0106  mov      x1, x0
L0107  mov      x0, x20
L0108  ldp      x19, x30, [sp, #0x30]
L0109  ldp      x21, x20, [sp, #0x20]
L0110  ldp      x23, x22, [sp, #0x10]
L0111  mov      x2, xzr
L0112  ldr      x24, [sp], #0x40
L0113  b        FP::op_Multiply
L0114  ldr      w8, [x0, #0xe0]
L0115  cbnz     w8, L0118
L0116  bl       ext_00016
L0117  ldr      x0, [x24]
L0118  ldr      x8, [x0, #0xb8]
L0119  ldp      x19, x30, [sp, #0x30]
L0120  ldp      x21, x20, [sp, #0x20]
L0121  ldp      x23, x22, [sp, #0x10]
L0122  ldr      x0, [x8, #0x18]
L0123  ldr      x24, [sp], #0x40
L0124  ret
L0125  bl       ext_00011

; 99839  SkillDamageHelper::DoCalcWeaponDamage(sourceActor, targetActor, hitInfo, info, addRatio, param1, param2, param3)
L0000  sub      sp, sp, #0xc0
L0001  stp      x28, x27, [sp, #0x60]
L0002  stp      x26, x25, [sp, #0x70]
L0003  stp      x24, x23, [sp, #0x80]
L0004  stp      x22, x21, [sp, #0x90]
L0005  stp      x20, x19, [sp, #0xa0]
L0006  stp      x29, x30, [sp, #0xb0]
L0007  str      x3, [sp, #0x18]
L0008  adrp     x21, ext_00000
L0009  adrp     x20, ext_00001
L0010  ldrb     w8, [x21, #0xf86]
L0011  ldr      x20, [x20, #0xdf0]
L0012  mov      x29, x6
L0013  mov      x28, x5
L0014  mov      x19, x4
L0015  mov      x25, x2
L0016  mov      x22, x1
L0017  mov      x26, x0
L0018  tbnz     w8, #0, L0042
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x698]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xc40]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0x9b8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0x9c8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0xa50]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00001
L0035  ldr      x0, [x0, #0xdf0]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00001
L0038  ldr      x0, [x0, #0xaa0]
L0039  bl       ext_00002
L0040  mov      w8, #1
L0041  strb     w8, [x21, #0xf86]
L0042  ldr      x0, [x20]
L0043  stp      xzr, xzr, [sp, #0x50]
L0044  stp      xzr, xzr, [sp, #0x40]
L0045  stp      xzr, xzr, [sp, #0x30]
L0046  ldr      w8, [x0, #0xe0]
L0047  cbnz     w8, L0050
L0048  bl       ext_00016
L0049  ldr      x0, [x20]
L0050  cbz      x25, L1173
L0051  ldr      x8, [x25, #0x188]
L0052  cbz      x8, L1173
L0053  cbz      x19, L1173
L0054  ldr      x9, [x0, #0xb8]
L0055  ldr      x24, [x8, #0x28]
L0056  ldr      x23, [x9]
L0057  strb     wzr, [x19, #0x50]
L0058  ldr      x0, [x25, #0xa0]
L0059  cbz      x0, L1173
L0060  adrp     x20, ext_00001
L0061  ldr      x20, [x20, #0xa50]
L0062  mov      x1, xzr
L0063  bl       BuffManger::CanBeDamaged
L0064  tbz      w0, #0, L0276
L0065  cbz      x22, L1173
L0066  ldr      x8, [x22, #0x188]
L0067  cbz      x8, L1173
L0068  cbz      x23, L1173
L0069  ldr      x1, [x8, #0x28]
L0070  adrp     x21, ext_00001
L0071  ldr      x21, [x21, #0x698]
L0072  mov      x0, x23
L0073  mov      x2, xzr
L0074  bl       ActorAttrData::Set
L0075  ldr      x0, [x21]
L0076  ldr      w8, [x0, #0xe0]
L0077  cbnz     w8, L0079
L0078  bl       ext_00016
L0079  mov      w0, #1
L0080  mov      x1, xzr
L0081  stp      x26, x22, [sp, #0x20]
L0082  bl       FP::op_Implicit
L0083  ldr      x1, [x23, #0x60]
L0084  mov      x2, xzr
L0085  bl       FP::op_Addition
L0086  cbz      x24, L1173
L0087  ldr      x1, [x24, #0x68]
L0088  adrp     x21, ext_00001
L0089  ldr      x21, [x21, #0xaa0]
L0090  mov      x2, xzr
L0091  bl       FP::op_Subtraction
L0092  adrp     x8, ext_00001
L0093  ldr      x8, [x8, #0x698]
L0094  mov      x26, x0
L0095  mov      w0, #2
L0096  mov      x1, xzr
L0097  ldr      x8, [x8]
L0098  ldr      x8, [x8, #0xb8]
L0099  ldr      x22, [x8, #0x30]
L0100  bl       FP::op_Implicit
L0101  ldr      x8, [x21]
L0102  mov      x27, x0
L0103  ldr      w9, [x8, #0xe0]
L0104  cbnz     w9, L0107
L0105  mov      x0, x8
L0106  bl       ext_00016
L0107  mov      x0, x26
L0108  mov      x1, x22
L0109  mov      x2, x27
L0110  mov      x3, xzr
L0111  bl       TSMath::Clamp
L0112  ldr      x22, [sp, #0x20]
L0113  mov      x1, x0
L0114  mov      x0, x22
L0115  bl       SkillDamageHelper::TestRate
L0116  tbz      w0, #0, L0285
L0117  str      x28, [sp]
L0118  adrp     x8, ext_00001
L0119  ldr      x8, [x8, #0x698]
L0120  ldp      x28, x9, [x23, #0x10]
L0121  ldr      x0, [x8]
L0122  str      x9, [sp, #0x10]
L0123  ldr      w8, [x0, #0xe0]
L0124  cbnz     w8, L0126
L0125  bl       ext_00016
L0126  mov      w0, wzr
L0127  mov      x1, xzr
L0128  bl       FP::op_Implicit
L0129  mov      x1, x0
L0130  mov      x0, x29
L0131  mov      x2, xzr
L0132  bl       FP::op_Inequality
L0133  tbz      w0, #0, L0145
L0134  ldr      x0, [x20]
L0135  ldr      w8, [x0, #0xe0]
L0136  cbnz     w8, L0138
L0137  bl       ext_00016
L0138  ldr      x1, [sp, #0x10]
L0139  mov      x0, x28
L0140  mov      x2, x29
L0141  mov      x3, xzr
L0142  bl       Int128::op_Multiply
L0143  mov      x28, x0
L0144  str      x1, [sp, #0x10]
L0145  adrp     x8, ext_00001
L0146  ldr      x8, [x8, #0x698]
L0147  ldr      w20, [x23, #0x1e4]
L0148  ldr      w21, [x24, #0x1e8]
L0149  ldr      x29, [x22, #0x50]
L0150  ldr      x0, [x8]
L0151  ldr      w8, [x22, #0x3c]
L0152  add      w10, w21, w20
L0153  ldr      w9, [x0, #0xe0]
L0154  add      w22, w10, w8
L0155  cbnz     w9, L0157
L0156  bl       ext_00016
L0157  sub      w0, w20, w21
L0158  mov      x1, xzr
L0159  bl       FP::op_Implicit
L0160  mov      x26, x0
L0161  mov      w0, wzr
L0162  mov      x1, xzr
L0163  bl       FP::op_Implicit
L0164  adrp     x8, ext_00001
L0165  ldr      x8, [x8, #0xaa0]
L0166  mov      x27, x0
L0167  ldr      x8, [x8]
L0168  ldr      w9, [x8, #0xe0]
L0169  cbnz     w9, L0172
L0170  mov      x0, x8
L0171  bl       ext_00016
L0172  mov      x0, x26
L0173  mov      x1, x27
L0174  mov      x2, xzr
L0175  bl       TSMath::Max
L0176  mov      x26, x0
L0177  mov      w0, w22
L0178  mov      x1, xzr
L0179  bl       FP::op_Implicit
L0180  mov      x1, x0
L0181  mov      x0, x26
L0182  mov      x2, xzr
L0183  bl       FP::op_Division
L0184  mov      x1, x0
L0185  mov      x0, x29
L0186  mov      x2, xzr
L0187  bl       TSMath::Min
L0188  ldr      x8, [x23, #0x88]
L0189  mov      x1, x0
L0190  mov      x2, xzr
L0191  mov      x0, x8
L0192  bl       FP::op_Addition
L0193  ldr      x21, [sp, #0x28]
L0194  mov      x22, x0
L0195  str      x0, [sp, #0x58]
L0196  mov      x1, xzr
L0197  mov      x0, x21
L0198  mov      x2, xzr
L0199  bl       ActorEntity::op_Inequality
L0200  adrp     x20, ext_00001
L0201  adrp     x29, ext_00001
L0202  ldr      x20, [x20, #0xa50]
L0203  ldr      x29, [x29, #0x698]
L0204  ldr      x27, [sp, #0x20]
L0205  tbz      w0, #0, L0213
L0206  ldr      x0, [x21, #0xa0]
L0207  cbz      x0, L1173
L0208  add      x2, sp, #0x58
L0209  mov      x1, x25
L0210  mov      x3, xzr
L0211  bl       BuffManger::ProcessCritRatio
L0212  ldr      x22, [sp, #0x58]
L0213  mov      x0, x27
L0214  mov      x1, x22
L0215  bl       SkillDamageHelper::TestRate
L0216  tbz      w0, #0, L0298
L0217  ldr      x0, [x29]
L0218  ldr      x22, [x27, #0x40]
L0219  ldr      x26, [x23, #0x90]
L0220  ldr      w8, [x0, #0xe0]
L0221  cbnz     w8, L0223
L0222  bl       ext_00016
L0223  mov      x0, x22
L0224  mov      x1, x26
L0225  mov      x2, xzr
L0226  bl       FP::op_Addition
L0227  str      x0, [sp, #0x30]
L0228  ldr      x0, [x21, #0xa0]
L0229  cbz      x0, L1173
L0230  add      x2, sp, #0x30
L0231  mov      x1, x25
L0232  mov      x3, xzr
L0233  bl       BuffManger::ProcessCritDamage
L0234  ldr      x8, [x29]
L0235  ldr      x1, [sp, #0x30]
L0236  mov      x2, xzr
L0237  ldr      x8, [x8, #0xb8]
L0238  ldr      x22, [x8, #0x18]
L0239  mov      x0, x22
L0240  bl       FP::op_Addition
L0241  ldr      x1, [x24, #0xc0]
L0242  mov      x2, xzr
L0243  bl       FP::op_Subtraction
L0244  adrp     x8, ext_00001
L0245  ldr      x8, [x8, #0xaa0]
L0246  mov      x26, x0
L0247  ldr      x8, [x8]
L0248  ldr      w9, [x8, #0xe0]
L0249  cbnz     w9, L0252
L0250  mov      x0, x8
L0251  bl       ext_00016
L0252  mov      x0, x22
L0253  mov      x1, x26
L0254  mov      x2, xzr
L0255  bl       TSMath::Max
L0256  ldr      x8, [x20]
L0257  mov      x22, x0
L0258  ldr      w9, [x8, #0xe0]
L0259  cbnz     w9, L0262
L0260  mov      x0, x8
L0261  bl       ext_00016
L0262  ldr      x1, [sp, #0x10]
L0263  mov      x0, x28
L0264  mov      x2, x22
L0265  mov      x3, xzr
L0266  bl       Int128::op_Multiply
L0267  mov      w8, #1
L0268  strb     w8, [x19, #0x20]
L0269  mov      x26, x0
L0270  ldr      x0, [x21, #0xa0]
L0271  cbz      x0, L1173
L0272  mov      x28, x1
L0273  mov      x1, xzr
L0274  bl       BuffManger::ProcessOnCriticalClearBuff
L0275  b        L0300
L0276  ldr      x0, [x20]
L0277  ldr      w8, [x0, #0xe0]
L0278  cbnz     w8, L0280
L0279  bl       ext_00016
L0280  mov      w0, wzr
L0281  mov      x1, xzr
L0282  bl       Int128::op_Implicit
L0283  stp      x0, x1, [x19, #0x10]
L0284  b        L1147
L0285  ldr      x0, [x20]
L0286  ldr      w8, [x0, #0xe0]
L0287  cbnz     w8, L0289
L0288  bl       ext_00016
L0289  mov      w0, wzr
L0290  mov      x1, xzr
L0291  bl       Int128::op_Implicit
L0292  mov      w8, #1
L0293  mov      w9, #2
L0294  stp      x0, x1, [x19, #0x10]
L0295  strb     w8, [x19, #0x26]
L0296  str      w9, [x19, #0xa8]
L0297  b        L1147
L0298  mov      x26, x28
L0299  ldr      x28, [sp, #0x10]
L0300  ldr      x8, [x23, #0x1d0]
L0301  mov      x0, x21
L0302  mov      x1, xzr
L0303  mov      x2, xzr
L0304  str      x8, [sp, #0x50]
L0305  bl       ActorEntity::op_Inequality
L0306  tbz      w0, #0, L0313
L0307  ldr      x0, [x21, #0xa0]
L0308  cbz      x0, L1173
L0309  add      x2, sp, #0x50
L0310  mov      x1, x25
L0311  mov      x3, xzr
L0312  bl       BuffManger::ProcessProfoundMeaningRatio
L0313  ldr      x1, [sp, #0x50]
L0314  mov      x0, x27
L0315  bl       SkillDamageHelper::TestRate
L0316  tbnz     w0, #0, L0319
L0317  ldrb     w8, [x19, #0x24]
L0318  cbz      w8, L0480
L0319  ldr      x0, [x29]
L0320  ldr      w8, [x0, #0xe0]
L0321  cbnz     w8, L0324
L0322  bl       ext_00016
L0323  ldr      x0, [x29]
L0324  ldr      x8, [x0, #0xb8]
L0325  mov      x2, xzr
L0326  ldr      x0, [x8, #0x18]
L0327  ldr      x1, [x8, #0x28]
L0328  bl       FP::op_Addition
L0329  ldr      x1, [x23, #0x1d8]
L0330  mov      x2, xzr
L0331  bl       FP::op_Addition
L0332  ldr      x8, [x20]
L0333  mov      x22, x0
L0334  ldr      w9, [x8, #0xe0]
L0335  cbnz     w9, L0338
L0336  mov      x0, x8
L0337  bl       ext_00016
L0338  mov      x0, x26
L0339  mov      x1, x28
L0340  mov      x2, x22
L0341  mov      x3, xzr
L0342  bl       Int128::op_Multiply
L0343  mov      w8, #1
L0344  strb     w8, [x19, #0x21]
L0345  mov      x26, x0
L0346  ldr      x0, [x21, #0xa0]
L0347  cbz      x0, L1173
L0348  mov      x28, x1
L0349  mov      x1, xzr
L0350  bl       BuffManger::ProcessOnMeaningClearBuff
L0351  ldr      x8, [x29]
L0352  ldr      x0, [x23, #0x320]
L0353  mov      x2, xzr
L0354  ldr      x8, [x8, #0xb8]
L0355  ldr      x1, [x8, #0x30]
L0356  bl       FP::op_GreaterThan
L0357  tbz      w0, #0, L0416
L0358  ldr      x0, [x29]
L0359  ldr      x22, [sp, #0x50]
L0360  ldr      w8, [x0, #0xe0]
L0361  cbnz     w8, L0363
L0362  bl       ext_00016
L0363  mov      w0, #2
L0364  mov      x1, xzr
L0365  bl       FP::op_Implicit
L0366  mov      x1, x0
L0367  mov      x0, x22
L0368  mov      x2, xzr
L0369  bl       FP::op_GreaterThan
L0370  tbz      w0, #0, L0416
L0371  ldr      x0, [x29]
L0372  ldr      x22, [sp, #0x50]
L0373  ldr      w8, [x0, #0xe0]
L0374  cbnz     w8, L0376
L0375  bl       ext_00016
L0376  mov      w0, #2
L0377  mov      x1, xzr
L0378  bl       FP::op_Implicit
L0379  mov      x1, x0
L0380  mov      x0, x22
L0381  mov      x2, xzr
L0382  bl       FP::op_Subtraction
L0383  mov      x1, x0
L0384  mov      x0, x27
L0385  bl       SkillDamageHelper::TestRate
L0386  tbz      w0, #0, L0416
L0387  ldr      x0, [x29]
L0388  ldr      w8, [x0, #0xe0]
L0389  cbnz     w8, L0392
L0390  bl       ext_00016
L0391  ldr      x0, [x29]
L0392  ldr      x8, [x0, #0xb8]
L0393  ldr      x1, [x23, #0x318]
L0394  mov      x2, xzr
L0395  ldr      x0, [x8, #0x18]
L0396  bl       FP::op_Addition
L0397  ldr      x1, [x23, #0x328]
L0398  mov      x2, xzr
L0399  bl       FP::op_Addition
L0400  ldr      x8, [x20]
L0401  mov      x22, x0
L0402  ldr      w9, [x8, #0xe0]
L0403  cbnz     w9, L0406
L0404  mov      x0, x8
L0405  bl       ext_00016
L0406  mov      x0, x26
L0407  mov      x1, x28
L0408  mov      x2, x22
L0409  mov      x3, xzr
L0410  bl       Int128::op_Multiply
L0411  mov      w8, #1
L0412  mov      x26, x0
L0413  mov      x28, x1
L0414  strb     w8, [x19, #0x23]
L0415  b        L0480
L0416  ldr      x0, [x29]
L0417  ldr      x22, [x23, #0x310]
L0418  ldr      w8, [x0, #0xe0]
L0419  cbnz     w8, L0422
L0420  bl       ext_00016
L0421  ldr      x0, [x29]
L0422  ldr      x8, [x0, #0xb8]
L0423  mov      x0, x22
L0424  mov      x2, xzr
L0425  ldr      x1, [x8, #0x30]
L0426  bl       FP::op_GreaterThan
L0427  tbz      w0, #0, L0480
L0428  ldr      x0, [x29]
L0429  ldr      x22, [sp, #0x50]
L0430  ldr      w8, [x0, #0xe0]
L0431  cbnz     w8, L0434
L0432  bl       ext_00016
L0433  ldr      x0, [x29]
L0434  ldr      x8, [x0, #0xb8]
L0435  mov      x0, x22
L0436  mov      x2, xzr
L0437  ldr      x1, [x8, #0x18]
L0438  bl       FP::op_GreaterThan
L0439  tbz      w0, #0, L0480
L0440  ldr      x0, [x29]
L0441  ldr      x22, [sp, #0x50]
L0442  ldr      w8, [x0, #0xe0]
L0443  cbnz     w8, L0446
L0444  bl       ext_00016
L0445  ldr      x0, [x29]
L0446  ldr      x8, [x0, #0xb8]
L0447  mov      x0, x22
L0448  mov      x2, xzr
L0449  ldr      x1, [x8, #0x18]
L0450  bl       FP::op_Subtraction
L0451  mov      x1, x0
L0452  mov      x0, x27
L0453  bl       SkillDamageHelper::TestRate
L0454  tbz      w0, #0, L0480
L0455  ldr      x0, [x29]
L0456  ldr      w8, [x0, #0xe0]
L0457  cbnz     w8, L0460
L0458  bl       ext_00016
L0459  ldr      x0, [x29]
L0460  ldr      x8, [x0, #0xb8]
L0461  ldr      x1, [x23, #0x318]
L0462  mov      x2, xzr
L0463  ldr      x0, [x8, #0x18]
L0464  bl       FP::op_Addition
L0465  ldr      x8, [x20]
L0466  mov      x22, x0
L0467  ldr      w9, [x8, #0xe0]
L0468  cbnz     w9, L0471
L0469  mov      x0, x8
L0470  bl       ext_00016
L0471  mov      x0, x26
L0472  mov      x1, x28
L0473  mov      x2, x22
L0474  mov      x3, xzr
L0475  bl       Int128::op_Multiply
L0476  mov      x26, x0
L0477  mov      x28, x1
L0478  mov      w8, #1
L0479  strb     w8, [x19, #0x22]
L0480  adrp     x8, ext_00001
L0481  ldr      x8, [x8, #0xaa0]
L0482  mov      x21, x26
L0483  ldr      x22, [x27, #0x48]
L0484  ldr      x26, [x24, #0xc8]
L0485  ldr      x0, [x8]
L0486  ldr      w8, [x0, #0xe0]
L0487  cbnz     w8, L0489
L0488  bl       ext_00016
L0489  mov      x0, x22
L0490  mov      x1, x26
L0491  mov      x2, xzr
L0492  bl       TSMath::Min
L0493  ldr      x8, [x29]
L0494  mov      x22, x0
L0495  ldr      w9, [x8, #0xe0]
L0496  cbnz     w9, L0500
L0497  mov      x0, x8
L0498  bl       ext_00016
L0499  ldr      x8, [x29]
L0500  ldr      x8, [x8, #0xb8]
L0501  mov      x1, x22
L0502  mov      x2, xzr
L0503  str      x25, [sp, #0x10]
L0504  ldr      x0, [x8, #0x30]
L0505  bl       TSMath::Max
L0506  ldr      x8, [x29]
L0507  mov      x1, x0
L0508  mov      x2, xzr
L0509  ldr      x8, [x8, #0xb8]
L0510  ldr      x8, [x8, #0x18]
L0511  mov      x0, x8
L0512  bl       FP::op_Subtraction
L0513  ldr      x8, [x20]
L0514  mov      x22, x0
L0515  ldr      w9, [x8, #0xe0]
L0516  cbnz     w9, L0519
L0517  mov      x0, x8
L0518  bl       ext_00016
L0519  mov      x0, x21
L0520  mov      x1, x28
L0521  mov      x2, x22
L0522  mov      x3, xzr
L0523  bl       Int128::op_Multiply
L0524  ldr      x8, [x29]
L0525  mov      x27, x0
L0526  ldp      x22, x26, [x24, #0x38]
L0527  mov      x28, x1
L0528  ldr      x8, [x8, #0xb8]
L0529  mov      x2, xzr
L0530  str      x24, [sp, #8]
L0531  ldr      x0, [x8, #0x18]
L0532  ldr      x8, [x23, #0xb8]
L0533  mov      x1, x8
L0534  bl       FP::op_Subtraction
L0535  mov      x2, x0
L0536  mov      x0, x22
L0537  mov      x1, x26
L0538  mov      x3, xzr
L0539  bl       Int128::op_Multiply
L0540  mov      x22, x0
L0541  ldr      w0, [x23, #0x48]
L0542  mov      x26, x1
L0543  mov      x1, xzr
L0544  bl       Int128::op_Implicit
L0545  mov      x2, x0
L0546  mov      x3, x1
L0547  mov      x0, x22
L0548  mov      x1, x26
L0549  mov      x4, xzr
L0550  bl       Int128::op_Subtraction
L0551  ldr      x24, [sp, #0x20]
L0552  mov      x22, x0
L0553  ldp      x0, x8, [x23, #0x10]
L0554  mov      x26, x1
L0555  ldr      w2, [x24, #0x34]
L0556  mov      x3, xzr
L0557  mov      x1, x8
L0558  bl       Int128::op_Division
L0559  mov      x29, x0
L0560  mov      x21, x1
L0561  mov      w0, wzr
L0562  mov      x1, xzr
L0563  bl       Int128::op_Implicit
L0564  mov      x2, x22
L0565  mov      x3, x26
L0566  mov      x4, xzr
L0567  bl       Int128::Max
L0568  mov      x20, x1
L0569  mov      x1, x26
L0570  adrp     x26, ext_00001
L0571  ldr      x26, [x26, #0x698]
L0572  mov      x25, x0
L0573  mov      x0, x22
L0574  mov      x2, x29
L0575  mov      x3, x21
L0576  mov      x4, xzr
L0577  bl       Int128::op_Addition
L0578  mov      x21, x0
L0579  ldr      w0, [x24, #0x38]
L0580  mov      x22, x1
L0581  mov      x1, xzr
L0582  bl       Int128::op_Implicit
L0583  mov      x2, x0
L0584  mov      x3, x1
L0585  mov      x0, x21
L0586  mov      x1, x22
L0587  mov      x4, xzr
L0588  bl       Int128::op_Addition
L0589  mov      x2, x0
L0590  mov      x3, x1
L0591  mov      x0, x25
L0592  mov      x1, x20
L0593  mov      x4, xzr
L0594  bl       Int128::GetPercent
L0595  ldr      x8, [x26]
L0596  mov      x1, x0
L0597  mov      x2, xzr
L0598  ldr      x8, [x8, #0xb8]
L0599  ldr      x8, [x8, #0x18]
L0600  mov      x0, x8
L0601  bl       FP::op_Subtraction
L0602  mov      x2, x0
L0603  mov      x0, x27
L0604  mov      x1, x28
L0605  mov      x3, xzr
L0606  bl       Int128::op_Multiply
L0607  ldr      x8, [x23, #0x70]
L0608  mov      x27, x0
L0609  str      x8, [sp, #0x48]
L0610  ldr      x0, [x24, #0x10]
L0611  cbz      x0, L1173
L0612  ldr      x8, [x26]
L0613  mov      x28, x1
L0614  mov      x1, xzr
L0615  ldr      x8, [x8, #0xb8]
L0616  ldr      x29, [x8, #0x30]
L0617  bl       BattleContext::get_IsPVPLevel
L0618  ldr      x25, [sp, #0x10]
L0619  tbz      w0, #0, L0640
L0620  ldr      x0, [x26]
L0621  adrp     x20, ext_00001
L0622  ldr      x22, [sp, #0x48]
L0623  ldr      x26, [x23, #0x2f8]
L0624  ldr      w8, [x0, #0xe0]
L0625  ldr      x20, [x20, #0xa50]
L0626  ldr      x24, [sp, #8]
L0627  cbnz     w8, L0629
L0628  bl       ext_00016
L0629  mov      x0, x22
L0630  mov      x1, x26
L0631  mov      x2, xzr
L0632  bl       FP::op_Addition
L0633  str      x0, [sp, #0x48]
L0634  ldr      x1, [x24, #0x300]
L0635  mov      x0, x29
L0636  mov      x2, xzr
L0637  bl       FP::op_Addition
L0638  mov      x29, x0
L0639  b        L0643
L0640  adrp     x20, ext_00001
L0641  ldr      x20, [x20, #0xa50]
L0642  ldr      x24, [sp, #8]
L0643  ldr      x8, [sp, #0x28]
L0644  ldr      x0, [x8, #0xa0]
L0645  cbz      x0, L1173
L0646  add      x2, sp, #0x48
L0647  mov      x1, x25
L0648  mov      x3, xzr
L0649  bl       BuffManger::ProcessDamageAdditiveRate
L0650  adrp     x21, ext_00001
L0651  ldr      x21, [x21, #0x698]
L0652  ldr      x0, [x21]
L0653  ldr      w8, [x0, #0xe0]
L0654  cbnz     w8, L0656
L0655  bl       ext_00016
L0656  mov      w0, #1
L0657  mov      x1, xzr
L0658  bl       FP::op_Implicit
L0659  ldr      x1, [sp, #0x48]
L0660  mov      x2, xzr
L0661  bl       FP::op_Addition
L0662  ldr      x1, [x24, #0x78]
L0663  mov      x2, xzr
L0664  bl       FP::op_Subtraction
L0665  mov      x1, x29
L0666  mov      x2, xzr
L0667  bl       FP::op_Subtraction
L0668  mov      x29, x0
L0669  mov      w0, #5
L0670  mov      x1, xzr
L0671  bl       FP::op_Implicit
L0672  ldr      x8, [x21]
L0673  mov      x2, xzr
L0674  ldr      x8, [x8, #0xb8]
L0675  ldr      x1, [x8, #0x50]
L0676  bl       FP::op_Multiply
L0677  mov      x22, x0
L0678  mov      w0, #0xa
L0679  mov      x1, xzr
L0680  bl       FP::op_Implicit
L0681  ldr      x8, [x21]
L0682  mov      x2, xzr
L0683  ldr      x8, [x8, #0xb8]
L0684  ldr      x1, [x8, #0x18]
L0685  bl       FP::op_Multiply
L0686  adrp     x8, ext_00001
L0687  ldr      x8, [x8, #0xaa0]
L0688  mov      x26, x0
L0689  ldr      x8, [x8]
L0690  ldr      w9, [x8, #0xe0]
L0691  cbnz     w9, L0694
L0692  mov      x0, x8
L0693  bl       ext_00016
L0694  mov      x0, x29
L0695  mov      x1, x22
L0696  mov      x2, x26
L0697  mov      x3, xzr
L0698  bl       TSMath::Clamp
L0699  ldr      x8, [x20]
L0700  mov      x22, x0
L0701  ldr      w9, [x8, #0xe0]
L0702  cbnz     w9, L0705
L0703  mov      x0, x8
L0704  bl       ext_00016
L0705  mov      x0, x27
L0706  mov      x1, x28
L0707  mov      x2, x22
L0708  mov      x3, xzr
L0709  bl       Int128::op_Multiply
L0710  adrp     x29, ext_00001
L0711  ldr      x29, [x29, #0x698]
L0712  mov      x20, x0
L0713  mov      x22, x1
L0714  mov      w0, #0xa
L0715  ldr      x8, [x29]
L0716  mov      x1, xzr
L0717  ldr      x8, [x8, #0xb8]
L0718  ldr      x21, [x8, #0x30]
L0719  bl       FP::op_Implicit
L0720  ldr      x8, [x29]
L0721  mov      x2, xzr
L0722  ldr      x8, [x8, #0xb8]
L0723  ldr      x1, [x8, #0x18]
L0724  bl       FP::op_Multiply
L0725  mov      x2, x0
L0726  ldr      x0, [sp]
L0727  mov      x1, x21
L0728  mov      x3, xzr
L0729  bl       TSMath::Clamp
L0730  mov      x2, x0
L0731  mov      x0, x20
L0732  mov      x1, x22
L0733  mov      x3, xzr
L0734  bl       Int128::op_Multiply
L0735  ldr      x8, [x24, #0xa8]
L0736  mov      x26, x0
L0737  str      x8, [sp, #0x40]
L0738  ldr      x0, [x25, #0xa0]
L0739  cbz      x0, L1173
L0740  ldr      x21, [sp, #0x28]
L0741  mov      x27, x1
L0742  add      x2, sp, #0x40
L0743  mov      x3, xzr
L0744  mov      x1, x21
L0745  bl       BuffManger::ProcessDamageReduceRatio
L0746  mov      x1, x23
L0747  mov      x2, x25
L0748  bl       SkillDamageHelper::GetExtraDamageRatio
L0749  mov      x1, x24
L0750  mov      x2, x21
L0751  mov      x20, x0
L0752  bl       SkillDamageHelper::GetExtraReduceRatio
L0753  ldr      x8, [x29]
L0754  ldr      x1, [x23, #0xa0]
L0755  mov      x21, x0
L0756  mov      x2, xzr
L0757  ldr      x8, [x8, #0xb8]
L0758  ldr      x8, [x8, #0x18]
L0759  mov      x0, x8
L0760  bl       FP::op_Addition
L0761  ldr      x1, [sp, #0x40]
L0762  mov      x2, xzr
L0763  bl       FP::op_Subtraction
L0764  mov      x1, x20
L0765  mov      x2, xzr
L0766  bl       FP::op_Multiply
L0767  mov      x1, x21
L0768  mov      x2, xzr
L0769  bl       FP::op_Multiply
L0770  mov      x2, x0
L0771  mov      x0, x26
L0772  mov      x1, x27
L0773  mov      x3, xzr
L0774  bl       Int128::op_Multiply
L0775  ldr      x8, [sp, #0x20]
L0776  mov      x26, x0
L0777  ldr      x0, [x8, #0x10]
L0778  cbz      x0, L1173
L0779  mov      x25, x1
L0780  mov      x1, xzr
L0781  bl       BattleContext::GetChapterType
L0782  adrp     x21, ext_00001
L0783  ldr      x21, [x21, #0xa50]
L0784  sub      w8, w0, #0x17
L0785  cmp      w8, #1
L0786  b.hi     L0814
L0787  ldr      x0, [x29]
L0788  ldr      x22, [x24, #0x360]
L0789  ldr      w8, [x0, #0xe0]
L0790  cbnz     w8, L0793
L0791  bl       ext_00016
L0792  ldr      x0, [x29]
L0793  ldr      x8, [x0, #0xb8]
L0794  ldr      x1, [x23, #0x358]
L0795  mov      x2, xzr
L0796  ldr      x0, [x8, #0x18]
L0797  bl       FP::op_Addition
L0798  mov      x1, x22
L0799  mov      x2, xzr
L0800  bl       FP::op_Subtraction
L0801  ldr      x8, [x21]
L0802  mov      x22, x0
L0803  ldr      w9, [x8, #0xe0]
L0804  cbnz     w9, L0807
L0805  mov      x0, x8
L0806  bl       ext_00016
L0807  mov      x0, x26
L0808  mov      x1, x25
L0809  mov      x2, x22
L0810  mov      x3, xzr
L0811  bl       Int128::op_Multiply
L0812  mov      x26, x0
L0813  mov      x25, x1
L0814  ldr      x0, [x29]
L0815  ldr      x22, [x24, #0x370]
L0816  ldr      w8, [x0, #0xe0]
L0817  cbnz     w8, L0820
L0818  bl       ext_00016
L0819  ldr      x0, [x29]
L0820  ldr      x8, [x0, #0xb8]
L0821  ldr      x1, [x23, #0x368]
L0822  mov      x2, xzr
L0823  ldr      x0, [x8, #0x18]
L0824  bl       FP::op_Addition
L0825  mov      x1, x22
L0826  mov      x2, xzr
L0827  bl       FP::op_Subtraction
L0828  ldr      x8, [x21]
L0829  mov      x22, x0
L0830  ldr      w9, [x8, #0xe0]
L0831  cbnz     w9, L0834
L0832  mov      x0, x8
L0833  bl       ext_00016
L0834  mov      x0, x26
L0835  mov      x1, x25
L0836  mov      x2, x22
L0837  mov      x3, xzr
L0838  bl       Int128::op_Multiply
L0839  ldr      x8, [x23, #0x208]
L0840  mov      x24, x0
L0841  ldr      x0, [x23, #0x200]
L0842  mov      x25, x1
L0843  mov      x1, x8
L0844  mov      x2, xzr
L0845  bl       FP::op_Addition
L0846  ldr      x1, [x23, #0x210]
L0847  mov      x2, xzr
L0848  bl       FP::op_Addition
L0849  ldr      x1, [x23, #0x218]
L0850  mov      x2, xzr
L0851  bl       FP::op_Addition
L0852  mov      x20, x0
L0853  mov      w0, #4
L0854  mov      x1, xzr
L0855  bl       FP::op_Implicit
L0856  mov      x1, x0
L0857  mov      x0, x20
L0858  mov      x2, xzr
L0859  bl       FP::op_Division
L0860  ldr      x8, [x29]
L0861  mov      x26, x0
L0862  ldr      x0, [sp, #0x28]
L0863  mov      x1, xzr
L0864  ldr      x8, [x8, #0xb8]
L0865  ldr      x27, [x8, #0x18]
L0866  bl       ActorEntity::get_IsHero
L0867  tbz      w0, #0, L0971
L0868  ldr      x20, [sp, #0x10]
L0869  mov      x1, xzr
L0870  mov      x0, x20
L0871  bl       ActorEntity::get_IsHero
L0872  tbz      w0, #0, L0971
L0873  ldr      x22, [sp, #0x28]
L0874  mov      x2, x20
L0875  mov      x1, x22
L0876  bl       SkillDamageHelper::GetUpProfValue
L0877  mov      x1, x22
L0878  mov      x2, x20
L0879  mov      x28, x0
L0880  bl       SkillDamageHelper::GetResistanceProfValue
L0881  ldr      x8, [x29]
L0882  mov      x20, x29
L0883  mov      x29, x0
L0884  ldr      w9, [x8, #0xe0]
L0885  cbnz     w9, L0889
L0886  mov      x0, x8
L0887  bl       ext_00016
L0888  ldr      x8, [x20]
L0889  ldr      x8, [x8, #0xb8]
L0890  mov      x0, x28
L0891  mov      x2, xzr
L0892  ldr      x1, [x8, #0x30]
L0893  bl       FP::op_Inequality
L0894  tbnz     w0, #0, L0908
L0895  adrp     x20, ext_00001
L0896  ldr      x20, [x20, #0x698]
L0897  ldr      x0, [x20]
L0898  ldr      w8, [x0, #0xe0]
L0899  cbnz     w8, L0902
L0900  bl       ext_00016
L0901  ldr      x0, [x20]
L0902  ldr      x8, [x0, #0xb8]
L0903  mov      x0, x29
L0904  mov      x2, xzr
L0905  ldr      x1, [x8, #0x30]
L0906  bl       FP::op_Inequality
L0907  tbz      w0, #0, L0971
L0908  adrp     x21, ext_00001
L0909  ldr      x21, [x21, #0x9b8]
L0910  ldr      x0, [x21]
L0911  bl       ext_00030
L0912  cbz      x0, L1173
L0913  mov      w1, #0x22d
L0914  mov      x2, xzr
L0915  bl       ParamConfigMgr::GetFloatParam
L0916  adrp     x8, ext_00001
L0917  ldr      x8, [x8, #0x698]
L0918  mov      x22, x0
L0919  ldr      x8, [x8]
L0920  ldr      w9, [x8, #0xe0]
L0921  cbnz     w9, L0924
L0922  mov      x0, x8
L0923  bl       ext_00016
L0924  mov      w0, #1
L0925  mov      x1, xzr
L0926  bl       FP::op_Implicit
L0927  mov      x20, x0
L0928  mov      x0, x28
L0929  mov      x1, x29
L0930  mov      x2, xzr
L0931  bl       FP::op_Subtraction
L0932  mov      x1, x22
L0933  mov      x2, xzr
L0934  bl       FP::op_Division
L0935  mov      x1, x0
L0936  mov      x0, x20
L0937  mov      x2, xzr
L0938  bl       FP::op_Addition
L0939  ldr      x8, [x21]
L0940  mov      x27, x0
L0941  mov      x0, x8
L0942  bl       ext_00030
L0943  cbz      x0, L1173
L0944  mov      w1, #0x22b
L0945  mov      x2, xzr
L0946  bl       ParamConfigMgr::GetFloatParam
L0947  ldr      x8, [x21]
L0948  mov      x22, x0
L0949  mov      x0, x8
L0950  bl       ext_00030
L0951  cbz      x0, L1173
L0952  mov      w1, #0x22c
L0953  mov      x2, xzr
L0954  bl       ParamConfigMgr::GetFloatParam
L0955  adrp     x8, ext_00001
L0956  ldr      x8, [x8, #0xaa0]
L0957  adrp     x21, ext_00001
L0958  mov      x28, x0
L0959  ldr      x8, [x8]
L0960  ldr      w9, [x8, #0xe0]
L0961  ldr      x21, [x21, #0xa50]
L0962  cbnz     w9, L0965
L0963  mov      x0, x8
L0964  bl       ext_00016
L0965  mov      x0, x27
L0966  mov      x1, x28
L0967  mov      x2, x22
L0968  mov      x3, xzr
L0969  bl       TSMath::Clamp
L0970  mov      x27, x0
L0971  adrp     x29, ext_00001
L0972  ldr      x29, [x29, #0x698]
L0973  ldr      x0, [x29]
L0974  ldr      w8, [x0, #0xe0]
L0975  cbnz     w8, L0978
L0976  bl       ext_00016
L0977  ldr      x0, [x29]
L0978  ldr      x8, [x0, #0xb8]
L0979  ldr      x20, [sp, #0x18]
L0980  ldr      x28, [x8, #0x18]
L0981  str      x28, [sp, #0x38]
L0982  cbz      x20, L1173
L0983  ldr      w8, [x20, #0x10]
L0984  cbz      w8, L1052
L0985  adrp     x8, ext_00001
L0986  ldr      x8, [x8, #0xc40]
L0987  ldr      x0, [x8]
L0988  bl       ext_00030
L0989  cbz      x0, L1173
L0990  ldr      w1, [x20, #0x10]
L0991  mov      x2, xzr
L0992  bl       SkillConfigMgr::GetSkillBaseConfig
L0993  cbz      x0, L1052
L0994  ldr      x8, [x0, #0x18]
L0995  cbz      x8, L1173
L0996  ldr      w9, [x8, #0x18]
L0997  cbz      w9, L1174
L0998  ldrb     w8, [x8, #0x20]
L0999  cmp      w8, #3
L1000  b.eq     L1037
L1001  cmp      w8, #2
L1002  b.eq     L1007
L1003  cmp      w8, #1
L1004  b.ne     L1052
L1005  mov      w1, #0x1a
L1006  b        L1038
L1007  mov      w1, #0x1b
L1008  mov      x0, x23
L1009  mov      x2, xzr
L1010  bl       ActorAttrData::GetAttr
L1011  ldr      x8, [x29]
L1012  mov      x22, x0
L1013  ldr      w9, [x8, #0xe0]
L1014  cbnz     w9, L1017
L1015  mov      x0, x8
L1016  bl       ext_00016
L1017  mov      x0, x28
L1018  mov      x1, x22
L1019  mov      x2, xzr
L1020  bl       FP::op_Addition
L1021  str      x0, [sp, #0x38]
L1022  ldr      x0, [sp, #0x28]
L1023  mov      x1, xzr
L1024  bl       ActorEntity::get_IsHero
L1025  tbz      w0, #0, L1052
L1026  adrp     x8, ext_00001
L1027  ldr      x8, [x8, #0x9c8]
L1028  ldr      x12, [sp, #0x28]
L1029  ldr      x8, [x8]
L1030  ldr      x9, [x12]
L1031  ldrb     w10, [x8, #0x130]
L1032  ldrb     w11, [x9, #0x130]
L1033  cmp      w11, w10
L1034  b.hs     L1155
L1035  mov      x22, xzr
L1036  b        L1160
L1037  mov      w1, #0x23
L1038  mov      x0, x23
L1039  mov      x2, xzr
L1040  bl       ActorAttrData::GetAttr
L1041  ldr      x8, [x29]
L1042  mov      x22, x0
L1043  ldr      w9, [x8, #0xe0]
L1044  cbnz     w9, L1047
L1045  mov      x0, x8
L1046  bl       ext_00016
L1047  mov      x0, x28
L1048  mov      x1, x22
L1049  mov      x2, xzr
L1050  bl       FP::op_Addition
L1051  str      x0, [sp, #0x38]
L1052  ldr      x0, [x29]
L1053  ldr      w8, [x0, #0xe0]
L1054  cbnz     w8, L1057
L1055  bl       ext_00016
L1056  ldr      x0, [x29]
L1057  ldr      x8, [x0, #0xb8]
L1058  mov      x1, x26
L1059  mov      x2, xzr
L1060  ldr      x0, [x8, #0x18]
L1061  bl       FP::op_Addition
L1062  ldr      x8, [x21]
L1063  mov      x22, x0
L1064  ldr      w9, [x8, #0xe0]
L1065  cbnz     w9, L1068
L1066  mov      x0, x8
L1067  bl       ext_00016
L1068  mov      x0, x24
L1069  mov      x1, x25
L1070  mov      x2, x22
L1071  mov      x3, xzr
L1072  bl       Int128::op_Multiply
L1073  mov      x2, x27
L1074  mov      x3, xzr
L1075  bl       Int128::op_Multiply
L1076  ldr      x2, [sp, #0x38]
L1077  mov      x3, xzr
L1078  bl       Int128::op_Multiply
L1079  stp      x0, x1, [x19, #0x10]
L1080  ldr      x21, [sp, #0x28]
L1081  ldr      x0, [x21, #0xa0]
L1082  cbz      x0, L1173
L1083  ldr      x20, [sp, #0x10]
L1084  mov      x2, x19
L1085  mov      x3, xzr
L1086  mov      x1, x20
L1087  bl       BuffManger::ProcessDamage
L1088  ldr      x0, [x21, #0xa0]
L1089  cbz      x0, L1173
L1090  mov      x1, x20
L1091  mov      x2, x19
L1092  mov      x3, xzr
L1093  bl       BuffManger::ProcessPrecisionDamage
L1094  ldr      x0, [x20, #0xa0]
L1095  cbz      x0, L1173
L1096  mov      x1, x21
L1097  mov      x2, x19
L1098  mov      x3, xzr
L1099  bl       BuffManger::ProcessBeDamage
L1100  mov      w0, #1
L1101  mov      x1, xzr
L1102  bl       Int128::op_Implicit
L1103  ldp      x2, x3, [x19, #0x10]
L1104  mov      x4, xzr
L1105  bl       Int128::Max
L1106  ldr      x2, [x19, #0x80]
L1107  mov      x3, xzr
L1108  bl       Int128::op_Multiply
L1109  stp      x0, x1, [x19, #0x10]
L1110  ldr      x0, [x20, #0xa0]
L1111  cbz      x0, L1173
L1112  mov      x1, x19
L1113  mov      x2, xzr
L1114  bl       BuffManger::ProcessSaveDamage
L1115  ldr      x0, [x20, #0x188]
L1116  cbz      x0, L1173
L1117  mov      x1, xzr
L1118  bl       ActorData::get_RealHp
L1119  mov      x20, x0
L1120  mov      x21, x1
L1121  mov      w0, wzr
L1122  mov      x1, xzr
L1123  bl       Int128::op_Implicit
L1124  mov      x2, x0
L1125  mov      x3, x1
L1126  mov      x0, x20
L1127  mov      x1, x21
L1128  mov      x4, xzr
L1129  bl       Int128::op_GreaterThan
L1130  mov      w8, wzr
L1131  tbz      w0, #0, L1146
L1132  adrp     x8, ext_00001
L1133  ldr      x8, [x8, #0xa50]
L1134  ldp      x23, x22, [x19, #0x10]
L1135  ldr      x0, [x8]
L1136  ldr      w8, [x0, #0xe0]
L1137  cbnz     w8, L1139
L1138  bl       ext_00016
L1139  mov      x0, x20
L1140  mov      x1, x21
L1141  mov      x2, x23
L1142  mov      x3, x22
L1143  mov      x4, xzr
L1144  bl       Int128::op_LessThanOrEqual
L1145  and      w8, w0, #1
L1146  strb     w8, [x19, #0x27]
L1147  ldp      x29, x30, [sp, #0xb0]
L1148  ldp      x20, x19, [sp, #0xa0]
L1149  ldp      x22, x21, [sp, #0x90]
L1150  ldp      x24, x23, [sp, #0x80]
L1151  ldp      x26, x25, [sp, #0x70]
L1152  ldp      x28, x27, [sp, #0x60]
L1153  add      sp, sp, #0xc0
L1154  ret
L1155  ldr      x9, [x9, #0xc8]
L1156  add      x9, x9, x10, lsl #3
L1157  ldur     x9, [x9, #-8]
L1158  cmp      x9, x8
L1159  csel     x22, x12, xzr, eq
L1160  mov      x0, x22
L1161  mov      x1, xzr
L1162  mov      x2, xzr
L1163  bl       ActorEntity::op_Inequality
L1164  tbz      w0, #0, L1052
L1165  cbz      x22, L1173
L1166  ldr      x0, [x22, #0x2f0]
L1167  cbz      x0, L1052
L1168  ldr      w1, [x20, #0x10]
L1169  add      x2, sp, #0x38
L1170  mov      x3, xzr
L1171  bl       HeroSuperSkillCmpt::CalculateCollectionDamageRate
L1172  b        L1052
L1173  bl       ext_00011
L1174  bl       ext_00012

; 99840  SkillDamageHelper::GetUpProfValue(caster, target)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xf87]
L0004  mov      x20, x2
L0005  mov      x19, x1
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xf87]
L0012  cbz      x20, L0091
L0013  ldr      x8, [x20]
L0014  mov      x0, x20
L0015  ldp      x9, x1, [x8, #0x1b8]
L0016  blr      x9
L0017  cmp      w0, #1
L0018  b.ne     L0026
L0019  cbz      x19, L0091
L0020  ldr      x8, [x19, #0x188]
L0021  cbz      x8, L0091
L0022  ldr      x8, [x8, #0x28]
L0023  cbz      x8, L0091
L0024  add      x8, x8, #0x270
L0025  b        L0087
L0026  ldr      x8, [x20]
L0027  mov      x0, x20
L0028  ldp      x9, x1, [x8, #0x1b8]
L0029  blr      x9
L0030  cmp      w0, #2
L0031  b.ne     L0039
L0032  cbz      x19, L0091
L0033  ldr      x8, [x19, #0x188]
L0034  cbz      x8, L0091
L0035  ldr      x8, [x8, #0x28]
L0036  cbz      x8, L0091
L0037  add      x8, x8, #0x278
L0038  b        L0087
L0039  ldr      x8, [x20]
L0040  mov      x0, x20
L0041  ldp      x9, x1, [x8, #0x1b8]
L0042  blr      x9
L0043  cmp      w0, #3
L0044  b.ne     L0052
L0045  cbz      x19, L0091
L0046  ldr      x8, [x19, #0x188]
L0047  cbz      x8, L0091
L0048  ldr      x8, [x8, #0x28]
L0049  cbz      x8, L0091
L0050  add      x8, x8, #0x280
L0051  b        L0087
L0052  ldr      x8, [x20]
L0053  mov      x0, x20
L0054  ldp      x9, x1, [x8, #0x1b8]
L0055  blr      x9
L0056  cmp      w0, #4
L0057  b.ne     L0065
L0058  cbz      x19, L0091
L0059  ldr      x8, [x19, #0x188]
L0060  cbz      x8, L0091
L0061  ldr      x8, [x8, #0x28]
L0062  cbz      x8, L0091
L0063  add      x8, x8, #0x288
L0064  b        L0087
L0065  ldr      x8, [x20]
L0066  mov      x0, x20
L0067  ldp      x9, x1, [x8, #0x1b8]
L0068  blr      x9
L0069  cmp      w0, #5
L0070  b.ne     L0078
L0071  cbz      x19, L0091
L0072  ldr      x8, [x19, #0x188]
L0073  cbz      x8, L0091
L0074  ldr      x8, [x8, #0x28]
L0075  cbz      x8, L0091
L0076  add      x8, x8, #0x290
L0077  b        L0087
L0078  adrp     x19, ext_00001
L0079  ldr      x19, [x19, #0x698]
L0080  ldr      x0, [x19]
L0081  ldr      w8, [x0, #0xe0]
L0082  cbnz     w8, L0085
L0083  bl       ext_00016
L0084  ldr      x0, [x19]
L0085  ldr      x8, [x0, #0xb8]
L0086  add      x8, x8, #0x30
L0087  ldr      x0, [x8]
L0088  ldp      x19, x30, [sp, #0x10]
L0089  ldp      x21, x20, [sp], #0x20
L0090  ret
L0091  bl       ext_00011

; 99841  SkillDamageHelper::GetResistanceProfValue(caster, target)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xf88]
L0004  mov      x19, x2
L0005  mov      x20, x1
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xf88]
L0012  cbz      x20, L0091
L0013  ldr      x8, [x20]
L0014  mov      x0, x20
L0015  ldp      x9, x1, [x8, #0x1b8]
L0016  blr      x9
L0017  cmp      w0, #1
L0018  b.ne     L0026
L0019  cbz      x19, L0091
L0020  ldr      x8, [x19, #0x188]
L0021  cbz      x8, L0091
L0022  ldr      x8, [x8, #0x28]
L0023  cbz      x8, L0091
L0024  add      x8, x8, #0x298
L0025  b        L0087
L0026  ldr      x8, [x20]
L0027  mov      x0, x20
L0028  ldp      x9, x1, [x8, #0x1b8]
L0029  blr      x9
L0030  cmp      w0, #2
L0031  b.ne     L0039
L0032  cbz      x19, L0091
L0033  ldr      x8, [x19, #0x188]
L0034  cbz      x8, L0091
L0035  ldr      x8, [x8, #0x28]
L0036  cbz      x8, L0091
L0037  add      x8, x8, #0x2a0
L0038  b        L0087
L0039  ldr      x8, [x20]
L0040  mov      x0, x20
L0041  ldp      x9, x1, [x8, #0x1b8]
L0042  blr      x9
L0043  cmp      w0, #3
L0044  b.ne     L0052
L0045  cbz      x19, L0091
L0046  ldr      x8, [x19, #0x188]
L0047  cbz      x8, L0091
L0048  ldr      x8, [x8, #0x28]
L0049  cbz      x8, L0091
L0050  add      x8, x8, #0x2a8
L0051  b        L0087
L0052  ldr      x8, [x20]
L0053  mov      x0, x20
L0054  ldp      x9, x1, [x8, #0x1b8]
L0055  blr      x9
L0056  cmp      w0, #4
L0057  b.ne     L0065
L0058  cbz      x19, L0091
L0059  ldr      x8, [x19, #0x188]
L0060  cbz      x8, L0091
L0061  ldr      x8, [x8, #0x28]
L0062  cbz      x8, L0091
L0063  add      x8, x8, #0x2b0
L0064  b        L0087
L0065  ldr      x8, [x20]
L0066  mov      x0, x20
L0067  ldp      x9, x1, [x8, #0x1b8]
L0068  blr      x9
L0069  cmp      w0, #5
L0070  b.ne     L0078
L0071  cbz      x19, L0091
L0072  ldr      x8, [x19, #0x188]
L0073  cbz      x8, L0091
L0074  ldr      x8, [x8, #0x28]
L0075  cbz      x8, L0091
L0076  add      x8, x8, #0x2b8
L0077  b        L0087
L0078  adrp     x19, ext_00001
L0079  ldr      x19, [x19, #0x698]
L0080  ldr      x0, [x19]
L0081  ldr      w8, [x0, #0xe0]
L0082  cbnz     w8, L0085
L0083  bl       ext_00016
L0084  ldr      x0, [x19]
L0085  ldr      x8, [x0, #0xb8]
L0086  add      x8, x8, #0x30
L0087  ldr      x0, [x8]
L0088  ldp      x19, x30, [sp, #0x10]
L0089  ldp      x21, x20, [sp], #0x20
L0090  ret
L0091  bl       ext_00011

; 99842  SkillDamageHelper::GetExtraDamageRatio(casterAttr, target)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xf89]
L0005  mov      x20, x2
L0006  mov      x19, x1
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xe20]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xf89]
L0016  cbz      x20, L0105
L0017  ldr      x8, [x20]
L0018  adrp     x22, ext_00001
L0019  mov      x0, x20
L0020  ldr      x9, [x8, #0x248]
L0021  ldr      x1, [x8, #0x250]
L0022  ldr      x22, [x22, #0x698]
L0023  blr      x9
L0024  tbz      w0, #0, L0046
L0025  cbz      x19, L0105
L0026  ldr      x0, [x22]
L0027  ldr      x21, [x19, #0x2c8]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0032
L0030  bl       ext_00016
L0031  ldr      x0, [x22]
L0032  ldr      x8, [x0, #0xb8]
L0033  mov      x0, x21
L0034  mov      x2, xzr
L0035  ldr      x1, [x8, #0x30]
L0036  bl       FP::op_Inequality
L0037  tbz      w0, #0, L0046
L0038  ldr      x0, [x22]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0043
L0041  bl       ext_00016
L0042  ldr      x0, [x22]
L0043  ldr      x8, [x0, #0xb8]
L0044  ldr      x1, [x19, #0x2c8]
L0045  b        L0088
L0046  mov      x0, x20
L0047  mov      x1, xzr
L0048  bl       ActorEntity::get_IsMonster
L0049  tbz      w0, #0, L0094
L0050  adrp     x9, ext_00001
L0051  ldr      x9, [x9, #0xe20]
L0052  ldr      x8, [x20]
L0053  ldr      x9, [x9]
L0054  ldrb     w11, [x8, #0x130]
L0055  ldrb     w10, [x9, #0x130]
L0056  cmp      w11, w10
L0057  b.lo     L0105
L0058  ldr      x11, [x8, #0xc8]
L0059  add      x10, x11, x10, lsl #3
L0060  ldur     x10, [x10, #-8]
L0061  cmp      x10, x9
L0062  b.ne     L0105
L0063  ldr      x9, [x8, #0x258]
L0064  ldr      x1, [x8, #0x260]
L0065  mov      x0, x20
L0066  blr      x9
L0067  tbz      w0, #0, L0094
L0068  cbz      x19, L0105
L0069  ldr      x0, [x22]
L0070  ldr      x20, [x19, #0x2d0]
L0071  ldr      w8, [x0, #0xe0]
L0072  cbnz     w8, L0075
L0073  bl       ext_00016
L0074  ldr      x0, [x22]
L0075  ldr      x8, [x0, #0xb8]
L0076  mov      x0, x20
L0077  mov      x2, xzr
L0078  ldr      x1, [x8, #0x30]
L0079  bl       FP::op_Inequality
L0080  tbz      w0, #0, L0094
L0081  ldr      x0, [x22]
L0082  ldr      w8, [x0, #0xe0]
L0083  cbnz     w8, L0086
L0084  bl       ext_00016
L0085  ldr      x0, [x22]
L0086  ldr      x8, [x0, #0xb8]
L0087  ldr      x1, [x19, #0x2d0]
L0088  ldr      x0, [x8, #0x18]
L0089  ldp      x19, x30, [sp, #0x20]
L0090  ldp      x21, x20, [sp, #0x10]
L0091  mov      x2, xzr
L0092  ldr      x22, [sp], #0x30
L0093  b        FP::op_Addition
L0094  ldr      x0, [x22]
L0095  ldr      w8, [x0, #0xe0]
L0096  cbnz     w8, L0099
L0097  bl       ext_00016
L0098  ldr      x0, [x22]
L0099  ldr      x8, [x0, #0xb8]
L0100  ldp      x19, x30, [sp, #0x20]
L0101  ldp      x21, x20, [sp, #0x10]
L0102  ldr      x0, [x8, #0x18]
L0103  ldr      x22, [sp], #0x30
L0104  ret
L0105  bl       ext_00011

; 99843  SkillDamageHelper::GetExtraReduceRatio(targetAttr, caster)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xf8a]
L0005  mov      x20, x2
L0006  mov      x19, x1
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xe20]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xf8a]
L0016  cbz      x20, L0129
L0017  ldr      x8, [x20]
L0018  adrp     x22, ext_00001
L0019  mov      x0, x20
L0020  ldr      x9, [x8, #0x248]
L0021  ldr      x1, [x8, #0x250]
L0022  ldr      x22, [x22, #0x698]
L0023  blr      x9
L0024  tbz      w0, #0, L0058
L0025  cbz      x19, L0129
L0026  ldr      x0, [x22]
L0027  ldr      x21, [x19, #0x2d8]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0032
L0030  bl       ext_00016
L0031  ldr      x0, [x22]
L0032  ldr      x8, [x0, #0xb8]
L0033  mov      x0, x21
L0034  mov      x2, xzr
L0035  ldr      x1, [x8, #0x30]
L0036  bl       FP::op_Inequality
L0037  tbz      w0, #0, L0058
L0038  ldr      x0, [x22]
L0039  ldr      x21, [x19, #0x2d8]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0044
L0042  bl       ext_00016
L0043  ldr      x0, [x22]
L0044  ldr      x8, [x0, #0xb8]
L0045  mov      x0, x21
L0046  mov      x2, xzr
L0047  ldr      x1, [x8, #0x18]
L0048  bl       FP::op_LessThanOrEqual
L0049  tbz      w0, #0, L0058
L0050  ldr      x0, [x22]
L0051  ldr      w8, [x0, #0xe0]
L0052  cbnz     w8, L0055
L0053  bl       ext_00016
L0054  ldr      x0, [x22]
L0055  ldr      x8, [x0, #0xb8]
L0056  ldr      x1, [x19, #0x2d8]
L0057  b        L0112
L0058  mov      x0, x20
L0059  mov      x1, xzr
L0060  bl       ActorEntity::get_IsMonster
L0061  tbz      w0, #0, L0118
L0062  adrp     x9, ext_00001
L0063  ldr      x9, [x9, #0xe20]
L0064  ldr      x8, [x20]
L0065  ldr      x9, [x9]
L0066  ldrb     w11, [x8, #0x130]
L0067  ldrb     w10, [x9, #0x130]
L0068  cmp      w11, w10
L0069  b.lo     L0129
L0070  ldr      x11, [x8, #0xc8]
L0071  add      x10, x11, x10, lsl #3
L0072  ldur     x10, [x10, #-8]
L0073  cmp      x10, x9
L0074  b.ne     L0129
L0075  ldr      x9, [x8, #0x258]
L0076  ldr      x1, [x8, #0x260]
L0077  mov      x0, x20
L0078  blr      x9
L0079  tbz      w0, #0, L0118
L0080  cbz      x19, L0129
L0081  ldr      x0, [x22]
L0082  ldr      x20, [x19, #0x2e0]
L0083  ldr      w8, [x0, #0xe0]
L0084  cbnz     w8, L0087
L0085  bl       ext_00016
L0086  ldr      x0, [x22]
L0087  ldr      x8, [x0, #0xb8]
L0088  mov      x0, x20
L0089  mov      x2, xzr
L0090  ldr      x1, [x8, #0x30]
L0091  bl       FP::op_Inequality
L0092  tbz      w0, #0, L0118
L0093  ldr      x0, [x22]
L0094  ldr      x20, [x19, #0x2e0]
L0095  ldr      w8, [x0, #0xe0]
L0096  cbnz     w8, L0099
L0097  bl       ext_00016
L0098  ldr      x0, [x22]
L0099  ldr      x8, [x0, #0xb8]
L0100  mov      x0, x20
L0101  mov      x2, xzr
L0102  ldr      x1, [x8, #0x18]
L0103  bl       FP::op_LessThanOrEqual
L0104  tbz      w0, #0, L0118
L0105  ldr      x0, [x22]
L0106  ldr      w8, [x0, #0xe0]
L0107  cbnz     w8, L0110
L0108  bl       ext_00016
L0109  ldr      x0, [x22]
L0110  ldr      x8, [x0, #0xb8]
L0111  ldr      x1, [x19, #0x2e0]
L0112  ldr      x0, [x8, #0x18]
L0113  ldp      x19, x30, [sp, #0x20]
L0114  ldp      x21, x20, [sp, #0x10]
L0115  mov      x2, xzr
L0116  ldr      x22, [sp], #0x30
L0117  b        FP::op_Subtraction
L0118  ldr      x0, [x22]
L0119  ldr      w8, [x0, #0xe0]
L0120  cbnz     w8, L0123
L0121  bl       ext_00016
L0122  ldr      x0, [x22]
L0123  ldr      x8, [x0, #0xb8]
L0124  ldp      x19, x30, [sp, #0x20]
L0125  ldp      x21, x20, [sp, #0x10]
L0126  ldr      x0, [x8, #0x18]
L0127  ldr      x22, [sp], #0x30
L0128  ret
L0129  bl       ext_00011

; 99844  SkillDamageHelper::DoCalcWeaponDamageWithPercent(sourceActor, targetActor, hitInfo, info, hasDefend, damageRatio, damageAdditive, maxLimit)
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x23, ext_00000
L0007  ldrb     w8, [x23, #0xf8b]
L0008  mov      x21, x6
L0009  mov      x19, x4
L0010  mov      x20, x3
L0011  mov      x22, x2
L0012  str      x7, [sp, #8]
L0013  tbnz     w8, #0, L0022
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa50]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0xf8b]
L0022  cbz      x22, L0129
L0023  ldr      x0, [x22, #0x188]
L0024  cbz      x0, L0129
L0025  adrp     x26, ext_00001
L0026  adrp     x27, ext_00001
L0027  ldp      x24, x23, [sp, #0x60]
L0028  ldr      x26, [x26, #0xa50]
L0029  ldr      x27, [x27, #0x698]
L0030  mov      x1, xzr
L0031  bl       ActorData::get_SingleHpRealMaxHp
L0032  mov      x22, x0
L0033  ldr      x0, [x26]
L0034  mov      x25, x1
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0038
L0037  bl       ext_00016
L0038  mov      x0, x22
L0039  mov      x1, x25
L0040  mov      x2, x21
L0041  mov      x3, xzr
L0042  bl       Int128::op_Multiply
L0043  mov      x21, x0
L0044  ldr      x0, [x27]
L0045  mov      x22, x1
L0046  ldr      w8, [x0, #0xe0]
L0047  cbnz     w8, L0049
L0048  bl       ext_00016
L0049  add      x0, sp, #8
L0050  mov      x1, xzr
L0051  bl       FP::AsLong
L0052  mov      x1, xzr
L0053  bl       Int128::op_Implicit
L0054  mov      x2, x0
L0055  mov      x3, x1
L0056  mov      x0, x21
L0057  mov      x1, x22
L0058  mov      x4, xzr
L0059  bl       Int128::op_Addition
L0060  mov      x22, x0
L0061  mov      x21, x1
L0062  mov      w0, wzr
L0063  mov      x1, xzr
L0064  bl       Int128::op_Implicit
L0065  mov      x2, x0
L0066  mov      x3, x1
L0067  mov      x0, x24
L0068  mov      x1, x23
L0069  mov      x4, xzr
L0070  bl       Int128::op_GreaterThan
L0071  tbz      w0, #0, L0084
L0072  ldr      x0, [x26]
L0073  ldr      w8, [x0, #0xe0]
L0074  cbnz     w8, L0076
L0075  bl       ext_00016
L0076  mov      x0, x22
L0077  mov      x1, x21
L0078  mov      x2, x24
L0079  mov      x3, x23
L0080  mov      x4, xzr
L0081  bl       Int128::Min
L0082  mov      x22, x0
L0083  mov      x21, x1
L0084  cbz      x19, L0129
L0085  stp      x22, x21, [x19, #0x10]
L0086  cbz      x20, L0129
L0087  ldr      x8, [x20, #0x20]
L0088  cbz      x8, L0129
L0089  ldr      x0, [x8, #0x188]
L0090  cbz      x0, L0129
L0091  mov      x1, xzr
L0092  bl       ActorData::get_RealHp
L0093  mov      x20, x0
L0094  ldr      x0, [x26]
L0095  mov      x23, x1
L0096  ldr      w8, [x0, #0xe0]
L0097  cbnz     w8, L0099
L0098  bl       ext_00016
L0099  mov      w0, wzr
L0100  mov      x1, xzr
L0101  bl       Int128::op_Implicit
L0102  mov      x2, x0
L0103  mov      x3, x1
L0104  mov      x0, x20
L0105  mov      x1, x23
L0106  mov      x4, xzr
L0107  bl       Int128::op_GreaterThan
L0108  mov      w8, wzr
L0109  tbz      w0, #0, L0121
L0110  ldr      x0, [x26]
L0111  ldr      w8, [x0, #0xe0]
L0112  cbnz     w8, L0114
L0113  bl       ext_00016
L0114  mov      x0, x20
L0115  mov      x1, x23
L0116  mov      x2, x22
L0117  mov      x3, x21
L0118  mov      x4, xzr
L0119  bl       Int128::op_LessThanOrEqual
L0120  and      w8, w0, #1
L0121  strb     w8, [x19, #0x27]
L0122  ldp      x19, x30, [sp, #0x50]
L0123  ldp      x21, x20, [sp, #0x40]
L0124  ldp      x23, x22, [sp, #0x30]
L0125  ldp      x25, x24, [sp, #0x20]
L0126  ldp      x27, x26, [sp, #0x10]
L0127  add      sp, sp, #0x60
L0128  ret
L0129  bl       ext_00011

; 99845  SkillDamageHelper::CalcBuffDamage(target, impactType, resultDamage)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xf8c]
L0006  mov      x19, x3
L0007  mov      w23, w2
L0008  mov      x22, x1
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xf8c]
L0015  cbz      x22, L0100
L0016  ldr      x8, [x22, #0x188]
L0017  cbz      x8, L0100
L0018  adrp     x24, ext_00001
L0019  ldp      x20, x21, [x19]
L0020  ldr      x24, [x24, #0xa50]
L0021  cmp      w23, #9
L0022  b.eq     L0061
L0023  cmp      w23, #4
L0024  b.eq     L0084
L0025  ldr      x0, [x24]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      w0, wzr
L0030  mov      x1, xzr
L0031  bl       Int128::op_Implicit
L0032  mov      x2, x0
L0033  mov      x3, x1
L0034  mov      x0, x20
L0035  mov      x1, x21
L0036  mov      x4, xzr
L0037  bl       Int128::op_LessThan
L0038  tbz      w0, #0, L0048
L0039  ldr      x0, [x24]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0043
L0042  bl       ext_00016
L0043  mov      w0, wzr
L0044  mov      x1, xzr
L0045  bl       Int128::op_Implicit
L0046  mov      x20, x0
L0047  mov      x21, x1
L0048  ldr      x0, [x22, #0xa0]
L0049  cbz      x0, L0100
L0050  mov      x1, xzr
L0051  bl       BuffManger::CanBeDamaged
L0052  tbnz     w0, #0, L0094
L0053  ldr      x0, [x24]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0057
L0056  bl       ext_00016
L0057  mov      w0, wzr
L0058  mov      x1, xzr
L0059  bl       Int128::op_Implicit
L0060  b        L0092
L0061  ldr      x0, [x24]
L0062  ldr      w8, [x0, #0xe0]
L0063  cbnz     w8, L0065
L0064  bl       ext_00016
L0065  mov      w0, wzr
L0066  mov      x1, xzr
L0067  bl       Int128::op_Implicit
L0068  mov      x2, x0
L0069  mov      x3, x1
L0070  mov      x0, x20
L0071  mov      x1, x21
L0072  mov      x4, xzr
L0073  bl       Int128::op_LessThan
L0074  tbz      w0, #0, L0084
L0075  ldr      x0, [x24]
L0076  ldr      w8, [x0, #0xe0]
L0077  cbnz     w8, L0079
L0078  bl       ext_00016
L0079  mov      w0, wzr
L0080  mov      x1, xzr
L0081  bl       Int128::op_Implicit
L0082  mov      x20, x0
L0083  mov      x21, x1
L0084  ldr      x0, [x24]
L0085  ldr      w8, [x0, #0xe0]
L0086  cbnz     w8, L0088
L0087  bl       ext_00016
L0088  mov      x0, x20
L0089  mov      x1, x21
L0090  mov      x2, xzr
L0091  bl       Int128::op_UnaryNegation
L0092  mov      x20, x0
L0093  mov      x21, x1
L0094  stp      x20, x21, [x19]
L0095  ldp      x19, x30, [sp, #0x30]
L0096  ldp      x21, x20, [sp, #0x20]
L0097  ldp      x23, x22, [sp, #0x10]
L0098  ldr      x24, [sp], #0x40
L0099  ret
L0100  bl       ext_00011

; 99846  SkillDamageHelper::TestRate(val)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xf8d]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xf8d]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x21]
L0020  ldr      x8, [x0, #0xb8]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  ldr      x1, [x8, #0x60]
L0024  bl       FP::op_LessThanOrEqual
L0025  tbz      w0, #0, L0031
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      w0, wzr
L0029  ldr      x22, [sp], #0x30
L0030  ret
L0031  ldr      x8, [x20, #0x10]
L0032  cbz      x8, L0052
L0033  ldr      x0, [x21]
L0034  ldr      x20, [x8, #0x30]
L0035  ldr      w9, [x0, #0xe0]
L0036  cbnz     w9, L0039
L0037  bl       ext_00016
L0038  ldr      x0, [x21]
L0039  cbz      x20, L0052
L0040  ldr      x8, [x0, #0xb8]
L0041  mov      x0, x20
L0042  mov      x3, xzr
L0043  ldr      x2, [x8, #0x18]
L0044  ldr      x1, [x8, #0x30]
L0045  bl       TSRandom::Next
L0046  mov      x1, x19
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  mov      x2, xzr
L0050  ldr      x22, [sp], #0x30
L0051  b        FP::op_LessThan
L0052  bl       ext_00011

; 99847  SkillDamageHelper::TestRate(val, context)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xf8e]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xf8e]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x21]
L0020  ldr      x8, [x0, #0xb8]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  ldr      x1, [x8, #0x60]
L0024  bl       FP::op_LessThanOrEqual
L0025  tbz      w0, #0, L0031
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      w0, wzr
L0029  ldr      x22, [sp], #0x30
L0030  ret
L0031  cbz      x20, L0051
L0032  ldr      x0, [x21]
L0033  ldr      x20, [x20, #0x30]
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0038
L0036  bl       ext_00016
L0037  ldr      x0, [x21]
L0038  cbz      x20, L0051
L0039  ldr      x8, [x0, #0xb8]
L0040  mov      x0, x20
L0041  mov      x3, xzr
L0042  ldr      x2, [x8, #0x18]
L0043  ldr      x1, [x8, #0x30]
L0044  bl       TSRandom::Next
L0045  mov      x1, x19
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  mov      x2, xzr
L0049  ldr      x22, [sp], #0x30
L0050  b        FP::op_LessThan
L0051  bl       ext_00011

; 99848  SkillDamageHelper::AddBuff(target, caster, buffID, skillId, stackCount)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      w3, L0013
L0004  mov      x23, x1
L0005  mov      x0, x1
L0006  mov      x1, xzr
L0007  mov      w19, w5
L0008  mov      w20, w4
L0009  mov      w22, w3
L0010  mov      x21, x2
L0011  bl       ActorEntityHelper::IsDied
L0012  tbz      w0, #0, L0017
L0013  ldp      x19, x30, [sp, #0x20]
L0014  ldp      x21, x20, [sp, #0x10]
L0015  ldp      x23, x22, [sp], #0x30
L0016  ret
L0017  cbz      x23, L0031
L0018  ldr      x0, [x23, #0xa0]
L0019  cbz      x0, L0031
L0020  mov      x2, x21
L0021  mov      w3, w20
L0022  mov      w4, w19
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  mov      w1, w22
L0026  mov      w5, wzr
L0027  mov      w6, wzr
L0028  mov      x7, xzr
L0029  ldp      x23, x22, [sp], #0x30
L0030  b        BuffManger::AddBuff
L0031  bl       ext_00011

; 99849  SkillDamageHelper::.cctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x21, ext_00184
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x19, #0xf8f]
L0006  ldr      x21, [x21, #0x970]
L0007  ldr      x20, [x20, #0xdf0]
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0x970]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xdf0]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x19, #0xf8f]
L0017  ldr      x0, [x21]
L0018  bl       ext_00004
L0019  mov      x1, xzr
L0020  mov      x19, x0
L0021  bl       ActorAttrData::.ctor
L0022  ldr      x8, [x20]
L0023  ldr      x8, [x8, #0xb8]
L0024  str      x19, [x8]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  ret
