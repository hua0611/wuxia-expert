; 46441  C4Game.DrawCardHelper.<>c__DisplayClass2_0::<DoDrawCard>b__0
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0x9a8]
L0005  ldr      x21, [x21, #0xd8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xd8]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0xc60]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0004
L0015  ldr      x0, [x0, #0x1f0]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x9a8]
L0019  ldr      x0, [x21]
L0020  bl       ext_0005
L0021  cbz      x0, L0056
L0022  ldr      x8, [x19, #0x10]
L0023  cbz      x8, L0056
L0024  ldr      x0, [x0, #0x48]
L0025  cbz      x0, L0056
L0026  ldr      w2, [x19, #0x18]
L0027  ldr      w1, [x8, #0xa8]
L0028  mov      w3, #1
L0029  mov      x4, xzr
L0030  mov      x5, xzr
L0031  bl       PlayerData::CheckCurrencyEnough@M9483
L0032  tbz      w0, #0, L0053
L0033  adrp     x8, ext_0003
L0034  ldr      x8, [x8, #0xc60]
L0035  ldr      x0, [x8]
L0036  bl       ext_0006
L0037  ldr      x8, [x19, #0x10]
L0038  cbz      x8, L0056
L0039  cbz      x0, L0056
L0040  ldr      w2, [x19, #0x1c]
L0041  ldr      w1, [x8, #0x10]
L0042  mov      x3, xzr
L0043  bl       DrawCardNetMgr::DrawCardReq@M5666
L0044  mov      x0, xzr
L0045  bl       UISys::get_Mgr@M26000
L0046  cbz      x0, L0056
L0047  adrp     x8, ext_0004
L0048  ldr      x8, [x8, #0x1f0]
L0049  ldp      x19, x30, [sp, #0x10]
L0050  ldr      x1, [x8]
L0051  ldp      x21, x20, [sp], #0x20
L0052  b        ext_0007
L0053  ldp      x19, x30, [sp, #0x10]
L0054  ldp      x21, x20, [sp], #0x20
L0055  ret
L0056  bl       ext_0008
