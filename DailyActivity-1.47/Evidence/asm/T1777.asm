; 18207  C4Game.IWelfareUI_Gen::ShowSuperWelfareNewUI
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x22, #0x496]
L0006  ldr      x21, [x21, #0x948]
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0xc48]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x948]
L0015  bl       ext_0003
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0x496]
L0018  ldr      x0, [x21]
L0019  ldr      x20, [x20, #0x10]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_0004
L0023  cbz      x20, L0036
L0024  ldr      x8, [x21]
L0025  adrp     x9, ext_0002
L0026  mov      x0, x20
L0027  mov      w2, w19
L0028  ldr      x8, [x8, #0xb8]
L0029  ldr      x9, [x9, #0xc48]
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  ldr      w1, [x8, #0x58]
L0033  ldr      x3, [x9]
L0034  ldr      x22, [sp], #0x30
L0035  b        ext_0005
L0036  bl       ext_0006
