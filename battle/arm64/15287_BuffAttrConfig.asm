; 102707  BuffAttrConfig::.ctor()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x20, ext_00184
L0006  adrp     x23, ext_00184
L0007  adrp     x21, ext_00184
L0008  adrp     x22, ext_00202
L0009  ldrb     w8, [x24, #0xbce]
L0010  ldr      x20, [x20, #0x7c0]
L0011  ldr      x23, [x23, #0x7c8]
L0012  ldr      x21, [x21, #0x7d0]
L0013  ldr      x22, [x22, #0x60]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0036
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x7c0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x7c8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0x7d8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00018
L0026  ldr      x0, [x0, #0xea8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00184
L0029  ldr      x0, [x0, #0x7d0]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00202
L0032  ldr      x0, [x0, #0x60]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x24, #0xbce]
L0036  mov      x0, x19
L0037  mov      x1, xzr
L0038  bl       ext_00015
L0039  ldr      x0, [x20]
L0040  bl       ext_00004
L0041  mov      x1, xzr
L0042  mov      x20, x0
L0043  bl       ext_00015
L0044  str      x20, [x19, #0x28]
L0045  ldr      x0, [x23]
L0046  bl       ext_00004
L0047  mov      x1, xzr
L0048  mov      x20, x0
L0049  bl       ext_00015
L0050  str      x20, [x19, #0x30]
L0051  ldr      x0, [x21]
L0052  mov      w1, #4
L0053  bl       ext_00007
L0054  str      x0, [x19, #0x38]
L0055  mov      x20, x0
L0056  ldr      x0, [x22]
L0057  bl       ext_00004
L0058  mov      x1, xzr
L0059  mov      x21, x0
L0060  bl       ext_00015
L0061  cbz      x20, L0088
L0062  adrp     x24, ext_00184
L0063  adrp     x23, ext_00018
L0064  ldr      x24, [x24, #0x7d8]
L0065  ldr      x23, [x23, #0xea8]
L0066  mov      x25, xzr
L0067  cbz      x21, L0073
L0068  ldr      x8, [x20]
L0069  mov      x0, x21
L0070  ldr      x1, [x8, #0x40]
L0071  bl       ext_00019
L0072  cbz      x0, L0104
L0073  ldr      w8, [x20, #0x18]
L0074  cmp      x25, x8
L0075  b.hs     L0103
L0076  add      x8, x20, x25, lsl #3
L0077  cmp      x25, #3
L0078  str      x21, [x8, #0x20]
L0079  b.eq     L0089
L0080  ldr      x0, [x22]
L0081  ldr      x20, [x19, #0x38]
L0082  add      x25, x25, #1
L0083  bl       ext_00004
L0084  mov      x1, xzr
L0085  mov      x21, x0
L0086  bl       ext_00015
L0087  cbnz     x20, L0067
L0088  bl       ext_00011
L0089  ldr      x0, [x24]
L0090  bl       ext_00004
L0091  mov      x20, x0
L0092  bl       BuffFuncData::.ctor
L0093  str      x20, [x19, #0x40]
L0094  ldr      x0, [x23]
L0095  mov      w1, #2
L0096  bl       ext_00007
L0097  str      x0, [x19, #0x48]
L0098  ldp      x19, x30, [sp, #0x30]
L0099  ldp      x21, x20, [sp, #0x20]
L0100  ldp      x23, x22, [sp, #0x10]
L0101  ldp      x25, x24, [sp], #0x40
L0102  ret
L0103  bl       ext_00012
L0104  bl       ext_00020
L0105  mov      x1, xzr
L0106  bl       ext_00021

; 102708  BuffAttrConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xbcf]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xbcf]
L0012  cbz      x19, L0091
L0013  ldr      w1, [x20, #0x10]
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00560
L0017  cbnz     w0, L0088
L0018  ldr      w1, [x20, #0x14]
L0019  mov      x0, x19
L0020  mov      x2, xzr
L0021  bl       ext_00560
L0022  cbnz     w0, L0088
L0023  adrp     x8, ext_00001
L0024  ldr      x8, [x8, #0x698]
L0025  ldr      x0, [x8]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  ldr      x1, [x20, #0x18]
L0030  mov      x0, x19
L0031  mov      x2, xzr
L0032  bl       ext_00563
L0033  cbnz     w0, L0088
L0034  ldrb     w1, [x20, #0x20]
L0035  mov      x0, x19
L0036  mov      x2, xzr
L0037  bl       ext_00557
L0038  cbnz     w0, L0088
L0039  ldr      x0, [x20, #0x28]
L0040  cbz      x0, L0091
L0041  mov      w2, #1
L0042  mov      x1, x19
L0043  bl       BuffDotAttrDamageData::pack
L0044  cbnz     w0, L0088
L0045  ldr      x0, [x20, #0x30]
L0046  cbz      x0, L0091
L0047  mov      w2, #1
L0048  mov      x1, x19
L0049  bl       BuffDotTickConfig::pack
L0050  cbnz     w0, L0088
L0051  mov      x21, xzr
L0052  ldr      x8, [x20, #0x38]
L0053  cbz      x8, L0091
L0054  ldr      w9, [x8, #0x18]
L0055  cmp      w21, w9
L0056  b.hs     L0092
L0057  add      x8, x8, x21, lsl #3
L0058  ldr      x0, [x8, #0x20]
L0059  cbz      x0, L0091
L0060  mov      w2, #1
L0061  mov      x1, x19
L0062  bl       ResAttrImpactData::pack
L0063  cbnz     w0, L0088
L0064  add      x21, x21, #1
L0065  cmp      w21, #4
L0066  b.ne     L0052
L0067  ldr      x0, [x20, #0x40]
L0068  cbz      x0, L0091
L0069  mov      w2, #1
L0070  mov      x1, x19
L0071  bl       BuffFuncData::pack
L0072  cbnz     w0, L0088
L0073  mov      x21, xzr
L0074  ldr      x8, [x20, #0x48]
L0075  cbz      x8, L0091
L0076  ldr      w9, [x8, #0x18]
L0077  cmp      x21, x9
L0078  b.hs     L0092
L0079  add      x8, x8, x21, lsl #2
L0080  ldr      w1, [x8, #0x20]
L0081  mov      x0, x19
L0082  mov      x2, xzr
L0083  bl       ext_00560
L0084  cbnz     w0, L0088
L0085  add      x21, x21, #1
L0086  cmp      x21, #2
L0087  b.ne     L0074
L0088  ldp      x19, x30, [sp, #0x10]
L0089  ldp      x21, x20, [sp], #0x20
L0090  ret
L0091  bl       ext_00011
L0092  bl       ext_00012

; 102709  BuffAttrConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  str      xzr, [sp, #8]
L0004  cbz      x1, L0083
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  add      x1, x0, #0x10
L0008  mov      x0, x19
L0009  mov      x2, xzr
L0010  bl       ext_00561
L0011  cbnz     w0, L0079
L0012  add      x1, x20, #0x14
L0013  mov      x0, x19
L0014  mov      x2, xzr
L0015  bl       ext_00561
L0016  cbnz     w0, L0079
L0017  add      x1, sp, #8
L0018  mov      x0, x19
L0019  mov      x2, xzr
L0020  bl       ext_00564
L0021  ldr      x8, [sp, #8]
L0022  str      x8, [x20, #0x18]
L0023  cbnz     w0, L0079
L0024  add      x1, x20, #0x20
L0025  mov      x0, x19
L0026  mov      x2, xzr
L0027  bl       ext_00559
L0028  cbnz     w0, L0079
L0029  ldr      x0, [x20, #0x28]
L0030  cbz      x0, L0083
L0031  mov      w2, #1
L0032  mov      x1, x19
L0033  bl       BuffDotAttrDamageData::unpack
L0034  cbnz     w0, L0079
L0035  ldr      x0, [x20, #0x30]
L0036  cbz      x0, L0083
L0037  mov      w2, #1
L0038  mov      x1, x19
L0039  bl       BuffDotTickConfig::unpack
L0040  cbnz     w0, L0079
L0041  mov      x21, xzr
L0042  ldr      x8, [x20, #0x38]
L0043  cbz      x8, L0083
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w21, w9
L0046  b.hs     L0084
L0047  add      x8, x8, x21, lsl #3
L0048  ldr      x0, [x8, #0x20]
L0049  cbz      x0, L0083
L0050  mov      w2, #1
L0051  mov      x1, x19
L0052  bl       ResAttrImpactData::unpack
L0053  cbnz     w0, L0079
L0054  add      x21, x21, #1
L0055  cmp      w21, #4
L0056  b.ne     L0042
L0057  ldr      x0, [x20, #0x40]
L0058  cbz      x0, L0083
L0059  mov      w2, #1
L0060  mov      x1, x19
L0061  bl       BuffFuncData::unpack
L0062  cbnz     w0, L0079
L0063  mov      x21, xzr
L0064  mov      w22, #0x20
L0065  ldr      x8, [x20, #0x48]
L0066  cbz      x8, L0083
L0067  ldr      w9, [x8, #0x18]
L0068  cmp      x21, x9
L0069  b.hs     L0084
L0070  add      x1, x8, x22
L0071  mov      x0, x19
L0072  mov      x2, xzr
L0073  bl       ext_00561
L0074  cbnz     w0, L0079
L0075  add      x21, x21, #1
L0076  cmp      x21, #2
L0077  add      x22, x22, #4
L0078  b.ne     L0065
L0079  ldp      x19, x30, [sp, #0x20]
L0080  ldp      x21, x20, [sp, #0x10]
L0081  ldr      x22, [sp], #0x30
L0082  ret
L0083  bl       ext_00011
L0084  bl       ext_00012
