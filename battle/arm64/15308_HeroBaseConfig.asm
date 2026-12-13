; 102761  HeroBaseConfig::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00184
L0005  adrp     x22, ext_00202
L0006  ldrb     w8, [x21, #0xbde]
L0007  ldr      x20, [x20, #0x7d0]
L0008  ldr      x22, [x22, #0x60]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x7d0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x60]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xbde]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       ext_00015
L0022  ldr      x0, [x20]
L0023  mov      w1, #3
L0024  bl       ext_00007
L0025  str      x0, [x19, #0x18]
L0026  mov      x20, x0
L0027  ldr      x0, [x22]
L0028  bl       ext_00004
L0029  mov      x1, xzr
L0030  mov      x21, x0
L0031  bl       ext_00015
L0032  cbz      x20, L0055
L0033  mov      x23, xzr
L0034  cbz      x21, L0040
L0035  ldr      x8, [x20]
L0036  mov      x0, x21
L0037  ldr      x1, [x8, #0x40]
L0038  bl       ext_00019
L0039  cbz      x0, L0061
L0040  ldr      w8, [x20, #0x18]
L0041  cmp      x23, x8
L0042  b.hs     L0060
L0043  add      x8, x20, x23, lsl #3
L0044  cmp      x23, #2
L0045  str      x21, [x8, #0x20]
L0046  b.eq     L0056
L0047  ldr      x0, [x22]
L0048  ldr      x20, [x19, #0x18]
L0049  add      x23, x23, #1
L0050  bl       ext_00004
L0051  mov      x1, xzr
L0052  mov      x21, x0
L0053  bl       ext_00015
L0054  cbnz     x20, L0034
L0055  bl       ext_00011
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  ldp      x23, x22, [sp], #0x30
L0059  ret
L0060  bl       ext_00012
L0061  bl       ext_00020
L0062  mov      x1, xzr
L0063  bl       ext_00021

; 102762  HeroBaseConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0045
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0036
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00558
L0014  cbnz     w0, L0036
L0015  mov      x21, xzr
L0016  ldr      x8, [x20, #0x18]
L0017  cbz      x8, L0045
L0018  ldr      w9, [x8, #0x18]
L0019  cmp      w21, w9
L0020  b.hs     L0046
L0021  add      x8, x8, x21, lsl #3
L0022  ldr      x0, [x8, #0x20]
L0023  cbz      x0, L0045
L0024  mov      w2, #1
L0025  mov      x1, x19
L0026  bl       ResAttrImpactData::pack
L0027  cbnz     w0, L0036
L0028  add      x21, x21, #1
L0029  cmp      w21, #3
L0030  b.ne     L0016
L0031  ldr      w1, [x20, #0x20]
L0032  mov      x0, x19
L0033  mov      x2, xzr
L0034  bl       ext_00558
L0035  cbz      w0, L0039
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  ret
L0039  ldr      w1, [x20, #0x24]
L0040  mov      x0, x19
L0041  ldp      x19, x30, [sp, #0x10]
L0042  mov      x2, xzr
L0043  ldp      x21, x20, [sp], #0x20
L0044  b        ext_00558
L0045  bl       ext_00011
L0046  bl       ext_00012

; 102763  HeroBaseConfig::unpack(srcBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0045
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  add      x1, x0, #0x10
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00373
L0009  cbnz     w0, L0036
L0010  add      x1, x20, #0x14
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00373
L0014  cbnz     w0, L0036
L0015  mov      x21, xzr
L0016  ldr      x8, [x20, #0x18]
L0017  cbz      x8, L0045
L0018  ldr      w9, [x8, #0x18]
L0019  cmp      w21, w9
L0020  b.hs     L0046
L0021  add      x8, x8, x21, lsl #3
L0022  ldr      x0, [x8, #0x20]
L0023  cbz      x0, L0045
L0024  mov      w2, #1
L0025  mov      x1, x19
L0026  bl       ResAttrImpactData::unpack
L0027  cbnz     w0, L0036
L0028  add      x21, x21, #1
L0029  cmp      w21, #3
L0030  b.ne     L0016
L0031  add      x1, x20, #0x20
L0032  mov      x0, x19
L0033  mov      x2, xzr
L0034  bl       ext_00373
L0035  cbz      w0, L0039
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  ret
L0039  mov      x0, x19
L0040  ldp      x19, x30, [sp, #0x10]
L0041  add      x1, x20, #0x24
L0042  mov      x2, xzr
L0043  ldp      x21, x20, [sp], #0x20
L0044  b        ext_00373
L0045  bl       ext_00011
L0046  bl       ext_00012
