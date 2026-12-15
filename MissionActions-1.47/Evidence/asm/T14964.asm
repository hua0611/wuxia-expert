; 100844  BattleCore.PVPConfigMgr::GetPVPParam
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  ldrb     w8, [x22, #0x836]
L0005  mov      w21, w2
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0x2c0]
L0014  bl       ext_0002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0x836]
L0017  cmp      w21, #0x11
L0018  str      xzr, [sp, #8]
L0019  b.eq     L0024
L0020  cmp      w21, #0xf
L0021  b.ne     L0026
L0022  ldr      w8, [x20, #0x10]
L0023  b        L0025
L0024  ldr      w8, [x20, #0x14]
L0025  add      w19, w8, w19
L0026  ldr      x0, [x20, #0x30]
L0027  cbz      x0, L0054
L0028  adrp     x8, ext_0003
L0029  ldr      x8, [x8, #0x2c0]
L0030  add      x2, sp, #8
L0031  mov      w1, w19
L0032  mov      w3, wzr
L0033  ldr      x4, [x8]
L0034  bl       ext_0004
L0035  tbz      w0, #0, L0040
L0036  ldr      x8, [sp, #8]
L0037  cbz      x8, L0054
L0038  add      x8, x8, #0x18
L0039  b        L0049
L0040  adrp     x19, ext_0001
L0041  ldr      x19, [x19, #0x698]
L0042  ldr      x0, [x19]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0047
L0045  bl       ext_0005
L0046  ldr      x0, [x19]
L0047  ldr      x8, [x0, #0xb8]
L0048  add      x8, x8, #0x30
L0049  ldr      x0, [x8]
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldr      x22, [sp], #0x30
L0053  ret
L0054  bl       ext_0006
