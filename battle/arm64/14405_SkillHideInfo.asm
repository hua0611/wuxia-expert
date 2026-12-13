; 97629  SkillHideInfo::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x63c]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x838]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x63c]
L0012  cbz      x19, L0033
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x838]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0033
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0033
L0026  ldr      w8, [x19, #0x10]
L0027  str      w8, [x20, #0x10]
L0028  ldr      x8, [x19, #0x18]
L0029  str      x8, [x20, #0x18]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldp      x21, x20, [sp], #0x20
L0032  ret
L0033  bl       ext_00011

; 97630  SkillHideInfo::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x63d]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x63d]
L0013  mov      w8, #1
L0014  str      w8, [x19, #0x10]
L0015  ldr      x0, [x20]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      w0, wzr
L0020  mov      x1, xzr
L0021  bl       FP::op_Implicit
L0022  str      x0, [x19, #0x18]
L0023  mov      x0, x19
L0024  ldp      x19, x30, [sp, #0x10]
L0025  mov      x1, xzr
L0026  ldp      x21, x20, [sp], #0x20
L0027  b        ext_00015
