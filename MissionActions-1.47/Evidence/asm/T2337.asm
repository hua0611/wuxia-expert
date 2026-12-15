; 22361  C4Game.UICommonCfg::GetSliderProgressValue
L0000  str      d8, [sp, #-0x40]!
L0001  str      x24, [sp, #8]
L0002  stp      x23, x22, [sp, #0x10]
L0003  stp      x21, x20, [sp, #0x20]
L0004  stp      x19, x30, [sp, #0x30]
L0005  adrp     x21, ext_0000
L0006  ldrb     w8, [x21, #0xf38]
L0007  mov      x20, x1
L0008  mov      w19, w0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x538]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x548]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0xf38]
L0018  fmov     s8, wzr
L0019  cbz      x20, L0057
L0020  ldr      w22, [x20, #0x18]
L0021  cmp      w22, #1
L0022  b.lt     L0057
L0023  adrp     x23, ext_0001
L0024  ldr      x23, [x23, #0x548]
L0025  mov      x0, x20
L0026  mov      w1, wzr
L0027  fmov     s8, #1.00000000
L0028  ldr      x2, [x23]
L0029  bl       ext_0003
L0030  cmp      w0, w19
L0031  b.ge     L0046
L0032  mov      w21, wzr
L0033  ldr      w8, [x20, #0x18]
L0034  add      w21, w21, #1
L0035  cmp      w21, w8
L0036  b.ge     L0057
L0037  ldr      x2, [x23]
L0038  mov      w24, w0
L0039  mov      x0, x20
L0040  mov      w1, w21
L0041  bl       ext_0003
L0042  cmp      w0, w19
L0043  b.lt     L0033
L0044  scvtf    s0, w21
L0045  b        L0048
L0046  mov      w24, wzr
L0047  fmov     s0, wzr
L0048  sub      w8, w19, w24
L0049  sub      w9, w0, w24
L0050  scvtf    s2, w8
L0051  scvtf    s3, w9
L0052  scvtf    s1, w22
L0053  fdiv     s2, s2, s3
L0054  fdiv     s1, s8, s1
L0055  fadd     s0, s2, s0
L0056  fmul     s8, s1, s0
L0057  ldp      x19, x30, [sp, #0x30]
L0058  ldp      x21, x20, [sp, #0x20]
L0059  ldp      x23, x22, [sp, #0x10]
L0060  ldr      x24, [sp, #8]
L0061  mov      v0.16b, v8.16b
L0062  ldr      d8, [sp], #0x40
L0063  ret
