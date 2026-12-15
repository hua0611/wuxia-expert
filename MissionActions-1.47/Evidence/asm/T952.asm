; 9531  C4Game.PrivilegeDataMgr::GetPrivilegeUIntVal
L0000  str      x30, [sp, #-0x10]!
L0001  bl       PrivilegeDataMgr::GetPrivilegeData@M9529
L0002  cbz      x0, L0008
L0003  ldr      s0, [x0, #0x14]
L0004  fcvtzs   w8, s0
L0005  fcvtzu   w9, s0
L0006  fcmp     s0, #0.0
L0007  csel     w0, w8, w9, mi
L0008  ldr      x30, [sp], #0x10
L0009  ret
