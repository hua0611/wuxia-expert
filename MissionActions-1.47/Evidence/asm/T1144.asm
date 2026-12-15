; 12326  C4Game.VIPDataMgr::GetVIPIntAddition
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      w1, [x0, #0x10]
L0002  bl       VIPDataMgr::GetVipCfgByLevel@M12324
L0003  mov      w0, wzr
L0004  ldr      x30, [sp], #0x10
L0005  ret
