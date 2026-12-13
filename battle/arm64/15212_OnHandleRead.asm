; 102443  OnHandleRead::.ctor(object, method)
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
L0012  cmp      w21, #3
L0013  b.ne     L0024
L0014  adrp     x8, ext_00436
L0015  add      x8, x8, #0xd14
L0016  b        L0021
L0017  cmp      w21, #2
L0018  b.ne     L0023
L0019  adrp     x8, ext_00436
L0020  add      x8, x8, #0xcec
L0021  str      x8, [x19, #0x18]
L0022  b        L0028
L0023  cbz      x20, L0034
L0024  ldr      x8, [x19, #0x10]
L0025  ldr      x9, [x19, #0x20]
L0026  str      x8, [x19, #0x18]
L0027  str      x9, [x19, #0x40]
L0028  adrp     x8, ext_00436
L0029  add      x8, x8, #0xc8c
L0030  str      x8, [x19, #0x38]
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldp      x21, x20, [sp], #0x20
L0033  ret
L0034  adrp     x1, ext_00313
L0035  add      x1, x1, #0xc9
L0036  mov      x0, xzr
L0037  bl       ext_00314
L0038  mov      x1, xzr
L0039  bl       ext_00021

; 102444  OnHandleRead::Invoke(data, dataLen, endPoint)
L0000  ldr      x8, [x0, #0x40]
L0001  ldr      x5, [x0, #0x18]
L0002  ldr      x4, [x0, #0x28]
L0003  mov      x0, x8
L0004  br       x5
