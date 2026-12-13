; 102785  IllusionUpStarConfig::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00137
L0004  ldrb     w8, [x21, #0xbe3]
L0005  ldr      x20, [x20, #0x410]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x410]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbe3]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #2
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x18]
L0020  ldr      x0, [x20]
L0021  mov      w1, #2
L0022  bl       ext_00007
L0023  str      x0, [x19, #0x20]
L0024  ldr      x0, [x20]
L0025  mov      w1, #2
L0026  bl       ext_00007
L0027  str      x0, [x19, #0x28]
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldp      x21, x20, [sp], #0x20
L0030  ret

; 102786  IllusionUpStarConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0063
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0060
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00558
L0014  cbnz     w0, L0060
L0015  mov      x21, xzr
L0016  ldr      x8, [x20, #0x18]
L0017  cbz      x8, L0063
L0018  ldr      w9, [x8, #0x18]
L0019  cmp      x21, x9
L0020  b.hs     L0064
L0021  add      x8, x8, x21, lsl #2
L0022  ldr      w1, [x8, #0x20]
L0023  mov      x0, x19
L0024  mov      x2, xzr
L0025  bl       ext_00558
L0026  cbnz     w0, L0060
L0027  add      x21, x21, #1
L0028  cmp      x21, #2
L0029  b.ne     L0016
L0030  mov      x21, xzr
L0031  ldr      x8, [x20, #0x20]
L0032  cbz      x8, L0063
L0033  ldr      w9, [x8, #0x18]
L0034  cmp      x21, x9
L0035  b.hs     L0064
L0036  add      x8, x8, x21, lsl #2
L0037  ldr      w1, [x8, #0x20]
L0038  mov      x0, x19
L0039  mov      x2, xzr
L0040  bl       ext_00558
L0041  cbnz     w0, L0060
L0042  add      x21, x21, #1
L0043  cmp      x21, #2
L0044  b.ne     L0031
L0045  mov      x21, xzr
L0046  ldr      x8, [x20, #0x28]
L0047  cbz      x8, L0063
L0048  ldr      w9, [x8, #0x18]
L0049  cmp      x21, x9
L0050  b.hs     L0064
L0051  add      x8, x8, x21, lsl #2
L0052  ldr      w1, [x8, #0x20]
L0053  mov      x0, x19
L0054  mov      x2, xzr
L0055  bl       ext_00558
L0056  cbnz     w0, L0060
L0057  add      x21, x21, #1
L0058  cmp      x21, #2
L0059  b.ne     L0046
L0060  ldp      x19, x30, [sp, #0x10]
L0061  ldp      x21, x20, [sp], #0x20
L0062  ret
L0063  bl       ext_00011
L0064  bl       ext_00012

; 102787  IllusionUpStarConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0068
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00373
L0010  cbnz     w0, L0064
L0011  add      x1, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x2, xzr
L0014  bl       ext_00373
L0015  cbnz     w0, L0064
L0016  mov      x21, xzr
L0017  mov      w22, #0x20
L0018  ldr      x8, [x20, #0x18]
L0019  cbz      x8, L0068
L0020  ldr      w9, [x8, #0x18]
L0021  cmp      x21, x9
L0022  b.hs     L0069
L0023  add      x1, x8, x22
L0024  mov      x0, x19
L0025  mov      x2, xzr
L0026  bl       ext_00373
L0027  cbnz     w0, L0064
L0028  add      x21, x21, #1
L0029  cmp      x21, #2
L0030  add      x22, x22, #4
L0031  b.ne     L0018
L0032  mov      x21, xzr
L0033  mov      w22, #0x20
L0034  ldr      x8, [x20, #0x20]
L0035  cbz      x8, L0068
L0036  ldr      w9, [x8, #0x18]
L0037  cmp      x21, x9
L0038  b.hs     L0069
L0039  add      x1, x8, x22
L0040  mov      x0, x19
L0041  mov      x2, xzr
L0042  bl       ext_00373
L0043  cbnz     w0, L0064
L0044  add      x21, x21, #1
L0045  cmp      x21, #2
L0046  add      x22, x22, #4
L0047  b.ne     L0034
L0048  mov      x21, xzr
L0049  mov      w22, #0x20
L0050  ldr      x8, [x20, #0x28]
L0051  cbz      x8, L0068
L0052  ldr      w9, [x8, #0x18]
L0053  cmp      x21, x9
L0054  b.hs     L0069
L0055  add      x1, x8, x22
L0056  mov      x0, x19
L0057  mov      x2, xzr
L0058  bl       ext_00373
L0059  cbnz     w0, L0064
L0060  add      x21, x21, #1
L0061  cmp      x21, #2
L0062  add      x22, x22, #4
L0063  b.ne     L0050
L0064  ldp      x19, x30, [sp, #0x20]
L0065  ldp      x21, x20, [sp, #0x10]
L0066  ldr      x22, [sp], #0x30
L0067  ret
L0068  bl       ext_00011
L0069  bl       ext_00012
