; 100142  SkillRepeatRuleEventHandle::.ctor(elemData)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00336
L0005  adrp     x24, ext_00332
L0006  adrp     x23, ext_00241
L0007  adrp     x22, ext_00332
L0008  ldrb     w8, [x21, #0x26]
L0009  ldr      x24, [x24, #0x60]
L0010  ldr      x23, [x23, #0xaf8]
L0011  ldr      x22, [x22, #0x280]
L0012  mov      x19, x1
L0013  mov      x20, x0
L0014  tbnz     w8, #0, L0026
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x60]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x280]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0xaf8]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0x26]
L0026  ldr      x0, [x24]
L0027  bl       ext_00004
L0028  mov      x21, x0
L0029  bl       SkillRuleEventHandleComm::.ctor
L0030  str      x21, [x20, #0x68]
L0031  ldr      x0, [x23]
L0032  bl       ext_00004
L0033  mov      x1, xzr
L0034  mov      x21, x0
L0035  bl       SkillTriggleShootData::.ctor
L0036  str      x21, [x20, #0x80]
L0037  ldr      x2, [x22]
L0038  mov      x0, x20
L0039  mov      x1, x19
L0040  ldp      x19, x30, [sp, #0x30]
L0041  ldp      x21, x20, [sp, #0x20]
L0042  ldp      x23, x22, [sp, #0x10]
L0043  ldr      x24, [sp], #0x40
L0044  b        ext_00335

; 100143  SkillRepeatRuleEventHandle::OnInit()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x68]
L0002  cbz      x8, L0008
L0003  ldr      w2, [x0, #0x28]
L0004  ldr      x1, [x0, #0x10]
L0005  mov      x0, x8
L0006  ldr      x30, [sp], #0x10
L0007  b        SkillRuleEventHandleComm::Init
L0008  bl       ext_00011

; 100144  SkillRepeatRuleEventHandle::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0017
L0003  mov      x19, x0
L0004  ldr      x0, [x8, #0x58]
L0005  cbz      x0, L0017
L0006  add      x1, x19, #0x70
L0007  mov      x2, xzr
L0008  bl       FTimerMgr::DestroyTimer
L0009  ldr      x8, [x19, #0x10]
L0010  cbz      x8, L0017
L0011  ldr      x0, [x8, #0x58]
L0012  cbz      x0, L0017
L0013  add      x1, x19, #0x78
L0014  mov      x2, xzr
L0015  ldp      x19, x30, [sp], #0x10
L0016  b        FTimerMgr::DestroyTimer
L0017  bl       ext_00011

; 100145  SkillRepeatRuleEventHandle::CheckElementConfig(errField)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0x27]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00332
L0007  ldr      x0, [x0, #0x288]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x148]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x290]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x27]
L0017  ldr      x8, [x19]
L0018  mov      x0, x19
L0019  ldp      x9, x1, [x8, #0x198]
L0020  blr      x9
L0021  ldr      x8, [x19]
L0022  mov      x20, x0
L0023  mov      x0, x19
L0024  ldp      x9, x1, [x8, #0x188]
L0025  blr      x9
L0026  cmp      w0, #1
L0027  b.ne     L0068
L0028  ldr      x8, [x19, #0x60]
L0029  cbz      x8, L0072
L0030  ldr      w9, [x8, #0x60]
L0031  cmp      w9, #2
L0032  b.ne     L0039
L0033  ldr      x8, [x8, #0x70]
L0034  cbz      x8, L0072
L0035  ldrb     w8, [x8, #0x28]
L0036  mov      w9, #1
L0037  cbnz     x20, L0042
L0038  b        L0072
L0039  mov      w8, wzr
L0040  mov      w9, wzr
L0041  cbz      x20, L0072
L0042  ldr      w10, [x20, #0x10]
L0043  cmp      w10, #1
L0044  cset     w11, eq
L0045  cmp      w10, #4
L0046  cset     w10, eq
L0047  orr      w10, w11, w10
L0048  tst      w9, w10
L0049  b.eq     L0068
L0050  ldr      w9, [x20, #0x14]
L0051  cmp      w8, w9
L0052  b.ne     L0068
L0053  adrp     x8, ext_00137
L0054  ldr      x8, [x8, #0x148]
L0055  ldr      w9, [x19, #0x28]
L0056  adrp     x19, ext_00332
L0057  add      x1, sp, #0xc
L0058  ldr      x0, [x8]
L0059  ldr      x19, [x19, #0x290]
L0060  str      w9, [sp, #0xc]
L0061  bl       ext_00040
L0062  ldr      x8, [x19]
L0063  mov      x1, x0
L0064  mov      x2, xzr
L0065  mov      x0, x8
L0066  bl       ext_00041
L0067  b        L0069
L0068  mov      x0, xzr
L0069  ldp      x19, x30, [sp, #0x10]
L0070  ldr      x20, [sp], #0x20
L0071  ret
L0072  bl       ext_00011

; 100146  SkillRepeatRuleEventHandle::OnStart(caster, playData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  ldrb     w8, [x22, #0x28]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x288]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0x28]
L0014  ldrb     w8, [x21, #0x88]
L0015  cbnz     w8, L0035
L0016  ldr      x8, [x21]
L0017  mov      w9, #1
L0018  strb     w9, [x21, #0x88]
L0019  mov      x0, x21
L0020  ldp      x9, x1, [x8, #0x198]
L0021  blr      x9
L0022  cbz      x0, L0039
L0023  ldr      w8, [x0, #0x10]
L0024  cmp      w8, #0xd
L0025  b.ne     L0035
L0026  ldr      x0, [x21, #0x68]
L0027  cbz      x0, L0039
L0028  ldr      x3, [x21, #0x60]
L0029  mov      x1, x20
L0030  mov      x2, x19
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  ldr      x22, [sp], #0x30
L0034  b        SkillRuleEventHandleComm::TriggerStartEvent
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  bl       ext_00011

; 100147  SkillRepeatRuleEventHandle::OnShootTarget(caster, shootData, skillGid)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00336
L0005  ldrb     w8, [x23, #0x29]
L0006  mov      w21, w3
L0007  mov      x22, x2
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x178]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x180]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00332
L0018  ldr      x0, [x0, #0x288]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0x29]
L0022  mov      x0, x19
L0023  mov      x1, xzr
L0024  mov      x2, xzr
L0025  bl       ActorEntity::op_Equality
L0026  tbnz     w0, #0, L0032
L0027  cbz      x19, L0111
L0028  mov      x0, x19
L0029  mov      x1, xzr
L0030  bl       ActorEntity::get_IsDied
L0031  tbz      w0, #0, L0037
L0032  ldp      x19, x30, [sp, #0x30]
L0033  ldp      x21, x20, [sp, #0x20]
L0034  ldp      x23, x22, [sp, #0x10]
L0035  ldp      x25, x24, [sp], #0x40
L0036  ret
L0037  ldr      x9, [x20, #0x60]
L0038  cbz      x9, L0111
L0039  ldr      x8, [x9, #0x58]
L0040  cbz      x8, L0111
L0041  ldrb     w10, [x8, #0x10]
L0042  ldr      w24, [x9, #0x60]
L0043  cbz      w10, L0087
L0044  ldr      w9, [x8, #0x14]
L0045  cmp      w9, #1
L0046  b.ne     L0087
L0047  ldr      w9, [x8, #0x1c]
L0048  cbz      w9, L0081
L0049  cbz      x22, L0111
L0050  ldr      x0, [x22, #0x10]
L0051  cbz      x0, L0111
L0052  ldr      w8, [x0, #0x18]
L0053  cmp      w8, #1
L0054  b.lt     L0032
L0055  adrp     x25, ext_00332
L0056  ldr      x25, [x25, #0x180]
L0057  mov      w23, wzr
L0058  ldr      x2, [x25]
L0059  mov      w1, w23
L0060  bl       ext_00039
L0061  cbz      x0, L0111
L0062  ldr      x8, [x0, #0x28]
L0063  cbz      x8, L0111
L0064  ldr      x9, [x20, #0x60]
L0065  cbz      x9, L0111
L0066  ldr      x9, [x9, #0x58]
L0067  cbz      x9, L0111
L0068  ldr      x0, [x8, #0xa0]
L0069  cbz      x0, L0111
L0070  ldr      w1, [x9, #0x18]
L0071  mov      x2, xzr
L0072  bl       BuffManger::IsBuffStateSet
L0073  tbnz     w0, #0, L0087
L0074  ldr      x0, [x22, #0x10]
L0075  cbz      x0, L0111
L0076  ldr      w8, [x0, #0x18]
L0077  add      w23, w23, #1
L0078  cmp      w23, w8
L0079  b.lt     L0058
L0080  b        L0032
L0081  ldr      x0, [x19, #0xa0]
L0082  cbz      x0, L0111
L0083  ldr      w1, [x8, #0x18]
L0084  mov      x2, xzr
L0085  bl       BuffManger::IsBuffStateSet
L0086  tbz      w0, #0, L0032
L0087  cmp      w24, #2
L0088  b.ne     L0098
L0089  mov      x0, x20
L0090  mov      x1, x19
L0091  mov      x2, x22
L0092  mov      w3, w21
L0093  ldp      x19, x30, [sp, #0x30]
L0094  ldp      x21, x20, [sp, #0x20]
L0095  ldp      x23, x22, [sp, #0x10]
L0096  ldp      x25, x24, [sp], #0x40
L0097  b        SkillRepeatRuleEventHandle::OnHitRandomHitEvent
L0098  sub      w8, w24, #3
L0099  cmp      w8, #2
L0100  b.hs     L0032
L0101  ldr      x0, [x20, #0x68]
L0102  cbz      x0, L0111
L0103  ldr      x3, [x20, #0x60]
L0104  mov      x1, x19
L0105  ldp      x19, x30, [sp, #0x30]
L0106  ldp      x21, x20, [sp, #0x20]
L0107  ldp      x23, x22, [sp, #0x10]
L0108  mov      x2, xzr
L0109  ldp      x25, x24, [sp], #0x40
L0110  b        SkillRuleEventHandleComm::Trigger
L0111  bl       ext_00011

; 100148  SkillRepeatRuleEventHandle::OnPlaySkill(caster, playData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  ldrb     w8, [x22, #0x2a]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x288]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0x2a]
L0014  mov      x0, x20
L0015  mov      x1, xzr
L0016  mov      x2, xzr
L0017  bl       ActorEntity::op_Equality
L0018  tbnz     w0, #0, L0041
L0019  ldr      x8, [x21, #0x60]
L0020  cbz      x8, L0054
L0021  ldr      x8, [x8, #0x58]
L0022  cbz      x8, L0054
L0023  ldrb     w9, [x8, #0x10]
L0024  cbz      w9, L0036
L0025  ldr      w9, [x8, #0x14]
L0026  cmp      w9, #1
L0027  b.ne     L0036
L0028  cbz      x20, L0054
L0029  ldr      x0, [x20, #0xa0]
L0030  cbz      x0, L0054
L0031  ldr      w1, [x8, #0x18]
L0032  mov      x2, xzr
L0033  bl       BuffManger::IsBuffStateSet
L0034  tbnz     w0, #0, L0037
L0035  b        L0041
L0036  cbz      x20, L0054
L0037  mov      x0, x20
L0038  mov      x1, xzr
L0039  bl       ActorEntity::get_IsDied
L0040  tbz      w0, #0, L0045
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  ldr      x22, [sp], #0x30
L0044  ret
L0045  ldr      x0, [x21, #0x68]
L0046  cbz      x0, L0054
L0047  ldr      x3, [x21, #0x60]
L0048  mov      x1, x20
L0049  mov      x2, x19
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldr      x22, [sp], #0x30
L0053  b        SkillRuleEventHandleComm::Trigger
L0054  bl       ext_00011

; 100149  SkillRepeatRuleEventHandle::OnKillTarget(caster, target, skillGid)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00336
L0004  ldrb     w8, [x23, #0x2b]
L0005  mov      w20, w3
L0006  mov      x21, x2
L0007  mov      x19, x1
L0008  mov      x22, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x288]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0x2b]
L0015  mov      x0, x19
L0016  mov      x1, xzr
L0017  mov      x2, xzr
L0018  bl       ActorEntity::op_Equality
L0019  tbnz     w0, #0, L0081
L0020  cbz      x19, L0085
L0021  mov      x0, x19
L0022  mov      x1, xzr
L0023  bl       ActorEntity::get_IsDied
L0024  tbnz     w0, #0, L0081
L0025  ldr      x8, [x22, #0x60]
L0026  cbz      x8, L0085
L0027  ldr      x8, [x8, #0x58]
L0028  cbz      x8, L0085
L0029  ldrb     w9, [x8, #0x10]
L0030  cbz      w9, L0041
L0031  ldr      w9, [x8, #0x14]
L0032  cmp      w9, #1
L0033  b.ne     L0041
L0034  cbz      x21, L0085
L0035  ldr      x0, [x21, #0xa0]
L0036  cbz      x0, L0085
L0037  ldr      w1, [x8, #0x18]
L0038  mov      x2, xzr
L0039  bl       BuffManger::IsBuffStateSet
L0040  tbz      w0, #0, L0081
L0041  ldr      x8, [x22]
L0042  mov      x0, x22
L0043  ldp      x9, x1, [x8, #0x198]
L0044  blr      x9
L0045  ldr      x9, [x22, #0x10]
L0046  cbz      x9, L0085
L0047  ldr      x8, [x22, #0x60]
L0048  cbz      x8, L0085
L0049  mov      x1, x0
L0050  ldr      x0, [x9, #0x68]
L0051  cbz      x0, L0085
L0052  ldr      x3, [x8, #0x30]
L0053  mov      x2, x21
L0054  mov      x4, xzr
L0055  bl       SkillShootUtil::CanTriggerKillTarget
L0056  tbz      w0, #0, L0081
L0057  ldr      x3, [x22, #0x60]
L0058  cbz      x3, L0085
L0059  ldr      w8, [x3, #0x60]
L0060  cmp      w8, #2
L0061  b.ne     L0070
L0062  mov      x1, x19
L0063  mov      x2, x21
L0064  mov      w3, w20
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  mov      x0, x22
L0068  ldp      x23, x22, [sp], #0x30
L0069  b        SkillRepeatRuleEventHandle::OnHitRandomHitEvent
L0070  sub      w8, w8, #3
L0071  cmp      w8, #2
L0072  b.hs     L0081
L0073  ldr      x0, [x22, #0x68]
L0074  cbz      x0, L0085
L0075  mov      x1, x19
L0076  ldp      x19, x30, [sp, #0x20]
L0077  ldp      x21, x20, [sp, #0x10]
L0078  mov      x2, xzr
L0079  ldp      x23, x22, [sp], #0x30
L0080  b        SkillRuleEventHandleComm::Trigger
L0081  ldp      x19, x30, [sp, #0x20]
L0082  ldp      x21, x20, [sp, #0x10]
L0083  ldp      x23, x22, [sp], #0x30
L0084  ret
L0085  bl       ext_00011

; 100150  SkillRepeatRuleEventHandle::OnEnemyDie(caster, target, skillGid)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00336
L0004  ldrb     w8, [x23, #0x2c]
L0005  mov      w20, w3
L0006  mov      x21, x2
L0007  mov      x19, x1
L0008  mov      x22, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x288]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0x2c]
L0015  mov      x0, x19
L0016  mov      x1, xzr
L0017  mov      x2, xzr
L0018  bl       ActorEntity::op_Equality
L0019  tbnz     w0, #0, L0075
L0020  cbz      x19, L0087
L0021  mov      x0, x19
L0022  mov      x1, xzr
L0023  bl       ActorEntity::get_IsDied
L0024  tbnz     w0, #0, L0075
L0025  ldr      x8, [x22, #0x60]
L0026  cbz      x8, L0087
L0027  ldr      x8, [x8, #0x58]
L0028  cbz      x8, L0087
L0029  ldrb     w9, [x8, #0x10]
L0030  cbz      w9, L0041
L0031  ldr      w9, [x8, #0x14]
L0032  cmp      w9, #1
L0033  b.ne     L0041
L0034  cbz      x21, L0087
L0035  ldr      x0, [x21, #0xa0]
L0036  cbz      x0, L0087
L0037  ldr      w1, [x8, #0x18]
L0038  mov      x2, xzr
L0039  bl       BuffManger::IsBuffStateSet
L0040  tbz      w0, #0, L0075
L0041  ldr      x8, [x22]
L0042  mov      x0, x22
L0043  ldp      x9, x1, [x8, #0x198]
L0044  blr      x9
L0045  ldr      x9, [x22, #0x10]
L0046  cbz      x9, L0087
L0047  ldr      x8, [x22, #0x60]
L0048  cbz      x8, L0087
L0049  mov      x1, x0
L0050  ldr      x0, [x9, #0x68]
L0051  cbz      x0, L0087
L0052  ldr      x3, [x8, #0x30]
L0053  mov      x2, x21
L0054  mov      x4, xzr
L0055  bl       SkillShootUtil::CanTriggerKillTarget
L0056  tbz      w0, #0, L0075
L0057  ldr      x3, [x22, #0x60]
L0058  cbz      x3, L0087
L0059  ldr      w8, [x3, #0x60]
L0060  sub      w9, w8, #3
L0061  cmp      w9, #2
L0062  b.lo     L0079
L0063  cmp      w8, #7
L0064  b.eq     L0067
L0065  cmp      w8, #2
L0066  b.ne     L0075
L0067  mov      x1, x19
L0068  mov      x2, x21
L0069  mov      w3, w20
L0070  ldp      x19, x30, [sp, #0x20]
L0071  ldp      x21, x20, [sp, #0x10]
L0072  mov      x0, x22
L0073  ldp      x23, x22, [sp], #0x30
L0074  b        SkillRepeatRuleEventHandle::OnHitRandomHitEventAtTargetPosition
L0075  ldp      x19, x30, [sp, #0x20]
L0076  ldp      x21, x20, [sp, #0x10]
L0077  ldp      x23, x22, [sp], #0x30
L0078  ret
L0079  ldr      x0, [x22, #0x68]
L0080  cbz      x0, L0087
L0081  mov      x1, x19
L0082  ldp      x19, x30, [sp, #0x20]
L0083  ldp      x21, x20, [sp, #0x10]
L0084  mov      x2, xzr
L0085  ldp      x23, x22, [sp], #0x30
L0086  b        SkillRuleEventHandleComm::Trigger
L0087  bl       ext_00011

; 100151  SkillRepeatRuleEventHandle::OnKilled(target)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x2d]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x288]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x2d]
L0012  ldr      x8, [x20, #0x60]
L0013  cbz      x8, L0044
L0014  ldr      x8, [x8, #0x58]
L0015  cbz      x8, L0044
L0016  ldrb     w9, [x8, #0x10]
L0017  cbz      w9, L0028
L0018  ldr      w9, [x8, #0x14]
L0019  cmp      w9, #1
L0020  b.ne     L0028
L0021  cbz      x19, L0044
L0022  ldr      x0, [x19, #0xa0]
L0023  cbz      x0, L0044
L0024  ldr      w1, [x8, #0x18]
L0025  mov      x2, xzr
L0026  bl       BuffManger::IsBuffStateSet
L0027  tbz      w0, #0, L0041
L0028  mov      x0, x19
L0029  mov      x1, xzr
L0030  mov      x2, xzr
L0031  bl       ActorEntity::op_Inequality
L0032  tbz      w0, #0, L0041
L0033  ldr      x0, [x20, #0x68]
L0034  cbz      x0, L0044
L0035  ldr      x3, [x20, #0x60]
L0036  mov      x1, x19
L0037  ldp      x19, x30, [sp, #0x10]
L0038  mov      x2, xzr
L0039  ldp      x21, x20, [sp], #0x20
L0040  b        SkillRuleEventHandleComm::Trigger
L0041  ldp      x19, x30, [sp, #0x10]
L0042  ldp      x21, x20, [sp], #0x20
L0043  ret
L0044  bl       ext_00011

; 100152  SkillRepeatRuleEventHandle::OnTranslateFinish(caster, transId, skillGid)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x2e]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x288]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x2e]
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  mov      x2, xzr
L0015  bl       ActorEntity::op_Equality
L0016  tbnz     w0, #0, L0022
L0017  cbz      x19, L0048
L0018  mov      x0, x19
L0019  mov      x1, xzr
L0020  bl       ActorEntity::get_IsDied
L0021  tbz      w0, #0, L0025
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldp      x21, x20, [sp], #0x20
L0024  ret
L0025  ldr      x8, [x20, #0x60]
L0026  cbz      x8, L0048
L0027  ldr      x8, [x8, #0x58]
L0028  cbz      x8, L0048
L0029  ldrb     w9, [x8, #0x10]
L0030  cbz      w9, L0040
L0031  ldr      w9, [x8, #0x14]
L0032  cmp      w9, #1
L0033  b.ne     L0040
L0034  ldr      x0, [x19, #0xa0]
L0035  cbz      x0, L0048
L0036  ldr      w1, [x8, #0x18]
L0037  mov      x2, xzr
L0038  bl       BuffManger::IsBuffStateSet
L0039  tbz      w0, #0, L0022
L0040  ldr      x0, [x20, #0x68]
L0041  cbz      x0, L0048
L0042  ldr      x3, [x20, #0x60]
L0043  mov      x1, x19
L0044  ldp      x19, x30, [sp, #0x10]
L0045  mov      x2, xzr
L0046  ldp      x21, x20, [sp], #0x20
L0047  b        SkillRuleEventHandleComm::Trigger
L0048  bl       ext_00011

; 100153  SkillRepeatRuleEventHandle::OnHitted(caster)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00336
L0004  adrp     x22, ext_00332
L0005  ldrb     w8, [x20, #0x2f]
L0006  ldr      x22, [x22, #0x2d0]
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x288]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x2d8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00332
L0023  ldr      x0, [x0, #0x2d0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00332
L0026  ldr      x0, [x0, #0x38]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0x2f]
L0030  ldr      x0, [x22]
L0031  bl       ext_00004
L0032  mov      x1, xzr
L0033  mov      x20, x0
L0034  bl       ext_00015
L0035  cbz      x20, L0160
L0036  mov      x0, x21
L0037  mov      x1, xzr
L0038  mov      x2, xzr
L0039  stp      x19, x21, [x20, #0x10]
L0040  bl       ActorEntity::op_Equality
L0041  tbz      w0, #0, L0046
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldp      x23, x22, [sp], #0x30
L0045  ret
L0046  ldr      x8, [x19, #0x60]
L0047  cbz      x8, L0160
L0048  ldr      x9, [x8, #0x58]
L0049  cbz      x9, L0160
L0050  ldrb     w10, [x9, #0x10]
L0051  cbz      w10, L0065
L0052  ldr      w10, [x9, #0x14]
L0053  cmp      w10, #1
L0054  b.ne     L0065
L0055  ldr      x8, [x20, #0x18]
L0056  cbz      x8, L0160
L0057  ldr      x0, [x8, #0xa0]
L0058  cbz      x0, L0160
L0059  ldr      w1, [x9, #0x18]
L0060  mov      x2, xzr
L0061  bl       BuffManger::IsBuffStateSet
L0062  tbz      w0, #0, L0042
L0063  ldr      x8, [x19, #0x60]
L0064  cbz      x8, L0160
L0065  ldr      x8, [x8, #0x88]
L0066  cbz      x8, L0160
L0067  adrp     x22, ext_00001
L0068  ldr      x22, [x22, #0x698]
L0069  ldr      x21, [x8, #0x30]
L0070  ldr      x0, [x22]
L0071  ldr      w9, [x0, #0xe0]
L0072  cbnz     w9, L0074
L0073  bl       ext_00016
L0074  mov      w0, wzr
L0075  mov      x1, xzr
L0076  bl       FP::op_Implicit
L0077  mov      x1, x0
L0078  mov      x0, x21
L0079  mov      x2, xzr
L0080  bl       FP::op_GreaterThan
L0081  tbz      w0, #0, L0151
L0082  ldr      x0, [x19, #0x70]
L0083  mov      x1, xzr
L0084  bl       FTimer::IsNull
L0085  tbz      w0, #0, L0042
L0086  ldr      x8, [x19, #0x60]
L0087  cbz      x8, L0160
L0088  ldr      x8, [x8, #0x88]
L0089  cbz      x8, L0160
L0090  ldr      x0, [x22]
L0091  ldrb     w23, [x8, #0x2c]
L0092  ldr      w9, [x0, #0xe0]
L0093  cbnz     w9, L0096
L0094  bl       ext_00016
L0095  ldr      x0, [x22]
L0096  ldr      x8, [x0, #0xb8]
L0097  ldr      x21, [x8, #0x18]
L0098  cbz      w23, L0112
L0099  ldr      x8, [x20, #0x18]
L0100  cbz      x8, L0160
L0101  ldr      x8, [x8, #0x188]
L0102  cbz      x8, L0160
L0103  ldr      x0, [x8, #0x28]
L0104  cbz      x0, L0160
L0105  mov      x1, xzr
L0106  bl       ActorAttrData::get_AtkSpeed
L0107  mov      x1, x0
L0108  mov      x0, x21
L0109  mov      x2, xzr
L0110  bl       FP::op_Addition
L0111  mov      x21, x0
L0112  ldr      x8, [x19, #0x60]
L0113  cbz      x8, L0160
L0114  ldr      x8, [x8, #0x88]
L0115  cbz      x8, L0160
L0116  ldr      x0, [x22]
L0117  ldr      x22, [x8, #0x30]
L0118  ldr      w9, [x0, #0xe0]
L0119  cbnz     w9, L0121
L0120  bl       ext_00016
L0121  mov      x0, x22
L0122  mov      x1, x21
L0123  mov      x2, xzr
L0124  bl       FP::op_Division
L0125  ldr      x8, [x19, #0x10]
L0126  cbz      x8, L0160
L0127  adrp     x9, ext_00023
L0128  ldr      x9, [x9, #0xb28]
L0129  mov      x21, x0
L0130  adrp     x23, ext_00332
L0131  ldr      x22, [x8, #0x58]
L0132  ldr      x0, [x9]
L0133  ldr      x23, [x23, #0x2d8]
L0134  bl       ext_00004
L0135  ldr      x2, [x23]
L0136  mov      x1, x20
L0137  mov      x3, xzr
L0138  mov      x23, x0
L0139  bl       ext_00024
L0140  cbz      x22, L0160
L0141  adrp     x8, ext_00332
L0142  ldr      x8, [x8, #0x38]
L0143  mov      x0, x22
L0144  mov      x2, x21
L0145  mov      x3, x23
L0146  ldr      x1, [x8]
L0147  mov      x4, xzr
L0148  bl       FTimerMgr::CreateOnceTimer
L0149  str      x0, [x19, #0x70]
L0150  b        L0042
L0151  ldr      x0, [x19, #0x68]
L0152  cbz      x0, L0160
L0153  ldr      x3, [x19, #0x60]
L0154  ldr      x1, [x20, #0x18]
L0155  ldp      x19, x30, [sp, #0x20]
L0156  ldp      x21, x20, [sp, #0x10]
L0157  mov      x2, xzr
L0158  ldp      x23, x22, [sp], #0x30
L0159  b        SkillRuleEventHandleComm::Trigger
L0160  bl       ext_00011

; 100154  SkillRepeatRuleEventHandle::OnSelfTrigger(caster, skillGid)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00336
L0004  adrp     x22, ext_00332
L0005  ldrb     w8, [x20, #0x30]
L0006  ldr      x22, [x22, #0x2e0]
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x288]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x2e8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00332
L0023  ldr      x0, [x0, #0x2e0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00332
L0026  ldr      x0, [x0, #0x38]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0x30]
L0030  ldr      x0, [x22]
L0031  bl       ext_00004
L0032  mov      x1, xzr
L0033  mov      x20, x0
L0034  bl       ext_00015
L0035  cbz      x20, L0155
L0036  mov      x0, x21
L0037  mov      x1, xzr
L0038  mov      x2, xzr
L0039  stp      x19, x21, [x20, #0x10]
L0040  bl       ActorEntity::op_Equality
L0041  tbnz     w0, #0, L0142
L0042  ldr      x8, [x19, #0x60]
L0043  cbz      x8, L0155
L0044  ldr      x9, [x8, #0x58]
L0045  cbz      x9, L0155
L0046  ldrb     w10, [x9, #0x10]
L0047  cbz      w10, L0061
L0048  ldr      w10, [x9, #0x14]
L0049  cmp      w10, #1
L0050  b.ne     L0061
L0051  ldr      x8, [x20, #0x18]
L0052  cbz      x8, L0155
L0053  ldr      x0, [x8, #0xa0]
L0054  cbz      x0, L0155
L0055  ldr      w1, [x9, #0x18]
L0056  mov      x2, xzr
L0057  bl       BuffManger::IsBuffStateSet
L0058  tbz      w0, #0, L0142
L0059  ldr      x8, [x19, #0x60]
L0060  cbz      x8, L0155
L0061  ldr      x8, [x8, #0x88]
L0062  cbz      x8, L0155
L0063  adrp     x22, ext_00001
L0064  ldr      x22, [x22, #0x698]
L0065  ldr      x21, [x8, #0x30]
L0066  ldr      x0, [x22]
L0067  ldr      w9, [x0, #0xe0]
L0068  cbnz     w9, L0070
L0069  bl       ext_00016
L0070  mov      w0, wzr
L0071  mov      x1, xzr
L0072  bl       FP::op_Implicit
L0073  mov      x1, x0
L0074  mov      x0, x21
L0075  mov      x2, xzr
L0076  bl       FP::op_GreaterThan
L0077  tbz      w0, #0, L0146
L0078  ldr      x8, [x19, #0x60]
L0079  cbz      x8, L0155
L0080  ldr      x8, [x8, #0x88]
L0081  cbz      x8, L0155
L0082  ldr      x0, [x22]
L0083  ldrb     w23, [x8, #0x2c]
L0084  ldr      w9, [x0, #0xe0]
L0085  cbnz     w9, L0088
L0086  bl       ext_00016
L0087  ldr      x0, [x22]
L0088  ldr      x8, [x0, #0xb8]
L0089  ldr      x21, [x8, #0x18]
L0090  cbz      w23, L0104
L0091  ldr      x8, [x20, #0x18]
L0092  cbz      x8, L0155
L0093  ldr      x8, [x8, #0x188]
L0094  cbz      x8, L0155
L0095  ldr      x0, [x8, #0x28]
L0096  cbz      x0, L0155
L0097  mov      x1, xzr
L0098  bl       ActorAttrData::get_AtkSpeed
L0099  mov      x1, x0
L0100  mov      x0, x21
L0101  mov      x2, xzr
L0102  bl       FP::op_Addition
L0103  mov      x21, x0
L0104  ldr      x8, [x19, #0x60]
L0105  cbz      x8, L0155
L0106  ldr      x8, [x8, #0x88]
L0107  cbz      x8, L0155
L0108  ldr      x0, [x22]
L0109  ldr      x22, [x8, #0x30]
L0110  ldr      w9, [x0, #0xe0]
L0111  cbnz     w9, L0113
L0112  bl       ext_00016
L0113  mov      x0, x22
L0114  mov      x1, x21
L0115  mov      x2, xzr
L0116  bl       FP::op_Division
L0117  ldr      x8, [x19, #0x10]
L0118  cbz      x8, L0155
L0119  adrp     x9, ext_00023
L0120  ldr      x9, [x9, #0xb28]
L0121  mov      x21, x0
L0122  adrp     x23, ext_00332
L0123  ldr      x22, [x8, #0x58]
L0124  ldr      x0, [x9]
L0125  ldr      x23, [x23, #0x2e8]
L0126  bl       ext_00004
L0127  ldr      x2, [x23]
L0128  mov      x1, x20
L0129  mov      x3, xzr
L0130  mov      x23, x0
L0131  bl       ext_00024
L0132  cbz      x22, L0155
L0133  adrp     x8, ext_00332
L0134  ldr      x8, [x8, #0x38]
L0135  mov      x0, x22
L0136  mov      x2, x21
L0137  mov      x3, x23
L0138  ldr      x1, [x8]
L0139  mov      x4, xzr
L0140  bl       FTimerMgr::CreateOnceTimer
L0141  str      x0, [x19, #0x70]
L0142  ldp      x19, x30, [sp, #0x20]
L0143  ldp      x21, x20, [sp, #0x10]
L0144  ldp      x23, x22, [sp], #0x30
L0145  ret
L0146  ldr      x0, [x19, #0x68]
L0147  cbz      x0, L0155
L0148  ldr      x3, [x19, #0x60]
L0149  ldr      x1, [x20, #0x18]
L0150  ldp      x19, x30, [sp, #0x20]
L0151  ldp      x21, x20, [sp, #0x10]
L0152  mov      x2, xzr
L0153  ldp      x23, x22, [sp], #0x30
L0154  b        SkillRuleEventHandleComm::Trigger
L0155  bl       ext_00011

; 100155  SkillRepeatRuleEventHandle::OnHitRandomHitEvent(caster, shootData, skillGid)
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  str      x2, [sp, #0x18]
L0008  adrp     x19, ext_00336
L0009  adrp     x20, ext_00332
L0010  ldrb     w8, [x19, #0x31]
L0011  ldr      x20, [x20, #0x298]
L0012  mov      w23, w3
L0013  mov      x22, x1
L0014  mov      x29, x0
L0015  tbnz     w8, #0, L0057
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0xb28]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00018
L0020  ldr      x0, [x0, #0xb50]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00023
L0023  ldr      x0, [x0, #0x498]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0x698]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00332
L0029  ldr      x0, [x0, #0x2a0]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00332
L0032  ldr      x0, [x0, #0x2a8]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00332
L0035  ldr      x0, [x0, #0x178]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00332
L0038  ldr      x0, [x0, #0x180]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00332
L0041  ldr      x0, [x0, #0x288]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00332
L0044  ldr      x0, [x0, #0x2b0]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00332
L0047  ldr      x0, [x0, #0x298]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00332
L0050  ldr      x0, [x0, #0x2b8]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00332
L0053  ldr      x0, [x0, #0x2c0]
L0054  bl       ext_00002
L0055  mov      w8, #1
L0056  strb     w8, [x19, #0x31]
L0057  ldr      x0, [x20]
L0058  bl       ext_00004
L0059  mov      x1, xzr
L0060  mov      x19, x0
L0061  bl       ext_00015
L0062  cbz      x19, L0346
L0063  mov      x0, x22
L0064  mov      x1, xzr
L0065  mov      x2, xzr
L0066  stp      x29, x22, [x19, #0x10]
L0067  str      w23, [x19, #0x28]
L0068  bl       ActorEntity::op_Equality
L0069  ldr      x20, [sp, #0x18]
L0070  tbnz     w0, #0, L0076
L0071  ldr      x0, [x19, #0x18]
L0072  cbz      x0, L0346
L0073  mov      x1, xzr
L0074  bl       ActorEntity::get_IsDied
L0075  tbz      w0, #0, L0085
L0076  mov      w0, wzr
L0077  ldp      x29, x30, [sp, #0x70]
L0078  ldp      x20, x19, [sp, #0x60]
L0079  ldp      x22, x21, [sp, #0x50]
L0080  ldp      x24, x23, [sp, #0x40]
L0081  ldp      x26, x25, [sp, #0x30]
L0082  ldp      x28, x27, [sp, #0x20]
L0083  add      sp, sp, #0x80
L0084  ret
L0085  ldr      x8, [x29, #0x60]
L0086  cbz      x8, L0346
L0087  ldr      x9, [x19, #0x18]
L0088  cbz      x9, L0346
L0089  ldr      x9, [x9, #0x188]
L0090  cbz      x9, L0346
L0091  ldr      x10, [x8, #0x70]
L0092  ldr      x8, [x29, #0x80]
L0093  ldr      x22, [x9, #0x40]
L0094  str      x10, [sp, #0x10]
L0095  str      x8, [x19, #0x20]
L0096  cbz      x10, L0346
L0097  cbz      x8, L0346
L0098  ldr      x9, [sp, #0x10]
L0099  ldr      x23, [x8, #0x10]
L0100  ldrb     w9, [x9, #0x28]
L0101  str      w9, [x8, #0x18]
L0102  cbz      x23, L0346
L0103  ldp      w2, w8, [x23, #0x18]
L0104  add      w8, w8, #1
L0105  cmp      w2, #1
L0106  stp      wzr, w8, [x23, #0x18]
L0107  b.lt     L0112
L0108  ldr      x0, [x23, #0x10]
L0109  mov      w1, wzr
L0110  mov      x3, xzr
L0111  bl       ext_00059
L0112  str      x19, [sp, #8]
L0113  cbz      x20, L0346
L0114  ldr      x0, [x20, #0x10]
L0115  cbz      x0, L0346
L0116  adrp     x19, ext_00001
L0117  ldr      x19, [x19, #0x698]
L0118  ldr      x8, [sp, #0x10]
L0119  mov      w24, wzr
L0120  ldr      x25, [x8, #0x10]
L0121  ldr      x26, [x8, #0x20]
L0122  ldr      w21, [x8, #0x18]
L0123  ldr      w8, [x0, #0x18]
L0124  cmp      w24, w8
L0125  b.ge     L0250
L0126  adrp     x8, ext_00332
L0127  ldr      x8, [x8, #0x180]
L0128  mov      w1, w24
L0129  ldr      x2, [x8]
L0130  bl       ext_00039
L0131  cmp      w21, #2
L0132  mov      x27, x0
L0133  b.eq     L0164
L0134  cmp      w21, #1
L0135  b.ne     L0192
L0136  ldr      x0, [x19]
L0137  ldr      w8, [x0, #0xe0]
L0138  cbnz     w8, L0140
L0139  bl       ext_00016
L0140  mov      w0, #1
L0141  mov      x1, xzr
L0142  bl       FP::op_Implicit
L0143  mov      x1, x0
L0144  mov      x0, x26
L0145  mov      x2, xzr
L0146  bl       FP::op_LessThan
L0147  tbz      w0, #0, L0192
L0148  cbz      x27, L0346
L0149  ldr      x8, [x27, #0x28]
L0150  cbz      x8, L0346
L0151  ldr      x8, [x8, #0x188]
L0152  cbz      x8, L0346
L0153  ldr      x0, [x19]
L0154  ldr      x28, [x8, #0x50]
L0155  ldr      w9, [x0, #0xe0]
L0156  cbnz     w9, L0158
L0157  bl       ext_00016
L0158  mov      x0, x28
L0159  mov      x1, x26
L0160  mov      x2, xzr
L0161  bl       FP::op_LessThan
L0162  tbz      w0, #0, L0193
L0163  b        L0246
L0164  ldr      x0, [x19]
L0165  ldr      w8, [x0, #0xe0]
L0166  cbnz     w8, L0168
L0167  bl       ext_00016
L0168  mov      w0, wzr
L0169  mov      x1, xzr
L0170  bl       FP::op_Implicit
L0171  mov      x1, x0
L0172  mov      x0, x26
L0173  mov      x2, xzr
L0174  bl       FP::op_GreaterThan
L0175  tbz      w0, #0, L0192
L0176  cbz      x27, L0346
L0177  ldr      x8, [x27, #0x28]
L0178  cbz      x8, L0346
L0179  ldr      x8, [x8, #0x188]
L0180  cbz      x8, L0346
L0181  ldr      x0, [x19]
L0182  ldr      x28, [x8, #0x50]
L0183  ldr      w9, [x0, #0xe0]
L0184  cbnz     w9, L0186
L0185  bl       ext_00016
L0186  mov      x0, x28
L0187  mov      x1, x26
L0188  mov      x2, xzr
L0189  bl       FP::op_GreaterThan
L0190  tbz      w0, #0, L0193
L0191  b        L0246
L0192  cbz      x27, L0346
L0193  cbz      x22, L0346
L0194  ldr      x8, [sp, #0x10]
L0195  ldr      x2, [x27, #0x28]
L0196  mov      x0, x22
L0197  mov      x3, xzr
L0198  ldrb     w1, [x8, #0x28]
L0199  bl       BattleGlobalAttrData::GetAddRuleProbability
L0200  ldr      x8, [x29, #0x10]
L0201  cbz      x8, L0346
L0202  mov      x28, x0
L0203  ldr      x0, [x8, #0x30]
L0204  cbz      x0, L0346
L0205  mov      x1, xzr
L0206  bl       TSRandom::Next01
L0207  ldr      x8, [x19]
L0208  mov      x20, x0
L0209  ldr      w9, [x8, #0xe0]
L0210  cbnz     w9, L0213
L0211  mov      x0, x8
L0212  bl       ext_00016
L0213  mov      x0, x25
L0214  mov      x1, x28
L0215  mov      x2, xzr
L0216  bl       FP::op_Addition
L0217  mov      x1, x0
L0218  mov      x0, x20
L0219  mov      x2, xzr
L0220  bl       FP::op_GreaterThan
L0221  ldr      x20, [sp, #0x18]
L0222  tbnz     w0, #0, L0246
L0223  adrp     x9, ext_00332
L0224  ldr      w10, [x23, #0x1c]
L0225  ldr      x8, [x23, #0x10]
L0226  ldr      x9, [x9, #0x2a0]
L0227  add      w10, w10, #1
L0228  ldr      x9, [x9]
L0229  str      w10, [x23, #0x1c]
L0230  cbz      x8, L0346
L0231  ldrsw    x10, [x23, #0x18]
L0232  ldr      w11, [x8, #0x18]
L0233  cmp      w10, w11
L0234  b.hs     L0240
L0235  add      w9, w10, #1
L0236  add      x8, x8, x10, lsl #3
L0237  str      w9, [x23, #0x18]
L0238  str      x27, [x8, #0x20]
L0239  b        L0246
L0240  ldr      x8, [x9, #0x20]
L0241  mov      x0, x23
L0242  mov      x1, x27
L0243  ldr      x8, [x8, #0xc0]
L0244  ldr      x2, [x8, #0x70]
L0245  bl       ext_00075
L0246  ldr      x0, [x20, #0x10]
L0247  add      w24, w24, #1
L0248  cbnz     x0, L0123
L0249  b        L0346
L0250  ldr      x8, [x29, #0x60]
L0251  cbz      x8, L0346
L0252  ldr      x0, [x19]
L0253  ldr      x21, [x8, #0x78]
L0254  ldr      w9, [x0, #0xe0]
L0255  cbnz     w9, L0258
L0256  bl       ext_00016
L0257  ldr      x0, [x19]
L0258  ldr      x8, [x0, #0xb8]
L0259  mov      x0, x21
L0260  mov      x2, xzr
L0261  ldr      x1, [x8, #0x30]
L0262  bl       FP::op_Equality
L0263  tbz      w0, #0, L0277
L0264  ldr      x9, [sp, #8]
L0265  ldr      x8, [x9, #0x18]
L0266  cbz      x8, L0346
L0267  ldr      x8, [x8, #0x228]
L0268  cbz      x8, L0346
L0269  ldr      x0, [x8, #0x38]
L0270  cbz      x0, L0346
L0271  ldr      w3, [x9, #0x28]
L0272  ldr      x2, [x9, #0x20]
L0273  ldr      w1, [x29, #0x28]
L0274  mov      x4, xzr
L0275  bl       SkillRepeatMgr::TriggerShootEvent
L0276  b        L0308
L0277  ldr      x0, [x29, #0x78]
L0278  mov      x1, xzr
L0279  bl       FTimer::IsNull
L0280  tbz      w0, #0, L0310
L0281  ldr      x8, [x29, #0x10]
L0282  cbz      x8, L0346
L0283  ldr      x9, [x29, #0x60]
L0284  cbz      x9, L0346
L0285  ldr      x21, [x8, #0x58]
L0286  adrp     x8, ext_00023
L0287  ldr      x22, [x9, #0x78]
L0288  ldr      x8, [x8, #0xb28]
L0289  ldr      x0, [x8]
L0290  bl       ext_00004
L0291  adrp     x8, ext_00332
L0292  ldr      x8, [x8, #0x2b0]
L0293  ldr      x1, [sp, #8]
L0294  mov      x3, xzr
L0295  mov      x23, x0
L0296  ldr      x2, [x8]
L0297  bl       ext_00024
L0298  cbz      x21, L0346
L0299  adrp     x8, ext_00332
L0300  ldr      x8, [x8, #0x2c0]
L0301  mov      x0, x21
L0302  mov      x2, x22
L0303  mov      x3, x23
L0304  ldr      x1, [x8]
L0305  mov      x4, xzr
L0306  bl       FTimerMgr::CreateOnceTimer
L0307  str      x0, [x29, #0x78]
L0308  mov      w0, #1
L0309  b        L0077
L0310  adrp     x8, ext_00018
L0311  ldr      x8, [x8, #0xb50]
L0312  ldr      x19, [x8]
L0313  ldr      x8, [x19, #0x38]
L0314  cbnz     x8, L0318
L0315  mov      x0, x19
L0316  bl       ext_00068
L0317  ldr      x8, [x19, #0x38]
L0318  ldr      x0, [x8, #0x10]
L0319  ldrb     w8, [x0, #0x135]
L0320  tbnz     w8, #0, L0322
L0321  bl       ext_00069
L0322  ldr      w8, [x0, #0xe0]
L0323  cbnz     w8, L0325
L0324  bl       ext_00016
L0325  ldr      x8, [x19, #0x38]
L0326  ldr      x0, [x8, #0x10]
L0327  ldrb     w8, [x0, #0x135]
L0328  tbnz     w8, #0, L0330
L0329  bl       ext_00069
L0330  adrp     x8, ext_00023
L0331  ldr      x8, [x8, #0x498]
L0332  ldr      x9, [x0, #0xb8]
L0333  ldr      x8, [x8]
L0334  ldr      x19, [x9]
L0335  ldr      w10, [x8, #0xe0]
L0336  cbnz     w10, L0339
L0337  mov      x0, x8
L0338  bl       ext_00016
L0339  adrp     x8, ext_00332
L0340  ldr      x8, [x8, #0x2b8]
L0341  mov      x1, x19
L0342  mov      x2, xzr
L0343  ldr      x0, [x8]
L0344  bl       ext_00262
L0345  b        L0076
L0346  bl       ext_00011

; 100156  SkillRepeatRuleEventHandle::OnHitRandomHitEvent(caster, target, skillGid)
L0000  sub      sp, sp, #0x140
L0001  str      x28, [sp, #0xe0]
L0002  stp      x27, x26, [sp, #0xf0]
L0003  stp      x25, x24, [sp, #0x100]
L0004  stp      x23, x22, [sp, #0x110]
L0005  stp      x21, x20, [sp, #0x120]
L0006  stp      x19, x30, [sp, #0x130]
L0007  adrp     x23, ext_00336
L0008  ldrb     w8, [x23, #0x32]
L0009  mov      w19, w3
L0010  mov      x22, x2
L0011  mov      x21, x1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0034
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00332
L0018  ldr      x0, [x0, #0x2a0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00332
L0021  ldr      x0, [x0, #0x2a8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00332
L0024  ldr      x0, [x0, #0x2c8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00332
L0027  ldr      x0, [x0, #0x288]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0x688]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x23, #0x32]
L0034  mov      x0, x21
L0035  mov      x1, xzr
L0036  mov      x2, xzr
L0037  stp      xzr, xzr, [sp, #0xc8]
L0038  str      xzr, [sp, #0xc0]
L0039  bl       ActorEntity::op_Equality
L0040  tbnz     w0, #0, L0246
L0041  cbz      x21, L0272
L0042  mov      x0, x21
L0043  mov      x1, xzr
L0044  bl       ActorEntity::get_IsDied
L0045  tbnz     w0, #0, L0246
L0046  ldr      x8, [x20, #0x60]
L0047  cbz      x8, L0272
L0048  ldr      x27, [x8, #0x70]
L0049  cbz      x27, L0272
L0050  adrp     x26, ext_00001
L0051  ldr      x26, [x26, #0x698]
L0052  ldr      x23, [x27, #0x20]
L0053  ldr      x0, [x26]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0057
L0056  bl       ext_00016
L0057  mov      w0, wzr
L0058  mov      x1, xzr
L0059  bl       FP::op_Implicit
L0060  mov      x1, x0
L0061  mov      x0, x23
L0062  mov      x2, xzr
L0063  bl       FP::op_GreaterThan
L0064  tbz      w0, #0, L0078
L0065  cbz      x22, L0272
L0066  ldr      x8, [x22, #0x188]
L0067  cbz      x8, L0272
L0068  ldr      x0, [x26]
L0069  ldr      x24, [x8, #0x50]
L0070  ldr      w9, [x0, #0xe0]
L0071  cbnz     w9, L0073
L0072  bl       ext_00016
L0073  mov      x0, x24
L0074  mov      x1, x23
L0075  mov      x2, xzr
L0076  bl       FP::op_GreaterThan
L0077  tbnz     w0, #0, L0246
L0078  ldr      x0, [x26]
L0079  ldr      w8, [x0, #0xe0]
L0080  cbnz     w8, L0082
L0081  bl       ext_00016
L0082  ldr      x8, [x21, #0x188]
L0083  cbz      x8, L0272
L0084  ldr      x0, [x8, #0x40]
L0085  cbz      x0, L0092
L0086  ldrb     w1, [x27, #0x28]
L0087  mov      x2, x22
L0088  mov      x3, xzr
L0089  bl       BattleGlobalAttrData::GetAddRuleProbability
L0090  mov      x23, x0
L0091  b        L0095
L0092  ldr      x8, [x26]
L0093  ldr      x8, [x8, #0xb8]
L0094  ldr      x23, [x8, #0x30]
L0095  ldr      x8, [x20, #0x10]
L0096  cbz      x8, L0272
L0097  ldr      x0, [x8, #0x30]
L0098  cbz      x0, L0272
L0099  ldr      x24, [x27, #0x10]
L0100  mov      x1, xzr
L0101  bl       TSRandom::Next01
L0102  ldr      x8, [x26]
L0103  mov      x25, x0
L0104  ldr      w9, [x8, #0xe0]
L0105  cbnz     w9, L0108
L0106  mov      x0, x8
L0107  bl       ext_00016
L0108  mov      x0, x24
L0109  mov      x1, x23
L0110  mov      x2, xzr
L0111  bl       FP::op_Addition
L0112  mov      x1, x0
L0113  mov      x0, x25
L0114  mov      x2, xzr
L0115  bl       FP::op_LessThanOrEqual
L0116  tbz      w0, #0, L0246
L0117  ldr      x23, [x20, #0x80]
L0118  cbz      x23, L0272
L0119  ldrb     w8, [x27, #0x28]
L0120  ldr      x24, [x23, #0x10]
L0121  str      w8, [x23, #0x18]
L0122  cbz      x24, L0272
L0123  ldp      w2, w8, [x24, #0x18]
L0124  add      w8, w8, #1
L0125  cmp      w2, #1
L0126  stp      wzr, w8, [x24, #0x18]
L0127  b.lt     L0132
L0128  ldr      x0, [x24, #0x10]
L0129  mov      w1, wzr
L0130  mov      x3, xzr
L0131  bl       ext_00059
L0132  cbz      x22, L0272
L0133  adrp     x25, ext_00001
L0134  ldr      x25, [x25, #0x688]
L0135  add      x8, sp, #0x80
L0136  mov      x0, x22
L0137  mov      x1, xzr
L0138  bl       ActorEntity::get_Position
L0139  ldr      x8, [sp, #0x90]
L0140  ldr      q0, [sp, #0x80]
L0141  mov      x0, x21
L0142  mov      x1, xzr
L0143  str      x8, [sp, #0xb0]
L0144  add      x8, sp, #0x68
L0145  str      q0, [sp, #0xa0]
L0146  bl       ActorEntity::get_Position
L0147  ldur     q0, [sp, #0x68]
L0148  ldr      x8, [sp, #0x78]
L0149  ldr      x0, [x25]
L0150  str      q0, [sp, #0x80]
L0151  str      x8, [sp, #0x90]
L0152  ldr      w8, [x0, #0xe0]
L0153  cbnz     w8, L0155
L0154  bl       ext_00016
L0155  ldr      x8, [sp, #0xb0]
L0156  ldr      q0, [sp, #0xa0]
L0157  ldr      q1, [sp, #0x80]
L0158  ldr      x9, [sp, #0x90]
L0159  str      x8, [sp, #0x60]
L0160  add      x8, sp, #0x68
L0161  add      x0, sp, #0x50
L0162  add      x1, sp, #0x30
L0163  mov      x2, xzr
L0164  str      q0, [sp, #0x50]
L0165  str      q1, [sp, #0x30]
L0166  str      x9, [sp, #0x40]
L0167  bl       TSVector::op_Subtraction
L0168  ldur     q0, [sp, #0x68]
L0169  ldr      x8, [sp, #0x78]
L0170  ldr      x0, [x26]
L0171  str      q0, [sp, #0xc0]
L0172  str      x8, [sp, #0xd0]
L0173  ldr      w8, [x0, #0xe0]
L0174  cbnz     w8, L0176
L0175  bl       ext_00016
L0176  adrp     x27, ext_00332
L0177  ldr      x27, [x27, #0x2c8]
L0178  mov      w0, wzr
L0179  mov      x1, xzr
L0180  bl       FP::op_Implicit
L0181  str      x0, [sp, #0xc8]
L0182  add      x0, sp, #0xc0
L0183  mov      x1, xzr
L0184  bl       TSVector::get_sqrMagnitude
L0185  ldr      x8, [x26]
L0186  mov      x2, xzr
L0187  ldr      x8, [x8, #0xb8]
L0188  ldr      x1, [x8, #0x70]
L0189  bl       FP::op_LessThanOrEqual
L0190  tbz      w0, #0, L0201
L0191  ldr      x0, [x25]
L0192  ldr      w8, [x0, #0xe0]
L0193  cbnz     w8, L0196
L0194  bl       ext_00016
L0195  ldr      x0, [x25]
L0196  ldr      x8, [x0, #0xb8]
L0197  ldr      x9, [x8, #0xd8]
L0198  ldur     q0, [x8, #0xc8]
L0199  str      x9, [sp, #0xd0]
L0200  str      q0, [sp, #0xc0]
L0201  ldr      x0, [x27]
L0202  bl       ext_00004
L0203  mov      x1, xzr
L0204  mov      x25, x0
L0205  bl       SkillShootTargetData::.ctor
L0206  ldr      x8, [sp, #0xd0]
L0207  ldr      q0, [sp, #0xc0]
L0208  ldr      x0, [x26]
L0209  str      x8, [sp, #0xb0]
L0210  str      q0, [sp, #0xa0]
L0211  ldr      w8, [x0, #0xe0]
L0212  cbnz     w8, L0214
L0213  bl       ext_00016
L0214  cbz      x25, L0272
L0215  ldr      x8, [x26]
L0216  ldr      q0, [sp, #0xa0]
L0217  ldr      x9, [sp, #0xb0]
L0218  adrp     x26, ext_00332
L0219  ldr      x8, [x8, #0xb8]
L0220  add      x4, sp, #0x10
L0221  mov      x0, x25
L0222  mov      x1, x22
L0223  ldr      x5, [x8, #0x18]
L0224  ldr      x26, [x26, #0x2a0]
L0225  mov      w2, wzr
L0226  mov      w3, wzr
L0227  mov      x6, xzr
L0228  str      q0, [sp, #0x10]
L0229  str      x9, [sp, #0x20]
L0230  bl       SkillShootTargetData::Set
L0231  ldr      w10, [x24, #0x1c]
L0232  ldr      x8, [x24, #0x10]
L0233  ldr      x9, [x26]
L0234  add      w10, w10, #1
L0235  str      w10, [x24, #0x1c]
L0236  cbz      x8, L0272
L0237  ldrsw    x10, [x24, #0x18]
L0238  ldr      w11, [x8, #0x18]
L0239  cmp      w10, w11
L0240  b.hs     L0255
L0241  add      w9, w10, #1
L0242  add      x8, x8, x10, lsl #3
L0243  str      w9, [x24, #0x18]
L0244  str      x25, [x8, #0x20]
L0245  b        L0261
L0246  mov      w0, wzr
L0247  ldp      x19, x30, [sp, #0x130]
L0248  ldp      x21, x20, [sp, #0x120]
L0249  ldp      x23, x22, [sp, #0x110]
L0250  ldp      x25, x24, [sp, #0x100]
L0251  ldp      x27, x26, [sp, #0xf0]
L0252  ldr      x28, [sp, #0xe0]
L0253  add      sp, sp, #0x140
L0254  ret
L0255  ldr      x8, [x9, #0x20]
L0256  mov      x0, x24
L0257  mov      x1, x25
L0258  ldr      x8, [x8, #0xc0]
L0259  ldr      x2, [x8, #0x70]
L0260  bl       ext_00075
L0261  ldr      x8, [x21, #0x228]
L0262  cbz      x8, L0272
L0263  ldr      x0, [x8, #0x38]
L0264  cbz      x0, L0272
L0265  ldr      w1, [x20, #0x28]
L0266  mov      x2, x23
L0267  mov      w3, w19
L0268  mov      x4, xzr
L0269  bl       SkillRepeatMgr::TriggerShootEvent
L0270  mov      w0, #1
L0271  b        L0247
L0272  bl       ext_00011

; 100157  SkillRepeatRuleEventHandle::OnHitRandomHitEventAtTargetPosition(caster, target, skillGid)
L0000  sub      sp, sp, #0xa0
L0001  str      x26, [sp, #0x50]
L0002  stp      x25, x24, [sp, #0x60]
L0003  stp      x23, x22, [sp, #0x70]
L0004  stp      x21, x20, [sp, #0x80]
L0005  stp      x19, x30, [sp, #0x90]
L0006  adrp     x23, ext_00336
L0007  ldrb     w8, [x23, #0x33]
L0008  mov      w19, w3
L0009  mov      x20, x2
L0010  mov      x22, x1
L0011  mov      x21, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x288]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x23, #0x33]
L0021  mov      x0, x22
L0022  mov      x1, xzr
L0023  mov      x2, xzr
L0024  bl       ActorEntity::op_Equality
L0025  tbnz     w0, #0, L0138
L0026  mov      x0, x20
L0027  mov      x1, xzr
L0028  mov      x2, xzr
L0029  bl       ActorEntity::op_Equality
L0030  tbnz     w0, #0, L0138
L0031  cbz      x22, L0174
L0032  mov      x0, x22
L0033  mov      x1, xzr
L0034  bl       ActorEntity::get_IsDied
L0035  tbnz     w0, #0, L0138
L0036  ldr      x8, [x21, #0x60]
L0037  cbz      x8, L0174
L0038  ldr      x26, [x8, #0x70]
L0039  cbz      x26, L0174
L0040  ldr      w8, [x26, #0x18]
L0041  adrp     x25, ext_00001
L0042  ldr      x23, [x26, #0x20]
L0043  ldr      x25, [x25, #0x698]
L0044  cmp      w8, #2
L0045  b.eq     L0074
L0046  cmp      w8, #1
L0047  b.ne     L0099
L0048  ldr      x0, [x25]
L0049  ldr      w8, [x0, #0xe0]
L0050  cbnz     w8, L0052
L0051  bl       ext_00016
L0052  mov      w0, #1
L0053  mov      x1, xzr
L0054  bl       FP::op_Implicit
L0055  mov      x1, x0
L0056  mov      x0, x23
L0057  mov      x2, xzr
L0058  bl       FP::op_LessThan
L0059  tbz      w0, #0, L0099
L0060  cbz      x20, L0174
L0061  ldr      x8, [x20, #0x188]
L0062  cbz      x8, L0174
L0063  ldr      x0, [x25]
L0064  ldr      x24, [x8, #0x50]
L0065  ldr      w9, [x0, #0xe0]
L0066  cbnz     w9, L0068
L0067  bl       ext_00016
L0068  mov      x0, x24
L0069  mov      x1, x23
L0070  mov      x2, xzr
L0071  bl       FP::op_LessThan
L0072  tbz      w0, #0, L0099
L0073  b        L0138
L0074  ldr      x0, [x25]
L0075  ldr      w8, [x0, #0xe0]
L0076  cbnz     w8, L0078
L0077  bl       ext_00016
L0078  mov      w0, wzr
L0079  mov      x1, xzr
L0080  bl       FP::op_Implicit
L0081  mov      x1, x0
L0082  mov      x0, x23
L0083  mov      x2, xzr
L0084  bl       FP::op_GreaterThan
L0085  tbz      w0, #0, L0099
L0086  cbz      x20, L0174
L0087  ldr      x8, [x20, #0x188]
L0088  cbz      x8, L0174
L0089  ldr      x0, [x25]
L0090  ldr      x24, [x8, #0x50]
L0091  ldr      w9, [x0, #0xe0]
L0092  cbnz     w9, L0094
L0093  bl       ext_00016
L0094  mov      x0, x24
L0095  mov      x1, x23
L0096  mov      x2, xzr
L0097  bl       FP::op_GreaterThan
L0098  tbnz     w0, #0, L0138
L0099  ldr      x0, [x25]
L0100  ldr      w8, [x0, #0xe0]
L0101  cbnz     w8, L0103
L0102  bl       ext_00016
L0103  ldr      x8, [x22, #0x188]
L0104  cbz      x8, L0174
L0105  ldr      x0, [x8, #0x40]
L0106  cbz      x0, L0113
L0107  ldrb     w1, [x26, #0x28]
L0108  mov      x2, x20
L0109  mov      x3, xzr
L0110  bl       BattleGlobalAttrData::GetAddRuleProbability
L0111  mov      x23, x0
L0112  b        L0116
L0113  ldr      x8, [x25]
L0114  ldr      x8, [x8, #0xb8]
L0115  ldr      x23, [x8, #0x30]
L0116  ldr      x8, [x21, #0x10]
L0117  cbz      x8, L0174
L0118  ldr      x0, [x8, #0x30]
L0119  cbz      x0, L0174
L0120  ldr      x24, [x26, #0x10]
L0121  mov      x1, xzr
L0122  bl       TSRandom::Next01
L0123  ldr      x8, [x25]
L0124  mov      x25, x0
L0125  ldr      w9, [x8, #0xe0]
L0126  cbnz     w9, L0129
L0127  mov      x0, x8
L0128  bl       ext_00016
L0129  mov      x0, x24
L0130  mov      x1, x23
L0131  mov      x2, xzr
L0132  bl       FP::op_Addition
L0133  mov      x1, x0
L0134  mov      x0, x25
L0135  mov      x2, xzr
L0136  bl       FP::op_GreaterThan
L0137  tbz      w0, #0, L0146
L0138  mov      w0, wzr
L0139  ldp      x19, x30, [sp, #0x90]
L0140  ldp      x21, x20, [sp, #0x80]
L0141  ldp      x23, x22, [sp, #0x70]
L0142  ldp      x25, x24, [sp, #0x60]
L0143  ldr      x26, [sp, #0x50]
L0144  add      sp, sp, #0xa0
L0145  ret
L0146  ldr      x8, [x22, #0x228]
L0147  cbz      x8, L0174
L0148  cbz      x20, L0174
L0149  ldr      x22, [x8, #0x38]
L0150  ldr      w21, [x21, #0x28]
L0151  ldrb     w23, [x26, #0x28]
L0152  add      x8, sp, #0x18
L0153  mov      x0, x20
L0154  mov      x1, xzr
L0155  bl       ActorEntity::get_Position
L0156  ldur     q0, [sp, #0x18]
L0157  ldr      x8, [sp, #0x28]
L0158  str      q0, [sp, #0x30]
L0159  str      x8, [sp, #0x40]
L0160  cbz      x22, L0174
L0161  ldr      q0, [sp, #0x30]
L0162  ldr      x8, [sp, #0x40]
L0163  mov      x3, sp
L0164  mov      x0, x22
L0165  mov      w1, w21
L0166  mov      w2, w23
L0167  mov      w4, w19
L0168  mov      x5, xzr
L0169  str      q0, [sp]
L0170  str      x8, [sp, #0x10]
L0171  bl       SkillRepeatMgr::TriggerHitSceneEvent
L0172  mov      w0, #1
L0173  b        L0139
L0174  bl       ext_00011
