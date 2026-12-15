; 9164  C4Game.RetriveConfigMgr::GetNarrativeCfgByID
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xc76]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x2a8]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x2b0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x2b8]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xc76]
L0019  ldr      x0, [x20, #0x10]
L0020  cbz      x0, L0047
L0021  adrp     x22, ext_0001
L0022  adrp     x23, ext_0001
L0023  ldr      x22, [x22, #0x2b8]
L0024  ldr      x23, [x23, #0x2b0]
L0025  mov      w21, wzr
L0026  ldr      x1, [x22]
L0027  bl       ext_0003
L0028  cbz      x0, L0047
L0029  ldr      w8, [x0, #0x18]
L0030  cmp      w21, w8
L0031  b.ge     L0048
L0032  ldr      x0, [x20, #0x10]
L0033  cbz      x0, L0047
L0034  ldr      x1, [x22]
L0035  bl       ext_0003
L0036  cbz      x0, L0047
L0037  ldr      x2, [x23]
L0038  mov      w1, w21
L0039  bl       ext_0004
L0040  cbz      x0, L0044
L0041  ldr      w8, [x0, #0x10]
L0042  cmp      w8, w19
L0043  b.eq     L0049
L0044  ldr      x0, [x20, #0x10]
L0045  add      w21, w21, #1
L0046  cbnz     x0, L0026
L0047  bl       ext_0005
L0048  mov      x0, xzr
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  ldp      x23, x22, [sp], #0x30
L0052  ret
