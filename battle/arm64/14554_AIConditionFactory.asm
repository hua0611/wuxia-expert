; 98258  AIConditionFactory::Create(conditionType)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x76e]
L0004  mov      w19, w0
L0005  tbnz     w8, #0, L0023
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x220]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x228]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x230]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x238]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x240]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0x76e]
L0023  cmp      w19, #4
L0024  b.hi     L0034
L0025  adrp     x8, ext_00174
L0026  add      x8, x8, #0x30
L0027  ldr      x8, [x8, w19, sxtw #3]
L0028  ldr      x0, [x8]
L0029  bl       ext_00004
L0030  mov      x19, x0
L0031  bl       AICondition::.ctor
L0032  mov      x0, x19
L0033  b        L0035
L0034  mov      x0, xzr
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x20, [sp], #0x20
L0037  ret
