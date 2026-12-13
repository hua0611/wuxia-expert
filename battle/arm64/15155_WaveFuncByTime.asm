; 102088  WaveFuncByTime::Trigger(time)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xac1]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xac1]
L0012  ldr      x8, [x20, #0x10]
L0013  cbz      x8, L0027
L0014  adrp     x9, ext_00001
L0015  ldr      x9, [x9, #0x698]
L0016  ldr      x20, [x8, #0x20]
L0017  ldr      x0, [x9]
L0018  ldr      w9, [x0, #0xe0]
L0019  cbnz     w9, L0021
L0020  bl       ext_00016
L0021  mov      x0, x19
L0022  ldp      x19, x30, [sp, #0x10]
L0023  mov      x1, x20
L0024  mov      x2, xzr
L0025  ldp      x21, x20, [sp], #0x20
L0026  b        FP::op_GreaterThanOrEqual
L0027  ldp      x19, x30, [sp, #0x10]
L0028  mov      w0, wzr
L0029  ldp      x21, x20, [sp], #0x20
L0030  ret

; 102089  WaveFuncByTime::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
