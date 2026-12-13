; 98729  BuffFuncChangeAI::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcd1]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0xb28]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xc48]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xcd1]
L0017  ldr      x8, [x19, #0x18]
L0018  cbz      x8, L0076
L0019  ldr      x20, [x8, #0x18]
L0020  cbz      x20, L0076
L0021  adrp     x8, ext_00001
L0022  ldr      x8, [x8, #0x698]
L0023  ldr      x0, [x8]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  ldr      w8, [x20, #0x18]
L0028  cbz      w8, L0077
L0029  add      x0, x20, #0x20
L0030  mov      x1, xzr
L0031  bl       FP::AsInt
L0032  ldr      x8, [x19, #0x18]
L0033  str      w0, [x19, #0x38]
L0034  cbz      x8, L0076
L0035  ldr      x8, [x8, #0x18]
L0036  cbz      x8, L0076
L0037  ldr      w9, [x8, #0x18]
L0038  cmp      w9, #1
L0039  b.ls     L0077
L0040  add      x0, x8, #0x28
L0041  mov      x1, xzr
L0042  bl       FP::AsInt
L0043  cmp      w0, #0
L0044  cset     w8, gt
L0045  cmp      w0, #1
L0046  strb     w8, [x19, #0x3c]
L0047  b.lt     L0053
L0048  ldr      w1, [x19, #0x38]
L0049  mov      x0, x19
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldp      x21, x20, [sp], #0x20
L0052  b        BuffFuncChangeAI::ChangeAI
L0053  ldr      x8, [x19, #0x20]
L0054  cbz      x8, L0076
L0055  adrp     x9, ext_00023
L0056  ldr      x9, [x9, #0xb28]
L0057  adrp     x21, ext_00184
L0058  ldr      x20, [x8, #0x200]
L0059  ldr      x0, [x9]
L0060  ldr      x21, [x21, #0xc48]
L0061  bl       ext_00004
L0062  ldr      x2, [x21]
L0063  mov      x1, x19
L0064  mov      x3, xzr
L0065  mov      x21, x0
L0066  bl       ext_00024
L0067  cbz      x20, L0076
L0068  ldr      x3, [x19, #0x20]
L0069  ldp      x19, x30, [sp, #0x10]
L0070  mov      w1, #0x2b
L0071  mov      x0, x20
L0072  mov      x2, x21
L0073  mov      x4, xzr
L0074  ldp      x21, x20, [sp], #0x20
L0075  b        ActorEntityEventDispatcher::AddEventListener
L0076  bl       ext_00011
L0077  bl       ext_00012

; 98730  BuffFuncChangeAI::OnActorAITaskExit()
L0000  ldr      w1, [x0, #0x38]
L0001  b        BuffFuncChangeAI::ChangeAI

; 98731  BuffFuncChangeAI::ChangeAI(aiTaskID)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcd2]
L0004  mov      w19, w1
L0005  mov      x21, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00137
L0008  ldr      x0, [x0, #0x248]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x300]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xc50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xcd2]
L0018  ldr      x0, [x21, #0x20]
L0019  cbz      x0, L0059
L0020  adrp     x8, ext_00137
L0021  ldr      x8, [x8, #0x248]
L0022  ldr      x1, [x8]
L0023  bl       ext_00051
L0024  cbz      x0, L0056
L0025  mov      x20, x0
L0026  ldr      x0, [x21, #0x20]
L0027  cbz      x0, L0059
L0028  adrp     x8, ext_00137
L0029  ldr      x8, [x8, #0x300]
L0030  ldr      x1, [x8]
L0031  bl       ext_00051
L0032  cbz      x0, L0035
L0033  mov      x1, xzr
L0034  bl       ActorMoveCmpt::ResetMove
L0035  ldr      x0, [x21, #0x20]
L0036  cbz      x0, L0059
L0037  adrp     x8, ext_00184
L0038  ldr      x8, [x8, #0xc50]
L0039  ldr      x1, [x8]
L0040  bl       ext_00051
L0041  cbz      x0, L0044
L0042  mov      x1, xzr
L0043  bl       SkillCaster::StopAllSkill
L0044  mov      x0, x20
L0045  mov      x1, xzr
L0046  bl       AICmpt::PauseAI
L0047  mov      x0, x20
L0048  mov      w1, w19
L0049  mov      x2, xzr
L0050  bl       AICmpt::ChangeAI
L0051  ldp      x19, x30, [sp, #0x10]
L0052  mov      x0, x20
L0053  mov      x1, xzr
L0054  ldp      x21, x20, [sp], #0x20
L0055  b        AICmpt::Resume
L0056  ldp      x19, x30, [sp, #0x10]
L0057  ldp      x21, x20, [sp], #0x20
L0058  ret
L0059  bl       ext_00011

; 98732  BuffFuncChangeAI::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcd3]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0xb28]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xc48]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xcd3]
L0014  ldr      x8, [x19, #0x20]
L0015  cbz      x8, L0036
L0016  adrp     x9, ext_00023
L0017  ldr      x9, [x9, #0xb28]
L0018  adrp     x21, ext_00184
L0019  ldr      x20, [x8, #0x200]
L0020  ldr      x0, [x9]
L0021  ldr      x21, [x21, #0xc48]
L0022  bl       ext_00004
L0023  ldr      x2, [x21]
L0024  mov      x1, x19
L0025  mov      x3, xzr
L0026  mov      x21, x0
L0027  bl       ext_00024
L0028  cbz      x20, L0036
L0029  ldp      x19, x30, [sp, #0x10]
L0030  mov      w1, #0x2b
L0031  mov      x0, x20
L0032  mov      x2, x21
L0033  mov      x3, xzr
L0034  ldp      x21, x20, [sp], #0x20
L0035  b        ActorEntityEventDispatcher::RemoveEventListener
L0036  bl       ext_00011

; 98733  BuffFuncChangeAI::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
