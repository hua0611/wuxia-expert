; 102689  BootyConfig::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00018
L0004  ldrb     w8, [x21, #0xbc7]
L0005  ldr      x20, [x20, #0xea8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00018
L0009  ldr      x0, [x0, #0xea8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbc7]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #3
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x30]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  ret

; 102690  BootyConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0074
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0071
L0010  ldrb     w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00557
L0014  cbnz     w0, L0071
L0015  ldr      w1, [x20, #0x18]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00560
L0019  cbnz     w0, L0071
L0020  ldrh     w1, [x20, #0x1c]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00565
L0024  cbnz     w0, L0071
L0025  ldrh     w1, [x20, #0x1e]
L0026  mov      x0, x19
L0027  mov      x2, xzr
L0028  bl       ext_00565
L0029  cbnz     w0, L0071
L0030  ldrh     w1, [x20, #0x20]
L0031  mov      x0, x19
L0032  mov      x2, xzr
L0033  bl       ext_00565
L0034  cbnz     w0, L0071
L0035  ldrb     w1, [x20, #0x22]
L0036  mov      x0, x19
L0037  mov      x2, xzr
L0038  bl       ext_00557
L0039  cbnz     w0, L0071
L0040  ldr      w1, [x20, #0x24]
L0041  mov      x0, x19
L0042  mov      x2, xzr
L0043  bl       ext_00560
L0044  cbnz     w0, L0071
L0045  ldr      w1, [x20, #0x28]
L0046  mov      x0, x19
L0047  mov      x2, xzr
L0048  bl       ext_00560
L0049  cbnz     w0, L0071
L0050  mov      x21, xzr
L0051  ldr      x8, [x20, #0x30]
L0052  cbz      x8, L0074
L0053  ldr      w9, [x8, #0x18]
L0054  cmp      x21, x9
L0055  b.hs     L0075
L0056  add      x8, x8, x21, lsl #2
L0057  ldr      w1, [x8, #0x20]
L0058  mov      x0, x19
L0059  mov      x2, xzr
L0060  bl       ext_00560
L0061  cbnz     w0, L0071
L0062  add      x21, x21, #1
L0063  cmp      x21, #3
L0064  b.ne     L0051
L0065  ldrb     w1, [x20, #0x38]
L0066  mov      x0, x19
L0067  ldp      x19, x30, [sp, #0x10]
L0068  mov      x2, xzr
L0069  ldp      x21, x20, [sp], #0x20
L0070  b        ext_00557
L0071  ldp      x19, x30, [sp, #0x10]
L0072  ldp      x21, x20, [sp], #0x20
L0073  ret
L0074  bl       ext_00011
L0075  bl       ext_00012

; 102691  BootyConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0078
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00373
L0010  cbnz     w0, L0074
L0011  add      x1, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x2, xzr
L0014  bl       ext_00559
L0015  cbnz     w0, L0074
L0016  add      x1, x20, #0x18
L0017  mov      x0, x19
L0018  mov      x2, xzr
L0019  bl       ext_00561
L0020  cbnz     w0, L0074
L0021  add      x1, x20, #0x1c
L0022  mov      x0, x19
L0023  mov      x2, xzr
L0024  bl       ext_00566
L0025  cbnz     w0, L0074
L0026  add      x1, x20, #0x1e
L0027  mov      x0, x19
L0028  mov      x2, xzr
L0029  bl       ext_00566
L0030  cbnz     w0, L0074
L0031  add      x1, x20, #0x20
L0032  mov      x0, x19
L0033  mov      x2, xzr
L0034  bl       ext_00566
L0035  cbnz     w0, L0074
L0036  add      x1, x20, #0x22
L0037  mov      x0, x19
L0038  mov      x2, xzr
L0039  bl       ext_00559
L0040  cbnz     w0, L0074
L0041  add      x1, x20, #0x24
L0042  mov      x0, x19
L0043  mov      x2, xzr
L0044  bl       ext_00561
L0045  cbnz     w0, L0074
L0046  add      x1, x20, #0x28
L0047  mov      x0, x19
L0048  mov      x2, xzr
L0049  bl       ext_00561
L0050  cbnz     w0, L0074
L0051  mov      x21, xzr
L0052  mov      w22, #0x20
L0053  ldr      x8, [x20, #0x30]
L0054  cbz      x8, L0078
L0055  ldr      w9, [x8, #0x18]
L0056  cmp      x21, x9
L0057  b.hs     L0079
L0058  add      x1, x8, x22
L0059  mov      x0, x19
L0060  mov      x2, xzr
L0061  bl       ext_00561
L0062  cbnz     w0, L0074
L0063  add      x21, x21, #1
L0064  cmp      x21, #3
L0065  add      x22, x22, #4
L0066  b.ne     L0053
L0067  add      x1, x20, #0x38
L0068  mov      x0, x19
L0069  ldp      x19, x30, [sp, #0x20]
L0070  ldp      x21, x20, [sp, #0x10]
L0071  mov      x2, xzr
L0072  ldr      x22, [sp], #0x30
L0073  b        ext_00559
L0074  ldp      x19, x30, [sp, #0x20]
L0075  ldp      x21, x20, [sp, #0x10]
L0076  ldr      x22, [sp], #0x30
L0077  ret
L0078  bl       ext_00011
L0079  bl       ext_00012
