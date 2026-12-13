; 100849  <>c::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00191
L0004  ldrb     w8, [x19, #0x83a]
L0005  ldr      x20, [x20, #0x210]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0x210]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x83a]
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

; 100850  <>c::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 100851  <>c::<.ctor>b__7_0(t)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0005
L0002  ldrb     w0, [x1, #0x10]
L0003  ldr      x30, [sp], #0x10
L0004  ret
L0005  bl       ext_00011

; 100852  <>c::<.ctor>b__7_1(t)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x83b]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x480]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x83b]
L0011  cbz      x19, L0025
L0012  adrp     x8, ext_00137
L0013  ldr      x8, [x8, #0x480]
L0014  ldrb     w20, [x19, #0x10]
L0015  ldr      w19, [x19, #0x14]
L0016  ldr      x0, [x8]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  bfi      x19, x20, #0x20, #8
L0021  mov      x0, x19
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldr      x20, [sp], #0x20
L0024  ret
L0025  bl       ext_00011

; 100853  <>c::<.ctor>b__7_2(t)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x83c]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x480]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x83c]
L0011  cbz      x19, L0026
L0012  adrp     x8, ext_00137
L0013  ldr      x8, [x8, #0x480]
L0014  ldrb     w21, [x19, #0x10]
L0015  ldp      w20, w19, [x19, #0x14]
L0016  ldr      x0, [x8]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  lsl      x8, x21, #0x20
L0021  bfi      x8, x20, #0x30, #0x10
L0022  orr      x0, x8, x19
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  ret
L0026  bl       ext_00011

; 100854  <>c::<.ctor>b__7_3(t)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0005
L0002  ldr      w0, [x1, #0x10]
L0003  ldr      x30, [sp], #0x10
L0004  ret
L0005  bl       ext_00011

; 100855  <>c::<.ctor>b__7_4(t)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0005
L0002  ldr      w0, [x1, #0x18]
L0003  ldr      x30, [sp], #0x10
L0004  ret
L0005  bl       ext_00011
