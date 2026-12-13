; 102899  SmallGameEquipComposeConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xc0d]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xc0d]
L0012  cbz      x19, L0057
L0013  ldr      w1, [x20, #0x10]
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00560
L0017  cbnz     w0, L0044
L0018  ldr      w1, [x20, #0x14]
L0019  mov      x0, x19
L0020  mov      x2, xzr
L0021  bl       ext_00560
L0022  cbnz     w0, L0044
L0023  adrp     x21, ext_00001
L0024  ldr      x21, [x21, #0x698]
L0025  ldr      x0, [x21]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  ldr      x1, [x20, #0x18]
L0030  mov      x0, x19
L0031  mov      x2, xzr
L0032  bl       ext_00563
L0033  cbnz     w0, L0044
L0034  ldr      w1, [x20, #0x20]
L0035  mov      x0, x19
L0036  mov      x2, xzr
L0037  bl       ext_00560
L0038  cbnz     w0, L0044
L0039  ldr      w1, [x20, #0x24]
L0040  mov      x0, x19
L0041  mov      x2, xzr
L0042  bl       ext_00560
L0043  cbz      w0, L0047
L0044  ldp      x19, x30, [sp, #0x10]
L0045  ldp      x21, x20, [sp], #0x20
L0046  ret
L0047  ldr      x0, [x21]
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0051
L0050  bl       ext_00016
L0051  ldr      x1, [x20, #0x28]
L0052  mov      x0, x19
L0053  ldp      x19, x30, [sp, #0x10]
L0054  mov      x2, xzr
L0055  ldp      x21, x20, [sp], #0x20
L0056  b        ext_00563
L0057  bl       ext_00011

; 102900  SmallGameEquipComposeConfig::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x30
L0001  stp      x20, xzr, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  str      xzr, [sp, #8]
L0004  cbz      x1, L0044
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  add      x1, x0, #0x10
L0008  mov      x0, x20
L0009  mov      x2, xzr
L0010  bl       ext_00561
L0011  cbnz     w0, L0040
L0012  add      x1, x19, #0x14
L0013  mov      x0, x20
L0014  mov      x2, xzr
L0015  bl       ext_00561
L0016  cbnz     w0, L0040
L0017  add      x1, sp, #0x18
L0018  mov      x0, x20
L0019  mov      x2, xzr
L0020  bl       ext_00564
L0021  ldr      x8, [sp, #0x18]
L0022  str      x8, [x19, #0x18]
L0023  cbnz     w0, L0040
L0024  add      x1, x19, #0x20
L0025  mov      x0, x20
L0026  mov      x2, xzr
L0027  bl       ext_00561
L0028  cbnz     w0, L0040
L0029  add      x1, x19, #0x24
L0030  mov      x0, x20
L0031  mov      x2, xzr
L0032  bl       ext_00561
L0033  cbnz     w0, L0040
L0034  add      x1, sp, #8
L0035  mov      x0, x20
L0036  mov      x2, xzr
L0037  bl       ext_00564
L0038  ldr      x8, [sp, #8]
L0039  str      x8, [x19, #0x28]
L0040  ldp      x19, x30, [sp, #0x20]
L0041  ldr      x20, [sp, #0x10]
L0042  add      sp, sp, #0x30
L0043  ret
L0044  bl       ext_00011

; 102901  SmallGameEquipComposeConfig::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
