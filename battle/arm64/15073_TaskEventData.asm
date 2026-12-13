; 101484  TaskEventData::AddKillEntityNum()
L0000  ldr      w8, [x0, #0x10]
L0001  add      w8, w8, #1
L0002  str      w8, [x0, #0x10]
L0003  ret

; 101485  TaskEventData::AddKillBossNum()
L0000  ldr      w8, [x0, #0x14]
L0001  add      w8, w8, #1
L0002  str      w8, [x0, #0x14]
L0003  ret

; 101486  TaskEventData::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
