; 102779  SPHeroConfig::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00137
L0004  ldrb     w8, [x21, #0xbe1]
L0005  ldr      x20, [x20, #0x410]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x410]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbe1]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #2
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x20]
L0020  ldr      x0, [x20]
L0021  mov      w1, #8
L0022  bl       ext_00007
L0023  str      x0, [x19, #0x28]
L0024  ldr      x0, [x20]
L0025  mov      w1, #4
L0026  bl       ext_00007
L0027  str      x0, [x19, #0x30]
L0028  ldr      x0, [x20]
L0029  mov      w1, #2
L0030  bl       ext_00007
L0031  str      x0, [x19, #0x38]
L0032  ldr      x0, [x20]
L0033  mov      w1, #8
L0034  bl       ext_00007
L0035  str      x0, [x19, #0x40]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  ret

; 102780  SPHeroConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0098
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0095
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00558
L0014  cbnz     w0, L0095
L0015  ldr      w1, [x20, #0x18]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00558
L0019  cbnz     w0, L0095
L0020  mov      x21, xzr
L0021  ldr      x8, [x20, #0x20]
L0022  cbz      x8, L0098
L0023  ldr      w9, [x8, #0x18]
L0024  cmp      x21, x9
L0025  b.hs     L0099
L0026  add      x8, x8, x21, lsl #2
L0027  ldr      w1, [x8, #0x20]
L0028  mov      x0, x19
L0029  mov      x2, xzr
L0030  bl       ext_00558
L0031  cbnz     w0, L0095
L0032  add      x21, x21, #1
L0033  cmp      x21, #2
L0034  b.ne     L0021
L0035  mov      x21, xzr
L0036  ldr      x8, [x20, #0x28]
L0037  cbz      x8, L0098
L0038  ldr      w9, [x8, #0x18]
L0039  cmp      x21, x9
L0040  b.hs     L0099
L0041  add      x8, x8, x21, lsl #2
L0042  ldr      w1, [x8, #0x20]
L0043  mov      x0, x19
L0044  mov      x2, xzr
L0045  bl       ext_00558
L0046  cbnz     w0, L0095
L0047  add      x21, x21, #1
L0048  cmp      x21, #8
L0049  b.ne     L0036
L0050  mov      x21, xzr
L0051  ldr      x8, [x20, #0x30]
L0052  cbz      x8, L0098
L0053  ldr      w9, [x8, #0x18]
L0054  cmp      x21, x9
L0055  b.hs     L0099
L0056  add      x8, x8, x21, lsl #2
L0057  ldr      w1, [x8, #0x20]
L0058  mov      x0, x19
L0059  mov      x2, xzr
L0060  bl       ext_00558
L0061  cbnz     w0, L0095
L0062  add      x21, x21, #1
L0063  cmp      x21, #4
L0064  b.ne     L0051
L0065  mov      x21, xzr
L0066  ldr      x8, [x20, #0x38]
L0067  cbz      x8, L0098
L0068  ldr      w9, [x8, #0x18]
L0069  cmp      x21, x9
L0070  b.hs     L0099
L0071  add      x8, x8, x21, lsl #2
L0072  ldr      w1, [x8, #0x20]
L0073  mov      x0, x19
L0074  mov      x2, xzr
L0075  bl       ext_00558
L0076  cbnz     w0, L0095
L0077  add      x21, x21, #1
L0078  cmp      x21, #2
L0079  b.ne     L0066
L0080  mov      x21, xzr
L0081  ldr      x8, [x20, #0x40]
L0082  cbz      x8, L0098
L0083  ldr      w9, [x8, #0x18]
L0084  cmp      x21, x9
L0085  b.hs     L0099
L0086  add      x8, x8, x21, lsl #2
L0087  ldr      w1, [x8, #0x20]
L0088  mov      x0, x19
L0089  mov      x2, xzr
L0090  bl       ext_00558
L0091  cbnz     w0, L0095
L0092  add      x21, x21, #1
L0093  cmp      x21, #8
L0094  b.ne     L0081
L0095  ldp      x19, x30, [sp, #0x10]
L0096  ldp      x21, x20, [sp], #0x20
L0097  ret
L0098  bl       ext_00011
L0099  bl       ext_00012

; 102781  SPHeroConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0105
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00373
L0010  cbnz     w0, L0101
L0011  add      x1, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x2, xzr
L0014  bl       ext_00373
L0015  cbnz     w0, L0101
L0016  add      x1, x20, #0x18
L0017  mov      x0, x19
L0018  mov      x2, xzr
L0019  bl       ext_00373
L0020  cbnz     w0, L0101
L0021  mov      x21, xzr
L0022  mov      w22, #0x20
L0023  ldr      x8, [x20, #0x20]
L0024  cbz      x8, L0105
L0025  ldr      w9, [x8, #0x18]
L0026  cmp      x21, x9
L0027  b.hs     L0106
L0028  add      x1, x8, x22
L0029  mov      x0, x19
L0030  mov      x2, xzr
L0031  bl       ext_00373
L0032  cbnz     w0, L0101
L0033  add      x21, x21, #1
L0034  cmp      x21, #2
L0035  add      x22, x22, #4
L0036  b.ne     L0023
L0037  mov      x21, xzr
L0038  mov      w22, #0x20
L0039  ldr      x8, [x20, #0x28]
L0040  cbz      x8, L0105
L0041  ldr      w9, [x8, #0x18]
L0042  cmp      x21, x9
L0043  b.hs     L0106
L0044  add      x1, x8, x22
L0045  mov      x0, x19
L0046  mov      x2, xzr
L0047  bl       ext_00373
L0048  cbnz     w0, L0101
L0049  add      x21, x21, #1
L0050  cmp      x21, #8
L0051  add      x22, x22, #4
L0052  b.ne     L0039
L0053  mov      x21, xzr
L0054  mov      w22, #0x20
L0055  ldr      x8, [x20, #0x30]
L0056  cbz      x8, L0105
L0057  ldr      w9, [x8, #0x18]
L0058  cmp      x21, x9
L0059  b.hs     L0106
L0060  add      x1, x8, x22
L0061  mov      x0, x19
L0062  mov      x2, xzr
L0063  bl       ext_00373
L0064  cbnz     w0, L0101
L0065  add      x21, x21, #1
L0066  cmp      x21, #4
L0067  add      x22, x22, #4
L0068  b.ne     L0055
L0069  mov      x21, xzr
L0070  mov      w22, #0x20
L0071  ldr      x8, [x20, #0x38]
L0072  cbz      x8, L0105
L0073  ldr      w9, [x8, #0x18]
L0074  cmp      x21, x9
L0075  b.hs     L0106
L0076  add      x1, x8, x22
L0077  mov      x0, x19
L0078  mov      x2, xzr
L0079  bl       ext_00373
L0080  cbnz     w0, L0101
L0081  add      x21, x21, #1
L0082  cmp      x21, #2
L0083  add      x22, x22, #4
L0084  b.ne     L0071
L0085  mov      x21, xzr
L0086  mov      w22, #0x20
L0087  ldr      x8, [x20, #0x40]
L0088  cbz      x8, L0105
L0089  ldr      w9, [x8, #0x18]
L0090  cmp      x21, x9
L0091  b.hs     L0106
L0092  add      x1, x8, x22
L0093  mov      x0, x19
L0094  mov      x2, xzr
L0095  bl       ext_00373
L0096  cbnz     w0, L0101
L0097  add      x21, x21, #1
L0098  cmp      x21, #8
L0099  add      x22, x22, #4
L0100  b.ne     L0087
L0101  ldp      x19, x30, [sp, #0x20]
L0102  ldp      x21, x20, [sp, #0x10]
L0103  ldr      x22, [sp], #0x30
L0104  ret
L0105  bl       ext_00011
L0106  bl       ext_00012
