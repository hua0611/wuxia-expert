; 97727  DSubDataPropertyBase::Clone(src)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  adrp     x0, ext_00001
L0002  ldr      x0, [x0, #0x958]
L0003  bl       ext_00025
L0004  bl       ext_00004
L0005  mov      x1, xzr
L0006  mov      x19, x0
L0007  bl       ext_00026
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x968]
L0010  bl       ext_00025
L0011  mov      x1, x0
L0012  mov      x0, x19
L0013  bl       ext_00021

; 97728  DSubDataPropertyBase::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
