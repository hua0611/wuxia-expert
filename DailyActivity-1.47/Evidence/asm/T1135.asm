; 12200  C4Game.UIJumpMgr.<>c__DisplayClass7_0::<JumpUIWithDelay>b__0
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0009
L0003  str      xzr, [x8, #0x18]
L0004  ldr      w1, [x0, #0x18]
L0005  mov      x0, x8
L0006  mov      x2, xzr
L0007  ldr      x30, [sp], #0x10
L0008  b        UIJumpMgr::JumpUI@M11996
L0009  bl       ext_0000
