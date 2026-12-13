; 97570  SkillXuliAnimTriggerInfo::get_HaveTriggerId()
L0000  ldr      w8, [x0, #0x1c]
L0001  tbz      w8, #0x1f, L0008
L0002  ldr      w8, [x0, #0x20]
L0003  tbz      w8, #0x1f, L0008
L0004  ldr      w8, [x0, #0x24]
L0005  tbz      w8, #0x1f, L0008
L0006  ldr      w8, [x0, #0x28]
L0007  tbnz     w8, #0x1f, L0010
L0008  mov      w0, #1
L0009  ret
L0010  ldr      w8, [x0, #0x2c]
L0011  mvn      w8, w8
L0012  lsr      w0, w8, #0x1f
L0013  ret

; 97571  SkillXuliAnimTriggerInfo::ContainsTriggerId(triggerId)
L0000  ldr      w8, [x0, #0x1c]
L0001  cmp      w8, w1
L0002  b.eq     L0012
L0003  ldr      w8, [x0, #0x20]
L0004  cmp      w8, w1
L0005  b.eq     L0012
L0006  ldr      w8, [x0, #0x24]
L0007  cmp      w8, w1
L0008  b.eq     L0012
L0009  ldr      w8, [x0, #0x28]
L0010  cmp      w8, w1
L0011  b.ne     L0014
L0012  mov      w0, #1
L0013  ret
L0014  ldr      w8, [x0, #0x2c]
L0015  cmp      w8, w1
L0016  cset     w0, eq
L0017  ret

; 97572  SkillXuliAnimTriggerInfo::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x607]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x6c8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x607]
L0012  cbz      x19, L0037
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x6c8]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0037
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0037
L0026  ldr      x8, [x19, #0x10]
L0027  str      x8, [x20, #0x10]
L0028  ldrb     w8, [x19, #0x18]
L0029  strb     w8, [x20, #0x18]
L0030  ldur     q0, [x19, #0x1c]
L0031  stur     q0, [x20, #0x1c]
L0032  ldr      w8, [x19, #0x2c]
L0033  str      w8, [x20, #0x2c]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 97573  SkillXuliAnimTriggerInfo::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x608]
L0005  ldr      x21, [x21, #0x6d0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x6d0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x608]
L0013  ldr      x8, [x21]
L0014  mov      x9, #-1
L0015  stur     x9, [x19, #0x1c]
L0016  stur     x9, [x19, #0x24]
L0017  str      x8, [x19, #0x10]
L0018  str      w9, [x19, #0x2c]
L0019  mov      x0, x19
L0020  ldp      x19, x30, [sp, #0x10]
L0021  mov      x1, xzr
L0022  ldp      x21, x20, [sp], #0x20
L0023  b        ext_00015
