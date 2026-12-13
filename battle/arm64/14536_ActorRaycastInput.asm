; 98194  ActorRaycastInput::Set(startPos, dir, dist)
L0000  sub      sp, sp, #0x60
L0001  str      x24, [sp, #0x20]
L0002  stp      x23, x22, [sp, #0x30]
L0003  stp      x21, x20, [sp, #0x40]
L0004  stp      x19, x30, [sp, #0x50]
L0005  adrp     x24, ext_00000
L0006  adrp     x23, ext_00001
L0007  ldrb     w8, [x24, #0x74a]
L0008  ldr      x23, [x23, #0x778]
L0009  mov      x20, x3
L0010  mov      x21, x2
L0011  mov      x22, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0019
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x778]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x24, #0x74a]
L0019  stp      xzr, xzr, [sp, #0x10]
L0020  ldr      x1, [x22]
L0021  ldr      x2, [x22, #0x10]
L0022  mov      x0, sp
L0023  mov      x3, xzr
L0024  stp      xzr, xzr, [sp]
L0025  bl       TSVector2::.ctor
L0026  ldr      q0, [sp]
L0027  str      q0, [x19]
L0028  ldr      x0, [x23]
L0029  ldr      x22, [x21]
L0030  ldr      x21, [x21, #0x10]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  add      x0, sp, #0x10
L0035  mov      x1, x22
L0036  mov      x2, x21
L0037  mov      x3, xzr
L0038  bl       TSVector2::.ctor
L0039  ldp      x21, x22, [x19]
L0040  add      x0, sp, #0x10
L0041  mov      x1, xzr
L0042  bl       TSVector2::get_normalized
L0043  mov      x2, x20
L0044  mov      x3, xzr
L0045  bl       TSVector2::op_Multiply
L0046  mov      x2, x0
L0047  mov      x3, x1
L0048  mov      x0, x21
L0049  mov      x1, x22
L0050  mov      x4, xzr
L0051  bl       TSVector2::op_Addition
L0052  stp      x0, x1, [x19, #0x10]
L0053  ldp      x19, x30, [sp, #0x50]
L0054  ldp      x21, x20, [sp, #0x40]
L0055  ldp      x23, x22, [sp, #0x30]
L0056  ldr      x24, [sp, #0x20]
L0057  add      sp, sp, #0x60
L0058  ret
