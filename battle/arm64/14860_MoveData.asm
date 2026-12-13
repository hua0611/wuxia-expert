; 100201  MoveData::InitFromPool()
L0000  b        MoveData::ResetData

; 100202  MoveData::Destroy()
L0000  b        MoveData::ResetData

; 100203  MoveData::ResetData()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x56]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x56]
L0016  stp      xzr, xzr, [x19, #0x10]
L0017  ldr      x0, [x20]
L0018  adrp     x21, ext_00001
L0019  ldr      w8, [x0, #0xe0]
L0020  ldr      x21, [x21, #0x688]
L0021  cbnz     w8, L0024
L0022  bl       ext_00016
L0023  ldr      x0, [x20]
L0024  ldr      x8, [x0, #0xb8]
L0025  ldr      x8, [x8, #0x30]
L0026  str      x8, [x19, #0x40]
L0027  ldr      x8, [x0, #0xb8]
L0028  ldr      x8, [x8, #0x30]
L0029  str      x8, [x19, #0x20]
L0030  ldr      x8, [x21]
L0031  ldr      w9, [x8, #0xe0]
L0032  cbnz     w9, L0037
L0033  mov      x0, x8
L0034  bl       ext_00016
L0035  ldr      x8, [x21]
L0036  ldr      x0, [x20]
L0037  ldr      x8, [x8, #0xb8]
L0038  ldr      x9, [x8, #0x48]
L0039  ldur     q0, [x8, #0x38]
L0040  strb     wzr, [x19, #0x48]
L0041  str      x9, [x19, #0x38]
L0042  stur     q0, [x19, #0x28]
L0043  ldr      x8, [x0, #0xb8]
L0044  ldr      x8, [x8, #0x30]
L0045  str      x8, [x19, #0x50]
L0046  ldp      x19, x30, [sp, #0x10]
L0047  ldp      x21, x20, [sp], #0x20
L0048  ret

; 100204  MoveData::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x57]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x57]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  ldr      x8, [x8, #0x30]
L0022  str      x8, [x19, #0x40]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        ext_00015
