; 102788  IllusionAnimationConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xbe4]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xbe4]
L0012  cbz      x19, L0033
L0013  ldr      w1, [x20, #0x10]
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00558
L0017  cbz      w0, L0021
L0018  ldp      x19, x30, [sp, #0x10]
L0019  ldp      x21, x20, [sp], #0x20
L0020  ret
L0021  adrp     x8, ext_00001
L0022  ldr      x8, [x8, #0x698]
L0023  ldr      x0, [x8]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  ldr      x1, [x20, #0x18]
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x10]
L0030  mov      x2, xzr
L0031  ldp      x21, x20, [sp], #0x20
L0032  b        ext_00563
L0033  bl       ext_00011

; 102789  IllusionAnimationConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  str      xzr, [sp, #8]
L0003  cbz      x1, L0020
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x20
L0008  mov      x2, xzr
L0009  bl       ext_00373
L0010  cbnz     w0, L0017
L0011  add      x1, sp, #8
L0012  mov      x0, x20
L0013  mov      x2, xzr
L0014  bl       ext_00564
L0015  ldr      x8, [sp, #8]
L0016  str      x8, [x19, #0x18]
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x20, [sp], #0x20
L0019  ret
L0020  bl       ext_00011

; 102790  IllusionAnimationConfig::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
