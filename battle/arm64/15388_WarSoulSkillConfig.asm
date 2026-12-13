; 102956  WarSoulSkillConfig::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00137
L0004  ldrb     w8, [x21, #0xc1f]
L0005  ldr      x20, [x20, #0x410]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x410]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xc1f]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #2
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x20]
L0020  ldr      x0, [x20]
L0021  mov      w1, #2
L0022  bl       ext_00007
L0023  str      x0, [x19, #0x30]
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldp      x21, x20, [sp], #0x20
L0026  ret

; 102957  WarSoulSkillConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0069
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0066
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00558
L0014  cbnz     w0, L0066
L0015  ldr      w1, [x20, #0x18]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00558
L0019  cbnz     w0, L0066
L0020  ldr      w1, [x20, #0x1c]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00558
L0024  cbnz     w0, L0066
L0025  mov      x21, xzr
L0026  ldr      x8, [x20, #0x20]
L0027  cbz      x8, L0069
L0028  ldr      w9, [x8, #0x18]
L0029  cmp      x21, x9
L0030  b.hs     L0070
L0031  add      x8, x8, x21, lsl #2
L0032  ldr      w1, [x8, #0x20]
L0033  mov      x0, x19
L0034  mov      x2, xzr
L0035  bl       ext_00558
L0036  cbnz     w0, L0066
L0037  add      x21, x21, #1
L0038  cmp      x21, #2
L0039  b.ne     L0026
L0040  ldr      w1, [x20, #0x28]
L0041  mov      x0, x19
L0042  mov      x2, xzr
L0043  bl       ext_00558
L0044  cbnz     w0, L0066
L0045  mov      x21, xzr
L0046  ldr      x8, [x20, #0x30]
L0047  cbz      x8, L0069
L0048  ldr      w9, [x8, #0x18]
L0049  cmp      x21, x9
L0050  b.hs     L0070
L0051  add      x8, x8, x21, lsl #2
L0052  ldr      w1, [x8, #0x20]
L0053  mov      x0, x19
L0054  mov      x2, xzr
L0055  bl       ext_00558
L0056  cbnz     w0, L0066
L0057  add      x21, x21, #1
L0058  cmp      x21, #2
L0059  b.ne     L0046
L0060  ldr      w1, [x20, #0x38]
L0061  mov      x0, x19
L0062  ldp      x19, x30, [sp, #0x10]
L0063  mov      x2, xzr
L0064  ldp      x21, x20, [sp], #0x20
L0065  b        ext_00558
L0066  ldp      x19, x30, [sp, #0x10]
L0067  ldp      x21, x20, [sp], #0x20
L0068  ret
L0069  bl       ext_00011
L0070  bl       ext_00012

; 102958  WarSoulSkillConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0074
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00373
L0010  cbnz     w0, L0070
L0011  add      x1, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x2, xzr
L0014  bl       ext_00373
L0015  cbnz     w0, L0070
L0016  add      x1, x20, #0x18
L0017  mov      x0, x19
L0018  mov      x2, xzr
L0019  bl       ext_00373
L0020  cbnz     w0, L0070
L0021  add      x1, x20, #0x1c
L0022  mov      x0, x19
L0023  mov      x2, xzr
L0024  bl       ext_00373
L0025  cbnz     w0, L0070
L0026  mov      x21, xzr
L0027  mov      w22, #0x20
L0028  ldr      x8, [x20, #0x20]
L0029  cbz      x8, L0074
L0030  ldr      w9, [x8, #0x18]
L0031  cmp      x21, x9
L0032  b.hs     L0075
L0033  add      x1, x8, x22
L0034  mov      x0, x19
L0035  mov      x2, xzr
L0036  bl       ext_00373
L0037  cbnz     w0, L0070
L0038  add      x21, x21, #1
L0039  cmp      x21, #2
L0040  add      x22, x22, #4
L0041  b.ne     L0028
L0042  add      x1, x20, #0x28
L0043  mov      x0, x19
L0044  mov      x2, xzr
L0045  bl       ext_00373
L0046  cbnz     w0, L0070
L0047  mov      x21, xzr
L0048  mov      w22, #0x20
L0049  ldr      x8, [x20, #0x30]
L0050  cbz      x8, L0074
L0051  ldr      w9, [x8, #0x18]
L0052  cmp      x21, x9
L0053  b.hs     L0075
L0054  add      x1, x8, x22
L0055  mov      x0, x19
L0056  mov      x2, xzr
L0057  bl       ext_00373
L0058  cbnz     w0, L0070
L0059  add      x21, x21, #1
L0060  cmp      x21, #2
L0061  add      x22, x22, #4
L0062  b.ne     L0049
L0063  add      x1, x20, #0x38
L0064  mov      x0, x19
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  mov      x2, xzr
L0068  ldr      x22, [sp], #0x30
L0069  b        ext_00373
L0070  ldp      x19, x30, [sp, #0x20]
L0071  ldp      x21, x20, [sp, #0x10]
L0072  ldr      x22, [sp], #0x30
L0073  ret
L0074  bl       ext_00011
L0075  bl       ext_00012
