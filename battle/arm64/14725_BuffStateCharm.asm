; 99179  BuffStateCharm::.ctor(buffStateId, actor)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      w20, w1
L0003  mov      x1, xzr
L0004  mov      x19, x2
L0005  mov      x21, x0
L0006  bl       ext_00015
L0007  str      w20, [x21, #0x18]
L0008  str      x19, [x21, #0x10]
L0009  ldp      x19, x30, [sp, #0x10]
L0010  ldp      x21, x20, [sp], #0x20
L0011  ret

; 99180  BuffStateCharm::OnEnter(param1)
L0000  ldr      x0, [x0, #0x10]
L0001  mov      w1, #0x12
L0002  mov      x2, xzr
L0003  mov      x3, xzr
L0004  b        ActorEntityEventHelper::SendStateEvent

; 99181  BuffStateCharm::OnLeave()
L0000  ldr      x0, [x0, #0x10]
L0001  mov      w1, #0x13
L0002  mov      x2, xzr
L0003  mov      x3, xzr
L0004  b        ActorEntityEventHelper::SendStateEvent
