; 100319  ActorSkillState::GetStateMap()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x19, ext_00332
L0004  ldrb     w8, [x20, #0x9d]
L0005  ldr      x19, [x19, #0x648]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x648]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x9d]
L0012  ldr      x0, [x19]
L0013  ldr      w8, [x0, #0xe0]
L0014  cbnz     w8, L0017
L0015  bl       ext_00016
L0016  ldr      x0, [x19]
L0017  ldr      x8, [x0, #0xb8]
L0018  ldp      x19, x30, [sp, #0x10]
L0019  ldr      x0, [x8]
L0020  ldr      x20, [sp], #0x20
L0021  ret

; 100320  ActorSkillState::InitializeState()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  adrp     x20, ext_00332
L0004  ldrb     w8, [x21, #0x9e]
L0005  ldr      x20, [x20, #0x648]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00332
L0009  ldr      x0, [x0, #0x648]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x9e]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  ldrb     w9, [x8, #8]
L0020  cbz      w9, L0024
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldp      x21, x20, [sp], #0x20
L0023  ret
L0024  ldr      w9, [x0, #0xe0]
L0025  cbnz     w9, L0029
L0026  bl       ext_00016
L0027  ldr      x8, [x20]
L0028  ldr      x8, [x8, #0xb8]
L0029  mov      w9, #1
L0030  mov      w1, #1
L0031  mov      w2, #2
L0032  mov      x0, x19
L0033  strb     w9, [x8, #8]
L0034  bl       SMBaseState::AddTransition
L0035  mov      w1, #5
L0036  mov      w2, #1
L0037  mov      x0, x19
L0038  bl       SMBaseState::AddTransition
L0039  mov      w1, #6
L0040  mov      w2, #5
L0041  mov      x0, x19
L0042  bl       SMBaseState::AddTransition
L0043  mov      w1, #0x12
L0044  mov      w2, #6
L0045  mov      x0, x19
L0046  bl       SMBaseState::AddTransition
L0047  mov      w1, #0xa
L0048  mov      w2, #4
L0049  mov      x0, x19
L0050  bl       SMBaseState::AddTransition
L0051  mov      w1, #0xb
L0052  mov      w2, #7
L0053  mov      x0, x19
L0054  bl       SMBaseState::AddTransition
L0055  mov      w1, #0xf
L0056  mov      w2, #8
L0057  mov      x0, x19
L0058  bl       SMBaseState::AddTransition
L0059  mov      x0, x19
L0060  ldp      x19, x30, [sp, #0x10]
L0061  mov      w1, #0x10
L0062  mov      w2, #9
L0063  ldp      x21, x20, [sp], #0x20
L0064  b        SMBaseState::AddTransition

; 100321  ActorSkillState::OnUpdate(data)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0x9f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0020
L0006  adrp     x0, ext_00018
L0007  ldr      x0, [x0, #0xb50]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x498]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x6a0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0x9f]
L0020  ldr      x8, [x19, #0x28]
L0021  cbz      x8, L0089
L0022  ldr      x8, [x8, #0x10]
L0023  cbz      x8, L0089
L0024  ldr      x8, [x8, #0x10]
L0025  cbz      x8, L0089
L0026  adrp     x9, ext_00001
L0027  ldr      x9, [x9, #0x698]
L0028  ldr      x20, [x19, #0x30]
L0029  ldr      x21, [x8, #0x10]
L0030  ldr      x0, [x9]
L0031  ldr      w9, [x0, #0xe0]
L0032  cbnz     w9, L0034
L0033  bl       ext_00016
L0034  mov      x0, x20
L0035  mov      x1, x21
L0036  mov      x2, xzr
L0037  bl       FP::op_Addition
L0038  ldr      x1, [x19, #0x38]
L0039  mov      x2, xzr
L0040  str      x0, [x19, #0x30]
L0041  bl       FP::op_GreaterThan
L0042  tbz      w0, #0, L0086
L0043  adrp     x8, ext_00018
L0044  ldr      x8, [x8, #0xb50]
L0045  ldr      x20, [x8]
L0046  ldr      x8, [x20, #0x38]
L0047  cbnz     x8, L0051
L0048  mov      x0, x20
L0049  bl       ext_00068
L0050  ldr      x8, [x20, #0x38]
L0051  ldr      x0, [x8, #0x10]
L0052  ldrb     w8, [x0, #0x135]
L0053  tbnz     w8, #0, L0055
L0054  bl       ext_00069
L0055  ldr      w8, [x0, #0xe0]
L0056  cbnz     w8, L0058
L0057  bl       ext_00016
L0058  ldr      x8, [x20, #0x38]
L0059  adrp     x20, ext_00023
L0060  ldr      x0, [x8, #0x10]
L0061  ldrb     w8, [x0, #0x135]
L0062  ldr      x20, [x20, #0x498]
L0063  tbnz     w8, #0, L0065
L0064  bl       ext_00069
L0065  ldr      x8, [x20]
L0066  ldr      x9, [x0, #0xb8]
L0067  adrp     x21, ext_00332
L0068  ldr      w10, [x8, #0xe0]
L0069  ldr      x20, [x9]
L0070  ldr      x21, [x21, #0x6a0]
L0071  cbnz     w10, L0074
L0072  mov      x0, x8
L0073  bl       ext_00016
L0074  ldr      x0, [x21]
L0075  mov      x1, x20
L0076  mov      x2, xzr
L0077  bl       ext_00093
L0078  ldr      x8, [x19]
L0079  mov      x0, x19
L0080  ldp      x19, x30, [sp, #0x10]
L0081  mov      w1, #5
L0082  ldp      x4, x3, [x8, #0x1c8]
L0083  mov      x2, xzr
L0084  ldp      x21, x20, [sp], #0x20
L0085  br       x4
L0086  ldp      x19, x30, [sp, #0x10]
L0087  ldp      x21, x20, [sp], #0x20
L0088  ret
L0089  bl       ext_00011

; 100322  ActorSkillState::OnEnter(data)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xa0]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xa0]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       ext_00016
L0017  mov      w0, wzr
L0018  mov      x1, xzr
L0019  bl       FP::op_Implicit
L0020  str      x0, [x19, #0x30]
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldp      x21, x20, [sp], #0x20
L0023  ret

; 100323  ActorSkillState::OnLeave()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xa1]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xa1]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       ext_00016
L0017  mov      w0, wzr
L0018  mov      x1, xzr
L0019  bl       FP::op_Implicit
L0020  ldr      x8, [x19, #0x28]
L0021  str      x0, [x19, #0x30]
L0022  cbz      x8, L0025
L0023  ldr      x19, [x8, #0x10]
L0024  b        L0026
L0025  mov      x19, xzr
L0026  mov      x0, x19
L0027  mov      x1, xzr
L0028  mov      x2, xzr
L0029  bl       ActorEntity::op_Inequality
L0030  tbz      w0, #0, L0038
L0031  cbz      x19, L0041
L0032  ldr      x0, [x19, #0x228]
L0033  cbz      x0, L0041
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      x1, xzr
L0036  ldp      x21, x20, [sp], #0x20
L0037  b        SkillCaster::StopSkill
L0038  ldp      x19, x30, [sp, #0x10]
L0039  ldp      x21, x20, [sp], #0x20
L0040  ret
L0041  bl       ext_00011

; 100324  ActorSkillState::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xa2]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xa2]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       ext_00016
L0017  mov      w0, wzr
L0018  mov      x1, xzr
L0019  bl       FP::op_Implicit
L0020  str      x0, [x19, #0x30]
L0021  mov      w0, #0x14
L0022  mov      x1, xzr
L0023  bl       FP::op_Implicit
L0024  str      x0, [x19, #0x38]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldp      x21, x20, [sp], #0x20
L0028  b        SMBaseState::.ctor

; 100325  ActorSkillState::.cctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00023
L0005  adrp     x19, ext_00023
L0006  adrp     x20, ext_00332
L0007  ldrb     w8, [x21, #0xa3]
L0008  ldr      x22, [x22, #0xfd0]
L0009  ldr      x19, [x19, #0xfd8]
L0010  ldr      x20, [x20, #0x648]
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x648]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0xfd8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00023
L0019  ldr      x0, [x0, #0xfd0]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xa3]
L0023  ldr      x0, [x22]
L0024  bl       ext_00004
L0025  ldr      x1, [x19]
L0026  mov      x19, x0
L0027  bl       ext_00274
L0028  ldr      x8, [x20]
L0029  ldr      x8, [x8, #0xb8]
L0030  str      x19, [x8]
L0031  ldr      x8, [x20]
L0032  ldr      x8, [x8, #0xb8]
L0033  strb     wzr, [x8, #8]
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldr      x22, [sp], #0x30
L0037  ret
