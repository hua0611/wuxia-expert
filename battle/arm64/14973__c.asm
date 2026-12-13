; 100880  <>c::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00191
L0004  ldrb     w8, [x19, #0x84f]
L0005  ldr      x20, [x20, #0x480]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0x480]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x84f]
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

; 100881  <>c::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 100882  <>c::<.ctor>b__2_0(t)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x850]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x480]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x850]
L0011  cbz      x19, L0024
L0012  adrp     x8, ext_00137
L0013  ldr      x8, [x8, #0x480]
L0014  ldp      w20, w19, [x19, #0x10]
L0015  ldr      x0, [x8]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  bfi      x20, x19, #0x20, #0x20
L0020  ldp      x19, x30, [sp, #0x10]
L0021  mov      x0, x20
L0022  ldr      x20, [sp], #0x20
L0023  ret
L0024  bl       ext_00011

; 100883  <>c::<.ctor>b__2_1(t)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x851]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x480]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x851]
L0011  cbz      x19, L0025
L0012  adrp     x8, ext_00137
L0013  ldr      x8, [x8, #0x480]
L0014  ldr      w20, [x19, #0x10]
L0015  ldr      w19, [x19, #0x1c]
L0016  ldr      x0, [x8]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  bfi      x19, x20, #0x20, #0x20
L0021  mov      x0, x19
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldr      x20, [sp], #0x20
L0024  ret
L0025  bl       ext_00011
