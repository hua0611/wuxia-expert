; 12769  C4Game.AnniversaryActDataMgr::UpdataAnniversaryActExchangeCfg
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  ldrb     w8, [x21, #0x694]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x5e0]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x5e8]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0x580]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0x5f0]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0003
L0023  ldr      x0, [x0, #0xe28]
L0024  bl       ext_0002
L0025  mov      w8, #1
L0026  strb     w8, [x21, #0x694]
L0027  str      xzr, [sp, #8]
L0028  cbz      x19, L0104
L0029  ldr      w8, [x19, #0x18]
L0030  cmp      w8, #1
L0031  b.lt     L0104
L0032  ldr      x8, [x20, #0x10]
L0033  cbz      x8, L0110
L0034  ldp      w2, w9, [x8, #0x18]
L0035  add      w9, w9, #1
L0036  cmp      w2, #1
L0037  stp      wzr, w9, [x8, #0x18]
L0038  b.lt     L0046
L0039  ldr      x0, [x8, #0x10]
L0040  mov      w1, wzr
L0041  mov      x3, xzr
L0042  bl       ext_0004
L0043  ldr      w8, [x19, #0x18]
L0044  cmp      w8, #1
L0045  b.lt     L0102
L0046  adrp     x23, ext_0001
L0047  adrp     x24, ext_0003
L0048  adrp     x25, ext_0001
L0049  adrp     x26, ext_0001
L0050  ldr      x23, [x23, #0x5e0]
L0051  ldr      x24, [x24, #0xe28]
L0052  ldr      x25, [x25, #0x5f0]
L0053  ldr      x26, [x26, #0x5e8]
L0054  mov      x22, xzr
L0055  ldr      x0, [x23]
L0056  bl       ext_0005
L0057  mov      x1, xzr
L0058  mov      x21, x0
L0059  bl       ext_0006
L0060  str      x21, [sp, #8]
L0061  ldr      x8, [x19, #0x20]
L0062  cbz      x8, L0110
L0063  ldr      w9, [x8, #0x18]
L0064  cmp      x22, x9
L0065  b.hs     L0111
L0066  ldr      x0, [x24]
L0067  add      x8, x8, x22, lsl #3
L0068  ldr      x21, [x8, #0x20]
L0069  ldr      w9, [x0, #0xe0]
L0070  cbnz     w9, L0072
L0071  bl       ext_0007
L0072  ldr      x2, [x25]
L0073  add      x1, sp, #8
L0074  mov      x0, x21
L0075  bl       ext_0008
L0076  ldr      x0, [x20, #0x10]
L0077  cbz      x0, L0110
L0078  ldr      w10, [x0, #0x1c]
L0079  ldr      x1, [sp, #8]
L0080  ldr      x8, [x0, #0x10]
L0081  ldr      x9, [x26]
L0082  add      w10, w10, #1
L0083  str      w10, [x0, #0x1c]
L0084  cbz      x8, L0110
L0085  ldrsw    x10, [x0, #0x18]
L0086  ldr      w11, [x8, #0x18]
L0087  cmp      w10, w11
L0088  b.hs     L0094
L0089  add      w9, w10, #1
L0090  add      x8, x8, x10, lsl #3
L0091  str      w9, [x0, #0x18]
L0092  str      x1, [x8, #0x20]
L0093  b        L0098
L0094  ldr      x8, [x9, #0x20]
L0095  ldr      x8, [x8, #0xc0]
L0096  ldr      x2, [x8, #0x70]
L0097  bl       ext_0009
L0098  ldrsw    x8, [x19, #0x18]
L0099  add      x22, x22, #1
L0100  cmp      x22, x8
L0101  b.lt     L0055
L0102  mov      x0, x20
L0103  bl       AnniversaryActDataMgr::RefreshExchangeRedNote@M12775
L0104  ldp      x19, x30, [sp, #0x40]
L0105  ldp      x21, x20, [sp, #0x30]
L0106  ldp      x23, x22, [sp, #0x20]
L0107  ldp      x25, x24, [sp, #0x10]
L0108  ldr      x26, [sp], #0x50
L0109  ret
L0110  bl       ext_0010
L0111  bl       ext_0011

; 12770  C4Game.AnniversaryActDataMgr::UpdataAnniversaryActExchangeData
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  ldrb     w8, [x21, #0x695]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x5f8]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x578]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0x600]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0003
L0020  ldr      x0, [x0, #0x2a8]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0004
L0023  ldr      x0, [x0, #0x5e0]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0003
L0026  ldr      x0, [x0, #0x2c0]
L0027  bl       ext_0002
L0028  adrp     x0, ext_0001
L0029  ldr      x0, [x0, #0x608]
L0030  bl       ext_0002
L0031  adrp     x0, ext_0004
L0032  ldr      x0, [x0, #0xe28]
L0033  bl       ext_0002
L0034  mov      w8, #1
L0035  strb     w8, [x21, #0x695]
L0036  str      xzr, [sp, #8]
L0037  cbz      x20, L0132
L0038  ldrb     w8, [x20, #0x18]
L0039  cbz      w8, L0132
L0040  ldr      w8, [x20, #0x1c]
L0041  cmp      w8, #1
L0042  b.lt     L0132
L0043  ldr      x0, [x19, #0x18]
L0044  cbz      x0, L0138
L0045  adrp     x8, ext_0001
L0046  ldr      x8, [x8, #0x578]
L0047  ldr      x1, [x8]
L0048  bl       ext_0005
L0049  ldr      w8, [x20, #0x1c]
L0050  cmp      w8, #1
L0051  b.lt     L0093
L0052  adrp     x23, ext_0001
L0053  adrp     x24, ext_0004
L0054  adrp     x25, ext_0001
L0055  adrp     x26, ext_0001
L0056  ldr      x23, [x23, #0x5f8]
L0057  ldr      x24, [x24, #0xe28]
L0058  ldr      x25, [x25, #0x608]
L0059  ldr      x26, [x26, #0x600]
L0060  mov      x22, xzr
L0061  ldr      x0, [x23]
L0062  bl       ext_0006
L0063  mov      x1, xzr
L0064  mov      x21, x0
L0065  bl       ext_0007
L0066  str      x21, [sp, #8]
L0067  ldr      x8, [x20, #0x20]
L0068  cbz      x8, L0138
L0069  ldr      w9, [x8, #0x18]
L0070  cmp      x22, x9
L0071  b.hs     L0139
L0072  ldr      x0, [x24]
L0073  add      x8, x8, x22, lsl #3
L0074  ldr      x21, [x8, #0x20]
L0075  ldr      w9, [x0, #0xe0]
L0076  cbnz     w9, L0078
L0077  bl       ext_0008
L0078  ldr      x2, [x25]
L0079  add      x1, sp, #8
L0080  mov      x0, x21
L0081  bl       ext_0009
L0082  ldr      x2, [sp, #8]
L0083  cbz      x2, L0138
L0084  ldr      x0, [x19, #0x18]
L0085  cbz      x0, L0138
L0086  ldr      w1, [x2, #0x10]
L0087  ldr      x3, [x26]
L0088  bl       ext_0010
L0089  ldrsw    x8, [x20, #0x1c]
L0090  add      x22, x22, #1
L0091  cmp      x22, x8
L0092  b.lt     L0061
L0093  adrp     x21, ext_0004
L0094  adrp     x20, ext_0003
L0095  ldr      x21, [x21, #0x5e0]
L0096  ldr      x20, [x20, #0x2a8]
L0097  mov      x0, x19
L0098  bl       AnniversaryActDataMgr::RefreshExchangeRedNote@M12775
L0099  ldr      x0, [x21]
L0100  ldr      w8, [x0, #0xe0]
L0101  cbnz     w8, L0103
L0102  bl       ext_0008
L0103  ldr      x0, [x20]
L0104  bl       ext_0011
L0105  cbz      x0, L0138
L0106  adrp     x10, ext_0003
L0107  ldr      x8, [x0]
L0108  ldr      x10, [x10, #0x2c0]
L0109  mov      x19, x0
L0110  ldrh     w9, [x8, #0x12e]
L0111  ldr      x1, [x10]
L0112  cbz      x9, L0121
L0113  ldr      x10, [x8, #0xb0]
L0114  add      x10, x10, #8
L0115  ldur     x11, [x10, #-8]
L0116  cmp      x11, x1
L0117  b.eq     L0125
L0118  subs     x9, x9, #1
L0119  add      x10, x10, #0x10
L0120  b.ne     L0115
L0121  mov      w2, #2
L0122  mov      x0, x19
L0123  bl       ext_0012
L0124  b        L0129
L0125  ldr      w9, [x10]
L0126  add      w9, w9, #2
L0127  add      x8, x8, w9, sxtw #4
L0128  add      x0, x8, #0x138
L0129  ldp      x8, x1, [x0]
L0130  mov      x0, x19
L0131  blr      x8
L0132  ldp      x19, x30, [sp, #0x40]
L0133  ldp      x21, x20, [sp, #0x30]
L0134  ldp      x23, x22, [sp, #0x20]
L0135  ldp      x25, x24, [sp, #0x10]
L0136  ldr      x26, [sp], #0x50
L0137  ret
L0138  bl       ext_0013
L0139  bl       ext_0014

; 12773  C4Game.AnniversaryActDataMgr::isExchangeAllAward
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x698]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x628]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x630]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x698]
L0016  str      xzr, [sp, #8]
L0017  ldr      x0, [x20, #0x18]
L0018  cbz      x0, L0044
L0019  adrp     x8, ext_0001
L0020  ldr      x8, [x8, #0x630]
L0021  ldr      x1, [x8]
L0022  bl       ext_0003
L0023  cmp      w0, #1
L0024  b.lt     L0043
L0025  str      xzr, [sp, #8]
L0026  cbz      x19, L0048
L0027  ldr      x0, [x20, #0x18]
L0028  cbz      x0, L0048
L0029  adrp     x8, ext_0001
L0030  ldr      x8, [x8, #0x628]
L0031  ldr      w1, [x19, #0x10]
L0032  add      x2, sp, #8
L0033  ldr      x3, [x8]
L0034  bl       ext_0004
L0035  tbz      w0, #0, L0043
L0036  ldr      x8, [sp, #8]
L0037  cbz      x8, L0048
L0038  ldr      w8, [x8, #0x14]
L0039  ldr      w9, [x19, #0x14]
L0040  cmp      w8, w9
L0041  cset     w0, hs
L0042  b        L0044
L0043  mov      w0, wzr
L0044  ldp      x19, x30, [sp, #0x20]
L0045  ldp      x21, x20, [sp, #0x10]
L0046  add      sp, sp, #0x30
L0047  ret
L0048  bl       ext_0005

; 12779  C4Game.AnniversaryActDataMgr::UpdataAnniversaryActTaskCfg
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_0000
L0007  ldrb     w8, [x21, #0x69e]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x7b0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x7b8]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0xc08]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0004
L0021  ldr      x0, [x0, #0xe28]
L0022  bl       ext_0002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0x69e]
L0025  str      xzr, [sp, #8]
L0026  cbz      x19, L0101
L0027  ldr      w8, [x19, #0x18]
L0028  cmp      w8, #1
L0029  b.lt     L0101
L0030  adrp     x22, ext_0001
L0031  adrp     x23, ext_0004
L0032  adrp     x24, ext_0003
L0033  adrp     x25, ext_0001
L0034  ldr      x22, [x22, #0x7b0]
L0035  ldr      w8, [x19, #0x10]
L0036  ldr      x23, [x23, #0xe28]
L0037  ldr      x24, [x24, #0xc08]
L0038  ldr      x25, [x25, #0x7b8]
L0039  mov      w26, #4
L0040  str      w8, [x20, #0x40]
L0041  ldr      x0, [x22]
L0042  bl       ext_0005
L0043  mov      x1, xzr
L0044  mov      x21, x0
L0045  bl       ext_0006
L0046  str      x21, [sp, #8]
L0047  ldr      x8, [x19, #0x20]
L0048  cbz      x8, L0108
L0049  ldr      w9, [x8, #0x18]
L0050  sub      x27, x26, #4
L0051  cmp      w27, w9
L0052  b.hs     L0109
L0053  ldr      x0, [x23]
L0054  ldr      x21, [x8, x26, lsl #3]
L0055  ldr      w9, [x0, #0xe0]
L0056  cbnz     w9, L0058
L0057  bl       ext_0007
L0058  ldr      x2, [x24]
L0059  add      x1, sp, #8
L0060  mov      x0, x21
L0061  bl       ext_0008
L0062  ldr      x8, [x19, #0x20]
L0063  cbz      x8, L0108
L0064  ldr      w9, [x8, #0x18]
L0065  cmp      w27, w9
L0066  b.hs     L0109
L0067  ldr      x8, [x8, x26, lsl #3]
L0068  cbz      x8, L0108
L0069  ldr      w8, [x8, #0x14]
L0070  cmp      w8, #1
L0071  b.ne     L0094
L0072  ldr      x0, [x20, #0x28]
L0073  cbz      x0, L0108
L0074  ldr      w10, [x0, #0x1c]
L0075  ldr      x1, [sp, #8]
L0076  ldr      x8, [x0, #0x10]
L0077  ldr      x9, [x25]
L0078  add      w10, w10, #1
L0079  str      w10, [x0, #0x1c]
L0080  cbz      x8, L0108
L0081  ldrsw    x10, [x0, #0x18]
L0082  ldr      w11, [x8, #0x18]
L0083  cmp      w10, w11
L0084  b.hs     L0090
L0085  add      w9, w10, #1
L0086  add      x8, x8, x10, lsl #3
L0087  str      w9, [x0, #0x18]
L0088  str      x1, [x8, #0x20]
L0089  b        L0094
L0090  ldr      x8, [x9, #0x20]
L0091  ldr      x8, [x8, #0xc0]
L0092  ldr      x2, [x8, #0x70]
L0093  bl       ext_0009
L0094  ldr      w8, [x19, #0x18]
L0095  add      x26, x26, #1
L0096  sub      w9, w26, #4
L0097  cmp      w9, w8
L0098  b.lt     L0041
L0099  mov      x0, x20
L0100  bl       AnniversaryActDataMgr::RefreshTaskRedNote@M12778
L0101  ldp      x19, x30, [sp, #0x50]
L0102  ldp      x21, x20, [sp, #0x40]
L0103  ldp      x23, x22, [sp, #0x30]
L0104  ldp      x25, x24, [sp, #0x20]
L0105  ldp      x27, x26, [sp, #0x10]
L0106  add      sp, sp, #0x60
L0107  ret
L0108  bl       ext_0010
L0109  bl       ext_0011

; 12780  C4Game.AnniversaryActDataMgr::UpdataAnniversaryActTaskData
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  ldrb     w8, [x21, #0x69f]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x7c0]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x5c0]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0x7c8]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0003
L0020  ldr      x0, [x0, #0x2a8]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0004
L0023  ldr      x0, [x0, #0x5e0]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0003
L0026  ldr      x0, [x0, #0x2c0]
L0027  bl       ext_0002
L0028  adrp     x0, ext_0001
L0029  ldr      x0, [x0, #0x7d0]
L0030  bl       ext_0002
L0031  adrp     x0, ext_0004
L0032  ldr      x0, [x0, #0xe28]
L0033  bl       ext_0002
L0034  mov      w8, #1
L0035  strb     w8, [x21, #0x69f]
L0036  str      xzr, [sp, #8]
L0037  cbz      x20, L0129
L0038  ldr      w8, [x20, #0x1c]
L0039  cmp      w8, #1
L0040  b.lt     L0129
L0041  ldr      x0, [x19, #0x38]
L0042  cbz      x0, L0135
L0043  adrp     x8, ext_0001
L0044  ldr      x8, [x8, #0x5c0]
L0045  ldr      x1, [x8]
L0046  bl       ext_0005
L0047  ldr      w8, [x20, #0x1c]
L0048  cmp      w8, #1
L0049  b.lt     L0091
L0050  adrp     x23, ext_0001
L0051  adrp     x24, ext_0004
L0052  adrp     x25, ext_0001
L0053  adrp     x26, ext_0001
L0054  ldr      x23, [x23, #0x7c0]
L0055  ldr      x24, [x24, #0xe28]
L0056  ldr      x25, [x25, #0x7d0]
L0057  ldr      x26, [x26, #0x7c8]
L0058  mov      x22, xzr
L0059  ldr      x0, [x23]
L0060  bl       ext_0006
L0061  mov      x1, xzr
L0062  mov      x21, x0
L0063  bl       ext_0007
L0064  str      x21, [sp, #8]
L0065  ldr      x8, [x20, #0x20]
L0066  cbz      x8, L0135
L0067  ldr      w9, [x8, #0x18]
L0068  cmp      x22, x9
L0069  b.hs     L0136
L0070  ldr      x0, [x24]
L0071  add      x8, x8, x22, lsl #3
L0072  ldr      x21, [x8, #0x20]
L0073  ldr      w9, [x0, #0xe0]
L0074  cbnz     w9, L0076
L0075  bl       ext_0008
L0076  ldr      x2, [x25]
L0077  add      x1, sp, #8
L0078  mov      x0, x21
L0079  bl       ext_0009
L0080  ldr      x2, [sp, #8]
L0081  cbz      x2, L0135
L0082  ldr      x0, [x19, #0x38]
L0083  cbz      x0, L0135
L0084  ldr      w1, [x2, #0x10]
L0085  ldr      x3, [x26]
L0086  bl       ext_0010
L0087  ldrsw    x8, [x20, #0x1c]
L0088  add      x22, x22, #1
L0089  cmp      x22, x8
L0090  b.lt     L0059
L0091  adrp     x21, ext_0004
L0092  adrp     x20, ext_0003
L0093  ldr      x21, [x21, #0x5e0]
L0094  ldr      x20, [x20, #0x2a8]
L0095  mov      x0, x19
L0096  bl       AnniversaryActDataMgr::RefreshTaskRedNote@M12778
L0097  ldr      x0, [x21]
L0098  ldr      w8, [x0, #0xe0]
L0099  cbnz     w8, L0101
L0100  bl       ext_0008
L0101  ldr      x0, [x20]
L0102  bl       ext_0011
L0103  cbz      x0, L0135
L0104  adrp     x10, ext_0003
L0105  ldr      x8, [x0]
L0106  ldr      x10, [x10, #0x2c0]
L0107  mov      x19, x0
L0108  ldrh     w9, [x8, #0x12e]
L0109  ldr      x1, [x10]
L0110  cbz      x9, L0119
L0111  ldr      x10, [x8, #0xb0]
L0112  add      x10, x10, #8
L0113  ldur     x11, [x10, #-8]
L0114  cmp      x11, x1
L0115  b.eq     L0123
L0116  subs     x9, x9, #1
L0117  add      x10, x10, #0x10
L0118  b.ne     L0113
L0119  mov      x0, x19
L0120  mov      w2, wzr
L0121  bl       ext_0012
L0122  b        L0126
L0123  ldrsw    x9, [x10]
L0124  add      x8, x8, x9, lsl #4
L0125  add      x0, x8, #0x138
L0126  ldp      x8, x1, [x0]
L0127  mov      x0, x19
L0128  blr      x8
L0129  ldp      x19, x30, [sp, #0x40]
L0130  ldp      x21, x20, [sp, #0x30]
L0131  ldp      x23, x22, [sp, #0x20]
L0132  ldp      x25, x24, [sp, #0x10]
L0133  ldr      x26, [sp], #0x50
L0134  ret
L0135  bl       ext_0013
L0136  bl       ext_0014

; 12785  C4Game.AnniversaryActDataMgr::UpdataAnniversaryActFlipTaskCfg
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_0000
L0007  ldrb     w8, [x21, #0x6a3]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x7b0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x7b8]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x5d0]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0003
L0021  ldr      x0, [x0, #0xc08]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0004
L0024  ldr      x0, [x0, #0xe28]
L0025  bl       ext_0002
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0x6a3]
L0028  str      xzr, [sp, #8]
L0029  cbz      x19, L0116
L0030  ldr      w8, [x19, #0x18]
L0031  cmp      w8, #1
L0032  b.lt     L0116
L0033  ldr      w9, [x19, #0x10]
L0034  ldr      x8, [x20, #0x48]
L0035  str      w9, [x20, #0x60]
L0036  cbz      x8, L0123
L0037  ldp      w2, w9, [x8, #0x18]
L0038  add      w9, w9, #1
L0039  cmp      w2, #1
L0040  stp      wzr, w9, [x8, #0x18]
L0041  b.lt     L0049
L0042  ldr      x0, [x8, #0x10]
L0043  mov      w1, wzr
L0044  mov      x3, xzr
L0045  bl       ext_0005
L0046  ldr      w8, [x19, #0x18]
L0047  cmp      w8, #1
L0048  b.lt     L0116
L0049  adrp     x22, ext_0001
L0050  adrp     x23, ext_0004
L0051  adrp     x24, ext_0003
L0052  adrp     x25, ext_0001
L0053  ldr      x22, [x22, #0x7b0]
L0054  ldr      x23, [x23, #0xe28]
L0055  ldr      x24, [x24, #0xc08]
L0056  ldr      x25, [x25, #0x7b8]
L0057  mov      w26, #4
L0058  ldr      x0, [x22]
L0059  bl       ext_0006
L0060  mov      x1, xzr
L0061  mov      x21, x0
L0062  bl       ext_0007
L0063  str      x21, [sp, #8]
L0064  ldr      x8, [x19, #0x20]
L0065  cbz      x8, L0123
L0066  ldr      w9, [x8, #0x18]
L0067  sub      x27, x26, #4
L0068  cmp      w27, w9
L0069  b.hs     L0124
L0070  ldr      x0, [x23]
L0071  ldr      x21, [x8, x26, lsl #3]
L0072  ldr      w9, [x0, #0xe0]
L0073  cbnz     w9, L0075
L0074  bl       ext_0008
L0075  ldr      x2, [x24]
L0076  add      x1, sp, #8
L0077  mov      x0, x21
L0078  bl       ext_0009
L0079  ldr      x8, [x19, #0x20]
L0080  cbz      x8, L0123
L0081  ldr      w9, [x8, #0x18]
L0082  cmp      w27, w9
L0083  b.hs     L0124
L0084  ldr      x8, [x8, x26, lsl #3]
L0085  cbz      x8, L0123
L0086  ldr      w8, [x8, #0x14]
L0087  cmp      w8, #2
L0088  b.ne     L0111
L0089  ldr      x0, [x20, #0x48]
L0090  cbz      x0, L0123
L0091  ldr      w10, [x0, #0x1c]
L0092  ldr      x1, [sp, #8]
L0093  ldr      x8, [x0, #0x10]
L0094  ldr      x9, [x25]
L0095  add      w10, w10, #1
L0096  str      w10, [x0, #0x1c]
L0097  cbz      x8, L0123
L0098  ldrsw    x10, [x0, #0x18]
L0099  ldr      w11, [x8, #0x18]
L0100  cmp      w10, w11
L0101  b.hs     L0107
L0102  add      w9, w10, #1
L0103  add      x8, x8, x10, lsl #3
L0104  str      w9, [x0, #0x18]
L0105  str      x1, [x8, #0x20]
L0106  b        L0111
L0107  ldr      x8, [x9, #0x20]
L0108  ldr      x8, [x8, #0xc0]
L0109  ldr      x2, [x8, #0x70]
L0110  bl       ext_0010
L0111  ldr      w8, [x19, #0x18]
L0112  add      x26, x26, #1
L0113  sub      w9, w26, #4
L0114  cmp      w9, w8
L0115  b.lt     L0058
L0116  ldp      x19, x30, [sp, #0x50]
L0117  ldp      x21, x20, [sp, #0x40]
L0118  ldp      x23, x22, [sp, #0x30]
L0119  ldp      x25, x24, [sp, #0x20]
L0120  ldp      x27, x26, [sp, #0x10]
L0121  add      sp, sp, #0x60
L0122  ret
L0123  bl       ext_0011
L0124  bl       ext_0012

; 12786  C4Game.AnniversaryActDataMgr::UpdataAnniversaryActFlipTaskData
L0000  sub      sp, sp, #0x60
L0001  str      x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_0000
L0007  ldrb     w8, [x21, #0x6a4]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0049
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x7c0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x768]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x5c0]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0x5c8]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0001
L0024  ldr      x0, [x0, #0x7c8]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0001
L0027  ldr      x0, [x0, #0x770]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0003
L0030  ldr      x0, [x0, #0x2a8]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0004
L0033  ldr      x0, [x0, #0x5e0]
L0034  bl       ext_0002
L0035  adrp     x0, ext_0003
L0036  ldr      x0, [x0, #0x2c0]
L0037  bl       ext_0002
L0038  adrp     x0, ext_0001
L0039  ldr      x0, [x0, #0x7d0]
L0040  bl       ext_0002
L0041  adrp     x0, ext_0001
L0042  ldr      x0, [x0, #0x778]
L0043  bl       ext_0002
L0044  adrp     x0, ext_0004
L0045  ldr      x0, [x0, #0xe28]
L0046  bl       ext_0002
L0047  mov      w8, #1
L0048  strb     w8, [x21, #0x6a4]
L0049  str      xzr, [sp, #0x18]
L0050  str      xzr, [sp, #8]
L0051  cbz      x20, L0194
L0052  ldr      w8, [x20, #0x1c]
L0053  cmp      w8, #1
L0054  b.lt     L0194
L0055  ldr      x0, [x19, #0x50]
L0056  cbz      x0, L0201
L0057  adrp     x8, ext_0001
L0058  ldr      x8, [x8, #0x5c0]
L0059  adrp     x22, ext_0004
L0060  ldr      x1, [x8]
L0061  ldr      x22, [x22, #0xe28]
L0062  bl       ext_0005
L0063  ldr      w8, [x20, #0x1c]
L0064  cmp      w8, #1
L0065  b.lt     L0105
L0066  adrp     x24, ext_0001
L0067  adrp     x25, ext_0001
L0068  adrp     x26, ext_0001
L0069  ldr      x24, [x24, #0x7c0]
L0070  ldr      x25, [x25, #0x7d0]
L0071  ldr      x26, [x26, #0x7c8]
L0072  mov      x23, xzr
L0073  ldr      x0, [x24]
L0074  bl       ext_0006
L0075  mov      x1, xzr
L0076  mov      x21, x0
L0077  bl       ext_0007
L0078  str      x21, [sp, #0x18]
L0079  ldr      x8, [x20, #0x20]
L0080  cbz      x8, L0201
L0081  ldr      w9, [x8, #0x18]
L0082  cmp      x23, x9
L0083  b.hs     L0202
L0084  ldr      x0, [x22]
L0085  add      x8, x8, x23, lsl #3
L0086  ldr      x21, [x8, #0x20]
L0087  ldr      w9, [x0, #0xe0]
L0088  cbnz     w9, L0090
L0089  bl       ext_0008
L0090  ldr      x2, [x25]
L0091  add      x1, sp, #0x18
L0092  mov      x0, x21
L0093  bl       ext_0009
L0094  ldr      x2, [sp, #0x18]
L0095  cbz      x2, L0201
L0096  ldr      x0, [x19, #0x50]
L0097  cbz      x0, L0201
L0098  ldr      w1, [x2, #0x10]
L0099  ldr      x3, [x26]
L0100  bl       ext_0010
L0101  ldrsw    x8, [x20, #0x1c]
L0102  add      x23, x23, #1
L0103  cmp      x23, x8
L0104  b.lt     L0073
L0105  ldr      x0, [x19, #0x58]
L0106  cbz      x0, L0201
L0107  adrp     x8, ext_0001
L0108  ldr      x8, [x8, #0x5c8]
L0109  ldr      x1, [x8]
L0110  bl       ext_0005
L0111  ldr      w8, [x20, #0x28]
L0112  cmp      w8, #1
L0113  b.lt     L0153
L0114  adrp     x24, ext_0001
L0115  adrp     x25, ext_0001
L0116  adrp     x26, ext_0001
L0117  ldr      x24, [x24, #0x768]
L0118  ldr      x25, [x25, #0x778]
L0119  ldr      x26, [x26, #0x770]
L0120  mov      x23, xzr
L0121  ldr      x0, [x24]
L0122  bl       ext_0006
L0123  mov      x1, xzr
L0124  mov      x21, x0
L0125  bl       ext_0011
L0126  str      x21, [sp, #8]
L0127  ldr      x8, [x20, #0x30]
L0128  cbz      x8, L0201
L0129  ldr      w9, [x8, #0x18]
L0130  cmp      x23, x9
L0131  b.hs     L0202
L0132  ldr      x0, [x22]
L0133  add      x8, x8, x23, lsl #3
L0134  ldr      x21, [x8, #0x20]
L0135  ldr      w9, [x0, #0xe0]
L0136  cbnz     w9, L0138
L0137  bl       ext_0008
L0138  ldr      x2, [x25]
L0139  add      x1, sp, #8
L0140  mov      x0, x21
L0141  bl       ext_0009
L0142  ldr      x2, [sp, #8]
L0143  cbz      x2, L0201
L0144  ldr      x0, [x19, #0x58]
L0145  cbz      x0, L0201
L0146  ldr      w1, [x2, #0x10]
L0147  ldr      x3, [x26]
L0148  bl       ext_0010
L0149  ldrsw    x8, [x20, #0x28]
L0150  add      x23, x23, #1
L0151  cmp      x23, x8
L0152  b.lt     L0121
L0153  adrp     x21, ext_0004
L0154  adrp     x20, ext_0003
L0155  ldr      x21, [x21, #0x5e0]
L0156  ldr      x20, [x20, #0x2a8]
L0157  mov      x0, x19
L0158  bl       AnniversaryActDataMgr::UpdateFlipTaskRedNote@M12793
L0159  mov      x0, x19
L0160  bl       AnniversaryActDataMgr::UpdateFlipAwardRedNote@M12794
L0161  ldr      x0, [x21]
L0162  ldr      w8, [x0, #0xe0]
L0163  cbnz     w8, L0165
L0164  bl       ext_0008
L0165  ldr      x0, [x20]
L0166  bl       ext_0012
L0167  cbz      x0, L0201
L0168  adrp     x10, ext_0003
L0169  ldr      x8, [x0]
L0170  ldr      x10, [x10, #0x2c0]
L0171  mov      x19, x0
L0172  ldrh     w9, [x8, #0x12e]
L0173  ldr      x1, [x10]
L0174  cbz      x9, L0183
L0175  ldr      x10, [x8, #0xb0]
L0176  add      x10, x10, #8
L0177  ldur     x11, [x10, #-8]
L0178  cmp      x11, x1
L0179  b.eq     L0187
L0180  subs     x9, x9, #1
L0181  add      x10, x10, #0x10
L0182  b.ne     L0177
L0183  mov      w2, #1
L0184  mov      x0, x19
L0185  bl       ext_0013
L0186  b        L0191
L0187  ldr      w9, [x10]
L0188  add      w9, w9, #1
L0189  add      x8, x8, w9, sxtw #4
L0190  add      x0, x8, #0x138
L0191  ldp      x8, x1, [x0]
L0192  mov      x0, x19
L0193  blr      x8
L0194  ldp      x19, x30, [sp, #0x50]
L0195  ldp      x21, x20, [sp, #0x40]
L0196  ldp      x23, x22, [sp, #0x30]
L0197  ldp      x25, x24, [sp, #0x20]
L0198  ldr      x26, [sp, #0x10]
L0199  add      sp, sp, #0x60
L0200  ret
L0201  bl       ext_0014
L0202  bl       ext_0015

; 12794  C4Game.AnniversaryActDataMgr::UpdateFlipAwardRedNote
L0000  sub      sp, sp, #0xc0
L0001  stp      x28, x27, [sp, #0x60]
L0002  stp      x26, x25, [sp, #0x70]
L0003  stp      x24, x23, [sp, #0x80]
L0004  stp      x22, x21, [sp, #0x90]
L0005  stp      x20, x19, [sp, #0xa0]
L0006  stp      x29, x30, [sp, #0xb0]
L0007  adrp     x21, ext_0000
L0008  adrp     x20, ext_0001
L0009  ldrb     w8, [x21, #0x6ac]
L0010  ldr      x20, [x20, #0xaf8]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0057
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0xaf8]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0003
L0017  ldr      x0, [x0, #0x760]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0x650]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0004
L0023  ldr      x0, [x0, #0x658]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0004
L0026  ldr      x0, [x0, #0x660]
L0027  bl       ext_0002
L0028  adrp     x0, ext_0005
L0029  ldr      x0, [x0, #0x898]
L0030  bl       ext_0002
L0031  adrp     x0, ext_0005
L0032  ldr      x0, [x0, #0x8a0]
L0033  bl       ext_0002
L0034  adrp     x0, ext_0004
L0035  ldr      x0, [x0, #0x668]
L0036  bl       ext_0002
L0037  adrp     x0, ext_0005
L0038  ldr      x0, [x0, #0x8a8]
L0039  bl       ext_0002
L0040  adrp     x0, ext_0004
L0041  ldr      x0, [x0, #0x670]
L0042  bl       ext_0002
L0043  adrp     x0, ext_0005
L0044  ldr      x0, [x0, #0x8b8]
L0045  bl       ext_0002
L0046  adrp     x0, ext_0004
L0047  ldr      x0, [x0, #0x678]
L0048  bl       ext_0002
L0049  adrp     x0, ext_0001
L0050  ldr      x0, [x0, #0xb30]
L0051  bl       ext_0002
L0052  adrp     x0, ext_0001
L0053  ldr      x0, [x0, #0xb38]
L0054  bl       ext_0002
L0055  mov      w8, #1
L0056  strb     w8, [x21, #0x6ac]
L0057  ldr      x0, [x20]
L0058  stp      xzr, xzr, [sp, #0x48]
L0059  str      xzr, [sp, #0x40]
L0060  stp      xzr, xzr, [sp, #0x28]
L0061  str      xzr, [sp, #0x20]
L0062  bl       ext_0006
L0063  cbz      x0, L0291
L0064  adrp     x20, ext_0001
L0065  ldr      x20, [x20, #0xb30]
L0066  mov      w1, #0x1ea
L0067  mov      x2, xzr
L0068  bl       RedNoteMgr::GetRedNoteItem@M19514
L0069  ldr      x8, [x20]
L0070  mov      x26, x0
L0071  mov      x0, x8
L0072  bl       ext_0007
L0073  cbz      x0, L0291
L0074  ldr      w1, [x19, #0x60]
L0075  mov      x2, xzr
L0076  bl       ActivityDataMgr::GetActTaskGroupCfgByActId@M2728
L0077  cbz      x0, L0257
L0078  adrp     x8, ext_0005
L0079  ldr      x8, [x8, #0x8b8]
L0080  adrp     x27, ext_0004
L0081  adrp     x28, ext_0004
L0082  ldr      x27, [x27, #0x650]
L0083  ldr      x28, [x28, #0x658]
L0084  ldr      x1, [x8]
L0085  adrp     x24, ext_0004
L0086  ldr      x24, [x24, #0x668]
L0087  add      x8, sp, #8
L0088  bl       ext_0008
L0089  ldur     q0, [sp, #8]
L0090  ldr      x8, [sp, #0x18]
L0091  str      x26, [sp]
L0092  str      q0, [sp, #0x40]
L0093  str      x8, [sp, #0x50]
L0094  adrp     x8, ext_0005
L0095  ldr      x8, [x8, #0x8a0]
L0096  ldr      x1, [x8]
L0097  add      x0, sp, #0x40
L0098  bl       ext_0009
L0099  tbz      w0, #0, L0252
L0100  ldr      x23, [sp, #0x50]
L0101  cbz      x23, L0283
L0102  cbz      x26, L0284
L0103  adrp     x9, ext_0001
L0104  ldr      w8, [x23, #0x14]
L0105  ldr      x9, [x9, #0xb38]
L0106  add      w1, w8, #0x64
L0107  ldr      x2, [x9]
L0108  mov      x0, x26
L0109  mov      x3, xzr
L0110  bl       RedNoteBaseItem::GetDynamicChild@M19481
L0111  ldr      w8, [x23, #0x18]
L0112  mov      x21, x0
L0113  cmp      w8, #1
L0114  b.eq     L0154
L0115  cmp      w8, #2
L0116  b.ne     L0189
L0117  ldr      x0, [x19, #0x48]
L0118  cbz      x0, L0290
L0119  adrp     x8, ext_0004
L0120  ldr      x8, [x8, #0x678]
L0121  ldr      x1, [x8]
L0122  add      x8, sp, #8
L0123  bl       ext_0008
L0124  ldur     q0, [sp, #8]
L0125  ldr      x8, [sp, #0x18]
L0126  mov      w29, #1
L0127  str      q0, [sp, #0x20]
L0128  str      x8, [sp, #0x30]
L0129  ldr      x1, [x24]
L0130  add      x0, sp, #0x20
L0131  bl       ext_0009
L0132  tbz      w0, #0, L0191
L0133  ldr      x20, [sp, #0x30]
L0134  cbz      x20, L0231
L0135  ldr      x0, [x19, #0x50]
L0136  cbz      x0, L0233
L0137  ldr      w1, [x20, #0x10]
L0138  ldr      x2, [x27]
L0139  bl       ext_0010
L0140  tbz      w0, #0, L0151
L0141  ldr      x0, [x19, #0x50]
L0142  cbz      x0, L0235
L0143  ldr      w1, [x20, #0x10]
L0144  ldr      x2, [x28]
L0145  bl       ext_0011
L0146  cbz      x0, L0237
L0147  ldr      w8, [x0, #0x18]
L0148  cmp      w8, #0
L0149  cset     w8, ne
L0150  b        L0152
L0151  mov      w8, wzr
L0152  and      w29, w8, w29
L0153  b        L0129
L0154  ldr      x29, [x23, #0x28]
L0155  cbz      x29, L0289
L0156  ldr      x8, [x29, #0x18]
L0157  cmp      w8, #1
L0158  b.lt     L0205
L0159  mov      x25, xzr
L0160  and      x8, x8, #0xffffffff
L0161  add      x20, x29, #0x20
L0162  mov      w26, #1
L0163  cmp      x25, w8, uxtw
L0164  b.hs     L0278
L0165  ldr      x0, [x19, #0x50]
L0166  cbz      x0, L0279
L0167  ldr      w22, [x20, x25, lsl #2]
L0168  ldr      x2, [x27]
L0169  mov      w1, w22
L0170  bl       ext_0010
L0171  tbz      w0, #0, L0182
L0172  ldr      x0, [x19, #0x50]
L0173  cbz      x0, L0280
L0174  ldr      x2, [x28]
L0175  mov      w1, w22
L0176  bl       ext_0011
L0177  cbz      x0, L0281
L0178  ldr      w8, [x0, #0x18]
L0179  cmp      w8, #0
L0180  cset     w9, ne
L0181  b        L0183
L0182  mov      w9, wzr
L0183  ldr      w8, [x29, #0x18]
L0184  add      x25, x25, #1
L0185  and      w26, w9, w26
L0186  cmp      x25, w8, sxtw
L0187  b.lt     L0163
L0188  b        L0206
L0189  mov      w20, #1
L0190  b        L0209
L0191  mov      x22, xzr
L0192  mov      w25, #0xa
L0193  adrp     x8, ext_0004
L0194  ldr      x8, [x8, #0x660]
L0195  ldr      x1, [x8]
L0196  add      x0, sp, #0x20
L0197  bl       ext_0012
L0198  cbnz     x22, L0287
L0199  tst      w29, #0xff
L0200  cset     w20, ne
L0201  cbz      w25, L0209
L0202  cmp      w25, #0xa
L0203  b.eq     L0209
L0204  b        L0252
L0205  mov      w26, #1
L0206  cmp      w26, #0
L0207  ldr      x26, [sp]
L0208  cset     w20, ne
L0209  ldr      x0, [x19, #0x58]
L0210  cbz      x0, L0282
L0211  adrp     x8, ext_0003
L0212  ldr      w1, [x23, #0x14]
L0213  ldr      x8, [x8, #0x760]
L0214  ldr      x2, [x8]
L0215  bl       ext_0010
L0216  eor      w8, w0, #1
L0217  and      w8, w20, w8
L0218  tbz      w8, #0, L0225
L0219  cbz      x21, L0286
L0220  mov      w1, #1
L0221  mov      x0, x21
L0222  mov      x2, xzr
L0223  bl       RedNoteBaseItem::set_SelfNote@M19475
L0224  b        L0094
L0225  cbz      x21, L0285
L0226  mov      x0, x21
L0227  mov      w1, wzr
L0228  mov      x2, xzr
L0229  bl       RedNoteBaseItem::set_SelfNote@M19475
L0230  b        L0094
L0231  bl       ext_0013
L0232  b        L0278
L0233  bl       ext_0013
L0234  b        L0278
L0235  bl       ext_0013
L0236  b        L0280
L0237  bl       ext_0013
L0238  b        L0280
L0239  b        L0245
L0240  b        L0245
L0241  b        L0245
L0242  b        L0245
L0243  b        L0245
L0244  b        L0245
L0245  cmp      w1, #1
L0246  b.ne     L0265
L0247  bl       ext_0014
L0248  ldr      x22, [x0]
L0249  bl       ext_0015
L0250  mov      w25, wzr
L0251  b        L0193
L0252  adrp     x8, ext_0005
L0253  ldr      x8, [x8, #0x898]
L0254  add      x0, sp, #0x40
L0255  ldr      x1, [x8]
L0256  bl       ext_0012
L0257  ldp      x29, x30, [sp, #0xb0]
L0258  ldp      x20, x19, [sp, #0xa0]
L0259  ldp      x22, x21, [sp, #0x90]
L0260  ldp      x24, x23, [sp, #0x80]
L0261  ldp      x26, x25, [sp, #0x70]
L0262  ldp      x28, x27, [sp, #0x60]
L0263  add      sp, sp, #0xc0
L0264  ret
L0265  mov      x19, x1
L0266  mov      x20, x0
L0267  mov      x22, xzr
L0268  adrp     x8, ext_0004
L0269  ldr      x8, [x8, #0x660]
L0270  ldr      x1, [x8]
L0271  add      x0, sp, #0x20
L0272  bl       ext_0012
L0273  mov      x0, x20
L0274  mov      x1, x19
L0275  cbz      x22, L0315
L0276  mov      x0, x22
L0277  bl       ext_0016
L0278  bl       ext_0017
L0279  bl       ext_0013
L0280  bl       ext_0013
L0281  bl       ext_0013
L0282  bl       ext_0013
L0283  bl       ext_0013
L0284  bl       ext_0013
L0285  bl       ext_0013
L0286  bl       ext_0013
L0287  mov      x0, x22
L0288  bl       ext_0016
L0289  bl       ext_0013
L0290  bl       ext_0013
L0291  bl       ext_0013
L0292  b        L0315
L0293  b        L0315
L0294  b        L0315
L0295  b        L0315
L0296  b        L0315
L0297  b        L0315
L0298  b        L0315
L0299  b        L0315
L0300  b        L0315
L0301  b        L0315
L0302  b        L0315
L0303  b        L0315
L0304  mov      x19, x1
L0305  mov      x20, x0
L0306  b        L0268
L0307  b        L0315
L0308  b        L0315
L0309  b        L0315
L0310  b        L0315
L0311  b        L0315
L0312  b        L0315
L0313  b        L0315
L0314  b        L0315
L0315  cmp      w1, #1
L0316  b.ne     L0328
L0317  bl       ext_0014
L0318  ldr      x19, [x0]
L0319  bl       ext_0015
L0320  adrp     x8, ext_0005
L0321  ldr      x8, [x8, #0x898]
L0322  add      x0, sp, #0x40
L0323  ldr      x1, [x8]
L0324  bl       ext_0012
L0325  cbz      x19, L0257
L0326  mov      x0, x19
L0327  bl       ext_0016
L0328  mov      x20, x0
L0329  mov      x19, xzr
L0330  b        L0332
L0331  mov      x20, x0
L0332  adrp     x8, ext_0005
L0333  ldr      x8, [x8, #0x898]
L0334  ldr      x1, [x8]
L0335  add      x0, sp, #0x40
L0336  bl       ext_0012
L0337  cbnz     x19, L0340
L0338  mov      x0, x20
L0339  bl       ext_0018
L0340  mov      x0, x19
L0341  bl       ext_0016
L0342  bl       ext_0019

; 12795  C4Game.AnniversaryActDataMgr::CanGetFlipAward
L0000  sub      sp, sp, #0xc0
L0001  stp      x28, x27, [sp, #0x60]
L0002  stp      x26, x25, [sp, #0x70]
L0003  stp      x24, x23, [sp, #0x80]
L0004  stp      x22, x21, [sp, #0x90]
L0005  stp      x20, x19, [sp, #0xa0]
L0006  stp      x29, x30, [sp, #0xb0]
L0007  adrp     x22, ext_0000
L0008  adrp     x21, ext_0001
L0009  ldrb     w8, [x22, #0x6ad]
L0010  ldr      x21, [x21, #0xb30]
L0011  mov      w20, w1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0052
L0014  adrp     x0, ext_0002
L0015  ldr      x0, [x0, #0x760]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x650]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0004
L0021  ldr      x0, [x0, #0x658]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0004
L0024  ldr      x0, [x0, #0x660]
L0025  bl       ext_0003
L0026  adrp     x0, ext_0005
L0027  ldr      x0, [x0, #0x898]
L0028  bl       ext_0003
L0029  adrp     x0, ext_0005
L0030  ldr      x0, [x0, #0x8a0]
L0031  bl       ext_0003
L0032  adrp     x0, ext_0004
L0033  ldr      x0, [x0, #0x668]
L0034  bl       ext_0003
L0035  adrp     x0, ext_0005
L0036  ldr      x0, [x0, #0x8a8]
L0037  bl       ext_0003
L0038  adrp     x0, ext_0004
L0039  ldr      x0, [x0, #0x670]
L0040  bl       ext_0003
L0041  adrp     x0, ext_0005
L0042  ldr      x0, [x0, #0x8b8]
L0043  bl       ext_0003
L0044  adrp     x0, ext_0004
L0045  ldr      x0, [x0, #0x678]
L0046  bl       ext_0003
L0047  adrp     x0, ext_0001
L0048  ldr      x0, [x0, #0xb30]
L0049  bl       ext_0003
L0050  mov      w8, #1
L0051  strb     w8, [x22, #0x6ad]
L0052  ldr      x0, [x21]
L0053  stp      xzr, xzr, [sp, #0x48]
L0054  str      xzr, [sp, #0x40]
L0055  stp      xzr, xzr, [sp, #0x28]
L0056  str      xzr, [sp, #0x20]
L0057  bl       ext_0006
L0058  cbz      x0, L0205
L0059  ldr      w1, [x19, #0x60]
L0060  mov      x2, xzr
L0061  bl       ActivityDataMgr::GetActTaskGroupCfgByActId@M2728
L0062  cbz      x0, L0205
L0063  adrp     x8, ext_0005
L0064  ldr      x8, [x8, #0x8b8]
L0065  adrp     x21, ext_0005
L0066  adrp     x25, ext_0004
L0067  adrp     x26, ext_0004
L0068  adrp     x22, ext_0002
L0069  adrp     x28, ext_0004
L0070  ldr      x21, [x21, #0x8a0]
L0071  ldr      x25, [x25, #0x650]
L0072  ldr      x26, [x26, #0x658]
L0073  ldr      x22, [x22, #0x760]
L0074  ldr      x28, [x28, #0x678]
L0075  ldr      x1, [x8]
L0076  adrp     x27, ext_0004
L0077  adrp     x24, ext_0004
L0078  adrp     x29, ext_0005
L0079  ldr      x27, [x27, #0x668]
L0080  ldr      x24, [x24, #0x660]
L0081  ldr      x29, [x29, #0x898]
L0082  add      x8, sp, #8
L0083  bl       ext_0007
L0084  ldur     q0, [sp, #8]
L0085  ldr      x8, [sp, #0x18]
L0086  mov      x23, xzr
L0087  str      q0, [sp, #0x40]
L0088  str      x8, [sp, #0x50]
L0089  ldr      x1, [x21]
L0090  add      x0, sp, #0x40
L0091  bl       ext_0008
L0092  tbz      w0, #0, L0099
L0093  ldr      x8, [sp, #0x50]
L0094  cbz      x8, L0203
L0095  ldr      w9, [x8, #0x14]
L0096  cmp      w9, w20
L0097  csel     x23, x8, x23, eq
L0098  b        L0089
L0099  ldr      x1, [x29]
L0100  add      x0, sp, #0x40
L0101  bl       ext_0009
L0102  cbz      x23, L0144
L0103  ldr      w8, [x23, #0x18]
L0104  cmp      w8, #2
L0105  b.eq     L0148
L0106  cmp      w8, #1
L0107  b.ne     L0146
L0108  ldr      x21, [x23, #0x28]
L0109  cbz      x21, L0205
L0110  ldr      x8, [x21, #0x18]
L0111  cmp      w8, #1
L0112  b.lt     L0146
L0113  mov      x24, xzr
L0114  and      x8, x8, #0xffffffff
L0115  add      x27, x21, #0x20
L0116  mov      w28, #1
L0117  cmp      x24, w8, uxtw
L0118  b.hs     L0208
L0119  ldr      x0, [x19, #0x50]
L0120  cbz      x0, L0205
L0121  ldr      w20, [x27, x24, lsl #2]
L0122  ldr      x2, [x25]
L0123  mov      w1, w20
L0124  bl       ext_0010
L0125  tbz      w0, #0, L0136
L0126  ldr      x0, [x19, #0x50]
L0127  cbz      x0, L0205
L0128  ldr      x2, [x26]
L0129  mov      w1, w20
L0130  bl       ext_0011
L0131  cbz      x0, L0205
L0132  ldr      w8, [x0, #0x18]
L0133  cmp      w8, #0
L0134  cset     w9, ne
L0135  b        L0137
L0136  mov      w9, wzr
L0137  ldr      w8, [x21, #0x18]
L0138  add      x24, x24, #1
L0139  and      w28, w9, w28
L0140  cmp      x24, w8, sxtw
L0141  b.lt     L0117
L0142  cmp      w28, #0
L0143  b        L0187
L0144  mov      w0, wzr
L0145  b        L0195
L0146  mov      w20, #1
L0147  b        L0188
L0148  ldr      x0, [x19, #0x48]
L0149  cbz      x0, L0205
L0150  ldr      x1, [x28]
L0151  add      x8, sp, #8
L0152  bl       ext_0007
L0153  ldur     q0, [sp, #8]
L0154  ldr      x8, [sp, #0x18]
L0155  mov      w28, #1
L0156  str      q0, [sp, #0x20]
L0157  str      x8, [sp, #0x30]
L0158  ldr      x1, [x27]
L0159  add      x0, sp, #0x20
L0160  bl       ext_0008
L0161  tbz      w0, #0, L0183
L0162  ldr      x20, [sp, #0x30]
L0163  cbz      x20, L0206
L0164  ldr      x0, [x19, #0x50]
L0165  cbz      x0, L0207
L0166  ldr      w1, [x20, #0x10]
L0167  ldr      x2, [x25]
L0168  bl       ext_0010
L0169  tbz      w0, #0, L0180
L0170  ldr      x0, [x19, #0x50]
L0171  cbz      x0, L0209
L0172  ldr      w1, [x20, #0x10]
L0173  ldr      x2, [x26]
L0174  bl       ext_0011
L0175  cbz      x0, L0210
L0176  ldr      w8, [x0, #0x18]
L0177  cmp      w8, #0
L0178  cset     w8, ne
L0179  b        L0181
L0180  mov      w8, wzr
L0181  and      w28, w8, w28
L0182  b        L0158
L0183  ldr      x1, [x24]
L0184  add      x0, sp, #0x20
L0185  bl       ext_0009
L0186  tst      w28, #0xff
L0187  cset     w20, ne
L0188  ldr      x0, [x19, #0x58]
L0189  cbz      x0, L0205
L0190  ldr      w1, [x23, #0x14]
L0191  ldr      x2, [x22]
L0192  bl       ext_0010
L0193  eor      w8, w0, #1
L0194  and      w0, w20, w8
L0195  ldp      x29, x30, [sp, #0xb0]
L0196  ldp      x20, x19, [sp, #0xa0]
L0197  ldp      x22, x21, [sp, #0x90]
L0198  ldp      x24, x23, [sp, #0x80]
L0199  ldp      x26, x25, [sp, #0x70]
L0200  ldp      x28, x27, [sp, #0x60]
L0201  add      sp, sp, #0xc0
L0202  ret
L0203  mov      x20, x29
L0204  bl       ext_0012
L0205  bl       ext_0012
L0206  bl       ext_0012
L0207  bl       ext_0012
L0208  bl       ext_0013
L0209  bl       ext_0012
L0210  bl       ext_0012
L0211  b        L0218
L0212  b        L0218
L0213  b        L0218
L0214  b        L0218
L0215  b        L0240
L0216  b        L0218
L0217  b        L0218
L0218  mov      x29, x0
L0219  cmp      w1, #1
L0220  b.ne     L0230
L0221  mov      x0, x29
L0222  bl       ext_0014
L0223  ldr      x21, [x0]
L0224  bl       ext_0015
L0225  ldr      x1, [x24]
L0226  add      x0, sp, #0x20
L0227  bl       ext_0009
L0228  cbz      x21, L0186
L0229  b        L0251
L0230  mov      x21, xzr
L0231  b        L0233
L0232  mov      x29, x0
L0233  ldr      x1, [x24]
L0234  add      x0, sp, #0x20
L0235  bl       ext_0009
L0236  cbz      x21, L0260
L0237  mov      x0, x21
L0238  bl       ext_0016
L0239  mov      x20, x29
L0240  mov      x29, x0
L0241  cmp      w1, #1
L0242  b.ne     L0253
L0243  mov      x0, x29
L0244  bl       ext_0014
L0245  ldr      x21, [x0]
L0246  bl       ext_0015
L0247  ldr      x1, [x20]
L0248  add      x0, sp, #0x40
L0249  bl       ext_0009
L0250  cbz      x21, L0102
L0251  mov      x0, x21
L0252  bl       ext_0016
L0253  mov      x21, xzr
L0254  b        L0256
L0255  mov      x29, x0
L0256  ldr      x1, [x20]
L0257  add      x0, sp, #0x40
L0258  bl       ext_0009
L0259  cbnz     x21, L0262
L0260  mov      x0, x29
L0261  bl       ext_0017
L0262  mov      x0, x21
L0263  bl       ext_0016
L0264  bl       ext_0018
