; 101927  <>c__DisplayClass5_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 101928  <>c__DisplayClass5_0::<RandomBooty>b__0(config)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0017
L0002  ldrh     w8, [x1, #0x1e]
L0003  cbz      w8, L0007
L0004  ldr      w9, [x0, #0x10]
L0005  cmp      w9, w8
L0006  b.lt     L0012
L0007  ldrh     w8, [x1, #0x20]
L0008  cbz      w8, L0014
L0009  ldr      w9, [x0, #0x10]
L0010  cmp      w9, w8
L0011  b.le     L0014
L0012  mov      w0, wzr
L0013  b        L0015
L0014  ldrh     w0, [x1, #0x1c]
L0015  ldr      x30, [sp], #0x10
L0016  ret
L0017  bl       ext_00011
