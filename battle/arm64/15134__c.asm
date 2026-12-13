; 101924  <>c::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00202
L0004  ldrb     w8, [x19, #0xa71]
L0005  ldr      x20, [x20, #0xa10]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xa10]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xa71]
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

; 101925  <>c::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 101926  <>c::<GetRandomDropItemParam>b__3_0(cfg)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa72]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xa72]
L0011  cbz      x19, L0031
L0012  ldr      x19, [x19, #0x20]
L0013  cbz      x19, L0031
L0014  adrp     x8, ext_00001
L0015  ldr      x8, [x8, #0x698]
L0016  ldr      x0, [x8]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  ldr      w8, [x19, #0x18]
L0021  cmp      w8, #1
L0022  b.ls     L0032
L0023  add      x0, x19, #0x28
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldp      x19, x30, [sp, #0x10]
L0027  cmp      w0, #1
L0028  cset     w0, eq
L0029  ldr      x20, [sp], #0x20
L0030  ret
L0031  bl       ext_00011
L0032  bl       ext_00012
