; 101117  <>c__DisplayClass23_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 101118  <>c__DisplayClass23_0::<DelayCreateDoor>b__0()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x10]
L0003  cbz      x0, L0011
L0004  ldr      x1, [x19, #0x18]
L0005  bl       BattleDoorMgr::CreateDoor
L0006  ldr      x8, [x19, #0x10]
L0007  cbz      x8, L0011
L0008  strb     wzr, [x8, #0x38]
L0009  ldp      x19, x30, [sp], #0x10
L0010  ret
L0011  bl       ext_00011
