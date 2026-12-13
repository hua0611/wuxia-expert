; 101696  GPSkillHeroAwakening::OnInit()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x9e0]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x9e0]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0052
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0052
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0053
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  str      w0, [x19, #0x20]
L0028  cbz      x8, L0052
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0052
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0053
L0034  add      x0, x8, #0x28
L0035  mov      x1, xzr
L0036  bl       FP::AsInt
L0037  ldr      x8, [x19, #0x18]
L0038  str      w0, [x19, #0x24]
L0039  cbz      x8, L0052
L0040  ldr      x8, [x8, #0x18]
L0041  cbz      x8, L0052
L0042  ldr      w9, [x8, #0x18]
L0043  cmp      w9, #2
L0044  b.ls     L0053
L0045  add      x0, x8, #0x30
L0046  mov      x1, xzr
L0047  bl       FP::AsInt
L0048  str      w0, [x19, #0x28]
L0049  ldp      x19, x30, [sp, #0x10]
L0050  ldr      x20, [sp], #0x20
L0051  ret
L0052  bl       ext_00011
L0053  bl       ext_00012

; 101697  GPSkillHeroAwakening::OnStart()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x9e1]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0x5a8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x9e1]
L0011  ldr      w8, [x19, #0x20]
L0012  cmp      w8, #6
L0013  b.lo     L0017
L0014  sub      w9, w8, #7
L0015  cmp      w9, #1
L0016  b.hi     L0045
L0017  ldr      x9, [x19, #0x10]
L0018  cbz      x9, L0054
L0019  ldr      x9, [x9, #0x58]
L0020  cbz      x9, L0054
L0021  ldr      x0, [x9, #0x70]
L0022  cbz      x0, L0054
L0023  adrp     x11, ext_00202
L0024  ldr      x11, [x11, #0x5a8]
L0025  ldr      w12, [x0, #0x1c]
L0026  ldp      w1, w10, [x19, #0x24]
L0027  ldr      x9, [x0, #0x10]
L0028  ldr      x11, [x11]
L0029  add      w12, w12, #1
L0030  str      w12, [x0, #0x1c]
L0031  cbz      x9, L0054
L0032  ldrsw    x12, [x0, #0x18]
L0033  ldr      w13, [x9, #0x18]
L0034  and      x2, x8, #0xff
L0035  bfi      x1, x10, #0x20, #0x20
L0036  cmp      w12, w13
L0037  b.hs     L0048
L0038  add      w8, w12, #1
L0039  mov      w10, #0xc
L0040  str      w8, [x0, #0x18]
L0041  nop
L0042  madd     x8, x12, x10, x9
L0043  str      x1, [x8, #0x20]
L0044  str      w2, [x8, #0x28]
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldr      x20, [sp], #0x20
L0047  ret
L0048  ldr      x8, [x11, #0x20]
L0049  ldp      x19, x30, [sp, #0x10]
L0050  ldr      x8, [x8, #0xc0]
L0051  ldr      x3, [x8, #0x70]
L0052  ldr      x20, [sp], #0x20
L0053  b        ext_00481
L0054  bl       ext_00011

; 101698  GPSkillHeroAwakening::.ctor()
L0000  mov      x1, xzr
L0001  b        GamePlaySkillBase::.ctor
