; 35959  C4Game.MainLevelPage::OnClickYouLiBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x19, #0xb0a]
L0005  ldr      x20, [x20, #0x178]
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x178]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0xe00]
L0012  bl       ext_0002
L0013  mov      w8, #1
L0014  strb     w8, [x19, #0xb0a]
L0015  ldr      x0, [x20]
L0016  bl       ext_0003
L0017  cbz      x0, L0038
L0018  mov      w1, #0x14e
L0019  mov      w2, #1
L0020  mov      x3, xzr
L0021  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0022  tbz      w0, #0, L0035
L0023  mov      x0, xzr
L0024  bl       UISys::get_Mgr@M26000
L0025  cbz      x0, L0038
L0026  adrp     x8, ext_0001
L0027  ldr      x8, [x8, #0xe00]
L0028  ldp      x19, x30, [sp, #0x10]
L0029  mov      w3, #1
L0030  mov      x1, xzr
L0031  ldr      x4, [x8]
L0032  mov      w2, wzr
L0033  ldr      x20, [sp], #0x20
L0034  b        ext_0004
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x20, [sp], #0x20
L0037  ret
L0038  bl       ext_0005
