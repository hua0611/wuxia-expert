; 97667  SkillShootPointRotateParam::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x65e]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x8c8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x65e]
L0012  cbz      x19, L0040
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x8c8]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0040
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0040
L0026  ldr      x8, [x19, #0x10]
L0027  ldr      x0, [x20, #0x28]
L0028  str      x8, [x20, #0x10]
L0029  ldr      x8, [x19, #0x18]
L0030  str      x8, [x20, #0x18]
L0031  ldr      x8, [x19, #0x20]
L0032  str      x8, [x20, #0x20]
L0033  cbz      x0, L0040
L0034  ldr      x8, [x0]
L0035  ldr      x1, [x19, #0x28]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x3, x2, [x8, #0x178]
L0038  ldp      x21, x20, [sp], #0x20
L0039  br       x3
L0040  bl       ext_00011

; 97668  SkillShootPointRotateParam::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x65f]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x8d0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x65f]
L0016  ldr      x0, [x20]
L0017  adrp     x21, ext_00001
L0018  ldr      w8, [x0, #0xe0]
L0019  ldr      x21, [x21, #0x8d0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      w0, wzr
L0023  mov      x1, xzr
L0024  bl       FP::op_Implicit
L0025  str      x0, [x19, #0x10]
L0026  ldr      x8, [x20]
L0027  mov      w0, #0xb4
L0028  mov      x1, xzr
L0029  ldr      x8, [x8, #0xb8]
L0030  ldr      x8, [x8, #0x18]
L0031  str      x8, [x19, #0x18]
L0032  bl       FP::op_Implicit
L0033  str      x0, [x19, #0x20]
L0034  ldr      x0, [x21]
L0035  bl       ext_00004
L0036  mov      x20, x0
L0037  bl       SkillShootPointRotateExParam::.ctor
L0038  str      x20, [x19, #0x28]
L0039  mov      x0, x19
L0040  ldp      x19, x30, [sp, #0x10]
L0041  mov      x1, xzr
L0042  ldp      x21, x20, [sp], #0x20
L0043  b        ext_00015
