; 97643  SkillElemRotate::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x64a]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x870]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x64a]
L0012  mov      x0, x20
L0013  mov      x1, x19
L0014  bl       SkillElemData::Clone
L0015  cbz      x19, L0042
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0x870]
L0018  ldr      x9, [x19]
L0019  ldr      x8, [x8]
L0020  ldrb     w11, [x9, #0x130]
L0021  ldrb     w10, [x8, #0x130]
L0022  cmp      w11, w10
L0023  b.lo     L0042
L0024  ldr      x9, [x9, #0xc8]
L0025  add      x9, x9, x10, lsl #3
L0026  ldur     x9, [x9, #-8]
L0027  cmp      x9, x8
L0028  b.ne     L0042
L0029  ldr      w8, [x19, #0x58]
L0030  ldr      x0, [x20, #0x60]
L0031  str      w8, [x20, #0x58]
L0032  cbz      x0, L0042
L0033  ldr      x8, [x0]
L0034  ldr      x1, [x19, #0x60]
L0035  ldp      x9, x2, [x8, #0x178]
L0036  blr      x9
L0037  ldr      x8, [x19, #0x68]
L0038  str      x8, [x20, #0x68]
L0039  ldp      x19, x30, [sp, #0x10]
L0040  ldp      x21, x20, [sp], #0x20
L0041  ret
L0042  bl       ext_00011

; 97644  SkillElemRotate::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x20, #0x64b]
L0007  ldr      x22, [x22, #0x868]
L0008  ldr      x21, [x21, #0x698]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x868]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x64b]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  mov      x20, x0
L0022  bl       SkillRotateCurveData::.ctor
L0023  str      x20, [x19, #0x60]
L0024  ldr      x0, [x21]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  mov      w0, #-1
L0029  mov      x1, xzr
L0030  bl       FP::op_Implicit
L0031  str      x0, [x19, #0x68]
L0032  mov      x0, x19
L0033  ldp      x19, x30, [sp, #0x20]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  ldr      x22, [sp], #0x30
L0036  b        SkillElemData::.ctor
