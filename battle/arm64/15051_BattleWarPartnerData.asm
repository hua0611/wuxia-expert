; 101463  BattleWarPartnerData::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00202
L0005  adrp     x20, ext_00202
L0006  ldrb     w8, [x21, #0x972]
L0007  ldr      x22, [x22, #0x160]
L0008  ldr      x20, [x20, #0x168]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x168]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x160]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x972]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x20]
L0022  mov      w1, #3
L0023  mov      x20, x0
L0024  bl       ext_00073
L0025  str      x20, [x19, #0x20]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  mov      x1, xzr
L0030  ldr      x22, [sp], #0x30
L0031  b        ext_00015
