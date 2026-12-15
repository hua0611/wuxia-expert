; 41625  C4Game.MainLvPageFriendBtn::OnClick
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x19, ext_0001
L0004  ldrb     w8, [x20, #0xbc9]
L0005  ldr      x19, [x19, #0x5e0]
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_0002
L0008  ldr      x0, [x0, #0xf0]
L0009  bl       ext_0003
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x5e0]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0002
L0014  ldr      x0, [x0, #0xf8]
L0015  bl       ext_0003
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xbc9]
L0018  ldr      x0, [x19]
L0019  adrp     x19, ext_0002
L0020  ldr      w8, [x0, #0xe0]
L0021  ldr      x19, [x19, #0xf0]
L0022  cbnz     w8, L0024
L0023  bl       ext_0004
L0024  ldr      x0, [x19]
L0025  bl       ext_0005
L0026  cbz      x0, L0055
L0027  adrp     x10, ext_0002
L0028  ldr      x8, [x0]
L0029  ldr      x10, [x10, #0xf8]
L0030  mov      x19, x0
L0031  ldrh     w9, [x8, #0x12e]
L0032  ldr      x1, [x10]
L0033  cbz      x9, L0042
L0034  ldr      x10, [x8, #0xb0]
L0035  add      x10, x10, #8
L0036  ldur     x11, [x10, #-8]
L0037  cmp      x11, x1
L0038  b.eq     L0046
L0039  subs     x9, x9, #1
L0040  add      x10, x10, #0x10
L0041  b.ne     L0036
L0042  mov      x0, x19
L0043  mov      w2, wzr
L0044  bl       ext_0006
L0045  b        L0049
L0046  ldrsw    x9, [x10]
L0047  add      x8, x8, x9, lsl #4
L0048  add      x0, x8, #0x138
L0049  ldp      x3, x2, [x0]
L0050  mov      x0, x19
L0051  ldp      x19, x30, [sp, #0x10]
L0052  mov      w1, wzr
L0053  ldr      x20, [sp], #0x20
L0054  br       x3
L0055  bl       ext_0007

; 41628  C4Game.MainLvPageFriendBtn::OnCreate
L0000  ldr      x8, [x0]
L0001  mov      w1, #0x130
L0002  ldr      x3, [x8, #0x298]
L0003  ldr      x2, [x8, #0x2a0]
L0004  br       x3

; 41629  C4Game.MainLvPageFriendBtn::CheckFuncOpen
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0xbcc]
L0005  ldr      x21, [x21, #0x178]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0002
L0009  ldr      x0, [x0, #0x528]
L0010  bl       ext_0003
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x178]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0004
L0015  ldr      x0, [x0, #0xc80]
L0016  bl       ext_0003
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xbcc]
L0019  ldr      x0, [x21]
L0020  bl       ext_0005
L0021  cbz      x0, L0064
L0022  ldr      w1, [x19, #0xfc]
L0023  mov      w2, wzr
L0024  mov      x3, xzr
L0025  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0026  ldr      x8, [x19, #0x10]
L0027  cbz      x8, L0064
L0028  mov      w20, w0
L0029  and      w1, w0, #1
L0030  mov      x0, x8
L0031  mov      x2, xzr
L0032  bl       ext_0006
L0033  tbz      w20, #0, L0061
L0034  ldr      x8, [x19]
L0035  mov      x0, x19
L0036  ldr      x9, [x8, #0x358]
L0037  ldr      x1, [x8, #0x360]
L0038  blr      x9
L0039  ldr      x0, [x19, #0x18]
L0040  cbz      x0, L0064
L0041  mov      x1, xzr
L0042  bl       ext_0007
L0043  cbz      x0, L0064
L0044  adrp     x8, ext_0002
L0045  ldr      x8, [x8, #0x528]
L0046  adrp     x19, ext_0004
L0047  ldr      x1, [x8]
L0048  ldr      x19, [x19, #0xc80]
L0049  bl       ext_0008
L0050  ldr      x8, [x19]
L0051  mov      x19, x0
L0052  ldr      w9, [x8, #0xe0]
L0053  cbnz     w9, L0056
L0054  mov      x0, x8
L0055  bl       ext_0009
L0056  mov      x0, x19
L0057  ldp      x19, x30, [sp, #0x10]
L0058  mov      x1, xzr
L0059  ldp      x21, x20, [sp], #0x20
L0060  b        ext_0010
L0061  ldp      x19, x30, [sp, #0x10]
L0062  ldp      x21, x20, [sp], #0x20
L0063  ret
L0064  bl       ext_0011
