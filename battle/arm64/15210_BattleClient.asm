; 102380  BattleClient::get_SlowMode()
L0000  ldrb     w0, [x0, #0x78]
L0001  ret

; 102381  BattleClient::get_SpeedUp()
L0000  ldr      x0, [x0, #0x80]
L0001  ret

; 102382  BattleClient::set_SpeedUp(value)
L0000  str      x1, [x0, #0x80]
L0001  ret

; 102383  BattleClient::add_m_eventHandle(value)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xb6c]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0x408]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xb6c]
L0014  adrp     x24, ext_00184
L0015  ldr      x21, [x20, #0x88]!
L0016  ldr      x24, [x24, #0x408]
L0017  mov      x0, x21
L0018  mov      x1, x19
L0019  mov      x2, xzr
L0020  bl       ext_00109
L0021  cbz      x0, L0029
L0022  ldr      x23, [x24]
L0023  mov      x22, x0
L0024  mov      x1, x23
L0025  bl       ext_00019
L0026  mov      x1, x0
L0027  cbnz     x0, L0030
L0028  b        L0041
L0029  mov      x1, xzr
L0030  mov      x0, x20
L0031  mov      x2, x21
L0032  bl       ext_00110
L0033  cmp      x21, x0
L0034  mov      x21, x0
L0035  b.ne     L0017
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  ret
L0041  mov      x0, x22
L0042  mov      x1, x23
L0043  bl       ext_00111

; 102384  BattleClient::remove_m_eventHandle(value)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xb6d]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0x408]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xb6d]
L0014  adrp     x24, ext_00184
L0015  ldr      x21, [x20, #0x88]!
L0016  ldr      x24, [x24, #0x408]
L0017  mov      x0, x21
L0018  mov      x1, x19
L0019  mov      x2, xzr
L0020  bl       ext_00112
L0021  cbz      x0, L0029
L0022  ldr      x23, [x24]
L0023  mov      x22, x0
L0024  mov      x1, x23
L0025  bl       ext_00019
L0026  mov      x1, x0
L0027  cbnz     x0, L0030
L0028  b        L0041
L0029  mov      x1, xzr
L0030  mov      x0, x20
L0031  mov      x2, x21
L0032  bl       ext_00110
L0033  cmp      x21, x0
L0034  mov      x21, x0
L0035  b.ne     L0017
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  ret
L0041  mov      x0, x22
L0042  mov      x1, x23
L0043  bl       ext_00111

; 102385  BattleClient::get_IsTimeOut()
L0000  ldr      w8, [x0, #0xe0]
L0001  cmp      w8, #6
L0002  cset     w0, eq
L0003  ret

; 102386  BattleClient::get_Status()
L0000  ldr      w0, [x0, #0x5c]
L0001  ret

; 102387  BattleClient::set_Status(value)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xb6e]
L0006  mov      w21, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x498]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x410]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00018
L0016  ldr      x0, [x0, #0xb58]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00023
L0019  ldr      x0, [x0, #0x110]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00184
L0022  ldr      x0, [x0, #0x418]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xb6e]
L0026  ldr      w20, [x19, #0x5c]
L0027  cmp      w20, w21
L0028  b.eq     L0088
L0029  adrp     x22, ext_00018
L0030  adrp     x23, ext_00184
L0031  ldr      x22, [x22, #0xb58]
L0032  ldr      x23, [x23, #0x410]
L0033  str      w21, [x19, #0x5c]
L0034  bl       BattleClient::GetNowRealTime
L0035  mov      x0, x19
L0036  mov      w1, w20
L0037  str      s0, [x19, #0x60]
L0038  bl       BattleClient::OnStatusChanged
L0039  ldr      x0, [x22]
L0040  mov      w1, #2
L0041  bl       ext_00007
L0042  mov      x20, x0
L0043  ldr      x0, [x23]
L0044  add      x1, sp, #0xc
L0045  str      w21, [sp, #0xc]
L0046  bl       ext_00040
L0047  cbz      x20, L0097
L0048  mov      x21, x0
L0049  cbz      x0, L0055
L0050  ldr      x8, [x20]
L0051  mov      x0, x21
L0052  ldr      x1, [x8, #0x40]
L0053  bl       ext_00019
L0054  cbz      x0, L0094
L0055  ldr      w8, [x20, #0x18]
L0056  cbz      w8, L0093
L0057  adrp     x8, ext_00023
L0058  ldr      x8, [x8, #0x110]
L0059  str      x21, [x20, #0x20]
L0060  ldr      w9, [x19, #0x60]
L0061  add      x1, sp, #8
L0062  ldr      x0, [x8]
L0063  str      w9, [sp, #8]
L0064  bl       ext_00040
L0065  mov      x19, x0
L0066  cbz      x0, L0072
L0067  ldr      x8, [x20]
L0068  mov      x0, x19
L0069  ldr      x1, [x8, #0x40]
L0070  bl       ext_00019
L0071  cbz      x0, L0094
L0072  ldr      w8, [x20, #0x18]
L0073  cmp      w8, #1
L0074  b.ls     L0093
L0075  adrp     x8, ext_00023
L0076  ldr      x8, [x8, #0x498]
L0077  str      x19, [x20, #0x28]
L0078  adrp     x19, ext_00184
L0079  ldr      x0, [x8]
L0080  ldr      w8, [x0, #0xe0]
L0081  ldr      x19, [x19, #0x418]
L0082  cbnz     w8, L0084
L0083  bl       ext_00016
L0084  ldr      x0, [x19]
L0085  mov      x1, x20
L0086  mov      x2, xzr
L0087  bl       ext_00262
L0088  ldp      x19, x30, [sp, #0x30]
L0089  ldp      x21, x20, [sp, #0x20]
L0090  ldp      x23, x22, [sp, #0x10]
L0091  add      sp, sp, #0x40
L0092  ret
L0093  bl       ext_00012
L0094  bl       ext_00020
L0095  mov      x1, xzr
L0096  bl       ext_00021
L0097  bl       ext_00011

; 102388  BattleClient::RefreshStatusTime()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       BattleClient::GetNowRealTime
L0003  str      s0, [x19, #0x60]
L0004  ldp      x19, x30, [sp], #0x10
L0005  ret

; 102389  BattleClient::get_IsOfflined()
L0000  ldr      w8, [x0, #0x5c]
L0001  cmp      w8, #6
L0002  cset     w0, eq
L0003  ret

; 102390  BattleClient::get_IsOfflineAndAutoConnecting()
L0000  ldr      w8, [x0, #0x5c]
L0001  cmp      w8, #3
L0002  b.ne     L0007
L0003  ldrb     w8, [x0, #0x70]
L0004  cmp      w8, #0
L0005  cset     w0, ne
L0006  ret
L0007  mov      w0, wzr
L0008  ret

; 102391  BattleClient::get_IsFirstTryReady()
L0000  ldr      w8, [x0, #0x5c]
L0001  cmp      w8, #3
L0002  b.ne     L0007
L0003  ldrb     w8, [x0, #0x70]
L0004  cmp      w8, #0
L0005  cset     w0, eq
L0006  ret
L0007  mov      w0, wzr
L0008  ret

; 102392  BattleClient::get_IsConnected()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x38]
L0002  cbz      x8, L0013
L0003  ldr      x8, [x0, #0x48]
L0004  cbz      x8, L0020
L0005  ldr      w8, [x8, #0x10]
L0006  cbz      w8, L0013
L0007  ldr      w8, [x0, #0x5c]
L0008  and      w9, w8, #0xfffffffe
L0009  cmp      w9, #2
L0010  b.ne     L0015
L0011  mov      w0, #1
L0012  b        L0018
L0013  mov      w0, wzr
L0014  b        L0018
L0015  orr      w8, w8, #1
L0016  cmp      w8, #5
L0017  cset     w0, eq
L0018  ldr      x30, [sp], #0x10
L0019  ret
L0020  bl       ext_00011

; 102393  BattleClient::get_CanReReadyStatus()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x38]
L0002  cbz      x8, L0019
L0003  ldr      x8, [x0, #0x48]
L0004  cbz      x8, L0022
L0005  ldr      w8, [x8, #0x10]
L0006  cbz      w8, L0019
L0007  ldr      w8, [x0, #0x5c]
L0008  cmp      w8, #5
L0009  b.hi     L0015
L0010  mov      w0, #1
L0011  lsl      w9, w0, w8
L0012  mov      w10, #0x2c
L0013  tst      w9, w10
L0014  b.ne     L0020
L0015  orr      w8, w8, #2
L0016  cmp      w8, #6
L0017  cset     w0, eq
L0018  b        L0020
L0019  mov      w0, wzr
L0020  ldr      x30, [sp], #0x10
L0021  ret
L0022  bl       ext_00011

; 102394  BattleClient::get_IsWaitOtherReady()
L0000  ldr      w8, [x0, #0x5c]
L0001  cmp      w8, #3
L0002  b.ne     L0007
L0003  ldrb     w8, [x0, #0x71]
L0004  cmp      w8, #0
L0005  cset     w0, ne
L0006  ret
L0007  mov      w0, wzr
L0008  ret

; 102395  BattleClient::get_IsReady()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x38]
L0002  cbz      x8, L0011
L0003  ldr      x8, [x0, #0x48]
L0004  cbz      x8, L0014
L0005  ldr      w8, [x8, #0x10]
L0006  cbz      w8, L0011
L0007  ldr      w8, [x0, #0x5c]
L0008  cmp      w8, #5
L0009  cset     w0, eq
L0010  b        L0012
L0011  mov      w0, wzr
L0012  ldr      x30, [sp], #0x10
L0013  ret
L0014  bl       ext_00011

; 102396  BattleClient::get_IsTraceReady()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x38]
L0002  cbz      x8, L0011
L0003  ldr      x8, [x0, #0x48]
L0004  cbz      x8, L0014
L0005  ldr      w8, [x8, #0x10]
L0006  cbz      w8, L0011
L0007  ldr      w8, [x0, #0x5c]
L0008  cmp      w8, #4
L0009  cset     w0, eq
L0010  b        L0012
L0011  mov      w0, wzr
L0012  ldr      x30, [sp], #0x10
L0013  ret
L0014  bl       ext_00011

; 102397  BattleClient::get_WaitTraceReadyClientRunFrameId()
L0000  ldr      w0, [x0, #0xf4]
L0001  ret

; 102398  BattleClient::set_WaitTraceReadyClientRunFrameId(value)
L0000  str      w1, [x0, #0xf4]
L0001  ret

; 102399  BattleClient::get_WaitTraceReadySvrRunFrameId()
L0000  ldr      w0, [x0, #0xf8]
L0001  ret

; 102400  BattleClient::set_WaitTraceReadySvrRunFrameId(value)
L0000  str      w1, [x0, #0xf8]
L0001  ret

; 102401  BattleClient::GetOfflineReconnectCnt()
L0000  ldr      w0, [x0, #0xfc]
L0001  ret

; 102402  BattleClient::RegEventHandle(handler)
L0000  b        BattleClient::add_m_eventHandle

; 102403  BattleClient::Connect(syncMinDurTime, relaySourceData, server, port, roomId, roomSeq, roleId, timeout)
L0000  sub      sp, sp, #0x70
L0001  stp      d9, d8, [sp, #0x10]
L0002  stp      x27, x26, [sp, #0x20]
L0003  stp      x25, x24, [sp, #0x30]
L0004  stp      x23, x22, [sp, #0x40]
L0005  stp      x21, x20, [sp, #0x50]
L0006  stp      x19, x30, [sp, #0x60]
L0007  adrp     x26, ext_00000
L0008  adrp     x27, ext_00018
L0009  ldrb     w8, [x26, #0xb6f]
L0010  ldr      x27, [x27, #0xb58]
L0011  mov      v8.16b, v1.16b
L0012  mov      x19, x6
L0013  mov      w20, w5
L0014  mov      w21, w4
L0015  mov      w22, w3
L0016  mov      x23, x2
L0017  mov      x25, x1
L0018  mov      v9.16b, v0.16b
L0019  mov      x24, x0
L0020  tbnz     w8, #0, L0038
L0021  adrp     x0, ext_00023
L0022  ldr      x0, [x0, #0x498]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00018
L0025  ldr      x0, [x0, #0xbf0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00018
L0028  ldr      x0, [x0, #0xb58]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00023
L0031  ldr      x0, [x0, #0x110]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00184
L0034  ldr      x0, [x0, #0x428]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x26, #0xb6f]
L0038  ldr      x0, [x27]
L0039  mov      w1, #3
L0040  bl       ext_00007
L0041  cbz      x0, L0127
L0042  mov      x26, x0
L0043  cbz      x23, L0049
L0044  ldr      x8, [x26]
L0045  mov      x0, x23
L0046  ldr      x1, [x8, #0x40]
L0047  bl       ext_00019
L0048  cbz      x0, L0128
L0049  ldr      w8, [x26, #0x18]
L0050  cbz      w8, L0126
L0051  adrp     x8, ext_00018
L0052  ldr      x8, [x8, #0xbf0]
L0053  str      x23, [x26, #0x20]
L0054  add      x1, sp, #0xc
L0055  str      w22, [sp, #0xc]
L0056  ldr      x0, [x8]
L0057  bl       ext_00040
L0058  mov      x27, x0
L0059  cbz      x0, L0065
L0060  ldr      x8, [x26]
L0061  mov      x0, x27
L0062  ldr      x1, [x8, #0x40]
L0063  bl       ext_00019
L0064  cbz      x0, L0128
L0065  ldr      w8, [x26, #0x18]
L0066  cmp      w8, #1
L0067  b.ls     L0126
L0068  adrp     x8, ext_00023
L0069  ldr      x8, [x8, #0x110]
L0070  str      x27, [x26, #0x28]
L0071  add      x1, sp, #8
L0072  str      s9, [sp, #8]
L0073  ldr      x0, [x8]
L0074  bl       ext_00040
L0075  mov      x27, x0
L0076  cbz      x0, L0082
L0077  ldr      x8, [x26]
L0078  mov      x0, x27
L0079  ldr      x1, [x8, #0x40]
L0080  bl       ext_00019
L0081  cbz      x0, L0128
L0082  ldr      w8, [x26, #0x18]
L0083  cmp      w8, #2
L0084  b.ls     L0126
L0085  adrp     x8, ext_00023
L0086  ldr      x8, [x8, #0x498]
L0087  str      x27, [x26, #0x30]
L0088  adrp     x27, ext_00184
L0089  ldr      x0, [x8]
L0090  ldr      w8, [x0, #0xe0]
L0091  ldr      x27, [x27, #0x428]
L0092  cbnz     w8, L0094
L0093  bl       ext_00016
L0094  ldr      x0, [x27]
L0095  mov      x1, x26
L0096  mov      x2, xzr
L0097  bl       ext_00262
L0098  mov      w1, #2
L0099  mov      x0, x24
L0100  bl       BattleClient::Close
L0101  ldr      x8, [x24, #0x10]
L0102  cbz      x8, L0127
L0103  stp      xzr, xzr, [x8, #0x10]
L0104  ldr      x8, [x24, #0x18]
L0105  cbz      x8, L0127
L0106  mov      x0, x24
L0107  mov      x1, x23
L0108  mov      w2, w22
L0109  mov      w3, w21
L0110  mov      w4, w20
L0111  mov      x5, x19
L0112  mov      v0.16b, v8.16b
L0113  stp      xzr, xzr, [x8, #0x10]
L0114  str      x25, [x24, #0xd0]
L0115  str      s9, [x24, #0xd8]
L0116  bl       BattleClient::DoConnect
L0117  ldp      x19, x30, [sp, #0x60]
L0118  ldp      x21, x20, [sp, #0x50]
L0119  ldp      x23, x22, [sp, #0x40]
L0120  ldp      x25, x24, [sp, #0x30]
L0121  ldp      x27, x26, [sp, #0x20]
L0122  ldp      d9, d8, [sp, #0x10]
L0123  and      w0, w0, #1
L0124  add      sp, sp, #0x70
L0125  ret
L0126  bl       ext_00012
L0127  bl       ext_00011
L0128  bl       ext_00020
L0129  mov      x1, xzr
L0130  bl       ext_00021

; 102404  BattleClient::DoConnect(server, port, roomId, roomSeq, roleId, timeout)
L0000  sub      sp, sp, #0x80
L0001  str      d8, [sp, #0x10]
L0002  stp      x28, x27, [sp, #0x20]
L0003  stp      x26, x25, [sp, #0x30]
L0004  stp      x24, x23, [sp, #0x40]
L0005  stp      x22, x21, [sp, #0x50]
L0006  stp      x20, x19, [sp, #0x60]
L0007  stp      x29, x30, [sp, #0x70]
L0008  adrp     x25, ext_00000
L0009  ldrb     w8, [x25, #0xb70]
L0010  mov      v8.16b, v0.16b
L0011  mov      x24, x5
L0012  mov      w22, w4
L0013  mov      w23, w3
L0014  mov      w19, w2
L0015  mov      x20, x1
L0016  mov      x21, x0
L0017  tbnz     w8, #0, L0065
L0018  adrp     x0, ext_00018
L0019  ldr      x0, [x0, #0xb50]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00023
L0022  ldr      x0, [x0, #0x498]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00184
L0025  ldr      x0, [x0, #0x438]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00184
L0028  ldr      x0, [x0, #0x440]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00184
L0031  ldr      x0, [x0, #0x448]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00184
L0034  ldr      x0, [x0, #0x450]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0x698]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00001
L0040  ldr      x0, [x0, #0x9b8]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00184
L0043  ldr      x0, [x0, #0x430]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00018
L0046  ldr      x0, [x0, #0xbf0]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00018
L0049  ldr      x0, [x0, #0xb58]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00184
L0052  ldr      x0, [x0, #0x458]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00184
L0055  ldr      x0, [x0, #0x460]
L0056  bl       ext_00002
L0057  adrp     x0, ext_00184
L0058  ldr      x0, [x0, #0x468]
L0059  bl       ext_00002
L0060  adrp     x0, ext_00184
L0061  ldr      x0, [x0, #0x470]
L0062  bl       ext_00002
L0063  mov      w8, #1
L0064  strb     w8, [x25, #0xb70]
L0065  adrp     x27, ext_00023
L0066  adrp     x28, ext_00018
L0067  ldr      x27, [x27, #0x498]
L0068  ldr      x28, [x28, #0xb50]
L0069  mov      x0, x20
L0070  mov      x1, xzr
L0071  str      xzr, [sp, #0x18]
L0072  bl       ext_00326
L0073  tbz      w0, #0, L0106
L0074  ldr      x19, [x28]
L0075  ldr      x8, [x19, #0x38]
L0076  cbnz     x8, L0080
L0077  mov      x0, x19
L0078  bl       ext_00068
L0079  ldr      x8, [x19, #0x38]
L0080  ldr      x0, [x8, #0x10]
L0081  ldrb     w8, [x0, #0x135]
L0082  tbnz     w8, #0, L0084
L0083  bl       ext_00069
L0084  ldr      w8, [x0, #0xe0]
L0085  cbnz     w8, L0087
L0086  bl       ext_00016
L0087  ldr      x8, [x19, #0x38]
L0088  ldr      x0, [x8, #0x10]
L0089  ldrb     w8, [x0, #0x135]
L0090  tbnz     w8, #0, L0092
L0091  bl       ext_00069
L0092  ldr      x8, [x27]
L0093  ldr      x9, [x0, #0xb8]
L0094  adrp     x20, ext_00184
L0095  ldr      w10, [x8, #0xe0]
L0096  ldr      x19, [x9]
L0097  ldr      x20, [x20, #0x468]
L0098  cbnz     w10, L0101
L0099  mov      x0, x8
L0100  bl       ext_00016
L0101  ldr      x0, [x20]
L0102  mov      x1, x19
L0103  mov      x2, xzr
L0104  bl       ext_00070
L0105  b        L0304
L0106  adrp     x8, ext_00018
L0107  ldr      x8, [x8, #0xb58]
L0108  str      s8, [x21, #0x68]
L0109  mov      w1, #2
L0110  ldr      x0, [x8]
L0111  bl       ext_00007
L0112  cbz      x0, L0314
L0113  mov      x25, x0
L0114  cbz      x20, L0120
L0115  ldr      x8, [x25]
L0116  mov      x0, x20
L0117  ldr      x1, [x8, #0x40]
L0118  bl       ext_00019
L0119  cbz      x0, L0316
L0120  ldr      w8, [x25, #0x18]
L0121  cbz      w8, L0315
L0122  adrp     x8, ext_00018
L0123  ldr      x8, [x8, #0xbf0]
L0124  str      x20, [x25, #0x20]
L0125  add      x1, sp, #0xc
L0126  str      w19, [sp, #0xc]
L0127  ldr      x0, [x8]
L0128  bl       ext_00040
L0129  mov      x26, x0
L0130  cbz      x0, L0136
L0131  ldr      x8, [x25]
L0132  mov      x0, x26
L0133  ldr      x1, [x8, #0x40]
L0134  bl       ext_00019
L0135  cbz      x0, L0316
L0136  ldr      w8, [x25, #0x18]
L0137  cmp      w8, #1
L0138  b.ls     L0315
L0139  str      x26, [x25, #0x28]
L0140  ldr      x0, [x27]
L0141  adrp     x27, ext_00184
L0142  adrp     x29, ext_00184
L0143  adrp     x26, ext_00184
L0144  ldr      w8, [x0, #0xe0]
L0145  ldr      x27, [x27, #0x460]
L0146  ldr      x29, [x29, #0x458]
L0147  ldr      x26, [x26, #0x438]
L0148  cbnz     w8, L0150
L0149  bl       ext_00016
L0150  ldr      x0, [x27]
L0151  mov      x1, x25
L0152  mov      x2, xzr
L0153  bl       ext_00262
L0154  bl       BattleSockectFactory::CreateBattleSocket
L0155  str      x0, [x21, #0x38]
L0156  mov      x25, x0
L0157  ldr      x0, [x29]
L0158  bl       ext_00004
L0159  ldr      x2, [x26]
L0160  mov      x1, x21
L0161  mov      x26, x0
L0162  bl       OnHandleRead::.ctor
L0163  cbz      x25, L0314
L0164  adrp     x29, ext_00184
L0165  ldr      x8, [x25]
L0166  ldr      x29, [x29, #0x430]
L0167  ldrh     w9, [x8, #0x12e]
L0168  ldr      x1, [x29]
L0169  cbz      x9, L0178
L0170  ldr      x10, [x8, #0xb0]
L0171  add      x10, x10, #8
L0172  ldur     x11, [x10, #-8]
L0173  cmp      x11, x1
L0174  b.eq     L0182
L0175  subs     x9, x9, #1
L0176  add      x10, x10, #0x10
L0177  b.ne     L0172
L0178  mov      w2, #1
L0179  mov      x0, x25
L0180  bl       ext_00042
L0181  b        L0186
L0182  ldr      w9, [x10]
L0183  add      w9, w9, #1
L0184  add      x8, x8, w9, sxtw #4
L0185  add      x0, x8, #0x138
L0186  ldp      x8, x2, [x0]
L0187  mov      x0, x25
L0188  mov      x1, x26
L0189  blr      x8
L0190  mov      w1, #1
L0191  mov      x0, x21
L0192  bl       BattleClient::set_Status
L0193  ldr      x8, [x21, #0x48]
L0194  str      x20, [x21, #0xe8]
L0195  str      w19, [x21, #0xf0]
L0196  str      x24, [x21, #0x50]
L0197  cbz      x8, L0314
L0198  stp      w23, w22, [x8, #0x10]
L0199  adrp     x8, ext_00169
L0200  ldr      d0, [x8, #0xcd8]
L0201  ldr      x0, [x21, #0xb0]
L0202  str      wzr, [x21, #0x6c]
L0203  str      wzr, [x21, #0xa8]
L0204  str      d0, [x21, #0xb8]
L0205  cbz      x0, L0314
L0206  adrp     x8, ext_00184
L0207  ldr      x8, [x8, #0x450]
L0208  adrp     x22, ext_00001
L0209  ldr      x1, [x8]
L0210  ldr      x22, [x22, #0x9b8]
L0211  bl       ext_00530
L0212  ldr      x0, [x22]
L0213  bl       ext_00030
L0214  cbz      x0, L0314
L0215  adrp     x22, ext_00001
L0216  adrp     x24, ext_00184
L0217  adrp     x23, ext_00184
L0218  ldr      x22, [x22, #0x698]
L0219  ldr      x24, [x24, #0x448]
L0220  ldr      x23, [x23, #0x440]
L0221  mov      w1, #0x1fc
L0222  mov      x2, xzr
L0223  bl       ParamConfigMgr::GetFloatParam
L0224  ldr      x8, [x22]
L0225  str      x0, [sp, #0x18]
L0226  ldr      w9, [x8, #0xe0]
L0227  cbnz     w9, L0230
L0228  mov      x0, x8
L0229  bl       ext_00016
L0230  add      x0, sp, #0x18
L0231  mov      x1, xzr
L0232  bl       FP::AsFloat
L0233  str      s0, [x21, #0xac]
L0234  ldr      x0, [x24]
L0235  ldr      x22, [x21, #0x38]
L0236  bl       ext_00004
L0237  ldr      x2, [x23]
L0238  mov      x1, x21
L0239  mov      x23, x0
L0240  bl       BattleSocketOnConnect::.ctor
L0241  cbz      x22, L0314
L0242  ldr      x8, [x22]
L0243  adrp     x21, ext_00023
L0244  ldr      x1, [x29]
L0245  ldrh     w9, [x8, #0x12e]
L0246  ldr      x21, [x21, #0x498]
L0247  cbz      x9, L0256
L0248  ldr      x10, [x8, #0xb0]
L0249  add      x10, x10, #8
L0250  ldur     x11, [x10, #-8]
L0251  cmp      x11, x1
L0252  b.eq     L0260
L0253  subs     x9, x9, #1
L0254  add      x10, x10, #0x10
L0255  b.ne     L0250
L0256  mov      x0, x22
L0257  mov      w2, wzr
L0258  bl       ext_00042
L0259  b        L0263
L0260  ldrsw    x9, [x10]
L0261  add      x8, x8, x9, lsl #4
L0262  add      x0, x8, #0x138
L0263  ldp      x8, x5, [x0]
L0264  mov      x0, x22
L0265  mov      x1, x20
L0266  mov      w2, wzr
L0267  mov      w3, w19
L0268  mov      x4, x23
L0269  blr      x8
L0270  tbz      w0, #0, L0273
L0271  mov      w0, #1
L0272  b        L0305
L0273  ldr      x19, [x28]
L0274  ldr      x8, [x19, #0x38]
L0275  cbnz     x8, L0279
L0276  mov      x0, x19
L0277  bl       ext_00068
L0278  ldr      x8, [x19, #0x38]
L0279  ldr      x0, [x8, #0x10]
L0280  ldrb     w8, [x0, #0x135]
L0281  tbnz     w8, #0, L0283
L0282  bl       ext_00069
L0283  ldr      w8, [x0, #0xe0]
L0284  cbnz     w8, L0286
L0285  bl       ext_00016
L0286  ldr      x8, [x19, #0x38]
L0287  ldr      x0, [x8, #0x10]
L0288  ldrb     w8, [x0, #0x135]
L0289  tbnz     w8, #0, L0291
L0290  bl       ext_00069
L0291  ldr      x8, [x21]
L0292  ldr      x9, [x0, #0xb8]
L0293  adrp     x20, ext_00184
L0294  ldr      w10, [x8, #0xe0]
L0295  ldr      x19, [x9]
L0296  ldr      x20, [x20, #0x470]
L0297  cbnz     w10, L0300
L0298  mov      x0, x8
L0299  bl       ext_00016
L0300  ldr      x0, [x20]
L0301  mov      x1, x19
L0302  mov      x2, xzr
L0303  bl       ext_00262
L0304  mov      w0, wzr
L0305  ldp      x29, x30, [sp, #0x70]
L0306  ldp      x20, x19, [sp, #0x60]
L0307  ldp      x22, x21, [sp, #0x50]
L0308  ldp      x24, x23, [sp, #0x40]
L0309  ldp      x26, x25, [sp, #0x30]
L0310  ldp      x28, x27, [sp, #0x20]
L0311  ldr      d8, [sp, #0x10]
L0312  add      sp, sp, #0x80
L0313  ret
L0314  bl       ext_00011
L0315  bl       ext_00012
L0316  bl       ext_00020
L0317  mov      x1, xzr
L0318  bl       ext_00021

; 102405  BattleClient::ReConnect(callback)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb71]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00018
L0009  ldr      x0, [x0, #0xb50]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x430]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x488]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xb71]
L0022  ldr      x21, [x20, #0x38]
L0023  cbz      x21, L0080
L0024  adrp     x23, ext_00184
L0025  ldr      x8, [x21]
L0026  ldr      x23, [x23, #0x430]
L0027  ldrh     w9, [x8, #0x12e]
L0028  ldr      x1, [x23]
L0029  cbz      x9, L0038
L0030  ldr      x10, [x8, #0xb0]
L0031  add      x10, x10, #8
L0032  ldur     x11, [x10, #-8]
L0033  cmp      x11, x1
L0034  b.eq     L0042
L0035  subs     x9, x9, #1
L0036  add      x10, x10, #0x10
L0037  b.ne     L0032
L0038  mov      w2, #2
L0039  mov      x0, x21
L0040  bl       ext_00042
L0041  b        L0046
L0042  ldr      w9, [x10]
L0043  add      w9, w9, #2
L0044  add      x8, x8, w9, sxtw #4
L0045  add      x0, x8, #0x138
L0046  ldp      x8, x1, [x0]
L0047  mov      x0, x21
L0048  blr      x8
L0049  ldr      x21, [x20, #0x38]
L0050  cbz      x21, L0122
L0051  ldr      x8, [x21]
L0052  ldr      x22, [x20, #0xe8]
L0053  ldr      w20, [x20, #0xf0]
L0054  ldr      x1, [x23]
L0055  ldrh     w9, [x8, #0x12e]
L0056  cbz      x9, L0065
L0057  ldr      x10, [x8, #0xb0]
L0058  add      x10, x10, #8
L0059  ldur     x11, [x10, #-8]
L0060  cmp      x11, x1
L0061  b.eq     L0069
L0062  subs     x9, x9, #1
L0063  add      x10, x10, #0x10
L0064  b.ne     L0059
L0065  mov      x0, x21
L0066  mov      w2, wzr
L0067  bl       ext_00042
L0068  b        L0072
L0069  ldrsw    x9, [x10]
L0070  add      x8, x8, x9, lsl #4
L0071  add      x0, x8, #0x138
L0072  ldp      x8, x5, [x0]
L0073  mov      x0, x21
L0074  mov      x1, x22
L0075  mov      w2, wzr
L0076  mov      w3, w20
L0077  mov      x4, x19
L0078  blr      x8
L0079  tbz      w0, #0, L0084
L0080  ldp      x19, x30, [sp, #0x20]
L0081  ldp      x21, x20, [sp, #0x10]
L0082  ldp      x23, x22, [sp], #0x30
L0083  ret
L0084  adrp     x8, ext_00018
L0085  ldr      x8, [x8, #0xb50]
L0086  ldr      x19, [x8]
L0087  ldr      x8, [x19, #0x38]
L0088  cbnz     x8, L0092
L0089  mov      x0, x19
L0090  bl       ext_00068
L0091  ldr      x8, [x19, #0x38]
L0092  ldr      x0, [x8, #0x10]
L0093  ldrb     w8, [x0, #0x135]
L0094  tbnz     w8, #0, L0096
L0095  bl       ext_00069
L0096  ldr      w8, [x0, #0xe0]
L0097  cbnz     w8, L0099
L0098  bl       ext_00016
L0099  ldr      x8, [x19, #0x38]
L0100  adrp     x19, ext_00023
L0101  ldr      x0, [x8, #0x10]
L0102  ldrb     w8, [x0, #0x135]
L0103  ldr      x19, [x19, #0x498]
L0104  tbnz     w8, #0, L0106
L0105  bl       ext_00069
L0106  ldr      x8, [x19]
L0107  ldr      x9, [x0, #0xb8]
L0108  adrp     x20, ext_00184
L0109  ldr      w10, [x8, #0xe0]
L0110  ldr      x19, [x9]
L0111  ldr      x20, [x20, #0x488]
L0112  cbnz     w10, L0115
L0113  mov      x0, x8
L0114  bl       ext_00016
L0115  ldr      x0, [x20]
L0116  mov      x1, x19
L0117  ldp      x19, x30, [sp, #0x20]
L0118  ldp      x21, x20, [sp, #0x10]
L0119  mov      x2, xzr
L0120  ldp      x23, x22, [sp], #0x30
L0121  b        ext_00262
L0122  bl       ext_00011

; 102406  BattleClient::OnConnected()
L0000  b        BattleClient::SendConnectReq

; 102407  BattleClient::SendConnectReq()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      w1, #1
L0003  mov      x19, x0
L0004  bl       BattleClient::BuildCsPkg
L0005  cbz      x0, L0021
L0006  ldr      x8, [x0, #0x18]
L0007  mov      x20, x0
L0008  cbz      x8, L0021
L0009  ldr      x8, [x8, #0x10]
L0010  cbz      x8, L0021
L0011  ldr      x9, [x19, #0x50]
L0012  ldr      x1, [x8, #0x10]
L0013  mov      x0, x19
L0014  str      x9, [x8, #0x18]
L0015  bl       BattleClient::FillRoomInfo
L0016  mov      x0, x19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      x1, x20
L0019  ldr      x20, [sp], #0x20
L0020  b        BattleClient::SendCmdData
L0021  bl       ext_00011

; 102408  BattleClient::Close(closeReason)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb72]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x420]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x430]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0xb72]
L0018  ldr      x8, [x19, #0x38]
L0019  cbz      x8, L0082
L0020  mov      x0, x19
L0021  bl       BattleClient::get_IsConnected
L0022  cmp      w20, #1
L0023  b.ne     L0028
L0024  tbz      w0, #0, L0028
L0025  mov      w1, #1
L0026  mov      x0, x19
L0027  bl       BattleClient::SendCloseSyncToPeer
L0028  ldr      x20, [x19, #0x38]
L0029  cbz      x20, L0116
L0030  adrp     x21, ext_00184
L0031  ldr      x8, [x20]
L0032  ldr      x21, [x21, #0x430]
L0033  ldrh     w9, [x8, #0x12e]
L0034  ldr      x1, [x21]
L0035  cbz      x9, L0044
L0036  ldr      x10, [x8, #0xb0]
L0037  add      x10, x10, #8
L0038  ldur     x11, [x10, #-8]
L0039  cmp      x11, x1
L0040  b.eq     L0048
L0041  subs     x9, x9, #1
L0042  add      x10, x10, #0x10
L0043  b.ne     L0038
L0044  mov      w2, #2
L0045  mov      x0, x20
L0046  bl       ext_00042
L0047  b        L0052
L0048  ldr      w9, [x10]
L0049  add      w9, w9, #2
L0050  add      x8, x8, w9, sxtw #4
L0051  add      x0, x8, #0x138
L0052  ldp      x8, x1, [x0]
L0053  mov      x0, x20
L0054  blr      x8
L0055  ldr      x20, [x19, #0x38]
L0056  cbz      x20, L0116
L0057  ldr      x8, [x20]
L0058  ldr      x1, [x21]
L0059  ldrh     w9, [x8, #0x12e]
L0060  cbz      x9, L0069
L0061  ldr      x10, [x8, #0xb0]
L0062  add      x10, x10, #8
L0063  ldur     x11, [x10, #-8]
L0064  cmp      x11, x1
L0065  b.eq     L0073
L0066  subs     x9, x9, #1
L0067  add      x10, x10, #0x10
L0068  b.ne     L0063
L0069  mov      w2, #1
L0070  mov      x0, x20
L0071  bl       ext_00042
L0072  b        L0077
L0073  ldr      w9, [x10]
L0074  add      w9, w9, #1
L0075  add      x8, x8, w9, sxtw #4
L0076  add      x0, x8, #0x138
L0077  ldp      x8, x2, [x0]
L0078  mov      x0, x20
L0079  mov      x1, xzr
L0080  blr      x8
L0081  str      xzr, [x19, #0x38]
L0082  ldr      x8, [x19, #0x48]
L0083  cbz      x8, L0116
L0084  mov      x0, x19
L0085  mov      w1, wzr
L0086  str      wzr, [x8, #0x10]
L0087  strb     wzr, [x19, #0x58]
L0088  bl       BattleClient::set_Status
L0089  ldr      x0, [x19, #0xc0]
L0090  cbz      x0, L0116
L0091  adrp     x8, ext_00184
L0092  ldr      x8, [x8, #0x420]
L0093  adrp     x20, ext_00001
L0094  ldr      x1, [x8]
L0095  ldr      x20, [x20, #0x698]
L0096  bl       ext_00531
L0097  str      xzr, [x19, #0xd0]
L0098  str      wzr, [x19, #0x108]
L0099  str      wzr, [x19, #0x74]
L0100  str      wzr, [x19, #0xdc]
L0101  strh     wzr, [x19, #0x70]
L0102  strb     wzr, [x19, #0x78]
L0103  ldr      x0, [x20]
L0104  ldr      w8, [x0, #0xe0]
L0105  cbnz     w8, L0107
L0106  bl       ext_00016
L0107  mov      w0, #1
L0108  mov      x1, xzr
L0109  bl       FP::op_Implicit
L0110  str      x0, [x19, #0x80]
L0111  str      wzr, [x19, #0xfc]
L0112  str      wzr, [x19, #0xe0]
L0113  ldp      x19, x30, [sp, #0x10]
L0114  ldp      x21, x20, [sp], #0x20
L0115  ret
L0116  bl       ext_00011

; 102409  BattleClient::Destroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      w1, #2
L0002  mov      x19, x0
L0003  bl       BattleClient::Close
L0004  str      xzr, [x19, #0x88]
L0005  ldp      x19, x30, [sp], #0x10
L0006  ret

; 102410  BattleClient::CheckFlush()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xb73]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0x4a8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x9d0]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xb73]
L0014  adrp     x20, ext_00000
L0015  ldrb     w8, [x20, #0x6ec]
L0016  cbnz     w8, L0022
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa00]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x6ec]
L0022  adrp     x8, ext_00001
L0023  ldr      x8, [x8, #0xa00]
L0024  ldr      x8, [x8]
L0025  ldr      x8, [x8, #0xb8]
L0026  ldr      x20, [x8]
L0027  cbz      x20, L0084
L0028  adrp     x10, ext_00001
L0029  ldr      x8, [x20]
L0030  ldr      x10, [x10, #0x9d0]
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
L0042  mov      w2, #3
L0043  mov      x0, x20
L0044  bl       ext_00042
L0045  b        L0050
L0046  ldr      w9, [x10]
L0047  add      w9, w9, #3
L0048  add      x8, x8, w9, sxtw #4
L0049  add      x0, x8, #0x138
L0050  ldp      x8, x1, [x0]
L0051  mov      x0, x20
L0052  blr      x8
L0053  ldr      s1, [x19, #0x108]
L0054  ldr      s2, [x19, #0xd8]
L0055  fadd     s1, s1, s2
L0056  fcmp     s1, s0
L0057  b.gt     L0080
L0058  ldr      x1, [x19, #0x100]
L0059  cbz      x1, L0084
L0060  ldrb     w9, [x1, #0x11]
L0061  ldr      x8, [x19, #0xc0]
L0062  cbz      w9, L0065
L0063  cbnz     x8, L0069
L0064  b        L0084
L0065  cbz      x8, L0084
L0066  ldr      w9, [x8, #0x20]
L0067  cmp      w9, #0
L0068  b.le     L0080
L0069  ldr      x9, [x19, #0x10]
L0070  cbz      x9, L0084
L0071  ldr      w8, [x8, #0x20]
L0072  ldr      w10, [x9, #0x20]
L0073  cmp      w10, w8
L0074  b.ge     L0076
L0075  str      w8, [x9, #0x20]
L0076  mov      x0, x19
L0077  bl       BattleClient::DoFlushFrameCmdToSvr
L0078  mov      w0, #1
L0079  b        L0081
L0080  mov      w0, wzr
L0081  ldp      x19, x30, [sp, #0x10]
L0082  ldr      x20, [sp], #0x20
L0083  ret
L0084  bl       ext_00011

; 102411  BattleClient::SendReadyBattleData(frameId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb74]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x408]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xb74]
L0012  mov      x0, x20
L0013  bl       BattleClient::get_CanReReadyStatus
L0014  tbz      w0, #0, L0044
L0015  adrp     x21, ext_00202
L0016  ldr      x21, [x21, #0x408]
L0017  mov      w1, #3
L0018  mov      x0, x20
L0019  bl       BattleClient::set_Status
L0020  bl       BattleClient::GetNowRealTime
L0021  str      s0, [x20, #0x74]
L0022  ldr      x0, [x21]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  mov      w0, #6
L0027  mov      x1, xzr
L0028  bl       FProtoUtil::CreateRelayPkg
L0029  cbz      x0, L0048
L0030  ldr      x8, [x0, #0x18]
L0031  mov      x1, x0
L0032  cbz      x8, L0048
L0033  ldr      x8, [x8, #0x30]
L0034  cbz      x8, L0048
L0035  ldr      x9, [x20, #0x48]
L0036  mov      x0, x20
L0037  str      x9, [x8, #0x10]
L0038  ldrb     w9, [x20, #0x58]
L0039  str      w19, [x8, #0x1c]
L0040  strb     w9, [x8, #0x18]
L0041  ldp      x19, x30, [sp, #0x10]
L0042  ldp      x21, x20, [sp], #0x20
L0043  b        BattleClient::SendCmdData
L0044  ldp      x19, x30, [sp, #0x10]
L0045  mov      w0, wzr
L0046  ldp      x21, x20, [sp], #0x20
L0047  ret
L0048  bl       ext_00011

; 102412  BattleClient::SendFrameCmdData(cmdData)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  str      xzr, [sp, #8]
L0003  ldr      x8, [x0, #0x38]
L0004  mov      x19, x0
L0005  cbz      x8, L0027
L0006  ldr      x8, [x19, #0x48]
L0007  cbz      x8, L0045
L0008  ldr      w8, [x8, #0x10]
L0009  cbz      w8, L0027
L0010  ldr      w8, [x19, #0x5c]
L0011  cmp      w8, #5
L0012  b.ne     L0024
L0013  mov      x20, x1
L0014  cbz      x1, L0045
L0015  ldr      x1, [x19, #0x100]
L0016  ldrb     w2, [x20, #0x10]
L0017  bl       BattleClient::FindExistCmd
L0018  str      x0, [sp, #8]
L0019  cbz      x0, L0038
L0020  add      x1, sp, #8
L0021  mov      x0, x20
L0022  bl       BattleFrameCmd::CopyTo
L0023  b        L0041
L0024  ldr      w8, [x19, #0x5c]
L0025  cmp      w8, #4
L0026  b.eq     L0036
L0027  bl       BattleClient::GetNowRealTime
L0028  ldr      s1, [x19, #0x10c]
L0029  fmov     s2, #5.00000000
L0030  fadd     s1, s1, s2
L0031  fcmp     s1, s0
L0032  b.pl     L0036
L0033  mov      w0, wzr
L0034  str      s0, [x19, #0x10c]
L0035  b        L0042
L0036  mov      w0, wzr
L0037  b        L0042
L0038  ldr      x1, [x19, #0x100]
L0039  mov      x2, x20
L0040  bl       BattleClient::AddOneFrameCmd
L0041  mov      w0, #1
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldr      x20, [sp], #0x20
L0044  ret
L0045  bl       ext_00011

; 102413  BattleClient::FindExistCmd(oneFrameData, cmdType)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0022
L0002  ldrb     w8, [x1, #0x11]
L0003  cbz      w8, L0019
L0004  ldr      x9, [x1, #0x18]
L0005  mov      w10, wzr
L0006  cbz      x9, L0022
L0007  ldr      w11, [x9, #0x18]
L0008  cmp      w10, w11
L0009  b.hs     L0023
L0010  add      x11, x9, w10, sxtw #3
L0011  ldr      x0, [x11, #0x20]
L0012  cbz      x0, L0022
L0013  ldrb     w11, [x0, #0x10]
L0014  cmp      w11, w2, uxtb
L0015  b.eq     L0020
L0016  add      w10, w10, #1
L0017  cmp      w8, w10
L0018  b.ne     L0006
L0019  mov      x0, xzr
L0020  ldr      x30, [sp], #0x10
L0021  ret
L0022  bl       ext_00011
L0023  bl       ext_00012

; 102414  BattleClient::AddOneFrameCmd(oneFrameData, cmd)
L0000  sub      sp, sp, #0x20
L0001  stp      x19, x30, [sp, #0x10]
L0002  str      xzr, [sp, #8]
L0003  cbz      x1, L0046
L0004  ldrb     w8, [x1, #0x11]
L0005  ldr      x9, [x1, #0x18]
L0006  mov      x0, x2
L0007  mov      x19, x1
L0008  cbz      w8, L0026
L0009  mov      w10, wzr
L0010  cbz      x9, L0046
L0011  ldr      w11, [x9, #0x18]
L0012  cmp      w10, w11
L0013  b.hs     L0047
L0014  add      x11, x9, w10, sxtw #3
L0015  ldr      x11, [x11, #0x20]
L0016  cbz      x11, L0046
L0017  cbz      x0, L0046
L0018  ldrb     w12, [x11, #0x10]
L0019  ldrb     w13, [x0, #0x10]
L0020  cmp      w12, w13
L0021  b.eq     L0040
L0022  add      w10, w10, #1
L0023  cmp      w8, w10
L0024  b.ne     L0010
L0025  b        L0027
L0026  mov      x11, xzr
L0027  str      x11, [sp, #8]
L0028  cbz      x9, L0046
L0029  cbz      x0, L0046
L0030  ldr      w10, [x9, #0x18]
L0031  cmp      w8, w10
L0032  b.hs     L0047
L0033  add      x8, x9, w8, uxtw #3
L0034  add      x1, x8, #0x20
L0035  bl       BattleFrameCmd::CopyTo
L0036  ldrb     w8, [x19, #0x11]
L0037  add      w8, w8, #1
L0038  strb     w8, [x19, #0x11]
L0039  b        L0043
L0040  add      x1, sp, #8
L0041  str      x11, [sp, #8]
L0042  bl       BattleFrameCmd::CopyTo
L0043  ldp      x19, x30, [sp, #0x10]
L0044  add      sp, sp, #0x20
L0045  ret
L0046  bl       ext_00011
L0047  bl       ext_00012

; 102415  BattleClient::DoFlushFrameCmdToSvr(oneFrameData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb75]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x420]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9d0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xb75]
L0016  adrp     x21, ext_00000
L0017  ldrb     w8, [x21, #0x6ec]
L0018  cbnz     w8, L0024
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xa00]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0x6ec]
L0024  adrp     x8, ext_00001
L0025  ldr      x8, [x8, #0xa00]
L0026  ldr      x8, [x8]
L0027  ldr      x8, [x8, #0xb8]
L0028  ldr      x21, [x8]
L0029  cbz      x21, L0102
L0030  adrp     x10, ext_00001
L0031  ldr      x8, [x21]
L0032  ldr      x10, [x10, #0x9d0]
L0033  ldrh     w9, [x8, #0x12e]
L0034  ldr      x1, [x10]
L0035  cbz      x9, L0044
L0036  ldr      x10, [x8, #0xb0]
L0037  add      x10, x10, #8
L0038  ldur     x11, [x10, #-8]
L0039  cmp      x11, x1
L0040  b.eq     L0048
L0041  subs     x9, x9, #1
L0042  add      x10, x10, #0x10
L0043  b.ne     L0038
L0044  mov      w2, #3
L0045  mov      x0, x21
L0046  bl       ext_00042
L0047  b        L0052
L0048  ldr      w9, [x10]
L0049  add      w9, w9, #3
L0050  add      x8, x8, w9, sxtw #4
L0051  add      x0, x8, #0x138
L0052  ldp      x8, x1, [x0]
L0053  mov      x0, x21
L0054  blr      x8
L0055  mov      w1, #3
L0056  mov      x0, x20
L0057  str      s0, [x20, #0x108]
L0058  bl       BattleClient::BuildCsPkg
L0059  cbz      x0, L0102
L0060  ldr      x8, [x0, #0x18]
L0061  mov      x21, x0
L0062  cbz      x8, L0102
L0063  ldr      x22, [x8, #0x20]
L0064  cbz      x22, L0102
L0065  ldr      x1, [x22, #0x10]
L0066  mov      x0, x20
L0067  bl       BattleClient::FillRoomInfo
L0068  ldrb     w8, [x20, #0x58]
L0069  strb     w8, [x22, #0x18]
L0070  ldr      x8, [x20, #0xd0]
L0071  cbz      x8, L0102
L0072  ldr      w9, [x8, #0x1c]
L0073  cbz      w9, L0079
L0074  ldr      w8, [x8, #0x14]
L0075  sub      w9, w9, #1
L0076  udiv     w8, w9, w8
L0077  add      w8, w8, #1
L0078  b        L0080
L0079  mov      w8, wzr
L0080  str      w8, [x22, #0x28]
L0081  cbz      x19, L0102
L0082  add      x1, x22, #0x20
L0083  mov      x0, x19
L0084  bl       CSRelayOnePlayerFrameCmd::CopyTo
L0085  mov      x0, x20
L0086  mov      x1, x21
L0087  bl       BattleClient::SendCmdData
L0088  strb     wzr, [x19, #0x11]
L0089  ldr      x8, [x20, #0xc0]
L0090  cbz      x8, L0102
L0091  adrp     x9, ext_00184
L0092  ldr      x9, [x9, #0x420]
L0093  mov      w19, w0
L0094  mov      x0, x8
L0095  ldr      x1, [x9]
L0096  bl       ext_00531
L0097  and      w0, w19, #1
L0098  ldp      x19, x30, [sp, #0x20]
L0099  ldp      x21, x20, [sp, #0x10]
L0100  ldr      x22, [sp], #0x30
L0101  ret
L0102  bl       ext_00011

; 102416  BattleClient::SendCloseSyncToPeer(closeReason)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      w20, w1
L0003  mov      w1, #0xa
L0004  mov      x19, x0
L0005  bl       BattleClient::BuildCsPkg
L0006  cbz      x0, L0025
L0007  ldr      x8, [x0, #0x18]
L0008  mov      x1, x0
L0009  cbz      x8, L0025
L0010  ldr      x8, [x8, #0x50]
L0011  cbz      x8, L0025
L0012  ldrb     w9, [x19, #0x58]
L0013  strb     w9, [x8, #0x18]
L0014  ldr      x9, [x19, #0x48]
L0015  cbz      x9, L0025
L0016  ldr      x10, [x8, #0x10]
L0017  cbz      x10, L0025
L0018  ldr      x9, [x9, #0x10]
L0019  mov      x0, x19
L0020  str      x9, [x10, #0x10]
L0021  str      w20, [x8, #0x1c]
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldr      x20, [sp], #0x20
L0024  b        BattleClient::SendCmdData
L0025  bl       ext_00011

; 102417  BattleClient::Update()
L0000  sub      sp, sp, #0x50
L0001  str      d8, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xb76]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0038
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x498]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x4b8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x448]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0x430]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00018
L0022  ldr      x0, [x0, #0xbf0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00018
L0025  ldr      x0, [x0, #0xb58]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00023
L0028  ldr      x0, [x0, #0x110]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00184
L0031  ldr      x0, [x0, #0x4c0]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00184
L0034  ldr      x0, [x0, #0x4c8]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x20, #0xb76]
L0038  ldr      x20, [x19, #0x38]
L0039  cbz      x20, L0065
L0040  adrp     x10, ext_00184
L0041  ldr      x8, [x20]
L0042  ldr      x10, [x10, #0x430]
L0043  ldrh     w9, [x8, #0x12e]
L0044  ldr      x1, [x10]
L0045  cbz      x9, L0054
L0046  ldr      x10, [x8, #0xb0]
L0047  add      x10, x10, #8
L0048  ldur     x11, [x10, #-8]
L0049  cmp      x11, x1
L0050  b.eq     L0058
L0051  subs     x9, x9, #1
L0052  add      x10, x10, #0x10
L0053  b.ne     L0048
L0054  mov      w2, #3
L0055  mov      x0, x20
L0056  bl       ext_00042
L0057  b        L0062
L0058  ldr      w9, [x10]
L0059  add      w9, w9, #3
L0060  add      x8, x8, w9, sxtw #4
L0061  add      x0, x8, #0x138
L0062  ldp      x8, x1, [x0]
L0063  mov      x0, x20
L0064  blr      x8
L0065  bl       BattleClient::GetNowRealTime
L0066  ldr      w8, [x19, #0x5c]
L0067  mov      v8.16b, v0.16b
L0068  sub      w9, w8, #4
L0069  cmp      w9, #2
L0070  b.lo     L0190
L0071  cmp      w8, #3
L0072  b.eq     L0207
L0073  cmp      w8, #1
L0074  b.ne     L0250
L0075  ldr      s0, [x19, #0x60]
L0076  ldr      s1, [x19, #0x68]
L0077  fadd     s0, s0, s1
L0078  fcmp     s0, s8
L0079  b.pl     L0250
L0080  adrp     x22, ext_00018
L0081  ldr      x22, [x22, #0xb58]
L0082  adrp     x23, ext_00023
L0083  mov      w1, #2
L0084  ldr      x0, [x22]
L0085  ldr      x23, [x23, #0x110]
L0086  bl       ext_00007
L0087  ldr      s0, [x19, #0x60]
L0088  mov      x20, x0
L0089  ldr      x0, [x23]
L0090  add      x1, sp, #0x1c
L0091  fsub     s0, s8, s0
L0092  str      s0, [sp, #0x1c]
L0093  bl       ext_00040
L0094  cbz      x20, L0264
L0095  mov      x21, x0
L0096  cbz      x0, L0102
L0097  ldr      x8, [x20]
L0098  mov      x0, x21
L0099  ldr      x1, [x8, #0x40]
L0100  bl       ext_00019
L0101  cbz      x0, L0266
L0102  ldr      w8, [x20, #0x18]
L0103  cbz      w8, L0265
L0104  str      x21, [x20, #0x20]
L0105  ldr      w8, [x19, #0x68]
L0106  ldr      x0, [x23]
L0107  add      x1, sp, #0x18
L0108  str      w8, [sp, #0x18]
L0109  bl       ext_00040
L0110  mov      x21, x0
L0111  cbz      x0, L0117
L0112  ldr      x8, [x20]
L0113  mov      x0, x21
L0114  ldr      x1, [x8, #0x40]
L0115  bl       ext_00019
L0116  cbz      x0, L0266
L0117  ldr      w8, [x20, #0x18]
L0118  cmp      w8, #1
L0119  b.ls     L0265
L0120  adrp     x23, ext_00023
L0121  ldr      x23, [x23, #0x498]
L0122  str      x21, [x20, #0x28]
L0123  adrp     x21, ext_00184
L0124  ldr      x0, [x23]
L0125  ldr      w8, [x0, #0xe0]
L0126  ldr      x21, [x21, #0x4c8]
L0127  cbnz     w8, L0129
L0128  bl       ext_00016
L0129  ldr      x0, [x21]
L0130  mov      x1, x20
L0131  mov      x2, xzr
L0132  bl       ext_00262
L0133  ldr      x8, [x19, #0x20]
L0134  cbz      x8, L0264
L0135  ldr      w9, [x19, #0x6c]
L0136  ldr      w8, [x8, #0x24]
L0137  cmp      w9, w8
L0138  b.ge     L0239
L0139  ldr      x0, [x22]
L0140  adrp     x21, ext_00018
L0141  ldr      x21, [x21, #0xbf0]
L0142  mov      w1, #1
L0143  bl       ext_00007
L0144  mov      x20, x0
L0145  ldr      w8, [x19, #0x6c]
L0146  ldr      x0, [x21]
L0147  add      x1, sp, #0xc
L0148  str      w8, [sp, #0xc]
L0149  bl       ext_00040
L0150  cbz      x20, L0264
L0151  mov      x21, x0
L0152  cbz      x0, L0158
L0153  ldr      x8, [x20]
L0154  mov      x0, x21
L0155  ldr      x1, [x8, #0x40]
L0156  bl       ext_00019
L0157  cbz      x0, L0266
L0158  ldr      w8, [x20, #0x18]
L0159  cbz      w8, L0265
L0160  str      x21, [x20, #0x20]
L0161  ldr      x0, [x23]
L0162  adrp     x23, ext_00184
L0163  adrp     x22, ext_00184
L0164  adrp     x21, ext_00184
L0165  ldr      w8, [x0, #0xe0]
L0166  ldr      x23, [x23, #0x4c0]
L0167  ldr      x22, [x22, #0x448]
L0168  ldr      x21, [x21, #0x4b8]
L0169  cbnz     w8, L0171
L0170  bl       ext_00016
L0171  ldr      x0, [x23]
L0172  mov      x1, x20
L0173  mov      x2, xzr
L0174  bl       ext_00262
L0175  bl       BattleClient::GetNowRealTime
L0176  str      s0, [x19, #0x60]
L0177  ldr      x0, [x22]
L0178  bl       ext_00004
L0179  ldr      x2, [x21]
L0180  mov      x1, x19
L0181  mov      x20, x0
L0182  bl       BattleSocketOnConnect::.ctor
L0183  mov      x0, x19
L0184  mov      x1, x20
L0185  bl       BattleClient::ReConnect
L0186  ldr      w8, [x19, #0x6c]
L0187  add      w8, w8, #1
L0188  str      w8, [x19, #0x6c]
L0189  b        L0250
L0190  mov      x0, x19
L0191  str      wzr, [x19, #0xfc]
L0192  bl       BattleClient::CheckFlush
L0193  ldr      x8, [x19, #0x20]
L0194  cbz      x8, L0264
L0195  ldr      s0, [x19, #0x64]
L0196  ldr      s1, [x8, #0x1c]
L0197  fadd     s0, s0, s1
L0198  fcmp     s0, s8
L0199  b.pl     L0250
L0200  mov      x0, x19
L0201  ldp      x19, x30, [sp, #0x40]
L0202  ldp      x21, x20, [sp, #0x30]
L0203  ldp      x23, x22, [sp, #0x20]
L0204  ldr      d8, [sp, #0x10]
L0205  add      sp, sp, #0x50
L0206  b        BattleClient::PrepareToReReady
L0207  ldrb     w9, [x19, #0x70]
L0208  ldr      x8, [x19, #0x20]
L0209  cbz      w9, L0224
L0210  cbz      x8, L0264
L0211  ldr      s0, [x19, #0x60]
L0212  ldr      s1, [x8, #0x20]
L0213  fadd     s0, s0, s1
L0214  fcmp     s0, s8
L0215  b.pl     L0225
L0216  mov      x0, x19
L0217  ldp      x19, x30, [sp, #0x40]
L0218  ldp      x21, x20, [sp, #0x30]
L0219  ldp      x23, x22, [sp, #0x20]
L0220  ldr      d8, [sp, #0x10]
L0221  mov      w1, #6
L0222  add      sp, sp, #0x50
L0223  b        BattleClient::set_Status
L0224  cbz      x8, L0264
L0225  ldr      s0, [x19, #0x74]
L0226  ldr      s1, [x8, #0x10]
L0227  fadd     s0, s0, s1
L0228  fcmp     s0, s8
L0229  b.pl     L0250
L0230  ldr      x8, [x19, #0xd0]
L0231  cbz      x8, L0264
L0232  ldr      w9, [x8, #0x1c]
L0233  cbz      w9, L0256
L0234  ldr      w8, [x8, #0x14]
L0235  sub      w9, w9, #1
L0236  udiv     w8, w9, w8
L0237  add      w1, w8, #1
L0238  b        L0257
L0239  ldr      x8, [x19, #0x88]
L0240  cbz      x8, L0247
L0241  ldr      x9, [x8, #0x18]
L0242  ldr      x0, [x8, #0x40]
L0243  ldr      x3, [x8, #0x28]
L0244  mov      w1, #2
L0245  mov      w2, wzr
L0246  blr      x9
L0247  mov      w1, #2
L0248  mov      x0, x19
L0249  bl       BattleClient::Close
L0250  ldp      x19, x30, [sp, #0x40]
L0251  ldp      x21, x20, [sp, #0x30]
L0252  ldp      x23, x22, [sp, #0x20]
L0253  ldr      d8, [sp, #0x10]
L0254  add      sp, sp, #0x50
L0255  ret
L0256  mov      w1, wzr
L0257  mov      x0, x19
L0258  ldp      x19, x30, [sp, #0x40]
L0259  ldp      x21, x20, [sp, #0x30]
L0260  ldp      x23, x22, [sp, #0x20]
L0261  ldr      d8, [sp, #0x10]
L0262  add      sp, sp, #0x50
L0263  b        BattleClient::SendReadyBattleData
L0264  bl       ext_00011
L0265  bl       ext_00012
L0266  bl       ext_00020
L0267  mov      x1, xzr
L0268  bl       ext_00021

; 102418  BattleClient::TryReReadyFromOffline()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xb77]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0x4d0]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0x448]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xb77]
L0014  ldr      w8, [x19, #0x5c]
L0015  cmp      w8, #6
L0016  b.ne     L0038
L0017  ldr      w8, [x19, #0xfc]
L0018  adrp     x20, ext_00184
L0019  adrp     x21, ext_00184
L0020  ldr      x20, [x20, #0x448]
L0021  ldr      x21, [x21, #0x4d0]
L0022  add      w8, w8, #1
L0023  mov      w1, #3
L0024  mov      x0, x19
L0025  str      w8, [x19, #0xfc]
L0026  bl       BattleClient::set_Status
L0027  ldr      x0, [x20]
L0028  bl       ext_00004
L0029  ldr      x2, [x21]
L0030  mov      x1, x19
L0031  mov      x20, x0
L0032  bl       BattleSocketOnConnect::.ctor
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      x1, x20
L0036  ldp      x21, x20, [sp], #0x20
L0037  b        BattleClient::ReConnect
L0038  ldp      x19, x30, [sp, #0x10]
L0039  ldp      x21, x20, [sp], #0x20
L0040  ret

; 102419  BattleClient::LateUpdate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xb78]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0x430]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xb78]
L0011  ldr      x19, [x19, #0x38]
L0012  cbz      x19, L0031
L0013  adrp     x10, ext_00184
L0014  ldr      x8, [x19]
L0015  ldr      x10, [x10, #0x430]
L0016  ldrh     w9, [x8, #0x12e]
L0017  ldr      x1, [x10]
L0018  cbz      x9, L0027
L0019  ldr      x10, [x8, #0xb0]
L0020  add      x10, x10, #8
L0021  ldur     x11, [x10, #-8]
L0022  cmp      x11, x1
L0023  b.eq     L0034
L0024  subs     x9, x9, #1
L0025  add      x10, x10, #0x10
L0026  b.ne     L0021
L0027  mov      w2, #3
L0028  mov      x0, x19
L0029  bl       ext_00042
L0030  b        L0038
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldr      x20, [sp], #0x20
L0033  ret
L0034  ldr      w9, [x10]
L0035  add      w9, w9, #3
L0036  add      x8, x8, w9, sxtw #4
L0037  add      x0, x8, #0x138
L0038  ldp      x2, x1, [x0]
L0039  mov      x0, x19
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldr      x20, [sp], #0x20
L0042  br       x2

; 102420  BattleClient::NewPkg(cmd)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00202
L0004  ldrb     w8, [x20, #0xb79]
L0005  ldr      x21, [x21, #0x408]
L0006  mov      w19, w1
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x408]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb79]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       ext_00016
L0017  mov      w0, w19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      x1, xzr
L0020  ldp      x21, x20, [sp], #0x20
L0021  b        FProtoUtil::CreateRelayPkg

; 102421  BattleClient::BuildCsPkg(cmd)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb7a]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x490]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xb7a]
L0016  str      xzr, [sp, #8]
L0017  ldr      x0, [x20, #0x110]
L0018  cbz      x0, L0042
L0019  adrp     x8, ext_00184
L0020  ldr      x8, [x8, #0x490]
L0021  add      x2, sp, #8
L0022  mov      w1, w19
L0023  ldr      x3, [x8]
L0024  bl       ext_00013
L0025  tbnz     w0, #0, L0037
L0026  mov      w1, w19
L0027  bl       BattleClient::NewPkg
L0028  str      x0, [sp, #8]
L0029  mov      x2, x0
L0030  ldr      x0, [x20, #0x110]
L0031  cbz      x0, L0042
L0032  adrp     x8, ext_00184
L0033  ldr      x8, [x8, #0x498]
L0034  mov      w1, w19
L0035  ldr      x3, [x8]
L0036  bl       ext_00010
L0037  ldr      x0, [sp, #8]
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldp      x21, x20, [sp, #0x10]
L0040  add      sp, sp, #0x30
L0041  ret
L0042  bl       ext_00011

; 102422  BattleClient::NotifyConnectResult(eventType, errCode)
L0000  ldr      x8, [x0, #0x88]
L0001  cbz      x8, L0006
L0002  ldr      x4, [x8, #0x18]
L0003  ldr      x0, [x8, #0x40]
L0004  ldr      x3, [x8, #0x28]
L0005  br       x4
L0006  ret

; 102423  BattleClient::CompareRoomInfo(room2)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xb7b]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x498]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00018
L0013  ldr      x0, [x0, #0xb58]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x148]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0x4d8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xb7b]
L0023  ldr      x23, [x20, #0x48]
L0024  cbz      x23, L0127
L0025  cbz      x19, L0127
L0026  ldr      w8, [x23, #0x10]
L0027  ldr      w9, [x19, #0x10]
L0028  cmp      w8, w9
L0029  b.ne     L0036
L0030  ldr      w8, [x23, #0x14]
L0031  ldr      w9, [x19, #0x14]
L0032  cmp      w8, w9
L0033  b.ne     L0036
L0034  mov      w0, #1
L0035  b        L0121
L0036  adrp     x8, ext_00018
L0037  ldr      x8, [x8, #0xb58]
L0038  adrp     x22, ext_00137
L0039  mov      w1, #4
L0040  ldr      x0, [x8]
L0041  ldr      x22, [x22, #0x148]
L0042  bl       ext_00007
L0043  mov      x20, x0
L0044  ldr      w8, [x23, #0x10]
L0045  ldr      x0, [x22]
L0046  add      x1, sp, #0xc
L0047  str      w8, [sp, #0xc]
L0048  bl       ext_00040
L0049  cbz      x20, L0127
L0050  mov      x21, x0
L0051  cbz      x0, L0057
L0052  ldr      x8, [x20]
L0053  mov      x0, x21
L0054  ldr      x1, [x8, #0x40]
L0055  bl       ext_00019
L0056  cbz      x0, L0128
L0057  ldr      w8, [x20, #0x18]
L0058  cbz      w8, L0126
L0059  str      x21, [x20, #0x20]
L0060  ldr      w8, [x19, #0x10]
L0061  ldr      x0, [x22]
L0062  add      x1, sp, #8
L0063  str      w8, [sp, #8]
L0064  bl       ext_00040
L0065  mov      x21, x0
L0066  cbz      x0, L0072
L0067  ldr      x8, [x20]
L0068  mov      x0, x21
L0069  ldr      x1, [x8, #0x40]
L0070  bl       ext_00019
L0071  cbz      x0, L0128
L0072  ldr      w8, [x20, #0x18]
L0073  cmp      w8, #1
L0074  b.ls     L0126
L0075  str      x21, [x20, #0x28]
L0076  ldr      w8, [x23, #0x14]
L0077  ldr      x0, [x22]
L0078  add      x1, sp, #4
L0079  str      w8, [sp, #4]
L0080  bl       ext_00040
L0081  mov      x21, x0
L0082  cbz      x0, L0088
L0083  ldr      x8, [x20]
L0084  mov      x0, x21
L0085  ldr      x1, [x8, #0x40]
L0086  bl       ext_00019
L0087  cbz      x0, L0128
L0088  ldr      w8, [x20, #0x18]
L0089  cmp      w8, #2
L0090  b.ls     L0126
L0091  str      x21, [x20, #0x30]
L0092  ldr      w8, [x19, #0x14]
L0093  ldr      x0, [x22]
L0094  mov      x1, sp
L0095  str      w8, [sp]
L0096  bl       ext_00040
L0097  mov      x19, x0
L0098  cbz      x0, L0104
L0099  ldr      x8, [x20]
L0100  mov      x0, x19
L0101  ldr      x1, [x8, #0x40]
L0102  bl       ext_00019
L0103  cbz      x0, L0128
L0104  ldr      w8, [x20, #0x18]
L0105  cmp      w8, #3
L0106  b.ls     L0126
L0107  adrp     x8, ext_00023
L0108  ldr      x8, [x8, #0x498]
L0109  str      x19, [x20, #0x38]
L0110  adrp     x19, ext_00184
L0111  ldr      x0, [x8]
L0112  ldr      w8, [x0, #0xe0]
L0113  ldr      x19, [x19, #0x4d8]
L0114  cbnz     w8, L0116
L0115  bl       ext_00016
L0116  ldr      x0, [x19]
L0117  mov      x1, x20
L0118  mov      x2, xzr
L0119  bl       ext_00262
L0120  mov      w0, wzr
L0121  ldp      x19, x30, [sp, #0x30]
L0122  ldp      x21, x20, [sp, #0x20]
L0123  ldp      x23, x22, [sp, #0x10]
L0124  add      sp, sp, #0x40
L0125  ret
L0126  bl       ext_00012
L0127  bl       ext_00011
L0128  bl       ext_00020
L0129  mov      x1, xzr
L0130  bl       ext_00021

; 102424  BattleClient::FillRoomInfo(room)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x48]
L0002  cbz      x8, L0008
L0003  cbz      x1, L0008
L0004  ldr      x8, [x8, #0x10]
L0005  str      x8, [x1, #0x10]
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  bl       ext_00011

; 102425  BattleClient::HandleConnectAck(ackBody)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xb7c]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0035
L0009  adrp     x0, ext_00018
L0010  ldr      x0, [x0, #0xb50]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x498]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00018
L0019  ldr      x0, [x0, #0xb58]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x148]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00184
L0025  ldr      x0, [x0, #0x4e0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00184
L0028  ldr      x0, [x0, #0x4e8]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00184
L0031  ldr      x0, [x0, #0x4f0]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x21, #0xb7c]
L0035  ldr      w8, [x19, #0x5c]
L0036  cmp      w8, #1
L0037  b.ne     L0085
L0038  cbz      x20, L0241
L0039  adrp     x23, ext_00023
L0040  ldr      w8, [x20, #0x10]
L0041  ldr      x23, [x23, #0x498]
L0042  cbz      w8, L0090
L0043  adrp     x8, ext_00018
L0044  ldr      x8, [x8, #0xb58]
L0045  adrp     x22, ext_00137
L0046  mov      w1, #1
L0047  ldr      x0, [x8]
L0048  ldr      x22, [x22, #0x148]
L0049  bl       ext_00007
L0050  mov      x21, x0
L0051  ldr      w8, [x20, #0x10]
L0052  ldr      x0, [x22]
L0053  add      x1, sp, #0xc
L0054  str      w8, [sp, #0xc]
L0055  bl       ext_00040
L0056  cbz      x21, L0241
L0057  mov      x22, x0
L0058  cbz      x0, L0064
L0059  ldr      x8, [x21]
L0060  mov      x0, x22
L0061  ldr      x1, [x8, #0x40]
L0062  bl       ext_00019
L0063  cbz      x0, L0243
L0064  ldr      w8, [x21, #0x18]
L0065  cbz      w8, L0242
L0066  str      x22, [x21, #0x20]
L0067  ldr      x0, [x23]
L0068  adrp     x22, ext_00184
L0069  ldr      w8, [x0, #0xe0]
L0070  ldr      x22, [x22, #0x4f0]
L0071  cbnz     w8, L0073
L0072  bl       ext_00016
L0073  ldr      x0, [x22]
L0074  mov      x1, x21
L0075  mov      x2, xzr
L0076  bl       ext_00262
L0077  ldr      x8, [x19, #0x88]
L0078  cbz      x8, L0085
L0079  ldr      w2, [x20, #0x10]
L0080  ldr      x9, [x8, #0x18]
L0081  ldr      x0, [x8, #0x40]
L0082  ldr      x3, [x8, #0x28]
L0083  mov      w1, #1
L0084  blr      x9
L0085  ldp      x19, x30, [sp, #0x30]
L0086  ldp      x21, x20, [sp, #0x20]
L0087  ldp      x23, x22, [sp, #0x10]
L0088  add      sp, sp, #0x40
L0089  ret
L0090  ldr      x1, [x20, #0x18]
L0091  adrp     x22, ext_00018
L0092  ldr      x22, [x22, #0xb50]
L0093  mov      x0, x19
L0094  bl       BattleClient::CompareRoomInfo
L0095  tbz      w0, #0, L0140
L0096  ldrb     w8, [x20, #0x30]
L0097  adrp     x9, ext_00001
L0098  ldr      x9, [x9, #0x698]
L0099  cmp      w8, #0
L0100  cset     w8, ne
L0101  strb     w8, [x19, #0x78]
L0102  ldr      x0, [x9]
L0103  ldr      w21, [x20, #0x24]
L0104  ldr      w8, [x0, #0xe0]
L0105  cbnz     w8, L0107
L0106  bl       ext_00016
L0107  mov      w0, w21
L0108  mov      x1, xzr
L0109  bl       FP::op_Implicit
L0110  mov      x21, x0
L0111  mov      w0, #0xa
L0112  mov      x1, xzr
L0113  bl       FP::op_Implicit
L0114  mov      x1, x0
L0115  mov      x0, x21
L0116  mov      x2, xzr
L0117  bl       FP::op_Division
L0118  str      x0, [x19, #0x80]
L0119  ldr      x8, [x20, #0x28]
L0120  cbz      x8, L0241
L0121  ldrb     w1, [x8, #0x10]
L0122  cbz      w1, L0186
L0123  ldr      x9, [x8, #0x18]
L0124  mov      w10, wzr
L0125  cbz      x9, L0241
L0126  ldr      w11, [x9, #0x18]
L0127  cmp      w10, w11
L0128  b.hs     L0242
L0129  add      x11, x9, w10, sxtw #3
L0130  ldr      x11, [x11, #0x20]
L0131  cbz      x11, L0241
L0132  ldr      x12, [x11, #0x10]
L0133  ldr      x13, [x19, #0x50]
L0134  cmp      x12, x13
L0135  b.eq     L0184
L0136  add      w10, w10, #1
L0137  cmp      w10, w1
L0138  b.lo     L0125
L0139  b        L0186
L0140  ldr      x20, [x22]
L0141  ldr      x8, [x20, #0x38]
L0142  cbnz     x8, L0146
L0143  mov      x0, x20
L0144  bl       ext_00068
L0145  ldr      x8, [x20, #0x38]
L0146  ldr      x0, [x8, #0x10]
L0147  ldrb     w8, [x0, #0x135]
L0148  tbnz     w8, #0, L0150
L0149  bl       ext_00069
L0150  ldr      w8, [x0, #0xe0]
L0151  cbnz     w8, L0153
L0152  bl       ext_00016
L0153  ldr      x8, [x20, #0x38]
L0154  ldr      x0, [x8, #0x10]
L0155  ldrb     w8, [x0, #0x135]
L0156  tbnz     w8, #0, L0158
L0157  bl       ext_00069
L0158  ldr      x8, [x23]
L0159  ldr      x9, [x0, #0xb8]
L0160  adrp     x21, ext_00184
L0161  ldr      w10, [x8, #0xe0]
L0162  ldr      x20, [x9]
L0163  ldr      x21, [x21, #0x4e0]
L0164  cbnz     w10, L0167
L0165  mov      x0, x8
L0166  bl       ext_00016
L0167  ldr      x0, [x21]
L0168  mov      x1, x20
L0169  mov      x2, xzr
L0170  bl       ext_00262
L0171  ldr      x8, [x19, #0x88]
L0172  cbz      x8, L0085
L0173  ldr      x4, [x8, #0x18]
L0174  ldr      x0, [x8, #0x40]
L0175  ldr      x3, [x8, #0x28]
L0176  ldp      x19, x30, [sp, #0x30]
L0177  ldp      x21, x20, [sp, #0x20]
L0178  ldp      x23, x22, [sp, #0x10]
L0179  mov      w2, #0xc952
L0180  mov      w1, #1
L0181  movk     w2, #0x131, lsl #16
L0182  add      sp, sp, #0x40
L0183  br       x4
L0184  ldrb     w9, [x11, #0x18]
L0185  strb     w9, [x19, #0x58]
L0186  ldr      x21, [x19, #0xd0]
L0187  cbz      x21, L0241
L0188  ldr      x2, [x8, #0x18]
L0189  ldr      w20, [x20, #0x20]
L0190  mov      x0, x21
L0191  bl       RelayFrameDataSet::UpdateListPlayer
L0192  ldr      w8, [x21, #0x18]
L0193  mov      w1, #2
L0194  mov      x0, x19
L0195  sdiv     w8, w8, w20
L0196  stp      w20, w8, [x21, #0x10]
L0197  bl       BattleClient::set_Status
L0198  ldr      x8, [x19, #0x88]
L0199  cbz      x8, L0206
L0200  ldr      x9, [x8, #0x18]
L0201  ldr      x0, [x8, #0x40]
L0202  ldr      x3, [x8, #0x28]
L0203  mov      w1, wzr
L0204  mov      w2, wzr
L0205  blr      x9
L0206  ldr      x19, [x22]
L0207  ldr      x8, [x19, #0x38]
L0208  cbnz     x8, L0212
L0209  mov      x0, x19
L0210  bl       ext_00068
L0211  ldr      x8, [x19, #0x38]
L0212  ldr      x0, [x8, #0x10]
L0213  ldrb     w8, [x0, #0x135]
L0214  tbnz     w8, #0, L0216
L0215  bl       ext_00069
L0216  ldr      w8, [x0, #0xe0]
L0217  cbnz     w8, L0219
L0218  bl       ext_00016
L0219  ldr      x8, [x19, #0x38]
L0220  ldr      x0, [x8, #0x10]
L0221  ldrb     w8, [x0, #0x135]
L0222  tbnz     w8, #0, L0224
L0223  bl       ext_00069
L0224  ldr      x8, [x23]
L0225  ldr      x9, [x0, #0xb8]
L0226  adrp     x20, ext_00184
L0227  ldr      w10, [x8, #0xe0]
L0228  ldr      x19, [x9]
L0229  ldr      x20, [x20, #0x4e8]
L0230  cbnz     w10, L0233
L0231  mov      x0, x8
L0232  bl       ext_00016
L0233  ldr      x0, [x20]
L0234  mov      x1, x19
L0235  ldp      x19, x30, [sp, #0x30]
L0236  ldp      x21, x20, [sp, #0x20]
L0237  ldp      x23, x22, [sp, #0x10]
L0238  mov      x2, xzr
L0239  add      sp, sp, #0x40
L0240  b        ext_00334
L0241  bl       ext_00011
L0242  bl       ext_00012
L0243  bl       ext_00020
L0244  mov      x1, xzr
L0245  bl       ext_00021

; 102426  BattleClient::CheckNeedFinishBattle(svrRoomStatus)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  sub      w8, w1, #2
L0002  cmp      w8, #4
L0003  b.hs     L0006
L0004  mov      w19, wzr
L0005  b        L0010
L0006  mov      w19, #1
L0007  mov      w1, #7
L0008  str      w19, [x0, #0xdc]
L0009  bl       BattleClient::set_Status
L0010  mov      w0, w19
L0011  ldp      x19, x30, [sp], #0x10
L0012  ret

; 102427  BattleClient::HandleNotifyReReady(resBody)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0030
L0003  mov      x20, x1
L0004  ldr      x1, [x1, #0x10]
L0005  mov      x19, x0
L0006  bl       BattleClient::CompareRoomInfo
L0007  tbz      w0, #0, L0020
L0008  ldr      w8, [x20, #0x18]
L0009  sub      w9, w8, #2
L0010  cmp      w9, #4
L0011  str      w8, [x19, #0xe0]
L0012  b.hs     L0023
L0013  ldr      w8, [x19, #0x5c]
L0014  cmp      w8, #5
L0015  b.ne     L0020
L0016  mov      x0, x19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x20, [sp], #0x20
L0019  b        BattleClient::PrepareToReReady
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldr      x20, [sp], #0x20
L0022  ret
L0023  mov      w8, #1
L0024  str      w8, [x19, #0xdc]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x10]
L0027  mov      w1, #7
L0028  ldr      x20, [sp], #0x20
L0029  b        BattleClient::set_Status
L0030  bl       ext_00011

; 102428  BattleClient::PrepareToReReady()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xb7d]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0x420]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xb7d]
L0011  mov      w1, #3
L0012  mov      x0, x19
L0013  bl       BattleClient::set_Status
L0014  ldr      x0, [x19, #0xc0]
L0015  cbz      x0, L0025
L0016  adrp     x8, ext_00184
L0017  ldr      x8, [x8, #0x420]
L0018  ldr      x1, [x8]
L0019  bl       ext_00531
L0020  str      wzr, [x19, #0x74]
L0021  strb     wzr, [x19, #0x71]
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldr      x20, [sp], #0x20
L0024  ret
L0025  bl       ext_00011

; 102429  BattleClient::HandleReadyRes(resBody)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb7e]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0x498]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9d0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00018
L0015  ldr      x0, [x0, #0xb58]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0x148]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0x4f8]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0xb7e]
L0025  ldr      w8, [x19, #0x5c]
L0026  cmp      w8, #3
L0027  b.ne     L0183
L0028  cbz      x20, L0187
L0029  ldr      w8, [x20, #0x10]
L0030  cbz      w8, L0039
L0031  mov      w8, #2
L0032  str      w8, [x19, #0xdc]
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  mov      w1, #7
L0037  ldr      x22, [sp], #0x30
L0038  b        BattleClient::set_Status
L0039  ldr      x1, [x20, #0x18]
L0040  mov      x0, x19
L0041  bl       BattleClient::CompareRoomInfo
L0042  tbz      w0, #0, L0183
L0043  ldr      w8, [x20, #0x20]
L0044  sub      w9, w8, #2
L0045  cmp      w9, #4
L0046  str      w8, [x19, #0xe0]
L0047  b.hs     L0057
L0048  cmp      w8, #5
L0049  b.eq     L0059
L0050  cmp      w8, #3
L0051  b.eq     L0059
L0052  cmp      w8, #2
L0053  b.ne     L0183
L0054  mov      w8, #1
L0055  strb     w8, [x19, #0x71]
L0056  b        L0183
L0057  mov      w8, #1
L0058  b        L0032
L0059  ldr      x8, [x19, #0xd0]
L0060  cbz      x8, L0187
L0061  ldr      w9, [x8, #0x1c]
L0062  cbz      w9, L0067
L0063  ldr      w8, [x8, #0x14]
L0064  sub      w9, w9, #1
L0065  udiv     w8, w9, w8
L0066  add      w9, w8, #1
L0067  ldr      w8, [x20, #0x24]
L0068  cmp      w9, w8
L0069  b.hs     L0103
L0070  adrp     x8, ext_00018
L0071  ldr      x8, [x8, #0xb58]
L0072  adrp     x22, ext_00137
L0073  mov      w1, #2
L0074  ldr      x0, [x8]
L0075  ldr      x22, [x22, #0x148]
L0076  bl       ext_00007
L0077  mov      x21, x0
L0078  ldr      w8, [x20, #0x24]
L0079  ldr      x0, [x22]
L0080  add      x1, sp, #0xc
L0081  str      w8, [sp, #0xc]
L0082  bl       ext_00040
L0083  cbz      x21, L0187
L0084  mov      x20, x0
L0085  cbz      x0, L0091
L0086  ldr      x8, [x21]
L0087  mov      x0, x20
L0088  ldr      x1, [x8, #0x40]
L0089  bl       ext_00019
L0090  cbz      x0, L0189
L0091  ldr      w8, [x21, #0x18]
L0092  cbz      w8, L0188
L0093  str      x20, [x21, #0x20]
L0094  ldr      x8, [x19, #0xd0]
L0095  cbz      x8, L0187
L0096  ldr      w9, [x8, #0x1c]
L0097  cbz      w9, L0146
L0098  ldr      w8, [x8, #0x14]
L0099  sub      w9, w9, #1
L0100  udiv     w8, w9, w8
L0101  add      w8, w8, #1
L0102  b        L0147
L0103  ldr      x9, [x19, #0x20]
L0104  cbz      x9, L0187
L0105  ldrsw    x9, [x9, #0x14]
L0106  ldr      w10, [x20, #0x28]
L0107  mov      x0, x19
L0108  add      x8, x9, x8
L0109  cmp      x8, x10
L0110  mov      w8, #4
L0111  cinc     w1, w8, ge
L0112  bl       BattleClient::set_Status
L0113  mov      w20, #1
L0114  strb     w20, [x19, #0x70]
L0115  adrp     x21, ext_00000
L0116  ldrb     w8, [x21, #0x6ec]
L0117  cbnz     w8, L0122
L0118  adrp     x0, ext_00001
L0119  ldr      x0, [x0, #0xa00]
L0120  bl       ext_00002
L0121  strb     w20, [x21, #0x6ec]
L0122  adrp     x8, ext_00001
L0123  ldr      x8, [x8, #0xa00]
L0124  ldr      x8, [x8]
L0125  ldr      x8, [x8, #0xb8]
L0126  ldr      x20, [x8]
L0127  cbz      x20, L0187
L0128  adrp     x10, ext_00001
L0129  ldr      x8, [x20]
L0130  ldr      x10, [x10, #0x9d0]
L0131  ldrh     w9, [x8, #0x12e]
L0132  ldr      x1, [x10]
L0133  cbz      x9, L0142
L0134  ldr      x10, [x8, #0xb0]
L0135  add      x10, x10, #8
L0136  ldur     x11, [x10, #-8]
L0137  cmp      x11, x1
L0138  b.eq     L0175
L0139  subs     x9, x9, #1
L0140  add      x10, x10, #0x10
L0141  b.ne     L0136
L0142  mov      w2, #3
L0143  mov      x0, x20
L0144  bl       ext_00042
L0145  b        L0179
L0146  mov      w8, wzr
L0147  ldr      x0, [x22]
L0148  add      x1, sp, #8
L0149  str      w8, [sp, #8]
L0150  bl       ext_00040
L0151  mov      x19, x0
L0152  cbz      x0, L0158
L0153  ldr      x8, [x21]
L0154  mov      x0, x19
L0155  ldr      x1, [x8, #0x40]
L0156  bl       ext_00019
L0157  cbz      x0, L0189
L0158  ldr      w8, [x21, #0x18]
L0159  cmp      w8, #1
L0160  b.ls     L0188
L0161  adrp     x8, ext_00023
L0162  ldr      x8, [x8, #0x498]
L0163  str      x19, [x21, #0x28]
L0164  adrp     x19, ext_00184
L0165  ldr      x0, [x8]
L0166  ldr      w8, [x0, #0xe0]
L0167  ldr      x19, [x19, #0x4f8]
L0168  cbnz     w8, L0170
L0169  bl       ext_00016
L0170  ldr      x0, [x19]
L0171  mov      x1, x21
L0172  mov      x2, xzr
L0173  bl       ext_00262
L0174  b        L0183
L0175  ldr      w9, [x10]
L0176  add      w9, w9, #3
L0177  add      x8, x8, w9, sxtw #4
L0178  add      x0, x8, #0x138
L0179  ldp      x8, x1, [x0]
L0180  mov      x0, x20
L0181  blr      x8
L0182  str      s0, [x19, #0x64]
L0183  ldp      x19, x30, [sp, #0x20]
L0184  ldp      x21, x20, [sp, #0x10]
L0185  ldr      x22, [sp], #0x30
L0186  ret
L0187  bl       ext_00011
L0188  bl       ext_00012
L0189  bl       ext_00020
L0190  mov      x1, xzr
L0191  bl       ext_00021

; 102430  BattleClient::ProcessFrameData(dataInfo)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb7f]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00018
L0009  ldr      x0, [x0, #0xb50]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x9d0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x500]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xb7f]
L0022  ldr      x8, [x20, #0x38]
L0023  cbz      x8, L0169
L0024  ldr      x8, [x20, #0x48]
L0025  cbz      x8, L0173
L0026  ldr      w8, [x8, #0x10]
L0027  cbz      w8, L0169
L0028  ldr      w8, [x20, #0x5c]
L0029  cmp      w8, #5
L0030  b.eq     L0034
L0031  ldr      w8, [x20, #0x5c]
L0032  cmp      w8, #4
L0033  b.ne     L0169
L0034  cbz      x19, L0173
L0035  ldr      x1, [x19, #0x10]
L0036  mov      x0, x20
L0037  bl       BattleClient::CompareRoomInfo
L0038  tbz      w0, #0, L0078
L0039  ldr      x8, [x20, #0x18]
L0040  cbz      x8, L0173
L0041  ldrb     w9, [x19, #0x1c]
L0042  ldr      w10, [x8, #0x20]
L0043  cmp      w10, w9
L0044  b.ge     L0046
L0045  str      w9, [x8, #0x20]
L0046  adrp     x21, ext_00000
L0047  ldrb     w8, [x21, #0x6ec]
L0048  cbnz     w8, L0054
L0049  adrp     x0, ext_00001
L0050  ldr      x0, [x0, #0xa00]
L0051  bl       ext_00002
L0052  mov      w8, #1
L0053  strb     w8, [x21, #0x6ec]
L0054  adrp     x8, ext_00001
L0055  ldr      x8, [x8, #0xa00]
L0056  ldr      x8, [x8]
L0057  ldr      x8, [x8, #0xb8]
L0058  ldr      x21, [x8]
L0059  cbz      x21, L0173
L0060  adrp     x10, ext_00001
L0061  ldr      x8, [x21]
L0062  ldr      x10, [x10, #0x9d0]
L0063  ldrh     w9, [x8, #0x12e]
L0064  ldr      x1, [x10]
L0065  cbz      x9, L0074
L0066  ldr      x10, [x8, #0xb0]
L0067  add      x10, x10, #8
L0068  ldur     x11, [x10, #-8]
L0069  cmp      x11, x1
L0070  b.eq     L0116
L0071  subs     x9, x9, #1
L0072  add      x10, x10, #0x10
L0073  b.ne     L0068
L0074  mov      w2, #3
L0075  mov      x0, x21
L0076  bl       ext_00042
L0077  b        L0120
L0078  adrp     x8, ext_00018
L0079  ldr      x8, [x8, #0xb50]
L0080  ldr      x19, [x8]
L0081  ldr      x8, [x19, #0x38]
L0082  cbnz     x8, L0086
L0083  mov      x0, x19
L0084  bl       ext_00068
L0085  ldr      x8, [x19, #0x38]
L0086  ldr      x0, [x8, #0x10]
L0087  ldrb     w8, [x0, #0x135]
L0088  tbnz     w8, #0, L0090
L0089  bl       ext_00069
L0090  ldr      w8, [x0, #0xe0]
L0091  cbnz     w8, L0093
L0092  bl       ext_00016
L0093  ldr      x8, [x19, #0x38]
L0094  adrp     x19, ext_00023
L0095  ldr      x0, [x8, #0x10]
L0096  ldrb     w8, [x0, #0x135]
L0097  ldr      x19, [x19, #0x498]
L0098  tbnz     w8, #0, L0100
L0099  bl       ext_00069
L0100  ldr      x8, [x19]
L0101  ldr      x9, [x0, #0xb8]
L0102  adrp     x20, ext_00184
L0103  ldr      w10, [x8, #0xe0]
L0104  ldr      x19, [x9]
L0105  ldr      x20, [x20, #0x500]
L0106  cbnz     w10, L0109
L0107  mov      x0, x8
L0108  bl       ext_00016
L0109  ldr      x0, [x20]
L0110  mov      x1, x19
L0111  ldp      x19, x30, [sp, #0x20]
L0112  ldp      x21, x20, [sp, #0x10]
L0113  mov      x2, xzr
L0114  ldr      x22, [sp], #0x30
L0115  b        ext_00070
L0116  ldr      w9, [x10]
L0117  add      w9, w9, #3
L0118  add      x8, x8, w9, sxtw #4
L0119  add      x0, x8, #0x138
L0120  ldp      x8, x1, [x0]
L0121  mov      x0, x21
L0122  blr      x8
L0123  ldr      w8, [x20, #0x5c]
L0124  str      s0, [x20, #0x64]
L0125  cmp      w8, #4
L0126  b.ne     L0143
L0127  ldr      x8, [x20, #0xd0]
L0128  cbz      x8, L0173
L0129  ldr      w9, [x19, #0x18]
L0130  ldr      w11, [x8, #0x14]
L0131  ldr      w8, [x8, #0x20]
L0132  ldr      x10, [x20, #0x20]
L0133  mul      w9, w11, w9
L0134  stp      w8, w9, [x20, #0xf4]
L0135  cbz      x10, L0173
L0136  ldrsw    x10, [x10, #0x18]
L0137  add      x8, x10, x8
L0138  cmp      x8, w9, uxtw
L0139  b.le     L0143
L0140  mov      w1, #5
L0141  mov      x0, x20
L0142  bl       BattleClient::set_Status
L0143  ldrb     w8, [x19, #0x1c]
L0144  cbz      w8, L0165
L0145  mov      x22, xzr
L0146  ldr      x8, [x19, #0x20]
L0147  cbz      x8, L0173
L0148  ldr      w9, [x8, #0x18]
L0149  cmp      w22, w9
L0150  b.hs     L0174
L0151  add      x8, x8, x22, lsl #3
L0152  ldr      x21, [x8, #0x20]
L0153  cbz      x21, L0173
L0154  ldr      w1, [x21, #0x10]
L0155  mov      x0, x20
L0156  bl       BattleClient::AddToRelayFrameId
L0157  ldr      x0, [x20, #0xd0]
L0158  cbz      x0, L0173
L0159  mov      x1, x21
L0160  bl       RelayFrameDataSet::ProcessFrameData
L0161  ldrb     w8, [x19, #0x1c]
L0162  add      x22, x22, #1
L0163  cmp      w22, w8
L0164  b.lo     L0146
L0165  ldr      x8, [x20, #0xd0]
L0166  cbz      x8, L0173
L0167  ldr      w9, [x19, #0x18]
L0168  str      w9, [x8, #0x40]
L0169  ldp      x19, x30, [sp, #0x20]
L0170  ldp      x21, x20, [sp, #0x10]
L0171  ldr      x22, [sp], #0x30
L0172  ret
L0173  bl       ext_00011
L0174  bl       ext_00012

; 102431  BattleClient::AddToRelayFrameId(frameId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb80]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x6d0]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x508]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xb80]
L0015  ldr      x0, [x20, #0xc0]
L0016  cbz      x0, L0035
L0017  adrp     x8, ext_00184
L0018  ldr      x8, [x8, #0x508]
L0019  mov      w1, w19
L0020  ldr      x2, [x8]
L0021  bl       ext_00532
L0022  tbz      w0, #0, L0026
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  ret
L0026  ldr      x0, [x20, #0xc0]
L0027  cbz      x0, L0035
L0028  adrp     x8, ext_00202
L0029  ldr      x8, [x8, #0x6d0]
L0030  mov      w1, w19
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldr      x2, [x8]
L0033  ldp      x21, x20, [sp], #0x20
L0034  b        ext_00498
L0035  bl       ext_00011

; 102432  BattleClient::HandleUdpPkg(data, dataLen, endPoint)
L0000  sub      sp, sp, #0x60
L0001  str      x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0xb81]
L0008  mov      w20, w2
L0009  mov      x21, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0038
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x498]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00018
L0016  ldr      x0, [x0, #0xf48]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0x510]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00018
L0022  ldr      x0, [x0, #0xbf0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00018
L0025  ldr      x0, [x0, #0xb58]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00184
L0028  ldr      x0, [x0, #0x518]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00184
L0031  ldr      x0, [x0, #0x520]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00184
L0034  ldr      x0, [x0, #0x528]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x22, #0xb81]
L0038  ldr      x0, [x19, #0xa0]
L0039  cbz      x0, L0243
L0040  ldr      x22, [x19, #0x118]
L0041  mov      x1, x21
L0042  mov      w2, w20
L0043  mov      x3, xzr
L0044  bl       ext_00533
L0045  cbz      x22, L0243
L0046  ldr      x1, [x19, #0xa0]
L0047  adrp     x26, ext_00018
L0048  adrp     x25, ext_00184
L0049  adrp     x24, ext_00023
L0050  ldr      x26, [x26, #0xb58]
L0051  ldr      x25, [x25, #0x510]
L0052  ldr      x24, [x24, #0x498]
L0053  mov      x0, x22
L0054  mov      w2, wzr
L0055  bl       CSRelayPkgHead::unpack
L0056  cbz      w0, L0094
L0057  mov      w23, w0
L0058  ldr      x0, [x26]
L0059  mov      w1, #1
L0060  bl       ext_00007
L0061  mov      x19, x0
L0062  ldr      x0, [x25]
L0063  add      x1, sp, #0x1c
L0064  str      w23, [sp, #0x1c]
L0065  bl       ext_00040
L0066  cbz      x19, L0243
L0067  mov      x20, x0
L0068  cbz      x0, L0074
L0069  ldr      x8, [x19]
L0070  mov      x0, x20
L0071  ldr      x1, [x8, #0x40]
L0072  bl       ext_00019
L0073  cbz      x0, L0245
L0074  ldr      w8, [x19, #0x18]
L0075  cbz      w8, L0244
L0076  str      x20, [x19, #0x20]
L0077  ldr      x0, [x24]
L0078  adrp     x20, ext_00184
L0079  ldr      w8, [x0, #0xe0]
L0080  ldr      x20, [x20, #0x528]
L0081  cbnz     w8, L0083
L0082  bl       ext_00016
L0083  ldr      x0, [x20]
L0084  mov      x1, x19
L0085  mov      x2, xzr
L0086  bl       ext_00262
L0087  ldp      x19, x30, [sp, #0x50]
L0088  ldp      x21, x20, [sp, #0x40]
L0089  ldp      x23, x22, [sp, #0x30]
L0090  ldp      x25, x24, [sp, #0x20]
L0091  ldr      x26, [sp, #0x10]
L0092  add      sp, sp, #0x60
L0093  ret
L0094  ldrb     w8, [x22, #0x10]
L0095  cmp      w8, #0x42
L0096  b.ne     L0161
L0097  ldrb     w22, [x22, #0x11]
L0098  mov      x0, x19
L0099  mov      w1, w22
L0100  bl       BattleClient::BuildCsPkg
L0101  ldr      x8, [x19, #0xa0]
L0102  cbz      x8, L0243
L0103  mov      x23, x0
L0104  mov      x0, x8
L0105  mov      x1, x21
L0106  mov      w2, w20
L0107  mov      x3, xzr
L0108  bl       ext_00533
L0109  cbz      x23, L0243
L0110  ldr      x3, [x19, #0x90]
L0111  ldr      x1, [x19, #0xa0]
L0112  mov      x0, x23
L0113  mov      w2, wzr
L0114  bl       CSRelayPkg::unpack
L0115  ldr      x8, [x19, #0xa0]
L0116  cbz      x8, L0243
L0117  mov      w20, w0
L0118  cbz      w0, L0189
L0119  ldr      x0, [x26]
L0120  mov      w1, #2
L0121  bl       ext_00007
L0122  mov      x19, x0
L0123  ldr      x0, [x25]
L0124  add      x1, sp, #0xc
L0125  str      w20, [sp, #0xc]
L0126  bl       ext_00040
L0127  cbz      x19, L0243
L0128  mov      x20, x0
L0129  cbz      x0, L0135
L0130  ldr      x8, [x19]
L0131  mov      x0, x20
L0132  ldr      x1, [x8, #0x40]
L0133  bl       ext_00019
L0134  cbz      x0, L0245
L0135  ldr      w8, [x19, #0x18]
L0136  cbz      w8, L0244
L0137  adrp     x8, ext_00018
L0138  ldr      x8, [x8, #0xbf0]
L0139  str      x20, [x19, #0x20]
L0140  add      x1, sp, #8
L0141  str      w22, [sp, #8]
L0142  ldr      x0, [x8]
L0143  bl       ext_00040
L0144  mov      x20, x0
L0145  cbz      x0, L0151
L0146  ldr      x8, [x19]
L0147  mov      x0, x20
L0148  ldr      x1, [x8, #0x40]
L0149  bl       ext_00019
L0150  cbz      x0, L0245
L0151  ldr      w8, [x19, #0x18]
L0152  cmp      w8, #1
L0153  b.ls     L0244
L0154  str      x20, [x19, #0x28]
L0155  ldr      x0, [x24]
L0156  adrp     x20, ext_00184
L0157  ldr      w8, [x0, #0xe0]
L0158  ldr      x20, [x20, #0x520]
L0159  cbnz     w8, L0083
L0160  b        L0082
L0161  ldr      x0, [x26]
L0162  adrp     x20, ext_00018
L0163  ldr      x20, [x20, #0xf48]
L0164  mov      w1, #1
L0165  bl       ext_00007
L0166  mov      x19, x0
L0167  ldrb     w8, [x22, #0x10]
L0168  ldr      x0, [x20]
L0169  add      x1, sp, #0x18
L0170  strb     w8, [sp, #0x18]
L0171  bl       ext_00040
L0172  cbz      x19, L0243
L0173  mov      x20, x0
L0174  cbz      x0, L0180
L0175  ldr      x8, [x19]
L0176  mov      x0, x20
L0177  ldr      x1, [x8, #0x40]
L0178  bl       ext_00019
L0179  cbz      x0, L0245
L0180  ldr      w8, [x19, #0x18]
L0181  cbz      w8, L0244
L0182  str      x20, [x19, #0x20]
L0183  ldr      x0, [x24]
L0184  adrp     x20, ext_00184
L0185  ldr      w8, [x0, #0xe0]
L0186  ldr      x20, [x20, #0x518]
L0187  cbnz     w8, L0083
L0188  b        L0082
L0189  cmp      w22, #4
L0190  b.ls     L0206
L0191  cmp      w22, #7
L0192  b.eq     L0221
L0193  cmp      w22, #9
L0194  b.ne     L0087
L0195  ldr      x8, [x23, #0x18]
L0196  cbz      x8, L0243
L0197  ldr      x1, [x8, #0x48]
L0198  mov      x0, x19
L0199  ldp      x19, x30, [sp, #0x50]
L0200  ldp      x21, x20, [sp, #0x40]
L0201  ldp      x23, x22, [sp, #0x30]
L0202  ldp      x25, x24, [sp, #0x20]
L0203  ldr      x26, [sp, #0x10]
L0204  add      sp, sp, #0x60
L0205  b        BattleClient::HandleNotifyReReady
L0206  cmp      w22, #2
L0207  b.eq     L0232
L0208  cmp      w22, #4
L0209  b.ne     L0087
L0210  ldr      x8, [x23, #0x18]
L0211  cbz      x8, L0243
L0212  ldr      x1, [x8, #0x28]
L0213  mov      x0, x19
L0214  ldp      x19, x30, [sp, #0x50]
L0215  ldp      x21, x20, [sp, #0x40]
L0216  ldp      x23, x22, [sp, #0x30]
L0217  ldp      x25, x24, [sp, #0x20]
L0218  ldr      x26, [sp, #0x10]
L0219  add      sp, sp, #0x60
L0220  b        BattleClient::ProcessFrameData
L0221  ldr      x8, [x23, #0x18]
L0222  cbz      x8, L0243
L0223  ldr      x1, [x8, #0x38]
L0224  mov      x0, x19
L0225  ldp      x19, x30, [sp, #0x50]
L0226  ldp      x21, x20, [sp, #0x40]
L0227  ldp      x23, x22, [sp, #0x30]
L0228  ldp      x25, x24, [sp, #0x20]
L0229  ldr      x26, [sp, #0x10]
L0230  add      sp, sp, #0x60
L0231  b        BattleClient::HandleReadyRes
L0232  ldr      x8, [x23, #0x18]
L0233  cbz      x8, L0243
L0234  ldr      x1, [x8, #0x18]
L0235  mov      x0, x19
L0236  ldp      x19, x30, [sp, #0x50]
L0237  ldp      x21, x20, [sp, #0x40]
L0238  ldp      x23, x22, [sp, #0x30]
L0239  ldp      x25, x24, [sp, #0x20]
L0240  ldr      x26, [sp, #0x10]
L0241  add      sp, sp, #0x60
L0242  b        BattleClient::HandleConnectAck
L0243  bl       ext_00011
L0244  bl       ext_00012
L0245  bl       ext_00020
L0246  mov      x1, xzr
L0247  bl       ext_00021

; 102433  BattleClient::SendCmdData(reqPkg)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb82]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0x498]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00018
L0012  ldr      x0, [x0, #0xf48]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x430]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00018
L0018  ldr      x0, [x0, #0xb58]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0x4a0]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0xb82]
L0025  ldr      x1, [x20, #0x28]
L0026  cbz      x1, L0118
L0027  ldr      x0, [x20, #0x98]
L0028  cbz      x0, L0118
L0029  ldr      w2, [x1, #0x18]
L0030  mov      x3, xzr
L0031  bl       ext_00529
L0032  cbz      x19, L0118
L0033  ldp      x3, x1, [x20, #0x90]
L0034  mov      x0, x19
L0035  mov      w2, wzr
L0036  bl       CSRelayPkg::pack
L0037  ldr      x9, [x20, #0x98]
L0038  cbz      x9, L0118
L0039  cbnz     w0, L0113
L0040  ldr      x21, [x20, #0x38]
L0041  cbz      x21, L0118
L0042  adrp     x10, ext_00184
L0043  ldr      x8, [x21]
L0044  ldr      x10, [x10, #0x430]
L0045  ldr      w22, [x9, #0x18]
L0046  ldr      x20, [x20, #0x28]
L0047  ldrh     w9, [x8, #0x12e]
L0048  ldr      x1, [x10]
L0049  cbz      x9, L0058
L0050  ldr      x10, [x8, #0xb0]
L0051  add      x10, x10, #8
L0052  ldur     x11, [x10, #-8]
L0053  cmp      x11, x1
L0054  b.eq     L0062
L0055  subs     x9, x9, #1
L0056  add      x10, x10, #0x10
L0057  b.ne     L0052
L0058  mov      w2, #4
L0059  mov      x0, x21
L0060  bl       ext_00042
L0061  b        L0066
L0062  ldr      w9, [x10]
L0063  add      w9, w9, #4
L0064  add      x8, x8, w9, sxtw #4
L0065  add      x0, x8, #0x138
L0066  ldp      x8, x4, [x0]
L0067  mov      x0, x21
L0068  mov      x1, x20
L0069  mov      w2, wzr
L0070  mov      w3, w22
L0071  blr      x8
L0072  tbz      w0, #0, L0075
L0073  mov      w0, #1
L0074  b        L0114
L0075  adrp     x8, ext_00018
L0076  ldr      x8, [x8, #0xb58]
L0077  mov      w1, #1
L0078  ldr      x0, [x8]
L0079  bl       ext_00007
L0080  ldr      x8, [x19, #0x10]
L0081  cbz      x8, L0118
L0082  adrp     x9, ext_00018
L0083  ldr      x9, [x9, #0xf48]
L0084  mov      x19, x0
L0085  ldrb     w8, [x8, #0x11]
L0086  add      x1, sp, #0xc
L0087  ldr      x0, [x9]
L0088  strb     w8, [sp, #0xc]
L0089  bl       ext_00040
L0090  cbz      x19, L0118
L0091  mov      x20, x0
L0092  cbz      x0, L0098
L0093  ldr      x8, [x19]
L0094  mov      x0, x20
L0095  ldr      x1, [x8, #0x40]
L0096  bl       ext_00019
L0097  cbz      x0, L0120
L0098  ldr      w8, [x19, #0x18]
L0099  cbz      w8, L0119
L0100  adrp     x8, ext_00023
L0101  ldr      x8, [x8, #0x498]
L0102  str      x20, [x19, #0x20]
L0103  adrp     x20, ext_00184
L0104  ldr      x0, [x8]
L0105  ldr      w8, [x0, #0xe0]
L0106  ldr      x20, [x20, #0x4a0]
L0107  cbnz     w8, L0109
L0108  bl       ext_00016
L0109  ldr      x0, [x20]
L0110  mov      x1, x19
L0111  mov      x2, xzr
L0112  bl       ext_00262
L0113  mov      w0, wzr
L0114  ldp      x19, x30, [sp, #0x20]
L0115  ldp      x21, x20, [sp, #0x10]
L0116  ldr      x22, [sp], #0x30
L0117  ret
L0118  bl       ext_00011
L0119  bl       ext_00012
L0120  bl       ext_00020
L0121  mov      x1, xzr
L0122  bl       ext_00021

; 102434  BattleClient::GetNowRealTime()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  adrp     x19, ext_00000
L0002  ldrb     w8, [x19, #0xb83]
L0003  tbnz     w8, #0, L0009
L0004  adrp     x0, ext_00001
L0005  ldr      x0, [x0, #0x9d0]
L0006  bl       ext_00002
L0007  mov      w8, #1
L0008  strb     w8, [x19, #0xb83]
L0009  adrp     x19, ext_00000
L0010  ldrb     w8, [x19, #0x6ec]
L0011  cbnz     w8, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa00]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x19, #0x6ec]
L0017  adrp     x8, ext_00001
L0018  ldr      x8, [x8, #0xa00]
L0019  ldr      x8, [x8]
L0020  ldr      x8, [x8, #0xb8]
L0021  ldr      x19, [x8]
L0022  cbz      x19, L0049
L0023  adrp     x10, ext_00001
L0024  ldr      x8, [x19]
L0025  ldr      x10, [x10, #0x9d0]
L0026  ldrh     w9, [x8, #0x12e]
L0027  ldr      x1, [x10]
L0028  cbz      x9, L0037
L0029  ldr      x10, [x8, #0xb0]
L0030  add      x10, x10, #8
L0031  ldur     x11, [x10, #-8]
L0032  cmp      x11, x1
L0033  b.eq     L0041
L0034  subs     x9, x9, #1
L0035  add      x10, x10, #0x10
L0036  b.ne     L0031
L0037  mov      w2, #3
L0038  mov      x0, x19
L0039  bl       ext_00042
L0040  b        L0045
L0041  ldr      w9, [x10]
L0042  add      w9, w9, #3
L0043  add      x8, x8, w9, sxtw #4
L0044  add      x0, x8, #0x138
L0045  ldp      x2, x1, [x0]
L0046  mov      x0, x19
L0047  ldp      x19, x30, [sp], #0x10
L0048  br       x2
L0049  bl       ext_00011

; 102435  BattleClient::OnStatusChanged(old, newStatus)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb84]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x420]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xb84]
L0012  cmp      w20, #5
L0013  b.ne     L0025
L0014  ldr      x8, [x19, #0x100]
L0015  cbz      x8, L0028
L0016  strb     wzr, [x8, #0x11]
L0017  ldr      x0, [x19, #0xc0]
L0018  cbz      x0, L0028
L0019  adrp     x8, ext_00184
L0020  ldr      x8, [x8, #0x420]
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldr      x1, [x8]
L0023  ldp      x21, x20, [sp], #0x20
L0024  b        ext_00531
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  ret
L0028  bl       ext_00011

; 102436  BattleClient::Finish(finshReason)
L0000  mov      w8, w1
L0001  mov      w1, #7
L0002  str      w8, [x0, #0xdc]
L0003  b        BattleClient::set_Status

; 102437  BattleClient::TickHeartBeat()
L0000  ret

; 102438  BattleClient::.ctor()
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  adrp     x27, ext_00184
L0008  adrp     x26, ext_00184
L0009  adrp     x25, ext_00018
L0010  adrp     x24, ext_00184
L0011  adrp     x23, ext_00184
L0012  adrp     x22, ext_00184
L0013  adrp     x21, ext_00184
L0014  adrp     x29, ext_00184
L0015  adrp     x28, ext_00184
L0016  ldr      x27, [x27, #0x530]
L0017  ldr      x26, [x26, #0x538]
L0018  ldr      x25, [x25, #0xf00]
L0019  ldr      x24, [x24, #0x540]
L0020  ldr      x23, [x23, #0x548]
L0021  ldr      x22, [x22, #0x318]
L0022  ldr      x21, [x21, #0x350]
L0023  ldr      x29, [x29, #0x550]
L0024  ldr      x28, [x28, #0x558]
L0025  ldrb     w8, [x20, #0xb85]
L0026  mov      x19, x0
L0027  tbnz     w8, #0, L0078
L0028  adrp     x0, ext_00184
L0029  ldr      x0, [x0, #0x538]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00184
L0032  ldr      x0, [x0, #0x530]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00018
L0035  ldr      x0, [x0, #0xf00]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00184
L0038  ldr      x0, [x0, #0x4b0]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00184
L0041  ldr      x0, [x0, #0x560]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00184
L0044  ldr      x0, [x0, #0x540]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00184
L0047  ldr      x0, [x0, #0x548]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00184
L0050  ldr      x0, [x0, #0x568]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00184
L0053  ldr      x0, [x0, #0x570]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00184
L0056  ldr      x0, [x0, #0x578]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00184
L0059  ldr      x0, [x0, #0x558]
L0060  bl       ext_00002
L0061  adrp     x0, ext_00202
L0062  ldr      x0, [x0, #0x6d8]
L0063  bl       ext_00002
L0064  adrp     x0, ext_00202
L0065  ldr      x0, [x0, #0x6e0]
L0066  bl       ext_00002
L0067  adrp     x0, ext_00184
L0068  ldr      x0, [x0, #0x550]
L0069  bl       ext_00002
L0070  adrp     x0, ext_00184
L0071  ldr      x0, [x0, #0x318]
L0072  bl       ext_00002
L0073  adrp     x0, ext_00184
L0074  ldr      x0, [x0, #0x350]
L0075  bl       ext_00002
L0076  mov      w8, #1
L0077  strb     w8, [x20, #0xb85]
L0078  ldr      x0, [x27]
L0079  bl       ext_00004
L0080  mov      x1, xzr
L0081  mov      x20, x0
L0082  bl       ext_00015
L0083  str      x20, [x19, #0x10]
L0084  ldr      x0, [x27]
L0085  bl       ext_00004
L0086  mov      x1, xzr
L0087  mov      x20, x0
L0088  bl       ext_00015
L0089  str      x20, [x19, #0x18]
L0090  ldr      x0, [x26]
L0091  bl       ext_00004
L0092  adrp     x9, ext_00255
L0093  ldr      d1, [x9, #0x228]
L0094  mov      w8, #0xcccd
L0095  movk     w8, #0x3e4c, lsl #16
L0096  movi     v0.2s, #0x40, lsl #24
L0097  mov      w9, #3
L0098  mov      x1, xzr
L0099  mov      x20, x0
L0100  str      w8, [x0, #0x10]
L0101  stur     d0, [x0, #0x1c]
L0102  stur     d1, [x0, #0x14]
L0103  str      w9, [x0, #0x24]
L0104  bl       ext_00015
L0105  str      x20, [x19, #0x20]
L0106  ldr      x0, [x25]
L0107  mov      w1, #0x800
L0108  bl       ext_00007
L0109  str      x0, [x19, #0x28]
L0110  ldr      x0, [x25]
L0111  mov      w1, #0x9000
L0112  movk     w1, #1, lsl #16
L0113  bl       ext_00007
L0114  str      x0, [x19, #0x30]
L0115  ldr      x0, [x24]
L0116  bl       ext_00004
L0117  mov      x20, x0
L0118  bl       CSRelayPkg::.ctor
L0119  str      x20, [x19, #0x40]
L0120  ldr      x0, [x23]
L0121  bl       ext_00004
L0122  mov      x1, xzr
L0123  mov      x20, x0
L0124  bl       ext_00015
L0125  mov      w8, #0x40000000
L0126  str      x20, [x19, #0x48]
L0127  str      w8, [x19, #0x68]
L0128  ldr      x0, [x22]
L0129  bl       ext_00004
L0130  mov      x1, xzr
L0131  mov      x20, x0
L0132  bl       ext_00351
L0133  str      x20, [x19, #0x90]
L0134  ldr      x0, [x21]
L0135  bl       ext_00004
L0136  mov      x1, xzr
L0137  mov      x20, x0
L0138  bl       ext_00523
L0139  str      x20, [x19, #0x98]
L0140  ldr      x0, [x29]
L0141  bl       ext_00004
L0142  mov      x1, xzr
L0143  mov      x20, x0
L0144  bl       ext_00353
L0145  mov      w8, #0x40a00000
L0146  str      x20, [x19, #0xa0]
L0147  str      w8, [x19, #0xac]
L0148  ldr      x0, [x28]
L0149  bl       ext_00004
L0150  adrp     x8, ext_00184
L0151  ldr      x8, [x8, #0x570]
L0152  mov      x20, x0
L0153  ldr      x1, [x8]
L0154  bl       ext_00534
L0155  str      x20, [x19, #0xb0]
L0156  adrp     x8, ext_00202
L0157  ldr      x8, [x8, #0x6e0]
L0158  ldr      x0, [x8]
L0159  bl       ext_00004
L0160  adrp     x8, ext_00202
L0161  ldr      x8, [x8, #0x6d8]
L0162  mov      x20, x0
L0163  ldr      x1, [x8]
L0164  bl       ext_00497
L0165  mov      w8, #0xc28f
L0166  movk     w8, #0x3cf5, lsl #16
L0167  str      x20, [x19, #0xc0]
L0168  str      w8, [x19, #0xd8]
L0169  adrp     x8, ext_00184
L0170  ldr      x8, [x8, #0x4b0]
L0171  ldr      x0, [x8]
L0172  bl       ext_00004
L0173  mov      x20, x0
L0174  bl       CSRelayOnePlayerFrameCmd::.ctor
L0175  str      x20, [x19, #0x100]
L0176  adrp     x8, ext_00184
L0177  ldr      x8, [x8, #0x578]
L0178  ldr      x0, [x8]
L0179  bl       ext_00004
L0180  adrp     x8, ext_00184
L0181  ldr      x8, [x8, #0x568]
L0182  mov      x20, x0
L0183  ldr      x1, [x8]
L0184  bl       ext_00006
L0185  str      x20, [x19, #0x110]
L0186  adrp     x8, ext_00184
L0187  ldr      x8, [x8, #0x560]
L0188  ldr      x0, [x8]
L0189  bl       ext_00004
L0190  mov      x1, xzr
L0191  mov      x20, x0
L0192  bl       ext_00015
L0193  str      x20, [x19, #0x118]
L0194  mov      x0, x19
L0195  ldp      x29, x30, [sp, #0x50]
L0196  ldp      x20, x19, [sp, #0x40]
L0197  ldp      x22, x21, [sp, #0x30]
L0198  ldp      x24, x23, [sp, #0x20]
L0199  ldp      x26, x25, [sp, #0x10]
L0200  mov      x1, xzr
L0201  ldp      x28, x27, [sp], #0x60
L0202  b        ext_00015

; 102439  BattleClient::<TryReReadyFromOffline>b__111_0()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xd0]
L0002  cbz      x8, L0013
L0003  ldr      w9, [x8, #0x1c]
L0004  cbz      w9, L0010
L0005  ldr      w8, [x8, #0x14]
L0006  sub      w9, w9, #1
L0007  udiv     w8, w9, w8
L0008  add      w1, w8, #1
L0009  b        L0011
L0010  mov      w1, wzr
L0011  ldr      x30, [sp], #0x10
L0012  b        BattleClient::SendReadyBattleData
L0013  bl       ext_00011
