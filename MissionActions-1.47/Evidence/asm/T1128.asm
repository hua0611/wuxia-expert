; 12186  C4Game.UIJumpMgr.<>c__DisplayClass3_2::<.ctor>b__138
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0015
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  mov      w1, #2
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       DailyActCenterUI::SwitchPage@M31768
L0009  ldr      w1, [x20, #0x10]
L0010  mov      x0, x19
L0011  ldp      x19, x30, [sp, #0x10]
L0012  mov      x2, xzr
L0013  ldr      x20, [sp], #0x20
L0014  b        DailyActCenterUI::ShowDayGift@M31764
L0015  bl       ext_0000
