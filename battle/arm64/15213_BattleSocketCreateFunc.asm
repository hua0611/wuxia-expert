; 102445  BattleSocketCreateFunc::.ctor(object, method)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x2, #8]
L0003  stp      x1, x2, [x0, #0x20]
L0004  mov      x19, x0
L0005  mov      x20, x1
L0006  str      x8, [x0, #0x10]
L0007  ldrb     w21, [x2, #0x52]
L0008  str      x0, [x0, #0x40]
L0009  mov      x0, x2
L0010  bl       ext_00311
L0011  tbz      w0, #0, L0017
L0012  cbnz     w21, L0018
L0013  adrp     x8, ext_00436
L0014  add      x8, x8, #0xd74
L0015  str      x8, [x19, #0x18]
L0016  b        L0022
L0017  cbz      x20, L0028
L0018  ldr      x8, [x19, #0x10]
L0019  ldr      x9, [x19, #0x20]
L0020  str      x8, [x19, #0x18]
L0021  str      x9, [x19, #0x40]
L0022  adrp     x8, ext_00436
L0023  add      x8, x8, #0xd2c
L0024  str      x8, [x19, #0x38]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  ret
L0028  adrp     x1, ext_00313
L0029  add      x1, x1, #0xc9
L0030  mov      x0, xzr
L0031  bl       ext_00314
L0032  mov      x1, xzr
L0033  bl       ext_00021

; 102446  BattleSocketCreateFunc::Invoke()
L0000  ldr      x8, [x0, #0x40]
L0001  ldr      x2, [x0, #0x18]
L0002  ldr      x1, [x0, #0x28]
L0003  mov      x0, x8
L0004  br       x2
