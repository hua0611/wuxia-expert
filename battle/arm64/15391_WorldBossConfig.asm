; 102965  WorldBossConfig::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0054
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00560
L0009  cbnz     w0, L0045
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00560
L0014  cbnz     w0, L0045
L0015  ldr      w1, [x20, #0x18]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00560
L0019  cbnz     w0, L0045
L0020  ldr      w1, [x20, #0x1c]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00560
L0024  cbnz     w0, L0045
L0025  ldr      w1, [x20, #0x20]
L0026  mov      x0, x19
L0027  mov      x2, xzr
L0028  bl       ext_00560
L0029  cbnz     w0, L0045
L0030  ldr      w1, [x20, #0x24]
L0031  mov      x0, x19
L0032  mov      x2, xzr
L0033  bl       ext_00560
L0034  cbnz     w0, L0045
L0035  ldr      w1, [x20, #0x28]
L0036  mov      x0, x19
L0037  mov      x2, xzr
L0038  bl       ext_00560
L0039  cbnz     w0, L0045
L0040  ldr      w1, [x20, #0x2c]
L0041  mov      x0, x19
L0042  mov      x2, xzr
L0043  bl       ext_00560
L0044  cbz      w0, L0048
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldr      x20, [sp], #0x20
L0047  ret
L0048  ldr      w1, [x20, #0x30]
L0049  mov      x0, x19
L0050  ldp      x19, x30, [sp, #0x10]
L0051  mov      x2, xzr
L0052  ldr      x20, [sp], #0x20
L0053  b        ext_00560
L0054  bl       ext_00011

; 102966  WorldBossConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0054
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  add      x1, x0, #0x10
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00561
L0009  cbnz     w0, L0045
L0010  add      x1, x20, #0x14
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00561
L0014  cbnz     w0, L0045
L0015  add      x1, x20, #0x18
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00561
L0019  cbnz     w0, L0045
L0020  add      x1, x20, #0x1c
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00561
L0024  cbnz     w0, L0045
L0025  add      x1, x20, #0x20
L0026  mov      x0, x19
L0027  mov      x2, xzr
L0028  bl       ext_00561
L0029  cbnz     w0, L0045
L0030  add      x1, x20, #0x24
L0031  mov      x0, x19
L0032  mov      x2, xzr
L0033  bl       ext_00561
L0034  cbnz     w0, L0045
L0035  add      x1, x20, #0x28
L0036  mov      x0, x19
L0037  mov      x2, xzr
L0038  bl       ext_00561
L0039  cbnz     w0, L0045
L0040  add      x1, x20, #0x2c
L0041  mov      x0, x19
L0042  mov      x2, xzr
L0043  bl       ext_00561
L0044  cbz      w0, L0048
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldr      x20, [sp], #0x20
L0047  ret
L0048  mov      x0, x19
L0049  ldp      x19, x30, [sp, #0x10]
L0050  add      x1, x20, #0x30
L0051  mov      x2, xzr
L0052  ldr      x20, [sp], #0x20
L0053  b        ext_00561
L0054  bl       ext_00011

; 102967  WorldBossConfig::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
