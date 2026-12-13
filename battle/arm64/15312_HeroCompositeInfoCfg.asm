; 102773  HeroCompositeInfoCfg::.ctor()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  adrp     x20, ext_00184
L0007  adrp     x23, ext_00202
L0008  ldrb     w8, [x21, #0xbe0]
L0009  ldr      x20, [x20, #0x7d0]
L0010  ldr      x23, [x23, #0x60]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0030
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x7f0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x7f8]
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
L0029  strb     w8, [x21, #0xbe0]
L0030  mov      x0, x19
L0031  mov      x1, xzr
L0032  bl       ext_00015
L0033  ldr      x0, [x20]
L0034  mov      w1, #4
L0035  bl       ext_00007
L0036  str      x0, [x19, #0x20]
L0037  mov      x20, x0
L0038  ldr      x0, [x23]
L0039  bl       ext_00004
L0040  mov      x1, xzr
L0041  mov      x21, x0
L0042  bl       ext_00015
L0043  cbz      x20, L0114
L0044  adrp     x25, ext_00137
L0045  adrp     x24, ext_00184
L0046  adrp     x22, ext_00184
L0047  ldr      x25, [x25, #0x410]
L0048  ldr      x24, [x24, #0x7f0]
L0049  ldr      x22, [x22, #0x7f8]
L0050  mov      x26, xzr
L0051  cbz      x21, L0057
L0052  ldr      x8, [x20]
L0053  mov      x0, x21
L0054  ldr      x1, [x8, #0x40]
L0055  bl       ext_00019
L0056  cbz      x0, L0122
L0057  ldr      w8, [x20, #0x18]
L0058  cmp      x26, x8
L0059  b.hs     L0121
L0060  add      x8, x20, x26, lsl #3
L0061  cmp      x26, #3
L0062  str      x21, [x8, #0x20]
L0063  b.eq     L0073
L0064  ldr      x0, [x23]
L0065  ldr      x20, [x19, #0x20]
L0066  add      x26, x26, #1
L0067  bl       ext_00004
L0068  mov      x1, xzr
L0069  mov      x21, x0
L0070  bl       ext_00015
L0071  cbnz     x20, L0051
L0072  b        L0114
L0073  ldr      x0, [x25]
L0074  mov      w1, #0x14
L0075  bl       ext_00007
L0076  str      x0, [x19, #0x38]
L0077  ldr      x0, [x25]
L0078  mov      w1, #6
L0079  bl       ext_00007
L0080  str      x0, [x19, #0x40]
L0081  ldr      x0, [x24]
L0082  mov      w1, #5
L0083  bl       ext_00007
L0084  str      x0, [x19, #0x50]
L0085  mov      x20, x0
L0086  ldr      x0, [x22]
L0087  bl       ext_00004
L0088  mov      x1, xzr
L0089  mov      x21, x0
L0090  bl       ext_00015
L0091  cbz      x20, L0114
L0092  mov      x23, xzr
L0093  cbz      x21, L0099
L0094  ldr      x8, [x20]
L0095  mov      x0, x21
L0096  ldr      x1, [x8, #0x40]
L0097  bl       ext_00019
L0098  cbz      x0, L0122
L0099  ldr      w8, [x20, #0x18]
L0100  cmp      x23, x8
L0101  b.hs     L0121
L0102  add      x8, x20, x23, lsl #3
L0103  cmp      x23, #4
L0104  str      x21, [x8, #0x20]
L0105  b.eq     L0115
L0106  ldr      x0, [x22]
L0107  ldr      x20, [x19, #0x50]
L0108  add      x23, x23, #1
L0109  bl       ext_00004
L0110  mov      x1, xzr
L0111  mov      x21, x0
L0112  bl       ext_00015
L0113  cbnz     x20, L0093
L0114  bl       ext_00011
L0115  ldp      x19, x30, [sp, #0x40]
L0116  ldp      x21, x20, [sp, #0x30]
L0117  ldp      x23, x22, [sp, #0x20]
L0118  ldp      x25, x24, [sp, #0x10]
L0119  ldr      x26, [sp], #0x50
L0120  ret
L0121  bl       ext_00012
L0122  bl       ext_00020
L0123  mov      x1, xzr
L0124  bl       ext_00021

; 102774  HeroCompositeInfoCfg::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0110
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0107
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00558
L0014  cbnz     w0, L0107
L0015  ldr      w1, [x20, #0x18]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00558
L0019  cbnz     w0, L0107
L0020  ldr      w1, [x20, #0x1c]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00558
L0024  cbnz     w0, L0107
L0025  mov      w21, wzr
L0026  ldr      x8, [x20, #0x20]
L0027  cbz      x8, L0110
L0028  ldr      w9, [x8, #0x18]
L0029  cmp      w21, w9
L0030  b.hs     L0111
L0031  add      x8, x8, w21, sxtw #3
L0032  ldr      x0, [x8, #0x20]
L0033  cbz      x0, L0110
L0034  mov      w2, #1
L0035  mov      x1, x19
L0036  bl       ResAttrImpactData::pack
L0037  cbnz     w0, L0107
L0038  add      w21, w21, #1
L0039  cmp      w21, #4
L0040  b.ne     L0026
L0041  ldr      w1, [x20, #0x28]
L0042  mov      x0, x19
L0043  mov      x2, xzr
L0044  bl       ext_00558
L0045  cbnz     w0, L0107
L0046  ldr      w1, [x20, #0x2c]
L0047  mov      x0, x19
L0048  mov      x2, xzr
L0049  bl       ext_00558
L0050  cbnz     w0, L0107
L0051  ldr      w1, [x20, #0x30]
L0052  mov      x0, x19
L0053  mov      x2, xzr
L0054  bl       ext_00558
L0055  cbnz     w0, L0107
L0056  mov      w21, #8
L0057  ldr      x8, [x20, #0x38]
L0058  cbz      x8, L0110
L0059  ldr      w9, [x8, #0x18]
L0060  sub      x10, x21, #8
L0061  cmp      x10, x9
L0062  b.hs     L0111
L0063  ldr      w1, [x8, x21, lsl #2]
L0064  mov      x0, x19
L0065  mov      x2, xzr
L0066  bl       ext_00558
L0067  cbnz     w0, L0107
L0068  add      x21, x21, #1
L0069  cmp      x21, #0x1c
L0070  b.ne     L0057
L0071  mov      x21, xzr
L0072  ldr      x8, [x20, #0x40]
L0073  cbz      x8, L0110
L0074  ldr      w9, [x8, #0x18]
L0075  cmp      x21, x9
L0076  b.hs     L0111
L0077  add      x8, x8, x21, lsl #2
L0078  ldr      w1, [x8, #0x20]
L0079  mov      x0, x19
L0080  mov      x2, xzr
L0081  bl       ext_00558
L0082  cbnz     w0, L0107
L0083  add      x21, x21, #1
L0084  cmp      x21, #6
L0085  b.ne     L0072
L0086  ldrb     w1, [x20, #0x48]
L0087  mov      x0, x19
L0088  mov      x2, xzr
L0089  bl       ext_00557
L0090  cbnz     w0, L0107
L0091  mov      x21, xzr
L0092  ldr      x8, [x20, #0x50]
L0093  cbz      x8, L0110
L0094  ldr      w9, [x8, #0x18]
L0095  cmp      w21, w9
L0096  b.hs     L0111
L0097  add      x8, x8, x21, lsl #3
L0098  ldr      x0, [x8, #0x20]
L0099  cbz      x0, L0110
L0100  mov      w2, #1
L0101  mov      x1, x19
L0102  bl       HeroAnimationChangeType::pack
L0103  cbnz     w0, L0107
L0104  add      x21, x21, #1
L0105  cmp      w21, #5
L0106  b.ne     L0092
L0107  ldp      x19, x30, [sp, #0x10]
L0108  ldp      x21, x20, [sp], #0x20
L0109  ret
L0110  bl       ext_00011
L0111  bl       ext_00012

; 102775  HeroCompositeInfoCfg::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0114
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00373
L0010  cbnz     w0, L0110
L0011  add      x1, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x2, xzr
L0014  bl       ext_00373
L0015  cbnz     w0, L0110
L0016  add      x1, x20, #0x18
L0017  mov      x0, x19
L0018  mov      x2, xzr
L0019  bl       ext_00373
L0020  cbnz     w0, L0110
L0021  add      x1, x20, #0x1c
L0022  mov      x0, x19
L0023  mov      x2, xzr
L0024  bl       ext_00373
L0025  cbnz     w0, L0110
L0026  mov      w21, wzr
L0027  ldr      x8, [x20, #0x20]
L0028  cbz      x8, L0114
L0029  ldr      w9, [x8, #0x18]
L0030  cmp      w21, w9
L0031  b.hs     L0115
L0032  add      x8, x8, w21, sxtw #3
L0033  ldr      x0, [x8, #0x20]
L0034  cbz      x0, L0114
L0035  mov      w2, #1
L0036  mov      x1, x19
L0037  bl       ResAttrImpactData::unpack
L0038  cbnz     w0, L0110
L0039  add      w21, w21, #1
L0040  cmp      w21, #4
L0041  b.ne     L0027
L0042  add      x1, x20, #0x28
L0043  mov      x0, x19
L0044  mov      x2, xzr
L0045  bl       ext_00373
L0046  cbnz     w0, L0110
L0047  add      x1, x20, #0x2c
L0048  mov      x0, x19
L0049  mov      x2, xzr
L0050  bl       ext_00373
L0051  cbnz     w0, L0110
L0052  add      x1, x20, #0x30
L0053  mov      x0, x19
L0054  mov      x2, xzr
L0055  bl       ext_00373
L0056  cbnz     w0, L0110
L0057  mov      x21, xzr
L0058  mov      w22, #0x20
L0059  ldr      x8, [x20, #0x38]
L0060  cbz      x8, L0114
L0061  ldr      w9, [x8, #0x18]
L0062  cmp      x21, x9
L0063  b.hs     L0115
L0064  add      x1, x8, x22
L0065  mov      x0, x19
L0066  mov      x2, xzr
L0067  bl       ext_00373
L0068  cbnz     w0, L0110
L0069  add      x21, x21, #1
L0070  cmp      x21, #0x14
L0071  add      x22, x22, #4
L0072  b.ne     L0059
L0073  mov      x21, xzr
L0074  mov      w22, #0x20
L0075  ldr      x8, [x20, #0x40]
L0076  cbz      x8, L0114
L0077  ldr      w9, [x8, #0x18]
L0078  cmp      x21, x9
L0079  b.hs     L0115
L0080  add      x1, x8, x22
L0081  mov      x0, x19
L0082  mov      x2, xzr
L0083  bl       ext_00373
L0084  cbnz     w0, L0110
L0085  add      x21, x21, #1
L0086  cmp      x21, #6
L0087  add      x22, x22, #4
L0088  b.ne     L0075
L0089  add      x1, x20, #0x48
L0090  mov      x0, x19
L0091  mov      x2, xzr
L0092  bl       ext_00559
L0093  cbnz     w0, L0110
L0094  mov      x21, xzr
L0095  ldr      x8, [x20, #0x50]
L0096  cbz      x8, L0114
L0097  ldr      w9, [x8, #0x18]
L0098  cmp      w21, w9
L0099  b.hs     L0115
L0100  add      x8, x8, x21, lsl #3
L0101  ldr      x0, [x8, #0x20]
L0102  cbz      x0, L0114
L0103  mov      w2, #1
L0104  mov      x1, x19
L0105  bl       HeroAnimationChangeType::unpack
L0106  cbnz     w0, L0110
L0107  add      x21, x21, #1
L0108  cmp      w21, #5
L0109  b.ne     L0095
L0110  ldp      x19, x30, [sp, #0x20]
L0111  ldp      x21, x20, [sp, #0x10]
L0112  ldr      x22, [sp], #0x30
L0113  ret
L0114  bl       ext_00011
L0115  bl       ext_00012
