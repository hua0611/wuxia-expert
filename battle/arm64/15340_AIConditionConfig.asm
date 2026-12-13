; 102842  AIConditionConfig::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xbfa]
L0005  ldr      x20, [x20, #0x750]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x750]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbfa]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #6
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x18]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  ret

; 102843  AIConditionConfig::pack(destBuf, cutVer, stack)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xbfb]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbfb]
L0013  cbz      x19, L0045
L0014  ldr      w1, [x20, #0x10]
L0015  mov      x0, x19
L0016  mov      x2, xzr
L0017  bl       ext_00560
L0018  cbnz     w0, L0041
L0019  adrp     x22, ext_00001
L0020  ldr      x22, [x22, #0x698]
L0021  mov      x21, xzr
L0022  ldr      x23, [x20, #0x18]
L0023  cbz      x23, L0045
L0024  ldr      x0, [x22]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  ldr      w8, [x23, #0x18]
L0029  cmp      x21, x8
L0030  b.hs     L0046
L0031  add      x8, x23, x21, lsl #3
L0032  ldr      x1, [x8, #0x20]
L0033  mov      x0, x19
L0034  mov      x2, xzr
L0035  bl       ext_00563
L0036  cbnz     w0, L0041
L0037  add      x21, x21, #1
L0038  cmp      x21, #6
L0039  b.ne     L0022
L0040  mov      w0, wzr
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  ldp      x23, x22, [sp], #0x30
L0044  ret
L0045  bl       ext_00011
L0046  bl       ext_00012

; 102844  AIConditionConfig::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  str      xzr, [sp, #8]
L0004  cbz      x1, L0034
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  add      x1, x0, #0x10
L0008  mov      x0, x19
L0009  mov      x2, xzr
L0010  bl       ext_00561
L0011  cbnz     w0, L0030
L0012  mov      x21, xzr
L0013  add      x1, sp, #8
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00564
L0017  ldr      x8, [x20, #0x18]
L0018  cbz      x8, L0034
L0019  ldr      w9, [x8, #0x18]
L0020  cmp      x21, x9
L0021  b.hs     L0035
L0022  ldr      x9, [sp, #8]
L0023  add      x8, x8, x21, lsl #3
L0024  str      x9, [x8, #0x20]
L0025  cbnz     w0, L0030
L0026  add      x21, x21, #1
L0027  cmp      x21, #6
L0028  b.ne     L0013
L0029  mov      w0, wzr
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  add      sp, sp, #0x30
L0033  ret
L0034  bl       ext_00011
L0035  bl       ext_00012
