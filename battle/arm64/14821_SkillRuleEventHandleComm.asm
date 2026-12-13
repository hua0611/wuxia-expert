; 99963  SkillRuleEventHandleComm::get_Context()
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 99964  SkillRuleEventHandleComm::get_SkillAttackCD()
L0000  ldr      x0, [x0, #0x30]
L0001  ret

; 99965  SkillRuleEventHandleComm::set_CanTrigger(value)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x79]
L0002  ret

; 99966  SkillRuleEventHandleComm::get_ElemData()
L0000  ldr      x0, [x0, #0x80]
L0001  ret

; 99967  SkillRuleEventHandleComm::set_ElemData(value)
L0000  str      x1, [x0, #0x80]
L0001  ret

; 99968  SkillRuleEventHandleComm::get_CasterActor()
L0000  ldr      x0, [x0, #0x88]
L0001  ret

; 99969  SkillRuleEventHandleComm::set_CasterActor(value)
L0000  str      x1, [x0, #0x88]
L0001  ret

; 99970  SkillRuleEventHandleComm::Init(context, skillId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x23, #0xfd0]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      w20, w2
L0008  mov      x21, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xc40]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0xfd0]
L0019  str      x21, [x19, #0x10]
L0020  str      w20, [x19, #0x18]
L0021  ldr      x0, [x22]
L0022  adrp     x21, ext_00001
L0023  ldr      w8, [x0, #0xe0]
L0024  ldr      x21, [x21, #0xc40]
L0025  cbnz     w8, L0028
L0026  bl       ext_00016
L0027  ldr      x0, [x22]
L0028  ldr      x8, [x0, #0xb8]
L0029  movi     v0.2d, #0000000000000000
L0030  ldr      x8, [x8, #0x30]
L0031  str      d0, [x19, #0x28]
L0032  str      d0, [x19, #0x48]
L0033  str      wzr, [x19, #0x50]
L0034  str      x8, [x19, #0x20]
L0035  ldr      x0, [x21]
L0036  bl       ext_00030
L0037  cbz      x0, L0048
L0038  mov      w1, w20
L0039  mov      x2, xzr
L0040  bl       SkillConfigMgr::GetSkillBaseConfig
L0041  cbz      x0, L0044
L0042  ldr      x8, [x0, #0x38]
L0043  str      x8, [x19, #0x30]
L0044  ldp      x19, x30, [sp, #0x20]
L0045  ldp      x21, x20, [sp, #0x10]
L0046  ldp      x23, x22, [sp], #0x30
L0047  ret
L0048  bl       ext_00011

; 99971  SkillRuleEventHandleComm::Trigger(caster, playData, elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  mov      x21, x2
L0004  mov      x22, x1
L0005  mov      x19, x0
L0006  mov      x0, x1
L0007  mov      x1, xzr
L0008  mov      x2, xzr
L0009  mov      x20, x3
L0010  bl       ActorEntity::op_Equality
L0011  tbnz     w0, #0, L0044
L0012  cbz      x20, L0070
L0013  ldr      x8, [x20, #0x48]
L0014  cbz      x8, L0070
L0015  ldr      w8, [x8, #0x4c]
L0016  cmp      w8, #1
L0017  b.lt     L0021
L0018  ldr      w9, [x19, #0x2c]
L0019  cmp      w9, w8
L0020  b.ge     L0044
L0021  ldr      w8, [x20, #0x60]
L0022  mov      w0, wzr
L0023  sub      w8, w8, #1
L0024  cmp      w8, #5
L0025  b.hi     L0066
L0026  adrp     x9, ext_00114
L0027  add      x9, x9, #0xd36
L0028  adr      x10, L0032
L0029  ldrb     w11, [x9, x8]
L0030  add      x10, x10, x11, lsl #2
L0031  br       x10
L0032  mov      x0, x19
L0033  mov      x1, x22
L0034  mov      x2, x21
L0035  mov      x3, x20
L0036  bl       SkillRuleEventHandleComm::TriggerHitLockTarget
L0037  b        L0057
L0038  mov      x0, x19
L0039  mov      x1, x22
L0040  mov      x2, x20
L0041  mov      x3, x21
L0042  bl       SkillRuleEventHandleComm::TriggerSelfEvent
L0043  tbnz     w0, #0, L0057
L0044  mov      w0, wzr
L0045  b        L0066
L0046  mov      x0, x19
L0047  mov      x1, x22
L0048  mov      x2, x20
L0049  mov      x3, x21
L0050  bl       SkillRuleEventHandleComm::TriggerSelectEnemy
L0051  b        L0057
L0052  ldr      x3, [x20, #0x90]
L0053  mov      x0, x19
L0054  mov      x1, x22
L0055  mov      x2, x21
L0056  bl       SkillRuleEventHandleComm::TriggerHitGroundEvent
L0057  ldr      x8, [x20, #0x48]
L0058  cbz      x8, L0070
L0059  ldr      w8, [x8, #0x4c]
L0060  cmp      w8, #1
L0061  b.lt     L0065
L0062  ldr      w8, [x19, #0x2c]
L0063  add      w8, w8, #1
L0064  str      w8, [x19, #0x2c]
L0065  mov      w0, #1
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  ldr      x22, [sp], #0x30
L0069  ret
L0070  bl       ext_00011

; 99972  SkillRuleEventHandleComm::TriggerHitLockTarget(caster, playData, elemData)
L0000  sub      sp, sp, #0x140
L0001  str      x28, [sp, #0xe0]
L0002  stp      x27, x26, [sp, #0xf0]
L0003  stp      x25, x24, [sp, #0x100]
L0004  stp      x23, x22, [sp, #0x110]
L0005  stp      x21, x20, [sp, #0x120]
L0006  stp      x19, x30, [sp, #0x130]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xfd1]
L0009  mov      x25, x3
L0010  mov      x19, x2
L0011  mov      x24, x1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0028
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x40]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0x48]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0x50]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x688]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0xfd1]
L0028  cbz      x19, L0127
L0029  ldr      x21, [x19, #0x20]
L0030  mov      x1, xzr
L0031  mov      x0, x21
L0032  bl       ActorEntityHelper::IsDied
L0033  tbnz     w0, #0, L0119
L0034  cbz      x24, L0127
L0035  ldr      x8, [x24, #0x228]
L0036  cbz      x8, L0127
L0037  adrp     x26, ext_00241
L0038  ldr      x26, [x26, #0x50]
L0039  ldr      x23, [x8, #0x38]
L0040  ldr      x0, [x26]
L0041  bl       ext_00030
L0042  cbz      x0, L0127
L0043  adrp     x8, ext_00241
L0044  ldr      x8, [x8, #0x40]
L0045  ldr      x1, [x8]
L0046  bl       ext_00058
L0047  cbz      x25, L0127
L0048  ldr      x8, [x25, #0x68]
L0049  cbz      x8, L0127
L0050  cbz      x21, L0127
L0051  adrp     x27, ext_00001
L0052  ldrb     w25, [x8, #0x10]
L0053  ldr      x27, [x27, #0x688]
L0054  mov      x22, x0
L0055  add      x8, sp, #0xa0
L0056  mov      x0, x21
L0057  mov      x1, xzr
L0058  bl       ActorEntity::get_Position
L0059  ldr      x8, [sp, #0xb0]
L0060  ldr      q0, [sp, #0xa0]
L0061  mov      x0, x24
L0062  mov      x1, xzr
L0063  str      x8, [sp, #0xd0]
L0064  add      x8, sp, #0x80
L0065  str      q0, [sp, #0xc0]
L0066  bl       ActorEntity::get_Position
L0067  ldr      q0, [sp, #0x80]
L0068  ldr      x8, [sp, #0x90]
L0069  ldr      x0, [x27]
L0070  str      q0, [sp, #0xa0]
L0071  str      x8, [sp, #0xb0]
L0072  ldr      w8, [x0, #0xe0]
L0073  cbnz     w8, L0075
L0074  bl       ext_00016
L0075  ldr      x8, [sp, #0xd0]
L0076  ldr      q0, [sp, #0xc0]
L0077  ldr      q1, [sp, #0xa0]
L0078  ldr      x9, [sp, #0xb0]
L0079  str      x8, [sp, #0x60]
L0080  add      x8, sp, #0x68
L0081  add      x0, sp, #0x50
L0082  add      x1, sp, #0x30
L0083  mov      x2, xzr
L0084  str      q0, [sp, #0x50]
L0085  str      q1, [sp, #0x30]
L0086  str      x9, [sp, #0x40]
L0087  bl       TSVector::op_Subtraction
L0088  ldur     q0, [sp, #0x68]
L0089  ldr      x8, [sp, #0x78]
L0090  str      q0, [sp, #0x80]
L0091  str      x8, [sp, #0x90]
L0092  cbz      x22, L0127
L0093  ldr      q0, [sp, #0x80]
L0094  ldr      x8, [sp, #0x90]
L0095  add      x3, sp, #0x10
L0096  mov      x0, x22
L0097  mov      x1, x21
L0098  mov      w2, w25
L0099  mov      x4, xzr
L0100  mov      x5, xzr
L0101  str      q0, [sp, #0x10]
L0102  str      x8, [sp, #0x20]
L0103  bl       SkillTriggleShootData::Set
L0104  cbz      x23, L0127
L0105  ldr      w1, [x20, #0x18]
L0106  ldr      w3, [x19, #0x10]
L0107  mov      x0, x23
L0108  mov      x2, x22
L0109  mov      x4, xzr
L0110  bl       SkillRepeatMgr::TriggerShootEvent
L0111  ldr      x0, [x26]
L0112  bl       ext_00030
L0113  cbz      x0, L0127
L0114  adrp     x8, ext_00241
L0115  ldr      x8, [x8, #0x48]
L0116  mov      x1, x22
L0117  ldr      x2, [x8]
L0118  bl       ext_00065
L0119  ldp      x19, x30, [sp, #0x130]
L0120  ldp      x21, x20, [sp, #0x120]
L0121  ldp      x23, x22, [sp, #0x110]
L0122  ldp      x25, x24, [sp, #0x100]
L0123  ldp      x27, x26, [sp, #0xf0]
L0124  ldr      x28, [sp, #0xe0]
L0125  add      sp, sp, #0x140
L0126  ret
L0127  bl       ext_00011

; 99973  SkillRuleEventHandleComm::TriggerSelectEnemy(casterActor, elemData, playData)
L0000  sub      sp, sp, #0x160
L0001  stp      x28, x27, [sp, #0x100]
L0002  stp      x26, x25, [sp, #0x110]
L0003  stp      x24, x23, [sp, #0x120]
L0004  stp      x22, x21, [sp, #0x130]
L0005  stp      x20, x19, [sp, #0x140]
L0006  stp      x29, x30, [sp, #0x150]
L0007  adrp     x22, ext_00000
L0008  ldrb     w8, [x22, #0xfd2]
L0009  mov      x19, x3
L0010  mov      x23, x2
L0011  mov      x20, x1
L0012  mov      x21, x0
L0013  tbnz     w8, #0, L0025
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xcb0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xcb8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x688]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0xfd2]
L0025  cbz      x23, L0149
L0026  ldr      x8, [x21, #0x10]
L0027  cbz      x8, L0149
L0028  cbz      x20, L0149
L0029  ldr      x22, [x21, #0x98]
L0030  ldr      x27, [x23, #0x80]
L0031  ldr      x23, [x8, #0x40]
L0032  add      x8, sp, #0xc0
L0033  mov      x0, x20
L0034  mov      x1, xzr
L0035  bl       ActorEntity::get_Position
L0036  ldr      q0, [sp, #0xc0]
L0037  ldr      x8, [sp, #0xd0]
L0038  str      q0, [sp, #0xe0]
L0039  str      x8, [sp, #0xf0]
L0040  cbz      x27, L0149
L0041  cbz      x23, L0149
L0042  ldr      w2, [x20, #0x58]
L0043  ldr      w5, [x27, #0x3c]
L0044  ldr      q0, [sp, #0xe0]
L0045  ldr      x8, [sp, #0xf0]
L0046  ldr      x3, [x27, #0x48]
L0047  add      x1, sp, #0xa0
L0048  mov      x0, x23
L0049  mov      x4, x22
L0050  mov      w6, wzr
L0051  mov      x7, xzr
L0052  str      q0, [sp, #0xa0]
L0053  str      x8, [sp, #0xb0]
L0054  bl       ActorEntityMgr::FindNearEnemyActor
L0055  cbz      x22, L0149
L0056  ldr      w8, [x22, #0x18]
L0057  cmp      w8, #1
L0058  b.lt     L0140
L0059  adrp     x28, ext_00001
L0060  adrp     x29, ext_00001
L0061  ldr      x28, [x28, #0xcb8]
L0062  ldr      x29, [x29, #0x688]
L0063  mov      w23, wzr
L0064  ldr      x2, [x28]
L0065  mov      x0, x22
L0066  mov      w1, w23
L0067  bl       ext_00039
L0068  mov      x25, x0
L0069  mov      x0, x21
L0070  bl       SkillRuleEventHandleComm::GetSelectShootData
L0071  cbz      x25, L0149
L0072  ldrb     w26, [x27, #0x39]
L0073  mov      x24, x0
L0074  add      x8, sp, #0xc0
L0075  mov      x0, x25
L0076  mov      x1, xzr
L0077  bl       ActorEntity::get_Position
L0078  ldr      x8, [sp, #0xd0]
L0079  ldr      q0, [sp, #0xc0]
L0080  mov      x0, x20
L0081  mov      x1, xzr
L0082  str      x8, [sp, #0xf0]
L0083  add      x8, sp, #0x80
L0084  str      q0, [sp, #0xe0]
L0085  bl       ActorEntity::get_Position
L0086  ldr      q0, [sp, #0x80]
L0087  ldr      x8, [sp, #0x90]
L0088  ldr      x0, [x29]
L0089  str      q0, [sp, #0xc0]
L0090  str      x8, [sp, #0xd0]
L0091  ldr      w8, [x0, #0xe0]
L0092  cbnz     w8, L0094
L0093  bl       ext_00016
L0094  ldr      x8, [sp, #0xf0]
L0095  ldr      q0, [sp, #0xe0]
L0096  ldr      q1, [sp, #0xc0]
L0097  ldr      x9, [sp, #0xd0]
L0098  str      x8, [sp, #0x60]
L0099  add      x8, sp, #0x68
L0100  add      x0, sp, #0x50
L0101  add      x1, sp, #0x30
L0102  mov      x2, xzr
L0103  str      q0, [sp, #0x50]
L0104  str      q1, [sp, #0x30]
L0105  str      x9, [sp, #0x40]
L0106  bl       TSVector::op_Subtraction
L0107  ldur     q0, [sp, #0x68]
L0108  ldr      x8, [sp, #0x78]
L0109  str      q0, [sp, #0x80]
L0110  str      x8, [sp, #0x90]
L0111  cbz      x24, L0149
L0112  ldr      q0, [sp, #0x80]
L0113  ldr      x8, [sp, #0x90]
L0114  add      x3, sp, #0x10
L0115  mov      x0, x24
L0116  mov      x1, x25
L0117  mov      w2, w26
L0118  mov      x4, xzr
L0119  mov      x5, xzr
L0120  str      q0, [sp, #0x10]
L0121  str      x8, [sp, #0x20]
L0122  bl       SkillTriggleShootData::Set
L0123  ldr      x8, [x20, #0x228]
L0124  cbz      x8, L0149
L0125  ldr      x0, [x8, #0x38]
L0126  ldr      w1, [x21, #0x18]
L0127  cbz      x19, L0131
L0128  ldr      w3, [x19, #0x10]
L0129  cbnz     x0, L0133
L0130  b        L0149
L0131  mov      w3, wzr
L0132  cbz      x0, L0149
L0133  mov      x2, x24
L0134  mov      x4, xzr
L0135  bl       SkillRepeatMgr::TriggerShootEvent
L0136  ldr      w8, [x22, #0x18]
L0137  add      w23, w23, #1
L0138  cmp      w23, w8
L0139  b.lt     L0064
L0140  ldp      x29, x30, [sp, #0x150]
L0141  ldp      x20, x19, [sp, #0x140]
L0142  ldp      x22, x21, [sp, #0x130]
L0143  ldp      x24, x23, [sp, #0x120]
L0144  ldp      x26, x25, [sp, #0x110]
L0145  ldp      x28, x27, [sp, #0x100]
L0146  mov      w0, #1
L0147  add      sp, sp, #0x160
L0148  ret
L0149  bl       ext_00011

; 99974  SkillRuleEventHandleComm::TriggerSelfEvent(casterActor, elemData, playData)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00000
L0006  ldrb     w8, [x23, #0xfd3]
L0007  mov      x21, x3
L0008  mov      x22, x2
L0009  mov      x20, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x23, #0xfd3]
L0017  mov      x0, x19
L0018  mov      x1, x20
L0019  mov      x2, x22
L0020  bl       SkillRuleEventHandleComm::CanTriggerEvent
L0021  tbz      w0, #0, L0400
L0022  cbz      x22, L0408
L0023  ldr      x26, [x22, #0x88]
L0024  cbz      x26, L0408
L0025  adrp     x27, ext_00001
L0026  ldr      x27, [x27, #0x698]
L0027  ldr      x22, [x26, #0x70]
L0028  ldr      x0, [x27]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0033
L0031  bl       ext_00016
L0032  ldr      x0, [x27]
L0033  ldr      x9, [x0, #0xb8]
L0034  ldr      w8, [x26, #0x58]
L0035  ldr      x24, [x26, #0x60]
L0036  ldr      x23, [x9, #0x30]
L0037  cmp      w8, #2
L0038  b.eq     L0066
L0039  cmp      w8, #1
L0040  b.ne     L0090
L0041  ldr      w8, [x0, #0xe0]
L0042  cbnz     w8, L0044
L0043  bl       ext_00016
L0044  mov      w0, #1
L0045  mov      x1, xzr
L0046  bl       FP::op_Implicit
L0047  mov      x1, x0
L0048  mov      x0, x24
L0049  mov      x2, xzr
L0050  bl       FP::op_LessThan
L0051  tbz      w0, #0, L0090
L0052  cbz      x20, L0408
L0053  ldr      x8, [x20, #0x188]
L0054  cbz      x8, L0408
L0055  ldr      x0, [x27]
L0056  ldr      x25, [x8, #0x50]
L0057  ldr      w9, [x0, #0xe0]
L0058  cbnz     w9, L0060
L0059  bl       ext_00016
L0060  mov      x0, x25
L0061  mov      x1, x24
L0062  mov      x2, xzr
L0063  bl       FP::op_LessThan
L0064  tbz      w0, #0, L0090
L0065  b        L0400
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0069
L0068  bl       ext_00016
L0069  mov      w0, wzr
L0070  mov      x1, xzr
L0071  bl       FP::op_Implicit
L0072  mov      x1, x0
L0073  mov      x0, x24
L0074  mov      x2, xzr
L0075  bl       FP::op_GreaterThan
L0076  tbz      w0, #0, L0090
L0077  cbz      x20, L0408
L0078  ldr      x8, [x20, #0x188]
L0079  cbz      x8, L0408
L0080  ldr      x0, [x27]
L0081  ldr      x25, [x8, #0x50]
L0082  ldr      w9, [x0, #0xe0]
L0083  cbnz     w9, L0085
L0084  bl       ext_00016
L0085  mov      x0, x25
L0086  mov      x1, x24
L0087  mov      x2, xzr
L0088  bl       FP::op_GreaterThan
L0089  tbnz     w0, #0, L0400
L0090  ldr      w8, [x26, #0x68]
L0091  cmp      w8, #2
L0092  b.ne     L0154
L0093  ldr      x8, [x19, #0x10]
L0094  cbz      x8, L0408
L0095  ldr      w9, [x19, #0x28]
L0096  ldr      x22, [x8, #0x20]
L0097  add      w8, w9, #1
L0098  str      w8, [x19, #0x28]
L0099  ldr      w9, [x26, #0x10]
L0100  cmp      w9, w8
L0101  b.ge     L0400
L0102  ldr      x0, [x27]
L0103  ldr      x23, [x26, #0x50]
L0104  ldr      w8, [x0, #0xe0]
L0105  cbnz     w8, L0108
L0106  bl       ext_00016
L0107  ldr      x0, [x27]
L0108  ldr      x8, [x0, #0xb8]
L0109  mov      x0, x23
L0110  mov      x2, xzr
L0111  ldr      x1, [x8, #0x60]
L0112  bl       FP::op_LessThanOrEqual
L0113  tbnz     w0, #0, L0128
L0114  ldr      x0, [x27]
L0115  ldr      x23, [x19, #0x20]
L0116  ldr      x24, [x26, #0x50]
L0117  ldr      w8, [x0, #0xe0]
L0118  cbnz     w8, L0120
L0119  bl       ext_00016
L0120  mov      x0, x23
L0121  mov      x1, x24
L0122  mov      x2, xzr
L0123  bl       FP::op_Addition
L0124  mov      x1, x22
L0125  mov      x2, xzr
L0126  bl       FP::op_LessThanOrEqual
L0127  tbz      w0, #0, L0398
L0128  str      x22, [x19, #0x20]
L0129  cbz      x20, L0408
L0130  ldr      x8, [x20, #0x228]
L0131  cbz      x8, L0408
L0132  ldrb     w9, [x26, #0x80]
L0133  ldr      x22, [x8, #0x38]
L0134  cbz      w9, L0296
L0135  ldr      x0, [x20, #0x220]
L0136  cbz      x0, L0408
L0137  ldr      x2, [x26, #0x88]
L0138  mov      x1, x20
L0139  bl       SkillOrderTriggerData::GetIndex
L0140  ldr      x8, [x26, #0x88]
L0141  cbz      x8, L0408
L0142  ldr      w9, [x8, #0x18]
L0143  cmp      w0, w9
L0144  b.hs     L0409
L0145  add      x8, x8, w0, sxtw #3
L0146  ldr      x8, [x8, #0x20]
L0147  cbz      x8, L0408
L0148  ldrb     w9, [x8, #0x18]
L0149  ldr      w23, [x8, #0x14]
L0150  cmp      w9, #0
L0151  cset     w2, ne
L0152  cbnz     x22, L0359
L0153  b        L0408
L0154  cbz      x20, L0408
L0155  ldr      x8, [x20, #0x188]
L0156  cbz      x8, L0408
L0157  ldr      x0, [x8, #0x40]
L0158  cbz      x0, L0164
L0159  ldr      w1, [x26, #0x78]
L0160  mov      x2, xzr
L0161  mov      x3, xzr
L0162  bl       BattleGlobalAttrData::GetAddRuleProbability
L0163  mov      x23, x0
L0164  ldr      x0, [x27]
L0165  ldr      w8, [x0, #0xe0]
L0166  cbnz     w8, L0168
L0167  bl       ext_00016
L0168  mov      w0, #1
L0169  mov      x1, xzr
L0170  mov      w24, #1
L0171  bl       FP::op_Implicit
L0172  mov      x1, x0
L0173  mov      x0, x22
L0174  mov      x2, xzr
L0175  bl       FP::op_LessThan
L0176  tbz      w0, #0, L0198
L0177  ldr      x8, [x19, #0x10]
L0178  cbz      x8, L0408
L0179  ldr      x0, [x8, #0x30]
L0180  cbz      x0, L0408
L0181  mov      x1, xzr
L0182  bl       TSRandom::Next01
L0183  ldr      x8, [x27]
L0184  mov      x24, x0
L0185  ldr      w9, [x8, #0xe0]
L0186  cbnz     w9, L0189
L0187  mov      x0, x8
L0188  bl       ext_00016
L0189  mov      x0, x22
L0190  mov      x1, x23
L0191  mov      x2, xzr
L0192  bl       FP::op_Addition
L0193  mov      x1, x0
L0194  mov      x0, x24
L0195  mov      x2, xzr
L0196  bl       FP::op_LessThanOrEqual
L0197  mov      w24, w0
L0198  ldr      w8, [x26, #0x68]
L0199  cmp      w8, #1
L0200  b.ne     L0250
L0201  ldr      x8, [x19, #0x10]
L0202  cbz      x8, L0408
L0203  ldr      w9, [x19, #0x28]
L0204  ldr      x22, [x8, #0x20]
L0205  add      w8, w9, #1
L0206  str      w8, [x19, #0x28]
L0207  ldr      w9, [x26, #0x10]
L0208  cmp      w9, w8
L0209  b.ge     L0400
L0210  ldr      x0, [x27]
L0211  ldr      x23, [x26, #0x50]
L0212  ldr      w8, [x0, #0xe0]
L0213  cbnz     w8, L0216
L0214  bl       ext_00016
L0215  ldr      x0, [x27]
L0216  ldr      x8, [x0, #0xb8]
L0217  mov      x0, x23
L0218  mov      x2, xzr
L0219  ldr      x1, [x8, #0x60]
L0220  bl       FP::op_LessThanOrEqual
L0221  tbnz     w0, #0, L0236
L0222  ldr      x0, [x27]
L0223  ldr      x23, [x19, #0x20]
L0224  ldr      x25, [x26, #0x50]
L0225  ldr      w8, [x0, #0xe0]
L0226  cbnz     w8, L0228
L0227  bl       ext_00016
L0228  mov      x0, x23
L0229  mov      x1, x25
L0230  mov      x2, xzr
L0231  bl       FP::op_Addition
L0232  mov      x1, x22
L0233  mov      x2, xzr
L0234  bl       FP::op_LessThanOrEqual
L0235  tbz      w0, #0, L0401
L0236  str      x22, [x19, #0x20]
L0237  ldr      x8, [x20, #0x228]
L0238  cbz      x8, L0408
L0239  ldr      x0, [x8, #0x38]
L0240  tst      w24, #1
L0241  mov      w8, #0x7c
L0242  mov      w9, #0x78
L0243  csel     x22, x9, x8, ne
L0244  ldr      w1, [x19, #0x18]
L0245  ldr      w2, [x26, x22]
L0246  cbz      x21, L0314
L0247  ldr      w3, [x21, #0x10]
L0248  cbnz     x0, L0316
L0249  b        L0408
L0250  tbz      w24, #0, L0400
L0251  ldr      x8, [x19, #0x10]
L0252  cbz      x8, L0408
L0253  ldr      w9, [x19, #0x28]
L0254  ldr      x22, [x8, #0x20]
L0255  add      w8, w9, #1
L0256  str      w8, [x19, #0x28]
L0257  ldr      w9, [x26, #0x10]
L0258  cmp      w9, w8
L0259  b.ge     L0400
L0260  ldr      x0, [x27]
L0261  ldr      x23, [x26, #0x50]
L0262  ldr      w8, [x0, #0xe0]
L0263  cbnz     w8, L0266
L0264  bl       ext_00016
L0265  ldr      x0, [x27]
L0266  ldr      x8, [x0, #0xb8]
L0267  mov      x0, x23
L0268  mov      x2, xzr
L0269  ldr      x1, [x8, #0x60]
L0270  bl       FP::op_LessThanOrEqual
L0271  tbnz     w0, #0, L0286
L0272  ldr      x0, [x27]
L0273  ldr      x23, [x19, #0x20]
L0274  ldr      x24, [x26, #0x50]
L0275  ldr      w8, [x0, #0xe0]
L0276  cbnz     w8, L0278
L0277  bl       ext_00016
L0278  mov      x0, x23
L0279  mov      x1, x24
L0280  mov      x2, xzr
L0281  bl       FP::op_Addition
L0282  mov      x1, x22
L0283  mov      x2, xzr
L0284  bl       FP::op_LessThanOrEqual
L0285  tbz      w0, #0, L0398
L0286  str      x22, [x19, #0x20]
L0287  ldr      x8, [x20, #0x228]
L0288  cbz      x8, L0408
L0289  ldr      x0, [x8, #0x38]
L0290  ldr      w1, [x19, #0x18]
L0291  ldr      w2, [x26, #0x78]
L0292  cbz      x21, L0384
L0293  ldr      w3, [x21, #0x10]
L0294  cbnz     x0, L0386
L0295  b        L0408
L0296  ldr      x8, [x26, #0x88]
L0297  cbz      x8, L0408
L0298  ldr      w9, [x8, #0x18]
L0299  cmp      w9, #1
L0300  b.lt     L0329
L0301  mov      w10, wzr
L0302  mov      w2, wzr
L0303  cmp      w10, w9
L0304  b.hs     L0409
L0305  add      x11, x8, w10, sxtw #3
L0306  ldr      x11, [x11, #0x20]
L0307  cbz      x11, L0408
L0308  ldr      w11, [x11, #0x10]
L0309  add      w10, w10, #1
L0310  cmp      w10, w9
L0311  add      w2, w11, w2
L0312  b.lt     L0303
L0313  b        L0330
L0314  mov      w3, wzr
L0315  cbz      x0, L0408
L0316  mov      x4, xzr
L0317  bl       SkillRepeatMgr::TriggerSelfEvent
L0318  ldr      x0, [x20, #0x228]
L0319  cbz      x0, L0408
L0320  ldr      w1, [x19, #0x18]
L0321  mov      x2, xzr
L0322  bl       SkillCaster::FindAttachPlayData
L0323  cbz      x0, L0408
L0324  ldr      w1, [x26, x22]
L0325  mov      x2, xzr
L0326  bl       SkillPlayData::TriggerSelfEvent
L0327  str      wzr, [x19, #0x28]
L0328  b        L0401
L0329  mov      w2, wzr
L0330  ldr      x8, [x19, #0x10]
L0331  cbz      x8, L0408
L0332  ldr      x0, [x8, #0x30]
L0333  cbz      x0, L0408
L0334  mov      w1, wzr
L0335  mov      x3, xzr
L0336  bl       TSRandom::Next
L0337  ldr      x8, [x26, #0x88]
L0338  cbz      x8, L0408
L0339  ldr      w9, [x8, #0x18]
L0340  cmp      w9, #1
L0341  b.lt     L0356
L0342  mov      w10, wzr
L0343  mov      w11, wzr
L0344  cmp      w10, w9
L0345  b.hs     L0409
L0346  add      x12, x8, w10, sxtw #3
L0347  ldr      x12, [x12, #0x20]
L0348  cbz      x12, L0408
L0349  ldr      w13, [x12, #0x10]
L0350  add      w11, w13, w11
L0351  cmp      w0, w11
L0352  b.lt     L0380
L0353  add      w10, w10, #1
L0354  cmp      w10, w9
L0355  b.lt     L0344
L0356  mov      w2, wzr
L0357  mov      w23, wzr
L0358  cbz      x22, L0408
L0359  ldr      w1, [x19, #0x18]
L0360  mov      x0, x22
L0361  mov      x3, xzr
L0362  bl       SkillRepeatMgr::OnTriggerMustProfoundMeaning
L0363  ldr      w1, [x19, #0x18]
L0364  cbz      x21, L0367
L0365  ldr      w3, [x21, #0x10]
L0366  b        L0368
L0367  mov      w3, wzr
L0368  mov      x0, x22
L0369  mov      w2, w23
L0370  mov      x4, xzr
L0371  bl       SkillRepeatMgr::TriggerSelfEvent
L0372  ldr      x0, [x20, #0x228]
L0373  cbz      x0, L0408
L0374  ldr      w1, [x19, #0x18]
L0375  mov      x2, xzr
L0376  bl       SkillCaster::FindAttachPlayData
L0377  cbz      x0, L0397
L0378  mov      w1, w23
L0379  b        L0395
L0380  ldrb     w8, [x12, #0x18]
L0381  ldr      w23, [x12, #0x14]
L0382  cmp      w8, #0
L0383  b        L0151
L0384  mov      w3, wzr
L0385  cbz      x0, L0408
L0386  mov      x4, xzr
L0387  bl       SkillRepeatMgr::TriggerSelfEvent
L0388  ldr      x0, [x20, #0x228]
L0389  cbz      x0, L0408
L0390  ldr      w1, [x19, #0x18]
L0391  mov      x2, xzr
L0392  bl       SkillCaster::FindAttachPlayData
L0393  cbz      x0, L0400
L0394  ldr      w1, [x26, #0x78]
L0395  mov      x2, xzr
L0396  bl       SkillPlayData::TriggerSelfEvent
L0397  str      wzr, [x19, #0x28]
L0398  mov      w24, #1
L0399  b        L0401
L0400  mov      w24, wzr
L0401  and      w0, w24, #1
L0402  ldp      x19, x30, [sp, #0x40]
L0403  ldp      x21, x20, [sp, #0x30]
L0404  ldp      x23, x22, [sp, #0x20]
L0405  ldp      x25, x24, [sp, #0x10]
L0406  ldp      x27, x26, [sp], #0x50
L0407  ret
L0408  bl       ext_00011
L0409  bl       ext_00012

; 99975  SkillRuleEventHandleComm::GetSelectShootData()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xfd4]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xaf8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xfd4]
L0011  ldr      x20, [x19, #0xa0]
L0012  cbnz     x20, L0021
L0013  adrp     x8, ext_00241
L0014  ldr      x8, [x8, #0xaf8]
L0015  ldr      x0, [x8]
L0016  bl       ext_00004
L0017  mov      x1, xzr
L0018  mov      x20, x0
L0019  bl       SkillTriggleShootData::.ctor
L0020  str      x20, [x19, #0xa0]
L0021  ldp      x19, x30, [sp, #0x10]
L0022  mov      x0, x20
L0023  ldr      x20, [sp], #0x20
L0024  ret

; 99976  SkillRuleEventHandleComm::TriggerStartEvent(casterActor, playData, elemData)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xfd5]
L0006  mov      x20, x3
L0007  mov      x21, x2
L0008  mov      x22, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0037
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0xb28]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00332
L0018  ldr      x0, [x0, #0x20]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00332
L0021  ldr      x0, [x0, #0x28]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00332
L0024  ldr      x0, [x0, #0x30]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00332
L0027  ldr      x0, [x0, #0x38]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00332
L0030  ldr      x0, [x0, #0x40]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00332
L0033  ldr      x0, [x0, #0x48]
L0034  bl       ext_00002
L0035  mov      w8, #1
L0036  strb     w8, [x23, #0xfd5]
L0037  stp      x20, x22, [x19, #0x80]
L0038  str      x21, [x19, #0x90]
L0039  cbz      x20, L0278
L0040  ldr      w8, [x20, #0x60]
L0041  adrp     x23, ext_00001
L0042  adrp     x22, ext_00023
L0043  ldr      x23, [x23, #0x698]
L0044  ldr      x22, [x22, #0xb28]
L0045  cmp      w8, #4
L0046  b.eq     L0139
L0047  cmp      w8, #3
L0048  b.ne     L0217
L0049  ldr      x24, [x20, #0x80]
L0050  cbz      x24, L0278
L0051  ldr      w8, [x24, #0x10]
L0052  cmp      w8, #1
L0053  b.eq     L0238
L0054  cbnz     w8, L0227
L0055  ldr      w8, [x24, #0x14]
L0056  str      w8, [x19, #0x50]
L0057  ldr      x8, [x23]
L0058  ldr      x20, [x24, #0x18]
L0059  ldrb     w25, [x24, #0x38]
L0060  ldr      w9, [x8, #0xe0]
L0061  cbnz     w9, L0065
L0062  mov      x0, x8
L0063  bl       ext_00016
L0064  ldr      x8, [x23]
L0065  ldr      x9, [x8, #0xb8]
L0066  ldr      x21, [x9, #0x18]
L0067  cbz      w25, L0082
L0068  ldr      x8, [x19, #0x88]
L0069  cbz      x8, L0278
L0070  ldr      x8, [x8, #0x188]
L0071  cbz      x8, L0278
L0072  ldr      x0, [x8, #0x28]
L0073  cbz      x0, L0278
L0074  mov      x1, xzr
L0075  bl       ActorAttrData::get_AtkSpeed
L0076  mov      x1, x0
L0077  mov      x0, x21
L0078  mov      x2, xzr
L0079  bl       FP::op_Addition
L0080  ldr      x8, [x23]
L0081  mov      x21, x0
L0082  ldr      w9, [x8, #0xe0]
L0083  cbnz     w9, L0086
L0084  mov      x0, x8
L0085  bl       ext_00016
L0086  mov      x0, x20
L0087  mov      x1, x21
L0088  mov      x2, xzr
L0089  bl       FP::op_Division
L0090  ldr      x21, [x24, #0x20]
L0091  mov      x20, x0
L0092  mov      w0, #-1
L0093  mov      x1, xzr
L0094  bl       FP::op_Implicit
L0095  mov      x1, x0
L0096  mov      x0, x21
L0097  mov      x2, xzr
L0098  bl       FP::op_Inequality
L0099  tbz      w0, #0, L0111
L0100  ldr      x0, [x23]
L0101  ldr      x21, [x24, #0x20]
L0102  ldr      w8, [x0, #0xe0]
L0103  cbnz     w8, L0105
L0104  bl       ext_00016
L0105  mov      x0, x20
L0106  mov      x1, x21
L0107  mov      x2, xzr
L0108  bl       FP::op_LessThan
L0109  tbz      w0, #0, L0111
L0110  ldr      x20, [x24, #0x20]
L0111  mov      x0, x19
L0112  bl       SkillRuleEventHandleComm::RandomSelectEnemy
L0113  ldr      x8, [x19, #0x10]
L0114  cbz      x8, L0278
L0115  ldr      x0, [x22]
L0116  adrp     x22, ext_00332
L0117  ldr      x21, [x8, #0x58]
L0118  ldr      x22, [x22, #0x28]
L0119  bl       ext_00004
L0120  ldr      x2, [x22]
L0121  mov      x1, x19
L0122  mov      x3, xzr
L0123  mov      x22, x0
L0124  bl       ext_00024
L0125  cbz      x21, L0278
L0126  adrp     x8, ext_00332
L0127  ldr      x8, [x8, #0x48]
L0128  add      x1, x19, #0x38
L0129  mov      x0, x21
L0130  mov      x3, x20
L0131  ldr      x2, [x8]
L0132  mov      x4, x22
L0133  ldp      x19, x30, [sp, #0x30]
L0134  ldp      x21, x20, [sp, #0x20]
L0135  ldp      x23, x22, [sp, #0x10]
L0136  mov      x5, xzr
L0137  ldp      x25, x24, [sp], #0x40
L0138  b        FTimerMgr::CreateLoopTimer
L0139  ldr      x21, [x20, #0x88]
L0140  cbz      x21, L0278
L0141  ldr      w8, [x21, #0x14]
L0142  cmp      w8, #1
L0143  b.ne     L0232
L0144  ldr      x0, [x23]
L0145  ldr      x20, [x21, #0x30]
L0146  ldr      w8, [x0, #0xe0]
L0147  cbnz     w8, L0150
L0148  bl       ext_00016
L0149  ldr      x0, [x23]
L0150  ldr      x8, [x0, #0xb8]
L0151  mov      x0, x20
L0152  mov      x2, xzr
L0153  ldr      x1, [x8, #0x68]
L0154  bl       FP::op_GreaterThan
L0155  tbz      w0, #0, L0263
L0156  ldr      x8, [x19, #0x80]
L0157  cbz      x8, L0278
L0158  ldr      x9, [x8, #0x88]
L0159  cbz      x9, L0278
L0160  ldr      x8, [x23]
L0161  ldrb     w24, [x9, #0x2c]
L0162  ldr      w10, [x8, #0xe0]
L0163  cbnz     w10, L0167
L0164  mov      x0, x8
L0165  bl       ext_00016
L0166  ldr      x8, [x23]
L0167  ldr      x9, [x8, #0xb8]
L0168  ldr      x20, [x9, #0x18]
L0169  cbz      w24, L0184
L0170  ldr      x8, [x19, #0x88]
L0171  cbz      x8, L0278
L0172  ldr      x8, [x8, #0x188]
L0173  cbz      x8, L0278
L0174  ldr      x0, [x8, #0x28]
L0175  cbz      x0, L0278
L0176  mov      x1, xzr
L0177  bl       ActorAttrData::get_AtkSpeed
L0178  mov      x1, x0
L0179  mov      x0, x20
L0180  mov      x2, xzr
L0181  bl       FP::op_Addition
L0182  ldr      x8, [x23]
L0183  mov      x20, x0
L0184  ldr      w9, [x8, #0xe0]
L0185  ldr      x21, [x21, #0x30]
L0186  cbnz     w9, L0189
L0187  mov      x0, x8
L0188  bl       ext_00016
L0189  mov      x0, x21
L0190  mov      x1, x20
L0191  mov      x2, xzr
L0192  bl       FP::op_Division
L0193  ldr      x8, [x19, #0x10]
L0194  cbz      x8, L0278
L0195  mov      x20, x0
L0196  ldr      x0, [x22]
L0197  adrp     x22, ext_00332
L0198  ldr      x21, [x8, #0x58]
L0199  ldr      x22, [x22, #0x30]
L0200  bl       ext_00004
L0201  ldr      x2, [x22]
L0202  mov      x1, x19
L0203  mov      x3, xzr
L0204  mov      x22, x0
L0205  bl       ext_00024
L0206  cbz      x21, L0278
L0207  adrp     x8, ext_00332
L0208  ldr      x8, [x8, #0x38]
L0209  mov      x0, x21
L0210  mov      x2, x20
L0211  mov      x3, x22
L0212  ldr      x1, [x8]
L0213  mov      x4, xzr
L0214  bl       FTimerMgr::CreateOnceTimer
L0215  str      x0, [x19, #0x40]
L0216  b        L0227
L0217  mov      x0, x19
L0218  mov      x1, xzr
L0219  mov      x2, xzr
L0220  bl       SkillRuleEventHandleComm::CanTriggerEvent
L0221  tbz      w0, #0, L0227
L0222  ldr      x0, [x19, #0x88]
L0223  cbz      x0, L0278
L0224  mov      x1, xzr
L0225  bl       ActorEntity::CheckBuffMuteAttack
L0226  tbz      w0, #0, L0269
L0227  ldp      x19, x30, [sp, #0x30]
L0228  ldp      x21, x20, [sp, #0x20]
L0229  ldp      x23, x22, [sp, #0x10]
L0230  ldp      x25, x24, [sp], #0x40
L0231  ret
L0232  mov      x0, x19
L0233  ldp      x19, x30, [sp, #0x30]
L0234  ldp      x21, x20, [sp, #0x20]
L0235  ldp      x23, x22, [sp, #0x10]
L0236  ldp      x25, x24, [sp], #0x40
L0237  b        SkillRuleEventHandleComm::TriggerEvent
L0238  ldr      x8, [x19, #0x10]
L0239  cbz      x8, L0278
L0240  ldr      x0, [x22]
L0241  adrp     x21, ext_00332
L0242  ldr      x20, [x8, #0x58]
L0243  ldr      x21, [x21, #0x20]
L0244  bl       ext_00004
L0245  ldr      x2, [x21]
L0246  mov      x1, x19
L0247  mov      x3, xzr
L0248  mov      x21, x0
L0249  bl       ext_00024
L0250  cbz      x20, L0278
L0251  adrp     x8, ext_00332
L0252  ldr      x8, [x8, #0x40]
L0253  add      x1, x19, #0x40
L0254  mov      x0, x20
L0255  mov      x3, x21
L0256  ldr      x2, [x8]
L0257  ldp      x19, x30, [sp, #0x30]
L0258  ldp      x21, x20, [sp, #0x20]
L0259  ldp      x23, x22, [sp, #0x10]
L0260  mov      x4, xzr
L0261  ldp      x25, x24, [sp], #0x40
L0262  b        FTimerMgr::CreateLoopFrameTimer
L0263  mov      x0, x19
L0264  ldp      x19, x30, [sp, #0x30]
L0265  ldp      x21, x20, [sp, #0x20]
L0266  ldp      x23, x22, [sp, #0x10]
L0267  ldp      x25, x24, [sp], #0x40
L0268  b        SkillRuleEventHandleComm::StartLoopSelfTrigger
L0269  ldr      x1, [x19, #0x88]
L0270  mov      x0, x19
L0271  mov      x2, x21
L0272  mov      x3, x20
L0273  ldp      x19, x30, [sp, #0x30]
L0274  ldp      x21, x20, [sp, #0x20]
L0275  ldp      x23, x22, [sp, #0x10]
L0276  ldp      x25, x24, [sp], #0x40
L0277  b        SkillRuleEventHandleComm::Trigger
L0278  bl       ext_00011

; 99977  SkillRuleEventHandleComm::CanTriggerEvent(caster, elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xfd6]
L0005  mov      x21, x2
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x9c8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xfd6]
L0014  mov      x0, x20
L0015  mov      x1, xzr
L0016  mov      x2, xzr
L0017  bl       ActorEntity::op_Equality
L0018  tbnz     w0, #0, L0022
L0019  cbz      x21, L0024
L0020  cbnz     x20, L0026
L0021  b        L0088
L0022  ldr      x20, [x19, #0x88]
L0023  cbnz     x21, L0020
L0024  ldr      x21, [x19, #0x80]
L0025  cbz      x20, L0088
L0026  ldr      x8, [x20]
L0027  mov      x0, x20
L0028  ldp      x9, x1, [x8, #0x1e8]
L0029  blr      x9
L0030  cmp      w0, #1
L0031  b.ne     L0034
L0032  ldrb     w8, [x20, #0x1a3]
L0033  cbz      w8, L0078
L0034  cbz      x21, L0088
L0035  ldr      x21, [x21, #0x88]
L0036  cbz      x21, L0088
L0037  ldrb     w8, [x21, #0x1d]
L0038  cbz      w8, L0050
L0039  ldr      w1, [x21, #0x24]
L0040  cmp      w1, #1
L0041  b.lt     L0050
L0042  ldr      x0, [x20, #0xa0]
L0043  cbz      x0, L0088
L0044  mov      x2, xzr
L0045  bl       BuffManger::GetBuffStackCount
L0046  ldr      w8, [x21, #0x28]
L0047  cmp      w0, w8
L0048  b.ge     L0076
L0049  b        L0083
L0050  ldrb     w8, [x21, #0x1e]
L0051  cbz      w8, L0076
L0052  ldr      w2, [x21, #0x20]
L0053  cmp      w2, #1
L0054  b.lt     L0076
L0055  adrp     x8, ext_00001
L0056  ldr      x8, [x8, #0x9c8]
L0057  ldr      x9, [x20]
L0058  ldr      x8, [x8]
L0059  ldrb     w11, [x9, #0x130]
L0060  ldrb     w10, [x8, #0x130]
L0061  cmp      w11, w10
L0062  b.lo     L0083
L0063  ldr      x9, [x9, #0xc8]
L0064  add      x9, x9, x10, lsl #3
L0065  ldur     x9, [x9, #-8]
L0066  cmp      x9, x8
L0067  b.ne     L0083
L0068  ldr      x0, [x20, #0x2f0]
L0069  cbz      x0, L0084
L0070  ldr      w1, [x19, #0x18]
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldp      x21, x20, [sp, #0x10]
L0073  mov      x3, xzr
L0074  ldr      x22, [sp], #0x30
L0075  b        HeroSuperSkillCmpt::IsHaveExclusiveCollection
L0076  mov      w0, #1
L0077  b        L0084
L0078  cbz      x21, L0088
L0079  ldr      x8, [x21, #0x88]
L0080  cbz      x8, L0088
L0081  ldrb     w8, [x8, #0x1c]
L0082  cbnz     w8, L0035
L0083  mov      w0, wzr
L0084  ldp      x19, x30, [sp, #0x20]
L0085  ldp      x21, x20, [sp, #0x10]
L0086  ldr      x22, [sp], #0x30
L0087  ret
L0088  bl       ext_00011

; 99978  SkillRuleEventHandleComm::StartLoopSelfTrigger()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xfd7]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x498]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x50]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x58]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xfd7]
L0024  ldr      x8, [x19, #0x10]
L0025  cbz      x8, L0109
L0026  ldr      x0, [x8, #0x58]
L0027  cbz      x0, L0109
L0028  add      x1, x19, #0x40
L0029  mov      x2, xzr
L0030  bl       FTimerMgr::DestroyTimer
L0031  ldr      x8, [x19, #0x80]
L0032  str      xzr, [x19, #0x40]
L0033  cbz      x8, L0109
L0034  ldr      x21, [x8, #0x88]
L0035  cbz      x21, L0109
L0036  adrp     x20, ext_00001
L0037  ldrb     w8, [x21, #0x2d]
L0038  ldr      x20, [x20, #0x698]
L0039  cbz      w8, L0042
L0040  mov      x0, x19
L0041  bl       SkillRuleEventHandleComm::TriggerEvent
L0042  ldr      x8, [x21, #0x48]
L0043  str      x8, [x19, #0x58]
L0044  ldr      x0, [x20]
L0045  ldr      x20, [x21, #0x38]
L0046  ldr      w8, [x0, #0xe0]
L0047  cbnz     w8, L0049
L0048  bl       ext_00016
L0049  mov      w0, #-1
L0050  mov      x1, xzr
L0051  bl       FP::op_Implicit
L0052  mov      x1, x0
L0053  mov      x0, x20
L0054  mov      x2, xzr
L0055  bl       FP::op_Inequality
L0056  tbz      w0, #0, L0059
L0057  ldr      x8, [x21, #0x38]
L0058  str      x8, [x19, #0x60]
L0059  ldr      w8, [x21, #0x18]
L0060  tbnz     w8, #0x1f, L0064
L0061  ldr      w9, [x19, #0x48]
L0062  cmp      w9, w8
L0063  b.ge     L0105
L0064  mov      x20, x19
L0065  ldr      x0, [x20, #0x38]!
L0066  adrp     x21, ext_00023
L0067  ldr      x21, [x21, #0x498]
L0068  mov      x1, xzr
L0069  bl       FTimer::IsNull
L0070  ldr      x8, [x21]
L0071  mov      w21, w0
L0072  ldr      w9, [x8, #0xe0]
L0073  cbnz     w9, L0076
L0074  mov      x0, x8
L0075  bl       ext_00016
L0076  and      w0, w21, #1
L0077  mov      x1, xzr
L0078  bl       ext_00333
L0079  ldr      x8, [x19, #0x10]
L0080  cbz      x8, L0109
L0081  adrp     x9, ext_00023
L0082  ldr      x9, [x9, #0xb28]
L0083  adrp     x22, ext_00332
L0084  ldr      x21, [x8, #0x58]
L0085  ldr      x0, [x9]
L0086  ldr      x22, [x22, #0x50]
L0087  bl       ext_00004
L0088  ldr      x2, [x22]
L0089  mov      x1, x19
L0090  mov      x3, xzr
L0091  mov      x22, x0
L0092  bl       ext_00024
L0093  cbz      x21, L0109
L0094  adrp     x8, ext_00332
L0095  ldr      x8, [x8, #0x58]
L0096  mov      x0, x21
L0097  mov      x1, x20
L0098  ldp      x19, x30, [sp, #0x20]
L0099  ldr      x2, [x8]
L0100  ldp      x21, x20, [sp, #0x10]
L0101  mov      x3, x22
L0102  mov      x4, xzr
L0103  ldr      x22, [sp], #0x30
L0104  b        FTimerMgr::CreateLoopFrameTimer
L0105  ldp      x19, x30, [sp, #0x20]
L0106  ldp      x21, x20, [sp, #0x10]
L0107  ldr      x22, [sp], #0x30
L0108  ret
L0109  bl       ext_00011

; 99979  SkillRuleEventHandleComm::StopTimer()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0017
L0003  mov      x19, x0
L0004  ldr      x0, [x8, #0x58]
L0005  cbz      x0, L0017
L0006  add      x1, x19, #0x38
L0007  mov      x2, xzr
L0008  bl       FTimerMgr::DestroyTimer
L0009  ldr      x8, [x19, #0x10]
L0010  cbz      x8, L0017
L0011  ldr      x0, [x8, #0x58]
L0012  cbz      x0, L0017
L0013  add      x1, x19, #0x40
L0014  mov      x2, xzr
L0015  ldp      x19, x30, [sp], #0x10
L0016  b        FTimerMgr::DestroyTimer
L0017  bl       ext_00011

; 99980  SkillRuleEventHandleComm::RandomSelectEnemy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x2, xzr
L0003  mov      x19, x0
L0004  bl       SkillRuleEventHandleComm::CanTriggerEvent
L0005  tbz      w0, #0, L0011
L0006  ldr      x0, [x19, #0x88]
L0007  cbz      x0, L0047
L0008  mov      x1, xzr
L0009  bl       ActorEntity::CheckBuffMuteAttack
L0010  tbz      w0, #0, L0013
L0011  ldp      x19, x30, [sp], #0x10
L0012  ret
L0013  ldr      x0, [x19, #0x88]
L0014  mov      x1, xzr
L0015  mov      x2, xzr
L0016  bl       ActorEntity::op_Inequality
L0017  tbz      w0, #0, L0023
L0018  ldr      x0, [x19, #0x88]
L0019  cbz      x0, L0047
L0020  mov      x1, xzr
L0021  bl       ActorEntity::get_IsDied
L0022  tbnz     w0, #0, L0011
L0023  ldr      w9, [x19, #0x50]
L0024  ldr      w8, [x19, #0x48]
L0025  cmp      w9, #1
L0026  b.lt     L0037
L0027  cmp      w8, w9
L0028  b.lt     L0037
L0029  ldr      x8, [x19, #0x10]
L0030  cbz      x8, L0047
L0031  ldr      x0, [x8, #0x58]
L0032  cbz      x0, L0047
L0033  add      x1, x19, #0x38
L0034  mov      x2, xzr
L0035  ldp      x19, x30, [sp], #0x10
L0036  b        FTimerMgr::DestroyTimer
L0037  ldr      w9, [x19, #0x4c]
L0038  ldp      x3, x1, [x19, #0x80]
L0039  ldr      x2, [x19, #0x90]
L0040  add      w8, w8, #1
L0041  str      w8, [x19, #0x48]
L0042  add      w8, w9, #1
L0043  str      w8, [x19, #0x4c]
L0044  mov      x0, x19
L0045  ldp      x19, x30, [sp], #0x10
L0046  b        SkillRuleEventHandleComm::Trigger
L0047  bl       ext_00011

; 99981  SkillRuleEventHandleComm::RandomSelectEnemyByDouble()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xfd8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xfd8]
L0013  ldr      x0, [x19, #0x88]
L0014  mov      x1, xzr
L0015  mov      x2, xzr
L0016  bl       ActorEntity::op_Inequality
L0017  tbz      w0, #0, L0023
L0018  ldr      x0, [x19, #0x88]
L0019  cbz      x0, L0158
L0020  mov      x1, xzr
L0021  bl       ActorEntity::get_IsDied
L0022  tbnz     w0, #0, L0142
L0023  ldr      x8, [x19, #0x80]
L0024  cbz      x8, L0158
L0025  ldr      x22, [x8, #0x80]
L0026  cbz      x22, L0158
L0027  ldr      w8, [x22, #0x28]
L0028  str      w8, [x19, #0x50]
L0029  ldr      w9, [x22, #0x14]
L0030  cmp      w9, #1
L0031  b.lt     L0041
L0032  ldr      w10, [x19, #0x4c]
L0033  mul      w8, w9, w8
L0034  cmp      w10, w8
L0035  b.lt     L0041
L0036  mov      x20, x19
L0037  ldr      x0, [x20, #0x40]!
L0038  mov      x1, xzr
L0039  bl       FTimer::IsNull
L0040  tbz      w0, #0, L0147
L0041  mov      x0, x19
L0042  mov      x1, xzr
L0043  mov      x2, xzr
L0044  bl       SkillRuleEventHandleComm::CanTriggerEvent
L0045  tbz      w0, #0, L0142
L0046  ldr      x0, [x19, #0x88]
L0047  cbz      x0, L0158
L0048  mov      x1, xzr
L0049  bl       ActorEntity::CheckBuffMuteAttack
L0050  tbnz     w0, #0, L0142
L0051  ldr      w8, [x19, #0x48]
L0052  ldr      w9, [x19, #0x50]
L0053  adrp     x23, ext_00001
L0054  ldr      x10, [x22, #0x30]
L0055  ldr      x23, [x23, #0x698]
L0056  cmp      w8, w9
L0057  str      x10, [x19, #0x58]
L0058  b.lt     L0116
L0059  ldr      x8, [x23]
L0060  ldr      x20, [x22, #0x18]
L0061  ldrb     w24, [x22, #0x38]
L0062  ldr      w9, [x8, #0xe0]
L0063  cbnz     w9, L0067
L0064  mov      x0, x8
L0065  bl       ext_00016
L0066  ldr      x8, [x23]
L0067  ldr      x9, [x8, #0xb8]
L0068  ldr      x21, [x9, #0x18]
L0069  cbz      w24, L0084
L0070  ldr      x8, [x19, #0x88]
L0071  cbz      x8, L0158
L0072  ldr      x8, [x8, #0x188]
L0073  cbz      x8, L0158
L0074  ldr      x0, [x8, #0x28]
L0075  cbz      x0, L0158
L0076  mov      x1, xzr
L0077  bl       ActorAttrData::get_AtkSpeed
L0078  mov      x1, x0
L0079  mov      x0, x21
L0080  mov      x2, xzr
L0081  bl       FP::op_Addition
L0082  ldr      x8, [x23]
L0083  mov      x21, x0
L0084  ldr      w9, [x8, #0xe0]
L0085  cbnz     w9, L0088
L0086  mov      x0, x8
L0087  bl       ext_00016
L0088  mov      x0, x20
L0089  mov      x1, x21
L0090  mov      x2, xzr
L0091  bl       FP::op_Division
L0092  ldr      x21, [x22, #0x20]
L0093  mov      x20, x0
L0094  mov      w0, #-1
L0095  mov      x1, xzr
L0096  bl       FP::op_Implicit
L0097  mov      x1, x0
L0098  mov      x0, x21
L0099  mov      x2, xzr
L0100  bl       FP::op_Inequality
L0101  tbz      w0, #0, L0113
L0102  ldr      x0, [x23]
L0103  ldr      x21, [x22, #0x20]
L0104  ldr      w8, [x0, #0xe0]
L0105  cbnz     w8, L0107
L0106  bl       ext_00016
L0107  mov      x0, x20
L0108  mov      x1, x21
L0109  mov      x2, xzr
L0110  bl       FP::op_LessThan
L0111  tbz      w0, #0, L0113
L0112  ldr      x20, [x22, #0x20]
L0113  mov      w8, #1
L0114  str      x20, [x19, #0x58]
L0115  strb     w8, [x19, #0x78]
L0116  ldr      x8, [x19, #0x10]
L0117  cbz      x8, L0158
L0118  ldr      x0, [x23]
L0119  ldr      x20, [x8, #0x20]
L0120  ldr      x21, [x19, #0x68]
L0121  ldr      w8, [x0, #0xe0]
L0122  cbnz     w8, L0124
L0123  bl       ext_00016
L0124  mov      x0, x20
L0125  mov      x1, x21
L0126  mov      x2, xzr
L0127  bl       FP::op_Subtraction
L0128  ldr      x1, [x19, #0x58]
L0129  mov      x2, xzr
L0130  bl       FP::op_GreaterThanOrEqual
L0131  tbz      w0, #0, L0142
L0132  ldrb     w8, [x19, #0x78]
L0133  cbz      w8, L0136
L0134  str      wzr, [x19, #0x48]
L0135  strb     wzr, [x19, #0x78]
L0136  mov      x0, x19
L0137  bl       SkillRuleEventHandleComm::RandomSelectEnemy
L0138  ldr      x8, [x19, #0x10]
L0139  cbz      x8, L0158
L0140  ldr      x8, [x8, #0x20]
L0141  str      x8, [x19, #0x68]
L0142  ldp      x19, x30, [sp, #0x30]
L0143  ldp      x21, x20, [sp, #0x20]
L0144  ldp      x23, x22, [sp, #0x10]
L0145  ldr      x24, [sp], #0x40
L0146  ret
L0147  ldr      x8, [x19, #0x10]
L0148  cbz      x8, L0158
L0149  ldr      x0, [x8, #0x58]
L0150  cbz      x0, L0158
L0151  mov      x1, x20
L0152  ldp      x19, x30, [sp, #0x30]
L0153  ldp      x21, x20, [sp, #0x20]
L0154  ldp      x23, x22, [sp, #0x10]
L0155  mov      x2, xzr
L0156  ldr      x24, [sp], #0x40
L0157  b        FTimerMgr::DestroyTimer
L0158  bl       ext_00011

; 99982  SkillRuleEventHandleComm::SelfTrigger()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xfd9]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xfd9]
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  mov      x2, xzr
L0015  strb     wzr, [x19, #0x79]
L0016  bl       SkillRuleEventHandleComm::CanTriggerEvent
L0017  tbz      w0, #0, L0061
L0018  ldr      x0, [x19, #0x88]
L0019  cbz      x0, L0065
L0020  mov      x1, xzr
L0021  bl       ActorEntity::CheckBuffMuteAttack
L0022  tbnz     w0, #0, L0061
L0023  ldr      x8, [x19, #0x10]
L0024  cbz      x8, L0065
L0025  ldr      x1, [x8, #0x20]
L0026  mov      x0, x19
L0027  mov      w2, wzr
L0028  bl       SkillRuleEventHandleComm::CheckCanTrigger
L0029  ldr      x8, [x19, #0x10]
L0030  cbz      x8, L0065
L0031  adrp     x9, ext_00001
L0032  ldr      x9, [x9, #0x698]
L0033  mov      w20, w0
L0034  ldr      x21, [x8, #0x20]
L0035  ldr      x22, [x8, #0x10]
L0036  ldr      x0, [x9]
L0037  ldr      w9, [x0, #0xe0]
L0038  cbnz     w9, L0040
L0039  bl       ext_00016
L0040  mov      x0, x21
L0041  mov      x1, x22
L0042  mov      x2, xzr
L0043  bl       FP::op_Addition
L0044  mov      x1, x0
L0045  mov      x0, x19
L0046  mov      w2, wzr
L0047  bl       SkillRuleEventHandleComm::CheckCanTrigger
L0048  and      w8, w0, #1
L0049  strb     w8, [x19, #0x79]
L0050  tbz      w20, #0, L0061
L0051  mov      x0, x19
L0052  bl       SkillRuleEventHandleComm::TriggerEvent
L0053  ldr      x0, [x19, #0x38]
L0054  mov      x1, xzr
L0055  bl       FTimer::IsNull
L0056  tbnz     w0, #0, L0061
L0057  ldr      x8, [x19, #0x10]
L0058  cbz      x8, L0065
L0059  ldr      x8, [x8, #0x20]
L0060  str      x8, [x19, #0x68]
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  ldr      x22, [sp], #0x30
L0064  ret
L0065  bl       ext_00011

; 99983  SkillRuleEventHandleComm::CheckCanTrigger(curTime, IsNextFrame)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xfda]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xfda]
L0013  ldr      x8, [x19, #0x80]
L0014  cbz      x8, L0147
L0015  ldr      x9, [x8, #0x88]
L0016  cbz      x9, L0147
L0017  adrp     x23, ext_00001
L0018  ldr      x23, [x23, #0x698]
L0019  ldrb     w22, [x9, #0x2c]
L0020  ldr      x8, [x23]
L0021  ldr      w10, [x8, #0xe0]
L0022  cbnz     w10, L0026
L0023  mov      x0, x8
L0024  bl       ext_00016
L0025  ldr      x8, [x23]
L0026  ldr      x9, [x8, #0xb8]
L0027  ldr      x21, [x9, #0x18]
L0028  cbz      w22, L0043
L0029  ldr      x8, [x19, #0x88]
L0030  cbz      x8, L0147
L0031  ldr      x8, [x8, #0x188]
L0032  cbz      x8, L0147
L0033  ldr      x0, [x8, #0x28]
L0034  cbz      x0, L0147
L0035  mov      x1, xzr
L0036  bl       ActorAttrData::get_AtkSpeed
L0037  mov      x1, x0
L0038  mov      x0, x21
L0039  mov      x2, xzr
L0040  bl       FP::op_Addition
L0041  ldr      x8, [x23]
L0042  mov      x21, x0
L0043  ldr      w9, [x8, #0xe0]
L0044  ldr      x22, [x19, #0x70]
L0045  cbnz     w9, L0048
L0046  mov      x0, x8
L0047  bl       ext_00016
L0048  mov      x0, x22
L0049  mov      x1, x21
L0050  mov      x2, xzr
L0051  bl       FP::op_Inequality
L0052  tbz      w0, #0, L0073
L0053  ldr      x8, [x19, #0x80]
L0054  cbz      x8, L0147
L0055  ldr      x8, [x8, #0x88]
L0056  cbz      x8, L0147
L0057  ldrb     w9, [x8, #0x40]
L0058  ldr      x0, [x23]
L0059  add      x10, x19, #0x30
L0060  add      x8, x8, #0x48
L0061  cmp      w9, #0
L0062  csel     x8, x8, x10, eq
L0063  ldr      w9, [x0, #0xe0]
L0064  ldr      x22, [x8]
L0065  cbnz     w9, L0067
L0066  bl       ext_00016
L0067  mov      x0, x22
L0068  mov      x1, x21
L0069  mov      x2, xzr
L0070  bl       FP::op_Multiply
L0071  str      x0, [x19, #0x58]
L0072  str      x21, [x19, #0x70]
L0073  ldr      x8, [x19, #0x80]
L0074  cbz      x8, L0147
L0075  ldr      x8, [x8, #0x88]
L0076  cbz      x8, L0147
L0077  ldr      x0, [x23]
L0078  ldr      x21, [x8, #0x38]
L0079  ldr      w9, [x0, #0xe0]
L0080  cbnz     w9, L0082
L0081  bl       ext_00016
L0082  mov      w0, #-1
L0083  mov      x1, xzr
L0084  bl       FP::op_Implicit
L0085  mov      x1, x0
L0086  mov      x0, x21
L0087  mov      x2, xzr
L0088  bl       FP::op_Equality
L0089  tbz      w0, #0, L0101
L0090  ldr      x0, [x23]
L0091  ldr      x21, [x19, #0x68]
L0092  ldr      w8, [x0, #0xe0]
L0093  cbnz     w8, L0095
L0094  bl       ext_00016
L0095  mov      x0, x20
L0096  mov      x1, x21
L0097  mov      x2, xzr
L0098  bl       FP::op_Subtraction
L0099  ldr      x1, [x19, #0x58]
L0100  b        L0125
L0101  ldr      x0, [x23]
L0102  ldp      x22, x21, [x19, #0x58]
L0103  ldr      w8, [x0, #0xe0]
L0104  cbnz     w8, L0106
L0105  bl       ext_00016
L0106  mov      x0, x22
L0107  mov      x1, x21
L0108  mov      x2, xzr
L0109  bl       FP::op_LessThan
L0110  tst      w0, #1
L0111  ldr      x0, [x23]
L0112  mov      w8, #0x58
L0113  mov      w9, #0x60
L0114  csel     x8, x9, x8, ne
L0115  ldr      x21, [x19, x8]
L0116  ldr      w8, [x0, #0xe0]
L0117  ldr      x22, [x19, #0x68]
L0118  cbnz     w8, L0120
L0119  bl       ext_00016
L0120  mov      x0, x20
L0121  mov      x1, x22
L0122  mov      x2, xzr
L0123  bl       FP::op_Subtraction
L0124  mov      x1, x21
L0125  mov      x2, xzr
L0126  bl       FP::op_GreaterThanOrEqual
L0127  tbnz     w0, #0, L0140
L0128  ldr      x0, [x23]
L0129  ldr      x19, [x19, #0x68]
L0130  ldr      w8, [x0, #0xe0]
L0131  cbnz     w8, L0134
L0132  bl       ext_00016
L0133  ldr      x0, [x23]
L0134  ldr      x8, [x0, #0xb8]
L0135  mov      x0, x19
L0136  mov      x2, xzr
L0137  ldr      x1, [x8, #0x30]
L0138  bl       FP::op_Equality
L0139  tbz      w0, #0, L0142
L0140  mov      w0, #1
L0141  b        L0143
L0142  mov      w0, wzr
L0143  ldp      x19, x30, [sp, #0x20]
L0144  ldp      x21, x20, [sp, #0x10]
L0145  ldp      x23, x22, [sp], #0x30
L0146  ret
L0147  bl       ext_00011

; 99984  SkillRuleEventHandleComm::TriggerEvent()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x2, xzr
L0003  mov      x19, x0
L0004  bl       SkillRuleEventHandleComm::CanTriggerEvent
L0005  tbz      w0, #0, L0036
L0006  ldr      x0, [x19, #0x88]
L0007  cbz      x0, L0041
L0008  mov      x1, xzr
L0009  bl       ActorEntity::CheckBuffMuteAttack
L0010  tbnz     w0, #0, L0036
L0011  ldr      x0, [x19, #0x88]
L0012  mov      x1, xzr
L0013  mov      x2, xzr
L0014  bl       ActorEntity::op_Inequality
L0015  tbz      w0, #0, L0021
L0016  ldr      x0, [x19, #0x88]
L0017  cbz      x0, L0041
L0018  mov      x1, xzr
L0019  bl       ActorEntity::get_IsDied
L0020  tbnz     w0, #0, L0036
L0021  ldp      x3, x1, [x19, #0x80]
L0022  ldr      x2, [x19, #0x90]
L0023  mov      x0, x19
L0024  bl       SkillRuleEventHandleComm::Trigger
L0025  ldr      x8, [x19, #0x80]
L0026  cbz      x8, L0041
L0027  ldr      x8, [x8, #0x88]
L0028  cbz      x8, L0041
L0029  ldr      w8, [x8, #0x18]
L0030  tbnz     w8, #0x1f, L0036
L0031  ldr      w9, [x19, #0x48]
L0032  add      w9, w9, #1
L0033  cmp      w9, w8
L0034  str      w9, [x19, #0x48]
L0035  b.ge     L0038
L0036  ldp      x19, x30, [sp], #0x10
L0037  ret
L0038  mov      x0, x19
L0039  ldp      x19, x30, [sp], #0x10
L0040  b        SkillRuleEventHandleComm::StopTimer
L0041  bl       ext_00011

; 99985  SkillRuleEventHandleComm::TriggerHitGroundEvent(caster, playData, hitSceneData)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x1a0
L0007  adrp     x19, ext_00000
L0008  adrp     x29, ext_00001
L0009  ldrb     w8, [x19, #0xfdb]
L0010  ldr      x29, [x29, #0x688]
L0011  mov      x23, x3
L0012  mov      x28, x2
L0013  mov      x20, x1
L0014  mov      x21, x0
L0015  tbnz     w8, #0, L0027
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x828]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x688]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x19, #0xfdb]
L0027  ldr      x0, [x29]
L0028  stp      xzr, xzr, [sp, #0x188]
L0029  str      xzr, [sp, #0x180]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0034
L0032  bl       ext_00016
L0033  ldr      x0, [x29]
L0034  cbz      x23, L0333
L0035  ldr      w8, [x23, #0x14]
L0036  cmp      w8, #4
L0037  b.eq     L0064
L0038  cmp      w8, #2
L0039  b.eq     L0092
L0040  cbnz     w8, L0325
L0041  cbz      x20, L0333
L0042  ldrb     w8, [x23, #0x30]
L0043  ldr      x9, [x20, #0x30]
L0044  add      x19, sp, #0xd0
L0045  cbz      w8, L0111
L0046  ldr      x8, [x23, #0x28]
L0047  ldur     q0, [x23, #0x18]
L0048  str      x8, [sp, #0x170]
L0049  str      q0, [x19, #0x90]
L0050  cbz      x9, L0333
L0051  ldr      x8, [sp, #0x170]
L0052  ldr      q0, [x19, #0x90]
L0053  add      x1, sp, #0x120
L0054  mov      x0, x9
L0055  str      x8, [sp, #0x130]
L0056  add      x8, sp, #0x140
L0057  mov      x2, xzr
L0058  str      q0, [x19, #0x50]
L0059  bl       EntityTransform::TransformPoint
L0060  ldr      x8, [sp, #0x150]
L0061  str      x8, [sp, #0x28]
L0062  ldr      x8, [sp, #0x140]
L0063  b        L0139
L0064  ldr      x8, [x23, #0x18]
L0065  ldr      x9, [x23, #0x28]
L0066  str      x8, [sp, #0x30]
L0067  ldrb     w8, [x23, #0x48]
L0068  str      x9, [sp, #0x28]
L0069  cbz      w8, L0090
L0070  ldr      x0, [x21, #0x10]
L0071  cbz      x0, L0333
L0072  mov      x1, x20
L0073  mov      x2, xzr
L0074  bl       BattleContext::NeedMirrorByActorSide
L0075  tbz      w0, #0, L0090
L0076  adrp     x8, ext_00001
L0077  ldr      x8, [x8, #0x698]
L0078  ldr      x0, [x8]
L0079  ldr      w8, [x0, #0xe0]
L0080  cbnz     w8, L0082
L0081  bl       ext_00016
L0082  mov      w0, #-1
L0083  mov      x1, xzr
L0084  bl       FP::op_Implicit
L0085  mov      x1, x0
L0086  ldr      x0, [sp, #0x30]
L0087  mov      x2, xzr
L0088  bl       FP::op_Multiply
L0089  str      x0, [sp, #0x30]
L0090  cbnz     x20, L0140
L0091  b        L0333
L0092  cbz      x28, L0325
L0093  ldr      x22, [x28, #0x20]
L0094  mov      x1, xzr
L0095  mov      x2, xzr
L0096  mov      x0, x22
L0097  bl       ActorEntity::op_Inequality
L0098  tbz      w0, #0, L0325
L0099  cbz      x22, L0333
L0100  mov      x0, x22
L0101  mov      x1, xzr
L0102  bl       ActorEntity::get_IsDied
L0103  tbnz     w0, #0, L0325
L0104  ldr      x8, [x22, #0x30]
L0105  cbz      x8, L0333
L0106  ldr      x9, [x8, #0x38]
L0107  ldr      x8, [x8, #0x48]
L0108  stp      x8, x9, [sp, #0x28]
L0109  cbnz     x20, L0140
L0110  b        L0333
L0111  cbz      x9, L0333
L0112  ldr      x8, [x9, #0x48]
L0113  ldur     q0, [x9, #0x38]
L0114  str      x8, [sp, #0x170]
L0115  str      q0, [x19, #0x90]
L0116  ldr      x8, [x23, #0x28]
L0117  ldur     q0, [x23, #0x18]
L0118  str      x8, [sp, #0x150]
L0119  str      q0, [x19, #0x70]
L0120  ldr      w8, [x0, #0xe0]
L0121  cbnz     w8, L0123
L0122  bl       ext_00016
L0123  ldr      x8, [sp, #0x170]
L0124  ldr      q0, [x19, #0x90]
L0125  ldr      q1, [x19, #0x70]
L0126  ldr      x9, [sp, #0x150]
L0127  str      x8, [sp, #0x100]
L0128  add      x8, sp, #0x108
L0129  add      x0, sp, #0xf0
L0130  add      x1, sp, #0xd0
L0131  mov      x2, xzr
L0132  str      q0, [x19, #0x20]
L0133  str      q1, [x19]
L0134  str      x9, [sp, #0xe0]
L0135  bl       TSVector::op_Addition
L0136  ldr      x8, [sp, #0x118]
L0137  str      x8, [sp, #0x28]
L0138  ldr      x8, [sp, #0x108]
L0139  str      x8, [sp, #0x30]
L0140  ldr      x8, [x20, #0x228]
L0141  cbz      x8, L0333
L0142  adrp     x19, ext_00241
L0143  ldr      x19, [x19, #0x828]
L0144  ldr      x22, [x8, #0x38]
L0145  ldr      x0, [x19]
L0146  ldr      w9, [x0, #0xe0]
L0147  cbnz     w9, L0150
L0148  bl       ext_00016
L0149  ldr      x0, [x19]
L0150  adrp     x9, ext_00001
L0151  ldr      x8, [x0, #0xb8]
L0152  ldr      x9, [x9, #0x698]
L0153  ldr      x24, [x23, #0x38]
L0154  ldr      x8, [x8]
L0155  ldr      x0, [x9]
L0156  str      x8, [sp, #0x20]
L0157  ldr      w8, [x0, #0xe0]
L0158  cbnz     w8, L0160
L0159  bl       ext_00016
L0160  mov      w0, wzr
L0161  mov      x1, xzr
L0162  bl       FP::op_Implicit
L0163  mov      x1, x0
L0164  mov      x0, x24
L0165  mov      x2, xzr
L0166  bl       FP::op_LessThanOrEqual
L0167  tbz      w0, #0, L0174
L0168  ldr      w1, [x21, #0x18]
L0169  ldrb     w2, [x23, #0x10]
L0170  cbz      x28, L0313
L0171  ldr      w4, [x28, #0x10]
L0172  cbnz     x22, L0315
L0173  b        L0333
L0174  ldr      x25, [sp, #0x20]
L0175  mov      w19, wzr
L0176  stp      x23, x22, [sp, #0x10]
L0177  str      x24, [sp, #8]
L0178  adrp     x8, ext_00001
L0179  ldr      x8, [x8, #0x698]
L0180  ldr      x0, [x8]
L0181  ldr      w8, [x0, #0xe0]
L0182  cbnz     w8, L0184
L0183  bl       ext_00016
L0184  mov      w0, w19
L0185  mov      x1, xzr
L0186  bl       FP::op_Implicit
L0187  ldr      x1, [x23, #0x40]
L0188  mov      x2, xzr
L0189  bl       FP::op_LessThan
L0190  tbz      w0, #0, L0325
L0191  ldr      x8, [x21, #0x10]
L0192  cbz      x8, L0333
L0193  ldr      x0, [x8, #0x30]
L0194  cbz      x0, L0333
L0195  mov      x1, x24
L0196  mov      x2, xzr
L0197  mov      x20, x28
L0198  bl       TSRandom::RandomInsideCircle
L0199  adrp     x8, ext_00001
L0200  ldr      x8, [x8, #0x698]
L0201  mov      x26, x0
L0202  mov      x27, x1
L0203  ldr      x0, [x8]
L0204  ldr      w8, [x0, #0xe0]
L0205  cbnz     w8, L0207
L0206  bl       ext_00016
L0207  mov      w0, wzr
L0208  mov      x1, xzr
L0209  mov      x23, x21
L0210  bl       FP::op_Implicit
L0211  mov      x2, x0
L0212  add      x0, sp, #0x160
L0213  mov      x1, x26
L0214  mov      x3, x27
L0215  mov      x4, xzr
L0216  stp      xzr, xzr, [sp, #0x168]
L0217  str      xzr, [sp, #0x160]
L0218  bl       TSVector::.ctor
L0219  ldr      x0, [x29]
L0220  mov      x28, x29
L0221  ldr      w8, [x0, #0xe0]
L0222  cbnz     w8, L0224
L0223  bl       ext_00016
L0224  add      x22, sp, #0xd0
L0225  ldr      x8, [sp, #0x170]
L0226  ldp      x29, x21, [sp, #0x28]
L0227  ldr      q0, [x22, #0x90]
L0228  add      x0, sp, #0xa0
L0229  str      x8, [sp, #0x90]
L0230  add      x8, sp, #0x140
L0231  add      x1, sp, #0x80
L0232  mov      x2, xzr
L0233  stp      x21, x25, [sp, #0xa0]
L0234  str      x29, [sp, #0xb0]
L0235  str      q0, [sp, #0x80]
L0236  bl       TSVector::op_Addition
L0237  ldp      x27, x24, [sp, #0x140]
L0238  ldr      x26, [sp, #0x150]
L0239  add      x8, sp, #0x140
L0240  add      x0, sp, #0x68
L0241  add      x1, sp, #0x50
L0242  mov      x2, xzr
L0243  stp      x21, x25, [sp, #0x50]
L0244  stp      x27, x24, [sp, #0x68]
L0245  str      x26, [sp, #0x78]
L0246  str      x29, [sp, #0x60]
L0247  bl       TSVector::op_Subtraction
L0248  ldr      q0, [x22, #0x70]
L0249  ldr      x8, [sp, #0x150]
L0250  add      x0, sp, #0x180
L0251  mov      x1, xzr
L0252  str      q0, [x22, #0xb0]
L0253  str      x8, [sp, #0x190]
L0254  bl       TSVector::get_magnitude
L0255  adrp     x8, ext_00001
L0256  ldr      x8, [x8, #0x698]
L0257  mov      x2, xzr
L0258  ldr      x8, [x8]
L0259  ldr      x8, [x8, #0xb8]
L0260  ldr      x1, [x8, #0x60]
L0261  bl       FP::op_GreaterThanOrEqual
L0262  tbz      w0, #0, L0291
L0263  ldr      x29, [sp, #0x10]
L0264  ldr      x8, [x23, #0x10]
L0265  cbz      x8, L0333
L0266  mov      x22, x28
L0267  ldr      x28, [x8, #0x78]
L0268  add      x0, sp, #0x160
L0269  mov      x1, x27
L0270  mov      x2, x26
L0271  mov      x3, xzr
L0272  mov      x21, x23
L0273  stp      xzr, xzr, [sp, #0x160]
L0274  bl       TSVector2::.ctor
L0275  cbz      x28, L0333
L0276  ldp      x1, x2, [sp, #0x160]
L0277  mov      x0, x28
L0278  mov      x3, xzr
L0279  bl       BattleLevelLogic::IsBulletInView
L0280  ldr      x8, [sp, #0x28]
L0281  tst      w0, #1
L0282  mov      x28, x20
L0283  mov      x23, x29
L0284  csel     x26, x26, x8, ne
L0285  ldr      x8, [sp, #0x20]
L0286  mov      x29, x22
L0287  csel     x24, x24, x8, ne
L0288  ldr      x8, [sp, #0x30]
L0289  csel     x27, x27, x8, ne
L0290  b        L0295
L0291  mov      x21, x23
L0292  ldr      x23, [sp, #0x10]
L0293  mov      x29, x28
L0294  mov      x28, x20
L0295  ldr      w1, [x21, #0x18]
L0296  ldrb     w2, [x23, #0x10]
L0297  ldr      x22, [sp, #0x18]
L0298  cbz      x28, L0302
L0299  ldr      w4, [x28, #0x10]
L0300  cbnz     x22, L0304
L0301  b        L0333
L0302  mov      w4, wzr
L0303  cbz      x22, L0333
L0304  add      x3, sp, #0x38
L0305  mov      x0, x22
L0306  mov      x5, xzr
L0307  stp      x27, x24, [sp, #0x38]
L0308  str      x26, [sp, #0x48]
L0309  bl       SkillRepeatMgr::TriggerHitSceneEvent
L0310  ldr      x24, [sp, #8]
L0311  add      w19, w19, #1
L0312  b        L0178
L0313  mov      w4, wzr
L0314  cbz      x22, L0333
L0315  ldr      x8, [sp, #0x30]
L0316  add      x3, sp, #0xb8
L0317  mov      x0, x22
L0318  mov      x5, xzr
L0319  str      x8, [sp, #0xb8]
L0320  ldr      x8, [sp, #0x28]
L0321  str      x8, [sp, #0xc8]
L0322  ldr      x8, [sp, #0x20]
L0323  str      x8, [sp, #0xc0]
L0324  bl       SkillRepeatMgr::TriggerHitSceneEvent
L0325  add      sp, sp, #0x1a0
L0326  ldp      x29, x30, [sp, #0x50]
L0327  ldp      x20, x19, [sp, #0x40]
L0328  ldp      x22, x21, [sp, #0x30]
L0329  ldp      x24, x23, [sp, #0x20]
L0330  ldp      x26, x25, [sp, #0x10]
L0331  ldp      x28, x27, [sp], #0x60
L0332  ret
L0333  bl       ext_00011

; 99986  SkillRuleEventHandleComm::OnStop()
L0000  b        SkillRuleEventHandleComm::StopTimer

; 99987  SkillRuleEventHandleComm::OnDetroy()
L0000  b        SkillRuleEventHandleComm::StopTimer

; 99988  SkillRuleEventHandleComm::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0xfdc]
L0006  ldr      x20, [x20, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xea0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xea8]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xfdc]
L0020  ldr      x0, [x20]
L0021  adrp     x22, ext_00001
L0022  adrp     x21, ext_00001
L0023  ldr      w8, [x0, #0xe0]
L0024  ldr      x22, [x22, #0xea8]
L0025  ldr      x21, [x21, #0xea0]
L0026  cbnz     w8, L0029
L0027  bl       ext_00016
L0028  ldr      x0, [x20]
L0029  ldr      x8, [x0, #0xb8]
L0030  ldr      x8, [x8, #0x30]
L0031  str      x8, [x19, #0x58]
L0032  ldr      x8, [x0, #0xb8]
L0033  ldr      x8, [x8, #0x30]
L0034  str      x8, [x19, #0x60]
L0035  ldr      x8, [x0, #0xb8]
L0036  ldr      x8, [x8, #0x30]
L0037  str      x8, [x19, #0x68]
L0038  ldr      x8, [x0, #0xb8]
L0039  ldr      x8, [x8, #0x30]
L0040  str      x8, [x19, #0x70]
L0041  ldr      x0, [x22]
L0042  bl       ext_00004
L0043  ldr      x1, [x21]
L0044  mov      x20, x0
L0045  bl       ext_00055
L0046  str      x20, [x19, #0x98]
L0047  mov      x0, x19
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  mov      x1, xzr
L0051  ldr      x22, [sp], #0x30
L0052  b        ext_00015
