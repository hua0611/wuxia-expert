; 10  ActorHelper::CheckCurrencyEnough
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_0000
L0005  adrp     x24, ext_0001
L0006  ldrb     w8, [x23, #0x865]
L0007  ldr      x24, [x24, #0xd8]
L0008  mov      x19, x3
L0009  mov      w22, w2
L0010  mov      w20, w1
L0011  mov      w21, w0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0xd8]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x23, #0x865]
L0018  ldr      x0, [x24]
L0019  bl       ext_0003
L0020  cbz      x0, L0038
L0021  ldr      x0, [x0, #0x48]
L0022  cbz      x0, L0033
L0023  and      w3, w22, #1
L0024  mov      w1, w21
L0025  mov      w2, w20
L0026  mov      x4, x19
L0027  ldp      x19, x30, [sp, #0x30]
L0028  ldp      x21, x20, [sp, #0x20]
L0029  ldp      x23, x22, [sp, #0x10]
L0030  mov      x5, xzr
L0031  ldr      x24, [sp], #0x40
L0032  b        PlayerData::CheckCurrencyEnough@M9483
L0033  ldp      x19, x30, [sp, #0x30]
L0034  ldp      x21, x20, [sp, #0x20]
L0035  ldp      x23, x22, [sp, #0x10]
L0036  ldr      x24, [sp], #0x40
L0037  ret
L0038  bl       ext_0004
