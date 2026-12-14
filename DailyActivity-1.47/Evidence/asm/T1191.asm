; 13158  C4Game.ComingBackNetMgr::HandleDailyMissionData
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x7b7]
L0007  ldr      x21, [x21, #0x278]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xfe8]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x278]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0004
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x7b7]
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
L0047  tbnz     w0, #0, L0063
L0048  cbz      x19, L0067
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0067
L0051  ldr      x19, [x8, #0x3bd0]
L0052  cbz      x19, L0063
L0053  adrp     x8, ext_0003
L0054  ldr      x8, [x8, #0xfe8]
L0055  ldr      x0, [x8]
L0056  bl       ext_0008
L0057  cbz      x0, L0067
L0058  mov      x1, x19
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  ldp      x23, x22, [sp], #0x30
L0062  b        ComingBackDataMgr::UpdateMissionData@M13105
L0063  ldp      x19, x30, [sp, #0x20]
L0064  ldp      x21, x20, [sp, #0x10]
L0065  ldp      x23, x22, [sp], #0x30
L0066  ret
L0067  bl       ext_0009

; 13159  C4Game.ComingBackNetMgr::HandleDailyMissionActiveData
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x7b8]
L0007  ldr      x21, [x21, #0x280]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xfe8]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x280]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0004
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x7b8]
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
L0047  tbnz     w0, #0, L0063
L0048  cbz      x19, L0067
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0067
L0051  ldr      x19, [x8, #0x3bd8]
L0052  cbz      x19, L0063
L0053  adrp     x8, ext_0003
L0054  ldr      x8, [x8, #0xfe8]
L0055  ldr      x0, [x8]
L0056  bl       ext_0008
L0057  cbz      x0, L0067
L0058  mov      x1, x19
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  ldp      x23, x22, [sp], #0x30
L0062  b        ComingBackDataMgr::UpdateMissionActiveData@M13108
L0063  ldp      x19, x30, [sp, #0x20]
L0064  ldp      x21, x20, [sp, #0x10]
L0065  ldp      x23, x22, [sp], #0x30
L0066  ret
L0067  bl       ext_0009

; 13160  C4Game.ComingBackNetMgr::HandleDailyMissionCfg
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x7b9]
L0007  ldr      x21, [x21, #0x288]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xfe8]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x288]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0004
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x7b9]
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
L0047  tbnz     w0, #0, L0063
L0048  cbz      x19, L0067
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0067
L0051  ldr      x19, [x8, #0x3bc8]
L0052  cbz      x19, L0063
L0053  adrp     x8, ext_0003
L0054  ldr      x8, [x8, #0xfe8]
L0055  ldr      x0, [x8]
L0056  bl       ext_0008
L0057  cbz      x0, L0067
L0058  mov      x1, x19
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  ldp      x23, x22, [sp], #0x30
L0062  b        ComingBackDataMgr::UpdateMissionCfg@M13112
L0063  ldp      x19, x30, [sp, #0x20]
L0064  ldp      x21, x20, [sp, #0x10]
L0065  ldp      x23, x22, [sp], #0x30
L0066  ret
L0067  bl       ext_0009

; 13161  C4Game.ComingBackNetMgr::RequestDailyMissionActiveAward
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x22, ext_0001
L0005  ldrb     w8, [x21, #0x7ba]
L0006  ldr      x22, [x22, #0xb30]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0xed0]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0004
L0014  ldr      x0, [x0, #0x290]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0002
L0017  ldr      x0, [x0, #0xe28]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0002
L0020  ldr      x0, [x0, #0xe38]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0001
L0023  ldr      x0, [x0, #0xb30]
L0024  bl       ext_0003
L0025  mov      w8, #1
L0026  strb     w8, [x21, #0x7ba]
L0027  ldr      x0, [x22]
L0028  bl       ext_0005
L0029  cbz      x0, L0084
L0030  mov      w1, #0x127
L0031  mov      x2, xzr
L0032  bl       ActivityDataMgr::GetActivityEntry@M2704
L0033  cbz      x0, L0080
L0034  adrp     x8, ext_0002
L0035  ldr      x8, [x8, #0xe28]
L0036  mov      x22, x0
L0037  ldr      x0, [x8]
L0038  ldr      w8, [x0, #0xe0]
L0039  cbnz     w8, L0041
L0040  bl       ext_0006
L0041  mov      w0, #0x2ad8
L0042  mov      x1, xzr
L0043  bl       ProtoUtil::BuildCSMsg@M19366
L0044  cbz      x0, L0084
L0045  ldr      x8, [x0, #0x18]
L0046  mov      x21, x0
L0047  cbz      x8, L0084
L0048  ldr      x8, [x8, #0x3bf0]
L0049  cbz      x8, L0084
L0050  ldr      w9, [x22, #0x10]
L0051  adrp     x10, ext_0002
L0052  ldr      x10, [x10, #0xe38]
L0053  adrp     x22, ext_0004
L0054  stp      w9, w20, [x8, #0x10]
L0055  adrp     x20, ext_0002
L0056  ldr      x0, [x10]
L0057  ldr      x20, [x20, #0xed0]
L0058  ldr      x22, [x22, #0x290]
L0059  bl       ext_0005
L0060  ldr      x8, [x20]
L0061  mov      x20, x0
L0062  mov      x0, x8
L0063  bl       ext_0007
L0064  ldr      x2, [x22]
L0065  mov      x1, x19
L0066  mov      x3, xzr
L0067  mov      x22, x0
L0068  bl       CSMsgDelegate::.ctor@M19291
L0069  cbz      x20, L0084
L0070  mov      x0, x20
L0071  mov      x1, x21
L0072  ldp      x19, x30, [sp, #0x20]
L0073  ldp      x21, x20, [sp, #0x10]
L0074  mov      w2, #0x2ad9
L0075  mov      w4, #1
L0076  mov      x3, x22
L0077  mov      x5, xzr
L0078  ldr      x22, [sp], #0x30
L0079  b        GameClient::SendCSMsg@M19309
L0080  ldp      x19, x30, [sp, #0x20]
L0081  ldp      x21, x20, [sp, #0x10]
L0082  ldr      x22, [sp], #0x30
L0083  ret
L0084  bl       ext_0008

; 13162  C4Game.ComingBackNetMgr::HandleDailyMissionActiveAward
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x7bb]
L0007  ldr      x21, [x21, #0x298]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x298]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x9d0]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0x5e0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0004
L0025  ldr      x0, [x0, #0x9d8]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0002
L0028  ldr      x0, [x0, #0xe08]
L0029  bl       ext_0003
L0030  mov      w8, #1
L0031  strb     w8, [x23, #0x7bb]
L0032  ldr      x0, [x22]
L0033  adrp     x22, ext_0004
L0034  ldr      x21, [x21]
L0035  ldr      w8, [x0, #0xe0]
L0036  ldr      x22, [x22, #0x998]
L0037  cbnz     w8, L0039
L0038  bl       ext_0005
L0039  mov      x0, x21
L0040  mov      x1, xzr
L0041  bl       ext_0006
L0042  ldr      x8, [x22]
L0043  mov      x21, x0
L0044  ldr      w9, [x8, #0xe0]
L0045  cbnz     w9, L0048
L0046  mov      x0, x8
L0047  bl       ext_0005
L0048  mov      w0, w20
L0049  mov      x1, x19
L0050  mov      x2, x21
L0051  mov      x3, xzr
L0052  bl       DodUtil::CheckHaveError@M2462
L0053  tbz      w0, #0, L0058
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldp      x23, x22, [sp], #0x30
L0057  ret
L0058  cbz      x19, L0121
L0059  ldr      x8, [x19, #0x18]
L0060  cbz      x8, L0121
L0061  ldr      x20, [x8, #0x3bf8]
L0062  cbz      x20, L0121
L0063  ldr      x8, [x20, #0x18]
L0064  cbz      x8, L0121
L0065  ldr      w8, [x8, #0x10]
L0066  cbz      w8, L0076
L0067  mov      x0, xzr
L0068  bl       UISys::get_Mgr@M26000
L0069  cbz      x0, L0121
L0070  ldr      x1, [x20, #0x18]
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldp      x21, x20, [sp, #0x10]
L0073  mov      x2, xzr
L0074  ldp      x23, x22, [sp], #0x30
L0075  b        UIManager::ShowTipMsg@M305
L0076  adrp     x8, ext_0004
L0077  ldr      x8, [x8, #0x5e0]
L0078  adrp     x19, ext_0004
L0079  ldr      x0, [x8]
L0080  ldr      w8, [x0, #0xe0]
L0081  ldr      x19, [x19, #0x9d0]
L0082  cbnz     w8, L0084
L0083  bl       ext_0005
L0084  ldr      x0, [x19]
L0085  bl       ext_0007
L0086  cbz      x0, L0121
L0087  adrp     x10, ext_0004
L0088  ldr      x8, [x0]
L0089  ldr      x10, [x10, #0x9d8]
L0090  ldr      x20, [x20, #0x20]
L0091  mov      x19, x0
L0092  ldrh     w9, [x8, #0x12e]
L0093  ldr      x1, [x10]
L0094  cbz      x9, L0103
L0095  ldr      x10, [x8, #0xb0]
L0096  add      x10, x10, #8
L0097  ldur     x11, [x10, #-8]
L0098  cmp      x11, x1
L0099  b.eq     L0107
L0100  subs     x9, x9, #1
L0101  add      x10, x10, #0x10
L0102  b.ne     L0097
L0103  mov      w2, #0xe
L0104  mov      x0, x19
L0105  bl       ext_0008
L0106  b        L0111
L0107  ldr      w9, [x10]
L0108  add      w9, w9, #0xe
L0109  add      x8, x8, w9, sxtw #4
L0110  add      x0, x8, #0x138
L0111  ldp      x6, x5, [x0]
L0112  mov      x0, x19
L0113  mov      x1, x20
L0114  ldp      x19, x30, [sp, #0x20]
L0115  ldp      x21, x20, [sp, #0x10]
L0116  mov      w2, #1
L0117  mov      w3, #1
L0118  mov      w4, #1
L0119  ldp      x23, x22, [sp], #0x30
L0120  br       x6
L0121  bl       ext_0009

; 13163  C4Game.ComingBackNetMgr::RequestDailyAllAward
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0x7bc]
L0006  ldr      x21, [x21, #0xb30]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_0002
L0010  ldr      x0, [x0, #0xed0]
L0011  bl       ext_0003
L0012  adrp     x0, ext_0004
L0013  ldr      x0, [x0, #0x2a0]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0002
L0016  ldr      x0, [x0, #0xe28]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0002
L0019  ldr      x0, [x0, #0xe38]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0xb30]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0x7bc]
L0026  ldr      x0, [x21]
L0027  bl       ext_0005
L0028  cbz      x0, L0083
L0029  mov      w1, #0x127
L0030  mov      x2, xzr
L0031  bl       ActivityDataMgr::GetActivityEntry@M2704
L0032  cbz      x0, L0079
L0033  adrp     x8, ext_0002
L0034  ldr      x8, [x8, #0xe28]
L0035  mov      x21, x0
L0036  ldr      x0, [x8]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_0006
L0040  mov      w0, #0x2ada
L0041  mov      x1, xzr
L0042  bl       ProtoUtil::BuildCSMsg@M19366
L0043  cbz      x0, L0083
L0044  ldr      x8, [x0, #0x18]
L0045  mov      x20, x0
L0046  cbz      x8, L0083
L0047  ldr      x8, [x8, #0x3c00]
L0048  cbz      x8, L0083
L0049  ldr      w9, [x21, #0x10]
L0050  adrp     x10, ext_0002
L0051  ldr      x10, [x10, #0xe38]
L0052  adrp     x21, ext_0002
L0053  str      w9, [x8, #0x10]
L0054  adrp     x22, ext_0004
L0055  ldr      x0, [x10]
L0056  ldr      x21, [x21, #0xed0]
L0057  ldr      x22, [x22, #0x2a0]
L0058  bl       ext_0005
L0059  ldr      x8, [x21]
L0060  mov      x21, x0
L0061  mov      x0, x8
L0062  bl       ext_0007
L0063  ldr      x2, [x22]
L0064  mov      x1, x19
L0065  mov      x3, xzr
L0066  mov      x22, x0
L0067  bl       CSMsgDelegate::.ctor@M19291
L0068  cbz      x21, L0083
L0069  mov      x0, x21
L0070  mov      x1, x20
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldp      x21, x20, [sp, #0x10]
L0073  mov      w2, #0x2adb
L0074  mov      w4, #1
L0075  mov      x3, x22
L0076  mov      x5, xzr
L0077  ldr      x22, [sp], #0x30
L0078  b        GameClient::SendCSMsg@M19309
L0079  ldp      x19, x30, [sp, #0x20]
L0080  ldp      x21, x20, [sp, #0x10]
L0081  ldr      x22, [sp], #0x30
L0082  ret
L0083  bl       ext_0008

; 13164  C4Game.ComingBackNetMgr::HandleDailyAllAward
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x7bd]
L0007  ldr      x21, [x21, #0x2a8]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x2a8]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x9d0]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0x5e0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0004
L0025  ldr      x0, [x0, #0x9d8]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0002
L0028  ldr      x0, [x0, #0xe08]
L0029  bl       ext_0003
L0030  mov      w8, #1
L0031  strb     w8, [x23, #0x7bd]
L0032  ldr      x0, [x22]
L0033  adrp     x22, ext_0004
L0034  ldr      x21, [x21]
L0035  ldr      w8, [x0, #0xe0]
L0036  ldr      x22, [x22, #0x998]
L0037  cbnz     w8, L0039
L0038  bl       ext_0005
L0039  mov      x0, x21
L0040  mov      x1, xzr
L0041  bl       ext_0006
L0042  ldr      x8, [x22]
L0043  mov      x21, x0
L0044  ldr      w9, [x8, #0xe0]
L0045  cbnz     w9, L0048
L0046  mov      x0, x8
L0047  bl       ext_0005
L0048  mov      w0, w20
L0049  mov      x1, x19
L0050  mov      x2, x21
L0051  mov      x3, xzr
L0052  bl       DodUtil::CheckHaveError@M2462
L0053  tbz      w0, #0, L0058
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldp      x23, x22, [sp], #0x30
L0057  ret
L0058  cbz      x19, L0121
L0059  ldr      x8, [x19, #0x18]
L0060  cbz      x8, L0121
L0061  ldr      x20, [x8, #0x3c08]
L0062  cbz      x20, L0121
L0063  ldr      x8, [x20, #0x18]
L0064  cbz      x8, L0121
L0065  ldr      w8, [x8, #0x10]
L0066  cbz      w8, L0076
L0067  mov      x0, xzr
L0068  bl       UISys::get_Mgr@M26000
L0069  cbz      x0, L0121
L0070  ldr      x1, [x20, #0x18]
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldp      x21, x20, [sp, #0x10]
L0073  mov      x2, xzr
L0074  ldp      x23, x22, [sp], #0x30
L0075  b        UIManager::ShowTipMsg@M305
L0076  adrp     x8, ext_0004
L0077  ldr      x8, [x8, #0x5e0]
L0078  adrp     x19, ext_0004
L0079  ldr      x0, [x8]
L0080  ldr      w8, [x0, #0xe0]
L0081  ldr      x19, [x19, #0x9d0]
L0082  cbnz     w8, L0084
L0083  bl       ext_0005
L0084  ldr      x0, [x19]
L0085  bl       ext_0007
L0086  cbz      x0, L0121
L0087  adrp     x10, ext_0004
L0088  ldr      x8, [x0]
L0089  ldr      x10, [x10, #0x9d8]
L0090  ldr      x20, [x20, #0x20]
L0091  mov      x19, x0
L0092  ldrh     w9, [x8, #0x12e]
L0093  ldr      x1, [x10]
L0094  cbz      x9, L0103
L0095  ldr      x10, [x8, #0xb0]
L0096  add      x10, x10, #8
L0097  ldur     x11, [x10, #-8]
L0098  cmp      x11, x1
L0099  b.eq     L0107
L0100  subs     x9, x9, #1
L0101  add      x10, x10, #0x10
L0102  b.ne     L0097
L0103  mov      w2, #0xe
L0104  mov      x0, x19
L0105  bl       ext_0008
L0106  b        L0111
L0107  ldr      w9, [x10]
L0108  add      w9, w9, #0xe
L0109  add      x8, x8, w9, sxtw #4
L0110  add      x0, x8, #0x138
L0111  ldp      x6, x5, [x0]
L0112  mov      x0, x19
L0113  mov      x1, x20
L0114  ldp      x19, x30, [sp, #0x20]
L0115  ldp      x21, x20, [sp, #0x10]
L0116  mov      w3, #1
L0117  mov      w4, #1
L0118  mov      w2, wzr
L0119  ldp      x23, x22, [sp], #0x30
L0120  br       x6
L0121  bl       ext_0009
