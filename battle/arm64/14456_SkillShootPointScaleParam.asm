; 97665  SkillShootPointScaleParam::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x65c]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x798]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x65c]
L0012  cbz      x19, L0045
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x798]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0045
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0045
L0026  ldr      w8, [x19, #0x10]
L0027  str      w8, [x20, #0x10]
L0028  ldr      x8, [x19, #0x20]
L0029  str      x8, [x20, #0x20]
L0030  ldr      x8, [x19, #0x28]
L0031  str      x8, [x20, #0x28]
L0032  ldr      x8, [x19, #0x30]
L0033  str      x8, [x20, #0x30]
L0034  ldr      x8, [x19, #0x38]
L0035  str      x8, [x20, #0x38]
L0036  ldrb     w8, [x19, #0x41]
L0037  strb     w8, [x20, #0x41]
L0038  ldr      x8, [x19, #0x18]
L0039  str      x8, [x20, #0x18]
L0040  ldrb     w8, [x19, #0x40]
L0041  strb     w8, [x20, #0x40]
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldp      x21, x20, [sp], #0x20
L0044  ret
L0045  bl       ext_00011

; 97666  SkillShootPointScaleParam::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x65d]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x65d]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       ext_00016
L0017  mov      w0, wzr
L0018  mov      x1, xzr
L0019  bl       FP::op_Implicit
L0020  str      x0, [x19, #0x18]
L0021  mov      w0, wzr
L0022  mov      x1, xzr
L0023  bl       FP::op_Implicit
L0024  str      x0, [x19, #0x20]
L0025  mov      w0, wzr
L0026  mov      x1, xzr
L0027  bl       FP::op_Implicit
L0028  str      x0, [x19, #0x28]
L0029  mov      w0, wzr
L0030  mov      x1, xzr
L0031  bl       FP::op_Implicit
L0032  str      x0, [x19, #0x30]
L0033  mov      w0, wzr
L0034  mov      x1, xzr
L0035  bl       FP::op_Implicit
L0036  str      x0, [x19, #0x38]
L0037  mov      x0, x19
L0038  ldp      x19, x30, [sp, #0x10]
L0039  mov      x1, xzr
L0040  ldp      x21, x20, [sp], #0x20
L0041  b        ext_00015
