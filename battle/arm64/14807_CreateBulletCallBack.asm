; 99894  CreateBulletCallBack::.ctor(object, method)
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
L0011  tbz      w0, #0, L0018
L0012  cmp      w21, #2
L0013  b.ne     L0019
L0014  adrp     x8, ext_00312
L0015  add      x8, x8, #0x3ac
L0016  str      x8, [x19, #0x18]
L0017  b        L0023
L0018  cbz      x20, L0029
L0019  ldr      x8, [x19, #0x10]
L0020  ldr      x9, [x19, #0x20]
L0021  str      x8, [x19, #0x18]
L0022  str      x9, [x19, #0x40]
L0023  adrp     x8, ext_00312
L0024  add      x8, x8, #0x354
L0025  str      x8, [x19, #0x38]
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldp      x21, x20, [sp], #0x20
L0028  ret
L0029  adrp     x1, ext_00313
L0030  add      x1, x1, #0xc9
L0031  mov      x0, xzr
L0032  bl       ext_00314
L0033  mov      x1, xzr
L0034  bl       ext_00021

; 99895  CreateBulletCallBack::Invoke(bulletType, bullet)
L0000  ldr      x8, [x0, #0x40]
L0001  ldr      x4, [x0, #0x18]
L0002  ldr      x3, [x0, #0x28]
L0003  mov      x0, x8
L0004  br       x4
