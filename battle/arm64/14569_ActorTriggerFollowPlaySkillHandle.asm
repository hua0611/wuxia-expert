; 98312  ActorTriggerFollowPlaySkillHandle::Init(actorEntity, delayTime, skillId)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x24, #0x789]
L0007  ldr      x23, [x23, #0x698]
L0008  mov      w21, w3
L0009  mov      x19, x2
L0010  mov      x22, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0027
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0xb28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x340]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x698]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00137
L0023  ldr      x0, [x0, #0x348]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x24, #0x789]
L0027  str      x22, [x20, #0x10]
L0028  str      w21, [x20, #0x18]
L0029  ldr      x0, [x23]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0034
L0032  bl       ext_00016
L0033  ldr      x0, [x23]
L0034  ldr      x8, [x0, #0xb8]
L0035  mov      x0, x19
L0036  mov      x2, xzr
L0037  ldr      x1, [x8, #0x30]
L0038  bl       FP::op_LessThanOrEqual
L0039  tbz      w0, #0, L0046
L0040  mov      x0, x20
L0041  ldp      x19, x30, [sp, #0x30]
L0042  ldp      x21, x20, [sp, #0x20]
L0043  ldp      x23, x22, [sp, #0x10]
L0044  ldr      x24, [sp], #0x40
L0045  b        ActorTriggerFollowPlaySkillHandle::PlaySkill
L0046  ldr      x8, [x20, #0x10]
L0047  cbz      x8, L0087
L0048  ldr      x8, [x8, #0x10]
L0049  cbz      x8, L0087
L0050  ldr      x0, [x8, #0x58]
L0051  cbz      x0, L0087
L0052  add      x21, x20, #0x20
L0053  mov      x1, x21
L0054  mov      x2, xzr
L0055  bl       FTimerMgr::DestroyTimer
L0056  ldr      x8, [x20, #0x10]
L0057  cbz      x8, L0087
L0058  ldr      x8, [x8, #0x10]
L0059  cbz      x8, L0087
L0060  adrp     x9, ext_00023
L0061  ldr      x9, [x9, #0xb28]
L0062  adrp     x23, ext_00137
L0063  ldr      x22, [x8, #0x58]
L0064  ldr      x0, [x9]
L0065  ldr      x23, [x23, #0x340]
L0066  bl       ext_00004
L0067  ldr      x2, [x23]
L0068  mov      x1, x20
L0069  mov      x3, xzr
L0070  mov      x23, x0
L0071  bl       ext_00024
L0072  cbz      x22, L0087
L0073  adrp     x8, ext_00137
L0074  ldr      x8, [x8, #0x348]
L0075  mov      x0, x22
L0076  mov      x2, x19
L0077  mov      x3, x23
L0078  ldr      x1, [x8]
L0079  mov      x4, xzr
L0080  bl       FTimerMgr::CreateOnceTimer
L0081  str      x0, [x21]
L0082  ldp      x19, x30, [sp, #0x30]
L0083  ldp      x21, x20, [sp, #0x20]
L0084  ldp      x23, x22, [sp, #0x10]
L0085  ldr      x24, [sp], #0x40
L0086  ret
L0087  bl       ext_00011

; 98313  ActorTriggerFollowPlaySkillHandle::PlaySkill()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x9, [x0, #0x10]
L0002  cbz      x9, L0014
L0003  mov      x8, x0
L0004  ldr      x0, [x9, #0x228]
L0005  cbz      x0, L0014
L0006  ldr      w1, [x8, #0x18]
L0007  mov      w3, #1
L0008  mov      x2, xzr
L0009  mov      w4, wzr
L0010  mov      x5, xzr
L0011  mov      x6, xzr
L0012  ldr      x30, [sp], #0x10
L0013  b        SkillCaster::PlaySkill
L0014  bl       ext_00011

; 98314  ActorTriggerFollowPlaySkillHandle::Ondestroy()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0012
L0003  ldr      x8, [x8, #0x10]
L0004  cbz      x8, L0012
L0005  ldr      x8, [x8, #0x58]
L0006  cbz      x8, L0012
L0007  add      x1, x0, #0x20
L0008  mov      x0, x8
L0009  mov      x2, xzr
L0010  ldr      x30, [sp], #0x10
L0011  b        FTimerMgr::DestroyTimer
L0012  bl       ext_00011

; 98315  ActorTriggerFollowPlaySkillHandle::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
