; 7111  C4Game.ContactsData::.ctor
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x23, ext_0001
L0005  adrp     x21, ext_0001
L0006  ldrb     w8, [x22, #0x622]
L0007  ldr      x23, [x23, #0x580]
L0008  ldr      x21, [x21, #0x588]
L0009  mov      x20, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x588]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x580]
L0017  bl       ext_0002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0x622]
L0020  ldr      x0, [x23]
L0021  bl       ext_0003
L0022  ldr      x1, [x21]
L0023  mov      x21, x0
L0024  bl       ext_0004
L0025  mov      x0, x19
L0026  mov      x1, xzr
L0027  str      x21, [x19, #0x78]
L0028  bl       ext_0005
L0029  cbz      x20, L0046
L0030  ldrb     w8, [x20, #0x18]
L0031  mov      x0, x19
L0032  cmp      w8, #1
L0033  cset     w8, eq
L0034  strb     w8, [x19, #0x38]
L0035  ldrb     w8, [x20, #0x19]
L0036  cmp      w8, #1
L0037  cset     w8, eq
L0038  strb     w8, [x19, #0x39]
L0039  ldrh     w8, [x20, #0x1a]
L0040  strh     w8, [x19, #0x52]
L0041  ldr      x1, [x20, #0x10]
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldp      x23, x22, [sp], #0x30
L0045  b        ContactsData::InitBaseData@M7112
L0046  bl       ext_0006

; 7113  C4Game.ContactsData::.ctor
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x23, ext_0001
L0005  adrp     x21, ext_0001
L0006  ldrb     w8, [x22, #0x624]
L0007  ldr      x23, [x23, #0x580]
L0008  ldr      x21, [x21, #0x588]
L0009  mov      x20, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x588]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x580]
L0017  bl       ext_0002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0x624]
L0020  ldr      x0, [x23]
L0021  bl       ext_0003
L0022  ldr      x1, [x21]
L0023  mov      x21, x0
L0024  bl       ext_0004
L0025  mov      x0, x19
L0026  mov      x1, xzr
L0027  str      x21, [x19, #0x78]
L0028  bl       ext_0005
L0029  cbz      x20, L0044
L0030  ldrb     w8, [x20, #0x18]
L0031  mov      x0, x19
L0032  cmp      w8, #1
L0033  cset     w8, eq
L0034  strb     w8, [x19, #0x38]
L0035  ldrh     w8, [x20, #0x1a]
L0036  strh     w8, [x19, #0x54]
L0037  ldrh     w8, [x20, #0x1c]
L0038  strh     w8, [x19, #0x56]
L0039  ldr      x1, [x20, #0x10]
L0040  ldp      x19, x30, [sp, #0x20]
L0041  ldp      x21, x20, [sp, #0x10]
L0042  ldp      x23, x22, [sp], #0x30
L0043  b        ContactsData::InitBaseData@M7112
L0044  bl       ext_0006
