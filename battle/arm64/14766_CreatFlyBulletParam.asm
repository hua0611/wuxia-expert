; 99578  CreatFlyBulletParam::CreateParam(_elem, limit)
L0000  sub      sp, sp, #0xb0
L0001  str      x24, [sp, #0x70]
L0002  stp      x23, x22, [sp, #0x80]
L0003  stp      x21, x20, [sp, #0x90]
L0004  stp      x19, x30, [sp, #0xa0]
L0005  mrs      x22, tpidr_el0
L0006  mov      x19, x8
L0007  ldr      x8, [x22, #0x28]
L0008  adrp     x24, ext_00000
L0009  adrp     x23, ext_00001
L0010  mov      x20, x1
L0011  str      x8, [sp, #0x68]
L0012  ldrb     w8, [x24, #0xef1]
L0013  ldr      x23, [x23, #0x688]
L0014  mov      x21, x0
L0015  tbnz     w8, #0, L0024
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x688]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x24, #0xef1]
L0024  ldr      x0, [x23]
L0025  stp      xzr, xzr, [sp, #0x30]
L0026  stp      xzr, xzr, [sp, #0x40]
L0027  stp      xzr, xzr, [sp, #0x10]
L0028  str      xzr, [sp, #0x20]
L0029  stp      xzr, xzr, [sp, #0x50]
L0030  stur     xzr, [sp, #0x5f]
L0031  str      wzr, [sp, #8]
L0032  stur     wzr, [sp, #0xb]
L0033  adrp     x24, ext_00001
L0034  ldr      w8, [x0, #0xe0]
L0035  ldr      x24, [x24, #0x698]
L0036  cbnz     w8, L0039
L0037  bl       ext_00016
L0038  ldr      x0, [x23]
L0039  ldr      x8, [x0, #0xb8]
L0040  ldr      x0, [x24]
L0041  ldr      x9, [x8, #0xf0]
L0042  ldr      q0, [x8, #0xe0]
L0043  str      x9, [sp, #0x40]
L0044  str      q0, [sp, #0x30]
L0045  ldr      x9, [x8, #0xf0]
L0046  ldr      q0, [x8, #0xe0]
L0047  str      x9, [sp, #0x20]
L0048  str      q0, [sp, #0x10]
L0049  ldr      x9, [x8, #0xf0]
L0050  ldr      q0, [x8, #0xe0]
L0051  stur     x9, [sp, #0x5f]
L0052  stur     q0, [sp, #0x4f]
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0057
L0055  bl       ext_00016
L0056  ldr      x0, [x24]
L0057  ldr      x8, [x0, #0xb8]
L0058  ldr      x9, [sp, #0x40]
L0059  ldr      q0, [sp, #0x30]
L0060  ldr      q1, [sp, #0x10]
L0061  ldr      x8, [x8, #0x18]
L0062  str      x9, [x19, #0x18]
L0063  mov      w9, #1
L0064  strb     w9, [x19, #0x78]
L0065  ldur     w9, [sp, #0xb]
L0066  ldr      x10, [sp, #0x20]
L0067  stur     q0, [x19, #8]
L0068  ldur     q0, [sp, #0x48]
L0069  str      q1, [x19, #0x20]
L0070  ldur     q1, [sp, #0x57]
L0071  str      w9, [x19, #0x7c]
L0072  ldr      w9, [sp, #8]
L0073  str      x21, [x19]
L0074  str      x10, [x19, #0x30]
L0075  strb     wzr, [x19, #0x38]
L0076  stur     q1, [x19, #0x48]
L0077  stur     q0, [x19, #0x39]
L0078  stur     w9, [x19, #0x79]
L0079  stp      x20, xzr, [x19, #0x80]
L0080  stp      xzr, x8, [x19, #0x58]
L0081  stp      x8, xzr, [x19, #0x68]
L0082  ldr      x8, [x22, #0x28]
L0083  ldr      x9, [sp, #0x68]
L0084  cmp      x8, x9
L0085  b.ne     L0092
L0086  ldp      x19, x30, [sp, #0xa0]
L0087  ldp      x21, x20, [sp, #0x90]
L0088  ldp      x23, x22, [sp, #0x80]
L0089  ldr      x24, [sp, #0x70]
L0090  add      sp, sp, #0xb0
L0091  ret
L0092  bl       ext_00158
