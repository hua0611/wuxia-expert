; 100164  SkillRepeatSeckillHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00332
L0005  ldrb     w8, [x21, #0x36]
L0006  ldr      x22, [x22, #0x2f0]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x2f0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x36]
L0015  ldr      x2, [x22]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x20]
L0019  ldp      x21, x20, [sp, #0x10]
L0020  ldr      x22, [sp], #0x30
L0021  b        ext_00335

; 100165  SkillRepeatSeckillHandle::OnInit()
L0000  ret

; 100166  SkillRepeatSeckillHandle::OnShootTarget(caster, shootData, skillGid)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x20, ext_00336
L0008  ldrb     w8, [x20, #0x37]
L0009  mov      x19, x2
L0010  mov      x22, x1
L0011  mov      x21, x0
L0012  tbnz     w8, #0, L0036
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x950]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x178]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00332
L0023  ldr      x0, [x0, #0x180]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0x7b0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00184
L0029  ldr      x0, [x0, #0x988]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00332
L0032  ldr      x0, [x0, #0x2f8]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x20, #0x37]
L0036  cbz      x22, L0163
L0037  mov      x0, x22
L0038  mov      x1, xzr
L0039  str      x22, [sp]
L0040  bl       ActorEntity::get_IsDied
L0041  tbnz     w0, #0, L0164
L0042  ldr      x8, [x21, #0x10]
L0043  cbz      x8, L0163
L0044  ldr      x20, [sp]
L0045  ldr      x9, [x20, #0x188]
L0046  cbz      x9, L0163
L0047  ldr      x0, [x9, #0x40]
L0048  cbz      x0, L0163
L0049  ldr      x8, [x8, #0x20]
L0050  mov      w1, #0x68
L0051  mov      x2, xzr
L0052  str      x8, [sp, #8]
L0053  bl       BattleGlobalAttrData::GetAttrValue
L0054  ldr      x8, [x20, #0x188]
L0055  cbz      x8, L0163
L0056  mov      x29, x0
L0057  ldr      x0, [x8, #0x40]
L0058  cbz      x0, L0163
L0059  mov      w1, #0x69
L0060  mov      x2, xzr
L0061  bl       BattleGlobalAttrData::GetAttrValue
L0062  cbz      x19, L0163
L0063  mov      x22, x0
L0064  ldr      x0, [x19, #0x10]
L0065  cbz      x0, L0163
L0066  adrp     x20, ext_00332
L0067  adrp     x23, ext_00001
L0068  ldr      x20, [x20, #0x180]
L0069  ldr      x23, [x23, #0x698]
L0070  mov      w25, wzr
L0071  ldr      w8, [x0, #0x18]
L0072  cmp      w25, w8
L0073  b.ge     L0164
L0074  ldr      x2, [x20]
L0075  mov      w1, w25
L0076  bl       ext_00039
L0077  cbz      x0, L0160
L0078  ldr      x8, [x21, #0x60]
L0079  cbz      x8, L0163
L0080  mov      x26, x0
L0081  ldr      x0, [x23]
L0082  ldr      x27, [x8, #0x78]
L0083  ldr      w9, [x0, #0xe0]
L0084  cbnz     w9, L0087
L0085  bl       ext_00016
L0086  ldr      x0, [x23]
L0087  ldr      x8, [x0, #0xb8]
L0088  mov      x0, x27
L0089  mov      x2, xzr
L0090  ldr      x1, [x8, #0x60]
L0091  bl       FP::op_LessThanOrEqual
L0092  tbnz     w0, #0, L0109
L0093  ldr      x8, [x21, #0x60]
L0094  cbz      x8, L0163
L0095  ldr      x0, [x23]
L0096  ldr      x27, [x21, #0x68]
L0097  ldr      x28, [x8, #0x78]
L0098  ldr      w9, [x0, #0xe0]
L0099  cbnz     w9, L0101
L0100  bl       ext_00016
L0101  mov      x0, x27
L0102  mov      x1, x28
L0103  mov      x2, xzr
L0104  bl       FP::op_Addition
L0105  ldr      x1, [sp, #8]
L0106  mov      x2, xzr
L0107  bl       FP::op_LessThanOrEqual
L0108  tbz      w0, #0, L0160
L0109  mov      x0, x21
L0110  mov      x1, x26
L0111  mov      x2, x29
L0112  mov      x3, x22
L0113  bl       SkillRepeatSeckillHandle::CheckCanSeckill
L0114  tbz      w0, #0, L0160
L0115  ldr      x8, [sp, #8]
L0116  mov      x24, x29
L0117  str      x8, [x21, #0x68]
L0118  adrp     x8, ext_00001
L0119  ldr      x8, [x8, #0x7b0]
L0120  ldr      x0, [x8]
L0121  bl       ext_00004
L0122  mov      x1, xzr
L0123  mov      x27, x0
L0124  bl       SkillImpactData::.ctor
L0125  adrp     x8, ext_00184
L0126  ldr      x8, [x8, #0x988]
L0127  ldr      x0, [x8]
L0128  bl       ext_00004
L0129  mov      x1, xzr
L0130  mov      x28, x0
L0131  bl       SkillImpactSource::.ctor
L0132  adrp     x8, ext_00184
L0133  ldr      x8, [x8, #0x950]
L0134  ldr      x0, [x8]
L0135  bl       ext_00004
L0136  mov      x1, xzr
L0137  mov      x29, x0
L0138  bl       DamageInfo::.ctor
L0139  cbz      x29, L0163
L0140  ldr      x8, [x26, #0x28]
L0141  mov      w9, #1
L0142  strb     w9, [x29, #0x28]
L0143  cbz      x8, L0163
L0144  ldr      x0, [x8, #0x188]
L0145  cbz      x0, L0163
L0146  mov      x1, xzr
L0147  bl       ActorData::get_RealHp
L0148  stp      x0, x1, [x29, #0x10]
L0149  cbz      x28, L0163
L0150  ldr      w8, [x21, #0x28]
L0151  ldr      x1, [sp]
L0152  mov      x2, x29
L0153  mov      x3, x27
L0154  str      w8, [x28, #0x10]
L0155  ldr      x0, [x26, #0x28]
L0156  mov      x4, x28
L0157  mov      x5, xzr
L0158  bl       ActorEntityEventHelper::SendSkillImpacted
L0159  mov      x29, x24
L0160  ldr      x0, [x19, #0x10]
L0161  add      w25, w25, #1
L0162  cbnz     x0, L0071
L0163  bl       ext_00011
L0164  ldp      x29, x30, [sp, #0x60]
L0165  ldp      x20, x19, [sp, #0x50]
L0166  ldp      x22, x21, [sp, #0x40]
L0167  ldp      x24, x23, [sp, #0x30]
L0168  ldp      x26, x25, [sp, #0x20]
L0169  ldp      x28, x27, [sp, #0x10]
L0170  add      sp, sp, #0x70
L0171  ret

; 100167  SkillRepeatSeckillHandle::CheckCanSeckill(targetData, skillRatio, skillNeedHpPercent)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00336
L0005  ldrb     w8, [x23, #0x38]
L0006  mov      x22, x3
L0007  mov      x19, x2
L0008  mov      x21, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x2f8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0x38]
L0019  cbz      x21, L0141
L0020  ldrb     w8, [x21, #0x31]
L0021  cbnz     w8, L0027
L0022  ldr      x0, [x21, #0x28]
L0023  cbz      x0, L0141
L0024  mov      x1, xzr
L0025  bl       ActorEntity::get_IsDied
L0026  tbz      w0, #0, L0033
L0027  mov      w0, wzr
L0028  ldp      x19, x30, [sp, #0x30]
L0029  ldp      x21, x20, [sp, #0x20]
L0030  ldp      x23, x22, [sp, #0x10]
L0031  ldp      x25, x24, [sp], #0x40
L0032  ret
L0033  ldr      x0, [x21, #0x28]
L0034  cbz      x0, L0141
L0035  ldr      x8, [x0]
L0036  ldr      x9, [x8, #0x248]
L0037  ldr      x1, [x8, #0x250]
L0038  blr      x9
L0039  ldr      x8, [x20, #0x60]
L0040  tbz      w0, #0, L0045
L0041  cbz      x8, L0141
L0042  ldrb     w9, [x8, #0x70]
L0043  cbnz     w9, L0046
L0044  b        L0027
L0045  cbz      x8, L0141
L0046  adrp     x25, ext_00001
L0047  ldr      x25, [x25, #0x698]
L0048  ldr      x23, [x8, #0x68]
L0049  ldr      x0, [x25]
L0050  ldr      w9, [x0, #0xe0]
L0051  cbnz     w9, L0053
L0052  bl       ext_00016
L0053  mov      w0, wzr
L0054  mov      x1, xzr
L0055  bl       FP::op_Implicit
L0056  mov      x1, x0
L0057  mov      x0, x23
L0058  mov      x2, xzr
L0059  bl       FP::op_GreaterThan
L0060  tbz      w0, #0, L0079
L0061  ldr      x8, [x21, #0x28]
L0062  cbz      x8, L0141
L0063  ldr      x8, [x8, #0x188]
L0064  cbz      x8, L0141
L0065  ldr      x0, [x25]
L0066  ldr      x24, [x8, #0x50]
L0067  ldr      w9, [x0, #0xe0]
L0068  cbnz     w9, L0070
L0069  bl       ext_00016
L0070  mov      x0, x23
L0071  mov      x1, x22
L0072  mov      x2, xzr
L0073  bl       FP::op_Addition
L0074  mov      x1, x0
L0075  mov      x0, x24
L0076  mov      x2, xzr
L0077  bl       FP::op_GreaterThan
L0078  tbnz     w0, #0, L0027
L0079  ldr      x8, [x20, #0x60]
L0080  cbz      x8, L0141
L0081  ldr      w1, [x8, #0x60]
L0082  cmp      w1, #1
L0083  b.lt     L0093
L0084  ldr      x8, [x21, #0x28]
L0085  cbz      x8, L0141
L0086  ldr      x0, [x8, #0xa0]
L0087  cbz      x0, L0141
L0088  mov      x2, xzr
L0089  bl       BuffManger::IsBuffStateSet
L0090  tbz      w0, #0, L0027
L0091  ldr      x8, [x20, #0x60]
L0092  cbz      x8, L0141
L0093  ldr      w1, [x8, #0x64]
L0094  cmp      w1, #1
L0095  b.lt     L0105
L0096  ldr      x8, [x21, #0x28]
L0097  cbz      x8, L0141
L0098  ldr      x0, [x8, #0xa0]
L0099  cbz      x0, L0141
L0100  mov      x2, xzr
L0101  bl       BuffManger::CheckHasBuffID
L0102  tbz      w0, #0, L0027
L0103  ldr      x8, [x20, #0x60]
L0104  cbz      x8, L0141
L0105  ldr      x0, [x25]
L0106  ldr      x21, [x8, #0x58]
L0107  ldr      w9, [x0, #0xe0]
L0108  cbnz     w9, L0110
L0109  bl       ext_00016
L0110  mov      w0, #1
L0111  mov      x1, xzr
L0112  bl       FP::op_Implicit
L0113  mov      x1, x0
L0114  mov      x0, x21
L0115  mov      x2, xzr
L0116  bl       FP::op_LessThan
L0117  tbz      w0, #0, L0139
L0118  ldr      x8, [x20, #0x10]
L0119  cbz      x8, L0141
L0120  ldr      x0, [x8, #0x30]
L0121  cbz      x0, L0141
L0122  mov      x1, xzr
L0123  bl       TSRandom::Next01
L0124  ldr      x8, [x25]
L0125  mov      x20, x0
L0126  ldr      w9, [x8, #0xe0]
L0127  cbnz     w9, L0130
L0128  mov      x0, x8
L0129  bl       ext_00016
L0130  mov      x0, x21
L0131  mov      x1, x19
L0132  mov      x2, xzr
L0133  bl       FP::op_Addition
L0134  mov      x1, x0
L0135  mov      x0, x20
L0136  mov      x2, xzr
L0137  bl       FP::op_GreaterThan
L0138  tbnz     w0, #0, L0027
L0139  mov      w0, #1
L0140  b        L0028
L0141  bl       ext_00011

; 100168  SkillRepeatSeckillHandle::CheckIsLegal()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0x39]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00332
L0007  ldr      x0, [x0, #0x2f8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x39]
L0011  ldr      x8, [x19, #0x60]
L0012  cbz      x8, L0021
L0013  ldr      x8, [x8, #0x48]
L0014  cbz      x8, L0021
L0015  ldr      w8, [x8, #0x10]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  cmp      w8, #1
L0018  cset     w0, eq
L0019  ldr      x20, [sp], #0x20
L0020  ret
L0021  bl       ext_00011
