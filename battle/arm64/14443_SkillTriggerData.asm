; 97655  SkillTriggerData::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x654]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x8a8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x654]
L0012  cbz      x19, L0035
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x8a8]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0035
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0035
L0026  ldr      x8, [x19, #0x10]
L0027  str      x8, [x20, #0x10]
L0028  ldrb     w8, [x19, #0x18]
L0029  strb     w8, [x20, #0x18]
L0030  ldr      w8, [x19, #0x1c]
L0031  str      w8, [x20, #0x1c]
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldp      x21, x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011

; 97656  SkillTriggerData::.ctor()
L0000  mov      w8, #1
L0001  mov      x1, xzr
L0002  str      w8, [x0, #0x1c]
L0003  b        ext_00015
