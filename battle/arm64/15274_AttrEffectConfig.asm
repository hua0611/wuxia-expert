; 102686  AttrEffectConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xbc6]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xbc6]
L0012  cbz      x19, L0070
L0013  ldr      w1, [x20, #0x10]
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00560
L0017  cbnz     w0, L0061
L0018  adrp     x21, ext_00001
L0019  ldr      x21, [x21, #0x698]
L0020  ldr      x0, [x21]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  ldr      x1, [x20, #0x18]
L0025  mov      x0, x19
L0026  mov      x2, xzr
L0027  bl       ext_00563
L0028  cbnz     w0, L0061
L0029  ldr      x0, [x21]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  ldr      x1, [x20, #0x20]
L0034  mov      x0, x19
L0035  mov      x2, xzr
L0036  bl       ext_00563
L0037  cbnz     w0, L0061
L0038  ldr      x0, [x21]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_00016
L0042  ldr      x1, [x20, #0x28]
L0043  mov      x0, x19
L0044  mov      x2, xzr
L0045  bl       ext_00563
L0046  cbnz     w0, L0061
L0047  ldr      x0, [x21]
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0051
L0050  bl       ext_00016
L0051  ldr      x1, [x20, #0x30]
L0052  mov      x0, x19
L0053  mov      x2, xzr
L0054  bl       ext_00563
L0055  cbnz     w0, L0061
L0056  ldr      w1, [x20, #0x38]
L0057  mov      x0, x19
L0058  mov      x2, xzr
L0059  bl       ext_00560
L0060  cbz      w0, L0064
L0061  ldp      x19, x30, [sp, #0x10]
L0062  ldp      x21, x20, [sp], #0x20
L0063  ret
L0064  ldr      w1, [x20, #0x3c]
L0065  mov      x0, x19
L0066  ldp      x19, x30, [sp, #0x10]
L0067  mov      x2, xzr
L0068  ldp      x21, x20, [sp], #0x20
L0069  b        ext_00560
L0070  bl       ext_00011

; 102687  AttrEffectConfig::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x40
L0001  stp      x20, xzr, [sp, #0x20]
L0002  stp      x19, x30, [sp, #0x30]
L0003  stp      xzr, xzr, [sp, #0x10]
L0004  str      xzr, [sp, #8]
L0005  cbz      x1, L0054
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  add      x1, x0, #0x10
L0009  mov      x0, x19
L0010  mov      x2, xzr
L0011  bl       ext_00561
L0012  cbnz     w0, L0050
L0013  add      x1, sp, #0x28
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00564
L0017  ldr      x8, [sp, #0x28]
L0018  str      x8, [x20, #0x18]
L0019  cbnz     w0, L0050
L0020  add      x1, sp, #0x18
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00564
L0024  ldr      x8, [sp, #0x18]
L0025  str      x8, [x20, #0x20]
L0026  cbnz     w0, L0050
L0027  add      x1, sp, #0x10
L0028  mov      x0, x19
L0029  mov      x2, xzr
L0030  bl       ext_00564
L0031  ldr      x8, [sp, #0x10]
L0032  str      x8, [x20, #0x28]
L0033  cbnz     w0, L0050
L0034  add      x1, sp, #8
L0035  mov      x0, x19
L0036  mov      x2, xzr
L0037  bl       ext_00564
L0038  ldr      x8, [sp, #8]
L0039  str      x8, [x20, #0x30]
L0040  cbnz     w0, L0050
L0041  add      x1, x20, #0x38
L0042  mov      x0, x19
L0043  mov      x2, xzr
L0044  bl       ext_00561
L0045  cbnz     w0, L0050
L0046  add      x1, x20, #0x3c
L0047  mov      x0, x19
L0048  mov      x2, xzr
L0049  bl       ext_00561
L0050  ldp      x19, x30, [sp, #0x30]
L0051  ldr      x20, [sp, #0x20]
L0052  add      sp, sp, #0x40
L0053  ret
L0054  bl       ext_00011

; 102688  AttrEffectConfig::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
