; 7131  C4Game.FriendNetMsgMgr::HandleFriendDataRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x635]
L0007  ldr      x21, [x21, #0xb60]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0x338]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xb60]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0004
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x635]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0005
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0006
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0007
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0006
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbz      w0, #0, L0052
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldp      x23, x22, [sp], #0x30
L0051  ret
L0052  cbz      x19, L0066
L0053  ldr      x8, [x19, #0x18]
L0054  cbz      x8, L0066
L0055  adrp     x9, ext_0003
L0056  ldr      x9, [x9, #0x338]
L0057  ldr      x19, [x8, #0x6b8]
L0058  ldr      x0, [x9]
L0059  bl       ext_0008
L0060  cbz      x0, L0066
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        FriendMgr::UpdateFriendData@M7073
L0066  bl       ext_0009

; 7141  C4Game.FriendNetMsgMgr::HandleFriendSendTiliRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x63f]
L0007  ldr      x21, [x21, #0xbb0]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xbb0]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0002
L0019  ldr      x0, [x0, #0xe08]
L0020  bl       ext_0003
L0021  mov      w8, #1
L0022  strb     w8, [x23, #0x63f]
L0023  ldr      x0, [x22]
L0024  adrp     x22, ext_0004
L0025  ldr      x21, [x21]
L0026  ldr      w8, [x0, #0xe0]
L0027  ldr      x22, [x22, #0x998]
L0028  cbnz     w8, L0030
L0029  bl       ext_0005
L0030  mov      x0, x21
L0031  mov      x1, xzr
L0032  bl       ext_0006
L0033  ldr      x8, [x22]
L0034  mov      x21, x0
L0035  ldr      w9, [x8, #0xe0]
L0036  cbnz     w9, L0039
L0037  mov      x0, x8
L0038  bl       ext_0005
L0039  mov      w0, w20
L0040  mov      x1, x19
L0041  mov      x2, x21
L0042  mov      x3, xzr
L0043  bl       DodUtil::CheckHaveError@M2462
L0044  tbz      w0, #0, L0049
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldp      x21, x20, [sp, #0x10]
L0047  ldp      x23, x22, [sp], #0x30
L0048  ret
L0049  cbz      x19, L0075
L0050  ldr      x8, [x19, #0x18]
L0051  cbz      x8, L0075
L0052  ldr      x19, [x8, #0x6c8]
L0053  cbz      x19, L0075
L0054  ldr      x8, [x19, #0x10]
L0055  cbz      x8, L0075
L0056  ldr      w20, [x8, #0x10]
L0057  mov      x0, xzr
L0058  bl       UISys::get_Mgr@M26000
L0059  cbz      w20, L0067
L0060  cbz      x0, L0075
L0061  ldr      x1, [x19, #0x10]
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  mov      x2, xzr
L0065  ldp      x23, x22, [sp], #0x30
L0066  b        UIManager::ShowTipMsg@M305
L0067  cbz      x0, L0075
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldp      x21, x20, [sp, #0x10]
L0070  mov      w1, #0x134d
L0071  movk     w1, #0x134, lsl #16
L0072  mov      x2, xzr
L0073  ldp      x23, x22, [sp], #0x30
L0074  b        UIManager::ShowTipMsg@M307
L0075  bl       ext_0007

; 7143  C4Game.FriendNetMsgMgr::HandleFriendGetTiliRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x641]
L0007  ldr      x21, [x21, #0xbc0]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xbc0]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0002
L0019  ldr      x0, [x0, #0xe08]
L0020  bl       ext_0003
L0021  mov      w8, #1
L0022  strb     w8, [x23, #0x641]
L0023  ldr      x0, [x22]
L0024  adrp     x22, ext_0004
L0025  ldr      x21, [x21]
L0026  ldr      w8, [x0, #0xe0]
L0027  ldr      x22, [x22, #0x998]
L0028  cbnz     w8, L0030
L0029  bl       ext_0005
L0030  mov      x0, x21
L0031  mov      x1, xzr
L0032  bl       ext_0006
L0033  ldr      x8, [x22]
L0034  mov      x21, x0
L0035  ldr      w9, [x8, #0xe0]
L0036  cbnz     w9, L0039
L0037  mov      x0, x8
L0038  bl       ext_0005
L0039  mov      w0, w20
L0040  mov      x1, x19
L0041  mov      x2, x21
L0042  mov      x3, xzr
L0043  bl       DodUtil::CheckHaveError@M2462
L0044  tbz      w0, #0, L0049
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldp      x21, x20, [sp, #0x10]
L0047  ldp      x23, x22, [sp], #0x30
L0048  ret
L0049  cbz      x19, L0075
L0050  ldr      x8, [x19, #0x18]
L0051  cbz      x8, L0075
L0052  ldr      x19, [x8, #0x718]
L0053  cbz      x19, L0075
L0054  ldr      x8, [x19, #0x10]
L0055  cbz      x8, L0075
L0056  ldr      w20, [x8, #0x10]
L0057  mov      x0, xzr
L0058  bl       UISys::get_Mgr@M26000
L0059  cbz      w20, L0067
L0060  cbz      x0, L0075
L0061  ldr      x1, [x19, #0x10]
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  mov      x2, xzr
L0065  ldp      x23, x22, [sp], #0x30
L0066  b        UIManager::ShowTipMsg@M305
L0067  cbz      x0, L0075
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldp      x21, x20, [sp, #0x10]
L0070  mov      w1, #0x134c
L0071  movk     w1, #0x134, lsl #16
L0072  mov      x2, xzr
L0073  ldp      x23, x22, [sp], #0x30
L0074  b        UIManager::ShowTipMsg@M307
L0075  bl       ext_0007

; 7146  C4Game.FriendNetMsgMgr::HandleFriendTiliListRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x643]
L0007  ldr      x21, [x21, #0xbc8]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0x338]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xbc8]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0004
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x643]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0005
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0006
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0007
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0006
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbz      w0, #0, L0052
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldp      x23, x22, [sp], #0x30
L0051  ret
L0052  cbz      x19, L0066
L0053  ldr      x8, [x19, #0x18]
L0054  cbz      x8, L0066
L0055  adrp     x9, ext_0003
L0056  ldr      x9, [x9, #0x338]
L0057  ldr      x19, [x8, #0x728]
L0058  ldr      x0, [x9]
L0059  bl       ext_0008
L0060  cbz      x0, L0066
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  b        FriendMgr::UpdateFriendTiLiList@M7080
L0066  bl       ext_0009

; 7147  C4Game.FriendNetMsgMgr::HandleFriendSendTiLiNotifyRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x644]
L0007  ldr      x21, [x21, #0xbd0]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xbd0]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0002
L0019  ldr      x0, [x0, #0xe08]
L0020  bl       ext_0003
L0021  mov      w8, #1
L0022  strb     w8, [x23, #0x644]
L0023  ldr      x0, [x22]
L0024  adrp     x22, ext_0004
L0025  ldr      x21, [x21]
L0026  ldr      w8, [x0, #0xe0]
L0027  ldr      x22, [x22, #0x998]
L0028  cbnz     w8, L0030
L0029  bl       ext_0005
L0030  mov      x0, x21
L0031  mov      x1, xzr
L0032  bl       ext_0006
L0033  ldr      x8, [x22]
L0034  mov      x21, x0
L0035  ldr      w9, [x8, #0xe0]
L0036  cbnz     w9, L0039
L0037  mov      x0, x8
L0038  bl       ext_0005
L0039  mov      w0, w20
L0040  mov      x1, x19
L0041  mov      x2, x21
L0042  mov      x3, xzr
L0043  bl       DodUtil::CheckHaveError@M2462
L0044  tbnz     w0, #0, L0048
L0045  cbz      x19, L0052
L0046  ldr      x8, [x19, #0x18]
L0047  cbz      x8, L0052
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldp      x23, x22, [sp], #0x30
L0051  ret
L0052  bl       ext_0007
