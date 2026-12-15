; 5216  C4Game.ParamConfigMgr::GetIntParam
L0000  str      x30, [sp, #-0x10]!
L0001  bl       ParamConfigMgr::GetFloatParam@M5217
L0002  mov      w8, #0x7f800000
L0003  fmov     s1, w8
L0004  fcvtzs   w9, s0
L0005  fcmp     s0, s1
L0006  mov      w8, #-0x80000000
L0007  csel     w0, w8, w9, eq
L0008  ldr      x30, [sp], #0x10
L0009  ret

; 5217  C4Game.ParamConfigMgr::GetFloatParam
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x2d5]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x440]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x2d5]
L0013  str      wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0x10]
L0015  cbz      x0, L0027
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0x440]
L0018  add      x2, sp, #0xc
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_0003
L0022  ldr      s0, [sp, #0xc]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  add      sp, sp, #0x30
L0026  ret
L0027  bl       ext_0004
