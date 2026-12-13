; 98503  ActorVisualRuntime::.ctor(entity)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xc62]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xc62]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x21]
L0020  ldr      x8, [x0, #0xb8]
L0021  mov      w9, #0x3f800000
L0022  mov      x0, x20
L0023  mov      x1, xzr
L0024  ldr      x8, [x8, #0x18]
L0025  str      w9, [x20, #0x2c]
L0026  str      x8, [x20, #0x18]
L0027  bl       ext_00015
L0028  str      x19, [x20, #0x10]
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldr      x22, [sp], #0x30
L0032  ret

; 98504  ActorVisualRuntime::get_SkillAnimName()
L0000  ldr      x0, [x0, #0x20]
L0001  ret

; 98505  ActorVisualRuntime::set_SkillAnimName(value)
L0000  str      x30, [sp, #-0x10]!
L0001  mov      x8, x0
L0002  ldr      x0, [x0, #0x10]
L0003  str      x1, [x8, #0x20]
L0004  cbz      x0, L0012
L0005  mov      w1, #0x68
L0006  mov      w3, #1
L0007  mov      x2, xzr
L0008  mov      w4, wzr
L0009  mov      x5, xzr
L0010  ldr      x30, [sp], #0x10
L0011  b        Entity::SendVisualEvent
L0012  bl       ext_00011

; 98506  ActorVisualRuntime::get_SkillAnimIndex()
L0000  ldr      w0, [x0, #0x28]
L0001  ret

; 98507  ActorVisualRuntime::set_SkillAnimIndex(value)
L0000  str      x30, [sp, #-0x10]!
L0001  mov      x8, x0
L0002  ldr      x0, [x0, #0x10]
L0003  str      w1, [x8, #0x28]
L0004  cbz      x0, L0012
L0005  mov      w1, #0x67
L0006  mov      w3, #1
L0007  mov      x2, xzr
L0008  mov      w4, wzr
L0009  mov      x5, xzr
L0010  ldr      x30, [sp], #0x10
L0011  b        Entity::SendVisualEvent
L0012  bl       ext_00011

; 98508  ActorVisualRuntime::get_SkillAnimScale()
L0000  ldr      s0, [x0, #0x2c]
L0001  ret
