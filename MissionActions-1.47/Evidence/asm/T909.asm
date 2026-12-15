; 8790  C4Game.MissionDataMgr::UpdateMissionData
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_0000
L0007  ldrb     w8, [x21, #0xb61]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0037
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xc20]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0x848]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x5e0]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0003
L0021  ldr      x0, [x0, #0x850]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0003
L0024  ldr      x0, [x0, #0xc38]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0003
L0027  ldr      x0, [x0, #0xc40]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0005
L0030  ldr      x0, [x0, #0x408]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0004
L0033  ldr      x0, [x0, #0xe28]
L0034  bl       ext_0002
L0035  mov      w8, #1
L0036  strb     w8, [x21, #0xb61]
L0037  stp      xzr, xzr, [sp]
L0038  cbz      x20, L0225
L0039  ldrb     w8, [x20, #0x14]
L0040  adrp     x22, ext_0001
L0041  adrp     x23, ext_0003
L0042  adrp     x24, ext_0004
L0043  adrp     x25, ext_0005
L0044  ldr      x22, [x22, #0xc20]
L0045  ldr      x23, [x23, #0xc38]
L0046  ldr      x24, [x24, #0xe28]
L0047  ldr      x25, [x25, #0x408]
L0048  cmp      w8, #1
L0049  b.ne     L0113
L0050  ldr      x8, [x19, #0x10]
L0051  cbz      x8, L0225
L0052  ldp      w2, w9, [x8, #0x18]
L0053  add      w9, w9, #1
L0054  cmp      w2, #1
L0055  stp      wzr, w9, [x8, #0x18]
L0056  b.lt     L0061
L0057  ldr      x0, [x8, #0x10]
L0058  mov      w1, wzr
L0059  mov      x3, xzr
L0060  bl       ext_0006
L0061  ldr      w8, [x20, #0x18]
L0062  cmp      w8, #1
L0063  b.lt     L0177
L0064  mov      x26, xzr
L0065  ldr      x0, [x22]
L0066  bl       ext_0007
L0067  mov      x1, xzr
L0068  mov      x21, x0
L0069  bl       ext_0008
L0070  str      x21, [sp, #8]
L0071  ldr      x8, [x20, #0x20]
L0072  cbz      x8, L0225
L0073  ldr      w9, [x8, #0x18]
L0074  cmp      x26, x9
L0075  b.hs     L0226
L0076  ldr      x0, [x24]
L0077  add      x8, x8, x26, lsl #3
L0078  ldr      x21, [x8, #0x20]
L0079  ldr      w9, [x0, #0xe0]
L0080  cbnz     w9, L0082
L0081  bl       ext_0009
L0082  ldr      x2, [x25]
L0083  add      x1, sp, #8
L0084  mov      x0, x21
L0085  bl       ext_0010
L0086  ldr      x0, [x19, #0x10]
L0087  cbz      x0, L0225
L0088  ldr      w10, [x0, #0x1c]
L0089  ldr      x1, [sp, #8]
L0090  ldr      x8, [x0, #0x10]
L0091  ldr      x9, [x23]
L0092  add      w10, w10, #1
L0093  str      w10, [x0, #0x1c]
L0094  cbz      x8, L0225
L0095  ldrsw    x10, [x0, #0x18]
L0096  ldr      w11, [x8, #0x18]
L0097  cmp      w10, w11
L0098  b.hs     L0104
L0099  add      w9, w10, #1
L0100  add      x8, x8, x10, lsl #3
L0101  str      w9, [x0, #0x18]
L0102  str      x1, [x8, #0x20]
L0103  b        L0108
L0104  ldr      x8, [x9, #0x20]
L0105  ldr      x8, [x8, #0xc0]
L0106  ldr      x2, [x8, #0x70]
L0107  bl       ext_0011
L0108  ldrsw    x8, [x20, #0x18]
L0109  add      x26, x26, #1
L0110  cmp      x26, x8
L0111  b.lt     L0065
L0112  b        L0177
L0113  ldr      w8, [x20, #0x18]
L0114  cmp      w8, #1
L0115  b.lt     L0177
L0116  mov      w26, #4
L0117  ldr      x8, [x20, #0x20]
L0118  cbz      x8, L0225
L0119  ldr      w9, [x8, #0x18]
L0120  sub      x27, x26, #4
L0121  cmp      w27, w9
L0122  b.hs     L0226
L0123  ldr      x8, [x8, x26, lsl #3]
L0124  cbz      x8, L0225
L0125  ldr      w1, [x8, #0x10]
L0126  mov      x0, x19
L0127  bl       MissionDataMgr::GetDailyMissionEntry@M8792
L0128  str      x0, [sp]
L0129  cbnz     x0, L0158
L0130  ldr      x0, [x22]
L0131  bl       ext_0007
L0132  mov      x1, xzr
L0133  mov      x21, x0
L0134  bl       ext_0008
L0135  str      x21, [sp]
L0136  ldr      x0, [x19, #0x10]
L0137  cbz      x0, L0225
L0138  ldr      w10, [x0, #0x1c]
L0139  ldr      x8, [x0, #0x10]
L0140  ldr      x9, [x23]
L0141  add      w10, w10, #1
L0142  str      w10, [x0, #0x1c]
L0143  cbz      x8, L0225
L0144  ldrsw    x10, [x0, #0x18]
L0145  ldr      w11, [x8, #0x18]
L0146  cmp      w10, w11
L0147  b.hs     L0153
L0148  add      w9, w10, #1
L0149  add      x8, x8, x10, lsl #3
L0150  str      w9, [x0, #0x18]
L0151  str      x21, [x8, #0x20]
L0152  b        L0158
L0153  ldr      x8, [x9, #0x20]
L0154  mov      x1, x21
L0155  ldr      x8, [x8, #0xc0]
L0156  ldr      x2, [x8, #0x70]
L0157  bl       ext_0011
L0158  ldr      x8, [x20, #0x20]
L0159  cbz      x8, L0225
L0160  ldr      w9, [x8, #0x18]
L0161  cmp      w27, w9
L0162  b.hs     L0226
L0163  ldr      x0, [x24]
L0164  ldr      x21, [x8, x26, lsl #3]
L0165  ldr      w9, [x0, #0xe0]
L0166  cbnz     w9, L0168
L0167  bl       ext_0009
L0168  ldr      x2, [x25]
L0169  mov      x1, sp
L0170  mov      x0, x21
L0171  bl       ext_0010
L0172  ldr      w8, [x20, #0x18]
L0173  add      x26, x26, #1
L0174  sub      w9, w26, #4
L0175  cmp      w9, w8
L0176  b.lt     L0117
L0177  ldr      x1, [x19, #0x10]
L0178  adrp     x21, ext_0004
L0179  adrp     x20, ext_0003
L0180  ldr      x21, [x21, #0x5e0]
L0181  ldr      x20, [x20, #0x848]
L0182  bl       MissionDataMgr::SortByCanGet@M8791
L0183  mov      x0, x19
L0184  bl       MissionDataMgr::CheckDailyMissionRedPoint@M8796
L0185  ldr      x0, [x21]
L0186  ldr      w8, [x0, #0xe0]
L0187  cbnz     w8, L0189
L0188  bl       ext_0009
L0189  ldr      x0, [x20]
L0190  bl       ext_0012
L0191  cbz      x0, L0225
L0192  adrp     x10, ext_0003
L0193  ldr      x8, [x0]
L0194  ldr      x10, [x10, #0x850]
L0195  mov      x19, x0
L0196  ldrh     w9, [x8, #0x12e]
L0197  ldr      x1, [x10]
L0198  cbz      x9, L0207
L0199  ldr      x10, [x8, #0xb0]
L0200  add      x10, x10, #8
L0201  ldur     x11, [x10, #-8]
L0202  cmp      x11, x1
L0203  b.eq     L0211
L0204  subs     x9, x9, #1
L0205  add      x10, x10, #0x10
L0206  b.ne     L0201
L0207  mov      w2, #1
L0208  mov      x0, x19
L0209  bl       ext_0013
L0210  b        L0215
L0211  ldr      w9, [x10]
L0212  add      w9, w9, #1
L0213  add      x8, x8, w9, sxtw #4
L0214  add      x0, x8, #0x138
L0215  ldp      x8, x1, [x0]
L0216  mov      x0, x19
L0217  blr      x8
L0218  ldp      x19, x30, [sp, #0x50]
L0219  ldp      x21, x20, [sp, #0x40]
L0220  ldp      x23, x22, [sp, #0x30]
L0221  ldp      x25, x24, [sp, #0x20]
L0222  ldp      x27, x26, [sp, #0x10]
L0223  add      sp, sp, #0x60
L0224  ret
L0225  bl       ext_0014
L0226  bl       ext_0015

; 8793  C4Game.MissionDataMgr::UpdateMissionActiveData
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_0000
L0007  ldrb     w8, [x21, #0xb64]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0037
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x430]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0x848]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x5e0]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0003
L0021  ldr      x0, [x0, #0x850]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0001
L0024  ldr      x0, [x0, #0x438]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0001
L0027  ldr      x0, [x0, #0x400]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0001
L0030  ldr      x0, [x0, #0x440]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0004
L0033  ldr      x0, [x0, #0xe28]
L0034  bl       ext_0002
L0035  mov      w8, #1
L0036  strb     w8, [x21, #0xb64]
L0037  str      xzr, [sp, #8]
L0038  cbz      x20, L0158
L0039  ldr      w9, [x20, #0x10]
L0040  ldr      x8, [x19, #0x20]
L0041  str      w9, [x19, #0x18]
L0042  cbz      x8, L0158
L0043  ldp      w2, w9, [x8, #0x18]
L0044  add      w9, w9, #1
L0045  cmp      w2, #1
L0046  stp      wzr, w9, [x8, #0x18]
L0047  b.lt     L0052
L0048  ldr      x0, [x8, #0x10]
L0049  mov      w1, wzr
L0050  mov      x3, xzr
L0051  bl       ext_0005
L0052  ldr      w8, [x20, #0x14]
L0053  cbz      w8, L0112
L0054  adrp     x23, ext_0001
L0055  adrp     x24, ext_0004
L0056  adrp     x26, ext_0001
L0057  adrp     x27, ext_0001
L0058  ldr      x23, [x23, #0x430]
L0059  ldr      x24, [x24, #0xe28]
L0060  ldr      x26, [x26, #0x440]
L0061  ldr      x27, [x27, #0x438]
L0062  mov      x25, xzr
L0063  ldr      x8, [x20, #0x18]
L0064  cbz      x8, L0158
L0065  ldr      w9, [x8, #0x18]
L0066  cmp      w25, w9
L0067  b.hs     L0159
L0068  add      x8, x8, x25, lsl #3
L0069  ldr      x21, [x8, #0x20]
L0070  cbz      x21, L0107
L0071  ldr      x0, [x23]
L0072  bl       ext_0006
L0073  mov      x1, xzr
L0074  mov      x22, x0
L0075  bl       ext_0007
L0076  ldr      x0, [x24]
L0077  str      x22, [sp, #8]
L0078  ldr      w8, [x0, #0xe0]
L0079  cbnz     w8, L0081
L0080  bl       ext_0008
L0081  ldr      x2, [x26]
L0082  add      x1, sp, #8
L0083  mov      x0, x21
L0084  bl       ext_0009
L0085  ldr      x0, [x19, #0x20]
L0086  cbz      x0, L0158
L0087  ldr      w10, [x0, #0x1c]
L0088  ldr      x1, [sp, #8]
L0089  ldr      x8, [x0, #0x10]
L0090  ldr      x9, [x27]
L0091  add      w10, w10, #1
L0092  str      w10, [x0, #0x1c]
L0093  cbz      x8, L0158
L0094  ldrsw    x10, [x0, #0x18]
L0095  ldr      w11, [x8, #0x18]
L0096  cmp      w10, w11
L0097  b.hs     L0103
L0098  add      w9, w10, #1
L0099  add      x8, x8, x10, lsl #3
L0100  str      w9, [x0, #0x18]
L0101  str      x1, [x8, #0x20]
L0102  b        L0107
L0103  ldr      x8, [x9, #0x20]
L0104  ldr      x8, [x8, #0xc0]
L0105  ldr      x2, [x8, #0x70]
L0106  bl       ext_0010
L0107  ldr      w8, [x20, #0x14]
L0108  add      w9, w25, #1
L0109  sxtw     x25, w9
L0110  cmp      x25, x8
L0111  b.lt     L0063
L0112  adrp     x21, ext_0004
L0113  adrp     x20, ext_0003
L0114  ldr      x21, [x21, #0x5e0]
L0115  ldr      x20, [x20, #0x848]
L0116  mov      x0, x19
L0117  bl       MissionDataMgr::CheckDailyMissionRedPoint@M8796
L0118  ldr      x0, [x21]
L0119  ldr      w8, [x0, #0xe0]
L0120  cbnz     w8, L0122
L0121  bl       ext_0008
L0122  ldr      x0, [x20]
L0123  bl       ext_0011
L0124  cbz      x0, L0158
L0125  adrp     x10, ext_0003
L0126  ldr      x8, [x0]
L0127  ldr      x10, [x10, #0x850]
L0128  mov      x19, x0
L0129  ldrh     w9, [x8, #0x12e]
L0130  ldr      x1, [x10]
L0131  cbz      x9, L0140
L0132  ldr      x10, [x8, #0xb0]
L0133  add      x10, x10, #8
L0134  ldur     x11, [x10, #-8]
L0135  cmp      x11, x1
L0136  b.eq     L0144
L0137  subs     x9, x9, #1
L0138  add      x10, x10, #0x10
L0139  b.ne     L0134
L0140  mov      w2, #1
L0141  mov      x0, x19
L0142  bl       ext_0012
L0143  b        L0148
L0144  ldr      w9, [x10]
L0145  add      w9, w9, #1
L0146  add      x8, x8, w9, sxtw #4
L0147  add      x0, x8, #0x138
L0148  ldp      x8, x1, [x0]
L0149  mov      x0, x19
L0150  blr      x8
L0151  ldp      x19, x30, [sp, #0x50]
L0152  ldp      x21, x20, [sp, #0x40]
L0153  ldp      x23, x22, [sp, #0x30]
L0154  ldp      x25, x24, [sp, #0x20]
L0155  ldp      x27, x26, [sp, #0x10]
L0156  add      sp, sp, #0x60
L0157  ret
L0158  bl       ext_0013
L0159  bl       ext_0014

; 8825  C4Game.MissionDataMgr::UpdateWeeklyMissionData
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_0000
L0007  ldrb     w8, [x21, #0xb78]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0046
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x590]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x598]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x3f0]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0x5a0]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0003
L0024  ldr      x0, [x0, #0x848]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0004
L0027  ldr      x0, [x0, #0x5e0]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0005
L0030  ldr      x0, [x0, #0xc68]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0005
L0033  ldr      x0, [x0, #0xbc0]
L0034  bl       ext_0002
L0035  adrp     x0, ext_0003
L0036  ldr      x0, [x0, #0x850]
L0037  bl       ext_0002
L0038  adrp     x0, ext_0001
L0039  ldr      x0, [x0, #0x5a8]
L0040  bl       ext_0002
L0041  adrp     x0, ext_0004
L0042  ldr      x0, [x0, #0xe28]
L0043  bl       ext_0002
L0044  mov      w8, #1
L0045  strb     w8, [x21, #0xb78]
L0046  str      xzr, [sp, #8]
L0047  cbz      x20, L0197
L0048  ldr      w8, [x20, #0x20]
L0049  str      w8, [x19, #0x48]
L0050  ldr      w8, [x20, #0x10]
L0051  cmp      w8, #1
L0052  b.lt     L0118
L0053  adrp     x22, ext_0001
L0054  adrp     x23, ext_0004
L0055  adrp     x24, ext_0001
L0056  adrp     x25, ext_0001
L0057  adrp     x26, ext_0001
L0058  ldr      x22, [x22, #0x5a0]
L0059  ldr      x23, [x23, #0xe28]
L0060  ldr      x24, [x24, #0x5a8]
L0061  ldr      x25, [x25, #0x590]
L0062  ldr      x26, [x26, #0x598]
L0063  mov      w27, #4
L0064  ldr      x8, [x20, #0x18]
L0065  cbz      x8, L0197
L0066  ldr      w9, [x8, #0x18]
L0067  sub      x28, x27, #4
L0068  cmp      w28, w9
L0069  b.hs     L0198
L0070  ldr      x8, [x8, x27, lsl #3]
L0071  cbz      x8, L0197
L0072  ldr      x0, [x19, #0x38]
L0073  cbz      x0, L0197
L0074  ldr      w1, [x8, #0x10]
L0075  ldr      x3, [x22]
L0076  add      x2, sp, #8
L0077  bl       ext_0006
L0078  tbnz     w0, #0, L0098
L0079  ldr      x0, [x25]
L0080  bl       ext_0007
L0081  mov      x1, xzr
L0082  mov      x21, x0
L0083  bl       ext_0008
L0084  str      x21, [sp, #8]
L0085  ldr      x8, [x20, #0x18]
L0086  cbz      x8, L0197
L0087  ldr      w9, [x8, #0x18]
L0088  cmp      w28, w9
L0089  b.hs     L0198
L0090  ldr      x8, [x8, x27, lsl #3]
L0091  cbz      x8, L0197
L0092  ldr      x0, [x19, #0x38]
L0093  cbz      x0, L0197
L0094  ldr      w1, [x8, #0x10]
L0095  ldr      x3, [x26]
L0096  mov      x2, x21
L0097  bl       ext_0009
L0098  ldr      x8, [x20, #0x18]
L0099  cbz      x8, L0197
L0100  ldr      w9, [x8, #0x18]
L0101  cmp      w28, w9
L0102  b.hs     L0198
L0103  ldr      x0, [x23]
L0104  ldr      x21, [x8, x27, lsl #3]
L0105  ldr      w9, [x0, #0xe0]
L0106  cbnz     w9, L0108
L0107  bl       ext_0010
L0108  ldr      x2, [x24]
L0109  add      x1, sp, #8
L0110  mov      x0, x21
L0111  bl       ext_0011
L0112  ldr      w8, [x20, #0x10]
L0113  add      x27, x27, #1
L0114  sub      w9, w27, #4
L0115  cmp      w9, w8
L0116  b.lt     L0064
L0117  b        L0124
L0118  ldr      x0, [x19, #0x38]
L0119  cbz      x0, L0197
L0120  adrp     x8, ext_0001
L0121  ldr      x8, [x8, #0x3f0]
L0122  ldr      x1, [x8]
L0123  bl       ext_0012
L0124  ldr      x0, [x19, #0x40]
L0125  cbz      x0, L0197
L0126  adrp     x8, ext_0005
L0127  ldr      x8, [x8, #0xbc0]
L0128  ldr      x1, [x8]
L0129  bl       ext_0013
L0130  ldr      w8, [x20, #0x24]
L0131  cbz      w8, L0151
L0132  adrp     x21, ext_0005
L0133  ldr      x21, [x21, #0xc68]
L0134  mov      x22, xzr
L0135  ldr      x8, [x20, #0x28]
L0136  cbz      x8, L0197
L0137  ldr      w9, [x8, #0x18]
L0138  cmp      w22, w9
L0139  b.hs     L0198
L0140  ldr      x0, [x19, #0x40]
L0141  cbz      x0, L0197
L0142  add      x8, x8, x22, lsl #2
L0143  ldr      w1, [x8, #0x20]
L0144  ldr      x2, [x21]
L0145  bl       ext_0014
L0146  ldr      w8, [x20, #0x24]
L0147  add      w9, w22, #1
L0148  sxtw     x22, w9
L0149  cmp      x22, x8
L0150  b.lt     L0135
L0151  adrp     x21, ext_0004
L0152  adrp     x20, ext_0003
L0153  ldr      x21, [x21, #0x5e0]
L0154  ldr      x20, [x20, #0x848]
L0155  mov      x0, x19
L0156  bl       MissionDataMgr::CheckWeeklyMissionRedPoint@M8828
L0157  ldr      x0, [x21]
L0158  ldr      w8, [x0, #0xe0]
L0159  cbnz     w8, L0161
L0160  bl       ext_0010
L0161  ldr      x0, [x20]
L0162  bl       ext_0015
L0163  cbz      x0, L0197
L0164  adrp     x10, ext_0003
L0165  ldr      x8, [x0]
L0166  ldr      x10, [x10, #0x850]
L0167  mov      x19, x0
L0168  ldrh     w9, [x8, #0x12e]
L0169  ldr      x1, [x10]
L0170  cbz      x9, L0179
L0171  ldr      x10, [x8, #0xb0]
L0172  add      x10, x10, #8
L0173  ldur     x11, [x10, #-8]
L0174  cmp      x11, x1
L0175  b.eq     L0183
L0176  subs     x9, x9, #1
L0177  add      x10, x10, #0x10
L0178  b.ne     L0173
L0179  mov      w2, #9
L0180  mov      x0, x19
L0181  bl       ext_0016
L0182  b        L0187
L0183  ldr      w9, [x10]
L0184  add      w9, w9, #9
L0185  add      x8, x8, w9, sxtw #4
L0186  add      x0, x8, #0x138
L0187  ldp      x8, x1, [x0]
L0188  mov      x0, x19
L0189  blr      x8
L0190  ldp      x19, x30, [sp, #0x50]
L0191  ldp      x21, x20, [sp, #0x40]
L0192  ldp      x23, x22, [sp, #0x30]
L0193  ldp      x25, x24, [sp, #0x20]
L0194  ldp      x27, x26, [sp, #0x10]
L0195  ldr      x28, [sp], #0x60
L0196  ret
L0197  bl       ext_0017
L0198  bl       ext_0018
