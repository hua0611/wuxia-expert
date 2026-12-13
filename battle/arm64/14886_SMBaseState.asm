; 100357  SMBaseState::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x28]
L0002  cbz      x8, L0008
L0003  ldr      x8, [x8, #0x10]
L0004  cbz      x8, L0008
L0005  ldr      x0, [x8, #0x10]
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  bl       ext_00011

; 100358  SMBaseState::get_ID()
L0000  ldr      w0, [x0, #0x18]
L0001  ret

; 100359  SMBaseState::set_ID(value)
L0000  str      w1, [x0, #0x18]
L0001  ret

; 100360  SMBaseState::set_StateMachine(value)
L0000  str      x1, [x0, #0x28]
L0001  ret

; 100361  SMBaseState::get_StateMachine()
L0000  ldr      x0, [x0, #0x28]
L0001  ret

; 100362  SMBaseState::get_OwnActor()
L0000  ldr      x8, [x0, #0x28]
L0001  cbz      x8, L0004
L0002  ldr      x0, [x8, #0x10]
L0003  ret
L0004  mov      x0, xzr
L0005  ret

; 100363  SMBaseState::GetStateMap()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xba]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0xfd8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0xfd0]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xba]
L0014  ldr      x20, [x19, #0x10]
L0015  cbnz     x20, L0026
L0016  adrp     x8, ext_00023
L0017  ldr      x8, [x8, #0xfd0]
L0018  adrp     x20, ext_00023
L0019  ldr      x0, [x8]
L0020  ldr      x20, [x20, #0xfd8]
L0021  bl       ext_00004
L0022  ldr      x1, [x20]
L0023  mov      x20, x0
L0024  bl       ext_00274
L0025  str      x20, [x19, #0x10]
L0026  ldp      x19, x30, [sp, #0x10]
L0027  mov      x0, x20
L0028  ldr      x20, [sp], #0x20
L0029  ret

; 100364  SMBaseState::AddTransition(trans, id)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  adrp     x23, ext_00332
L0005  ldrb     w8, [x22, #0xbb]
L0006  ldr      x23, [x23, #0x698]
L0007  mov      w19, w2
L0008  mov      w20, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x58]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x538]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00332
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x22, #0xbb]
L0022  ldr      x8, [x23]
L0023  ldr      x8, [x8, #0xb8]
L0024  ldr      w9, [x8]
L0025  cmp      w9, w20
L0026  b.eq     L0042
L0027  ldr      w8, [x8, #4]
L0028  cmp      w8, w19
L0029  b.eq     L0042
L0030  ldr      x8, [x21]
L0031  mov      x0, x21
L0032  ldp      x9, x1, [x8, #0x188]
L0033  blr      x9
L0034  cbz      x0, L0056
L0035  adrp     x8, ext_00001
L0036  ldr      x8, [x8, #0x538]
L0037  mov      w1, w20
L0038  mov      x21, x0
L0039  ldr      x2, [x8]
L0040  bl       ext_00243
L0041  tbz      w0, #0, L0046
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldp      x23, x22, [sp], #0x30
L0045  ret
L0046  adrp     x8, ext_00241
L0047  ldr      x8, [x8, #0x58]
L0048  mov      x0, x21
L0049  mov      w1, w20
L0050  mov      w2, w19
L0051  ldr      x3, [x8]
L0052  ldp      x19, x30, [sp, #0x20]
L0053  ldp      x21, x20, [sp, #0x10]
L0054  ldp      x23, x22, [sp], #0x30
L0055  b        ext_00246
L0056  bl       ext_00011

; 100365  SMBaseState::GetOutputState(trans)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0xbc]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x538]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00242
L0011  ldr      x0, [x0, #0x900]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0xbc]
L0018  ldr      x8, [x20]
L0019  mov      x0, x20
L0020  ldp      x9, x1, [x8, #0x188]
L0021  blr      x9
L0022  cbz      x0, L0046
L0023  adrp     x8, ext_00001
L0024  ldr      x8, [x8, #0x538]
L0025  mov      w1, w19
L0026  mov      x20, x0
L0027  ldr      x2, [x8]
L0028  bl       ext_00243
L0029  tbz      w0, #0, L0038
L0030  adrp     x8, ext_00242
L0031  ldr      x8, [x8, #0x900]
L0032  mov      w1, w19
L0033  ldp      x19, x30, [sp, #0x10]
L0034  mov      x0, x20
L0035  ldr      x2, [x8]
L0036  ldp      x21, x20, [sp], #0x20
L0037  b        ext_00244
L0038  adrp     x8, ext_00332
L0039  ldr      x8, [x8, #0x698]
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldr      x8, [x8]
L0042  ldr      x8, [x8, #0xb8]
L0043  ldr      w0, [x8, #4]
L0044  ldp      x21, x20, [sp], #0x20
L0045  ret
L0046  bl       ext_00011

; 100366  SMBaseState::InitializeState()
L0000  ret

; 100367  SMBaseState::OnEnter(data)
L0000  ret

; 100368  SMBaseState::OnLeave()
L0000  ret

; 100369  SMBaseState::OnReason(transID, data)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00336
L0004  adrp     x22, ext_00332
L0005  ldrb     w8, [x23, #0xbd]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x2
L0008  mov      w20, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x23, #0xbd]
L0016  mov      x0, x21
L0017  mov      w1, w20
L0018  bl       SMBaseState::GetOutputState
L0019  ldr      x8, [x22]
L0020  ldr      x8, [x8, #0xb8]
L0021  ldr      w8, [x8, #4]
L0022  cmp      w0, w8
L0023  b.ne     L0028
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  ldp      x23, x22, [sp], #0x30
L0027  ret
L0028  ldr      x0, [x21, #0x28]
L0029  cbz      x0, L0036
L0030  mov      w1, w20
L0031  mov      x2, x19
L0032  ldp      x19, x30, [sp, #0x20]
L0033  ldp      x21, x20, [sp, #0x10]
L0034  ldp      x23, x22, [sp], #0x30
L0035  b        XStateMachine::PerformTransition
L0036  bl       ext_00011

; 100370  SMBaseState::OnUpdate(data)
L0000  ret

; 100371  SMBaseState::OnClean()
L0000  ret

; 100372  SMBaseState::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0xbe]
L0007  ldr      x22, [x22, #0xfd0]
L0008  ldr      x20, [x20, #0xfd8]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0xfd8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0xfd0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xbe]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00274
L0024  str      x20, [x19, #0x10]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ext_00015
