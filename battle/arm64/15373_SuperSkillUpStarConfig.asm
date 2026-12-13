; 102917  SuperSkillUpStarConfig::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00018
L0004  ldrb     w8, [x21, #0xc12]
L0005  ldr      x20, [x20, #0xea8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00018
L0009  ldr      x0, [x0, #0xea8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xc12]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #3
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x28]
L0020  ldr      x0, [x20]
L0021  mov      w1, #3
L0022  bl       ext_00007
L0023  str      x0, [x19, #0x30]
L0024  ldr      x0, [x20]
L0025  mov      w1, #2
L0026  bl       ext_00007
L0027  str      x0, [x19, #0x38]
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldp      x21, x20, [sp], #0x20
L0030  ret

; 102918  SuperSkillUpStarConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0083
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0080
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00558
L0014  cbnz     w0, L0080
L0015  ldr      w1, [x20, #0x18]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00558
L0019  cbnz     w0, L0080
L0020  ldrb     w1, [x20, #0x1c]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00557
L0024  cbnz     w0, L0080
L0025  ldr      w1, [x20, #0x20]
L0026  mov      x0, x19
L0027  mov      x2, xzr
L0028  bl       ext_00558
L0029  cbnz     w0, L0080
L0030  ldr      w1, [x20, #0x24]
L0031  mov      x0, x19
L0032  mov      x2, xzr
L0033  bl       ext_00558
L0034  cbnz     w0, L0080
L0035  mov      x21, xzr
L0036  ldr      x8, [x20, #0x28]
L0037  cbz      x8, L0083
L0038  ldr      w9, [x8, #0x18]
L0039  cmp      x21, x9
L0040  b.hs     L0084
L0041  add      x8, x8, x21, lsl #2
L0042  ldr      w1, [x8, #0x20]
L0043  mov      x0, x19
L0044  mov      x2, xzr
L0045  bl       ext_00560
L0046  cbnz     w0, L0080
L0047  add      x21, x21, #1
L0048  cmp      x21, #3
L0049  b.ne     L0036
L0050  mov      x21, xzr
L0051  ldr      x8, [x20, #0x30]
L0052  cbz      x8, L0083
L0053  ldr      w9, [x8, #0x18]
L0054  cmp      x21, x9
L0055  b.hs     L0084
L0056  add      x8, x8, x21, lsl #2
L0057  ldr      w1, [x8, #0x20]
L0058  mov      x0, x19
L0059  mov      x2, xzr
L0060  bl       ext_00560
L0061  cbnz     w0, L0080
L0062  add      x21, x21, #1
L0063  cmp      x21, #3
L0064  b.ne     L0051
L0065  mov      x21, xzr
L0066  ldr      x8, [x20, #0x38]
L0067  cbz      x8, L0083
L0068  ldr      w9, [x8, #0x18]
L0069  cmp      x21, x9
L0070  b.hs     L0084
L0071  add      x8, x8, x21, lsl #2
L0072  ldr      w1, [x8, #0x20]
L0073  mov      x0, x19
L0074  mov      x2, xzr
L0075  bl       ext_00560
L0076  cbnz     w0, L0080
L0077  add      x21, x21, #1
L0078  cmp      x21, #2
L0079  b.ne     L0066
L0080  ldp      x19, x30, [sp, #0x10]
L0081  ldp      x21, x20, [sp], #0x20
L0082  ret
L0083  bl       ext_00011
L0084  bl       ext_00012

; 102919  SuperSkillUpStarConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0088
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00373
L0010  cbnz     w0, L0084
L0011  add      x1, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x2, xzr
L0014  bl       ext_00373
L0015  cbnz     w0, L0084
L0016  add      x1, x20, #0x18
L0017  mov      x0, x19
L0018  mov      x2, xzr
L0019  bl       ext_00373
L0020  cbnz     w0, L0084
L0021  add      x1, x20, #0x1c
L0022  mov      x0, x19
L0023  mov      x2, xzr
L0024  bl       ext_00559
L0025  cbnz     w0, L0084
L0026  add      x1, x20, #0x20
L0027  mov      x0, x19
L0028  mov      x2, xzr
L0029  bl       ext_00373
L0030  cbnz     w0, L0084
L0031  add      x1, x20, #0x24
L0032  mov      x0, x19
L0033  mov      x2, xzr
L0034  bl       ext_00373
L0035  cbnz     w0, L0084
L0036  mov      x21, xzr
L0037  mov      w22, #0x20
L0038  ldr      x8, [x20, #0x28]
L0039  cbz      x8, L0088
L0040  ldr      w9, [x8, #0x18]
L0041  cmp      x21, x9
L0042  b.hs     L0089
L0043  add      x1, x8, x22
L0044  mov      x0, x19
L0045  mov      x2, xzr
L0046  bl       ext_00561
L0047  cbnz     w0, L0084
L0048  add      x21, x21, #1
L0049  cmp      x21, #3
L0050  add      x22, x22, #4
L0051  b.ne     L0038
L0052  mov      x21, xzr
L0053  mov      w22, #0x20
L0054  ldr      x8, [x20, #0x30]
L0055  cbz      x8, L0088
L0056  ldr      w9, [x8, #0x18]
L0057  cmp      x21, x9
L0058  b.hs     L0089
L0059  add      x1, x8, x22
L0060  mov      x0, x19
L0061  mov      x2, xzr
L0062  bl       ext_00561
L0063  cbnz     w0, L0084
L0064  add      x21, x21, #1
L0065  cmp      x21, #3
L0066  add      x22, x22, #4
L0067  b.ne     L0054
L0068  mov      x21, xzr
L0069  mov      w22, #0x20
L0070  ldr      x8, [x20, #0x38]
L0071  cbz      x8, L0088
L0072  ldr      w9, [x8, #0x18]
L0073  cmp      x21, x9
L0074  b.hs     L0089
L0075  add      x1, x8, x22
L0076  mov      x0, x19
L0077  mov      x2, xzr
L0078  bl       ext_00561
L0079  cbnz     w0, L0084
L0080  add      x21, x21, #1
L0081  cmp      x21, #2
L0082  add      x22, x22, #4
L0083  b.ne     L0070
L0084  ldp      x19, x30, [sp, #0x20]
L0085  ldp      x21, x20, [sp, #0x10]
L0086  ldr      x22, [sp], #0x30
L0087  ret
L0088  bl       ext_00011
L0089  bl       ext_00012
