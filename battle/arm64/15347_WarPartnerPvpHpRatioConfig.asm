; 102857  WarPartnerPvpHpRatioConfig::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  adrp     x20, ext_00018
L0006  ldrb     w8, [x22, #0xc00]
L0007  ldr      x21, [x21, #0x750]
L0008  ldr      x20, [x20, #0xea8]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x750]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00018
L0015  ldr      x0, [x0, #0xea8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xc00]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       ext_00015
L0022  ldr      x0, [x21]
L0023  mov      w1, #5
L0024  bl       ext_00007
L0025  str      x0, [x19, #0x20]
L0026  ldr      x0, [x20]
L0027  mov      w1, #8
L0028  bl       ext_00007
L0029  str      x0, [x19, #0x28]
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  ldr      x22, [sp], #0x30
L0033  ret

; 102858  WarPartnerPvpHpRatioConfig::pack(destBuf, cutVer, stack)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xc01]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xc01]
L0013  cbz      x19, L0069
L0014  ldrb     w1, [x20, #0x10]
L0015  mov      x0, x19
L0016  mov      x2, xzr
L0017  bl       ext_00557
L0018  cbnz     w0, L0065
L0019  ldr      w1, [x20, #0x14]
L0020  mov      x0, x19
L0021  mov      x2, xzr
L0022  bl       ext_00560
L0023  cbnz     w0, L0065
L0024  ldr      w1, [x20, #0x18]
L0025  mov      x0, x19
L0026  mov      x2, xzr
L0027  bl       ext_00560
L0028  cbnz     w0, L0065
L0029  adrp     x22, ext_00001
L0030  ldr      x22, [x22, #0x698]
L0031  mov      x21, xzr
L0032  ldr      x23, [x20, #0x20]
L0033  cbz      x23, L0069
L0034  ldr      x0, [x22]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0038
L0037  bl       ext_00016
L0038  ldr      w8, [x23, #0x18]
L0039  cmp      x21, x8
L0040  b.hs     L0070
L0041  add      x8, x23, x21, lsl #3
L0042  ldr      x1, [x8, #0x20]
L0043  mov      x0, x19
L0044  mov      x2, xzr
L0045  bl       ext_00563
L0046  cbnz     w0, L0065
L0047  add      x21, x21, #1
L0048  cmp      x21, #5
L0049  b.ne     L0032
L0050  mov      x21, xzr
L0051  ldr      x8, [x20, #0x28]
L0052  cbz      x8, L0069
L0053  ldr      w9, [x8, #0x18]
L0054  cmp      x21, x9
L0055  b.hs     L0070
L0056  add      x8, x8, x21, lsl #2
L0057  ldr      w1, [x8, #0x20]
L0058  mov      x0, x19
L0059  mov      x2, xzr
L0060  bl       ext_00560
L0061  cbnz     w0, L0065
L0062  add      x21, x21, #1
L0063  cmp      x21, #8
L0064  b.ne     L0051
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  ldp      x23, x22, [sp], #0x30
L0068  ret
L0069  bl       ext_00011
L0070  bl       ext_00012

; 102859  WarPartnerPvpHpRatioConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  str      xzr, [sp, #8]
L0004  cbz      x1, L0059
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  add      x1, x0, #0x10
L0008  mov      x0, x19
L0009  mov      x2, xzr
L0010  bl       ext_00559
L0011  cbnz     w0, L0055
L0012  add      x1, x20, #0x14
L0013  mov      x0, x19
L0014  mov      x2, xzr
L0015  bl       ext_00561
L0016  cbnz     w0, L0055
L0017  add      x1, x20, #0x18
L0018  mov      x0, x19
L0019  mov      x2, xzr
L0020  bl       ext_00561
L0021  cbnz     w0, L0055
L0022  mov      x21, xzr
L0023  add      x1, sp, #8
L0024  mov      x0, x19
L0025  mov      x2, xzr
L0026  bl       ext_00564
L0027  ldr      x8, [x20, #0x20]
L0028  cbz      x8, L0059
L0029  ldr      w9, [x8, #0x18]
L0030  cmp      x21, x9
L0031  b.hs     L0060
L0032  ldr      x9, [sp, #8]
L0033  add      x8, x8, x21, lsl #3
L0034  str      x9, [x8, #0x20]
L0035  cbnz     w0, L0055
L0036  add      x21, x21, #1
L0037  cmp      x21, #5
L0038  b.ne     L0023
L0039  mov      x21, xzr
L0040  mov      w22, #0x20
L0041  ldr      x8, [x20, #0x28]
L0042  cbz      x8, L0059
L0043  ldr      w9, [x8, #0x18]
L0044  cmp      x21, x9
L0045  b.hs     L0060
L0046  add      x1, x8, x22
L0047  mov      x0, x19
L0048  mov      x2, xzr
L0049  bl       ext_00561
L0050  cbnz     w0, L0055
L0051  add      x21, x21, #1
L0052  cmp      x21, #8
L0053  add      x22, x22, #4
L0054  b.ne     L0041
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  ldr      x22, [sp], #0x30
L0058  ret
L0059  bl       ext_00011
L0060  bl       ext_00012
