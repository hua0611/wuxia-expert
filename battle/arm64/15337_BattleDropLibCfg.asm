; 102833  BattleDropLibCfg::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xbf5]
L0005  ldr      x20, [x20, #0x750]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x750]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbf5]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #2
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x20]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  ret

; 102834  BattleDropLibCfg::pack(destBuf, cutVer, stack)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xbf6]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbf6]
L0013  cbz      x19, L0054
L0014  ldr      w1, [x20, #0x10]
L0015  mov      x0, x19
L0016  mov      x2, xzr
L0017  bl       ext_00558
L0018  cbnz     w0, L0050
L0019  ldr      w1, [x20, #0x14]
L0020  mov      x0, x19
L0021  mov      x2, xzr
L0022  bl       ext_00558
L0023  cbnz     w0, L0050
L0024  ldrb     w1, [x20, #0x18]
L0025  mov      x0, x19
L0026  mov      x2, xzr
L0027  bl       ext_00557
L0028  cbnz     w0, L0050
L0029  adrp     x22, ext_00001
L0030  ldr      x22, [x22, #0x698]
L0031  mov      x21, xzr
L0032  ldr      x23, [x20, #0x20]
L0033  cbz      x23, L0054
L0034  ldr      x0, [x22]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0038
L0037  bl       ext_00016
L0038  ldr      w8, [x23, #0x18]
L0039  cmp      x21, x8
L0040  b.hs     L0055
L0041  add      x8, x23, x21, lsl #3
L0042  ldr      x1, [x8, #0x20]
L0043  mov      x0, x19
L0044  mov      x2, xzr
L0045  bl       ext_00563
L0046  cbnz     w0, L0050
L0047  add      x21, x21, #1
L0048  cmp      x21, #2
L0049  b.ne     L0032
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldp      x23, x22, [sp], #0x30
L0053  ret
L0054  bl       ext_00011
L0055  bl       ext_00012

; 102835  BattleDropLibCfg::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  str      xzr, [sp, #8]
L0004  cbz      x1, L0043
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  add      x1, x0, #0x10
L0008  mov      x0, x19
L0009  mov      x2, xzr
L0010  bl       ext_00373
L0011  cbnz     w0, L0039
L0012  add      x1, x20, #0x14
L0013  mov      x0, x19
L0014  mov      x2, xzr
L0015  bl       ext_00373
L0016  cbnz     w0, L0039
L0017  add      x1, x20, #0x18
L0018  mov      x0, x19
L0019  mov      x2, xzr
L0020  bl       ext_00559
L0021  cbnz     w0, L0039
L0022  mov      x21, xzr
L0023  add      x1, sp, #8
L0024  mov      x0, x19
L0025  mov      x2, xzr
L0026  bl       ext_00564
L0027  ldr      x8, [x20, #0x20]
L0028  cbz      x8, L0043
L0029  ldr      w9, [x8, #0x18]
L0030  cmp      x21, x9
L0031  b.hs     L0044
L0032  ldr      x9, [sp, #8]
L0033  add      x8, x8, x21, lsl #3
L0034  str      x9, [x8, #0x20]
L0035  cbnz     w0, L0039
L0036  add      x21, x21, #1
L0037  cmp      x21, #2
L0038  b.ne     L0023
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  add      sp, sp, #0x30
L0042  ret
L0043  bl       ext_00011
L0044  bl       ext_00012
