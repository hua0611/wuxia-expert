; 100986  EntityDebuger::FindDebugCmpt(cmptName)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x890]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xa70]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xa78]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x890]
L0016  ldr      x0, [x20, #0x10]
L0017  cbz      x0, L0050
L0018  adrp     x22, ext_00191
L0019  ldr      x22, [x22, #0xa78]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0037
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0050
L0028  ldr      x0, [x0, #0x10]
L0029  mov      x1, x19
L0030  mov      x2, xzr
L0031  bl       ext_00366
L0032  tbnz     w0, #0, L0042
L0033  ldr      x0, [x20, #0x10]
L0034  add      w21, w21, #1
L0035  cbnz     x0, L0021
L0036  b        L0050
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  mov      x0, xzr
L0040  ldr      x22, [sp], #0x30
L0041  ret
L0042  ldr      x0, [x20, #0x10]
L0043  cbz      x0, L0050
L0044  ldr      x2, [x22]
L0045  mov      w1, w21
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  ldr      x22, [sp], #0x30
L0049  b        ext_00039
L0050  bl       ext_00011
