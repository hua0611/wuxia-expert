; 15697  C4Game.XingYiAssistantNetMgr.Net_SpeakInWorldChannel::Request
L0000  sub      sp, sp, #0x180
L0001  str      x28, [sp, #0x150]
L0002  stp      x21, x20, [sp, #0x160]
L0003  stp      x19, x30, [sp, #0x170]
L0004  adrp     x21, ext_0000
L0005  adrp     x20, ext_0001
L0006  ldrb     w8, [x21, #0xe67]
L0007  ldr      x20, [x20, #0x1d0]
L0008  mov      x19, x1
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x1d0]
L0012  bl       ext_0002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xe67]
L0015  movi     v0.2d, #0000000000000000
L0016  add      x0, sp, #0xe0
L0017  mov      w1, #4
L0018  mov      x2, x19
L0019  mov      x3, xzr
L0020  stp      q0, q0, [sp, #0x130]
L0021  stp      q0, q0, [sp, #0x110]
L0022  stp      q0, q0, [sp, #0xf0]
L0023  str      q0, [sp, #0xe0]
L0024  bl       ChatMsgParam::.ctor@M2372
L0025  ldr      x0, [x20]
L0026  bl       ext_0003
L0027  mov      x19, x0
L0028  add      x0, sp, #0x70
L0029  add      x1, sp, #0xe0
L0030  mov      w2, #0x70
L0031  bl       ext_0004
L0032  cbz      x19, L0049
L0033  mov      x0, sp
L0034  add      x1, sp, #0x70
L0035  mov      w2, #0x70
L0036  bl       ext_0004
L0037  mov      x1, sp
L0038  mov      w3, #1
L0039  mov      x0, x19
L0040  mov      x2, xzr
L0041  mov      x4, xzr
L0042  bl       ChatSys::SendChatMsgReq@M2323
L0043  ldp      x19, x30, [sp, #0x170]
L0044  ldp      x21, x20, [sp, #0x160]
L0045  ldr      x28, [sp, #0x150]
L0046  and      w0, w0, #1
L0047  add      sp, sp, #0x180
L0048  ret
L0049  bl       ext_0005
