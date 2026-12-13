; 99474  <>c__DisplayClass24_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 99475  <>c__DisplayClass24_0::<TriggerMoreState>b__0()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xea6]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00018
L0007  ldr      x0, [x0, #0xc70]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xea6]
L0011  ldr      x0, [x19, #0x10]
L0012  cbz      x0, L0028
L0013  ldr      w8, [x0, #0x1c]
L0014  adrp     x9, ext_00018
L0015  ldr      x9, [x9, #0xc70]
L0016  mov      x3, xzr
L0017  sub      w8, w8, #1
L0018  str      w8, [x0, #0x1c]
L0019  ldr      x1, [x19, #0x18]
L0020  ldr      x2, [x9]
L0021  bl       MonsterMoreAnimStateCmpt::TriggerMoreState
L0022  ldr      x0, [x19, #0x10]
L0023  cbz      x0, L0028
L0024  ldp      x19, x30, [sp, #0x10]
L0025  mov      x1, xzr
L0026  ldr      x20, [sp], #0x20
L0027  b        MonsterMoreAnimStateCmpt::InitData
L0028  bl       ext_00011
