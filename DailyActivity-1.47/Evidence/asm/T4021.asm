; 35919  C4Game.GameMainUIController.<>c__DisplayClass2_0::<ShowGameMainUI>b__0
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x21, #0xaf1]
L0005  ldr      x20, [x20, #0x5e0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x9d0]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x5e0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x9d8]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xaf1]
L0019  ldr      x0, [x20]
L0020  adrp     x20, ext_0001
L0021  ldr      w8, [x0, #0xe0]
L0022  ldr      x20, [x20, #0x9d0]
L0023  cbnz     w8, L0025
L0024  bl       ext_0003
L0025  ldr      x0, [x20]
L0026  bl       ext_0004
L0027  cbz      x0, L0065
L0028  adrp     x10, ext_0001
L0029  ldr      x8, [x0]
L0030  ldr      x10, [x10, #0x9d8]
L0031  mov      x20, x0
L0032  ldrh     w9, [x8, #0x12e]
L0033  ldr      x1, [x10]
L0034  cbz      x9, L0043
L0035  ldr      x10, [x8, #0xb0]
L0036  add      x10, x10, #8
L0037  ldur     x11, [x10, #-8]
L0038  cmp      x11, x1
L0039  b.eq     L0047
L0040  subs     x9, x9, #1
L0041  add      x10, x10, #0x10
L0042  b.ne     L0037
L0043  mov      w2, #8
L0044  mov      x0, x20
L0045  bl       ext_0005
L0046  b        L0051
L0047  ldr      w9, [x10]
L0048  add      w9, w9, #8
L0049  add      x8, x8, w9, sxtw #4
L0050  add      x0, x8, #0x138
L0051  ldp      x8, x1, [x0]
L0052  mov      x0, x20
L0053  blr      x8
L0054  ldr      x8, [x19, #0x10]
L0055  cbz      x8, L0062
L0056  ldr      x2, [x8, #0x18]
L0057  ldr      x0, [x8, #0x40]
L0058  ldr      x1, [x8, #0x28]
L0059  ldp      x19, x30, [sp, #0x10]
L0060  ldp      x21, x20, [sp], #0x20
L0061  br       x2
L0062  ldp      x19, x30, [sp, #0x10]
L0063  ldp      x21, x20, [sp], #0x20
L0064  ret
L0065  bl       ext_0006
