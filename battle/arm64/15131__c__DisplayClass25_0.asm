; 101913  <>c__DisplayClass25_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 101914  <>c__DisplayClass25_0::<DelayCreateWarSoul>b__0()
L0000  sub      sp, sp, #0x30
L0001  str      x30, [sp, #0x20]
L0002  mov      x8, x0
L0003  ldr      x0, [x0, #0x10]
L0004  cbz      x0, L0016
L0005  strb     wzr, [x0, #0x40]
L0006  ldr      x9, [x8, #0x30]
L0007  ldr      q0, [x8, #0x20]
L0008  ldr      w1, [x8, #0x18]
L0009  mov      x2, sp
L0010  str      x9, [sp, #0x10]
L0011  str      q0, [sp]
L0012  bl       BattleWarSoulMgr::CreateWarSoul
L0013  ldr      x30, [sp, #0x20]
L0014  add      sp, sp, #0x30
L0015  ret
L0016  bl       ext_00011
