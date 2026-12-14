; 102093  WaveFuncCtr::.ctor(logic, mgr)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x20, x1
L0003  mov      x1, xzr
L0004  mov      x19, x2
L0005  mov      x21, x0
L0006  bl       ext_00015
L0007  stp      x20, x19, [x21, #0x10]
L0008  ldp      x19, x30, [sp, #0x10]
L0009  ldp      x21, x20, [sp], #0x20
L0010  ret

; 102094  WaveFuncCtr::CreateWaveFunc(cfg)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0014
L0003  mov      x20, x1
L0004  ldrb     w1, [x1, #0x45]
L0005  mov      x21, x0
L0006  bl       WaveFuncCtr::CreteFunc
L0007  cbz      x0, L0019
L0008  ldr      x8, [x0]
L0009  stp      x20, x21, [x0, #0x10]
L0010  mov      x19, x0
L0011  ldp      x9, x1, [x8, #0x178]
L0012  blr      x9
L0013  b        L0015
L0014  mov      x19, xzr
L0015  mov      x0, x19
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldp      x21, x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011

; 102095  WaveFuncCtr::CreteFunc(type)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xac2]
L0004  mov      w19, w1
L0005  tbnz     w8, #0, L0020
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0xcb0]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xcb8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xcc0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xcc8]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xac2]
L0020  sub      w8, w19, #1
L0021  cmp      w8, #2
L0022  b.hi     L0027
L0023  adrp     x9, ext_00174
L0024  add      x9, x9, #0x58
L0025  ldr      x8, [x9, w8, sxtw #3]
L0026  b        L0029
L0027  adrp     x8, ext_00202
L0028  ldr      x8, [x8, #0xcb0]
L0029  ldr      x0, [x8]
L0030  bl       ext_00004
L0031  mov      x1, xzr
L0032  mov      x19, x0
L0033  bl       ext_00015
L0034  mov      x0, x19
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x20, [sp], #0x20
L0037  ret

; 102096  WaveFuncCtr::OnDestroy()
L0000  stp      xzr, xzr, [x0, #0x10]
L0001  ret
