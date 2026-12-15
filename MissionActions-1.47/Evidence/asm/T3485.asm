; 31764  C4Game.DailyActCenterUI::ShowDayGift
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  ldrb     w8, [x21, #0x852]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xdf0]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x852]
L0012  ldr      x0, [x20, #0x118]
L0013  cbz      x0, L0024
L0014  adrp     x8, ext_0001
L0015  ldr      x8, [x8, #0xdf0]
L0016  ldr      x1, [x8]
L0017  bl       ext_0003
L0018  cbz      x0, L0024
L0019  mov      w1, w19
L0020  ldp      x19, x30, [sp, #0x10]
L0021  mov      x2, xzr
L0022  ldp      x21, x20, [sp], #0x20
L0023  b        ActCenterGiftPage::ShowTabInfo@M31576
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldp      x21, x20, [sp], #0x20
L0026  ret
