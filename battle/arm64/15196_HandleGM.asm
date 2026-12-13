; 102303  HandleGM::.ctor(object, method)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  ldr      x8, [x2, #8]
L0004  stp      x1, x2, [x0, #0x20]
L0005  mov      x19, x0
L0006  mov      x20, x2
L0007  str      x8, [x0, #0x10]
L0008  ldrb     w22, [x2, #0x52]
L0009  str      x0, [x0, #0x40]
L0010  mov      x0, x2
L0011  mov      x21, x1
L0012  bl       ext_00311
L0013  tbz      w0, #0, L0019
L0014  cmp      w22, #1
L0015  b.ne     L0021
L0016  adrp     x8, ext_00436
L0017  add      x8, x8, #0xb08
L0018  b        L0050
L0019  cbz      w22, L0026
L0020  cbz      x21, L0058
L0021  ldr      x8, [x19, #0x10]
L0022  ldr      x9, [x19, #0x20]
L0023  str      x8, [x19, #0x18]
L0024  str      x9, [x19, #0x40]
L0025  b        L0051
L0026  ldrb     w8, [x19, #0x70]
L0027  cbz      w8, L0038
L0028  mov      x0, x20
L0029  bl       ext_00521
L0030  mov      w21, w0
L0031  mov      x0, x20
L0032  bl       ext_00522
L0033  tbz      w21, #0, L0041
L0034  tbz      w0, #0, L0045
L0035  adrp     x8, ext_00436
L0036  add      x8, x8, #0xc00
L0037  b        L0050
L0038  adrp     x8, ext_00436
L0039  add      x8, x8, #0xae8
L0040  b        L0050
L0041  tbz      w0, #0, L0048
L0042  adrp     x8, ext_00436
L0043  add      x8, x8, #0xb40
L0044  b        L0050
L0045  adrp     x8, ext_00436
L0046  add      x8, x8, #0xbc4
L0047  b        L0050
L0048  adrp     x8, ext_00436
L0049  add      x8, x8, #0xb18
L0050  str      x8, [x19, #0x18]
L0051  adrp     x8, ext_00436
L0052  add      x8, x8, #0xaa0
L0053  str      x8, [x19, #0x38]
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldr      x22, [sp], #0x30
L0057  ret
L0058  adrp     x1, ext_00313
L0059  add      x1, x1, #0xc9
L0060  mov      x0, xzr
L0061  bl       ext_00314
L0062  mov      x1, xzr
L0063  bl       ext_00021

; 102304  HandleGM::Invoke(parms)
L0000  ldr      x8, [x0, #0x40]
L0001  ldr      x3, [x0, #0x18]
L0002  ldr      x2, [x0, #0x28]
L0003  mov      x0, x8
L0004  br       x3
