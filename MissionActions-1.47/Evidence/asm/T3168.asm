; 29674  C4Game.HomeChatInfoBlock::OnClick
L0000  b        HomeChatInfoBlock::ShowChatUI@M29675

; 29675  C4Game.HomeChatInfoBlock::ShowChatUI
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x20, ext_0001
L0005  adrp     x21, ext_0002
L0006  ldrb     w8, [x22, #0x316]
L0007  ldr      x20, [x20, #0x400]
L0008  ldr      x21, [x21, #0xe0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x400]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0002
L0015  ldr      x0, [x0, #0xe0]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x410]
L0019  bl       ext_0003
L0020  mov      w8, #1
L0021  strb     w8, [x22, #0x316]
L0022  mov      x0, xzr
L0023  bl       UISys::get_Mgr@M26000
L0024  ldr      x8, [x20]
L0025  mov      x20, x0
L0026  mov      x0, x8
L0027  bl       ext_0004
L0028  ldr      x2, [x21]
L0029  mov      x1, x19
L0030  mov      x3, xzr
L0031  mov      x21, x0
L0032  bl       ext_0005
L0033  cbz      x20, L0045
L0034  adrp     x8, ext_0001
L0035  ldr      x8, [x8, #0x410]
L0036  mov      x0, x20
L0037  mov      x1, x21
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldr      x4, [x8]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  mov      w2, wzr
L0042  mov      w3, wzr
L0043  ldr      x22, [sp], #0x30
L0044  b        ext_0006
L0045  bl       ext_0007

; 29686  C4Game.HomeChatInfoBlock::<ShowChatUI>b__17_0
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x22, ext_0001
L0005  ldrb     w8, [x21, #0x31c]
L0006  ldr      x22, [x22, #0x1c8]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x1c8]
L0012  bl       ext_0002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x31c]
L0015  ldr      x0, [x22]
L0016  bl       ext_0003
L0017  cbz      x0, L0047
L0018  mov      x1, xzr
L0019  bl       AssociationDataMgr::IsJoinAssociation@M3105
L0020  tbnz     w0, #0, L0027
L0021  ldr      w8, [x19, #0xd8]
L0022  orr      w8, w8, #2
L0023  cmp      w8, #7
L0024  b.ne     L0027
L0025  mov      w8, #4
L0026  str      w8, [x19, #0xd8]
L0027  cbz      x20, L0047
L0028  ldr      w3, [x19, #0xd8]
L0029  ldp      x1, x2, [x19, #0xc8]
L0030  mov      x0, x20
L0031  bl       ChatUI::Init@M29596
L0032  mov      x0, x19
L0033  bl       HomeChatInfoBlock::DestroyChatTick@M29673
L0034  ldr      x0, [x19, #0xe8]
L0035  cbz      x0, L0047
L0036  ldr      x8, [x0]
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  fmov     s0, #1.00000000
L0040  ldr      x2, [x8, #0x2a8]
L0041  ldr      x1, [x8, #0x2b0]
L0042  mov      v1.16b, v0.16b
L0043  mov      v2.16b, v0.16b
L0044  mov      v3.16b, v0.16b
L0045  ldr      x22, [sp], #0x30
L0046  br       x2
L0047  bl       ext_0004
