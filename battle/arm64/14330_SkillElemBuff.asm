; 97576  SkillElemBuff::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x60b]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x700]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x60b]
L0012  mov      x0, x20
L0013  mov      x1, x19
L0014  bl       SkillElemData::Clone
L0015  cbz      x19, L0049
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0x700]
L0018  ldr      x9, [x19]
L0019  ldr      x8, [x8]
L0020  ldrb     w11, [x9, #0x130]
L0021  ldrb     w10, [x8, #0x130]
L0022  cmp      w11, w10
L0023  b.lo     L0049
L0024  ldr      x9, [x9, #0xc8]
L0025  add      x9, x9, x10, lsl #3
L0026  ldur     x9, [x9, #-8]
L0027  cmp      x9, x8
L0028  b.ne     L0049
L0029  ldr      w8, [x19, #0x58]
L0030  ldr      x0, [x20, #0x60]
L0031  str      w8, [x20, #0x58]
L0032  ldr      x8, [x19, #0x68]
L0033  str      x8, [x20, #0x68]
L0034  ldr      w8, [x19, #0x70]
L0035  str      w8, [x20, #0x70]
L0036  ldr      x8, [x19, #0x78]
L0037  str      x8, [x20, #0x78]
L0038  ldr      x8, [x19, #0x80]
L0039  str      x8, [x20, #0x80]
L0040  ldrb     w8, [x19, #0x88]
L0041  strb     w8, [x20, #0x88]
L0042  cbz      x0, L0049
L0043  ldr      x8, [x0]
L0044  ldr      x1, [x19, #0x60]
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldp      x3, x2, [x8, #0x178]
L0047  ldp      x21, x20, [sp], #0x20
L0048  br       x3
L0049  bl       ext_00011

; 97577  SkillElemBuff::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x60c]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x60c]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      w0, wzr
L0020  mov      x1, xzr
L0021  ldr      x8, [x8, #0x18]
L0022  str      x8, [x19, #0x78]
L0023  bl       FP::op_Implicit
L0024  str      x0, [x19, #0x80]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldp      x21, x20, [sp], #0x20
L0028  b        SkillElemData::.ctor
