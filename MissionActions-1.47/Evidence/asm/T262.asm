; 2151  C4Game.LevelCfgMgr::GetAllLevelCfgs
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x22, ext_0001
L0005  adrp     x20, ext_0001
L0006  ldrb     w8, [x21, #0x4d5]
L0007  ldr      x22, [x22, #0xea8]
L0008  ldr      x20, [x20, #0xea0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_0002
L0012  ldr      x0, [x0, #0xd18]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xea0]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0xea8]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0002
L0021  ldr      x0, [x0, #0xd20]
L0022  bl       ext_0003
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0x4d5]
L0025  ldr      x0, [x22]
L0026  bl       ext_0004
L0027  ldr      x1, [x20]
L0028  mov      x20, x0
L0029  bl       ext_0005
L0030  ldr      x0, [x19, #0x30]
L0031  cbz      x0, L0048
L0032  adrp     x8, ext_0002
L0033  ldr      x8, [x8, #0xd20]
L0034  ldr      x1, [x8]
L0035  bl       ext_0006
L0036  cbz      x20, L0048
L0037  adrp     x8, ext_0002
L0038  ldr      x8, [x8, #0xd18]
L0039  mov      x1, x0
L0040  mov      x0, x20
L0041  ldr      x2, [x8]
L0042  bl       ext_0007
L0043  mov      x0, x20
L0044  ldp      x19, x30, [sp, #0x20]
L0045  ldp      x21, x20, [sp, #0x10]
L0046  ldr      x22, [sp], #0x30
L0047  ret
L0048  bl       ext_0008

; 2152  C4Game.LevelCfgMgr::GetLevelBaseCfg
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x4d6]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xcf0]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x4d6]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x30]
L0015  cbz      x0, L0030
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0xcf0]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  mov      w3, wzr
L0021  ldr      x4, [x8]
L0022  bl       ext_0003
L0023  ldr      x8, [sp, #8]
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  tst      w0, #1
L0027  csel     x0, x8, xzr, ne
L0028  add      sp, sp, #0x30
L0029  ret
L0030  bl       ext_0004
