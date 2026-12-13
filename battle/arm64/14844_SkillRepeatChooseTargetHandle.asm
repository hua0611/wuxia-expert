; 100105  SkillRepeatChooseTargetHandle::.ctor(elemData)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00336
L0005  adrp     x24, ext_00001
L0006  adrp     x21, ext_00001
L0007  adrp     x22, ext_00332
L0008  ldrb     w8, [x23, #0xe]
L0009  ldr      x24, [x24, #0xea8]
L0010  ldr      x21, [x21, #0xea0]
L0011  ldr      x22, [x22, #0x200]
L0012  mov      x19, x1
L0013  mov      x20, x0
L0014  tbnz     w8, #0, L0026
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xea0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xea8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00332
L0022  ldr      x0, [x0, #0x200]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xe]
L0026  ldr      x0, [x24]
L0027  bl       ext_00004
L0028  ldr      x1, [x21]
L0029  mov      x21, x0
L0030  bl       ext_00055
L0031  str      x21, [x20, #0x70]
L0032  ldr      x2, [x22]
L0033  mov      x0, x20
L0034  mov      x1, x19
L0035  ldp      x19, x30, [sp, #0x30]
L0036  ldp      x21, x20, [sp, #0x20]
L0037  ldp      x23, x22, [sp, #0x10]
L0038  ldr      x24, [sp], #0x40
L0039  b        ext_00335

; 100106  SkillRepeatChooseTargetHandle::CheckElementConfig(errField)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xf]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x208]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x1a8]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xf]
L0017  ldr      x8, [x19, #0x60]
L0018  cbz      x8, L0055
L0019  ldr      x9, [x8, #0x48]
L0020  cbz      x9, L0055
L0021  ldr      w10, [x9, #0x10]
L0022  cmp      w10, #4
L0023  b.eq     L0026
L0024  cmp      w10, #1
L0025  b.ne     L0051
L0026  ldr      w9, [x9, #0x14]
L0027  ldrb     w10, [x8, #0x78]
L0028  cmp      w9, w10
L0029  b.ne     L0051
L0030  ldr      x8, [x8, #0x30]
L0031  cbz      x8, L0055
L0032  adrp     x21, ext_00001
L0033  ldr      x21, [x21, #0x698]
L0034  adrp     x20, ext_00332
L0035  ldr      x19, [x8, #0x10]
L0036  ldr      x0, [x21]
L0037  ldr      w9, [x0, #0xe0]
L0038  ldr      x20, [x20, #0x1a8]
L0039  cbnz     w9, L0042
L0040  bl       ext_00016
L0041  ldr      x0, [x21]
L0042  ldr      x8, [x0, #0xb8]
L0043  mov      x0, x19
L0044  mov      x2, xzr
L0045  ldr      x1, [x8, #0x30]
L0046  bl       FP::op_GreaterThan
L0047  ldr      x8, [x20]
L0048  tst      w0, #1
L0049  csel     x0, xzr, x8, ne
L0050  b        L0052
L0051  mov      x0, xzr
L0052  ldp      x19, x30, [sp, #0x10]
L0053  ldp      x21, x20, [sp], #0x20
L0054  ret
L0055  bl       ext_00011

; 100107  SkillRepeatChooseTargetHandle::OnHitScene(caster, triggerData, skillGid)
L0000  mov      x2, x1
L0001  b        SkillRepeatChooseTargetHandle::TriggerChooseTarget

; 100108  SkillRepeatChooseTargetHandle::OnShootTarget(caster, shootData, skillGid)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00336
L0004  ldrb     w8, [x23, #0x10]
L0005  mov      w19, w3
L0006  mov      x22, x2
L0007  mov      x20, x1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x178]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x180]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x23, #0x10]
L0018  cbz      x22, L0037
L0019  ldr      x0, [x22, #0x10]
L0020  cbz      x0, L0037
L0021  ldr      w8, [x0, #0x18]
L0022  cbz      w8, L0037
L0023  adrp     x8, ext_00332
L0024  ldr      x8, [x8, #0x180]
L0025  mov      w1, wzr
L0026  ldr      x2, [x8]
L0027  bl       ext_00039
L0028  cbz      x0, L0041
L0029  ldr      x2, [x0, #0x28]
L0030  mov      x0, x21
L0031  mov      x1, x20
L0032  mov      w3, w19
L0033  ldp      x19, x30, [sp, #0x20]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  ldp      x23, x22, [sp], #0x30
L0036  b        SkillRepeatChooseTargetHandle::TriggerChooseTarget
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  ldp      x23, x22, [sp], #0x30
L0040  ret
L0041  bl       ext_00011

; 100109  SkillRepeatChooseTargetHandle::OnTranslateFinish(caster, transId, skillGid)
L0000  mov      x2, x1
L0001  b        SkillRepeatChooseTargetHandle::TriggerChooseTarget

; 100110  SkillRepeatChooseTargetHandle::OnSelfTrigger(caster, skillGid)
L0000  mov      w3, w2
L0001  mov      x2, x1
L0002  b        SkillRepeatChooseTargetHandle::TriggerChooseTarget

; 100111  SkillRepeatChooseTargetHandle::TriggerHitGroundEvent(caster, playData, hitSceneData)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00336
L0004  ldrb     w8, [x23, #0x11]
L0005  mov      x19, x3
L0006  mov      x20, x2
L0007  mov      x21, x1
L0008  mov      x22, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x60]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0x11]
L0015  ldr      x0, [x22, #0x80]
L0016  cbnz     x0, L0031
L0017  adrp     x8, ext_00332
L0018  ldr      x8, [x8, #0x60]
L0019  ldr      x0, [x8]
L0020  bl       ext_00004
L0021  mov      x23, x0
L0022  bl       SkillRuleEventHandleComm::.ctor
L0023  str      x23, [x22, #0x80]
L0024  cbz      x23, L0038
L0025  ldr      w2, [x22, #0x28]
L0026  ldr      x1, [x22, #0x10]
L0027  mov      x0, x23
L0028  bl       SkillRuleEventHandleComm::Init
L0029  ldr      x0, [x22, #0x80]
L0030  cbz      x0, L0038
L0031  mov      x1, x21
L0032  mov      x2, x20
L0033  mov      x3, x19
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldp      x23, x22, [sp], #0x30
L0037  b        SkillRuleEventHandleComm::TriggerHitGroundEvent
L0038  bl       ext_00011

; 100112  SkillRepeatChooseTargetHandle::TriggerChooseTarget(caster, target, skillGid)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00336
L0005  adrp     x24, ext_00332
L0006  ldrb     w8, [x20, #0x12]
L0007  ldr      x24, [x24, #0x210]
L0008  mov      w23, w3
L0009  mov      x21, x2
L0010  mov      x22, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0039
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0xb28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xec8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xcb0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00332
L0026  ldr      x0, [x0, #0x208]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00332
L0029  ldr      x0, [x0, #0x218]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00332
L0032  ldr      x0, [x0, #0x210]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00241
L0035  ldr      x0, [x0, #0xf48]
L0036  bl       ext_00002
L0037  mov      w8, #1
L0038  strb     w8, [x20, #0x12]
L0039  ldr      x0, [x24]
L0040  bl       ext_00004
L0041  mov      x1, xzr
L0042  mov      x20, x0
L0043  bl       ext_00015
L0044  cbz      x20, L0164
L0045  str      x19, [x20, #0x10]
L0046  str      w23, [x20, #0x18]
L0047  ldr      x8, [x19, #0x70]
L0048  str      wzr, [x19, #0x88]
L0049  cbz      x8, L0164
L0050  ldp      w2, w9, [x8, #0x18]
L0051  add      w9, w9, #1
L0052  cmp      w2, #1
L0053  stp      wzr, w9, [x8, #0x18]
L0054  b.lt     L0059
L0055  ldr      x0, [x8, #0x10]
L0056  mov      w1, wzr
L0057  mov      x3, xzr
L0058  bl       ext_00059
L0059  mov      x0, x22
L0060  mov      x1, xzr
L0061  mov      x2, xzr
L0062  str      x22, [x19, #0x90]
L0063  bl       ActorEntity::op_Equality
L0064  tbnz     w0, #0, L0080
L0065  cbz      x22, L0164
L0066  mov      x0, x22
L0067  mov      x1, xzr
L0068  bl       ActorEntity::get_IsDied
L0069  tbnz     w0, #0, L0080
L0070  mov      x0, x21
L0071  mov      x1, xzr
L0072  mov      x2, xzr
L0073  bl       ActorEntity::op_Equality
L0074  tbnz     w0, #0, L0080
L0075  cbz      x21, L0164
L0076  mov      x0, x21
L0077  mov      x1, xzr
L0078  bl       ActorEntity::get_IsDied
L0079  tbz      w0, #0, L0085
L0080  ldp      x19, x30, [sp, #0x30]
L0081  ldp      x21, x20, [sp, #0x20]
L0082  ldp      x23, x22, [sp, #0x10]
L0083  ldr      x24, [sp], #0x40
L0084  ret
L0085  mov      x0, x19
L0086  mov      x1, x22
L0087  mov      x2, x21
L0088  bl       SkillRepeatChooseTargetHandle::ChooseTarget
L0089  ldr      x8, [x19, #0x60]
L0090  cbz      x8, L0164
L0091  ldrb     w10, [x8, #0x6c]
L0092  ldr      x9, [x19, #0x70]
L0093  cbz      w10, L0100
L0094  cbz      x9, L0164
L0095  ldr      w10, [x8, #0x68]
L0096  ldr      w11, [x9, #0x18]
L0097  sub      w10, w10, w11
L0098  str      w10, [x19, #0x78]
L0099  b        L0101
L0100  cbz      x9, L0164
L0101  ldr      w9, [x9, #0x18]
L0102  cbnz     w9, L0106
L0103  ldr      w9, [x19, #0x78]
L0104  cmp      w9, #1
L0105  b.lt     L0080
L0106  adrp     x9, ext_00001
L0107  ldr      x9, [x9, #0x698]
L0108  ldr      x21, [x8, #0x80]
L0109  ldr      x0, [x9]
L0110  ldr      w9, [x0, #0xe0]
L0111  cbnz     w9, L0113
L0112  bl       ext_00016
L0113  mov      w0, wzr
L0114  mov      x1, xzr
L0115  bl       FP::op_Implicit
L0116  mov      x1, x0
L0117  mov      x0, x21
L0118  mov      x2, xzr
L0119  bl       FP::op_GreaterThan
L0120  tbz      w0, #0, L0157
L0121  mov      x21, x19
L0122  ldr      x8, [x21, #0x68]!
L0123  cbz      x8, L0126
L0124  mov      x0, x19
L0125  bl       SkillRepeatChooseTargetHandle::DestroyTimer
L0126  ldr      x8, [x19, #0x10]
L0127  cbz      x8, L0164
L0128  ldr      x9, [x19, #0x60]
L0129  cbz      x9, L0164
L0130  adrp     x10, ext_00023
L0131  ldr      x10, [x10, #0xb28]
L0132  adrp     x23, ext_00332
L0133  ldr      x22, [x8, #0x58]
L0134  ldr      x19, [x9, #0x80]
L0135  ldr      x0, [x10]
L0136  ldr      x23, [x23, #0x218]
L0137  bl       ext_00004
L0138  ldr      x2, [x23]
L0139  mov      x1, x20
L0140  mov      x3, xzr
L0141  mov      x23, x0
L0142  bl       ext_00024
L0143  cbz      x22, L0164
L0144  adrp     x8, ext_00241
L0145  ldr      x8, [x8, #0xf48]
L0146  mov      x0, x22
L0147  mov      x1, x21
L0148  mov      x3, x19
L0149  ldr      x2, [x8]
L0150  mov      x4, x23
L0151  ldp      x19, x30, [sp, #0x30]
L0152  ldp      x21, x20, [sp, #0x20]
L0153  ldp      x23, x22, [sp, #0x10]
L0154  mov      x5, xzr
L0155  ldr      x24, [sp], #0x40
L0156  b        FTimerMgr::CreateLoopTimer
L0157  ldr      w1, [x20, #0x18]
L0158  mov      x0, x19
L0159  ldp      x19, x30, [sp, #0x30]
L0160  ldp      x21, x20, [sp, #0x20]
L0161  ldp      x23, x22, [sp, #0x10]
L0162  ldr      x24, [sp], #0x40
L0163  b        SkillRepeatChooseTargetHandle::TriggerAllActor
L0164  bl       ext_00011

; 100113  SkillRepeatChooseTargetHandle::UpdateTriggerTimer(skillGid)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  ldrb     w8, [x21, #0x13]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xcb0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xcb8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x208]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x13]
L0019  mov      x22, x19
L0020  ldr      w1, [x22, #0x88]!
L0021  ldur     x0, [x22, #-0x18]
L0022  cbz      x0, L0083
L0023  ldr      w8, [x0, #0x18]
L0024  cmp      w1, w8
L0025  b.ge     L0045
L0026  adrp     x8, ext_00001
L0027  ldr      x8, [x8, #0xcb8]
L0028  ldr      x2, [x8]
L0029  bl       ext_00039
L0030  cbz      x0, L0083
L0031  mov      x1, xzr
L0032  mov      x21, x0
L0033  bl       ActorEntity::get_IsDied
L0034  tbz      w0, #0, L0055
L0035  ldr      x8, [x19, #0x60]
L0036  cbz      x8, L0083
L0037  ldrb     w9, [x8, #0x6c]
L0038  cbz      w9, L0055
L0039  ldr      x1, [x19, #0x90]
L0040  ldr      x3, [x8, #0x70]
L0041  mov      x0, x19
L0042  mov      x2, xzr
L0043  bl       SkillRepeatChooseTargetHandle::TriggerHitGroundEvent
L0044  b        L0060
L0045  ldr      x8, [x19, #0x60]
L0046  cbz      x8, L0083
L0047  ldr      x1, [x19, #0x90]
L0048  ldr      x3, [x8, #0x70]
L0049  mov      x0, x19
L0050  mov      x2, xzr
L0051  bl       SkillRepeatChooseTargetHandle::TriggerHitGroundEvent
L0052  add      x9, x19, #0x78
L0053  mov      w8, #-1
L0054  b        L0062
L0055  ldr      x1, [x19, #0x90]
L0056  mov      x0, x19
L0057  mov      x2, x21
L0058  mov      w3, w20
L0059  bl       SkillRepeatChooseTargetHandle::TriggerShootEvent
L0060  mov      w8, #1
L0061  mov      x9, x22
L0062  ldr      w10, [x9]
L0063  add      w8, w10, w8
L0064  str      w8, [x9]
L0065  ldr      x8, [x19, #0x70]
L0066  cbz      x8, L0083
L0067  ldr      w9, [x22]
L0068  ldr      w8, [x8, #0x18]
L0069  cmp      w9, w8
L0070  b.lt     L0074
L0071  ldr      w8, [x19, #0x78]
L0072  cmp      w8, #0
L0073  b.le     L0078
L0074  ldp      x19, x30, [sp, #0x20]
L0075  ldp      x21, x20, [sp, #0x10]
L0076  ldr      x22, [sp], #0x30
L0077  ret
L0078  mov      x0, x19
L0079  ldp      x19, x30, [sp, #0x20]
L0080  ldp      x21, x20, [sp, #0x10]
L0081  ldr      x22, [sp], #0x30
L0082  b        SkillRepeatChooseTargetHandle::DestroyTimer
L0083  bl       ext_00011

; 100114  SkillRepeatChooseTargetHandle::TriggerAllActor(skillGid)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  ldrb     w8, [x21, #0x14]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xcb0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xcb8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x208]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x14]
L0019  ldr      x0, [x19, #0x70]
L0020  cbz      x0, L0059
L0021  adrp     x22, ext_00001
L0022  ldr      x22, [x22, #0xcb8]
L0023  mov      w21, wzr
L0024  ldr      w8, [x0, #0x18]
L0025  cmp      w21, w8
L0026  b.ge     L0039
L0027  ldr      x2, [x22]
L0028  mov      w1, w21
L0029  bl       ext_00039
L0030  ldr      x1, [x19, #0x90]
L0031  mov      x2, x0
L0032  mov      x0, x19
L0033  mov      w3, w20
L0034  bl       SkillRepeatChooseTargetHandle::TriggerShootEvent
L0035  ldr      x0, [x19, #0x70]
L0036  add      w21, w21, #1
L0037  cbnz     x0, L0024
L0038  b        L0059
L0039  ldr      w8, [x19, #0x78]
L0040  cmp      w8, #1
L0041  b.lt     L0054
L0042  mov      w20, wzr
L0043  ldr      x8, [x19, #0x60]
L0044  cbz      x8, L0059
L0045  ldr      x1, [x19, #0x90]
L0046  ldr      x3, [x8, #0x70]
L0047  mov      x0, x19
L0048  mov      x2, xzr
L0049  bl       SkillRepeatChooseTargetHandle::TriggerHitGroundEvent
L0050  ldr      w8, [x19, #0x78]
L0051  add      w20, w20, #1
L0052  cmp      w20, w8
L0053  b.lt     L0043
L0054  str      wzr, [x19, #0x78]
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  ldr      x22, [sp], #0x30
L0058  ret
L0059  bl       ext_00011

; 100115  SkillRepeatChooseTargetHandle::OnDestroy()
L0000  b        SkillRepeatChooseTargetHandle::DestroyTimer

; 100116  SkillRepeatChooseTargetHandle::DestroyTimer()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0010
L0003  ldr      x8, [x8, #0x58]
L0004  cbz      x8, L0010
L0005  add      x1, x0, #0x68
L0006  mov      x0, x8
L0007  mov      x2, xzr
L0008  ldr      x30, [sp], #0x10
L0009  b        FTimerMgr::DestroyTimer
L0010  bl       ext_00011

; 100117  SkillRepeatChooseTargetHandle::ChooseTarget(caster, target)
L0000  sub      sp, sp, #0xe0
L0001  stp      x25, x24, [sp, #0xa0]
L0002  stp      x23, x22, [sp, #0xb0]
L0003  stp      x21, x20, [sp, #0xc0]
L0004  stp      x19, x30, [sp, #0xd0]
L0005  adrp     x22, ext_00336
L0006  ldrb     w8, [x22, #0x15]
L0007  mov      x21, x2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0037
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xf00]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xec0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xea0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xcb0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xcb8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xea8]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00332
L0033  ldr      x0, [x0, #0x208]
L0034  bl       ext_00002
L0035  mov      w8, #1
L0036  strb     w8, [x22, #0x15]
L0037  ldr      x9, [x19, #0x10]
L0038  cbz      x9, L0263
L0039  cbz      x20, L0263
L0040  ldr      x8, [x19, #0x60]
L0041  cbz      x8, L0263
L0042  ldr      x0, [x9, #0x68]
L0043  cbz      x0, L0263
L0044  ldr      w1, [x20, #0x58]
L0045  ldr      w2, [x8, #0x58]
L0046  adrp     x20, ext_00001
L0047  adrp     x23, ext_00001
L0048  ldr      x20, [x20, #0xea8]
L0049  ldr      x23, [x23, #0xea0]
L0050  mov      x3, xzr
L0051  mov      x4, xzr
L0052  bl       SkillShootUtil::GetShootPointTargetList
L0053  ldr      x8, [x20]
L0054  mov      x22, x0
L0055  mov      x0, x8
L0056  bl       ext_00004
L0057  ldr      x1, [x23]
L0058  mov      x20, x0
L0059  bl       ext_00055
L0060  ldr      x8, [x19, #0x10]
L0061  cbz      x8, L0263
L0062  cbz      x21, L0263
L0063  ldr      x23, [x8, #0x68]
L0064  add      x8, sp, #0x60
L0065  mov      x0, x21
L0066  mov      x1, xzr
L0067  bl       ActorEntity::get_Position
L0068  ldr      x8, [sp, #0x70]
L0069  ldr      q0, [sp, #0x60]
L0070  mov      x0, x21
L0071  mov      x1, xzr
L0072  str      x8, [sp, #0x90]
L0073  add      x8, sp, #0x48
L0074  str      q0, [sp, #0x80]
L0075  bl       ActorEntity::get_Forward
L0076  ldur     q0, [sp, #0x48]
L0077  ldr      x8, [sp, #0x58]
L0078  str      q0, [sp, #0x60]
L0079  str      x8, [sp, #0x70]
L0080  ldr      x8, [x19, #0x60]
L0081  cbz      x8, L0263
L0082  adrp     x9, ext_00001
L0083  ldr      x9, [x9, #0x698]
L0084  ldr      x21, [x8, #0x60]
L0085  ldr      x0, [x9]
L0086  ldr      w9, [x0, #0xe0]
L0087  cbnz     w9, L0089
L0088  bl       ext_00016
L0089  mov      w0, wzr
L0090  mov      x1, xzr
L0091  bl       FP::op_Implicit
L0092  mov      x24, x0
L0093  mov      w0, #1
L0094  mov      x1, xzr
L0095  bl       FP::op_Implicit
L0096  cbz      x23, L0263
L0097  ldr      q0, [sp, #0x80]
L0098  ldr      x8, [sp, #0x90]
L0099  ldr      q1, [sp, #0x60]
L0100  ldr      x9, [sp, #0x70]
L0101  mov      x7, x0
L0102  add      x1, sp, #0x30
L0103  add      x2, sp, #0x10
L0104  mov      x0, x23
L0105  mov      x3, x21
L0106  mov      x4, x22
L0107  mov      x5, x20
L0108  mov      x6, x24
L0109  str      q0, [sp, #0x30]
L0110  str      x8, [sp, #0x40]
L0111  str      q1, [sp, #0x10]
L0112  str      x9, [sp, #0x20]
L0113  str      xzr, [sp]
L0114  bl       SkillShootUtil::CheckShootPointTarget
L0115  ldr      x8, [x19, #0x60]
L0116  cbz      x8, L0263
L0117  ldr      w10, [x8, #0x68]
L0118  cbz      w10, L0257
L0119  cbz      x20, L0263
L0120  ldr      w9, [x20, #0x18]
L0121  cbz      w9, L0257
L0122  adrp     x22, ext_00001
L0123  adrp     x23, ext_00001
L0124  ldr      x22, [x22, #0xcb8]
L0125  ldr      x23, [x23, #0xf00]
L0126  cmp      w10, w9
L0127  b.ge     L0180
L0128  cmp      w10, #1
L0129  b.lt     L0257
L0130  adrp     x25, ext_00001
L0131  ldr      x25, [x25, #0xec0]
L0132  mov      w24, wzr
L0133  ldr      x8, [x19, #0x10]
L0134  cbz      x8, L0263
L0135  ldr      x0, [x8, #0x30]
L0136  cbz      x0, L0263
L0137  ldr      w2, [x20, #0x18]
L0138  mov      w1, wzr
L0139  mov      x3, xzr
L0140  bl       TSRandom::Next
L0141  ldr      x2, [x22]
L0142  mov      w21, w0
L0143  mov      x0, x20
L0144  mov      w1, w21
L0145  bl       ext_00039
L0146  ldr      x8, [x19, #0x70]
L0147  cbz      x8, L0263
L0148  ldr      w11, [x8, #0x1c]
L0149  ldr      x9, [x8, #0x10]
L0150  ldr      x10, [x23]
L0151  add      w11, w11, #1
L0152  str      w11, [x8, #0x1c]
L0153  cbz      x9, L0263
L0154  ldrsw    x11, [x8, #0x18]
L0155  ldr      w12, [x9, #0x18]
L0156  mov      x1, x0
L0157  cmp      w11, w12
L0158  b.hs     L0164
L0159  add      w10, w11, #1
L0160  add      x9, x9, x11, lsl #3
L0161  str      w10, [x8, #0x18]
L0162  str      x1, [x9, #0x20]
L0163  b        L0169
L0164  ldr      x9, [x10, #0x20]
L0165  mov      x0, x8
L0166  ldr      x9, [x9, #0xc0]
L0167  ldr      x2, [x9, #0x70]
L0168  bl       ext_00075
L0169  ldr      x2, [x25]
L0170  mov      x0, x20
L0171  mov      w1, w21
L0172  bl       ext_00086
L0173  ldr      x8, [x19, #0x60]
L0174  cbz      x8, L0263
L0175  ldr      w8, [x8, #0x68]
L0176  add      w24, w24, #1
L0177  cmp      w24, w8
L0178  b.lt     L0133
L0179  b        L0257
L0180  cmp      w9, #1
L0181  b.lt     L0216
L0182  mov      w21, wzr
L0183  ldr      x2, [x22]
L0184  mov      x0, x20
L0185  mov      w1, w21
L0186  bl       ext_00039
L0187  ldr      x8, [x19, #0x70]
L0188  cbz      x8, L0263
L0189  ldr      w11, [x8, #0x1c]
L0190  ldr      x9, [x8, #0x10]
L0191  ldr      x10, [x23]
L0192  add      w11, w11, #1
L0193  str      w11, [x8, #0x1c]
L0194  cbz      x9, L0263
L0195  ldrsw    x11, [x8, #0x18]
L0196  ldr      w12, [x9, #0x18]
L0197  mov      x1, x0
L0198  cmp      w11, w12
L0199  b.hs     L0205
L0200  add      w10, w11, #1
L0201  add      x9, x9, x11, lsl #3
L0202  str      w10, [x8, #0x18]
L0203  str      x1, [x9, #0x20]
L0204  b        L0210
L0205  ldr      x9, [x10, #0x20]
L0206  mov      x0, x8
L0207  ldr      x9, [x9, #0xc0]
L0208  ldr      x2, [x9, #0x70]
L0209  bl       ext_00075
L0210  ldr      w9, [x20, #0x18]
L0211  add      w21, w21, #1
L0212  cmp      w21, w9
L0213  b.lt     L0183
L0214  ldr      x8, [x19, #0x60]
L0215  cbz      x8, L0263
L0216  ldr      w8, [x8, #0x68]
L0217  sub      w21, w8, w9
L0218  cmp      w21, #1
L0219  b.lt     L0257
L0220  ldr      x8, [x19, #0x10]
L0221  cbz      x8, L0263
L0222  ldr      x0, [x8, #0x30]
L0223  cbz      x0, L0263
L0224  ldr      w2, [x20, #0x18]
L0225  mov      w1, wzr
L0226  mov      x3, xzr
L0227  bl       TSRandom::Next
L0228  ldr      x2, [x22]
L0229  mov      w1, w0
L0230  mov      x0, x20
L0231  bl       ext_00039
L0232  ldr      x8, [x19, #0x70]
L0233  cbz      x8, L0263
L0234  ldr      w11, [x8, #0x1c]
L0235  ldr      x9, [x8, #0x10]
L0236  ldr      x10, [x23]
L0237  add      w11, w11, #1
L0238  str      w11, [x8, #0x1c]
L0239  cbz      x9, L0263
L0240  ldrsw    x11, [x8, #0x18]
L0241  ldr      w12, [x9, #0x18]
L0242  mov      x1, x0
L0243  cmp      w11, w12
L0244  b.hs     L0250
L0245  add      w10, w11, #1
L0246  add      x9, x9, x11, lsl #3
L0247  str      w10, [x8, #0x18]
L0248  str      x1, [x9, #0x20]
L0249  b        L0255
L0250  ldr      x9, [x10, #0x20]
L0251  mov      x0, x8
L0252  ldr      x9, [x9, #0xc0]
L0253  ldr      x2, [x9, #0x70]
L0254  bl       ext_00075
L0255  subs     w21, w21, #1
L0256  b.ne     L0220
L0257  ldp      x19, x30, [sp, #0xd0]
L0258  ldp      x21, x20, [sp, #0xc0]
L0259  ldp      x23, x22, [sp, #0xb0]
L0260  ldp      x25, x24, [sp, #0xa0]
L0261  add      sp, sp, #0xe0
L0262  ret
L0263  bl       ext_00011

; 100118  SkillRepeatChooseTargetHandle::TriggerShootEvent(actor, target, skillGid)
L0000  sub      sp, sp, #0x120
L0001  stp      x28, x26, [sp, #0xd0]
L0002  stp      x25, x24, [sp, #0xe0]
L0003  stp      x23, x22, [sp, #0xf0]
L0004  stp      x21, x20, [sp, #0x100]
L0005  stp      x19, x30, [sp, #0x110]
L0006  adrp     x23, ext_00336
L0007  adrp     x25, ext_00241
L0008  ldrb     w8, [x23, #0x16]
L0009  ldr      x25, [x25, #0x50]
L0010  mov      w19, w3
L0011  mov      x22, x2
L0012  mov      x21, x1
L0013  mov      x20, x0
L0014  tbnz     w8, #0, L0032
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x40]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x48]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0x50]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00332
L0025  ldr      x0, [x0, #0x208]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0x688]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x23, #0x16]
L0032  ldr      x0, [x25]
L0033  bl       ext_00030
L0034  cbz      x0, L0120
L0035  adrp     x8, ext_00241
L0036  ldr      x8, [x8, #0x40]
L0037  ldr      x1, [x8]
L0038  bl       ext_00058
L0039  ldr      x8, [x20, #0x60]
L0040  cbz      x8, L0120
L0041  cbz      x22, L0120
L0042  ldrb     w24, [x8, #0x78]
L0043  mov      x23, x0
L0044  add      x8, sp, #0x90
L0045  mov      x0, x22
L0046  mov      x1, xzr
L0047  bl       ActorEntity::get_Position
L0048  ldr      q0, [sp, #0x90]
L0049  ldr      x8, [sp, #0xa0]
L0050  str      q0, [sp, #0xb0]
L0051  str      x8, [sp, #0xc0]
L0052  cbz      x21, L0120
L0053  adrp     x26, ext_00001
L0054  ldr      x26, [x26, #0x688]
L0055  add      x8, sp, #0x70
L0056  mov      x0, x21
L0057  mov      x1, xzr
L0058  bl       ActorEntity::get_Position
L0059  ldr      q0, [sp, #0x70]
L0060  ldr      x8, [sp, #0x80]
L0061  ldr      x0, [x26]
L0062  str      q0, [sp, #0x90]
L0063  str      x8, [sp, #0xa0]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0067
L0066  bl       ext_00016
L0067  ldr      x8, [sp, #0xc0]
L0068  ldr      q0, [sp, #0xb0]
L0069  ldr      q1, [sp, #0x90]
L0070  ldr      x9, [sp, #0xa0]
L0071  str      x8, [sp, #0x50]
L0072  add      x8, sp, #0x58
L0073  add      x0, sp, #0x40
L0074  add      x1, sp, #0x20
L0075  mov      x2, xzr
L0076  str      q0, [sp, #0x40]
L0077  str      q1, [sp, #0x20]
L0078  str      x9, [sp, #0x30]
L0079  bl       TSVector::op_Subtraction
L0080  ldur     q0, [sp, #0x58]
L0081  ldr      x8, [sp, #0x68]
L0082  str      q0, [sp, #0x70]
L0083  str      x8, [sp, #0x80]
L0084  cbz      x23, L0120
L0085  ldr      q0, [sp, #0x70]
L0086  ldr      x8, [sp, #0x80]
L0087  mov      x3, sp
L0088  mov      x0, x23
L0089  mov      x1, x22
L0090  mov      w2, w24
L0091  mov      x4, xzr
L0092  mov      x5, xzr
L0093  str      q0, [sp]
L0094  str      x8, [sp, #0x10]
L0095  bl       SkillTriggleShootData::Set
L0096  ldr      x8, [x21, #0x228]
L0097  cbz      x8, L0120
L0098  ldr      x0, [x8, #0x38]
L0099  cbz      x0, L0120
L0100  ldr      w1, [x20, #0x28]
L0101  mov      x2, x23
L0102  mov      w3, w19
L0103  mov      x4, xzr
L0104  bl       SkillRepeatMgr::TriggerShootEvent
L0105  ldr      x0, [x25]
L0106  bl       ext_00030
L0107  cbz      x0, L0120
L0108  adrp     x8, ext_00241
L0109  ldr      x8, [x8, #0x48]
L0110  mov      x1, x23
L0111  ldr      x2, [x8]
L0112  bl       ext_00065
L0113  ldp      x19, x30, [sp, #0x110]
L0114  ldp      x21, x20, [sp, #0x100]
L0115  ldp      x23, x22, [sp, #0xf0]
L0116  ldp      x25, x24, [sp, #0xe0]
L0117  ldp      x28, x26, [sp, #0xd0]
L0118  add      sp, sp, #0x120
L0119  ret
L0120  bl       ext_00011
