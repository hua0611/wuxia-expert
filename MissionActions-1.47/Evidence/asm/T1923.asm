; 19375  C4Game.ProtoUtil::GetAwardItemByIdx
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_0000
L0005  ldrb     w8, [x22, #0x74e]
L0006  mov      w21, w2
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x520]
L0012  bl       ext_0002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0x74e]
L0015  mov      x0, xzr
L0016  cbz      x20, L0053
L0017  cmp      w19, #0x1f
L0018  b.gt     L0053
L0019  ldr      x22, [x20, #0x18]
L0020  cbz      x22, L0059
L0021  ldr      w8, [x22, #0x18]
L0022  cmp      w8, w19
L0023  b.ls     L0058
L0024  sxtw     x23, w19
L0025  add      x24, x22, x23, lsl #3
L0026  ldr      x8, [x24, #0x20]!
L0027  cbnz     x8, L0048
L0028  tbz      w21, #0, L0048
L0029  adrp     x8, ext_0001
L0030  ldr      x8, [x8, #0x520]
L0031  ldr      x0, [x8]
L0032  bl       ext_0003
L0033  mov      x1, xzr
L0034  mov      x21, x0
L0035  bl       ext_0004
L0036  cbz      x21, L0042
L0037  ldr      x8, [x22]
L0038  mov      x0, x21
L0039  ldr      x1, [x8, #0x40]
L0040  bl       ext_0005
L0041  cbz      x0, L0060
L0042  ldr      w8, [x22, #0x18]
L0043  cmp      w8, w19
L0044  b.ls     L0058
L0045  str      x21, [x24]
L0046  ldr      x22, [x20, #0x18]
L0047  cbz      x22, L0059
L0048  ldr      w8, [x22, #0x18]
L0049  cmp      w8, w19
L0050  b.ls     L0058
L0051  add      x8, x22, x23, lsl #3
L0052  ldr      x0, [x8, #0x20]
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x21, x20, [sp, #0x20]
L0055  ldp      x23, x22, [sp, #0x10]
L0056  ldr      x24, [sp], #0x40
L0057  ret
L0058  bl       ext_0006
L0059  bl       ext_0007
L0060  bl       ext_0008
L0061  mov      x1, xzr
L0062  bl       ext_0009
