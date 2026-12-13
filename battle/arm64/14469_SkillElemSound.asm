; 97685  SkillElemSound::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x66f]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x900]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x66f]
L0012  mov      x0, x20
L0013  mov      x1, x19
L0014  bl       SkillElemData::Clone
L0015  cbz      x19, L0040
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0x900]
L0018  ldr      x9, [x19]
L0019  ldr      x8, [x8]
L0020  ldrb     w11, [x9, #0x130]
L0021  ldrb     w10, [x8, #0x130]
L0022  cmp      w11, w10
L0023  b.lo     L0040
L0024  ldr      x9, [x9, #0xc8]
L0025  add      x9, x9, x10, lsl #3
L0026  ldur     x9, [x9, #-8]
L0027  cmp      x9, x8
L0028  b.ne     L0040
L0029  ldr      x0, [x20, #0x58]
L0030  cbz      x0, L0040
L0031  ldr      x8, [x0]
L0032  ldr      x1, [x19, #0x58]
L0033  ldp      x9, x2, [x8, #0x178]
L0034  blr      x9
L0035  ldrb     w8, [x19, #0x60]
L0036  strb     w8, [x20, #0x60]
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldp      x21, x20, [sp], #0x20
L0039  ret
L0040  bl       ext_00011

; 97686  SkillElemSound::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x670]
L0005  ldr      x21, [x21, #0x8f8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x8f8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x670]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, xzr
L0016  mov      x20, x0
L0017  bl       ext_00015
L0018  str      x20, [x19, #0x58]
L0019  mov      x0, x19
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        SkillElemData::.ctor
