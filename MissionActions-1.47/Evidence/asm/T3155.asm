; 29595  C4Game.ChatUI::set_CurChannel
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  ldrb     w8, [x21, #0x2ee]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x1d0]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0xf70]
L0012  bl       ext_0002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x2ee]
L0015  ldr      x0, [x19, #0x198]
L0016  str      w20, [x19, #0x170]
L0017  cbz      x0, L0075
L0018  adrp     x8, ext_0003
L0019  ldr      x8, [x8, #0xf70]
L0020  ldr      x2, [x19, #0x178]
L0021  mov      w1, w20
L0022  ldr      x3, [x8]
L0023  bl       ext_0004
L0024  ldr      x0, [x19, #0x180]
L0025  cbz      x0, L0075
L0026  ldr      x2, [x19, #0x178]
L0027  adrp     x21, ext_0001
L0028  ldr      x21, [x21, #0x1d0]
L0029  mov      w1, w20
L0030  mov      x3, xzr
L0031  bl       ChatInputWidget::SetChannel@M29432
L0032  ldr      x0, [x21]
L0033  bl       ext_0005
L0034  cbz      x0, L0075
L0035  ldr      w8, [x0, #0x78]
L0036  cmp      w8, #1
L0037  b.lt     L0048
L0038  ldr      w8, [x19, #0x170]
L0039  cmp      w8, #4
L0040  b.ne     L0048
L0041  ldr      x0, [x21]
L0042  bl       ext_0005
L0043  cbz      x0, L0075
L0044  ldr      x8, [x19, #0x180]
L0045  cbz      x8, L0072
L0046  ldr      w1, [x0, #0x78]
L0047  b        L0063
L0048  ldr      x0, [x21]
L0049  bl       ext_0005
L0050  cbz      x0, L0075
L0051  ldr      w8, [x0, #0x88]
L0052  cmp      w8, #1
L0053  b.lt     L0065
L0054  ldr      w8, [x19, #0x170]
L0055  cmp      w8, #5
L0056  b.ne     L0065
L0057  ldr      x0, [x21]
L0058  bl       ext_0005
L0059  cbz      x0, L0075
L0060  ldr      x8, [x19, #0x180]
L0061  cbz      x8, L0072
L0062  ldr      w1, [x0, #0x88]
L0063  mov      x0, x8
L0064  b        L0068
L0065  ldr      x0, [x19, #0x180]
L0066  cbz      x0, L0072
L0067  mov      w1, wzr
L0068  ldp      x19, x30, [sp, #0x10]
L0069  mov      x2, xzr
L0070  ldp      x21, x20, [sp], #0x20
L0071  b        ChatInputWidget::SetSendIntervalTime@M29435
L0072  ldp      x19, x30, [sp, #0x10]
L0073  ldp      x21, x20, [sp], #0x20
L0074  ret
L0075  bl       ext_0006

; 29596  C4Game.ChatUI::Init
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  ldrb     w8, [x23, #0x2ef]
L0005  mov      w19, w3
L0006  mov      x21, x2
L0007  mov      x22, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x560]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0x1d0]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x2f0]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0005
L0020  ldr      x0, [x0, #0x5e0]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0004
L0023  ldr      x0, [x0, #0x2f8]
L0024  bl       ext_0002
L0025  mov      w8, #1
L0026  strb     w8, [x23, #0x2ef]
L0027  str      x22, [x20, #0x178]
L0028  cbz      x20, L0152
L0029  adrp     x22, ext_0003
L0030  ldr      x22, [x22, #0x1d0]
L0031  cmp      w19, #0
L0032  mov      w8, #4
L0033  csel     w1, w8, w19, eq
L0034  mov      x0, x20
L0035  bl       ChatUI::set_CurChannel@M29595
L0036  cmp      w19, #5
L0037  b.ne     L0041
L0038  mov      w8, #1
L0039  str      x8, [x20, #0x178]
L0040  b        L0043
L0041  ldr      x8, [x20, #0x178]
L0042  cbz      x8, L0057
L0043  ldr      x0, [x22]
L0044  bl       ext_0006
L0045  cbz      x0, L0152
L0046  ldr      x2, [x20, #0x178]
L0047  mov      w1, w19
L0048  mov      x3, xzr
L0049  bl       ChatSys::RequestSetReadChat@M2325
L0050  ldr      x0, [x22]
L0051  bl       ext_0006
L0052  cbz      x0, L0152
L0053  ldr      x1, [x20, #0x178]
L0054  mov      w2, wzr
L0055  mov      x3, xzr
L0056  bl       ChatSys::RemoveUnRead@M2300
L0057  ldr      x0, [x22]
L0058  bl       ext_0006
L0059  cbz      x0, L0152
L0060  ldr      w8, [x20, #0x170]
L0061  str      w8, [x0, #0x58]
L0062  ldr      x0, [x22]
L0063  bl       ext_0006
L0064  cbz      x0, L0152
L0065  ldr      x8, [x20, #0x178]
L0066  mov      w1, wzr
L0067  str      x8, [x0, #0xa0]
L0068  mov      x0, x20
L0069  bl       ChatUI::UpdateChatInfo@M29599
L0070  ldr      x0, [x20, #0x188]
L0071  cbz      x0, L0152
L0072  ldr      w1, [x20, #0x170]
L0073  bl       ChatUITabWidget::SetChannal@M29630
L0074  ldr      x0, [x20, #0x180]
L0075  cbz      x0, L0152
L0076  mov      w1, #1
L0077  mov      w2, wzr
L0078  mov      x3, xzr
L0079  bl       ChatInputWidget::UpdateChatInfo@M29436
L0080  mov      x0, x20
L0081  bl       ChatUI::ShowChatSystem@M29605
L0082  mov      x0, x20
L0083  bl       ChatUI::ShowChatPrivate@M29604
L0084  ldr      x0, [x22]
L0085  bl       ext_0006
L0086  cbz      x0, L0152
L0087  mov      x1, xzr
L0088  bl       ChatSys::CurChatChannelIsPrivate@M2317
L0089  tbz      w0, #0, L0135
L0090  ldr      x0, [x20, #0x190]
L0091  cbz      x0, L0152
L0092  ldr      x2, [x20, #0x178]
L0093  adrp     x23, ext_0005
L0094  adrp     x22, ext_0004
L0095  ldr      x23, [x23, #0x5e0]
L0096  b        ext_0007
L0097  mov      x1, x21
L0098  mov      x3, xzr
L0099  bl       ChatPrivateGroup::RefreshSelect@M29566
L0100  ldr      x0, [x23]
L0101  ldr      w8, [x0, #0xe0]
L0102  cbnz     w8, L0104
L0103  bl       ext_0008
L0104  ldr      x0, [x22]
L0105  bl       ext_0009
L0106  cbz      x0, L0152
L0107  adrp     x10, ext_0004
L0108  ldr      x8, [x0]
L0109  ldr      x10, [x10, #0x2f8]
L0110  ldr      x20, [x20, #0x178]
L0111  mov      x21, x0
L0112  ldrh     w9, [x8, #0x12e]
L0113  ldr      x1, [x10]
L0114  cbz      x9, L0123
L0115  ldr      x10, [x8, #0xb0]
L0116  add      x10, x10, #8
L0117  ldur     x11, [x10, #-8]
L0118  cmp      x11, x1
L0119  b.eq     L0127
L0120  subs     x9, x9, #1
L0121  add      x10, x10, #0x10
L0122  b.ne     L0117
L0123  mov      w2, #0x14
L0124  mov      x0, x21
L0125  bl       ext_0010
L0126  b        L0131
L0127  ldr      w9, [x10]
L0128  add      w9, w9, #0x14
L0129  add      x8, x8, w9, sxtw #4
L0130  add      x0, x8, #0x138
L0131  ldp      x8, x2, [x0]
L0132  mov      x0, x21
L0133  mov      x1, x20
L0134  blr      x8
L0135  cmp      w19, #5
L0136  b.ne     L0148
L0137  adrp     x8, ext_0001
L0138  ldr      x8, [x8, #0x560]
L0139  ldr      x0, [x8]
L0140  bl       ext_0006
L0141  cbz      x0, L0152
L0142  ldp      x19, x30, [sp, #0x20]
L0143  ldp      x21, x20, [sp, #0x10]
L0144  mov      w1, wzr
L0145  mov      x2, xzr
L0146  ldp      x23, x22, [sp], #0x30
L0147  b        ConvoyDataMgr::RefreshChatRed@M5365
L0148  ldp      x19, x30, [sp, #0x20]
L0149  ldp      x21, x20, [sp, #0x10]
L0150  ldp      x23, x22, [sp], #0x30
L0151  ret
L0152  bl       ext_0011

; 29602  C4Game.ChatUI::ChangeChatChannel
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  ldrb     w8, [x21, #0x2f2]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x1d0]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0xf98]
L0012  bl       ext_0002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x2f2]
L0015  cbz      x20, L0040
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0x1d0]
L0018  ldr      x0, [x8]
L0019  bl       ext_0004
L0020  cbz      x0, L0043
L0021  adrp     x8, ext_0003
L0022  ldr      x8, [x8, #0xf98]
L0023  mov      w1, #1
L0024  mov      x3, xzr
L0025  ldr      x8, [x8]
L0026  ldr      x8, [x8, #0xb8]
L0027  ldr      x2, [x8]
L0028  bl       ChatSys::AddUnSendText@M2312
L0029  ldr      x1, [x20, #0x18]
L0030  ldr      x2, [x20, #0x28]
L0031  ldr      w3, [x20, #0x10]
L0032  mov      x0, x19
L0033  bl       ChatUI::Init@M29596
L0034  ldr      x0, [x19, #0x180]
L0035  cbz      x0, L0043
L0036  ldp      x19, x30, [sp, #0x10]
L0037  mov      x1, xzr
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        ChatInputWidget::SetDefaultInputInfo@M29434
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldp      x21, x20, [sp], #0x20
L0042  ret
L0043  bl       ext_0005

; 29606  C4Game.ChatUI::SetInputWidgetSendIntervalTime
L0000  ldr      x0, [x0, #0x180]
L0001  cbz      x0, L0004
L0002  mov      x2, xzr
L0003  b        ChatInputWidget::SetSendIntervalTime@M29435
L0004  ret
