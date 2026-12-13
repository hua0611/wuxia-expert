; 99212  DummyPointResp::InitFromPool()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xe1d]
L0005  ldr      x20, [x20, #0x688]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x688]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xe1d]
L0013  strb     wzr, [x19, #0x10]
L0014  ldr      x0, [x20]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_00016
L0018  ldr      x0, [x20]
L0019  ldr      x8, [x0, #0xb8]
L0020  ldr      x9, [x8, #0x48]
L0021  ldur     q0, [x8, #0x38]
L0022  str      xzr, [x19, #0x18]
L0023  str      x9, [x19, #0x30]
L0024  str      q0, [x19, #0x20]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  ret

; 99213  DummyPointResp::Destroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xe1e]
L0005  ldr      x20, [x20, #0x688]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x688]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xe1e]
L0013  strb     wzr, [x19, #0x10]
L0014  ldr      x0, [x20]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_00016
L0018  ldr      x0, [x20]
L0019  ldr      x8, [x0, #0xb8]
L0020  ldr      x9, [x8, #0x48]
L0021  ldur     q0, [x8, #0x38]
L0022  str      xzr, [x19, #0x18]
L0023  str      x9, [x19, #0x30]
L0024  str      q0, [x19, #0x20]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  ret

; 99214  DummyPointResp::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xe1f]
L0005  ldr      x20, [x20, #0x688]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x688]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xe1f]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  ldr      x9, [x8, #0x48]
L0022  ldur     q0, [x8, #0x38]
L0023  str      x9, [x19, #0x30]
L0024  str      q0, [x19, #0x20]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  b        ext_00015
