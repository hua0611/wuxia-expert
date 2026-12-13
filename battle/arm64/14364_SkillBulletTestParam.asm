; 97594  SkillBulletTestParam::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x61d]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x788]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x61d]
L0012  cbz      x19, L0054
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x788]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0054
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0054
L0026  ldr      w8, [x19, #0x10]
L0027  ldr      x0, [x20, #0x28]
L0028  str      w8, [x20, #0x10]
L0029  ldr      x8, [x19, #0x18]
L0030  str      x8, [x20, #0x18]
L0031  ldrb     w8, [x19, #0x24]
L0032  strb     w8, [x20, #0x24]
L0033  ldr      w8, [x19, #0x20]
L0034  str      w8, [x20, #0x20]
L0035  cbz      x0, L0054
L0036  ldr      x8, [x0]
L0037  ldr      x1, [x19, #0x28]
L0038  ldp      x9, x2, [x8, #0x178]
L0039  blr      x9
L0040  ldr      x0, [x20, #0x30]
L0041  cbz      x0, L0054
L0042  ldr      x8, [x0]
L0043  ldr      x1, [x19, #0x30]
L0044  ldp      x9, x2, [x8, #0x178]
L0045  blr      x9
L0046  ldr      x0, [x20, #0x38]
L0047  cbz      x0, L0054
L0048  ldr      x8, [x0]
L0049  ldr      x1, [x19, #0x38]
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldp      x3, x2, [x8, #0x178]
L0052  ldp      x21, x20, [sp], #0x20
L0053  br       x3
L0054  bl       ext_00011

; 97595  SkillBulletTestParam::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0x61e]
L0006  ldr      x20, [x20, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x790]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x798]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x728]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0x61e]
L0023  mov      w8, #1
L0024  str      w8, [x19, #0x10]
L0025  ldr      x0, [x20]
L0026  adrp     x23, ext_00001
L0027  adrp     x22, ext_00001
L0028  adrp     x21, ext_00001
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x23, [x23, #0x728]
L0031  ldr      x22, [x22, #0x790]
L0032  ldr      x21, [x21, #0x798]
L0033  cbnz     w8, L0036
L0034  bl       ext_00016
L0035  ldr      x0, [x20]
L0036  ldr      x8, [x0, #0xb8]
L0037  ldr      x8, [x8, #0x50]
L0038  str      x8, [x19, #0x18]
L0039  ldr      x0, [x23]
L0040  bl       ext_00004
L0041  mov      x20, x0
L0042  bl       SkillShootTestParam::.ctor
L0043  str      x20, [x19, #0x28]
L0044  ldr      x0, [x22]
L0045  bl       ext_00004
L0046  mov      x20, x0
L0047  bl       SkillShootPointFireCount::.ctor
L0048  str      x20, [x19, #0x30]
L0049  ldr      x0, [x21]
L0050  bl       ext_00004
L0051  mov      x20, x0
L0052  bl       SkillShootPointScaleParam::.ctor
L0053  str      x20, [x19, #0x38]
L0054  mov      x0, x19
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  mov      x1, xzr
L0058  ldp      x23, x22, [sp], #0x30
L0059  b        ext_00015
