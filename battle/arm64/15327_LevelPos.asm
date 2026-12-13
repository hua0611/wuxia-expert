; 102809  LevelPos::pack(destBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xbec]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xbec]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  cbz      x19, L0040
L0020  ldr      x1, [x20, #0x10]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00563
L0024  cbz      w0, L0029
L0025  ldp      x19, x30, [sp, #0x20]
L0026  ldp      x21, x20, [sp, #0x10]
L0027  ldr      x22, [sp], #0x30
L0028  ret
L0029  ldr      x0, [x21]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  ldr      x1, [x20, #0x18]
L0034  mov      x0, x19
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  mov      x2, xzr
L0038  ldr      x22, [sp], #0x30
L0039  b        ext_00563
L0040  bl       ext_00011

; 102810  LevelPos::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x30
L0001  stp      x20, xzr, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  str      xzr, [sp, #8]
L0004  cbz      x1, L0024
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  add      x1, sp, #0x18
L0008  mov      x0, x20
L0009  mov      x2, xzr
L0010  bl       ext_00564
L0011  ldr      x8, [sp, #0x18]
L0012  str      x8, [x19, #0x10]
L0013  cbnz     w0, L0020
L0014  add      x1, sp, #8
L0015  mov      x0, x20
L0016  mov      x2, xzr
L0017  bl       ext_00564
L0018  ldr      x8, [sp, #8]
L0019  str      x8, [x19, #0x18]
L0020  ldp      x19, x30, [sp, #0x20]
L0021  ldr      x20, [sp, #0x10]
L0022  add      sp, sp, #0x30
L0023  ret
L0024  bl       ext_00011

; 102811  LevelPos::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
