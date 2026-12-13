; 100338  ActorDieState::GetStateMap()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x19, ext_00332
L0004  ldrb     w8, [x20, #0xad]
L0005  ldr      x19, [x19, #0x610]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x610]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xad]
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

; 100339  ActorDieState::InitializeState()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  adrp     x20, ext_00332
L0004  ldrb     w8, [x21, #0xae]
L0005  ldr      x20, [x20, #0x610]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00332
L0009  ldr      x0, [x0, #0x610]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xae]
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
L0030  strb     w9, [x8, #8]
L0031  mov      x0, x19
L0032  ldp      x19, x30, [sp, #0x10]
L0033  mov      w1, #0xd
L0034  mov      w2, #0xa
L0035  ldp      x21, x20, [sp], #0x20
L0036  b        SMBaseState::AddTransition

; 100340  ActorDieState::OnEnter(data)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00336
L0004  ldrb     w8, [x19, #0xaf]
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xb08]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x19, #0xaf]
L0015  ldr      x8, [x20, #0x28]
L0016  cbz      x8, L0019
L0017  ldr      x19, [x8, #0x10]
L0018  b        L0020
L0019  mov      x19, xzr
L0020  mov      x0, x19
L0021  mov      x1, xzr
L0022  mov      x2, xzr
L0023  bl       ActorEntity::op_Equality
L0024  tbnz     w0, #0, L0070
L0025  cbz      x19, L0080
L0026  ldr      x8, [x19, #0x190]
L0027  cbz      x8, L0080
L0028  adrp     x22, ext_00001
L0029  ldr      x22, [x22, #0x698]
L0030  ldr      x21, [x8, #0x20]
L0031  ldr      x0, [x22]
L0032  ldr      w9, [x0, #0xe0]
L0033  cbnz     w9, L0036
L0034  bl       ext_00016
L0035  ldr      x0, [x22]
L0036  ldr      x8, [x0, #0xb8]
L0037  mov      x0, x21
L0038  mov      x2, xzr
L0039  ldr      x1, [x8, #0x30]
L0040  bl       FP::op_GreaterThan
L0041  tbz      w0, #0, L0061
L0042  ldr      x8, [x20, #0x28]
L0043  cbz      x8, L0080
L0044  ldr      x8, [x8, #0x10]
L0045  cbz      x8, L0080
L0046  ldr      x8, [x8, #0x10]
L0047  cbz      x8, L0080
L0048  ldr      x9, [x19, #0x190]
L0049  cbz      x9, L0080
L0050  ldr      x0, [x22]
L0051  ldr      x20, [x8, #0x20]
L0052  ldr      x21, [x9, #0x20]
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0056
L0055  bl       ext_00016
L0056  mov      x0, x20
L0057  mov      x1, x21
L0058  mov      x2, xzr
L0059  bl       FP::op_Addition
L0060  str      x0, [x19, #0x168]
L0061  adrp     x8, ext_00001
L0062  ldr      x8, [x8, #0xb08]
L0063  mov      x0, x19
L0064  ldr      x1, [x8]
L0065  bl       ext_00051
L0066  cbz      x0, L0074
L0067  mov      x1, xzr
L0068  bl       ActorReliveCmpt::get_CanRelive
L0069  tbz      w0, #0, L0074
L0070  ldp      x19, x30, [sp, #0x20]
L0071  ldp      x21, x20, [sp, #0x10]
L0072  ldr      x22, [sp], #0x30
L0073  ret
L0074  mov      x0, x19
L0075  ldp      x19, x30, [sp, #0x20]
L0076  ldp      x21, x20, [sp, #0x10]
L0077  mov      x1, xzr
L0078  ldr      x22, [sp], #0x30
L0079  b        ActorEntityHelper::ActorDie
L0080  bl       ext_00011

; 100341  ActorDieState::OnLeave()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xb0]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xb0]
L0011  ldrb     w8, [x19, #0x1c]
L0012  cbnz     w8, L0034
L0013  ldr      x8, [x19, #0x28]
L0014  cbz      x8, L0017
L0015  ldr      x19, [x8, #0x10]
L0016  b        L0018
L0017  mov      x19, xzr
L0018  mov      x0, x19
L0019  mov      x1, xzr
L0020  mov      x2, xzr
L0021  bl       ActorEntity::op_Inequality
L0022  tbz      w0, #0, L0034
L0023  adrp     x20, ext_00001
L0024  ldr      x20, [x20, #0x698]
L0025  ldr      x0, [x20]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  cbz      x19, L0037
L0030  ldr      x8, [x20]
L0031  ldr      x8, [x8, #0xb8]
L0032  ldr      x8, [x8, #0x30]
L0033  str      x8, [x19, #0x168]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldr      x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 100342  ActorDieState::OnReason(transID, data)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x2
L0003  mov      w20, w1
L0004  cmp      w1, #0xd
L0005  mov      x21, x0
L0006  b.ne     L0017
L0007  ldr      x8, [x21, #0x28]
L0008  cbz      x8, L0023
L0009  ldr      x1, [x8, #0x10]
L0010  cbz      x1, L0023
L0011  ldr      x8, [x1, #0x10]
L0012  cbz      x8, L0023
L0013  ldr      x0, [x8, #0x40]
L0014  cbz      x0, L0023
L0015  mov      x2, xzr
L0016  bl       ActorEntityMgr::OnActorRelive
L0017  mov      x2, x19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      x0, x21
L0020  mov      w1, w20
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        SMBaseState::OnReason
L0023  bl       ext_00011

; 100343  ActorDieState::.ctor()
L0000  b        SMBaseState::.ctor

; 100344  ActorDieState::.cctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00023
L0005  adrp     x19, ext_00023
L0006  adrp     x20, ext_00332
L0007  ldrb     w8, [x21, #0xb1]
L0008  ldr      x22, [x22, #0xfd0]
L0009  ldr      x19, [x19, #0xfd8]
L0010  ldr      x20, [x20, #0x610]
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x610]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0xfd8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00023
L0019  ldr      x0, [x0, #0xfd0]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xb1]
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
