; 102752  GamePlayGongFaCfg::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00018
L0004  ldrb     w8, [x21, #0xbdc]
L0005  ldr      x20, [x20, #0xea8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00018
L0009  ldr      x0, [x0, #0xea8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbdc]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #4
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x20]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  ret

; 102753  GamePlayGongFaCfg::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0043
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0040
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00560
L0014  cbnz     w0, L0040
L0015  ldr      w1, [x20, #0x18]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00560
L0019  cbnz     w0, L0040
L0020  ldrb     w1, [x20, #0x1c]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00557
L0024  cbnz     w0, L0040
L0025  mov      x21, xzr
L0026  ldr      x8, [x20, #0x20]
L0027  cbz      x8, L0043
L0028  ldr      w9, [x8, #0x18]
L0029  cmp      x21, x9
L0030  b.hs     L0044
L0031  add      x8, x8, x21, lsl #2
L0032  ldr      w1, [x8, #0x20]
L0033  mov      x0, x19
L0034  mov      x2, xzr
L0035  bl       ext_00560
L0036  cbnz     w0, L0040
L0037  add      x21, x21, #1
L0038  cmp      x21, #4
L0039  b.ne     L0026
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldp      x21, x20, [sp], #0x20
L0042  ret
L0043  bl       ext_00011
L0044  bl       ext_00012

; 102754  GamePlayGongFaCfg::unpack(srcBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0046
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  add      x1, x0, #0x10
L0007  mov      x0, x19
L0008  mov      x2, xzr
L0009  bl       ext_00373
L0010  cbnz     w0, L0042
L0011  add      x1, x20, #0x14
L0012  mov      x0, x19
L0013  mov      x2, xzr
L0014  bl       ext_00561
L0015  cbnz     w0, L0042
L0016  add      x1, x20, #0x18
L0017  mov      x0, x19
L0018  mov      x2, xzr
L0019  bl       ext_00561
L0020  cbnz     w0, L0042
L0021  add      x1, x20, #0x1c
L0022  mov      x0, x19
L0023  mov      x2, xzr
L0024  bl       ext_00559
L0025  cbnz     w0, L0042
L0026  mov      x21, xzr
L0027  mov      w22, #0x20
L0028  ldr      x8, [x20, #0x20]
L0029  cbz      x8, L0046
L0030  ldr      w9, [x8, #0x18]
L0031  cmp      x21, x9
L0032  b.hs     L0047
L0033  add      x1, x8, x22
L0034  mov      x0, x19
L0035  mov      x2, xzr
L0036  bl       ext_00561
L0037  cbnz     w0, L0042
L0038  add      x21, x21, #1
L0039  cmp      x21, #4
L0040  add      x22, x22, #4
L0041  b.ne     L0028
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldr      x22, [sp], #0x30
L0045  ret
L0046  bl       ext_00011
L0047  bl       ext_00012
