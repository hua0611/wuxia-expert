; 97753  HeroDamageData::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00001
L0006  adrp     x20, ext_00001
L0007  adrp     x22, ext_00001
L0008  adrp     x21, ext_00001
L0009  ldrb     w8, [x23, #0x69b]
L0010  ldr      x24, [x24, #0xa60]
L0011  ldr      x20, [x20, #0xa68]
L0012  ldr      x22, [x22, #0xa70]
L0013  ldr      x21, [x21, #0xa78]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xa68]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xa60]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xa78]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xa70]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0x69b]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x2, [x20]
L0033  mov      w1, #4
L0034  mov      x20, x0
L0035  bl       ext_00043
L0036  str      x20, [x19, #0x10]
L0037  ldr      x0, [x22]
L0038  bl       ext_00004
L0039  ldr      x2, [x21]
L0040  mov      w1, #4
L0041  mov      x20, x0
L0042  bl       ext_00044
L0043  str      x20, [x19, #0x18]
L0044  mov      x0, x19
L0045  ldp      x19, x30, [sp, #0x30]
L0046  ldp      x21, x20, [sp, #0x20]
L0047  ldp      x23, x22, [sp, #0x10]
L0048  mov      x1, xzr
L0049  ldr      x24, [sp], #0x40
L0050  b        ext_00015
