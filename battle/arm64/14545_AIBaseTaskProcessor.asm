; 98216  AIBaseTaskProcessor::FreeTask(aiType, task)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x758]
L0005  mov      x20, x2
L0006  mov      w19, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0xf8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x100]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0x758]
L0017  str      xzr, [sp, #8]
L0018  ldr      x0, [x21, #0x10]
L0019  cbz      x0, L0047
L0020  adrp     x8, ext_00137
L0021  ldr      x8, [x8, #0x100]
L0022  add      x2, sp, #8
L0023  mov      w1, w19
L0024  ldr      x3, [x8]
L0025  bl       ext_00032
L0026  tbz      w0, #0, L0043
L0027  ldr      x8, [sp, #8]
L0028  cbz      x8, L0047
L0029  ldr      x8, [x8, #0x10]
L0030  cbz      x8, L0043
L0031  ldr      x9, [x8, #0x18]
L0032  ldr      x0, [x8, #0x40]
L0033  ldr      x2, [x8, #0x28]
L0034  mov      x1, x20
L0035  blr      x9
L0036  ldr      x0, [x21, #0x10]
L0037  cbz      x0, L0047
L0038  adrp     x8, ext_00137
L0039  ldr      x8, [x8, #0xf8]
L0040  mov      w1, w19
L0041  ldr      x2, [x8]
L0042  bl       ext_00116
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldr      x22, [sp], #0x30
L0046  ret
L0047  bl       ext_00011

; 98217  AIBaseTaskProcessor::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00137
L0005  adrp     x20, ext_00137
L0006  adrp     x21, ext_00137
L0007  ldrb     w8, [x22, #0x759]
L0008  ldr      x23, [x23, #0x108]
L0009  ldr      x20, [x20, #0x110]
L0010  ldr      x21, [x21, #0x118]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x110]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x108]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x118]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0x759]
L0024  ldr      x0, [x23]
L0025  bl       ext_00004
L0026  ldr      x1, [x20]
L0027  mov      x20, x0
L0028  bl       ext_00027
L0029  str      x20, [x19, #0x10]
L0030  ldr      x1, [x21]
L0031  mov      x0, x19
L0032  ldp      x19, x30, [sp, #0x20]
L0033  ldp      x21, x20, [sp, #0x10]
L0034  ldp      x23, x22, [sp], #0x30
L0035  b        ext_00167
