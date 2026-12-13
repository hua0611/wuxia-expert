; 102863  SkillRandomConfig::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00137
L0004  ldrb     w8, [x21, #0xc03]
L0005  ldr      x20, [x20, #0x410]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x410]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xc03]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #4
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x20]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  ret

; 102864  SkillRandomConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0054
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0045
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00558
L0014  cbnz     w0, L0045
L0015  ldr      w1, [x20, #0x18]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00558
L0019  cbnz     w0, L0045
L0020  mov      x21, xzr
L0021  ldr      x8, [x20, #0x20]
L0022  cbz      x8, L0054
L0023  ldr      w9, [x8, #0x18]
L0024  cmp      x21, x9
L0025  b.hs     L0055
L0026  add      x8, x8, x21, lsl #2
L0027  ldr      w1, [x8, #0x20]
L0028  mov      x0, x19
L0029  mov      x2, xzr
L0030  bl       ext_00558
L0031  cbnz     w0, L0045
L0032  add      x21, x21, #1
L0033  cmp      x21, #4
L0034  b.ne     L0021
L0035  ldr      w1, [x20, #0x28]
L0036  mov      x0, x19
L0037  mov      x2, xzr
L0038  bl       ext_00558
L0039  cbnz     w0, L0045
L0040  ldrb     w1, [x20, #0x2c]
L0041  mov      x0, x19
L0042  mov      x2, xzr
L0043  bl       ext_00557
L0044  cbz      w0, L0048
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldp      x21, x20, [sp], #0x20
L0047  ret
L0048  ldr      w1, [x20, #0x30]
L0049  mov      x0, x19
L0050  ldp      x19, x30, [sp, #0x10]
L0051  mov      x2, xzr
L0052  ldp      x21, x20, [sp], #0x20
L0053  b        ext_00558
L0054  bl       ext_00011
L0055  bl       ext_00012

; 102865  SkillRandomConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0058
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00373
L0010  cbnz     w0, L0047
L0011  add      x1, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x2, xzr
L0014  bl       ext_00373
L0015  cbnz     w0, L0047
L0016  add      x1, x20, #0x18
L0017  mov      x0, x19
L0018  mov      x2, xzr
L0019  bl       ext_00373
L0020  cbnz     w0, L0047
L0021  mov      x21, xzr
L0022  mov      w22, #0x20
L0023  ldr      x8, [x20, #0x20]
L0024  cbz      x8, L0058
L0025  ldr      w9, [x8, #0x18]
L0026  cmp      x21, x9
L0027  b.hs     L0059
L0028  add      x1, x8, x22
L0029  mov      x0, x19
L0030  mov      x2, xzr
L0031  bl       ext_00373
L0032  cbnz     w0, L0047
L0033  add      x21, x21, #1
L0034  cmp      x21, #4
L0035  add      x22, x22, #4
L0036  b.ne     L0023
L0037  add      x1, x20, #0x28
L0038  mov      x0, x19
L0039  mov      x2, xzr
L0040  bl       ext_00373
L0041  cbnz     w0, L0047
L0042  add      x1, x20, #0x2c
L0043  mov      x0, x19
L0044  mov      x2, xzr
L0045  bl       ext_00559
L0046  cbz      w0, L0051
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  ldr      x22, [sp], #0x30
L0050  ret
L0051  add      x1, x20, #0x30
L0052  mov      x0, x19
L0053  ldp      x19, x30, [sp, #0x20]
L0054  ldp      x21, x20, [sp, #0x10]
L0055  mov      x2, xzr
L0056  ldr      x22, [sp], #0x30
L0057  b        ext_00373
L0058  bl       ext_00011
L0059  bl       ext_00012
