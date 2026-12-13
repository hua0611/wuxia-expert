; 102839  BattleRougeConfig::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00137
L0004  ldrb     w8, [x21, #0xbf9]
L0005  ldr      x20, [x20, #0x410]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x410]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbf9]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #3
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x18]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  ret

; 102840  BattleRougeConfig::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0044
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0035
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00558
L0014  cbnz     w0, L0035
L0015  mov      x21, xzr
L0016  ldr      x8, [x20, #0x18]
L0017  cbz      x8, L0044
L0018  ldr      w9, [x8, #0x18]
L0019  cmp      x21, x9
L0020  b.hs     L0045
L0021  add      x8, x8, x21, lsl #2
L0022  ldr      w1, [x8, #0x20]
L0023  mov      x0, x19
L0024  mov      x2, xzr
L0025  bl       ext_00558
L0026  cbnz     w0, L0035
L0027  add      x21, x21, #1
L0028  cmp      x21, #3
L0029  b.ne     L0016
L0030  ldrb     w1, [x20, #0x20]
L0031  mov      x0, x19
L0032  mov      x2, xzr
L0033  bl       ext_00557
L0034  cbz      w0, L0038
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldp      x21, x20, [sp], #0x20
L0037  ret
L0038  ldr      w1, [x20, #0x24]
L0039  mov      x0, x19
L0040  ldp      x19, x30, [sp, #0x10]
L0041  mov      x2, xzr
L0042  ldp      x21, x20, [sp], #0x20
L0043  b        ext_00558
L0044  bl       ext_00011
L0045  bl       ext_00012

; 102841  BattleRougeConfig::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0048
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00373
L0010  cbnz     w0, L0037
L0011  add      x1, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x2, xzr
L0014  bl       ext_00373
L0015  cbnz     w0, L0037
L0016  mov      x21, xzr
L0017  mov      w22, #0x20
L0018  ldr      x8, [x20, #0x18]
L0019  cbz      x8, L0048
L0020  ldr      w9, [x8, #0x18]
L0021  cmp      x21, x9
L0022  b.hs     L0049
L0023  add      x1, x8, x22
L0024  mov      x0, x19
L0025  mov      x2, xzr
L0026  bl       ext_00373
L0027  cbnz     w0, L0037
L0028  add      x21, x21, #1
L0029  cmp      x21, #3
L0030  add      x22, x22, #4
L0031  b.ne     L0018
L0032  add      x1, x20, #0x20
L0033  mov      x0, x19
L0034  mov      x2, xzr
L0035  bl       ext_00559
L0036  cbz      w0, L0041
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  ldr      x22, [sp], #0x30
L0040  ret
L0041  add      x1, x20, #0x24
L0042  mov      x0, x19
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  mov      x2, xzr
L0046  ldr      x22, [sp], #0x30
L0047  b        ext_00373
L0048  bl       ext_00011
L0049  bl       ext_00012
