; 102881  SFEMysticGoldCollectionConfig::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00018
L0004  ldrb     w8, [x21, #0xc08]
L0005  ldr      x20, [x20, #0xea8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00018
L0009  ldr      x0, [x0, #0xea8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xc08]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #8
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x28]
L0020  ldr      x0, [x20]
L0021  mov      w1, #2
L0022  bl       ext_00007
L0023  str      x0, [x19, #0x30]
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldp      x21, x20, [sp], #0x20
L0026  ret

; 102882  SFEMysticGoldCollectionConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xc09]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xc09]
L0012  cbz      x19, L0076
L0013  ldr      w1, [x20, #0x10]
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00560
L0017  cbnz     w0, L0073
L0018  ldr      w1, [x20, #0x14]
L0019  mov      x0, x19
L0020  mov      x2, xzr
L0021  bl       ext_00560
L0022  cbnz     w0, L0073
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
L0033  cbnz     w0, L0073
L0034  ldr      x0, [x21]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0038
L0037  bl       ext_00016
L0038  ldr      x1, [x20, #0x20]
L0039  mov      x0, x19
L0040  mov      x2, xzr
L0041  bl       ext_00563
L0042  cbnz     w0, L0073
L0043  mov      x21, xzr
L0044  ldr      x8, [x20, #0x28]
L0045  cbz      x8, L0076
L0046  ldr      w9, [x8, #0x18]
L0047  cmp      x21, x9
L0048  b.hs     L0077
L0049  add      x8, x8, x21, lsl #2
L0050  ldr      w1, [x8, #0x20]
L0051  mov      x0, x19
L0052  mov      x2, xzr
L0053  bl       ext_00560
L0054  cbnz     w0, L0073
L0055  add      x21, x21, #1
L0056  cmp      x21, #8
L0057  b.ne     L0044
L0058  mov      x21, xzr
L0059  ldr      x8, [x20, #0x30]
L0060  cbz      x8, L0076
L0061  ldr      w9, [x8, #0x18]
L0062  cmp      x21, x9
L0063  b.hs     L0077
L0064  add      x8, x8, x21, lsl #2
L0065  ldr      w1, [x8, #0x20]
L0066  mov      x0, x19
L0067  mov      x2, xzr
L0068  bl       ext_00560
L0069  cbnz     w0, L0073
L0070  add      x21, x21, #1
L0071  cmp      x21, #2
L0072  b.ne     L0059
L0073  ldp      x19, x30, [sp, #0x10]
L0074  ldp      x21, x20, [sp], #0x20
L0075  ret
L0076  bl       ext_00011
L0077  bl       ext_00012

; 102883  SFEMysticGoldCollectionConfig::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x40
L0001  stp      x22, xzr, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  str      xzr, [sp, #8]
L0005  cbz      x1, L0069
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  add      x1, x0, #0x10
L0009  mov      x0, x19
L0010  mov      x2, xzr
L0011  bl       ext_00561
L0012  cbnz     w0, L0064
L0013  add      x1, x20, #0x14
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00561
L0017  cbnz     w0, L0064
L0018  add      x1, sp, #0x18
L0019  mov      x0, x19
L0020  mov      x2, xzr
L0021  bl       ext_00564
L0022  ldr      x8, [sp, #0x18]
L0023  str      x8, [x20, #0x18]
L0024  cbnz     w0, L0064
L0025  add      x1, sp, #8
L0026  mov      x0, x19
L0027  mov      x2, xzr
L0028  bl       ext_00564
L0029  ldr      x8, [sp, #8]
L0030  str      x8, [x20, #0x20]
L0031  cbnz     w0, L0064
L0032  mov      x21, xzr
L0033  mov      w22, #0x20
L0034  ldr      x8, [x20, #0x28]
L0035  cbz      x8, L0069
L0036  ldr      w9, [x8, #0x18]
L0037  cmp      x21, x9
L0038  b.hs     L0070
L0039  add      x1, x8, x22
L0040  mov      x0, x19
L0041  mov      x2, xzr
L0042  bl       ext_00561
L0043  cbnz     w0, L0064
L0044  add      x21, x21, #1
L0045  cmp      x21, #8
L0046  add      x22, x22, #4
L0047  b.ne     L0034
L0048  mov      x21, xzr
L0049  mov      w22, #0x20
L0050  ldr      x8, [x20, #0x30]
L0051  cbz      x8, L0069
L0052  ldr      w9, [x8, #0x18]
L0053  cmp      x21, x9
L0054  b.hs     L0070
L0055  add      x1, x8, x22
L0056  mov      x0, x19
L0057  mov      x2, xzr
L0058  bl       ext_00561
L0059  cbnz     w0, L0064
L0060  add      x21, x21, #1
L0061  cmp      x21, #2
L0062  add      x22, x22, #4
L0063  b.ne     L0050
L0064  ldp      x19, x30, [sp, #0x30]
L0065  ldp      x21, x20, [sp, #0x20]
L0066  ldr      x22, [sp, #0x10]
L0067  add      sp, sp, #0x40
L0068  ret
L0069  bl       ext_00011
L0070  bl       ext_00012
