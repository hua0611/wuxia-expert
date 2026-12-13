; 100466  BattleCoreConfig::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x19, ext_00001
L0004  ldrb     w8, [x20, #0xe6]
L0005  ldr      x19, [x19, #0x698]
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x9e8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xe6]
L0015  ldr      x0, [x19]
L0016  adrp     x19, ext_00241
L0017  ldr      w8, [x0, #0xe0]
L0018  ldr      x19, [x19, #0x9e8]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  mov      w0, #0x14
L0022  mov      x1, xzr
L0023  bl       FP::op_Implicit
L0024  ldr      x8, [x19]
L0025  ldr      x8, [x8, #0xb8]
L0026  str      x0, [x8]
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldr      x20, [sp], #0x20
L0029  ret
