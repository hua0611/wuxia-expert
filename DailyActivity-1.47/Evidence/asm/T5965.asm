; 50867  C4Game.AnniversaryActMainUI::OnClickGetAwardBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x69a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xae8]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x69a]
L0011  ldrb     w8, [x19, #0x1c4]
L0012  cbz      w8, L0023
L0013  adrp     x8, ext_0001
L0014  ldr      x8, [x8, #0xae8]
L0015  ldr      x0, [x8]
L0016  bl       ext_0003
L0017  cbz      x0, L0032
L0018  ldr      w1, [x19, #0x1c0]
L0019  ldp      x19, x30, [sp, #0x10]
L0020  mov      x2, xzr
L0021  ldr      x20, [sp], #0x20
L0022  b        WelfareNetMgr::ActivityPreviewGetAwardReq@M14693
L0023  mov      x0, xzr
L0024  bl       UISys::get_Mgr@M26000
L0025  cbz      x0, L0032
L0026  ldp      x19, x30, [sp, #0x10]
L0027  mov      w1, #0x58f6
L0028  movk     w1, #0x138, lsl #16
L0029  mov      x2, xzr
L0030  ldr      x20, [sp], #0x20
L0031  b        UIManager::ShowTipMsg@M307
L0032  bl       ext_0004
