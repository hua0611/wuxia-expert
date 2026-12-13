; 102692  BuffDotTickConfig::pack(destBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #0xbc8]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xbc8]
L0015  ldr      x0, [x22]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  cbz      x19, L0036
L0020  ldr      x1, [x20, #0x10]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00563
L0024  cbz      w0, L0029
L0025  ldp      x19, x30, [sp, #0x20]
L0026  ldp      x21, x20, [sp, #0x10]
L0027  ldr      x22, [sp], #0x30
L0028  ret
L0029  ldrb     w1, [x20, #0x18]
L0030  mov      x0, x19
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  mov      x2, xzr
L0034  ldr      x22, [sp], #0x30
L0035  b        ext_00557
L0036  bl       ext_00011

; 102693  BuffDotTickConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  str      xzr, [sp, #8]
L0003  cbz      x1, L0020
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, sp, #8
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00564
L0010  ldr      x8, [sp, #8]
L0011  str      x8, [x20, #0x10]
L0012  cbnz     w0, L0017
L0013  add      x1, x20, #0x18
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00559
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x20, [sp], #0x20
L0019  ret
L0020  bl       ext_00011

; 102694  BuffDotTickConfig::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
