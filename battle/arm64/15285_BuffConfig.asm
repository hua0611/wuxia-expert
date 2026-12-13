; 102701  BuffConfig::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00184
L0004  ldrb     w8, [x21, #0xbcc]
L0005  ldr      x20, [x20, #0x7b8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x7b8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbcc]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  bl       ext_00004
L0018  mov      x1, xzr
L0019  mov      x20, x0
L0020  bl       ext_00015
L0021  str      x20, [x19, #0x28]
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldp      x21, x20, [sp], #0x20
L0024  ret

; 102702  BuffConfig::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0071
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00560
L0009  cbnz     w0, L0062
L0010  ldrb     w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00557
L0014  cbnz     w0, L0062
L0015  ldrb     w1, [x20, #0x15]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00557
L0019  cbnz     w0, L0062
L0020  ldrb     w1, [x20, #0x16]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00557
L0024  cbnz     w0, L0062
L0025  ldr      w1, [x20, #0x18]
L0026  mov      x0, x19
L0027  mov      x2, xzr
L0028  bl       ext_00560
L0029  cbnz     w0, L0062
L0030  ldr      w1, [x20, #0x1c]
L0031  mov      x0, x19
L0032  mov      x2, xzr
L0033  bl       ext_00560
L0034  cbnz     w0, L0062
L0035  ldr      w1, [x20, #0x20]
L0036  mov      x0, x19
L0037  mov      x2, xzr
L0038  bl       ext_00560
L0039  cbnz     w0, L0062
L0040  ldr      w1, [x20, #0x24]
L0041  mov      x0, x19
L0042  mov      x2, xzr
L0043  bl       ext_00560
L0044  cbnz     w0, L0062
L0045  ldr      x0, [x20, #0x28]
L0046  cbz      x0, L0071
L0047  mov      w2, #1
L0048  mov      x1, x19
L0049  bl       BuffTriggleState::pack
L0050  cbnz     w0, L0062
L0051  ldr      x1, [x20, #0x30]
L0052  mov      w2, #0x80
L0053  mov      x0, x19
L0054  mov      x3, xzr
L0055  bl       ext_00555
L0056  cbnz     w0, L0062
L0057  ldrb     w1, [x20, #0x38]
L0058  mov      x0, x19
L0059  mov      x2, xzr
L0060  bl       ext_00557
L0061  cbz      w0, L0065
L0062  ldp      x19, x30, [sp, #0x10]
L0063  ldr      x20, [sp], #0x20
L0064  ret
L0065  ldr      w1, [x20, #0x3c]
L0066  mov      x0, x19
L0067  ldp      x19, x30, [sp, #0x10]
L0068  mov      x2, xzr
L0069  ldr      x20, [sp], #0x20
L0070  b        ext_00560
L0071  bl       ext_00011

; 102703  BuffConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0071
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  add      x1, x0, #0x10
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00561
L0009  cbnz     w0, L0062
L0010  add      x1, x20, #0x14
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00559
L0014  cbnz     w0, L0062
L0015  add      x1, x20, #0x15
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00559
L0019  cbnz     w0, L0062
L0020  add      x1, x20, #0x16
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00559
L0024  cbnz     w0, L0062
L0025  add      x1, x20, #0x18
L0026  mov      x0, x19
L0027  mov      x2, xzr
L0028  bl       ext_00561
L0029  cbnz     w0, L0062
L0030  add      x1, x20, #0x1c
L0031  mov      x0, x19
L0032  mov      x2, xzr
L0033  bl       ext_00561
L0034  cbnz     w0, L0062
L0035  add      x1, x20, #0x20
L0036  mov      x0, x19
L0037  mov      x2, xzr
L0038  bl       ext_00561
L0039  cbnz     w0, L0062
L0040  add      x1, x20, #0x24
L0041  mov      x0, x19
L0042  mov      x2, xzr
L0043  bl       ext_00561
L0044  cbnz     w0, L0062
L0045  ldr      x0, [x20, #0x28]
L0046  cbz      x0, L0071
L0047  mov      w2, #1
L0048  mov      x1, x19
L0049  bl       BuffTriggleState::unpack
L0050  cbnz     w0, L0062
L0051  add      x1, x20, #0x30
L0052  mov      w2, #0x80
L0053  mov      x0, x19
L0054  mov      x3, xzr
L0055  bl       ext_00556
L0056  cbnz     w0, L0062
L0057  add      x1, x20, #0x38
L0058  mov      x0, x19
L0059  mov      x2, xzr
L0060  bl       ext_00559
L0061  cbz      w0, L0065
L0062  ldp      x19, x30, [sp, #0x10]
L0063  ldr      x20, [sp], #0x20
L0064  ret
L0065  mov      x0, x19
L0066  ldp      x19, x30, [sp, #0x10]
L0067  add      x1, x20, #0x3c
L0068  mov      x2, xzr
L0069  ldr      x20, [sp], #0x20
L0070  b        ext_00561
L0071  bl       ext_00011
