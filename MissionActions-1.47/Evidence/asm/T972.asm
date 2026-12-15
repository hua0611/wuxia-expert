; 9827  C4Game.PVPConfigMgr.<>c::<.ctor>b__6_3
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0xdb9]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x260]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xdb9]
L0011  cbz      x19, L0026
L0012  adrp     x8, ext_0001
L0013  ldr      x8, [x8, #0x260]
L0014  ldrb     w20, [x19, #0x10]
L0015  ldrb     w19, [x19, #0x11]
L0016  ldr      x0, [x8]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_0003
L0020  mov      w1, w19
L0021  ldp      x19, x30, [sp, #0x10]
L0022  mov      w0, w20
L0023  mov      x2, xzr
L0024  ldr      x20, [sp], #0x20
L0025  b        ResBinUtil::Make64Key@M2552
L0026  bl       ext_0004
