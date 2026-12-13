; 102698  BuffFuncData::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xbca]
L0005  ldr      x20, [x20, #0x750]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x750]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbca]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #0x11
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x18]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  ret

; 102699  BuffFuncData::pack(destBuf, cutVer, stack)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xbcb]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xbcb]
L0014  cbz      x19, L0047
L0015  ldr      w1, [x20, #0x10]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00560
L0019  cbnz     w0, L0042
L0020  adrp     x21, ext_00001
L0021  ldr      x21, [x21, #0x698]
L0022  mov      w22, #4
L0023  ldr      x23, [x20, #0x18]
L0024  cbz      x23, L0047
L0025  ldr      x0, [x21]
L0026  sub      x24, x22, #4
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  ldr      w8, [x23, #0x18]
L0031  cmp      x24, x8
L0032  b.hs     L0048
L0033  ldr      x1, [x23, x22, lsl #3]
L0034  mov      x0, x19
L0035  mov      x2, xzr
L0036  bl       ext_00563
L0037  cbnz     w0, L0042
L0038  add      x22, x22, #1
L0039  cmp      x22, #0x15
L0040  b.ne     L0023
L0041  mov      w0, wzr
L0042  ldp      x19, x30, [sp, #0x30]
L0043  ldp      x21, x20, [sp, #0x20]
L0044  ldp      x23, x22, [sp, #0x10]
L0045  ldr      x24, [sp], #0x40
L0046  ret
L0047  bl       ext_00011
L0048  bl       ext_00012

; 102700  BuffFuncData::unpack(srcBuf, cutVer, stack)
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
L0012  mov      w21, #4
L0013  add      x1, sp, #8
L0014  mov      x0, x19
L0015  mov      x2, xzr
L0016  bl       ext_00564
L0017  ldr      x8, [x20, #0x18]
L0018  cbz      x8, L0034
L0019  ldr      w9, [x8, #0x18]
L0020  sub      x10, x21, #4
L0021  cmp      x10, x9
L0022  b.hs     L0035
L0023  ldr      x9, [sp, #8]
L0024  str      x9, [x8, x21, lsl #3]
L0025  cbnz     w0, L0030
L0026  add      x21, x21, #1
L0027  cmp      x21, #0x15
L0028  b.ne     L0013
L0029  mov      w0, wzr
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  add      sp, sp, #0x30
L0033  ret
L0034  bl       ext_00011
L0035  bl       ext_00012
