; 97959  <>c__DisplayClass93_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 97960  <>c__DisplayClass93_0::<SomeTimeAddBuff58InCDOKBuff>b__0()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0032
L0003  ldr      x9, [x8, #0x10]
L0004  cbz      x9, L0032
L0005  mov      x19, x0
L0006  ldr      x0, [x9, #0x58]
L0007  cbz      x0, L0032
L0008  add      x1, x8, #0x120
L0009  mov      x2, xzr
L0010  bl       FTimerMgr::DestroyTimer
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0032
L0013  ldr      x2, [x8, #0x128]
L0014  cbz      x2, L0020
L0015  ldrb     w9, [x2, #0x1a0]
L0016  cbnz     w9, L0020
L0017  ldr      w9, [x2, #0x84]
L0018  cmp      w9, #4
L0019  b.ne     L0022
L0020  ldp      x19, x30, [sp], #0x10
L0021  ret
L0022  ldr      x0, [x8, #0xa0]
L0023  cbz      x0, L0032
L0024  ldr      w1, [x19, #0x18]
L0025  mov      w3, wzr
L0026  mov      w4, wzr
L0027  mov      w5, wzr
L0028  mov      w6, wzr
L0029  mov      x7, xzr
L0030  ldp      x19, x30, [sp], #0x10
L0031  b        BuffManger::AddBuff
L0032  bl       ext_00011
