; 98196  ActorSphereOverlapInput::Set(center, radius)
L0000  sub      sp, sp, #0x30
L0001  stp      xzr, x20, [sp, #8]
L0002  stp      x19, x30, [sp, #0x20]
L0003  ldr      x8, [x1]
L0004  mov      x19, x2
L0005  ldr      x2, [x1, #0x10]
L0006  mov      x20, x0
L0007  mov      x0, sp
L0008  mov      x1, x8
L0009  mov      x3, xzr
L0010  str      xzr, [sp]
L0011  bl       TSVector2::.ctor
L0012  ldr      q0, [sp]
L0013  str      x19, [x20, #0x10]
L0014  str      q0, [x20]
L0015  ldp      x19, x30, [sp, #0x20]
L0016  ldr      x20, [sp, #0x10]
L0017  add      sp, sp, #0x30
L0018  ret
