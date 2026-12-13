; 102815  BornAreaConfig::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xbef]
L0005  ldr      x21, [x21, #0x818]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x818]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xbef]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x21]
L0017  bl       ext_00004
L0018  mov      x1, xzr
L0019  mov      x20, x0
L0020  bl       ext_00015
L0021  str      x20, [x19, #0x18]
L0022  ldr      x0, [x21]
L0023  bl       ext_00004
L0024  mov      x1, xzr
L0025  mov      x20, x0
L0026  bl       ext_00015
L0027  str      x20, [x19, #0x20]
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldp      x21, x20, [sp], #0x20
L0030  ret

; 102816  BornAreaConfig::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0031
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0021
L0010  ldrb     w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00557
L0014  cbnz     w0, L0021
L0015  ldr      x0, [x20, #0x18]
L0016  cbz      x0, L0031
L0017  mov      w2, #1
L0018  mov      x1, x19
L0019  bl       LevelPos::pack
L0020  cbz      w0, L0024
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldr      x20, [sp], #0x20
L0023  ret
L0024  ldr      x0, [x20, #0x20]
L0025  cbz      x0, L0031
L0026  mov      x1, x19
L0027  ldp      x19, x30, [sp, #0x10]
L0028  mov      w2, #1
L0029  ldr      x20, [sp], #0x20
L0030  b        LevelPos::pack
L0031  bl       ext_00011

; 102817  BornAreaConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0031
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  add      x1, x0, #0x10
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00373
L0009  cbnz     w0, L0021
L0010  add      x1, x20, #0x14
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00559
L0014  cbnz     w0, L0021
L0015  ldr      x0, [x20, #0x18]
L0016  cbz      x0, L0031
L0017  mov      w2, #1
L0018  mov      x1, x19
L0019  bl       LevelPos::unpack
L0020  cbz      w0, L0024
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldr      x20, [sp], #0x20
L0023  ret
L0024  ldr      x0, [x20, #0x20]
L0025  cbz      x0, L0031
L0026  mov      x1, x19
L0027  ldp      x19, x30, [sp, #0x10]
L0028  mov      w2, #1
L0029  ldr      x20, [sp], #0x20
L0030  b        LevelPos::unpack
L0031  bl       ext_00011
