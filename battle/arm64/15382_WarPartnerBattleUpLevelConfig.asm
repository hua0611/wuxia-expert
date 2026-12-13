; 102944  WarPartnerBattleUpLevelConfig::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x20, ext_00184
L0006  adrp     x22, ext_00202
L0007  ldrb     w8, [x21, #0xc1b]
L0008  ldr      x20, [x20, #0x7d0]
L0009  ldr      x22, [x22, #0x60]
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_00018
L0013  ldr      x0, [x0, #0xea8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x7d0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x60]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xc1b]
L0023  mov      x0, x19
L0024  mov      x1, xzr
L0025  bl       ext_00015
L0026  ldr      x0, [x20]
L0027  mov      w1, #4
L0028  bl       ext_00007
L0029  str      x0, [x19, #0x28]
L0030  mov      x20, x0
L0031  ldr      x0, [x22]
L0032  bl       ext_00004
L0033  mov      x1, xzr
L0034  mov      x21, x0
L0035  bl       ResAttrImpactData::.ctor
L0036  cbz      x20, L0061
L0037  adrp     x23, ext_00018
L0038  ldr      x23, [x23, #0xea8]
L0039  mov      x24, xzr
L0040  cbz      x21, L0046
L0041  ldr      x8, [x20]
L0042  mov      x0, x21
L0043  ldr      x1, [x8, #0x40]
L0044  bl       ext_00019
L0045  cbz      x0, L0072
L0046  ldr      w8, [x20, #0x18]
L0047  cmp      x24, x8
L0048  b.hs     L0071
L0049  add      x8, x20, x24, lsl #3
L0050  cmp      x24, #3
L0051  str      x21, [x8, #0x20]
L0052  b.eq     L0062
L0053  ldr      x0, [x22]
L0054  ldr      x20, [x19, #0x28]
L0055  add      x24, x24, #1
L0056  bl       ext_00004
L0057  mov      x1, xzr
L0058  mov      x21, x0
L0059  bl       ResAttrImpactData::.ctor
L0060  cbnz     x20, L0040
L0061  bl       ext_00011
L0062  ldr      x0, [x23]
L0063  mov      w1, #0xc
L0064  bl       ext_00007
L0065  str      x0, [x19, #0x30]
L0066  ldp      x19, x30, [sp, #0x30]
L0067  ldp      x21, x20, [sp, #0x20]
L0068  ldp      x23, x22, [sp, #0x10]
L0069  ldr      x24, [sp], #0x40
L0070  ret
L0071  bl       ext_00012
L0072  bl       ext_00020
L0073  mov      x1, xzr
L0074  bl       ext_00021

; 102945  WarPartnerBattleUpLevelConfig::pack(destBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0076
L0004  mov      x19, x1
L0005  ldr      w1, [x0, #0x10]
L0006  mov      x20, x0
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  mov      x21, x3
L0010  bl       ext_00560
L0011  cbnz     w0, L0072
L0012  ldr      w1, [x20, #0x14]
L0013  mov      x0, x19
L0014  mov      x2, xzr
L0015  bl       ext_00560
L0016  cbnz     w0, L0072
L0017  ldr      w1, [x20, #0x18]
L0018  mov      x0, x19
L0019  mov      x2, xzr
L0020  bl       ext_00560
L0021  cbnz     w0, L0072
L0022  ldr      w1, [x20, #0x1c]
L0023  mov      x0, x19
L0024  mov      x2, xzr
L0025  bl       ext_00558
L0026  cbnz     w0, L0072
L0027  ldr      w1, [x20, #0x20]
L0028  mov      x0, x19
L0029  mov      x2, xzr
L0030  bl       ext_00558
L0031  cbnz     w0, L0072
L0032  mov      x22, xzr
L0033  ldr      x8, [x20, #0x28]
L0034  cbz      x8, L0076
L0035  ldr      w9, [x8, #0x18]
L0036  cmp      w22, w9
L0037  b.hs     L0077
L0038  add      x8, x8, x22, lsl #3
L0039  ldr      x0, [x8, #0x20]
L0040  cbz      x0, L0076
L0041  mov      w2, #1
L0042  mov      x1, x19
L0043  mov      x3, x21
L0044  mov      x4, xzr
L0045  bl       ResAttrImpactData::pack
L0046  cbnz     w0, L0072
L0047  add      x22, x22, #1
L0048  cmp      w22, #4
L0049  b.ne     L0033
L0050  mov      x21, xzr
L0051  ldr      x8, [x20, #0x30]
L0052  cbz      x8, L0076
L0053  ldr      w9, [x8, #0x18]
L0054  cmp      x21, x9
L0055  b.hs     L0077
L0056  add      x8, x8, x21, lsl #2
L0057  ldr      w1, [x8, #0x20]
L0058  mov      x0, x19
L0059  mov      x2, xzr
L0060  bl       ext_00560
L0061  cbnz     w0, L0072
L0062  add      x21, x21, #1
L0063  cmp      x21, #0xc
L0064  b.ne     L0051
L0065  ldr      w1, [x20, #0x38]
L0066  mov      x0, x19
L0067  ldp      x19, x30, [sp, #0x20]
L0068  ldp      x21, x20, [sp, #0x10]
L0069  mov      x2, xzr
L0070  ldr      x22, [sp], #0x30
L0071  b        ext_00560
L0072  ldp      x19, x30, [sp, #0x20]
L0073  ldp      x21, x20, [sp, #0x10]
L0074  ldr      x22, [sp], #0x30
L0075  ret
L0076  bl       ext_00011
L0077  bl       ext_00012

; 102946  WarPartnerBattleUpLevelConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0077
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  mov      x21, x3
L0010  bl       ext_00561
L0011  cbnz     w0, L0073
L0012  add      x1, x20, #0x14
L0013  mov      x0, x19
L0014  mov      x2, xzr
L0015  bl       ext_00561
L0016  cbnz     w0, L0073
L0017  add      x1, x20, #0x18
L0018  mov      x0, x19
L0019  mov      x2, xzr
L0020  bl       ext_00561
L0021  cbnz     w0, L0073
L0022  add      x1, x20, #0x1c
L0023  mov      x0, x19
L0024  mov      x2, xzr
L0025  bl       ext_00373
L0026  cbnz     w0, L0073
L0027  add      x1, x20, #0x20
L0028  mov      x0, x19
L0029  mov      x2, xzr
L0030  bl       ext_00373
L0031  cbnz     w0, L0073
L0032  mov      x22, xzr
L0033  ldr      x8, [x20, #0x28]
L0034  cbz      x8, L0077
L0035  ldr      w9, [x8, #0x18]
L0036  cmp      w22, w9
L0037  b.hs     L0078
L0038  add      x8, x8, x22, lsl #3
L0039  ldr      x0, [x8, #0x20]
L0040  cbz      x0, L0077
L0041  mov      w2, #1
L0042  mov      x1, x19
L0043  mov      x3, x21
L0044  mov      x4, xzr
L0045  bl       ResAttrImpactData::unpack
L0046  cbnz     w0, L0073
L0047  add      x22, x22, #1
L0048  cmp      w22, #4
L0049  b.ne     L0033
L0050  mov      x21, xzr
L0051  mov      w22, #0x20
L0052  ldr      x8, [x20, #0x30]
L0053  cbz      x8, L0077
L0054  ldr      w9, [x8, #0x18]
L0055  cmp      x21, x9
L0056  b.hs     L0078
L0057  add      x1, x8, x22
L0058  mov      x0, x19
L0059  mov      x2, xzr
L0060  bl       ext_00561
L0061  cbnz     w0, L0073
L0062  add      x21, x21, #1
L0063  cmp      x21, #0xc
L0064  add      x22, x22, #4
L0065  b.ne     L0052
L0066  add      x1, x20, #0x38
L0067  mov      x0, x19
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldp      x21, x20, [sp, #0x10]
L0070  mov      x2, xzr
L0071  ldr      x22, [sp], #0x30
L0072  b        ext_00561
L0073  ldp      x19, x30, [sp, #0x20]
L0074  ldp      x21, x20, [sp, #0x10]
L0075  ldr      x22, [sp], #0x30
L0076  ret
L0077  bl       ext_00011
L0078  bl       ext_00012
