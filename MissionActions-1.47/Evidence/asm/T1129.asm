; 12188  C4Game.UIJumpMgr.<>c__DisplayClass3_3::<.ctor>b__141
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  cbz      x1, L0014
L0002  mov      x19, x1
L0003  ldr      w1, [x0, #0x10]
L0004  mov      w2, #1
L0005  mov      x0, x19
L0006  mov      w3, wzr
L0007  mov      x4, xzr
L0008  bl       FaBaoMiJiUI::Init@M34684
L0009  mov      w1, #2
L0010  mov      x0, x19
L0011  mov      x2, xzr
L0012  ldp      x19, x30, [sp], #0x10
L0013  b        FaBaoMiJiUI::ShowPage@M34677
L0014  bl       ext_0000
