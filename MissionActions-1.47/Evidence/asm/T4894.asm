; 42621  C4Game.WeeklyMissionItem::OnClickCantGetBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0xe6d]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x4d8]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0x5f0]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe6d]
L0014  ldr      x8, [x19, #0x188]
L0015  cbz      x8, L0047
L0016  ldr      w9, [x8, #0x38]
L0017  adrp     x8, ext_0001
L0018  ldr      x8, [x8, #0x4d8]
L0019  mov      w20, wzr
L0020  cmp      w9, #5
L0021  b.eq     L0027
L0022  cmp      w9, #0x64
L0023  b.eq     L0027
L0024  cmp      w9, #0xbe
L0025  b.eq     L0027
L0026  mov      w20, #1
L0027  ldr      x0, [x8]
L0028  bl       ext_0004
L0029  ldr      x8, [x19, #0x188]
L0030  cbz      x8, L0050
L0031  cbz      x0, L0050
L0032  ldr      w1, [x8, #0x38]
L0033  mov      x2, xzr
L0034  bl       UIJumpMgr::JumpUI@M11996
L0035  and      w8, w20, w0
L0036  cmp      w8, #1
L0037  b.ne     L0047
L0038  mov      x0, xzr
L0039  bl       UISys::get_Mgr@M26000
L0040  cbz      x0, L0050
L0041  adrp     x8, ext_0003
L0042  ldr      x8, [x8, #0x5f0]
L0043  ldp      x19, x30, [sp, #0x10]
L0044  ldr      x1, [x8]
L0045  ldr      x20, [sp], #0x20
L0046  b        ext_0005
L0047  ldp      x19, x30, [sp, #0x10]
L0048  ldr      x20, [sp], #0x20
L0049  ret
L0050  bl       ext_0006
