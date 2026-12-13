; 97596  SkillBulletHitLayerMask::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x61f]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x7a0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x61f]
L0012  cbz      x19, L0039
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x7a0]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0039
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0039
L0026  ldrb     w8, [x19, #0x10]
L0027  strb     w8, [x20, #0x10]
L0028  ldrb     w8, [x19, #0x11]
L0029  strb     w8, [x20, #0x11]
L0030  ldrb     w8, [x19, #0x12]
L0031  strb     w8, [x20, #0x12]
L0032  ldrb     w8, [x19, #0x13]
L0033  strb     w8, [x20, #0x13]
L0034  ldrb     w8, [x19, #0x14]
L0035  strb     w8, [x20, #0x14]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  ret
L0039  bl       ext_00011

; 97597  SkillBulletHitLayerMask::.ctor()
L0000  mov      w8, #0x1010101
L0001  mov      x1, xzr
L0002  strb     w8, [x0, #0x14]
L0003  str      w8, [x0, #0x10]
L0004  b        ext_00015
