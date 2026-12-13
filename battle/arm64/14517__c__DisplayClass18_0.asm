; 98006  <>c__DisplayClass18_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 98007  <>c__DisplayClass18_0::<AddEventListenerImp>b__0(node)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0008
L0002  ldr      x8, [x1, #0x10]
L0003  ldr      x1, [x0, #0x10]
L0004  mov      x2, xzr
L0005  mov      x0, x8
L0006  ldr      x30, [sp], #0x10
L0007  b        ext_00094
L0008  bl       ext_00011
