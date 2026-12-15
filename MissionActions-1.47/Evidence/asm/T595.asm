; 5125  C4Game.ItemConfigMgr::GetGetGoodsWayConfig
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x29d]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x4b0]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x4b8]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x29d]
L0016  str      xzr, [sp, #8]
L0017  ldr      x0, [x20, #0x30]
L0018  cbz      x0, L0037
L0019  adrp     x8, ext_0001
L0020  ldr      x8, [x8, #0x4b8]
L0021  ldr      x1, [x8]
L0022  bl       ext_0003
L0023  cbz      x0, L0037
L0024  adrp     x8, ext_0001
L0025  ldr      x8, [x8, #0x4b0]
L0026  add      x2, sp, #8
L0027  mov      w1, w19
L0028  ldr      x3, [x8]
L0029  bl       ext_0004
L0030  ldr      x8, [sp, #8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  tst      w0, #1
L0034  csel     x0, x8, xzr, ne
L0035  add      sp, sp, #0x30
L0036  ret
L0037  bl       ext_0005
