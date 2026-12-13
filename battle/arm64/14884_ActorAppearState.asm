; 100345  ActorAppearState::GetStateMap()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x19, ext_00332
L0004  ldrb     w8, [x20, #0xb2]
L0005  ldr      x19, [x19, #0x600]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x600]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xb2]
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

; 100346  ActorAppearState::InitializeState()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  adrp     x20, ext_00332
L0004  ldrb     w8, [x21, #0xb3]
L0005  ldr      x20, [x20, #0x600]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00332
L0009  ldr      x0, [x0, #0x600]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xb3]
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
L0035  mov      w1, #0xc
L0036  mov      w2, #1
L0037  mov      x0, x19
L0038  bl       SMBaseState::AddTransition
L0039  mov      w1, #4
L0040  mov      w2, #3
L0041  mov      x0, x19
L0042  bl       SMBaseState::AddTransition
L0043  mov      x0, x19
L0044  ldp      x19, x30, [sp, #0x10]
L0045  mov      w1, #0xa
L0046  mov      w2, #4
L0047  ldp      x21, x20, [sp], #0x20
L0048  b        SMBaseState::AddTransition

; 100347  ActorAppearState::OnEnter(data)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x28]
L0002  cbz      x8, L0011
L0003  ldr      x8, [x8, #0x10]
L0004  cbz      x8, L0011
L0005  ldr      x8, [x8, #0x10]
L0006  cbz      x8, L0011
L0007  ldr      x8, [x8, #0x20]
L0008  str      x8, [x0, #0x30]
L0009  ldr      x30, [sp], #0x10
L0010  ret
L0011  bl       ext_00011

; 100348  ActorAppearState::OnUpdate(data)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xb4]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xb4]
L0011  ldr      x8, [x19, #0x28]
L0012  cbz      x8, L0050
L0013  ldr      x8, [x8, #0x10]
L0014  cbz      x8, L0050
L0015  ldr      x8, [x8, #0x10]
L0016  cbz      x8, L0050
L0017  adrp     x9, ext_00001
L0018  ldr      x9, [x9, #0x698]
L0019  ldr      x20, [x8, #0x20]
L0020  ldr      x21, [x19, #0x30]
L0021  ldr      x0, [x9]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  mov      x0, x20
L0026  mov      x1, x21
L0027  mov      x2, xzr
L0028  bl       FP::op_Subtraction
L0029  ldr      x8, [x19, #0x28]
L0030  cbz      x8, L0050
L0031  ldr      x8, [x8, #0x10]
L0032  cbz      x8, L0050
L0033  ldr      x8, [x8, #0x190]
L0034  cbz      x8, L0050
L0035  ldr      x1, [x8, #0x58]
L0036  mov      x2, xzr
L0037  bl       FP::op_GreaterThanOrEqual
L0038  tbz      w0, #0, L0047
L0039  ldr      x8, [x19]
L0040  mov      x0, x19
L0041  ldp      x19, x30, [sp, #0x10]
L0042  mov      w1, #0xc
L0043  ldp      x4, x3, [x8, #0x1c8]
L0044  mov      x2, xzr
L0045  ldp      x21, x20, [sp], #0x20
L0046  br       x4
L0047  ldp      x19, x30, [sp, #0x10]
L0048  ldp      x21, x20, [sp], #0x20
L0049  ret
L0050  bl       ext_00011

; 100349  ActorAppearState::.ctor()
L0000  b        SMBaseState::.ctor

; 100350  ActorAppearState::.cctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00023
L0005  adrp     x19, ext_00023
L0006  adrp     x20, ext_00332
L0007  ldrb     w8, [x21, #0xb5]
L0008  ldr      x22, [x22, #0xfd0]
L0009  ldr      x19, [x19, #0xfd8]
L0010  ldr      x20, [x20, #0x600]
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x600]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0xfd8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00023
L0019  ldr      x0, [x0, #0xfd0]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xb5]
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
