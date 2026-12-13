; 102539  FrameCmdWarSoulEnter::create()
L0000  ret

; 102540  FrameCmdWarSoulEnter::CopyTo(other)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xba3]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x700]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xba3]
L0012  ldr      x21, [x20]
L0013  cbnz     x21, L0023
L0014  adrp     x8, ext_00184
L0015  ldr      x8, [x8, #0x700]
L0016  ldr      x0, [x8]
L0017  bl       ext_00004
L0018  mov      x1, xzr
L0019  mov      x21, x0
L0020  bl       ext_00015
L0021  str      x21, [x20]
L0022  cbz      x21, L0030
L0023  ldr      w8, [x19, #0x10]
L0024  str      w8, [x21, #0x10]
L0025  ldur     q0, [x19, #0x18]
L0026  stur     q0, [x21, #0x18]
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldp      x21, x20, [sp], #0x20
L0029  ret
L0030  bl       ext_00011

; 102541  FrameCmdWarSoulEnter::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0024
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0015
L0010  ldr      x1, [x20, #0x18]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00563
L0014  cbz      w0, L0018
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x20, [sp], #0x20
L0017  ret
L0018  ldr      x1, [x20, #0x20]
L0019  mov      x0, x19
L0020  ldp      x19, x30, [sp, #0x10]
L0021  mov      x2, xzr
L0022  ldr      x20, [sp], #0x20
L0023  b        ext_00563
L0024  bl       ext_00011

; 102542  FrameCmdWarSoulEnter::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0024
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  add      x1, x0, #0x10
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00373
L0009  cbnz     w0, L0015
L0010  add      x1, x20, #0x18
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00564
L0014  cbz      w0, L0018
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x20, [sp], #0x20
L0017  ret
L0018  mov      x0, x19
L0019  ldp      x19, x30, [sp, #0x10]
L0020  add      x1, x20, #0x20
L0021  mov      x2, xzr
L0022  ldr      x20, [sp], #0x20
L0023  b        ext_00564
L0024  bl       ext_00011

; 102543  FrameCmdWarSoulEnter::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
