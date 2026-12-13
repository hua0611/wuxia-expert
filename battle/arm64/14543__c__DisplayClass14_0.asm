; 98213  <>c__DisplayClass14_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 98214  <>c__DisplayClass14_0::<ActorRelive>b__0()
L0000  sub      sp, sp, #0x50
L0001  str      x30, [sp, #0x40]
L0002  mov      x8, x0
L0003  ldr      x0, [x0, #0x10]
L0004  ldur     q0, [x8, #0x28]
L0005  ldur     q1, [x8, #0x18]
L0006  stp      q1, q0, [sp, #0x20]
L0007  cbz      x0, L0015
L0008  ldp      q0, q1, [sp, #0x20]
L0009  mov      x1, sp
L0010  stp      q0, q1, [sp]
L0011  bl       ActorReliveCmpt::DoAtkSideRelive
L0012  ldr      x30, [sp, #0x40]
L0013  add      sp, sp, #0x50
L0014  ret
L0015  bl       ext_00011
