; 102494  FrameCmdReRandomSkill::create()
L0000  ret

; 102495  FrameCmdReRandomSkill::CopyTo(other)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb9a]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x6b8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xb9a]
L0012  ldr      x21, [x20]
L0013  cbnz     x21, L0023
L0014  adrp     x8, ext_00184
L0015  ldr      x8, [x8, #0x6b8]
L0016  ldr      x0, [x8]
L0017  bl       ext_00004
L0018  mov      x1, xzr
L0019  mov      x21, x0
L0020  bl       ext_00015
L0021  str      x21, [x20]
L0022  cbz      x21, L0032
L0023  ldr      w8, [x19, #0x10]
L0024  str      w8, [x21, #0x10]
L0025  ldrb     w8, [x19, #0x14]
L0026  strb     w8, [x21, #0x14]
L0027  ldr      x8, [x19, #0x18]
L0028  str      x8, [x21, #0x18]
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldp      x21, x20, [sp], #0x20
L0031  ret
L0032  bl       ext_00011

; 102496  FrameCmdReRandomSkill::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0029
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0020
L0010  ldrb     w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00557
L0014  cbnz     w0, L0020
L0015  ldr      w1, [x20, #0x18]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00560
L0019  cbz      w0, L0023
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldr      x20, [sp], #0x20
L0022  ret
L0023  ldr      w1, [x20, #0x1c]
L0024  mov      x0, x19
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      x2, xzr
L0027  ldr      x20, [sp], #0x20
L0028  b        ext_00560
L0029  bl       ext_00011

; 102497  FrameCmdReRandomSkill::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0029
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  add      x1, x0, #0x10
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00373
L0009  cbnz     w0, L0020
L0010  add      x1, x20, #0x14
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00559
L0014  cbnz     w0, L0020
L0015  add      x1, x20, #0x18
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00561
L0019  cbz      w0, L0023
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldr      x20, [sp], #0x20
L0022  ret
L0023  mov      x0, x19
L0024  ldp      x19, x30, [sp, #0x10]
L0025  add      x1, x20, #0x1c
L0026  mov      x2, xzr
L0027  ldr      x20, [sp], #0x20
L0028  b        ext_00561
L0029  bl       ext_00011

; 102498  FrameCmdReRandomSkill::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
