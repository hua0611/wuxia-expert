; 9606  C4Game.AreaPvpDataMgr::get_SeasonID
L0000  ldr      x8, [x0, #0x10]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x18]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 9607  C4Game.AreaPvpDataMgr::get_SeasonStartTime
L0000  ldr      x8, [x0, #0x10]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x10]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 9608  C4Game.AreaPvpDataMgr::get_SeasonEndTime
L0000  ldr      x8, [x0, #0x10]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x14]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 9609  C4Game.AreaPvpDataMgr::get_TimeAxisID
L0000  ldr      x8, [x0, #0x10]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x24]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 9610  C4Game.AreaPvpDataMgr::UpdateActivityData
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0xcfe]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x950]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x958]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0x5e0]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0x960]
L0020  bl       ext_0002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xcfe]
L0023  str      xzr, [sp, #8]
L0024  cbz      x20, L0075
L0025  adrp     x8, ext_0001
L0026  ldr      x8, [x8, #0x950]
L0027  adrp     x23, ext_0003
L0028  adrp     x22, ext_0001
L0029  ldr      x0, [x8]
L0030  ldr      x23, [x23, #0x5e0]
L0031  ldr      x22, [x22, #0x958]
L0032  bl       ext_0004
L0033  mov      x1, xzr
L0034  mov      x21, x0
L0035  bl       ext_0005
L0036  add      x1, sp, #8
L0037  mov      x0, x20
L0038  mov      x2, xzr
L0039  str      x21, [sp, #8]
L0040  bl       ext_0006
L0041  ldr      x8, [sp, #8]
L0042  str      x8, [x19, #0x10]
L0043  ldr      x0, [x23]
L0044  ldr      w8, [x0, #0xe0]
L0045  cbnz     w8, L0047
L0046  bl       ext_0007
L0047  ldr      x0, [x22]
L0048  bl       ext_0008
L0049  cbz      x0, L0080
L0050  adrp     x10, ext_0001
L0051  ldr      x8, [x0]
L0052  ldr      x10, [x10, #0x960]
L0053  mov      x19, x0
L0054  ldrh     w9, [x8, #0x12e]
L0055  ldr      x1, [x10]
L0056  cbz      x9, L0065
L0057  ldr      x10, [x8, #0xb0]
L0058  add      x10, x10, #8
L0059  ldur     x11, [x10, #-8]
L0060  cmp      x11, x1
L0061  b.eq     L0069
L0062  subs     x9, x9, #1
L0063  add      x10, x10, #0x10
L0064  b.ne     L0059
L0065  mov      x0, x19
L0066  mov      w2, wzr
L0067  bl       ext_0009
L0068  b        L0072
L0069  ldrsw    x9, [x10]
L0070  add      x8, x8, x9, lsl #4
L0071  add      x0, x8, #0x138
L0072  ldp      x8, x1, [x0]
L0073  mov      x0, x19
L0074  blr      x8
L0075  ldp      x19, x30, [sp, #0x30]
L0076  ldp      x21, x20, [sp, #0x20]
L0077  ldp      x23, x22, [sp, #0x10]
L0078  add      sp, sp, #0x40
L0079  ret
L0080  bl       ext_0010

; 9613  C4Game.AreaPvpDataMgr::UpdateGuessShopConfig
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  ldrb     w8, [x21, #0xd01]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x998]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x930]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0x9a0]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0x958]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0003
L0023  ldr      x0, [x0, #0x5e0]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0x960]
L0027  bl       ext_0002
L0028  mov      w8, #1
L0029  strb     w8, [x21, #0xd01]
L0030  str      xzr, [sp, #8]
L0031  cbz      x19, L0119
L0032  ldr      x0, [x20, #0x30]
L0033  cbz      x0, L0125
L0034  adrp     x8, ext_0001
L0035  ldr      x8, [x8, #0x930]
L0036  ldr      x1, [x8]
L0037  bl       ext_0004
L0038  ldr      w8, [x19, #0x10]
L0039  cmp      w8, #1
L0040  b.lt     L0082
L0041  adrp     x22, ext_0001
L0042  adrp     x23, ext_0001
L0043  ldr      x22, [x22, #0x998]
L0044  ldr      x23, [x23, #0x9a0]
L0045  mov      w24, #4
L0046  ldr      x9, [x19, #0x18]
L0047  cbz      x9, L0125
L0048  ldr      w10, [x9, #0x18]
L0049  sub      x25, x24, #4
L0050  cmp      x25, x10
L0051  b.hs     L0126
L0052  ldr      x9, [x9, x24, lsl #3]
L0053  cbz      x9, L0078
L0054  ldr      x0, [x22]
L0055  bl       ext_0005
L0056  mov      x1, xzr
L0057  mov      x21, x0
L0058  bl       ext_0006
L0059  str      x21, [sp, #8]
L0060  ldr      x8, [x19, #0x18]
L0061  cbz      x8, L0125
L0062  ldr      w9, [x8, #0x18]
L0063  cmp      x25, x9
L0064  b.hs     L0126
L0065  ldr      x0, [x8, x24, lsl #3]
L0066  cbz      x0, L0125
L0067  add      x1, sp, #8
L0068  mov      x2, xzr
L0069  bl       ext_0007
L0070  ldr      x2, [sp, #8]
L0071  cbz      x2, L0125
L0072  ldr      x0, [x20, #0x30]
L0073  cbz      x0, L0125
L0074  ldr      w1, [x2, #0x10]
L0075  ldr      x3, [x23]
L0076  bl       ext_0008
L0077  ldr      w8, [x19, #0x10]
L0078  sub      x9, x24, #3
L0079  add      x24, x24, #1
L0080  cmp      x9, w8, sxtw
L0081  b.lt     L0046
L0082  adrp     x8, ext_0003
L0083  ldr      x8, [x8, #0x5e0]
L0084  adrp     x19, ext_0001
L0085  ldr      x0, [x8]
L0086  ldr      w8, [x0, #0xe0]
L0087  ldr      x19, [x19, #0x958]
L0088  cbnz     w8, L0090
L0089  bl       ext_0009
L0090  ldr      x0, [x19]
L0091  bl       ext_0010
L0092  cbz      x0, L0125
L0093  adrp     x10, ext_0001
L0094  ldr      x8, [x0]
L0095  ldr      x10, [x10, #0x960]
L0096  mov      x19, x0
L0097  ldrh     w9, [x8, #0x12e]
L0098  ldr      x1, [x10]
L0099  cbz      x9, L0108
L0100  ldr      x10, [x8, #0xb0]
L0101  add      x10, x10, #8
L0102  ldur     x11, [x10, #-8]
L0103  cmp      x11, x1
L0104  b.eq     L0112
L0105  subs     x9, x9, #1
L0106  add      x10, x10, #0x10
L0107  b.ne     L0102
L0108  mov      w2, #3
L0109  mov      x0, x19
L0110  bl       ext_0011
L0111  b        L0116
L0112  ldr      w9, [x10]
L0113  add      w9, w9, #3
L0114  add      x8, x8, w9, sxtw #4
L0115  add      x0, x8, #0x138
L0116  ldp      x8, x1, [x0]
L0117  mov      x0, x19
L0118  blr      x8
L0119  ldp      x19, x30, [sp, #0x40]
L0120  ldp      x21, x20, [sp, #0x30]
L0121  ldp      x23, x22, [sp, #0x20]
L0122  ldp      x25, x24, [sp, #0x10]
L0123  add      sp, sp, #0x50
L0124  ret
L0125  bl       ext_0012
L0126  bl       ext_0013
