; 100470  UlongEqualityComparer::get_GridComparer()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00336
L0003  adrp     x20, ext_00332
L0004  ldrb     w8, [x19, #0xe7]
L0005  ldr      x20, [x20, #0x7b8]
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x7b8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x7c0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x19, #0xe7]
L0015  ldr      x8, [x20]
L0016  ldr      x8, [x8, #0xb8]
L0017  ldr      x0, [x8]
L0018  cbnz     x0, L0032
L0019  adrp     x8, ext_00332
L0020  ldr      x8, [x8, #0x7c0]
L0021  ldr      x0, [x8]
L0022  bl       ext_00004
L0023  mov      x1, xzr
L0024  mov      x19, x0
L0025  bl       ext_00015
L0026  ldr      x8, [x20]
L0027  ldr      x8, [x8, #0xb8]
L0028  str      x19, [x8]
L0029  ldr      x8, [x20]
L0030  ldr      x8, [x8, #0xb8]
L0031  ldr      x0, [x8]
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldr      x20, [sp], #0x20
L0034  ret
