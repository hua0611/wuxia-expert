; 101820  BattleDoorRunData::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xa35]
L0005  ldr      x20, [x20, #0xa50]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xa50]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xa35]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      x1, xzr
L0020  ldr      q0, [x8]
L0021  stur     q0, [x19, #0x18]
L0022  ldr      x8, [x0, #0xb8]
L0023  ldr      q0, [x8]
L0024  stur     q0, [x19, #0x28]
L0025  ldr      x8, [x0, #0xb8]
L0026  mov      x0, x19
L0027  ldr      q0, [x8]
L0028  stur     q0, [x19, #0x38]
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldp      x21, x20, [sp], #0x20
L0031  b        ext_00015
