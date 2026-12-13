; 97699  SkillShootTestParam::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x67c]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x728]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x67c]
L0012  cbz      x19, L0054
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x728]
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
L0027  ldr      x0, [x20, #0x18]
L0028  str      w8, [x20, #0x10]
L0029  cbz      x0, L0054
L0030  ldr      x8, [x0]
L0031  ldr      x1, [x19, #0x18]
L0032  ldp      x9, x2, [x8, #0x178]
L0033  blr      x9
L0034  ldr      x0, [x20, #0x20]
L0035  cbz      x0, L0054
L0036  ldr      x8, [x0]
L0037  ldr      x1, [x19, #0x20]
L0038  ldp      x9, x2, [x8, #0x178]
L0039  blr      x9
L0040  ldr      x0, [x20, #0x28]
L0041  cbz      x0, L0054
L0042  ldr      x8, [x0]
L0043  ldr      x1, [x19, #0x28]
L0044  ldp      x9, x2, [x8, #0x178]
L0045  blr      x9
L0046  ldr      x0, [x20, #0x30]
L0047  cbz      x0, L0054
L0048  ldr      x8, [x0]
L0049  ldr      x1, [x19, #0x30]
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldp      x3, x2, [x8, #0x178]
L0052  ldp      x21, x20, [sp], #0x20
L0053  br       x3
L0054  bl       ext_00011

; 97700  SkillShootTestParam::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x24, ext_00001
L0006  adrp     x23, ext_00001
L0007  adrp     x22, ext_00001
L0008  adrp     x21, ext_00001
L0009  ldrb     w8, [x20, #0x67d]
L0010  ldr      x24, [x24, #0x730]
L0011  ldr      x23, [x23, #0x738]
L0012  ldr      x22, [x22, #0x740]
L0013  ldr      x21, [x21, #0x748]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x748]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x738]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x740]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0x730]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0x67d]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  mov      x20, x0
L0033  bl       SkillShootCenterParam::.ctor
L0034  str      x20, [x19, #0x18]
L0035  ldr      x0, [x23]
L0036  bl       ext_00004
L0037  mov      x20, x0
L0038  bl       SkillAttackRange::.ctor
L0039  str      x20, [x19, #0x20]
L0040  ldr      x0, [x22]
L0041  bl       ext_00004
L0042  mov      x20, x0
L0043  bl       SkillAttackRect::.ctor
L0044  str      x20, [x19, #0x28]
L0045  ldr      x0, [x21]
L0046  bl       ext_00004
L0047  mov      x20, x0
L0048  bl       SkillAttackDynamicRay::.ctor
L0049  str      x20, [x19, #0x30]
L0050  mov      x0, x19
L0051  ldp      x19, x30, [sp, #0x30]
L0052  ldp      x21, x20, [sp, #0x20]
L0053  ldp      x23, x22, [sp, #0x10]
L0054  mov      x1, xzr
L0055  ldr      x24, [sp], #0x40
L0056  b        ext_00015
