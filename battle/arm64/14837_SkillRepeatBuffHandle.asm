; 100068  SkillRepeatBuffHandle::.ctor(elemData)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00332
L0006  adrp     x21, ext_00332
L0007  adrp     x22, ext_00332
L0008  ldrb     w8, [x23, #0xff9]
L0009  ldr      x24, [x24, #0x138]
L0010  ldr      x21, [x21, #0x140]
L0011  ldr      x22, [x22, #0x148]
L0012  mov      x19, x1
L0013  mov      x20, x0
L0014  tbnz     w8, #0, L0026
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x140]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x138]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00332
L0022  ldr      x0, [x0, #0x148]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xff9]
L0026  ldr      x0, [x24]
L0027  bl       ext_00004
L0028  ldr      x2, [x21]
L0029  mov      w1, #1
L0030  mov      x21, x0
L0031  bl       ext_00073
L0032  str      x21, [x20, #0x68]
L0033  ldr      x2, [x22]
L0034  mov      x0, x20
L0035  mov      x1, x19
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  b        ext_00335

; 100069  SkillRepeatBuffHandle::GetBuffStackCount()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xffa]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00332
L0007  ldr      x0, [x0, #0x150]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xffa]
L0011  ldr      x8, [x19, #0x60]
L0012  cbz      x8, L0023
L0013  ldrb     w8, [x8, #0x88]
L0014  cbz      w8, L0017
L0015  mov      w0, wzr
L0016  b        L0020
L0017  ldr      x8, [x19, #0x18]
L0018  cbz      x8, L0023
L0019  ldr      w0, [x8, #0x20]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldr      x20, [sp], #0x20
L0022  ret
L0023  bl       ext_00011

; 100070  SkillRepeatBuffHandle::OnHitScene(caster, triggerData, skillGid)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xffb]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x150]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xffb]
L0012  ldr      x8, [x20, #0x60]
L0013  cbz      x8, L0037
L0014  ldr      x8, [x8, #0x60]
L0015  cbz      x8, L0037
L0016  ldrb     w9, [x8, #0x10]
L0017  cbz      w9, L0028
L0018  ldr      w9, [x8, #0x14]
L0019  cmp      w9, #1
L0020  b.ne     L0028
L0021  cbz      x19, L0037
L0022  ldr      x0, [x19, #0xa0]
L0023  cbz      x0, L0037
L0024  ldr      w1, [x8, #0x18]
L0025  mov      x2, xzr
L0026  bl       BuffManger::IsBuffStateSet
L0027  tbz      w0, #0, L0034
L0028  mov      x1, x19
L0029  mov      x2, x19
L0030  ldp      x19, x30, [sp, #0x10]
L0031  mov      x0, x20
L0032  ldp      x21, x20, [sp], #0x20
L0033  b        SkillRepeatBuffHandle::AddBuff
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 100071  SkillRepeatBuffHandle::AddBuff(target, caster)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x23, ext_00332
L0006  ldrb     w8, [x20, #0xffc]
L0007  ldr      x23, [x23, #0x158]
L0008  mov      x21, x2
L0009  mov      x22, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0035
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0xb28]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x160]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00332
L0022  ldr      x0, [x0, #0x150]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00332
L0025  ldr      x0, [x0, #0x168]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00332
L0028  ldr      x0, [x0, #0x158]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00332
L0031  ldr      x0, [x0, #0x170]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0xffc]
L0035  ldr      x0, [x23]
L0036  bl       ext_00004
L0037  mov      x1, xzr
L0038  mov      x20, x0
L0039  bl       ext_00015
L0040  cbz      x20, L0149
L0041  stp      x19, x22, [x20, #0x10]
L0042  str      x21, [x20, #0x20]
L0043  ldr      x9, [x19, #0x10]
L0044  cbz      x9, L0149
L0045  ldr      x8, [x19, #0x60]
L0046  cbz      x8, L0149
L0047  ldr      x0, [x9, #0x60]
L0048  cbz      x0, L0149
L0049  ldr      x1, [x8, #0x78]
L0050  mov      x2, xzr
L0051  bl       SkillDamageHelper::TestRate
L0052  tbz      w0, #0, L0135
L0053  ldr      x8, [x19, #0x60]
L0054  cbz      x8, L0149
L0055  adrp     x22, ext_00001
L0056  ldr      x22, [x22, #0x698]
L0057  ldr      x21, [x8, #0x80]
L0058  ldr      x0, [x22]
L0059  ldr      w9, [x0, #0xe0]
L0060  cbnz     w9, L0063
L0061  bl       ext_00016
L0062  ldr      x0, [x22]
L0063  ldr      x8, [x0, #0xb8]
L0064  mov      x0, x21
L0065  mov      x2, xzr
L0066  ldr      x1, [x8, #0x30]
L0067  bl       FP::op_LessThanOrEqual
L0068  ldr      x8, [x19, #0x10]
L0069  cbz      x8, L0149
L0070  tbz      w0, #0, L0092
L0071  ldr      x21, [x8, #0x60]
L0072  ldp      x22, x20, [x20, #0x18]
L0073  mov      x0, x19
L0074  bl       SkillRepeatBuffHandle::GetBuffId
L0075  ldr      w23, [x19, #0x28]
L0076  mov      w24, w0
L0077  mov      x0, x19
L0078  bl       SkillRepeatBuffHandle::GetBuffStackCount
L0079  cbz      x21, L0149
L0080  mov      w5, w0
L0081  mov      x0, x21
L0082  mov      x1, x22
L0083  mov      x2, x20
L0084  mov      w4, w23
L0085  ldp      x19, x30, [sp, #0x30]
L0086  ldp      x21, x20, [sp, #0x20]
L0087  ldp      x23, x22, [sp, #0x10]
L0088  mov      w3, w24
L0089  mov      x6, xzr
L0090  ldr      x24, [sp], #0x40
L0091  b        SkillDamageHelper::AddBuff
L0092  ldr      x9, [x19, #0x60]
L0093  cbz      x9, L0149
L0094  adrp     x10, ext_00023
L0095  ldr      x10, [x10, #0xb28]
L0096  adrp     x23, ext_00332
L0097  ldr      x21, [x8, #0x58]
L0098  ldr      x22, [x9, #0x80]
L0099  ldr      x0, [x10]
L0100  ldr      x23, [x23, #0x168]
L0101  bl       ext_00004
L0102  ldr      x2, [x23]
L0103  mov      x1, x20
L0104  mov      x3, xzr
L0105  mov      x23, x0
L0106  bl       ext_00024
L0107  cbz      x21, L0149
L0108  adrp     x8, ext_00332
L0109  ldr      x8, [x8, #0x170]
L0110  mov      x0, x21
L0111  mov      x2, x22
L0112  mov      x3, x23
L0113  ldr      x1, [x8]
L0114  mov      x4, xzr
L0115  bl       FTimerMgr::CreateOnceTimer
L0116  ldr      x8, [x19, #0x68]
L0117  cbz      x8, L0149
L0118  adrp     x10, ext_00332
L0119  ldr      x10, [x10, #0x160]
L0120  ldr      w11, [x8, #0x1c]
L0121  ldr      x9, [x8, #0x10]
L0122  ldr      x10, [x10]
L0123  add      w11, w11, #1
L0124  str      w11, [x8, #0x1c]
L0125  cbz      x9, L0149
L0126  ldrsw    x11, [x8, #0x18]
L0127  ldr      w12, [x9, #0x18]
L0128  mov      x1, x0
L0129  cmp      w11, w12
L0130  b.hs     L0140
L0131  add      w10, w11, #1
L0132  add      x9, x9, x11, lsl #3
L0133  str      w10, [x8, #0x18]
L0134  str      x1, [x9, #0x20]
L0135  ldp      x19, x30, [sp, #0x30]
L0136  ldp      x21, x20, [sp, #0x20]
L0137  ldp      x23, x22, [sp, #0x10]
L0138  ldr      x24, [sp], #0x40
L0139  ret
L0140  ldr      x9, [x10, #0x20]
L0141  ldp      x19, x30, [sp, #0x30]
L0142  ldp      x21, x20, [sp, #0x20]
L0143  ldp      x23, x22, [sp, #0x10]
L0144  ldr      x9, [x9, #0xc0]
L0145  mov      x0, x8
L0146  ldr      x2, [x9, #0x70]
L0147  ldr      x24, [sp], #0x40
L0148  b        ext_00075
L0149  bl       ext_00011

; 100072  SkillRepeatBuffHandle::OnShootTarget(caster, shootData, skillGid)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xffd]
L0007  mov      x21, x2
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x178]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x180]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xe20]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00332
L0021  ldr      x0, [x0, #0x150]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0xffd]
L0025  ldr      x8, [x20, #0x60]
L0026  cbz      x8, L0167
L0027  ldr      w8, [x8, #0x58]
L0028  cmp      w8, #3
L0029  b.hi     L0161
L0030  adrp     x9, ext_00114
L0031  add      x9, x9, #0xd4e
L0032  adr      x10, L0036
L0033  ldrb     w11, [x9, x8]
L0034  add      x10, x10, x11, lsl #2
L0035  br       x10
L0036  mov      x0, x20
L0037  mov      x1, x19
L0038  bl       SkillRepeatBuffHandle::CheckConditionEnough
L0039  tbz      w0, #0, L0161
L0040  mov      x0, x20
L0041  mov      x1, x19
L0042  b        L0079
L0043  cbz      x19, L0167
L0044  ldr      x8, [x19]
L0045  mov      x0, x19
L0046  ldr      x9, [x8, #0x2d8]
L0047  ldr      x1, [x8, #0x2e0]
L0048  blr      x9
L0049  mov      x21, x0
L0050  b        L0073
L0051  cbz      x19, L0167
L0052  ldr      x8, [x19]
L0053  mov      x0, x19
L0054  ldr      x9, [x8, #0x2d8]
L0055  ldr      x1, [x8, #0x2e0]
L0056  blr      x9
L0057  mov      x21, x0
L0058  mov      x0, x20
L0059  mov      x1, x19
L0060  bl       SkillRepeatBuffHandle::CheckConditionEnough
L0061  tbz      w0, #0, L0066
L0062  mov      x0, x20
L0063  mov      x1, x21
L0064  mov      x2, x19
L0065  bl       SkillRepeatBuffHandle::AddBuff
L0066  cbz      x21, L0167
L0067  ldr      x8, [x21]
L0068  mov      x0, x21
L0069  mov      x1, x19
L0070  ldp      x9, x2, [x8, #0x138]
L0071  blr      x9
L0072  tbnz     w0, #0, L0161
L0073  mov      x0, x20
L0074  mov      x1, x21
L0075  bl       SkillRepeatBuffHandle::CheckConditionEnough
L0076  tbz      w0, #0, L0161
L0077  mov      x0, x20
L0078  mov      x1, x21
L0079  mov      x2, x19
L0080  ldp      x19, x30, [sp, #0x40]
L0081  ldp      x21, x20, [sp, #0x30]
L0082  ldp      x23, x22, [sp, #0x20]
L0083  ldp      x25, x24, [sp, #0x10]
L0084  ldr      x26, [sp], #0x50
L0085  b        SkillRepeatBuffHandle::AddBuff
L0086  cbz      x21, L0167
L0087  ldr      x21, [x21, #0x10]
L0088  cbz      x21, L0167
L0089  ldr      w24, [x21, #0x18]
L0090  cmp      w24, #1
L0091  b.lt     L0161
L0092  adrp     x25, ext_00332
L0093  adrp     x26, ext_00001
L0094  ldr      x25, [x25, #0x180]
L0095  ldr      x26, [x26, #0xe20]
L0096  mov      w22, wzr
L0097  ldr      x2, [x25]
L0098  mov      x0, x21
L0099  mov      w1, w22
L0100  bl       ext_00039
L0101  cbz      x0, L0167
L0102  ldr      x23, [x0, #0x28]
L0103  mov      x0, x20
L0104  mov      x1, x23
L0105  bl       SkillRepeatBuffHandle::CheckConditionEnough
L0106  tbz      w0, #0, L0158
L0107  ldr      x8, [x20, #0x60]
L0108  cbz      x8, L0167
L0109  ldr      x8, [x8, #0x60]
L0110  cbz      x8, L0167
L0111  ldr      w8, [x8, #0x14]
L0112  cmp      w8, #2
L0113  b.ne     L0150
L0114  cbz      x23, L0167
L0115  ldr      x8, [x23]
L0116  mov      x0, x23
L0117  ldp      x9, x1, [x8, #0x1e8]
L0118  blr      x9
L0119  cmp      w0, #2
L0120  b.ne     L0161
L0121  ldr      x8, [x23]
L0122  ldr      x1, [x26]
L0123  ldrb     w10, [x8, #0x130]
L0124  ldrb     w9, [x1, #0x130]
L0125  cmp      w10, w9
L0126  b.lo     L0168
L0127  ldr      x8, [x8, #0xc8]
L0128  add      x8, x8, x9, lsl #3
L0129  ldur     x8, [x8, #-8]
L0130  cmp      x8, x1
L0131  b.ne     L0168
L0132  mov      x0, x23
L0133  mov      x1, xzr
L0134  mov      x2, xzr
L0135  bl       ActorEntity::op_Equality
L0136  tbnz     w0, #0, L0161
L0137  ldr      x8, [x23, #0x248]
L0138  cbz      x8, L0161
L0139  ldr      x9, [x20, #0x60]
L0140  cbz      x9, L0167
L0141  ldr      x9, [x9, #0x60]
L0142  cbz      x9, L0167
L0143  ldr      w9, [x9, #0x20]
L0144  cbz      w9, L0150
L0145  ldrb     w8, [x8, #0x28]
L0146  and      w9, w9, #0xff
L0147  sub      w9, w9, #1
L0148  cmp      w9, w8
L0149  b.ne     L0161
L0150  mov      x0, x23
L0151  mov      x1, xzr
L0152  bl       ActorEntityHelper::IsDied
L0153  tbnz     w0, #0, L0158
L0154  mov      x0, x20
L0155  mov      x1, x23
L0156  mov      x2, x19
L0157  bl       SkillRepeatBuffHandle::AddBuff
L0158  add      w22, w22, #1
L0159  cmp      w24, w22
L0160  b.ne     L0097
L0161  ldp      x19, x30, [sp, #0x40]
L0162  ldp      x21, x20, [sp, #0x30]
L0163  ldp      x23, x22, [sp, #0x20]
L0164  ldp      x25, x24, [sp, #0x10]
L0165  ldr      x26, [sp], #0x50
L0166  ret
L0167  bl       ext_00011
L0168  mov      x0, x23
L0169  bl       ext_00111

; 100073  SkillRepeatBuffHandle::CheckConditionEnough(entity)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xffe]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x150]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xffe]
L0012  ldr      x8, [x20, #0x60]
L0013  cbz      x8, L0034
L0014  ldr      x8, [x8, #0x60]
L0015  cbz      x8, L0034
L0016  ldrb     w9, [x8, #0x10]
L0017  cbz      w9, L0028
L0018  ldr      w9, [x8, #0x14]
L0019  cmp      w9, #1
L0020  b.ne     L0028
L0021  cbz      x19, L0034
L0022  ldr      x0, [x19, #0xa0]
L0023  cbz      x0, L0034
L0024  ldr      w1, [x8, #0x18]
L0025  mov      x2, xzr
L0026  bl       BuffManger::IsBuffStateSet
L0027  tbz      w0, #0, L0032
L0028  mov      w0, #1
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldp      x21, x20, [sp], #0x20
L0031  ret
L0032  mov      w0, wzr
L0033  b        L0029
L0034  bl       ext_00011

; 100074  SkillRepeatBuffHandle::OnTranslateFinish(caster, transId, skillGid)
L0000  ldr      x8, [x0]
L0001  mov      w2, w3
L0002  ldr      x4, [x8, #0x258]
L0003  ldr      x3, [x8, #0x260]
L0004  br       x4

; 100075  SkillRepeatBuffHandle::OnSelfTrigger(caster, skillGid)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xfff]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x150]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xfff]
L0012  ldr      x8, [x20, #0x60]
L0013  cbz      x8, L0037
L0014  ldr      x8, [x8, #0x60]
L0015  cbz      x8, L0037
L0016  ldrb     w9, [x8, #0x10]
L0017  cbz      w9, L0028
L0018  ldr      w9, [x8, #0x14]
L0019  cmp      w9, #1
L0020  b.ne     L0028
L0021  cbz      x19, L0037
L0022  ldr      x0, [x19, #0xa0]
L0023  cbz      x0, L0037
L0024  ldr      w1, [x8, #0x18]
L0025  mov      x2, xzr
L0026  bl       BuffManger::IsBuffStateSet
L0027  tbz      w0, #0, L0034
L0028  mov      x1, x19
L0029  mov      x2, x19
L0030  ldp      x19, x30, [sp, #0x10]
L0031  mov      x0, x20
L0032  ldp      x21, x20, [sp], #0x20
L0033  b        SkillRepeatBuffHandle::AddBuff
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 100076  SkillRepeatBuffHandle::GetBuffId()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xc40]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x150]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20]
L0014  ldr      x8, [x19, #0x60]
L0015  cbz      x8, L0047
L0016  ldr      w9, [x8, #0x68]
L0017  cbz      w9, L0043
L0018  adrp     x8, ext_00001
L0019  ldr      x8, [x8, #0xc40]
L0020  ldr      x0, [x8]
L0021  bl       ext_00030
L0022  cbz      x0, L0047
L0023  ldr      w1, [x19, #0x28]
L0024  mov      x2, xzr
L0025  bl       SkillConfigMgr::GetSkillBaseConfig
L0026  ldr      x8, [x19, #0x60]
L0027  cbz      x8, L0047
L0028  ldrsw    x8, [x8, #0x70]
L0029  tbnz     w8, #0x1f, L0041
L0030  cbz      x0, L0047
L0031  ldr      x9, [x0, #0x60]
L0032  cbz      x9, L0047
L0033  ldr      w10, [x9, #0x18]
L0034  cmp      w8, w10
L0035  b.ge     L0041
L0036  cmp      w8, w10
L0037  b.hs     L0048
L0038  add      x8, x9, x8, lsl #2
L0039  ldr      w0, [x8, #0x20]
L0040  b        L0044
L0041  mov      w0, wzr
L0042  b        L0044
L0043  ldr      w0, [x8, #0x6c]
L0044  ldp      x19, x30, [sp, #0x10]
L0045  ldr      x20, [sp], #0x20
L0046  ret
L0047  bl       ext_00011
L0048  bl       ext_00012

; 100077  SkillRepeatBuffHandle::OnDestroy()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00336
L0004  ldrb     w8, [x20, #1]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x188]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x190]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x198]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #1]
L0018  str      xzr, [sp, #8]
L0019  ldr      x0, [x19, #0x68]
L0020  cbz      x0, L0041
L0021  adrp     x21, ext_00332
L0022  ldr      x21, [x21, #0x198]
L0023  mov      w20, wzr
L0024  ldr      w2, [x0, #0x18]
L0025  cmp      w20, w2
L0026  b.ge     L0042
L0027  ldr      x2, [x21]
L0028  mov      w1, w20
L0029  bl       ext_00039
L0030  str      x0, [sp, #8]
L0031  ldr      x8, [x19, #0x10]
L0032  cbz      x8, L0041
L0033  ldr      x0, [x8, #0x58]
L0034  cbz      x0, L0041
L0035  add      x1, sp, #8
L0036  mov      x2, xzr
L0037  bl       FTimerMgr::DestroyTimer
L0038  ldr      x0, [x19, #0x68]
L0039  add      w20, w20, #1
L0040  cbnz     x0, L0024
L0041  bl       ext_00011
L0042  ldr      w8, [x0, #0x1c]
L0043  cmp      w2, #1
L0044  add      w8, w8, #1
L0045  stp      wzr, w8, [x0, #0x18]
L0046  b.lt     L0051
L0047  ldr      x0, [x0, #0x10]
L0048  mov      w1, wzr
L0049  mov      x3, xzr
L0050  bl       ext_00059
L0051  ldp      x19, x30, [sp, #0x20]
L0052  ldp      x21, x20, [sp, #0x10]
L0053  add      sp, sp, #0x30
L0054  ret
