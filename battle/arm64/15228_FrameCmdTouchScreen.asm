; 102514  FrameCmdTouchScreen::create()
L0000  ret

; 102515  FrameCmdTouchScreen::CopyTo(other)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb9e]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x6d8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xb9e]
L0012  ldr      x21, [x20]
L0013  cbnz     x21, L0023
L0014  adrp     x8, ext_00184
L0015  ldr      x8, [x8, #0x6d8]
L0016  ldr      x0, [x8]
L0017  bl       ext_00004
L0018  mov      x1, xzr
L0019  mov      x21, x0
L0020  bl       ext_00015
L0021  str      x21, [x20]
L0022  cbz      x21, L0030
L0023  ldrh     w8, [x19, #0x10]
L0024  strh     w8, [x21, #0x10]
L0025  ldrh     w8, [x19, #0x12]
L0026  strh     w8, [x21, #0x12]
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldp      x21, x20, [sp], #0x20
L0029  ret
L0030  bl       ext_00011

; 102516  FrameCmdTouchScreen::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0019
L0003  mov      x19, x1
L0004  ldrh     w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00528
L0009  cbz      w0, L0013
L0010  ldp      x19, x30, [sp, #0x10]
L0011  ldr      x20, [sp], #0x20
L0012  ret
L0013  ldrh     w1, [x20, #0x12]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  mov      x2, xzr
L0017  ldr      x20, [sp], #0x20
L0018  b        ext_00528
L0019  bl       ext_00011

; 102517  FrameCmdTouchScreen::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0019
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  add      x1, x0, #0x10
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00562
L0009  cbz      w0, L0013
L0010  ldp      x19, x30, [sp, #0x10]
L0011  ldr      x20, [sp], #0x20
L0012  ret
L0013  mov      x0, x19
L0014  ldp      x19, x30, [sp, #0x10]
L0015  add      x1, x20, #0x12
L0016  mov      x2, xzr
L0017  ldr      x20, [sp], #0x20
L0018  b        ext_00562
L0019  bl       ext_00011

; 102518  FrameCmdTouchScreen::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
