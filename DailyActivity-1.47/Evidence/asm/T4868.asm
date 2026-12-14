; 42431  C4Game.MissionUIController.<>c__DisplayClass1_0::<ShowUI>b__0
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0007
L0002  mov      x8, x1
L0003  ldr      w1, [x0, #0x10]
L0004  mov      x0, x8
L0005  ldr      x30, [sp], #0x10
L0006  b        MissionAchieveUI::Init@M42425
L0007  bl       ext_0000
