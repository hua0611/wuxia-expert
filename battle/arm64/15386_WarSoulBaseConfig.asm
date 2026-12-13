; 102950  WarSoulBaseConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xc1d]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xc1d]
L0012  cbz      x19, L0100
L0013  ldr      w1, [x20, #0x10]
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00558
L0017  cbnz     w0, L0091
L0018  ldr      w1, [x20, #0x14]
L0019  mov      x0, x19
L0020  mov      x2, xzr
L0021  bl       ext_00558
L0022  cbnz     w0, L0091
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
L0033  cbnz     w0, L0091
L0034  ldr      x0, [x21]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0038
L0037  bl       ext_00016
L0038  ldr      x1, [x20, #0x20]
L0039  mov      x0, x19
L0040  mov      x2, xzr
L0041  bl       ext_00563
L0042  cbnz     w0, L0091
L0043  ldr      x0, [x21]
L0044  ldr      w8, [x0, #0xe0]
L0045  cbnz     w8, L0047
L0046  bl       ext_00016
L0047  ldr      x1, [x20, #0x28]
L0048  mov      x0, x19
L0049  mov      x2, xzr
L0050  bl       ext_00563
L0051  cbnz     w0, L0091
L0052  ldr      x0, [x21]
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0056
L0055  bl       ext_00016
L0056  ldr      x1, [x20, #0x30]
L0057  mov      x0, x19
L0058  mov      x2, xzr
L0059  bl       ext_00563
L0060  cbnz     w0, L0091
L0061  ldr      w1, [x20, #0x38]
L0062  mov      x0, x19
L0063  mov      x2, xzr
L0064  bl       ext_00560
L0065  cbnz     w0, L0091
L0066  ldr      w1, [x20, #0x3c]
L0067  mov      x0, x19
L0068  mov      x2, xzr
L0069  bl       ext_00560
L0070  cbnz     w0, L0091
L0071  ldrb     w1, [x20, #0x40]
L0072  mov      x0, x19
L0073  mov      x2, xzr
L0074  bl       ext_00557
L0075  cbnz     w0, L0091
L0076  ldr      w1, [x20, #0x44]
L0077  mov      x0, x19
L0078  mov      x2, xzr
L0079  bl       ext_00558
L0080  cbnz     w0, L0091
L0081  ldr      w1, [x20, #0x48]
L0082  mov      x0, x19
L0083  mov      x2, xzr
L0084  bl       ext_00558
L0085  cbnz     w0, L0091
L0086  ldr      w1, [x20, #0x4c]
L0087  mov      x0, x19
L0088  mov      x2, xzr
L0089  bl       ext_00558
L0090  cbz      w0, L0094
L0091  ldp      x19, x30, [sp, #0x10]
L0092  ldp      x21, x20, [sp], #0x20
L0093  ret
L0094  ldr      w1, [x20, #0x50]
L0095  mov      x0, x19
L0096  ldp      x19, x30, [sp, #0x10]
L0097  mov      x2, xzr
L0098  ldp      x21, x20, [sp], #0x20
L0099  b        ext_00558
L0100  bl       ext_00011

; 102951  WarSoulBaseConfig::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x40
L0001  stp      x20, xzr, [sp, #0x20]
L0002  stp      x19, x30, [sp, #0x30]
L0003  stp      xzr, xzr, [sp, #0x10]
L0004  str      xzr, [sp, #8]
L0005  cbz      x1, L0084
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  add      x1, x0, #0x10
L0009  mov      x0, x19
L0010  mov      x2, xzr
L0011  bl       ext_00373
L0012  cbnz     w0, L0080
L0013  add      x1, x20, #0x14
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00373
L0017  cbnz     w0, L0080
L0018  add      x1, sp, #0x28
L0019  mov      x0, x19
L0020  mov      x2, xzr
L0021  bl       ext_00564
L0022  ldr      x8, [sp, #0x28]
L0023  str      x8, [x20, #0x18]
L0024  cbnz     w0, L0080
L0025  add      x1, sp, #0x18
L0026  mov      x0, x19
L0027  mov      x2, xzr
L0028  bl       ext_00564
L0029  ldr      x8, [sp, #0x18]
L0030  str      x8, [x20, #0x20]
L0031  cbnz     w0, L0080
L0032  add      x1, sp, #0x10
L0033  mov      x0, x19
L0034  mov      x2, xzr
L0035  bl       ext_00564
L0036  ldr      x8, [sp, #0x10]
L0037  str      x8, [x20, #0x28]
L0038  cbnz     w0, L0080
L0039  add      x1, sp, #8
L0040  mov      x0, x19
L0041  mov      x2, xzr
L0042  bl       ext_00564
L0043  ldr      x8, [sp, #8]
L0044  str      x8, [x20, #0x30]
L0045  cbnz     w0, L0080
L0046  add      x1, x20, #0x38
L0047  mov      x0, x19
L0048  mov      x2, xzr
L0049  bl       ext_00561
L0050  cbnz     w0, L0080
L0051  add      x1, x20, #0x3c
L0052  mov      x0, x19
L0053  mov      x2, xzr
L0054  bl       ext_00561
L0055  cbnz     w0, L0080
L0056  add      x1, x20, #0x40
L0057  mov      x0, x19
L0058  mov      x2, xzr
L0059  bl       ext_00559
L0060  cbnz     w0, L0080
L0061  add      x1, x20, #0x44
L0062  mov      x0, x19
L0063  mov      x2, xzr
L0064  bl       ext_00373
L0065  cbnz     w0, L0080
L0066  add      x1, x20, #0x48
L0067  mov      x0, x19
L0068  mov      x2, xzr
L0069  bl       ext_00373
L0070  cbnz     w0, L0080
L0071  add      x1, x20, #0x4c
L0072  mov      x0, x19
L0073  mov      x2, xzr
L0074  bl       ext_00373
L0075  cbnz     w0, L0080
L0076  add      x1, x20, #0x50
L0077  mov      x0, x19
L0078  mov      x2, xzr
L0079  bl       ext_00373
L0080  ldp      x19, x30, [sp, #0x30]
L0081  ldr      x20, [sp, #0x20]
L0082  add      sp, sp, #0x40
L0083  ret
L0084  bl       ext_00011

; 102952  WarSoulBaseConfig::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
