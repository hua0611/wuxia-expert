; 101915  <>c__DisplayClass30_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 101916  <>c__DisplayClass30_0::<DelayCreateWarSoulByPVP>b__0()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0008
L0003  strb     wzr, [x8, #0x40]
L0004  ldr      w1, [x0, #0x18]
L0005  mov      x0, x8
L0006  ldr      x30, [sp], #0x10
L0007  b        BattleWarSoulMgr::CreateWarSoulByPVP
L0008  bl       ext_00011
