; 100696  BuffConfigClient::FindAttr(stackNum)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x7e1]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x6c8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x6d0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x7e1]
L0016  ldr      x0, [x20, #0x18]
L0017  cbz      x0, L0034
L0018  ldr      w8, [x0, #0x18]
L0019  subs     w21, w8, #1
L0020  b.mi     L0035
L0021  adrp     x22, ext_00137
L0022  ldr      x22, [x22, #0x6d0]
L0023  ldr      x2, [x22]
L0024  mov      w1, w21
L0025  bl       ext_00039
L0026  cbz      x0, L0034
L0027  ldr      w8, [x0, #0x14]
L0028  cmp      w8, w19
L0029  b.le     L0036
L0030  subs     w21, w21, #1
L0031  b.mi     L0036
L0032  ldr      x0, [x20, #0x18]
L0033  cbnz     x0, L0023
L0034  bl       ext_00011
L0035  mov      x0, xzr
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldr      x22, [sp], #0x30
L0039  ret

; 100697  BuffConfigClient::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00137
L0005  adrp     x20, ext_00137
L0006  ldrb     w8, [x21, #0x7e2]
L0007  ldr      x22, [x22, #0x6d8]
L0008  ldr      x20, [x20, #0x6e0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x6e0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x6d8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x7e2]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00055
L0024  str      x20, [x19, #0x18]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ext_00015
