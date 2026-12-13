; 102440  BattleNetStat::Reset()
L0000  stp      xzr, xzr, [x0, #0x10]
L0001  ret

; 102441  BattleNetStat::ReportOnePkgFrameCount(frameCount)
L0000  ldr      w8, [x0, #0x20]
L0001  cmp      w8, w1
L0002  b.ge     L0004
L0003  str      w1, [x0, #0x20]
L0004  ret

; 102442  BattleNetStat::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
