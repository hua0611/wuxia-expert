; 102938  WarPartnerBaseConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xc18]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xc18]
L0012  cbz      x19, L0062
L0013  ldr      w1, [x20, #0x10]
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00560
L0017  cbnz     w0, L0049
L0018  ldr      w1, [x20, #0x14]
L0019  mov      x0, x19
L0020  mov      x2, xzr
L0021  bl       ext_00560
L0022  cbnz     w0, L0049
L0023  ldr      w1, [x20, #0x18]
L0024  mov      x0, x19
L0025  mov      x2, xzr
L0026  bl       ext_00560
L0027  cbnz     w0, L0049
L0028  ldr      w1, [x20, #0x1c]
L0029  mov      x0, x19
L0030  mov      x2, xzr
L0031  bl       ext_00558
L0032  cbnz     w0, L0049
L0033  ldr      w1, [x20, #0x20]
L0034  mov      x0, x19
L0035  mov      x2, xzr
L0036  bl       ext_00558
L0037  cbnz     w0, L0049
L0038  adrp     x21, ext_00001
L0039  ldr      x21, [x21, #0x698]
L0040  ldr      x0, [x21]
L0041  ldr      w8, [x0, #0xe0]
L0042  cbnz     w8, L0044
L0043  bl       ext_00016
L0044  ldr      x1, [x20, #0x28]
L0045  mov      x0, x19
L0046  mov      x2, xzr
L0047  bl       ext_00563
L0048  cbz      w0, L0052
L0049  ldp      x19, x30, [sp, #0x10]
L0050  ldp      x21, x20, [sp], #0x20
L0051  ret
L0052  ldr      x0, [x21]
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0056
L0055  bl       ext_00016
L0056  ldr      x1, [x20, #0x30]
L0057  mov      x0, x19
L0058  ldp      x19, x30, [sp, #0x10]
L0059  mov      x2, xzr
L0060  ldp      x21, x20, [sp], #0x20
L0061  b        ext_00563
L0062  bl       ext_00011

; 102939  WarPartnerBaseConfig::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x30
L0001  stp      x20, xzr, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  str      xzr, [sp, #8]
L0004  cbz      x1, L0049
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  add      x1, x0, #0x10
L0008  mov      x0, x20
L0009  mov      x2, xzr
L0010  bl       ext_00561
L0011  cbnz     w0, L0045
L0012  add      x1, x19, #0x14
L0013  mov      x0, x20
L0014  mov      x2, xzr
L0015  bl       ext_00561
L0016  cbnz     w0, L0045
L0017  add      x1, x19, #0x18
L0018  mov      x0, x20
L0019  mov      x2, xzr
L0020  bl       ext_00561
L0021  cbnz     w0, L0045
L0022  add      x1, x19, #0x1c
L0023  mov      x0, x20
L0024  mov      x2, xzr
L0025  bl       ext_00373
L0026  cbnz     w0, L0045
L0027  add      x1, x19, #0x20
L0028  mov      x0, x20
L0029  mov      x2, xzr
L0030  bl       ext_00373
L0031  cbnz     w0, L0045
L0032  add      x1, sp, #0x18
L0033  mov      x0, x20
L0034  mov      x2, xzr
L0035  bl       ext_00564
L0036  ldr      x8, [sp, #0x18]
L0037  str      x8, [x19, #0x28]
L0038  cbnz     w0, L0045
L0039  add      x1, sp, #8
L0040  mov      x0, x20
L0041  mov      x2, xzr
L0042  bl       ext_00564
L0043  ldr      x8, [sp, #8]
L0044  str      x8, [x19, #0x30]
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldr      x20, [sp, #0x10]
L0047  add      sp, sp, #0x30
L0048  ret
L0049  bl       ext_00011

; 102940  WarPartnerBaseConfig::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
