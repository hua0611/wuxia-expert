; 10653  C4Game.SevenDaySignInDataMgr::get_SevenDayCurrSignDayIdx
L0000  ldr      x8, [x0, #0x18]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x14]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 10654  C4Game.SevenDaySignInDataMgr::get_SevenDayTodayBootyIsReceived
L0000  ldr      x8, [x0, #0x18]
L0001  cbz      x8, L0006
L0002  ldrb     w8, [x8, #0x18]
L0003  cmp      w8, #0
L0004  cset     w0, ne
L0005  ret
L0006  mov      w0, wzr
L0007  ret

; 10655  C4Game.SevenDaySignInDataMgr::get_SevenDayCurrSignRound
L0000  ldr      x8, [x0, #0x18]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x10]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 10656  C4Game.SevenDaySignInDataMgr::OnRoleLogout
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0xff9]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x3d8]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x3e0]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xff9]
L0014  ldr      x8, [x19, #0x20]
L0015  cbz      x8, L0040
L0016  ldp      w2, w9, [x8, #0x18]
L0017  add      w9, w9, #1
L0018  cmp      w2, #1
L0019  stp      wzr, w9, [x8, #0x18]
L0020  b.lt     L0025
L0021  ldr      x0, [x8, #0x10]
L0022  mov      w1, wzr
L0023  mov      x3, xzr
L0024  bl       ext_0003
L0025  ldr      x8, [x19, #0x10]
L0026  cbz      x8, L0040
L0027  ldp      w2, w9, [x8, #0x18]
L0028  add      w9, w9, #1
L0029  cmp      w2, #1
L0030  stp      wzr, w9, [x8, #0x18]
L0031  b.lt     L0036
L0032  ldr      x0, [x8, #0x10]
L0033  mov      w1, wzr
L0034  mov      x3, xzr
L0035  bl       ext_0003
L0036  str      xzr, [x19, #0x18]
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldr      x20, [sp], #0x20
L0039  ret
L0040  bl       ext_0004

; 10657  C4Game.SevenDaySignInDataMgr::UpdateNoviceSevenDaySignInCfg
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xffa]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xbb0]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x5e0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xbb8]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x3e8]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0004
L0021  ldr      x0, [x0, #0x3e0]
L0022  bl       ext_0002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0xffa]
L0025  ldr      x8, [x20, #0x20]
L0026  cbz      x8, L0115
L0027  ldp      w2, w9, [x8, #0x18]
L0028  add      w9, w9, #1
L0029  cmp      w2, #1
L0030  stp      wzr, w9, [x8, #0x18]
L0031  b.lt     L0036
L0032  ldr      x0, [x8, #0x10]
L0033  mov      w1, wzr
L0034  mov      x3, xzr
L0035  bl       ext_0005
L0036  cbz      x19, L0115
L0037  ldr      w8, [x19, #0x10]
L0038  cmp      w8, #1
L0039  b.lt     L0075
L0040  adrp     x22, ext_0004
L0041  ldr      x22, [x22, #0x3e8]
L0042  mov      x21, xzr
L0043  ldr      x8, [x19, #0x18]
L0044  cbz      x8, L0115
L0045  ldr      w9, [x8, #0x18]
L0046  cmp      x21, x9
L0047  b.hs     L0116
L0048  ldr      x0, [x20, #0x20]
L0049  cbz      x0, L0115
L0050  add      x8, x8, x21, lsl #3
L0051  ldr      w10, [x0, #0x1c]
L0052  ldr      x1, [x8, #0x20]
L0053  ldr      x8, [x0, #0x10]
L0054  ldr      x9, [x22]
L0055  add      w10, w10, #1
L0056  str      w10, [x0, #0x1c]
L0057  cbz      x8, L0115
L0058  ldrsw    x10, [x0, #0x18]
L0059  ldr      w11, [x8, #0x18]
L0060  cmp      w10, w11
L0061  b.hs     L0067
L0062  add      w9, w10, #1
L0063  add      x8, x8, x10, lsl #3
L0064  str      w9, [x0, #0x18]
L0065  str      x1, [x8, #0x20]
L0066  b        L0071
L0067  ldr      x8, [x9, #0x20]
L0068  ldr      x8, [x8, #0xc0]
L0069  ldr      x2, [x8, #0x70]
L0070  bl       ext_0006
L0071  ldrsw    x8, [x19, #0x10]
L0072  add      x21, x21, #1
L0073  cmp      x21, x8
L0074  b.lt     L0043
L0075  adrp     x8, ext_0003
L0076  ldr      x8, [x8, #0x5e0]
L0077  adrp     x19, ext_0001
L0078  ldr      x0, [x8]
L0079  ldr      w8, [x0, #0xe0]
L0080  ldr      x19, [x19, #0xbb0]
L0081  cbnz     w8, L0083
L0082  bl       ext_0007
L0083  ldr      x0, [x19]
L0084  bl       ext_0008
L0085  cbz      x0, L0115
L0086  adrp     x10, ext_0001
L0087  ldr      x8, [x0]
L0088  ldr      x10, [x10, #0xbb8]
L0089  mov      x19, x0
L0090  ldrh     w9, [x8, #0x12e]
L0091  ldr      x1, [x10]
L0092  cbz      x9, L0101
L0093  ldr      x10, [x8, #0xb0]
L0094  add      x10, x10, #8
L0095  ldur     x11, [x10, #-8]
L0096  cmp      x11, x1
L0097  b.eq     L0105
L0098  subs     x9, x9, #1
L0099  add      x10, x10, #0x10
L0100  b.ne     L0095
L0101  mov      w2, #0x3f
L0102  mov      x0, x19
L0103  bl       ext_0009
L0104  b        L0109
L0105  ldr      w9, [x10]
L0106  add      w9, w9, #0x3f
L0107  add      x8, x8, w9, sxtw #4
L0108  add      x0, x8, #0x138
L0109  ldp      x2, x1, [x0]
L0110  mov      x0, x19
L0111  ldp      x19, x30, [sp, #0x20]
L0112  ldp      x21, x20, [sp, #0x10]
L0113  ldr      x22, [sp], #0x30
L0114  br       x2
L0115  bl       ext_0010
L0116  bl       ext_0011

; 10658  C4Game.SevenDaySignInDataMgr::UpdateNoviceSevenDaySignInData
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xffb]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xbb0]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x5e0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xbb8]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x558]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #0x508]
L0022  bl       ext_0002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0xffb]
L0025  ldr      x8, [x19, #0x28]
L0026  cbz      x8, L0111
L0027  ldr      w9, [x8, #0x1c]
L0028  add      w9, w9, #1
L0029  stp      wzr, w9, [x8, #0x18]
L0030  cbz      x20, L0111
L0031  ldr      w8, [x20, #0x10]
L0032  cmp      w8, #1
L0033  b.lt     L0069
L0034  adrp     x22, ext_0004
L0035  ldr      x22, [x22, #0x558]
L0036  mov      x21, xzr
L0037  ldr      x8, [x20, #0x18]
L0038  cbz      x8, L0111
L0039  ldr      w9, [x8, #0x18]
L0040  cmp      x21, x9
L0041  b.hs     L0112
L0042  ldr      x0, [x19, #0x28]
L0043  cbz      x0, L0111
L0044  add      x8, x8, x21, lsl #2
L0045  ldr      w10, [x0, #0x1c]
L0046  ldr      w1, [x8, #0x20]
L0047  ldr      x8, [x0, #0x10]
L0048  ldr      x9, [x22]
L0049  add      w10, w10, #1
L0050  str      w10, [x0, #0x1c]
L0051  cbz      x8, L0111
L0052  ldrsw    x10, [x0, #0x18]
L0053  ldr      w11, [x8, #0x18]
L0054  cmp      w10, w11
L0055  b.hs     L0061
L0056  add      w9, w10, #1
L0057  add      x8, x8, x10, lsl #2
L0058  str      w9, [x0, #0x18]
L0059  str      w1, [x8, #0x20]
L0060  b        L0065
L0061  ldr      x8, [x9, #0x20]
L0062  ldr      x8, [x8, #0xc0]
L0063  ldr      x2, [x8, #0x70]
L0064  bl       ext_0006
L0065  ldrsw    x8, [x20, #0x10]
L0066  add      x21, x21, #1
L0067  cmp      x21, x8
L0068  b.lt     L0037
L0069  adrp     x8, ext_0003
L0070  ldr      x8, [x8, #0x5e0]
L0071  adrp     x20, ext_0001
L0072  ldr      x0, [x8]
L0073  ldr      w8, [x0, #0xe0]
L0074  ldr      x20, [x20, #0xbb0]
L0075  cbnz     w8, L0077
L0076  bl       ext_0007
L0077  ldr      x0, [x20]
L0078  bl       ext_0008
L0079  cbz      x0, L0111
L0080  adrp     x10, ext_0001
L0081  ldr      x8, [x0]
L0082  ldr      x10, [x10, #0xbb8]
L0083  mov      x20, x0
L0084  ldrh     w9, [x8, #0x12e]
L0085  ldr      x1, [x10]
L0086  cbz      x9, L0095
L0087  ldr      x10, [x8, #0xb0]
L0088  add      x10, x10, #8
L0089  ldur     x11, [x10, #-8]
L0090  cmp      x11, x1
L0091  b.eq     L0099
L0092  subs     x9, x9, #1
L0093  add      x10, x10, #0x10
L0094  b.ne     L0089
L0095  mov      w2, #0x3e
L0096  mov      x0, x20
L0097  bl       ext_0009
L0098  b        L0103
L0099  ldr      w9, [x10]
L0100  add      w9, w9, #0x3e
L0101  add      x8, x8, w9, sxtw #4
L0102  add      x0, x8, #0x138
L0103  ldp      x8, x1, [x0]
L0104  mov      x0, x20
L0105  blr      x8
L0106  mov      x0, x19
L0107  ldp      x19, x30, [sp, #0x20]
L0108  ldp      x21, x20, [sp, #0x10]
L0109  ldr      x22, [sp], #0x30
L0110  b        SevenDaySignInDataMgr::RefreshNoviceSevenDaySignInRedNode@M10665
L0111  bl       ext_0010
L0112  bl       ext_0011

; 10659  C4Game.SevenDaySignInDataMgr::UpdateSevenDaySignInCfg
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xffc]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x3f0]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x3d8]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xffc]
L0016  ldr      x8, [x20, #0x10]
L0017  cbz      x8, L0070
L0018  ldp      w2, w9, [x8, #0x18]
L0019  add      w9, w9, #1
L0020  cmp      w2, #1
L0021  stp      wzr, w9, [x8, #0x18]
L0022  b.lt     L0027
L0023  ldr      x0, [x8, #0x10]
L0024  mov      w1, wzr
L0025  mov      x3, xzr
L0026  bl       ext_0003
L0027  cbz      x19, L0070
L0028  ldr      w8, [x19, #0x10]
L0029  cmp      w8, #1
L0030  b.lt     L0066
L0031  adrp     x22, ext_0001
L0032  ldr      x22, [x22, #0x3f0]
L0033  mov      x21, xzr
L0034  ldr      x8, [x19, #0x18]
L0035  cbz      x8, L0070
L0036  ldr      w9, [x8, #0x18]
L0037  cmp      x21, x9
L0038  b.hs     L0071
L0039  ldr      x0, [x20, #0x10]
L0040  cbz      x0, L0070
L0041  add      x8, x8, x21, lsl #3
L0042  ldr      w10, [x0, #0x1c]
L0043  ldr      x1, [x8, #0x20]
L0044  ldr      x8, [x0, #0x10]
L0045  ldr      x9, [x22]
L0046  add      w10, w10, #1
L0047  str      w10, [x0, #0x1c]
L0048  cbz      x8, L0070
L0049  ldrsw    x10, [x0, #0x18]
L0050  ldr      w11, [x8, #0x18]
L0051  cmp      w10, w11
L0052  b.hs     L0058
L0053  add      w9, w10, #1
L0054  add      x8, x8, x10, lsl #3
L0055  str      w9, [x0, #0x18]
L0056  str      x1, [x8, #0x20]
L0057  b        L0062
L0058  ldr      x8, [x9, #0x20]
L0059  ldr      x8, [x8, #0xc0]
L0060  ldr      x2, [x8, #0x70]
L0061  bl       ext_0004
L0062  ldrsw    x8, [x19, #0x10]
L0063  add      x21, x21, #1
L0064  cmp      x21, x8
L0065  b.lt     L0034
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  ldr      x22, [sp], #0x30
L0069  ret
L0070  bl       ext_0005
L0071  bl       ext_0006

; 10660  C4Game.SevenDaySignInDataMgr::UpdateSevenDaySignInData
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xffd]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xbb0]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x5e0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xbb8]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xffd]
L0019  cbz      x20, L0066
L0020  adrp     x22, ext_0003
L0021  adrp     x21, ext_0001
L0022  ldr      x22, [x22, #0x5e0]
L0023  ldr      x21, [x21, #0xbb0]
L0024  add      x1, x19, #0x18
L0025  mov      x0, x20
L0026  mov      x2, xzr
L0027  bl       ext_0004
L0028  ldr      x0, [x22]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_0005
L0032  ldr      x0, [x21]
L0033  bl       ext_0006
L0034  cbz      x0, L0066
L0035  adrp     x10, ext_0001
L0036  ldr      x8, [x0]
L0037  ldr      x10, [x10, #0xbb8]
L0038  mov      x20, x0
L0039  ldrh     w9, [x8, #0x12e]
L0040  ldr      x1, [x10]
L0041  cbz      x9, L0050
L0042  ldr      x10, [x8, #0xb0]
L0043  add      x10, x10, #8
L0044  ldur     x11, [x10, #-8]
L0045  cmp      x11, x1
L0046  b.eq     L0054
L0047  subs     x9, x9, #1
L0048  add      x10, x10, #0x10
L0049  b.ne     L0044
L0050  mov      w2, #0x3d
L0051  mov      x0, x20
L0052  bl       ext_0007
L0053  b        L0058
L0054  ldr      w9, [x10]
L0055  add      w9, w9, #0x3d
L0056  add      x8, x8, w9, sxtw #4
L0057  add      x0, x8, #0x138
L0058  ldp      x8, x1, [x0]
L0059  mov      x0, x20
L0060  blr      x8
L0061  mov      x0, x19
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldr      x22, [sp], #0x30
L0065  b        SevenDaySignInDataMgr::RefreshSevenDaySignInRedNode@M10664
L0066  bl       ext_0008

; 10661  C4Game.SevenDaySignInDataMgr::GetSevenDaySignInCfg
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 10662  C4Game.SevenDaySignInDataMgr::GetNoviceSevenDaySignInCfg
L0000  ldr      x0, [x0, #0x20]
L0001  ret

; 10663  C4Game.SevenDaySignInDataMgr::GetNoviceSevenDaySignInDayIsReceive
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  ldrb     w8, [x21, #0xffe]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x540]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xffe]
L0012  ldr      x0, [x20, #0x28]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_0001
L0015  ldr      x8, [x8, #0x540]
L0016  mov      w1, w19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_0003
L0021  bl       ext_0004

; 10664  C4Game.SevenDaySignInDataMgr::RefreshSevenDaySignInRedNode
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_0000
L0005  adrp     x21, ext_0001
L0006  ldrb     w8, [x20, #0xfff]
L0007  ldr      x21, [x21, #0x178]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0xaf8]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x178]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x838]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0002
L0020  ldr      x0, [x0, #0xb30]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0002
L0023  ldr      x0, [x0, #0xb38]
L0024  bl       ext_0003
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0xfff]
L0027  ldr      x0, [x21]
L0028  bl       ext_0005
L0029  cbz      x0, L0088
L0030  mov      w1, #0x277
L0031  mov      w2, wzr
L0032  mov      x3, xzr
L0033  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0034  mov      w21, wzr
L0035  tbz      w0, #0, L0045
L0036  adrp     x8, ext_0002
L0037  ldr      x8, [x8, #0xb30]
L0038  ldr      x0, [x8]
L0039  bl       ext_0006
L0040  cbz      x0, L0088
L0041  mov      w1, #0x53
L0042  mov      x2, xzr
L0043  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0044  and      w21, w0, #1
L0045  adrp     x8, ext_0002
L0046  ldr      x8, [x8, #0xaf8]
L0047  ldr      x0, [x8]
L0048  bl       ext_0005
L0049  cbz      x0, L0088
L0050  mov      w1, #0x1d
L0051  mov      x2, xzr
L0052  bl       RedNoteMgr::GetRedNoteItem@M19514
L0053  ldr      x8, [x19, #0x10]
L0054  cbz      x8, L0088
L0055  adrp     x23, ext_0002
L0056  ldr      x23, [x23, #0xb38]
L0057  mov      x20, x0
L0058  mov      x22, xzr
L0059  mov      x24, #0x100000000
L0060  mov      x25, #0x100000000
L0061  ldrsw    x8, [x8, #0x18]
L0062  cmp      x22, x8
L0063  b.ge     L0089
L0064  cbz      x20, L0088
L0065  ldr      x2, [x23]
L0066  asr      x1, x25, #0x20
L0067  mov      x0, x20
L0068  mov      x3, xzr
L0069  add      x22, x22, #1
L0070  bl       RedNoteBaseItem::GetDynamicChild@M19481
L0071  ldr      x8, [x19, #0x18]
L0072  cbz      x8, L0079
L0073  ldrb     w9, [x8, #0x18]
L0074  cbz      w9, L0078
L0075  mov      w8, wzr
L0076  cbnz     x0, L0082
L0077  b        L0088
L0078  ldr      w8, [x8, #0x14]
L0079  cmp      x22, w8, uxtw
L0080  cset     w8, eq
L0081  cbz      x0, L0088
L0082  and      w1, w8, w21
L0083  mov      x2, xzr
L0084  bl       RedNoteBaseItem::set_SelfNote@M19475
L0085  ldr      x8, [x19, #0x10]
L0086  add      x25, x25, x24
L0087  cbnz     x8, L0061
L0088  bl       ext_0007
L0089  ldp      x19, x30, [sp, #0x30]
L0090  ldp      x21, x20, [sp, #0x20]
L0091  ldp      x23, x22, [sp, #0x10]
L0092  ldp      x25, x24, [sp], #0x40
L0093  ret

; 10665  C4Game.SevenDaySignInDataMgr::RefreshNoviceSevenDaySignInRedNode
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_0000
L0005  adrp     x21, ext_0001
L0006  ldrb     w8, [x20]
L0007  ldr      x21, [x21, #0x178]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0xd8]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0004
L0014  ldr      x0, [x0, #0xaf8]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0x178]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0xb30]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0002
L0023  ldr      x0, [x0, #0xff0]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0004
L0026  ldr      x0, [x0, #0xb38]
L0027  bl       ext_0003
L0028  mov      w8, #1
L0029  strb     w8, [x20]
L0030  ldr      x0, [x21]
L0031  bl       ext_0005
L0032  cbz      x0, L0113
L0033  mov      w1, #0x278
L0034  mov      w2, wzr
L0035  mov      x3, xzr
L0036  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0037  mov      w23, wzr
L0038  tbz      w0, #0, L0048
L0039  adrp     x8, ext_0004
L0040  ldr      x8, [x8, #0xb30]
L0041  ldr      x0, [x8]
L0042  bl       ext_0006
L0043  cbz      x0, L0113
L0044  mov      w1, #0x55
L0045  mov      x2, xzr
L0046  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0047  and      w23, w0, #1
L0048  adrp     x8, ext_0002
L0049  ldr      x8, [x8, #0xd8]
L0050  ldr      x0, [x8]
L0051  bl       ext_0007
L0052  cbz      x0, L0113
L0053  ldr      x8, [x0, #0x48]
L0054  cbz      x8, L0108
L0055  adrp     x9, ext_0002
L0056  ldr      x9, [x9, #0xff0]
L0057  adrp     x21, ext_0004
L0058  ldr      w20, [x8, #0x24]
L0059  ldr      x0, [x9]
L0060  ldr      w9, [x0, #0xe0]
L0061  ldr      x21, [x21, #0xaf8]
L0062  cbnz     w9, L0064
L0063  bl       ext_0008
L0064  mov      x0, xzr
L0065  bl       TimeUtil::GetServerSeconds@M2622
L0066  mov      w1, w0
L0067  mov      w0, w20
L0068  mov      w2, wzr
L0069  mov      x3, xzr
L0070  bl       TimeUtil::GetSpanDay@M2640
L0071  ldr      x8, [x21]
L0072  mov      w21, w0
L0073  mov      x0, x8
L0074  bl       ext_0005
L0075  cbz      x0, L0113
L0076  mov      w1, #0x1e
L0077  mov      x2, xzr
L0078  bl       RedNoteMgr::GetRedNoteItem@M19514
L0079  cbz      x0, L0113
L0080  adrp     x24, ext_0004
L0081  ldr      x24, [x24, #0xb38]
L0082  add      w8, w21, #1
L0083  mov      x20, x0
L0084  sxtw     x25, w8
L0085  mov      w21, #1
L0086  ldr      x2, [x24]
L0087  mov      x0, x20
L0088  mov      x1, x21
L0089  mov      x3, xzr
L0090  bl       RedNoteBaseItem::GetDynamicChild@M19481
L0091  mov      x22, x0
L0092  mov      x0, x19
L0093  mov      w1, w21
L0094  bl       SevenDaySignInDataMgr::GetNoviceSevenDaySignInDayIsReceive@M10663
L0095  cbz      x22, L0113
L0096  sub      x8, x21, #1
L0097  cmp      x8, x25
L0098  cset     w8, lt
L0099  eor      w9, w0, #1
L0100  and      w8, w8, w9
L0101  and      w1, w23, w8
L0102  mov      x0, x22
L0103  mov      x2, xzr
L0104  bl       RedNoteBaseItem::set_SelfNote@M19475
L0105  add      x21, x21, #1
L0106  cmp      x21, #8
L0107  b.ne     L0086
L0108  ldp      x19, x30, [sp, #0x30]
L0109  ldp      x21, x20, [sp, #0x20]
L0110  ldp      x23, x22, [sp, #0x10]
L0111  ldp      x25, x24, [sp], #0x40
L0112  ret
L0113  bl       ext_0009
