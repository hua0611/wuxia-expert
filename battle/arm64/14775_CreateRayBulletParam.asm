; 99665  CreateRayBulletParam::CreateParam(flyParam)
L0000  stp      x28, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  sub      sp, sp, #0x1e0
L0005  mrs      x21, tpidr_el0
L0006  ldr      x9, [x21, #0x28]
L0007  add      x22, sp, #0x128
L0008  mov      x19, x0
L0009  mov      w2, #0x90
L0010  str      x9, [sp, #0x1d8]
L0011  stp      xzr, xzr, [sp, #0x1b8]
L0012  stur     xzr, [x22, #0xa7]
L0013  str      xzr, [sp, #0x1c8]
L0014  ldr      x23, [x0]
L0015  add      x0, sp, #0x128
L0016  mov      x1, x19
L0017  mov      x20, x8
L0018  bl       ext_00159
L0019  add      x0, sp, #0x98
L0020  mov      w2, #0x90
L0021  mov      x1, x19
L0022  bl       ext_00159
L0023  ldrb     w8, [x19, #0x38]
L0024  add      x0, sp, #8
L0025  mov      w2, #0x90
L0026  mov      x1, x19
L0027  and      w24, w8, #1
L0028  bl       ext_00159
L0029  ldur     q0, [sp, #0x48]
L0030  ldr      x8, [sp, #0x58]
L0031  ldr      x9, [sp, #0x140]
L0032  ldur     q1, [x22, #8]
L0033  stur     q0, [x22, #0x97]
L0034  ldur     q0, [sp, #0xb8]
L0035  stur     x8, [x22, #0xa7]
L0036  ldr      x8, [x19, #0x58]
L0037  ldrb     w10, [x19, #0x88]
L0038  str      x9, [x20, #0x18]
L0039  add      x9, sp, #0xb9
L0040  ldr      x11, [sp, #0xc8]
L0041  stur     q1, [x20, #8]
L0042  str      q0, [x20, #0x20]
L0043  ldur     q0, [x22, #0x9f]
L0044  ldur     q1, [x9, #0xff]
L0045  and      w9, w10, #1
L0046  str      x23, [x20]
L0047  str      x11, [x20, #0x30]
L0048  strb     w24, [x20, #0x38]
L0049  stur     wzr, [x20, #0x61]
L0050  str      wzr, [x20, #0x64]
L0051  stur     q1, [x20, #0x39]
L0052  stur     q0, [x20, #0x48]
L0053  str      x8, [x20, #0x58]
L0054  strb     w9, [x20, #0x60]
L0055  ldr      x8, [x21, #0x28]
L0056  ldr      x9, [sp, #0x1d8]
L0057  cmp      x8, x9
L0058  b.ne     L0065
L0059  add      sp, sp, #0x1e0
L0060  ldp      x19, x30, [sp, #0x30]
L0061  ldp      x21, x20, [sp, #0x20]
L0062  ldp      x23, x22, [sp, #0x10]
L0063  ldp      x28, x24, [sp], #0x40
L0064  ret
L0065  bl       ext_00158
