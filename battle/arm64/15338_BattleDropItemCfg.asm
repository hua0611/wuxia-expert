; 102836  BattleDropItemCfg::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xbf7]
L0005  ldr      x20, [x20, #0x750]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x750]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbf7]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #2
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x18]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  ret

; 102837  BattleDropItemCfg::pack(destBuf, cutVer, stack)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xbf8]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbf8]
L0013  cbz      x19, L0060
L0014  ldr      w1, [x20, #0x10]
L0015  mov      x0, x19
L0016  mov      x2, xzr
L0017  bl       ext_00558
L0018  cbnz     w0, L0056
L0019  ldrb     w1, [x20, #0x14]
L0020  mov      x0, x19
L0021  mov      x2, xzr
L0022  bl       ext_00557
L0023  cbnz     w0, L0056
L0024  adrp     x21, ext_00001
L0025  ldr      x21, [x21, #0x698]
L0026  mov      x22, xzr
L0027  ldr      x23, [x20, #0x18]
L0028  cbz      x23, L0060
L0029  ldr      x0, [x21]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  ldr      w8, [x23, #0x18]
L0034  cmp      x22, x8
L0035  b.hs     L0061
L0036  add      x8, x23, x22, lsl #3
L0037  ldr      x1, [x8, #0x20]
L0038  mov      x0, x19
L0039  mov      x2, xzr
L0040  bl       ext_00563
L0041  cbnz     w0, L0056
L0042  add      x22, x22, #1
L0043  cmp      x22, #2
L0044  b.ne     L0027
L0045  ldr      x0, [x21]
L0046  ldr      w8, [x0, #0xe0]
L0047  cbnz     w8, L0049
L0048  bl       ext_00016
L0049  ldr      x1, [x20, #0x20]
L0050  mov      x0, x19
L0051  ldp      x19, x30, [sp, #0x20]
L0052  ldp      x21, x20, [sp, #0x10]
L0053  mov      x2, xzr
L0054  ldp      x23, x22, [sp], #0x30
L0055  b        ext_00563
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  ldp      x23, x22, [sp], #0x30
L0059  ret
L0060  bl       ext_00011
L0061  bl       ext_00012

; 102838  BattleDropItemCfg::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  stp      xzr, xzr, [sp]
L0004  cbz      x1, L0044
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  add      x1, x0, #0x10
L0008  mov      x0, x20
L0009  mov      x2, xzr
L0010  bl       ext_00373
L0011  cbnz     w0, L0040
L0012  add      x1, x19, #0x14
L0013  mov      x0, x20
L0014  mov      x2, xzr
L0015  bl       ext_00559
L0016  cbnz     w0, L0040
L0017  mov      x21, xzr
L0018  add      x1, sp, #8
L0019  mov      x0, x20
L0020  mov      x2, xzr
L0021  bl       ext_00564
L0022  ldr      x8, [x19, #0x18]
L0023  cbz      x8, L0044
L0024  ldr      w9, [x8, #0x18]
L0025  cmp      x21, x9
L0026  b.hs     L0045
L0027  ldr      x9, [sp, #8]
L0028  add      x8, x8, x21, lsl #3
L0029  str      x9, [x8, #0x20]
L0030  cbnz     w0, L0040
L0031  add      x21, x21, #1
L0032  cmp      x21, #2
L0033  b.ne     L0018
L0034  mov      x1, sp
L0035  mov      x0, x20
L0036  mov      x2, xzr
L0037  bl       ext_00564
L0038  ldr      x8, [sp]
L0039  str      x8, [x19, #0x20]
L0040  ldp      x19, x30, [sp, #0x20]
L0041  ldp      x21, x20, [sp, #0x10]
L0042  add      sp, sp, #0x30
L0043  ret
L0044  bl       ext_00011
L0045  bl       ext_00012
