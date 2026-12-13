; 99641  CreatLightChainBulletParam::CreateParam(elemData)
L0000  sub      sp, sp, #0x50
L0001  str      x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  mov      x19, x8
L0007  ldrb     w8, [x22, #0xf22]
L0008  ldr      x21, [x21, #0x688]
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x688]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xf22]
L0019  ldr      x0, [x21]
L0020  stp      xzr, xzr, [sp, #8]
L0021  str      xzr, [sp]
L0022  str      wzr, [sp, #0x28]
L0023  stur     wzr, [sp, #0x2b]
L0024  adrp     x22, ext_00001
L0025  ldr      w8, [x0, #0xe0]
L0026  ldr      x22, [x22, #0x698]
L0027  cbnz     w8, L0030
L0028  bl       ext_00016
L0029  ldr      x0, [x21]
L0030  ldr      x8, [x0, #0xb8]
L0031  ldr      x0, [x22]
L0032  ldr      x9, [x8, #0x48]
L0033  ldur     q0, [x8, #0x38]
L0034  str      x9, [sp, #0x10]
L0035  str      q0, [sp]
L0036  ldr      w8, [x0, #0xe0]
L0037  cbnz     w8, L0040
L0038  bl       ext_00016
L0039  ldr      x0, [x22]
L0040  ldr      x8, [x0, #0xb8]
L0041  ldr      q0, [sp]
L0042  ldr      x9, [sp, #0x10]
L0043  ldr      w10, [sp, #0x28]
L0044  ldur     w11, [sp, #0x2b]
L0045  ldr      x8, [x8, #0x18]
L0046  str      x20, [x19]
L0047  stur     q0, [x19, #8]
L0048  stp      x9, xzr, [x19, #0x18]
L0049  strb     wzr, [x19, #0x38]
L0050  str      w11, [x19, #0x3c]
L0051  stp      xzr, x8, [x19, #0x28]
L0052  stur     w10, [x19, #0x39]
L0053  ldp      x19, x30, [sp, #0x40]
L0054  ldp      x21, x20, [sp, #0x30]
L0055  ldr      x22, [sp, #0x20]
L0056  add      sp, sp, #0x50
L0057  ret
