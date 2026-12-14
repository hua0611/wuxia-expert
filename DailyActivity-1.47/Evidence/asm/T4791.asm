; 41817  C4Game.MainLvPageSevenDayLoginBtn::RefreshRedPoint
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0xc4c]
L0005  ldr      x21, [x21, #0xbb8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xbb8]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xc4c]
L0013  ldr      x0, [x21]
L0014  bl       ext_0003
L0015  cbz      x0, L0026
L0016  mov      x1, xzr
L0017  bl       WelfareDataMgr::CheckSevenDayLoginRedPoint@M14301
L0018  ldr      x8, [x19, #0x110]
L0019  cbz      x8, L0026
L0020  ldp      x19, x30, [sp, #0x10]
L0021  and      w1, w0, #1
L0022  mov      x0, x8
L0023  mov      x2, xzr
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        ext_0004
L0026  bl       ext_0005
