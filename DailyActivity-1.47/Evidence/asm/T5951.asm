; 50768  C4Game.AnniversaryActConfirmExhangeUI::OnClickConfirmBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x65c]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xd20]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x65c]
L0011  ldr      x8, [x19, #0x158]
L0012  cbz      x8, L0033
L0013  ldr      w8, [x19, #0x164]
L0014  cmp      w8, #1
L0015  b.lt     L0033
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0xd20]
L0018  ldr      x0, [x8]
L0019  bl       ext_0003
L0020  ldr      x8, [x19, #0x158]
L0021  cbz      x8, L0036
L0022  cbz      x0, L0036
L0023  ldr      w1, [x19, #0x148]
L0024  ldr      w3, [x19, #0x164]
L0025  ldr      w2, [x8, #0x10]
L0026  mov      x4, xzr
L0027  bl       AnniversaryActNetMgr::AnniversaryActExchangeReq@M12888
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x10]
L0030  mov      x1, xzr
L0031  ldr      x20, [sp], #0x20
L0032  b        UIWindow::Close@M22613
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldr      x20, [sp], #0x20
L0035  ret
L0036  bl       ext_0004
