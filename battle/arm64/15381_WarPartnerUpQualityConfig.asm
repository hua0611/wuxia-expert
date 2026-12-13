; 102941  WarPartnerUpQualityConfig::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00137
L0006  adrp     x21, ext_00018
L0007  adrp     x20, ext_00184
L0008  adrp     x22, ext_00202
L0009  ldrb     w8, [x24, #0xc19]
L0010  ldr      x23, [x23, #0x410]
L0011  ldr      x21, [x21, #0xea8]
L0012  ldr      x20, [x20, #0x7d0]
L0013  ldr      x22, [x22, #0x60]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00018
L0017  ldr      x0, [x0, #0xea8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x7d0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x60]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00137
L0026  ldr      x0, [x0, #0x410]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x24, #0xc19]
L0030  mov      x0, x19
L0031  mov      x1, xzr
L0032  bl       ext_00015
L0033  ldr      x0, [x23]
L0034  mov      w1, #2
L0035  bl       ext_00007
L0036  str      x0, [x19, #0x20]
L0037  ldr      x0, [x21]
L0038  mov      w1, #6
L0039  bl       ext_00007
L0040  str      x0, [x19, #0x28]
L0041  ldr      x0, [x20]
L0042  mov      w1, #4
L0043  bl       ext_00007
L0044  str      x0, [x19, #0x38]
L0045  mov      x20, x0
L0046  ldr      x0, [x22]
L0047  bl       ext_00004
L0048  mov      x1, xzr
L0049  mov      x21, x0
L0050  bl       ResAttrImpactData::.ctor
L0051  cbz      x20, L0074
L0052  mov      x23, xzr
L0053  cbz      x21, L0059
L0054  ldr      x8, [x20]
L0055  mov      x0, x21
L0056  ldr      x1, [x8, #0x40]
L0057  bl       ext_00019
L0058  cbz      x0, L0081
L0059  ldr      w8, [x20, #0x18]
L0060  cmp      x23, x8
L0061  b.hs     L0080
L0062  add      x8, x20, x23, lsl #3
L0063  cmp      x23, #3
L0064  str      x21, [x8, #0x20]
L0065  b.eq     L0075
L0066  ldr      x0, [x22]
L0067  ldr      x20, [x19, #0x38]
L0068  add      x23, x23, #1
L0069  bl       ext_00004
L0070  mov      x1, xzr
L0071  mov      x21, x0
L0072  bl       ResAttrImpactData::.ctor
L0073  cbnz     x20, L0053
L0074  bl       ext_00011
L0075  ldp      x19, x30, [sp, #0x30]
L0076  ldp      x21, x20, [sp, #0x20]
L0077  ldp      x23, x22, [sp, #0x10]
L0078  ldr      x24, [sp], #0x40
L0079  ret
L0080  bl       ext_00012
L0081  bl       ext_00020
L0082  mov      x1, xzr
L0083  bl       ext_00021

; 102942  WarPartnerUpQualityConfig::pack(destBuf, cutVer, stack)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xc1a]
L0005  mov      x19, x3
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xc1a]
L0014  cbz      x20, L0093
L0015  ldr      w1, [x21, #0x10]
L0016  mov      x0, x20
L0017  mov      x2, xzr
L0018  bl       ext_00560
L0019  cbnz     w0, L0089
L0020  ldr      w1, [x21, #0x14]
L0021  mov      x0, x20
L0022  mov      x2, xzr
L0023  bl       ext_00560
L0024  cbnz     w0, L0089
L0025  ldr      w1, [x21, #0x18]
L0026  mov      x0, x20
L0027  mov      x2, xzr
L0028  bl       ext_00560
L0029  cbnz     w0, L0089
L0030  adrp     x22, ext_00001
L0031  ldr      x22, [x22, #0x698]
L0032  mov      x23, xzr
L0033  ldr      x8, [x21, #0x20]
L0034  cbz      x8, L0093
L0035  ldr      w9, [x8, #0x18]
L0036  cmp      x23, x9
L0037  b.hs     L0094
L0038  add      x8, x8, x23, lsl #2
L0039  ldr      w1, [x8, #0x20]
L0040  mov      x0, x20
L0041  mov      x2, xzr
L0042  bl       ext_00558
L0043  cbnz     w0, L0089
L0044  add      x23, x23, #1
L0045  cmp      x23, #2
L0046  b.ne     L0033
L0047  mov      x23, xzr
L0048  ldr      x8, [x21, #0x28]
L0049  cbz      x8, L0093
L0050  ldr      w9, [x8, #0x18]
L0051  cmp      x23, x9
L0052  b.hs     L0094
L0053  add      x8, x8, x23, lsl #2
L0054  ldr      w1, [x8, #0x20]
L0055  mov      x0, x20
L0056  mov      x2, xzr
L0057  bl       ext_00560
L0058  cbnz     w0, L0089
L0059  add      x23, x23, #1
L0060  cmp      x23, #6
L0061  b.ne     L0048
L0062  ldr      x0, [x22]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0066
L0065  bl       ext_00016
L0066  ldr      x1, [x21, #0x30]
L0067  mov      x0, x20
L0068  mov      x2, xzr
L0069  bl       ext_00563
L0070  cbnz     w0, L0089
L0071  mov      x22, xzr
L0072  ldr      x8, [x21, #0x38]
L0073  cbz      x8, L0093
L0074  ldr      w9, [x8, #0x18]
L0075  cmp      w22, w9
L0076  b.hs     L0094
L0077  add      x8, x8, x22, lsl #3
L0078  ldr      x0, [x8, #0x20]
L0079  cbz      x0, L0093
L0080  mov      w2, #1
L0081  mov      x1, x20
L0082  mov      x3, x19
L0083  mov      x4, xzr
L0084  bl       ResAttrImpactData::pack
L0085  cbnz     w0, L0089
L0086  add      x22, x22, #1
L0087  cmp      w22, #4
L0088  b.ne     L0072
L0089  ldp      x19, x30, [sp, #0x20]
L0090  ldp      x21, x20, [sp, #0x10]
L0091  ldp      x23, x22, [sp], #0x30
L0092  ret
L0093  bl       ext_00011
L0094  bl       ext_00012

; 102943  WarPartnerUpQualityConfig::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  str      xzr, [sp, #8]
L0005  cbz      x1, L0086
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  add      x1, x0, #0x10
L0009  mov      x0, x20
L0010  mov      x2, xzr
L0011  mov      x19, x3
L0012  bl       ext_00561
L0013  cbnz     w0, L0081
L0014  add      x1, x21, #0x14
L0015  mov      x0, x20
L0016  mov      x2, xzr
L0017  bl       ext_00561
L0018  cbnz     w0, L0081
L0019  add      x1, x21, #0x18
L0020  mov      x0, x20
L0021  mov      x2, xzr
L0022  bl       ext_00561
L0023  cbnz     w0, L0081
L0024  mov      x22, xzr
L0025  mov      w23, #0x20
L0026  ldr      x8, [x21, #0x20]
L0027  cbz      x8, L0086
L0028  ldr      w9, [x8, #0x18]
L0029  cmp      x22, x9
L0030  b.hs     L0087
L0031  add      x1, x8, x23
L0032  mov      x0, x20
L0033  mov      x2, xzr
L0034  bl       ext_00373
L0035  cbnz     w0, L0081
L0036  add      x22, x22, #1
L0037  cmp      x22, #2
L0038  add      x23, x23, #4
L0039  b.ne     L0026
L0040  mov      x22, xzr
L0041  mov      w23, #0x20
L0042  ldr      x8, [x21, #0x28]
L0043  cbz      x8, L0086
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      x22, x9
L0046  b.hs     L0087
L0047  add      x1, x8, x23
L0048  mov      x0, x20
L0049  mov      x2, xzr
L0050  bl       ext_00561
L0051  cbnz     w0, L0081
L0052  add      x22, x22, #1
L0053  cmp      x22, #6
L0054  add      x23, x23, #4
L0055  b.ne     L0042
L0056  add      x1, sp, #8
L0057  mov      x0, x20
L0058  mov      x2, xzr
L0059  bl       ext_00564
L0060  ldr      x8, [sp, #8]
L0061  str      x8, [x21, #0x30]
L0062  cbnz     w0, L0081
L0063  mov      x22, xzr
L0064  ldr      x8, [x21, #0x38]
L0065  cbz      x8, L0086
L0066  ldr      w9, [x8, #0x18]
L0067  cmp      w22, w9
L0068  b.hs     L0087
L0069  add      x8, x8, x22, lsl #3
L0070  ldr      x0, [x8, #0x20]
L0071  cbz      x0, L0086
L0072  mov      w2, #1
L0073  mov      x1, x20
L0074  mov      x3, x19
L0075  mov      x4, xzr
L0076  bl       ResAttrImpactData::unpack
L0077  cbnz     w0, L0081
L0078  add      x22, x22, #1
L0079  cmp      w22, #4
L0080  b.ne     L0064
L0081  ldp      x19, x30, [sp, #0x30]
L0082  ldp      x21, x20, [sp, #0x20]
L0083  ldp      x23, x22, [sp, #0x10]
L0084  add      sp, sp, #0x40
L0085  ret
L0086  bl       ext_00011
L0087  bl       ext_00012
