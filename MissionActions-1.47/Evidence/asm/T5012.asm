; 43455  C4Game.OneKeyRetrivePage.<>c::<OnClickRuleBtn>b__9_0
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x19, ext_0001
L0004  ldrb     w8, [x20, #0x93]
L0005  ldr      x19, [x19, #0x5e0]
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x9d0]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x5e0]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x9d8]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0x640]
L0018  bl       ext_0002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x93]
L0021  ldr      x0, [x19]
L0022  adrp     x20, ext_0001
L0023  adrp     x19, ext_0001
L0024  ldr      w8, [x0, #0xe0]
L0025  ldr      x20, [x20, #0x9d0]
L0026  ldr      x19, [x19, #0x640]
L0027  cbnz     w8, L0029
L0028  bl       ext_0003
L0029  ldr      x0, [x20]
L0030  bl       ext_0004
L0031  ldr      x8, [x19]
L0032  mov      x19, x0
L0033  mov      x0, x8
L0034  bl       ext_0005
L0035  cbz      x0, L0070
L0036  mov      w1, #0x32ec
L0037  movk     w1, #0x141, lsl #16
L0038  mov      x2, xzr
L0039  bl       TextConfigMgr::GetText@M19652
L0040  cbz      x19, L0070
L0041  adrp     x10, ext_0001
L0042  ldr      x8, [x19]
L0043  ldr      x10, [x10, #0x9d8]
L0044  mov      x20, x0
L0045  ldrh     w9, [x8, #0x12e]
L0046  ldr      x1, [x10]
L0047  cbz      x9, L0056
L0048  ldr      x10, [x8, #0xb0]
L0049  add      x10, x10, #8
L0050  ldur     x11, [x10, #-8]
L0051  cmp      x11, x1
L0052  b.eq     L0060
L0053  subs     x9, x9, #1
L0054  add      x10, x10, #0x10
L0055  b.ne     L0050
L0056  mov      w2, #0x20
L0057  mov      x0, x19
L0058  bl       ext_0006
L0059  b        L0064
L0060  ldr      w9, [x10]
L0061  add      w9, w9, #0x20
L0062  add      x8, x8, w9, sxtw #4
L0063  add      x0, x8, #0x138
L0064  ldp      x3, x2, [x0]
L0065  mov      x0, x19
L0066  ldp      x19, x30, [sp, #0x10]
L0067  mov      x1, x20
L0068  ldr      x20, [sp], #0x20
L0069  br       x3
L0070  bl       ext_0007
