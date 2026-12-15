; 7039  C4Game.FriendCfgMgr::GetFriendConfig
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x5fe]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x9e8]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x5fe]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x10]
L0015  cbz      x0, L0030
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0x9e8]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  mov      w3, wzr
L0021  ldr      x4, [x8]
L0022  bl       ext_0003
L0023  ldr      x8, [sp, #8]
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  tst      w0, #1
L0027  csel     x0, x8, xzr, ne
L0028  add      sp, sp, #0x30
L0029  ret
L0030  bl       ext_0004

; 7040  C4Game.FriendCfgMgr::GetSendMaxCnt
L0000  str      x30, [sp, #-0x10]!
L0001  mov      w1, #0xa
L0002  bl       FriendCfgMgr::GetFriendConfig@M7039
L0003  cbz      x0, L0009
L0004  ldr      s0, [x0, #0x14]
L0005  fcvtzs   w8, s0
L0006  fcvtzu   w9, s0
L0007  fcmp     s0, #0.0
L0008  csel     w0, w8, w9, mi
L0009  ldr      x30, [sp], #0x10
L0010  ret

; 7041  C4Game.FriendCfgMgr::GetFriendMaxLimitCnt
L0000  str      x30, [sp, #-0x10]!
L0001  mov      w1, #1
L0002  bl       FriendCfgMgr::GetFriendConfig@M7039
L0003  cbz      x0, L0009
L0004  ldr      s0, [x0, #0x14]
L0005  fcvtzs   w8, s0
L0006  fcvtzu   w9, s0
L0007  fcmp     s0, #0.0
L0008  csel     w0, w8, w9, mi
L0009  ldr      x30, [sp], #0x10
L0010  ret

; 7043  C4Game.FriendCfgMgr::GetMaxSendTiLiCnt
L0000  str      x30, [sp, #-0x10]!
L0001  mov      w1, #7
L0002  bl       FriendCfgMgr::GetFriendConfig@M7039
L0003  cbz      x0, L0009
L0004  ldr      s0, [x0, #0x14]
L0005  fcvtzs   w8, s0
L0006  fcvtzu   w9, s0
L0007  fcmp     s0, #0.0
L0008  csel     w0, w8, w9, mi
L0009  ldr      x30, [sp], #0x10
L0010  ret

; 7044  C4Game.FriendCfgMgr::GetMaxGetTiLi
L0000  str      x30, [sp, #-0x10]!
L0001  mov      w1, #8
L0002  bl       FriendCfgMgr::GetFriendConfig@M7039
L0003  cbz      x0, L0009
L0004  ldr      s0, [x0, #0x14]
L0005  fcvtzs   w8, s0
L0006  fcvtzu   w9, s0
L0007  fcmp     s0, #0.0
L0008  csel     w0, w8, w9, mi
L0009  ldr      x30, [sp], #0x10
L0010  ret

; 7045  C4Game.FriendCfgMgr::GetSendTiLiVal
L0000  str      x30, [sp, #-0x10]!
L0001  mov      w1, #9
L0002  bl       FriendCfgMgr::GetFriendConfig@M7039
L0003  cbz      x0, L0009
L0004  ldr      s0, [x0, #0x14]
L0005  fcvtzs   w8, s0
L0006  fcvtzu   w9, s0
L0007  fcmp     s0, #0.0
L0008  csel     w0, w8, w9, mi
L0009  ldr      x30, [sp], #0x10
L0010  ret
