; 101336  BattleMapHelper::GetMapInfo(mapId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00191
L0004  ldrb     w8, [x20, #0x944]
L0005  ldr      x21, [x21, #0xf18]
L0006  mov      w19, w0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xf18]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xf20]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0x944]
L0016  ldr      x0, [x21]
L0017  bl       ext_00030
L0018  cbz      x0, L0039
L0019  mov      w1, w19
L0020  mov      x2, xzr
L0021  bl       BattleConfigMgr::GetMapCfg
L0022  cbz      x0, L0034
L0023  adrp     x8, ext_00191
L0024  ldr      x8, [x8, #0xf20]
L0025  mov      x19, x0
L0026  ldr      x0, [x8]
L0027  bl       ext_00004
L0028  mov      x1, xzr
L0029  mov      x20, x0
L0030  bl       ext_00015
L0031  cbz      x20, L0039
L0032  str      x19, [x20, #0x10]
L0033  b        L0035
L0034  mov      x20, xzr
L0035  ldp      x19, x30, [sp, #0x10]
L0036  mov      x0, x20
L0037  ldp      x21, x20, [sp], #0x20
L0038  ret
L0039  bl       ext_00011
