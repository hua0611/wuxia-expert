; 100381  <>c::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00336
L0003  adrp     x20, ext_00332
L0004  ldrb     w8, [x19, #0xc3]
L0005  ldr      x20, [x20, #0x6d8]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x6d8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xc3]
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

; 100382  <>c::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 100383  <>c::<OnDestroy>b__12_0(st)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0007
L0002  ldr      x8, [x1]
L0003  mov      x0, x1
L0004  ldp      x2, x1, [x8, #0x1e8]
L0005  ldr      x30, [sp], #0x10
L0006  br       x2
L0007  bl       ext_00011
