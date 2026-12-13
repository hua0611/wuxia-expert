; 102713  BuffGlobalAttrConfig::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x20, ext_00202
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x22, #0xbd0]
L0007  ldr      x20, [x20, #0x60]
L0008  ldr      x21, [x21, #0x750]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x750]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x60]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xbd0]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       ext_00015
L0022  ldr      x0, [x20]
L0023  bl       ext_00004
L0024  mov      x1, xzr
L0025  mov      x20, x0
L0026  bl       ext_00015
L0027  str      x20, [x19, #0x18]
L0028  ldr      x0, [x21]
L0029  mov      w1, #4
L0030  bl       ext_00007
L0031  str      x0, [x19, #0x20]
L0032  ldp      x19, x30, [sp, #0x20]
L0033  ldp      x21, x20, [sp, #0x10]
L0034  ldr      x22, [sp], #0x30
L0035  ret

; 102714  BuffGlobalAttrConfig::pack(destBuf, cutVer, stack)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xbd1]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbd1]
L0013  cbz      x19, L0051
L0014  ldr      w1, [x20, #0x10]
L0015  mov      x0, x19
L0016  mov      x2, xzr
L0017  bl       ext_00560
L0018  cbnz     w0, L0047
L0019  ldr      x0, [x20, #0x18]
L0020  cbz      x0, L0051
L0021  mov      w2, #1
L0022  mov      x1, x19
L0023  bl       ResAttrImpactData::pack
L0024  cbnz     w0, L0047
L0025  adrp     x22, ext_00001
L0026  ldr      x22, [x22, #0x698]
L0027  mov      x21, xzr
L0028  ldr      x23, [x20, #0x20]
L0029  cbz      x23, L0051
L0030  ldr      x0, [x22]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  ldr      w8, [x23, #0x18]
L0035  cmp      x21, x8
L0036  b.hs     L0052
L0037  add      x8, x23, x21, lsl #3
L0038  ldr      x1, [x8, #0x20]
L0039  mov      x0, x19
L0040  mov      x2, xzr
L0041  bl       ext_00563
L0042  cbnz     w0, L0047
L0043  add      x21, x21, #1
L0044  cmp      x21, #4
L0045  b.ne     L0028
L0046  mov      w0, wzr
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  ldp      x23, x22, [sp], #0x30
L0050  ret
L0051  bl       ext_00011
L0052  bl       ext_00012

; 102715  BuffGlobalAttrConfig::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  str      xzr, [sp, #8]
L0004  cbz      x1, L0040
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  add      x1, x0, #0x10
L0008  mov      x0, x19
L0009  mov      x2, xzr
L0010  bl       ext_00561
L0011  cbnz     w0, L0036
L0012  ldr      x0, [x20, #0x18]
L0013  cbz      x0, L0040
L0014  mov      w2, #1
L0015  mov      x1, x19
L0016  bl       ResAttrImpactData::unpack
L0017  cbnz     w0, L0036
L0018  mov      x21, xzr
L0019  add      x1, sp, #8
L0020  mov      x0, x19
L0021  mov      x2, xzr
L0022  bl       ext_00564
L0023  ldr      x8, [x20, #0x20]
L0024  cbz      x8, L0040
L0025  ldr      w9, [x8, #0x18]
L0026  cmp      x21, x9
L0027  b.hs     L0041
L0028  ldr      x9, [sp, #8]
L0029  add      x8, x8, x21, lsl #3
L0030  str      x9, [x8, #0x20]
L0031  cbnz     w0, L0036
L0032  add      x21, x21, #1
L0033  cmp      x21, #4
L0034  b.ne     L0019
L0035  mov      w0, wzr
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  add      sp, sp, #0x30
L0039  ret
L0040  bl       ext_00011
L0041  bl       ext_00012
