; 5163  C4Game.LadderPriceCfgMgr::GetLadderPriceCfg
L0000  sub      sp, sp, #0x40
L0001  str      x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_0000
L0005  ldrb     w8, [x22, #0x2b4]
L0006  mov      w20, w2
L0007  mov      w19, w1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0xe98]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0x608]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0x2b4]
L0018  str      xzr, [sp, #8]
L0019  str      wzr, [sp, #0x1c]
L0020  ldr      x0, [x21, #0x18]
L0021  cbz      x0, L0049
L0022  adrp     x8, ext_0001
L0023  ldr      x8, [x8, #0xe98]
L0024  add      x2, sp, #0x1c
L0025  mov      w1, w19
L0026  ldr      x3, [x8]
L0027  bl       ext_0004
L0028  str      xzr, [sp, #8]
L0029  ldr      x8, [x21, #0x10]
L0030  ldr      w9, [sp, #0x1c]
L0031  cbz      x8, L0049
L0032  adrp     x10, ext_0003
L0033  ldr      x10, [x10, #0x608]
L0034  cmp      w9, w20
L0035  add      x3, sp, #8
L0036  mov      w1, w19
L0037  ldr      x5, [x10]
L0038  cset     w10, lt
L0039  tst      w0, w10
L0040  csel     w2, w9, w20, ne
L0041  mov      x0, x8
L0042  mov      w4, wzr
L0043  bl       ext_0005
L0044  ldp      x0, x22, [sp, #8]
L0045  ldp      x19, x30, [sp, #0x30]
L0046  ldp      x21, x20, [sp, #0x20]
L0047  add      sp, sp, #0x40
L0048  ret
L0049  bl       ext_0006
