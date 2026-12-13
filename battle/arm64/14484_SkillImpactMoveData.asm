; 97703  SkillImpactMoveData::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x67f]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x7c0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x67f]
L0012  cbz      x19, L0039
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x7c0]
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
L0026  ldr      w8, [x19, #0x10]
L0027  str      w8, [x20, #0x10]
L0028  ldrb     w8, [x19, #0x14]
L0029  strb     w8, [x20, #0x14]
L0030  ldr      x8, [x19, #0x18]
L0031  str      x8, [x20, #0x18]
L0032  ldr      x8, [x19, #0x20]
L0033  str      x8, [x20, #0x20]
L0034  ldr      x8, [x19, #0x28]
L0035  str      x8, [x20, #0x28]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  ret
L0039  bl       ext_00011

; 97704  SkillImpactMoveData::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x680]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x680]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      w0, #2
L0020  mov      x1, xzr
L0021  ldr      x8, [x8, #0x18]
L0022  str      x8, [x19, #0x18]
L0023  bl       FP::op_Implicit
L0024  ldr      x8, [x20]
L0025  mov      x2, xzr
L0026  ldr      x8, [x8, #0xb8]
L0027  ldr      x1, [x8, #0x50]
L0028  bl       FP::op_Multiply
L0029  str      x0, [x19, #0x20]
L0030  ldr      x8, [x20]
L0031  mov      x0, x19
L0032  mov      x1, xzr
L0033  ldr      x8, [x8, #0xb8]
L0034  ldr      x8, [x8, #0x18]
L0035  str      x8, [x19, #0x28]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  b        ext_00015
