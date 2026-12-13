; 101954  <>c::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00202
L0004  ldrb     w8, [x19, #0xa85]
L0005  ldr      x20, [x20, #0xae0]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xae0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xa85]
L0012  ldr      x0, [x20]
L0013  bl       ext_00004
L0014  mov      x1, xzr
L0015  mov      x19, x0
L0016  bl       ext_00015
L0017  ldr      x8, [x20]
L0018  ldr      x8, [x8, #0xb8]
L0019  str      x19, [x8]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldr      x20, [sp], #0x20
L0022  ret

; 101955  <>c::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 101956  <>c::<InstanceDropClickItemEntity>b__35_0(a, b)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xa86]
L0004  mov      x19, x2
L0005  mov      x20, x1
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xa86]
L0012  cbz      x20, L0056
L0013  ldr      x8, [x20]
L0014  mov      x0, x20
L0015  ldp      x9, x1, [x8, #0x1a8]
L0016  blr      x9
L0017  cbz      x19, L0056
L0018  ldr      x8, [x19]
L0019  mov      w21, w0
L0020  mov      x0, x19
L0021  ldp      x9, x1, [x8, #0x1a8]
L0022  blr      x9
L0023  cmp      w21, w0
L0024  b.ge     L0027
L0025  mov      w0, #-1
L0026  b        L0039
L0027  ldr      x8, [x20]
L0028  mov      x0, x20
L0029  ldp      x9, x1, [x8, #0x1a8]
L0030  blr      x9
L0031  ldr      x8, [x19]
L0032  mov      w21, w0
L0033  mov      x0, x19
L0034  ldp      x9, x1, [x8, #0x1a8]
L0035  blr      x9
L0036  cmp      w21, w0
L0037  b.le     L0042
L0038  mov      w0, #1
L0039  ldp      x19, x30, [sp, #0x10]
L0040  ldp      x21, x20, [sp], #0x20
L0041  ret
L0042  adrp     x8, ext_00001
L0043  ldr      x8, [x8, #0x698]
L0044  ldr      x19, [x19, #0xa0]
L0045  add      x20, x20, #0xa0
L0046  ldr      x0, [x8]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0050
L0049  bl       ext_00016
L0050  mov      x1, x19
L0051  ldp      x19, x30, [sp, #0x10]
L0052  mov      x0, x20
L0053  mov      x2, xzr
L0054  ldp      x21, x20, [sp], #0x20
L0055  b        FP::CompareTo
L0056  bl       ext_00011

; 101957  <>c::<OnActorDie>b__36_0(random)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa87]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xa87]
L0011  cbz      x19, L0029
L0012  ldr      x8, [x19, #0x20]
L0013  cbz      x8, L0029
L0014  ldr      w9, [x8, #0x18]
L0015  cbz      w9, L0030
L0016  adrp     x9, ext_00001
L0017  ldr      x9, [x9, #0x698]
L0018  ldr      x19, [x8, #0x20]
L0019  ldr      x0, [x9]
L0020  ldr      w9, [x0, #0xe0]
L0021  cbnz     w9, L0023
L0022  bl       ext_00016
L0023  mov      x0, x19
L0024  mov      x1, xzr
L0025  bl       FP::op_Explicit
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldr      x20, [sp], #0x20
L0028  ret
L0029  bl       ext_00011
L0030  bl       ext_00012
