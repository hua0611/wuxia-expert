; 99376  <>c__DisplayClass25_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 99377  <>c__DisplayClass25_0::<AddBuff>b__0()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0016
L0003  ldr      x2, [x8, #0x10]
L0004  cbz      x2, L0016
L0005  ldr      x8, [x2, #0xa0]
L0006  cbz      x8, L0016
L0007  ldr      w1, [x0, #0x18]
L0008  mov      x0, x8
L0009  mov      w3, wzr
L0010  mov      w4, wzr
L0011  mov      w5, wzr
L0012  mov      w6, wzr
L0013  mov      x7, xzr
L0014  ldr      x30, [sp], #0x10
L0015  b        BuffManger::AddBuff
L0016  bl       ext_00011
