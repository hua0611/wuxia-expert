; 100689  <>c::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00137
L0004  ldrb     w8, [x19, #0x7e0]
L0005  ldr      x20, [x20, #0x5e8]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00137
L0008  ldr      x0, [x0, #0x5e8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x7e0]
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

; 100690  <>c::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 100691  <>c::<.ctor>b__5_0(t)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0005
L0002  ldr      w0, [x1, #0x10]
L0003  ldr      x30, [sp], #0x10
L0004  ret
L0005  bl       ext_00011

; 100692  <>c::<.ctor>b__5_1(t)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0005
L0002  ldr      w0, [x1, #0x14]
L0003  ldr      x30, [sp], #0x10
L0004  ret
L0005  bl       ext_00011

; 100693  <>c::<.ctor>b__5_2(t)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0005
L0002  ldr      w0, [x1, #0x10]
L0003  ldr      x30, [sp], #0x10
L0004  ret
L0005  bl       ext_00011

; 100694  <>c::<.ctor>b__5_3(x, y)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0009
L0002  cbz      x2, L0009
L0003  ldr      w8, [x2, #0x10]
L0004  add      x0, x1, #0x10
L0005  mov      x2, xzr
L0006  mov      w1, w8
L0007  ldr      x30, [sp], #0x10
L0008  b        ext_00390
L0009  bl       ext_00011

; 100695  <>c::<.ctor>b__5_4(t)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0005
L0002  ldr      w0, [x1, #0x10]
L0003  ldr      x30, [sp], #0x10
L0004  ret
L0005  bl       ext_00011
