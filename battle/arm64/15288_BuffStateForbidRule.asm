; 102710  BuffStateForbidRule::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0064
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00560
L0009  cbnz     w0, L0055
L0010  ldrb     w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00557
L0014  cbnz     w0, L0055
L0015  ldrb     w1, [x20, #0x15]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00557
L0019  cbnz     w0, L0055
L0020  ldrb     w1, [x20, #0x16]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00557
L0024  cbnz     w0, L0055
L0025  ldrb     w1, [x20, #0x17]
L0026  mov      x0, x19
L0027  mov      x2, xzr
L0028  bl       ext_00557
L0029  cbnz     w0, L0055
L0030  ldrb     w1, [x20, #0x18]
L0031  mov      x0, x19
L0032  mov      x2, xzr
L0033  bl       ext_00557
L0034  cbnz     w0, L0055
L0035  ldrb     w1, [x20, #0x19]
L0036  mov      x0, x19
L0037  mov      x2, xzr
L0038  bl       ext_00557
L0039  cbnz     w0, L0055
L0040  ldrb     w1, [x20, #0x1a]
L0041  mov      x0, x19
L0042  mov      x2, xzr
L0043  bl       ext_00557
L0044  cbnz     w0, L0055
L0045  ldrb     w1, [x20, #0x1b]
L0046  mov      x0, x19
L0047  mov      x2, xzr
L0048  bl       ext_00557
L0049  cbnz     w0, L0055
L0050  ldrb     w1, [x20, #0x1c]
L0051  mov      x0, x19
L0052  mov      x2, xzr
L0053  bl       ext_00557
L0054  cbz      w0, L0058
L0055  ldp      x19, x30, [sp, #0x10]
L0056  ldr      x20, [sp], #0x20
L0057  ret
L0058  ldrb     w1, [x20, #0x1d]
L0059  mov      x0, x19
L0060  ldp      x19, x30, [sp, #0x10]
L0061  mov      x2, xzr
L0062  ldr      x20, [sp], #0x20
L0063  b        ext_00557
L0064  bl       ext_00011

; 102711  BuffStateForbidRule::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0064
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  add      x1, x0, #0x10
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00561
L0009  cbnz     w0, L0055
L0010  add      x1, x20, #0x14
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00559
L0014  cbnz     w0, L0055
L0015  add      x1, x20, #0x15
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00559
L0019  cbnz     w0, L0055
L0020  add      x1, x20, #0x16
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00559
L0024  cbnz     w0, L0055
L0025  add      x1, x20, #0x17
L0026  mov      x0, x19
L0027  mov      x2, xzr
L0028  bl       ext_00559
L0029  cbnz     w0, L0055
L0030  add      x1, x20, #0x18
L0031  mov      x0, x19
L0032  mov      x2, xzr
L0033  bl       ext_00559
L0034  cbnz     w0, L0055
L0035  add      x1, x20, #0x19
L0036  mov      x0, x19
L0037  mov      x2, xzr
L0038  bl       ext_00559
L0039  cbnz     w0, L0055
L0040  add      x1, x20, #0x1a
L0041  mov      x0, x19
L0042  mov      x2, xzr
L0043  bl       ext_00559
L0044  cbnz     w0, L0055
L0045  add      x1, x20, #0x1b
L0046  mov      x0, x19
L0047  mov      x2, xzr
L0048  bl       ext_00559
L0049  cbnz     w0, L0055
L0050  add      x1, x20, #0x1c
L0051  mov      x0, x19
L0052  mov      x2, xzr
L0053  bl       ext_00559
L0054  cbz      w0, L0058
L0055  ldp      x19, x30, [sp, #0x10]
L0056  ldr      x20, [sp], #0x20
L0057  ret
L0058  mov      x0, x19
L0059  ldp      x19, x30, [sp, #0x10]
L0060  add      x1, x20, #0x1d
L0061  mov      x2, xzr
L0062  ldr      x20, [sp], #0x20
L0063  b        ext_00559
L0064  bl       ext_00011

; 102712  BuffStateForbidRule::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
