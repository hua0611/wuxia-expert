; 102878  SeasonPveItemFuncConfig::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  adrp     x21, ext_00018
L0005  adrp     x20, ext_00184
L0006  adrp     x22, ext_00202
L0007  ldrb     w8, [x23, #0xc07]
L0008  ldr      x21, [x21, #0xea8]
L0009  ldr      x20, [x20, #0x7d0]
L0010  ldr      x22, [x22, #0x60]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00018
L0014  ldr      x0, [x0, #0xea8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x7d0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x60]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x23, #0xc07]
L0024  mov      x0, x19
L0025  mov      x1, xzr
L0026  bl       ext_00015
L0027  ldr      x0, [x21]
L0028  mov      w1, #2
L0029  bl       ext_00007
L0030  str      x0, [x19, #0x20]
L0031  ldr      x0, [x20]
L0032  mov      w1, #2
L0033  bl       ext_00007
L0034  str      x0, [x19, #0x28]
L0035  mov      x20, x0
L0036  ldr      x0, [x22]
L0037  bl       ext_00004
L0038  mov      x1, xzr
L0039  mov      x21, x0
L0040  bl       ResAttrImpactData::.ctor
L0041  cbz      x20, L0064
L0042  mov      x23, xzr
L0043  cbz      x21, L0049
L0044  ldr      x8, [x20]
L0045  mov      x0, x21
L0046  ldr      x1, [x8, #0x40]
L0047  bl       ext_00019
L0048  cbz      x0, L0070
L0049  ldr      w8, [x20, #0x18]
L0050  cmp      x23, x8
L0051  b.hs     L0069
L0052  add      x8, x20, x23, lsl #3
L0053  cmp      x23, #1
L0054  str      x21, [x8, #0x20]
L0055  b.eq     L0065
L0056  ldr      x0, [x22]
L0057  ldr      x20, [x19, #0x28]
L0058  add      x23, x23, #1
L0059  bl       ext_00004
L0060  mov      x1, xzr
L0061  mov      x21, x0
L0062  bl       ResAttrImpactData::.ctor
L0063  cbnz     x20, L0043
L0064  bl       ext_00011
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  ldp      x23, x22, [sp], #0x30
L0068  ret
L0069  bl       ext_00012
L0070  bl       ext_00020
L0071  mov      x1, xzr
L0072  bl       ext_00021

; 102879  SeasonPveItemFuncConfig::pack(destBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0059
L0004  mov      x20, x1
L0005  ldr      w1, [x0, #0x10]
L0006  mov      x21, x0
L0007  mov      x0, x20
L0008  mov      x2, xzr
L0009  mov      x19, x3
L0010  bl       ext_00560
L0011  cbnz     w0, L0055
L0012  ldr      w1, [x21, #0x14]
L0013  mov      x0, x20
L0014  mov      x2, xzr
L0015  bl       ext_00560
L0016  cbnz     w0, L0055
L0017  ldrb     w1, [x21, #0x18]
L0018  mov      x0, x20
L0019  mov      x2, xzr
L0020  bl       ext_00557
L0021  cbnz     w0, L0055
L0022  mov      x22, xzr
L0023  ldr      x8, [x21, #0x20]
L0024  cbz      x8, L0059
L0025  ldr      w9, [x8, #0x18]
L0026  cmp      x22, x9
L0027  b.hs     L0060
L0028  add      x8, x8, x22, lsl #2
L0029  ldr      w1, [x8, #0x20]
L0030  mov      x0, x20
L0031  mov      x2, xzr
L0032  bl       ext_00560
L0033  cbnz     w0, L0055
L0034  add      x22, x22, #1
L0035  cmp      x22, #2
L0036  b.ne     L0023
L0037  mov      x22, xzr
L0038  ldr      x8, [x21, #0x28]
L0039  cbz      x8, L0059
L0040  ldr      w9, [x8, #0x18]
L0041  cmp      w22, w9
L0042  b.hs     L0060
L0043  add      x8, x8, x22, lsl #3
L0044  ldr      x0, [x8, #0x20]
L0045  cbz      x0, L0059
L0046  mov      w2, #1
L0047  mov      x1, x20
L0048  mov      x3, x19
L0049  mov      x4, xzr
L0050  bl       ResAttrImpactData::pack
L0051  cbnz     w0, L0055
L0052  add      x22, x22, #1
L0053  cmp      w22, #2
L0054  b.ne     L0038
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  ldr      x22, [sp], #0x30
L0058  ret
L0059  bl       ext_00011
L0060  bl       ext_00012

; 102880  SeasonPveItemFuncConfig::unpack(srcBuf, cutVer, stack)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0060
L0004  mov      x20, x1
L0005  mov      x21, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x20
L0008  mov      x2, xzr
L0009  mov      x19, x3
L0010  bl       ext_00561
L0011  cbnz     w0, L0056
L0012  add      x1, x21, #0x14
L0013  mov      x0, x20
L0014  mov      x2, xzr
L0015  bl       ext_00561
L0016  cbnz     w0, L0056
L0017  add      x1, x21, #0x18
L0018  mov      x0, x20
L0019  mov      x2, xzr
L0020  bl       ext_00559
L0021  cbnz     w0, L0056
L0022  mov      x22, xzr
L0023  mov      w23, #0x20
L0024  ldr      x8, [x21, #0x20]
L0025  cbz      x8, L0060
L0026  ldr      w9, [x8, #0x18]
L0027  cmp      x22, x9
L0028  b.hs     L0061
L0029  add      x1, x8, x23
L0030  mov      x0, x20
L0031  mov      x2, xzr
L0032  bl       ext_00561
L0033  cbnz     w0, L0056
L0034  add      x22, x22, #1
L0035  cmp      x22, #2
L0036  add      x23, x23, #4
L0037  b.ne     L0024
L0038  mov      x22, xzr
L0039  ldr      x8, [x21, #0x28]
L0040  cbz      x8, L0060
L0041  ldr      w9, [x8, #0x18]
L0042  cmp      w22, w9
L0043  b.hs     L0061
L0044  add      x8, x8, x22, lsl #3
L0045  ldr      x0, [x8, #0x20]
L0046  cbz      x0, L0060
L0047  mov      w2, #1
L0048  mov      x1, x20
L0049  mov      x3, x19
L0050  mov      x4, xzr
L0051  bl       ResAttrImpactData::unpack
L0052  cbnz     w0, L0056
L0053  add      x22, x22, #1
L0054  cmp      w22, #2
L0055  b.ne     L0039
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  ldp      x23, x22, [sp], #0x30
L0059  ret
L0060  bl       ext_00011
L0061  bl       ext_00012
