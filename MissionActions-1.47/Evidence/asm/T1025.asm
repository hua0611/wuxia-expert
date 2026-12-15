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
