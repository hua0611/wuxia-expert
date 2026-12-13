; 102806  LevelMapConfig::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00184
L0005  adrp     x22, ext_00184
L0006  ldrb     w8, [x21, #0xbea]
L0007  ldr      x20, [x20, #0x808]
L0008  ldr      x22, [x22, #0x810]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x808]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x810]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xbea]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       ext_00015
L0022  ldr      x0, [x20]
L0023  mov      w1, #0xa
L0024  bl       ext_00007
L0025  str      x0, [x19, #0x18]
L0026  mov      x20, x0
L0027  ldr      x0, [x22]
L0028  bl       ext_00004
L0029  mov      x1, xzr
L0030  mov      x21, x0
L0031  bl       ext_00015
L0032  cbz      x20, L0055
L0033  mov      w23, #4
L0034  cbz      x21, L0040
L0035  ldr      x8, [x20]
L0036  mov      x0, x21
L0037  ldr      x1, [x8, #0x40]
L0038  bl       ext_00019
L0039  cbz      x0, L0061
L0040  ldr      w8, [x20, #0x18]
L0041  sub      x9, x23, #4
L0042  cmp      x9, x8
L0043  b.hs     L0060
L0044  cmp      x23, #0xd
L0045  str      x21, [x20, x23, lsl #3]
L0046  b.eq     L0056
L0047  ldr      x0, [x22]
L0048  ldr      x20, [x19, #0x18]
L0049  bl       ext_00004
L0050  mov      x1, xzr
L0051  mov      x21, x0
L0052  bl       ext_00015
L0053  add      x23, x23, #1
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

; 102807  LevelMapConfig::pack(destBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xbeb]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbeb]
L0013  cbz      x19, L0061
L0014  ldr      w1, [x20, #0x10]
L0015  mov      x0, x19
L0016  mov      x2, xzr
L0017  bl       ext_00558
L0018  cbnz     w0, L0046
L0019  adrp     x21, ext_00001
L0020  ldr      x21, [x21, #0x698]
L0021  mov      w22, #4
L0022  ldr      x8, [x20, #0x18]
L0023  cbz      x8, L0061
L0024  ldr      w9, [x8, #0x18]
L0025  sub      x10, x22, #4
L0026  cmp      w10, w9
L0027  b.hs     L0062
L0028  ldr      x0, [x8, x22, lsl #3]
L0029  cbz      x0, L0061
L0030  mov      w2, #1
L0031  mov      x1, x19
L0032  bl       GridPos::pack
L0033  cbnz     w0, L0046
L0034  add      x22, x22, #1
L0035  cmp      w22, #0xe
L0036  b.ne     L0022
L0037  ldr      x0, [x21]
L0038  ldr      w8, [x0, #0xe0]
L0039  cbnz     w8, L0041
L0040  bl       ext_00016
L0041  ldr      x1, [x20, #0x20]
L0042  mov      x0, x19
L0043  mov      x2, xzr
L0044  bl       ext_00563
L0045  cbz      w0, L0050
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  ldr      x22, [sp], #0x30
L0049  ret
L0050  ldr      x0, [x21]
L0051  ldr      w8, [x0, #0xe0]
L0052  cbnz     w8, L0054
L0053  bl       ext_00016
L0054  ldr      x1, [x20, #0x28]
L0055  mov      x0, x19
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  mov      x2, xzr
L0059  ldr      x22, [sp], #0x30
L0060  b        ext_00563
L0061  bl       ext_00011
L0062  bl       ext_00012

; 102808  LevelMapConfig::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  stp      xzr, xzr, [sp]
L0004  cbz      x1, L0045
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  add      x1, x0, #0x10
L0008  mov      x0, x20
L0009  mov      x2, xzr
L0010  bl       ext_00373
L0011  cbnz     w0, L0041
L0012  mov      w21, #4
L0013  ldr      x8, [x19, #0x18]
L0014  cbz      x8, L0045
L0015  ldr      w9, [x8, #0x18]
L0016  sub      x10, x21, #4
L0017  cmp      w10, w9
L0018  b.hs     L0046
L0019  ldr      x0, [x8, x21, lsl #3]
L0020  cbz      x0, L0045
L0021  mov      w2, #1
L0022  mov      x1, x20
L0023  bl       GridPos::unpack
L0024  cbnz     w0, L0041
L0025  add      x21, x21, #1
L0026  cmp      w21, #0xe
L0027  b.ne     L0013
L0028  add      x1, sp, #8
L0029  mov      x0, x20
L0030  mov      x2, xzr
L0031  bl       ext_00564
L0032  ldr      x8, [sp, #8]
L0033  str      x8, [x19, #0x20]
L0034  cbnz     w0, L0041
L0035  mov      x1, sp
L0036  mov      x0, x20
L0037  mov      x2, xzr
L0038  bl       ext_00564
L0039  ldr      x8, [sp]
L0040  str      x8, [x19, #0x28]
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  add      sp, sp, #0x30
L0044  ret
L0045  bl       ext_00011
L0046  bl       ext_00012
