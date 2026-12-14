; 36638  C4Game.HeroWelfareMainUI::RefreshSignInRedPoint
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0xcc2]
L0005  ldr      x21, [x21, #0xbb8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xbb8]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xcc2]
L0013  ldr      x0, [x21]
L0014  bl       ext_0003
L0015  cbz      x0, L0028
L0016  mov      w1, wzr
L0017  mov      x2, xzr
L0018  bl       WelfareDataMgr::IsCanSignIn@M14209
L0019  ldr      x8, [x19, #0x118]
L0020  cbz      x8, L0028
L0021  ldp      x19, x30, [sp, #0x10]
L0022  and      w2, w0, #1
L0023  mov      w1, #2
L0024  mov      x0, x8
L0025  mov      x3, xzr
L0026  ldp      x21, x20, [sp], #0x20
L0027  b        SwitchPageMgr::SetTabRedNode@M48295
L0028  bl       ext_0004
