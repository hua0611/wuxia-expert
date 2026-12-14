; 51902  C4Game.ComingBackMissionPageUIItem::OnClickGetBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x19, #0xa1a]
L0005  ldr      x20, [x20, #0xfe8]
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xfe8]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0xe0]
L0012  bl       ext_0002
L0013  mov      w8, #1
L0014  strb     w8, [x19, #0xa1a]
L0015  ldr      x0, [x20]
L0016  bl       ext_0004
L0017  cbz      x0, L0033
L0018  mov      x1, xzr
L0019  bl       ComingBackDataMgr::IsQuickGetDailyAward@M13104
L0020  tbz      w0, #0, L0030
L0021  adrp     x8, ext_0003
L0022  ldr      x8, [x8, #0xe0]
L0023  ldr      x0, [x8]
L0024  bl       ext_0005
L0025  cbz      x0, L0033
L0026  ldp      x19, x30, [sp, #0x10]
L0027  mov      x1, xzr
L0028  ldr      x20, [sp], #0x20
L0029  b        ComingBackNetMgr::RequestDailyAllAward@M13163
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldr      x20, [sp], #0x20
L0032  ret
L0033  bl       ext_0006
