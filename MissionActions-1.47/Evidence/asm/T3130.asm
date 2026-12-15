; 29432  C4Game.ChatInputWidget::SetChannel
L0000  str      w1, [x0, #0xf8]
L0001  str      x2, [x0, #0xe8]
L0002  ret

; 29435  C4Game.ChatInputWidget::SetSendIntervalTime
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  adrp     x22, ext_0001
L0006  ldrb     w8, [x21, #0x27e]
L0007  ldr      x22, [x22, #0x838]
L0008  mov      w20, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_0002
L0012  ldr      x0, [x0, #0xbf0]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0002
L0015  ldr      x0, [x0, #0xb58]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x838]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0004
L0021  ldr      x0, [x0, #0x640]
L0022  bl       ext_0003
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0x27e]
L0025  ldr      x0, [x22]
L0026  bl       ext_0005
L0027  ldr      x8, [x19, #0xc8]
L0028  cbz      x8, L0132
L0029  mov      x21, x0
L0030  mov      x0, x8
L0031  mov      x1, xzr
L0032  bl       ext_0006
L0033  cbz      x21, L0132
L0034  cmp      w20, #0
L0035  mov      x1, x0
L0036  cset     w2, gt
L0037  mov      x0, x21
L0038  mov      x3, xzr
L0039  bl       UISpriteHelper::SetGray@M230
L0040  ldr      x0, [x19, #0xd8]
L0041  cbz      x0, L0132
L0042  mov      x1, xzr
L0043  bl       ext_0007
L0044  cbz      x0, L0132
L0045  cmp      w20, #1
L0046  b.lt     L0112
L0047  mov      w1, #1
L0048  mov      x2, xzr
L0049  bl       ext_0008
L0050  ldr      x0, [x19, #0xd0]
L0051  cbz      x0, L0132
L0052  mov      x1, xzr
L0053  bl       ext_0007
L0054  cbz      x0, L0132
L0055  adrp     x22, ext_0004
L0056  adrp     x23, ext_0002
L0057  adrp     x24, ext_0002
L0058  ldr      x22, [x22, #0x640]
L0059  ldr      x23, [x23, #0xb58]
L0060  ldr      x24, [x24, #0xbf0]
L0061  mov      w1, wzr
L0062  mov      x2, xzr
L0063  bl       ext_0008
L0064  ldr      x0, [x22]
L0065  ldr      x21, [x19, #0xd8]
L0066  bl       ext_0005
L0067  ldr      x8, [x23]
L0068  mov      x22, x0
L0069  mov      w1, #1
L0070  mov      x0, x8
L0071  bl       ext_0009
L0072  mov      x23, x0
L0073  ldr      x0, [x24]
L0074  add      x1, sp, #0xc
L0075  str      w20, [sp, #0xc]
L0076  bl       ext_0010
L0077  cbz      x23, L0132
L0078  mov      x20, x0
L0079  cbz      x0, L0085
L0080  ldr      x8, [x23]
L0081  mov      x0, x20
L0082  ldr      x1, [x8, #0x40]
L0083  bl       ext_0011
L0084  cbz      x0, L0134
L0085  ldr      w8, [x23, #0x18]
L0086  cbz      w8, L0133
L0087  str      x20, [x23, #0x20]
L0088  cbz      x22, L0132
L0089  mov      w1, #0x3e8e
L0090  movk     w1, #0x132, lsl #16
L0091  mov      x0, x22
L0092  mov      x2, x23
L0093  mov      x3, xzr
L0094  bl       TextConfigMgr::GetText@M19654
L0095  cbz      x21, L0132
L0096  ldr      x8, [x21]
L0097  mov      x1, x0
L0098  mov      x0, x21
L0099  ldr      x9, [x8, #0x5e8]
L0100  ldr      x2, [x8, #0x5f0]
L0101  blr      x9
L0102  ldr      x0, [x19, #0xc8]
L0103  cbz      x0, L0132
L0104  mov      w1, wzr
L0105  mov      x2, xzr
L0106  bl       ext_0012
L0107  ldp      x19, x30, [sp, #0x30]
L0108  ldp      x21, x20, [sp, #0x20]
L0109  ldp      x23, x22, [sp, #0x10]
L0110  ldr      x24, [sp], #0x40
L0111  ret
L0112  mov      w1, wzr
L0113  mov      x2, xzr
L0114  bl       ext_0008
L0115  ldr      x0, [x19, #0xd0]
L0116  cbz      x0, L0132
L0117  mov      x1, xzr
L0118  bl       ext_0007
L0119  cbz      x0, L0132
L0120  mov      w1, #1
L0121  mov      x2, xzr
L0122  bl       ext_0008
L0123  ldr      x0, [x19, #0xc8]
L0124  cbz      x0, L0132
L0125  ldp      x19, x30, [sp, #0x30]
L0126  ldp      x21, x20, [sp, #0x20]
L0127  ldp      x23, x22, [sp, #0x10]
L0128  mov      w1, #1
L0129  mov      x2, xzr
L0130  ldr      x24, [sp], #0x40
L0131  b        ext_0012
L0132  bl       ext_0013
L0133  bl       ext_0014
L0134  bl       ext_0015
L0135  mov      x1, xzr
L0136  bl       ext_0016

; 29438  C4Game.ChatInputWidget::OnClickSendBtn
L0000  sub      sp, sp, #0x1f0
L0001  str      x28, [sp, #0x1c0]
L0002  stp      x21, x20, [sp, #0x1d0]
L0003  stp      x19, x30, [sp, #0x1e0]
L0004  adrp     x20, ext_0000
L0005  ldrb     w8, [x20, #0x280]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x1d0]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0xe8]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x5f8]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x280]
L0019  movi     v0.2d, #0000000000000000
L0020  stp      q0, q0, [sp, #0x1a0]
L0021  stp      q0, q0, [sp, #0x180]
L0022  stp      q0, q0, [sp, #0x160]
L0023  stp      q0, q0, [sp, #0x140]
L0024  stp      q0, q0, [sp, #0x120]
L0025  stp      q0, q0, [sp, #0x100]
L0026  stp      q0, q0, [sp, #0xe0]
L0027  ldr      x9, [x19, #0xe8]
L0028  ldr      w8, [x19, #0xf8]
L0029  cbnz     x9, L0037
L0030  cmp      w8, #3
L0031  b.ne     L0037
L0032  ldp      x19, x30, [sp, #0x1e0]
L0033  ldp      x21, x20, [sp, #0x1d0]
L0034  ldr      x28, [sp, #0x1c0]
L0035  add      sp, sp, #0x1f0
L0036  ret
L0037  cmp      w8, #8
L0038  b.ne     L0048
L0039  adrp     x8, ext_0001
L0040  ldr      x8, [x8, #0x5f8]
L0041  ldr      x0, [x8]
L0042  bl       ext_0004
L0043  cbz      x0, L0114
L0044  mov      x1, xzr
L0045  bl       AssociationSLGDataMgr::isCanRefreshRedNote@M3569
L0046  tbz      w0, #0, L0032
L0047  ldr      w8, [x19, #0xf8]
L0048  cmp      w8, #9
L0049  b.ne     L0058
L0050  adrp     x8, ext_0003
L0051  ldr      x8, [x8, #0xe8]
L0052  ldr      x0, [x8]
L0053  bl       ext_0004
L0054  cbz      x0, L0114
L0055  mov      x1, xzr
L0056  bl       TeamChallengeDataMgr::IsInTeam@M11518
L0057  tbz      w0, #0, L0032
L0058  ldr      x0, [x19, #0x100]
L0059  cbz      x0, L0114
L0060  mov      x1, xzr
L0061  bl       ChatInputMgr::GetInputInfo@M2249
L0062  cbz      x0, L0114
L0063  ldr      w8, [x0, #0x10]
L0064  mov      x20, x0
L0065  cmp      w8, #1
L0066  b.lt     L0032
L0067  mov      x0, x20
L0068  mov      x1, xzr
L0069  bl       ext_0005
L0070  cmp      w0, #0x200
L0071  b.ge     L0106
L0072  ldr      w1, [x19, #0xf8]
L0073  adrp     x21, ext_0001
L0074  ldr      x21, [x21, #0x1d0]
L0075  add      x0, sp, #0xe0
L0076  mov      x2, x20
L0077  mov      x3, xzr
L0078  bl       ChatMsgParam::.ctor@M2372
L0079  mov      w8, #1
L0080  str      w8, [sp, #0x118]
L0081  ldr      x8, [x19, #0xe8]
L0082  add      x0, sp, #0x150
L0083  add      x1, sp, #0xe0
L0084  mov      w2, #0x70
L0085  str      x8, [sp, #0xf0]
L0086  bl       ext_0006
L0087  ldr      x0, [x21]
L0088  bl       ext_0007
L0089  mov      x19, x0
L0090  add      x0, sp, #0x70
L0091  add      x1, sp, #0x150
L0092  mov      w2, #0x70
L0093  bl       ext_0006
L0094  cbz      x19, L0114
L0095  mov      x0, sp
L0096  add      x1, sp, #0x70
L0097  mov      w2, #0x70
L0098  bl       ext_0006
L0099  mov      x1, sp
L0100  mov      w3, #1
L0101  mov      x0, x19
L0102  mov      x2, xzr
L0103  mov      x4, xzr
L0104  bl       ChatSys::SendChatMsgReq@M2323
L0105  b        L0032
L0106  mov      x0, xzr
L0107  bl       UISys::get_Mgr@M26000
L0108  cbz      x0, L0114
L0109  mov      w1, #0x3e89
L0110  movk     w1, #0x132, lsl #16
L0111  mov      x2, xzr
L0112  bl       UIManager::ShowTipMsg@M307
L0113  b        L0032
L0114  bl       ext_0008
