; 99406  BattleSuperSkillItem::get_Progress()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xe7b]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xe7b]
L0013  ldr      x0, [x20]
L0014  ldp      x20, x19, [x19, #0x20]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0018
L0017  bl       ext_00016
L0018  mov      x1, x19
L0019  ldp      x19, x30, [sp, #0x10]
L0020  mov      x0, x20
L0021  mov      x2, xzr
L0022  ldp      x21, x20, [sp], #0x20
L0023  b        FP::op_Division

; 99407  BattleSuperSkillItem::get_IsFullProgress()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xe7c]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xe7c]
L0013  ldr      x0, [x20]
L0014  ldp      x20, x19, [x19, #0x20]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0018
L0017  bl       ext_00016
L0018  mov      x1, x19
L0019  ldp      x19, x30, [sp, #0x10]
L0020  mov      x0, x20
L0021  mov      x2, xzr
L0022  ldp      x21, x20, [sp], #0x20
L0023  b        FP::op_GreaterThanOrEqual

; 99408  BattleSuperSkillItem::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0xe7d]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x20, [x20, #0x588]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x588]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xe7d]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00095
L0024  str      x20, [x19, #0x50]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ext_00015
