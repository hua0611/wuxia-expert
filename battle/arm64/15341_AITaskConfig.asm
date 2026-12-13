; 102845  AITaskConfig::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00137
L0006  adrp     x21, ext_00001
L0007  adrp     x20, ext_00184
L0008  adrp     x22, ext_00184
L0009  ldrb     w8, [x24, #0xbfc]
L0010  ldr      x23, [x23, #0x410]
L0011  ldr      x21, [x21, #0x750]
L0012  ldr      x20, [x20, #0x830]
L0013  ldr      x22, [x22, #0x838]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x830]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x838]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x750]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00137
L0026  ldr      x0, [x0, #0x410]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x24, #0xbfc]
L0030  mov      x0, x19
L0031  mov      x1, xzr
L0032  bl       ext_00015
L0033  ldr      x0, [x23]
L0034  mov      w1, #0xa
L0035  bl       ext_00007
L0036  str      x0, [x19, #0x18]
L0037  ldr      x0, [x21]
L0038  mov      w1, #0xa
L0039  bl       ext_00007
L0040  str      x0, [x19, #0x20]
L0041  ldr      x0, [x20]
L0042  mov      w1, #2
L0043  bl       ext_00007
L0044  str      x0, [x19, #0x28]
L0045  mov      x20, x0
L0046  ldr      x0, [x22]
L0047  bl       ext_00004
L0048  mov      x21, x0
L0049  bl       AIConditionConfig::.ctor
L0050  cbz      x20, L0072
L0051  mov      x23, xzr
L0052  cbz      x21, L0058
L0053  ldr      x8, [x20]
L0054  mov      x0, x21
L0055  ldr      x1, [x8, #0x40]
L0056  bl       ext_00019
L0057  cbz      x0, L0079
L0058  ldr      w8, [x20, #0x18]
L0059  cmp      x23, x8
L0060  b.hs     L0078
L0061  add      x8, x20, x23, lsl #3
L0062  cmp      x23, #1
L0063  str      x21, [x8, #0x20]
L0064  b.eq     L0073
L0065  ldr      x0, [x22]
L0066  ldr      x20, [x19, #0x28]
L0067  add      x23, x23, #1
L0068  bl       ext_00004
L0069  mov      x21, x0
L0070  bl       AIConditionConfig::.ctor
L0071  cbnz     x20, L0052
L0072  bl       ext_00011
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x21, x20, [sp, #0x20]
L0075  ldp      x23, x22, [sp, #0x10]
L0076  ldr      x24, [sp], #0x40
L0077  ret
L0078  bl       ext_00012
L0079  bl       ext_00020
L0080  mov      x1, xzr
L0081  bl       ext_00021

; 102846  AITaskConfig::pack(destBuf, cutVer, stack)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xbfd]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xbfd]
L0014  cbz      x19, L0082
L0015  ldr      w1, [x20, #0x10]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00558
L0019  cbnz     w0, L0077
L0020  ldr      w1, [x20, #0x14]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00558
L0024  cbnz     w0, L0077
L0025  adrp     x21, ext_00001
L0026  ldr      x21, [x21, #0x698]
L0027  mov      x22, xzr
L0028  ldr      x8, [x20, #0x18]
L0029  cbz      x8, L0082
L0030  ldr      w9, [x8, #0x18]
L0031  cmp      x22, x9
L0032  b.hs     L0083
L0033  add      x8, x8, x22, lsl #2
L0034  ldr      w1, [x8, #0x20]
L0035  mov      x0, x19
L0036  mov      x2, xzr
L0037  bl       ext_00558
L0038  cbnz     w0, L0077
L0039  add      x22, x22, #1
L0040  cmp      x22, #0xa
L0041  b.ne     L0028
L0042  mov      w22, #4
L0043  ldr      x23, [x20, #0x20]
L0044  cbz      x23, L0082
L0045  ldr      x0, [x21]
L0046  sub      x24, x22, #4
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0050
L0049  bl       ext_00016
L0050  ldr      w8, [x23, #0x18]
L0051  cmp      x24, x8
L0052  b.hs     L0083
L0053  ldr      x1, [x23, x22, lsl #3]
L0054  mov      x0, x19
L0055  mov      x2, xzr
L0056  bl       ext_00563
L0057  cbnz     w0, L0077
L0058  add      x22, x22, #1
L0059  cmp      x22, #0xe
L0060  b.ne     L0043
L0061  mov      x21, xzr
L0062  ldr      x8, [x20, #0x28]
L0063  cbz      x8, L0082
L0064  ldr      w9, [x8, #0x18]
L0065  cmp      w21, w9
L0066  b.hs     L0083
L0067  add      x8, x8, x21, lsl #3
L0068  ldr      x0, [x8, #0x20]
L0069  cbz      x0, L0082
L0070  mov      w2, #1
L0071  mov      x1, x19
L0072  bl       AIConditionConfig::pack
L0073  cbnz     w0, L0077
L0074  add      x21, x21, #1
L0075  cmp      w21, #2
L0076  b.ne     L0062
L0077  ldp      x19, x30, [sp, #0x30]
L0078  ldp      x21, x20, [sp, #0x20]
L0079  ldp      x23, x22, [sp, #0x10]
L0080  ldr      x24, [sp], #0x40
L0081  ret
L0082  bl       ext_00011
L0083  bl       ext_00012

; 102847  AITaskConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  str      xzr, [sp, #8]
L0004  cbz      x1, L0070
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  add      x1, x0, #0x10
L0008  mov      x0, x19
L0009  mov      x2, xzr
L0010  bl       ext_00373
L0011  cbnz     w0, L0066
L0012  add      x1, x20, #0x14
L0013  mov      x0, x19
L0014  mov      x2, xzr
L0015  bl       ext_00373
L0016  cbnz     w0, L0066
L0017  mov      x21, xzr
L0018  mov      w22, #0x20
L0019  ldr      x8, [x20, #0x18]
L0020  cbz      x8, L0070
L0021  ldr      w9, [x8, #0x18]
L0022  cmp      x21, x9
L0023  b.hs     L0071
L0024  add      x1, x8, x22
L0025  mov      x0, x19
L0026  mov      x2, xzr
L0027  bl       ext_00373
L0028  cbnz     w0, L0066
L0029  add      x21, x21, #1
L0030  cmp      x21, #0xa
L0031  add      x22, x22, #4
L0032  b.ne     L0019
L0033  mov      w21, #4
L0034  add      x1, sp, #8
L0035  mov      x0, x19
L0036  mov      x2, xzr
L0037  bl       ext_00564
L0038  ldr      x8, [x20, #0x20]
L0039  cbz      x8, L0070
L0040  ldr      w9, [x8, #0x18]
L0041  sub      x10, x21, #4
L0042  cmp      x10, x9
L0043  b.hs     L0071
L0044  ldr      x9, [sp, #8]
L0045  str      x9, [x8, x21, lsl #3]
L0046  cbnz     w0, L0066
L0047  add      x21, x21, #1
L0048  cmp      x21, #0xe
L0049  b.ne     L0034
L0050  mov      x21, xzr
L0051  ldr      x8, [x20, #0x28]
L0052  cbz      x8, L0070
L0053  ldr      w9, [x8, #0x18]
L0054  cmp      w21, w9
L0055  b.hs     L0071
L0056  add      x8, x8, x21, lsl #3
L0057  ldr      x0, [x8, #0x20]
L0058  cbz      x0, L0070
L0059  mov      w2, #1
L0060  mov      x1, x19
L0061  bl       AIConditionConfig::unpack
L0062  cbnz     w0, L0066
L0063  add      x21, x21, #1
L0064  cmp      w21, #2
L0065  b.ne     L0051
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  ldr      x22, [sp], #0x30
L0069  ret
L0070  bl       ext_00011
L0071  bl       ext_00012
