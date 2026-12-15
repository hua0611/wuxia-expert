; 34581  C4Game.FaBaoMainUI::ChangeType
L0000  str      x30, [sp, #-0x10]!
L0001  mov      x8, x0
L0002  ldr      x0, [x0, #0xf0]
L0003  str      w1, [x8, #0xe0]
L0004  cbz      x0, L0009
L0005  ldr      x8, [x0]
L0006  ldp      x3, x2, [x8, #0x178]
L0007  ldr      x30, [sp], #0x10
L0008  br       x3
L0009  bl       ext_0000
