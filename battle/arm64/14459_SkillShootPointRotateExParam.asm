; 97671  SkillShootPointRotateExParam::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x662]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x8d0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x662]
L0012  cbz      x19, L0044
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x8d0]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0044
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0044
L0026  ldr      w8, [x19, #0x10]
L0027  ldr      x0, [x20, #0x38]
L0028  str      w8, [x20, #0x10]
L0029  ldr      x8, [x19, #0x18]
L0030  str      x8, [x20, #0x18]
L0031  ldr      x8, [x19, #0x20]
L0032  str      x8, [x20, #0x20]
L0033  ldr      x8, [x19, #0x28]
L0034  str      x8, [x20, #0x28]
L0035  ldrb     w8, [x19, #0x30]
L0036  strb     w8, [x20, #0x30]
L0037  cbz      x0, L0044
L0038  ldr      x8, [x0]
L0039  ldr      x1, [x19, #0x38]
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldp      x3, x2, [x8, #0x178]
L0042  ldp      x21, x20, [sp], #0x20
L0043  br       x3
L0044  bl       ext_00011

; 97672  SkillShootPointRotateExParam::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x663]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x8d8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x663]
L0016  ldr      x0, [x20]
L0017  adrp     x20, ext_00001
L0018  ldr      w8, [x0, #0xe0]
L0019  ldr      x20, [x20, #0x8d8]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      w0, wzr
L0023  mov      x1, xzr
L0024  bl       FP::op_Implicit
L0025  str      x0, [x19, #0x18]
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  bl       FP::op_Implicit
L0029  str      x0, [x19, #0x20]
L0030  mov      w0, wzr
L0031  mov      x1, xzr
L0032  bl       FP::op_Implicit
L0033  str      x0, [x19, #0x28]
L0034  ldr      x0, [x20]
L0035  bl       ext_00004
L0036  mov      x20, x0
L0037  bl       SkillShootPointBacktrackParam::.ctor
L0038  str      x20, [x19, #0x38]
L0039  mov      x0, x19
L0040  ldp      x19, x30, [sp, #0x10]
L0041  mov      x1, xzr
L0042  ldp      x21, x20, [sp], #0x20
L0043  b        ext_00015
