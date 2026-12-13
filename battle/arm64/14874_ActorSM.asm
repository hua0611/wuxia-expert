; 100295  ActorSM::initializeStateMachine()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x0
L0003  mov      w20, #1
L0004  mov      x0, x19
L0005  mov      w1, w20
L0006  bl       ActorSM::initOneState
L0007  add      w20, w20, #1
L0008  cmp      w20, #0xc
L0009  b.ne     L0004
L0010  ldp      x19, x30, [sp, #0x10]
L0011  ldr      x20, [sp], #0x20
L0012  ret

; 100296  ActorSM::initOneState(stateID)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x8f]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0042
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x600]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x608]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x610]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x618]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x620]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00332
L0023  ldr      x0, [x0, #0x628]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00332
L0026  ldr      x0, [x0, #0x630]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00332
L0029  ldr      x0, [x0, #0x638]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00332
L0032  ldr      x0, [x0, #0x640]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00332
L0035  ldr      x0, [x0, #0x648]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00332
L0038  ldr      x0, [x0, #0x650]
L0039  bl       ext_00002
L0040  mov      w8, #1
L0041  strb     w8, [x21, #0x8f]
L0042  sub      w8, w20, #1
L0043  cmp      w8, #0xa
L0044  b.hi     L0106
L0045  adrp     x9, ext_00114
L0046  add      x9, x9, #0xd91
L0047  adr      x10, L0051
L0048  ldrb     w11, [x9, x8]
L0049  add      x10, x10, x11, lsl #2
L0050  br       x10
L0051  adrp     x8, ext_00332
L0052  ldr      x8, [x8, #0x620]
L0053  b        L0088
L0054  adrp     x8, ext_00332
L0055  ldr      x8, [x8, #0x648]
L0056  ldr      x0, [x8]
L0057  bl       ext_00004
L0058  mov      x21, x0
L0059  bl       ActorSkillState::.ctor
L0060  cbnz     x21, L0093
L0061  b        L0106
L0062  adrp     x8, ext_00332
L0063  ldr      x8, [x8, #0x650]
L0064  b        L0088
L0065  adrp     x8, ext_00332
L0066  ldr      x8, [x8, #0x640]
L0067  b        L0088
L0068  adrp     x8, ext_00332
L0069  ldr      x8, [x8, #0x628]
L0070  b        L0088
L0071  adrp     x8, ext_00332
L0072  ldr      x8, [x8, #0x610]
L0073  b        L0088
L0074  adrp     x8, ext_00332
L0075  ldr      x8, [x8, #0x630]
L0076  b        L0088
L0077  adrp     x8, ext_00332
L0078  ldr      x8, [x8, #0x608]
L0079  b        L0088
L0080  adrp     x8, ext_00332
L0081  ldr      x8, [x8, #0x600]
L0082  b        L0088
L0083  adrp     x8, ext_00332
L0084  ldr      x8, [x8, #0x638]
L0085  b        L0088
L0086  adrp     x8, ext_00332
L0087  ldr      x8, [x8, #0x618]
L0088  ldr      x0, [x8]
L0089  bl       ext_00004
L0090  mov      x21, x0
L0091  bl       SMBaseState::.ctor
L0092  cbz      x21, L0106
L0093  ldr      x8, [x21]
L0094  str      x19, [x21, #0x28]
L0095  str      w20, [x21, #0x18]
L0096  mov      x0, x21
L0097  ldp      x9, x1, [x8, #0x198]
L0098  blr      x9
L0099  mov      x0, x19
L0100  mov      x1, x21
L0101  bl       XStateMachine::AddState
L0102  ldp      x19, x30, [sp, #0x10]
L0103  mov      x0, x21
L0104  ldp      x21, x20, [sp], #0x20
L0105  ret
L0106  bl       ext_00011

; 100297  ActorSM::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00336
L0004  ldrb     w8, [x20, #0x90]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0xfd0]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x688]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x690]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0x90]
L0018  ldr      x0, [x19, #0x10]
L0019  cbz      x0, L0044
L0020  adrp     x20, ext_00184
L0021  adrp     x21, ext_00332
L0022  adrp     x22, ext_00332
L0023  ldr      x20, [x20, #0xfd0]
L0024  ldr      x21, [x21, #0x690]
L0025  ldr      x22, [x22, #0x688]
L0026  mov      w1, #1
L0027  mov      x2, xzr
L0028  bl       ActorEntity::set_CurrState
L0029  ldr      x0, [x20]
L0030  bl       ext_00004
L0031  ldr      x2, [x21]
L0032  mov      x1, x19
L0033  mov      x3, xzr
L0034  mov      x20, x0
L0035  bl       ext_00238
L0036  ldr      x3, [x22]
L0037  mov      x0, x19
L0038  mov      x2, x20
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  mov      w1, #1
L0042  ldr      x22, [sp], #0x30
L0043  b        ext_00338
L0044  bl       ext_00011

; 100298  ActorSM::Start()
L0000  ret

; 100299  ActorSM::OnStateChange()
L0000  str      x30, [sp, #-0x10]!
L0001  mov      x8, x0
L0002  ldr      x0, [x0, #0x10]
L0003  cbz      x0, L0008
L0004  ldr      w1, [x8, #0x28]
L0005  mov      x2, xzr
L0006  ldr      x30, [sp], #0x10
L0007  b        ActorEntity::set_CurrState
L0008  bl       ext_00011

; 100300  ActorSM::FixedUpdate(deltaTime)
L0000  ldr      x0, [x0, #0x30]
L0001  cbz      x0, L0006
L0002  ldr      x8, [x0]
L0003  mov      x1, xzr
L0004  ldp      x3, x2, [x8, #0x1d8]
L0005  br       x3
L0006  ret

; 100301  ActorSM::OnChangeActorStateEvent(actorEvent, data)
L0000  ldr      x0, [x0, #0x30]
L0001  cbz      x0, L0005
L0002  ldr      x8, [x0]
L0003  ldp      x4, x3, [x8, #0x1c8]
L0004  br       x4
L0005  ret

; 100302  ActorSM::.ctor()
L0000  mov      x1, xzr
L0001  b        ActorEntityCmpt::.ctor
