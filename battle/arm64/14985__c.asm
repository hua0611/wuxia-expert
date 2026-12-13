; 100938  <>c::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00191
L0004  ldrb     w8, [x19, #0x877]
L0005  ldr      x20, [x20, #0x858]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0x858]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x877]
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

; 100939  <>c::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 100940  <>c::<.ctor>b__4_0(config)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0005
L0002  ldr      w0, [x1, #0x10]
L0003  ldr      x30, [sp], #0x10
L0004  ret
L0005  bl       ext_00011

; 100941  <>c::<.ctor>b__4_1(config)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x878]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x480]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x878]
L0011  cbz      x19, L0024
L0012  adrp     x8, ext_00137
L0013  ldr      x8, [x8, #0x480]
L0014  ldp      w20, w19, [x19, #0x10]
L0015  ldr      x0, [x8]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  bfi      x19, x20, #0x20, #0x20
L0020  mov      x0, x19
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldr      x20, [sp], #0x20
L0023  ret
L0024  bl       ext_00011

; 100942  <>c::<.ctor>b__4_2(config)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x879]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x480]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x879]
L0011  cbz      x19, L0026
L0012  adrp     x8, ext_00137
L0013  ldr      x8, [x8, #0x480]
L0014  ldp      w21, w20, [x19, #0x10]
L0015  ldr      w19, [x19, #0x18]
L0016  ldr      x0, [x8]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      w2, w19
L0021  ldp      x19, x30, [sp, #0x10]
L0022  mov      w0, w21
L0023  mov      w1, w20
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        ResBinUtil::MakeStringKey
L0026  bl       ext_00011

; 100943  <>c::<.ctor>b__4_3(config)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0005
L0002  ldr      w0, [x1, #0x10]
L0003  ldr      x30, [sp], #0x10
L0004  ret
L0005  bl       ext_00011
