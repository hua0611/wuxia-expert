; 98400  EntitySelectTargetHelper::FindTarget(entity, skillID, needTarget, needRecordTarget)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x24, #0xc22]
L0007  ldr      x21, [x21, #0xc40]
L0008  mov      x22, x3
L0009  mov      x23, x2
L0010  mov      w20, w1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0030
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x860]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xc40]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xec8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xcb0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xcb8]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x24, #0xc22]
L0030  mov      w8, #1
L0031  strb     w8, [x23]
L0032  strb     wzr, [x22]
L0033  ldr      x0, [x21]
L0034  bl       ext_00030
L0035  cbz      x0, L0182
L0036  mov      w1, w20
L0037  mov      x2, xzr
L0038  bl       SkillConfigMgr::GetSkillBaseConfig
L0039  cbz      x0, L0175
L0040  ldrb     w8, [x0, #0x78]
L0041  mov      x21, x0
L0042  cmp      w8, #1
L0043  cset     w8, eq
L0044  strb     w8, [x22]
L0045  ldr      w24, [x0, #0x70]
L0046  cmp      w24, #5
L0047  b.eq     L0052
L0048  cbnz     w24, L0054
L0049  mov      x22, xzr
L0050  strb     wzr, [x23]
L0051  b        L0176
L0052  mov      x22, x19
L0053  b        L0176
L0054  cbz      x19, L0182
L0055  mov      x0, x19
L0056  mov      w1, w20
L0057  mov      x2, xzr
L0058  bl       ActorEntity::GetCurTarget
L0059  ldrb     w8, [x21, #0x78]
L0060  cmp      w8, #1
L0061  b.ne     L0071
L0062  mov      x1, xzr
L0063  mov      x2, xzr
L0064  mov      x22, x0
L0065  bl       ActorEntity::op_Inequality
L0066  tbz      w0, #0, L0071
L0067  mov      x0, x22
L0068  mov      x1, xzr
L0069  bl       ActorEntityHelper::IsDied
L0070  tbz      w0, #0, L0176
L0071  ldr      x8, [x19, #0x10]
L0072  cbz      x8, L0182
L0073  ldr      x0, [x8, #0x40]
L0074  cbz      x0, L0182
L0075  ldr      w1, [x19, #0x58]
L0076  mov      x2, xzr
L0077  bl       ActorEntityMgr::GetAllEnemyActors
L0078  cbz      x0, L0182
L0079  ldr      w8, [x0, #0x18]
L0080  mov      x20, x0
L0081  cbz      w8, L0175
L0082  adrp     x23, ext_00184
L0083  ldr      x23, [x23, #0x860]
L0084  ldr      x0, [x23]
L0085  ldr      w8, [x0, #0xe0]
L0086  cbnz     w8, L0089
L0087  bl       ext_00016
L0088  ldr      x0, [x23]
L0089  ldr      x8, [x0, #0xb8]
L0090  ldr      x8, [x8]
L0091  cbz      x8, L0182
L0092  ldp      w2, w9, [x8, #0x18]
L0093  add      w9, w9, #1
L0094  cmp      w2, #1
L0095  stp      wzr, w9, [x8, #0x18]
L0096  b.lt     L0101
L0097  ldr      x0, [x8, #0x10]
L0098  mov      w1, wzr
L0099  mov      x3, xzr
L0100  bl       ext_00059
L0101  ldr      w21, [x21, #0x74]
L0102  cbz      w21, L0121
L0103  ldr      x0, [x23]
L0104  ldr      w8, [x0, #0xe0]
L0105  cbnz     w8, L0108
L0106  bl       ext_00016
L0107  ldr      x0, [x23]
L0108  ldr      x3, [x0, #0xb8]
L0109  mov      x1, x20
L0110  mov      w2, w21
L0111  bl       EntitySelectTargetHelper::SelectRejectBuffIdEntity
L0112  tbz      w0, #0, L0121
L0113  ldr      x0, [x23]
L0114  ldr      w8, [x0, #0xe0]
L0115  cbnz     w8, L0118
L0116  bl       ext_00016
L0117  ldr      x0, [x23]
L0118  ldr      x8, [x0, #0xb8]
L0119  ldr      x20, [x8]
L0120  cbz      x20, L0182
L0121  adrp     x8, ext_00001
L0122  ldr      x8, [x8, #0xcb8]
L0123  mov      x0, x20
L0124  mov      w1, wzr
L0125  ldr      x2, [x8]
L0126  bl       ext_00039
L0127  sub      w8, w24, #1
L0128  cmp      w8, #3
L0129  b.hi     L0167
L0130  adrp     x9, ext_00114
L0131  add      x9, x9, #0x8e4
L0132  adr      x10, L0136
L0133  ldrb     w11, [x9, x8]
L0134  add      x10, x10, x11, lsl #2
L0135  br       x10
L0136  ldr      x0, [x23]
L0137  ldr      w8, [x0, #0xe0]
L0138  cbnz     w8, L0140
L0139  bl       ext_00016
L0140  mov      x0, x19
L0141  mov      x1, x20
L0142  bl       EntitySelectTargetHelper::SelectFrontEntity
L0143  b        L0167
L0144  ldr      x0, [x23]
L0145  ldr      x19, [x19, #0x10]
L0146  ldr      w8, [x0, #0xe0]
L0147  cbnz     w8, L0149
L0148  bl       ext_00016
L0149  mov      x0, x19
L0150  mov      x1, x20
L0151  bl       EntitySelectTargetHelper::SelectByRandom
L0152  b        L0167
L0153  ldr      x0, [x23]
L0154  ldr      w8, [x0, #0xe0]
L0155  cbnz     w8, L0157
L0156  bl       ext_00016
L0157  mov      w1, #1
L0158  mov      x0, x20
L0159  b        L0166
L0160  ldr      x0, [x23]
L0161  ldr      w8, [x0, #0xe0]
L0162  cbnz     w8, L0164
L0163  bl       ext_00016
L0164  mov      x0, x20
L0165  mov      w1, wzr
L0166  bl       EntitySelectTargetHelper::SelectByCurHpBar
L0167  mov      x1, xzr
L0168  mov      x2, xzr
L0169  mov      x22, x0
L0170  bl       ActorEntity::op_Inequality
L0171  tbz      w0, #0, L0176
L0172  cbz      x22, L0182
L0173  ldrb     w8, [x22, #0x89]
L0174  cbnz     w8, L0176
L0175  mov      x22, xzr
L0176  mov      x0, x22
L0177  ldp      x19, x30, [sp, #0x30]
L0178  ldp      x21, x20, [sp, #0x20]
L0179  ldp      x23, x22, [sp, #0x10]
L0180  ldr      x24, [sp], #0x40
L0181  ret
L0182  bl       ext_00011

; 98401  EntitySelectTargetHelper::FindTarget(entity, selectType)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  ldrb     w8, [x19, #0xc23]
L0004  mov      w21, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x860]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xcb0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x19, #0xc23]
L0015  cbz      x20, L0078
L0016  ldr      x8, [x20, #0x10]
L0017  cbz      x8, L0078
L0018  ldr      x0, [x8, #0x40]
L0019  cbz      x0, L0078
L0020  ldr      w1, [x20, #0x58]
L0021  mov      x2, xzr
L0022  bl       ActorEntityMgr::GetAllEnemyActors
L0023  cbz      x0, L0078
L0024  ldr      w8, [x0, #0x18]
L0025  mov      x19, x0
L0026  cmp      w8, #1
L0027  b.lt     L0048
L0028  sub      w8, w21, #1
L0029  cmp      w8, #3
L0030  b.hi     L0048
L0031  adrp     x9, ext_00114
L0032  add      x9, x9, #0x8e8
L0033  adr      x10, L0039
L0034  ldrb     w11, [x9, x8]
L0035  add      x10, x10, x11, lsl #2
L0036  adrp     x8, ext_00184
L0037  ldr      x8, [x8, #0x860]
L0038  br       x10
L0039  ldr      x0, [x8]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0043
L0042  bl       ext_00016
L0043  mov      x1, x19
L0044  ldp      x19, x30, [sp, #0x10]
L0045  mov      x0, x20
L0046  ldp      x21, x20, [sp], #0x20
L0047  b        EntitySelectTargetHelper::SelectFrontEntity
L0048  ldp      x19, x30, [sp, #0x10]
L0049  mov      x0, xzr
L0050  ldp      x21, x20, [sp], #0x20
L0051  ret
L0052  ldr      x0, [x8]
L0053  ldr      x20, [x20, #0x10]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0057
L0056  bl       ext_00016
L0057  mov      x1, x19
L0058  ldp      x19, x30, [sp, #0x10]
L0059  mov      x0, x20
L0060  ldp      x21, x20, [sp], #0x20
L0061  b        EntitySelectTargetHelper::SelectByRandom
L0062  ldr      x0, [x8]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0066
L0065  bl       ext_00016
L0066  mov      w1, #1
L0067  mov      x0, x19
L0068  b        L0075
L0069  ldr      x0, [x8]
L0070  ldr      w8, [x0, #0xe0]
L0071  cbnz     w8, L0073
L0072  bl       ext_00016
L0073  mov      x0, x19
L0074  mov      w1, wzr
L0075  ldp      x19, x30, [sp, #0x10]
L0076  ldp      x21, x20, [sp], #0x20
L0077  b        EntitySelectTargetHelper::SelectByHp
L0078  bl       ext_00011

; 98402  EntitySelectTargetHelper::SelectFrontEntity(sourceEntity, enemys)
L0000  sub      sp, sp, #0xf0
L0001  stp      x28, x27, [sp, #0x90]
L0002  stp      x26, x25, [sp, #0xa0]
L0003  stp      x24, x23, [sp, #0xb0]
L0004  stp      x22, x21, [sp, #0xc0]
L0005  stp      x20, x19, [sp, #0xd0]
L0006  stp      x29, x30, [sp, #0xe0]
L0007  adrp     x21, ext_00000
L0008  adrp     x26, ext_00001
L0009  ldrb     w8, [x21, #0xc24]
L0010  ldr      x26, [x26, #0x698]
L0011  mov      x19, x1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0031
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x300]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xcb0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xcb8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0x688]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x21, #0xc24]
L0031  ldr      x0, [x26]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  cbz      x19, L0149
L0036  ldr      w8, [x19, #0x18]
L0037  cmp      w8, #1
L0038  b.lt     L0139
L0039  ldr      x8, [x26]
L0040  adrp     x27, ext_00001
L0041  adrp     x28, ext_00137
L0042  mov      w21, wzr
L0043  ldr      x8, [x8, #0xb8]
L0044  mov      w29, wzr
L0045  mov      x22, xzr
L0046  ldr      x23, [x8, #8]
L0047  ldr      x27, [x27, #0xcb8]
L0048  ldr      x28, [x28, #0x300]
L0049  ldr      x2, [x27]
L0050  mov      x0, x19
L0051  mov      w1, w21
L0052  bl       ext_00039
L0053  mov      x1, xzr
L0054  mov      x24, x0
L0055  bl       ActorEntityHelper::CanBeSelectAsTarget
L0056  tbz      w0, #0, L0134
L0057  cbz      x24, L0149
L0058  ldr      x1, [x28]
L0059  mov      x0, x24
L0060  bl       ext_00051
L0061  ldr      x8, [x26]
L0062  mov      x25, x0
L0063  ldr      w9, [x8, #0xe0]
L0064  cbz      w9, L0069
L0065  cbz      x25, L0072
L0066  ldr      x24, [x25, #0x68]
L0067  ldr      w25, [x25, #0x80]
L0068  b        L0109
L0069  mov      x0, x8
L0070  bl       ext_00016
L0071  cbnz     x25, L0066
L0072  cbz      x20, L0149
L0073  add      x8, sp, #0x50
L0074  mov      x0, x20
L0075  mov      x1, xzr
L0076  bl       ActorEntity::get_Position
L0077  ldr      x8, [sp, #0x60]
L0078  ldr      q0, [sp, #0x50]
L0079  mov      x0, x24
L0080  mov      x1, xzr
L0081  str      x8, [sp, #0x80]
L0082  add      x8, sp, #0x38
L0083  str      q0, [sp, #0x70]
L0084  bl       ActorEntity::get_Position
L0085  adrp     x9, ext_00001
L0086  ldur     q0, [sp, #0x38]
L0087  ldr      x8, [sp, #0x48]
L0088  ldr      x9, [x9, #0x688]
L0089  str      q0, [sp, #0x50]
L0090  str      x8, [sp, #0x60]
L0091  ldr      x0, [x9]
L0092  ldr      w8, [x0, #0xe0]
L0093  cbnz     w8, L0095
L0094  bl       ext_00016
L0095  ldr      q0, [sp, #0x70]
L0096  ldr      x8, [sp, #0x80]
L0097  ldr      q1, [sp, #0x50]
L0098  ldr      x9, [sp, #0x60]
L0099  add      x0, sp, #0x20
L0100  mov      x1, sp
L0101  mov      x2, xzr
L0102  str      q0, [sp, #0x20]
L0103  str      x8, [sp, #0x30]
L0104  str      q1, [sp]
L0105  str      x9, [sp, #0x10]
L0106  bl       TSVector::DistanceSquare
L0107  mov      x24, x0
L0108  mov      w25, wzr
L0109  mov      x0, x22
L0110  mov      x1, xzr
L0111  mov      x2, xzr
L0112  bl       ActorEntity::op_Equality
L0113  cmp      w25, w29
L0114  b.hi     L0127
L0115  tbnz     w0, #0, L0127
L0116  cmp      w25, w29
L0117  b.ne     L0134
L0118  ldr      x0, [x26]
L0119  ldr      w8, [x0, #0xe0]
L0120  cbnz     w8, L0122
L0121  bl       ext_00016
L0122  mov      x0, x24
L0123  mov      x1, x23
L0124  mov      x2, xzr
L0125  bl       FP::op_LessThan
L0126  tbz      w0, #0, L0134
L0127  ldr      x2, [x27]
L0128  mov      x0, x19
L0129  mov      w1, w21
L0130  bl       ext_00039
L0131  mov      x22, x0
L0132  mov      w29, w25
L0133  mov      x23, x24
L0134  ldr      w8, [x19, #0x18]
L0135  add      w21, w21, #1
L0136  cmp      w21, w8
L0137  b.lt     L0049
L0138  b        L0140
L0139  mov      x22, xzr
L0140  mov      x0, x22
L0141  ldp      x29, x30, [sp, #0xe0]
L0142  ldp      x20, x19, [sp, #0xd0]
L0143  ldp      x22, x21, [sp, #0xc0]
L0144  ldp      x24, x23, [sp, #0xb0]
L0145  ldp      x26, x25, [sp, #0xa0]
L0146  ldp      x28, x27, [sp, #0x90]
L0147  add      sp, sp, #0xf0
L0148  ret
L0149  bl       ext_00011

; 98403  EntitySelectTargetHelper::SelectByHp(enemys, isMax)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  adrp     x28, ext_00001
L0008  ldrb     w8, [x21, #0xc25]
L0009  ldr      x28, [x28, #0xa50]
L0010  mov      w19, w1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xcb0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xcb8]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0xc25]
L0024  ldr      x0, [x28]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0029
L0027  bl       ext_00016
L0028  ldr      x0, [x28]
L0029  cbz      x20, L0096
L0030  ldr      w8, [x20, #0x18]
L0031  cmp      w8, #1
L0032  b.lt     L0087
L0033  ldr      x8, [x0, #0xb8]
L0034  tst      w19, #1
L0035  mov      w9, #0x40
L0036  mov      w10, #0x30
L0037  mov      w11, #0x48
L0038  mov      w12, #0x38
L0039  csel     x9, x10, x9, ne
L0040  csel     x10, x12, x11, ne
L0041  adrp     x29, ext_00001
L0042  ldr      x23, [x8, x9]
L0043  ldr      x24, [x8, x10]
L0044  ldr      x29, [x29, #0xcb8]
L0045  mov      w21, wzr
L0046  mov      x22, xzr
L0047  ldr      x2, [x29]
L0048  mov      x0, x20
L0049  mov      w1, w21
L0050  bl       ext_00039
L0051  mov      x1, xzr
L0052  mov      x25, x0
L0053  bl       ActorEntityHelper::CanBeSelectAsTarget
L0054  tbz      w0, #0, L0082
L0055  cbz      x25, L0096
L0056  ldr      x0, [x25, #0x188]
L0057  cbz      x0, L0096
L0058  bl       ActorData::get_RealHp
L0059  mov      x26, x0
L0060  ldr      x0, [x28]
L0061  mov      x27, x1
L0062  ldr      w8, [x0, #0xe0]
L0063  cbnz     w8, L0065
L0064  bl       ext_00016
L0065  mov      x0, x26
L0066  mov      x1, x27
L0067  mov      x2, x23
L0068  mov      x3, x24
L0069  mov      x4, xzr
L0070  tbz      w19, #0, L0074
L0071  bl       Int128::op_GreaterThan
L0072  tbnz     w0, #0, L0076
L0073  b        L0082
L0074  bl       Int128::op_LessThan
L0075  tbz      w0, #0, L0082
L0076  ldr      x0, [x25, #0x188]
L0077  cbz      x0, L0096
L0078  bl       ActorData::get_RealHp
L0079  mov      x23, x0
L0080  mov      x24, x1
L0081  mov      x22, x25
L0082  ldr      w8, [x20, #0x18]
L0083  add      w21, w21, #1
L0084  cmp      w21, w8
L0085  b.lt     L0047
L0086  b        L0088
L0087  mov      x22, xzr
L0088  mov      x0, x22
L0089  ldp      x29, x30, [sp, #0x50]
L0090  ldp      x20, x19, [sp, #0x40]
L0091  ldp      x22, x21, [sp, #0x30]
L0092  ldp      x24, x23, [sp, #0x20]
L0093  ldp      x26, x25, [sp, #0x10]
L0094  ldp      x28, x27, [sp], #0x60
L0095  ret
L0096  bl       ext_00011

; 98404  EntitySelectTargetHelper::SelectByCurHpBar(enemys, isMax)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  adrp     x28, ext_00001
L0008  ldrb     w8, [x21, #0xc26]
L0009  ldr      x28, [x28, #0xa50]
L0010  mov      w19, w1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xcb0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xcb8]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0xc26]
L0024  ldr      x0, [x28]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0029
L0027  bl       ext_00016
L0028  ldr      x0, [x28]
L0029  cbz      x20, L0096
L0030  ldr      w8, [x20, #0x18]
L0031  cmp      w8, #1
L0032  b.lt     L0087
L0033  ldr      x8, [x0, #0xb8]
L0034  tst      w19, #1
L0035  mov      w9, #0x40
L0036  mov      w10, #0x30
L0037  mov      w11, #0x48
L0038  mov      w12, #0x38
L0039  csel     x9, x10, x9, ne
L0040  csel     x10, x12, x11, ne
L0041  adrp     x29, ext_00001
L0042  ldr      x23, [x8, x9]
L0043  ldr      x24, [x8, x10]
L0044  ldr      x29, [x29, #0xcb8]
L0045  mov      w21, wzr
L0046  mov      x22, xzr
L0047  ldr      x2, [x29]
L0048  mov      x0, x20
L0049  mov      w1, w21
L0050  bl       ext_00039
L0051  mov      x1, xzr
L0052  mov      x25, x0
L0053  bl       ActorEntityHelper::CanBeSelectAsTarget
L0054  tbz      w0, #0, L0082
L0055  cbz      x25, L0096
L0056  ldr      x0, [x25, #0x188]
L0057  cbz      x0, L0096
L0058  bl       ActorData::get_CurHpBarHp
L0059  mov      x26, x0
L0060  ldr      x0, [x28]
L0061  mov      x27, x1
L0062  ldr      w8, [x0, #0xe0]
L0063  cbnz     w8, L0065
L0064  bl       ext_00016
L0065  mov      x0, x26
L0066  mov      x1, x27
L0067  mov      x2, x23
L0068  mov      x3, x24
L0069  mov      x4, xzr
L0070  tbz      w19, #0, L0074
L0071  bl       Int128::op_GreaterThan
L0072  tbnz     w0, #0, L0076
L0073  b        L0082
L0074  bl       Int128::op_LessThan
L0075  tbz      w0, #0, L0082
L0076  ldr      x0, [x25, #0x188]
L0077  cbz      x0, L0096
L0078  bl       ActorData::get_CurHpBarHp
L0079  mov      x23, x0
L0080  mov      x24, x1
L0081  mov      x22, x25
L0082  ldr      w8, [x20, #0x18]
L0083  add      w21, w21, #1
L0084  cmp      w21, w8
L0085  b.lt     L0047
L0086  b        L0088
L0087  mov      x22, xzr
L0088  mov      x0, x22
L0089  ldp      x29, x30, [sp, #0x50]
L0090  ldp      x20, x19, [sp, #0x40]
L0091  ldp      x22, x21, [sp, #0x30]
L0092  ldp      x24, x23, [sp, #0x20]
L0093  ldp      x26, x25, [sp, #0x10]
L0094  ldp      x28, x27, [sp], #0x60
L0095  ret
L0096  bl       ext_00011

; 98405  EntitySelectTargetHelper::SelectByRandom(context, enemys)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xc27]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xf00]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xf18]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xcb0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xcb8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xea8]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0xc27]
L0026  cbz      x20, L0104
L0027  adrp     x8, ext_00001
L0028  ldr      x8, [x8, #0xea8]
L0029  adrp     x21, ext_00001
L0030  adrp     x24, ext_00001
L0031  ldr      w22, [x20, #0x18]
L0032  ldr      x0, [x8]
L0033  ldr      x21, [x21, #0xf18]
L0034  ldr      x24, [x24, #0xcb8]
L0035  bl       ext_00004
L0036  ldr      x2, [x21]
L0037  mov      w1, w22
L0038  mov      x21, x0
L0039  bl       ext_00073
L0040  ldr      w8, [x20, #0x18]
L0041  cmp      w8, #1
L0042  b.lt     L0080
L0043  adrp     x25, ext_00001
L0044  ldr      x25, [x25, #0xf00]
L0045  mov      w22, wzr
L0046  ldr      x2, [x24]
L0047  mov      x0, x20
L0048  mov      w1, w22
L0049  bl       ext_00039
L0050  mov      x1, xzr
L0051  mov      x23, x0
L0052  bl       ActorEntityHelper::CanBeSelectAsTarget
L0053  tbz      w0, #0, L0076
L0054  cbz      x21, L0104
L0055  ldr      w10, [x21, #0x1c]
L0056  ldr      x8, [x21, #0x10]
L0057  ldr      x9, [x25]
L0058  add      w10, w10, #1
L0059  str      w10, [x21, #0x1c]
L0060  cbz      x8, L0104
L0061  ldrsw    x10, [x21, #0x18]
L0062  ldr      w11, [x8, #0x18]
L0063  cmp      w10, w11
L0064  b.hs     L0070
L0065  add      w9, w10, #1
L0066  add      x8, x8, x10, lsl #3
L0067  str      w9, [x21, #0x18]
L0068  str      x23, [x8, #0x20]
L0069  b        L0076
L0070  ldr      x8, [x9, #0x20]
L0071  mov      x0, x21
L0072  mov      x1, x23
L0073  ldr      x8, [x8, #0xc0]
L0074  ldr      x2, [x8, #0x70]
L0075  bl       ext_00075
L0076  ldr      w8, [x20, #0x18]
L0077  add      w22, w22, #1
L0078  cmp      w22, w8
L0079  b.lt     L0046
L0080  cbz      x21, L0104
L0081  ldr      w2, [x21, #0x18]
L0082  cmp      w2, #1
L0083  b.lt     L0098
L0084  cbz      x19, L0104
L0085  ldr      x0, [x19, #0x30]
L0086  cbz      x0, L0104
L0087  mov      w1, wzr
L0088  mov      x3, xzr
L0089  bl       TSRandom::Next
L0090  ldr      x2, [x24]
L0091  mov      w1, w0
L0092  mov      x0, x21
L0093  ldp      x19, x30, [sp, #0x30]
L0094  ldp      x21, x20, [sp, #0x20]
L0095  ldp      x23, x22, [sp, #0x10]
L0096  ldp      x25, x24, [sp], #0x40
L0097  b        ext_00039
L0098  ldp      x19, x30, [sp, #0x30]
L0099  ldp      x21, x20, [sp, #0x20]
L0100  ldp      x23, x22, [sp, #0x10]
L0101  mov      x0, xzr
L0102  ldp      x25, x24, [sp], #0x40
L0103  ret
L0104  bl       ext_00011

; 98406  EntitySelectTargetHelper::SelectRejectBuffIdEntity(context, enemys, buffId, ret)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xc28]
L0006  mov      x19, x3
L0007  mov      w20, w2
L0008  mov      x21, x1
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xf00]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xcb0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xcb8]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x22, #0xc28]
L0021  cbz      x21, L0078
L0022  ldr      w8, [x21, #0x18]
L0023  cmp      w8, #1
L0024  b.lt     L0068
L0025  adrp     x24, ext_00001
L0026  adrp     x25, ext_00001
L0027  ldr      x24, [x24, #0xcb8]
L0028  ldr      x25, [x25, #0xf00]
L0029  mov      w22, wzr
L0030  ldr      x2, [x24]
L0031  mov      x0, x21
L0032  mov      w1, w22
L0033  bl       ext_00039
L0034  cbz      x0, L0078
L0035  mov      x23, x0
L0036  ldr      x0, [x0, #0xa0]
L0037  cbz      x0, L0078
L0038  mov      w1, w20
L0039  mov      x2, xzr
L0040  bl       BuffManger::GetBuffItem
L0041  cbnz     x0, L0064
L0042  ldr      x0, [x19]
L0043  cbz      x0, L0078
L0044  ldr      w10, [x0, #0x1c]
L0045  ldr      x8, [x0, #0x10]
L0046  ldr      x9, [x25]
L0047  add      w10, w10, #1
L0048  str      w10, [x0, #0x1c]
L0049  cbz      x8, L0078
L0050  ldrsw    x10, [x0, #0x18]
L0051  ldr      w11, [x8, #0x18]
L0052  cmp      w10, w11
L0053  b.hs     L0059
L0054  add      w9, w10, #1
L0055  add      x8, x8, x10, lsl #3
L0056  str      w9, [x0, #0x18]
L0057  str      x23, [x8, #0x20]
L0058  b        L0064
L0059  ldr      x8, [x9, #0x20]
L0060  mov      x1, x23
L0061  ldr      x8, [x8, #0xc0]
L0062  ldr      x2, [x8, #0x70]
L0063  bl       ext_00075
L0064  ldr      w8, [x21, #0x18]
L0065  add      w22, w22, #1
L0066  cmp      w22, w8
L0067  b.lt     L0030
L0068  ldr      x8, [x19]
L0069  cbz      x8, L0078
L0070  ldr      w8, [x8, #0x18]
L0071  ldp      x19, x30, [sp, #0x30]
L0072  ldp      x21, x20, [sp, #0x20]
L0073  ldp      x23, x22, [sp, #0x10]
L0074  cmp      w8, #0
L0075  cset     w0, gt
L0076  ldp      x25, x24, [sp], #0x40
L0077  ret
L0078  bl       ext_00011

; 98407  EntitySelectTargetHelper::.cctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x19, ext_00001
L0006  adrp     x20, ext_00184
L0007  ldrb     w8, [x21, #0xc29]
L0008  ldr      x22, [x22, #0xea8]
L0009  ldr      x19, [x19, #0xea0]
L0010  ldr      x20, [x20, #0x860]
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x860]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xea0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xea8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xc29]
L0023  ldr      x0, [x22]
L0024  bl       ext_00004
L0025  ldr      x1, [x19]
L0026  mov      x19, x0
L0027  bl       ext_00055
L0028  ldr      x8, [x20]
L0029  ldr      x8, [x8, #0xb8]
L0030  str      x19, [x8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  ldr      x22, [sp], #0x30
L0034  ret
