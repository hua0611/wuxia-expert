; 100492  FTimer::IsNull(timer)
L0000  cbz      x0, L0005
L0001  ldrb     w8, [x0, #0x30]
L0002  cmp      w8, #0
L0003  cset     w0, ne
L0004  ret
L0005  mov      w0, #1
L0006  ret

; 100493  FTimer::InitFromPool()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xef]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xef]
L0013  movi     v0.2d, #0000000000000000
L0014  stur     wzr, [x19, #0x2f]
L0015  stp      q0, q0, [x19, #0x10]
L0016  ldr      x0, [x20]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      w0, wzr
L0021  mov      x1, xzr
L0022  bl       FP::op_Implicit
L0023  str      x0, [x19, #0x38]
L0024  mov      w0, wzr
L0025  mov      x1, xzr
L0026  bl       FP::op_Implicit
L0027  str      x0, [x19, #0x40]
L0028  strb     wzr, [x19, #0x48]
L0029  str      wzr, [x19, #0x4c]
L0030  str      xzr, [x19, #0x50]
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldp      x21, x20, [sp], #0x20
L0033  ret

; 100494  FTimer::Destroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xf0]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xf0]
L0013  movi     v0.2d, #0000000000000000
L0014  mov      w8, #0x101
L0015  stp      q0, q0, [x19, #0x10]
L0016  strh     w8, [x19, #0x30]
L0017  strb     wzr, [x19, #0x32]
L0018  ldr      x0, [x20]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      w0, wzr
L0023  mov      x1, xzr
L0024  bl       FP::op_Implicit
L0025  str      x0, [x19, #0x38]
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  bl       FP::op_Implicit
L0029  str      x0, [x19, #0x40]
L0030  strb     wzr, [x19, #0x48]
L0031  str      wzr, [x19, #0x4c]
L0032  str      xzr, [x19, #0x50]
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldp      x21, x20, [sp], #0x20
L0035  ret

; 100495  FTimer::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
