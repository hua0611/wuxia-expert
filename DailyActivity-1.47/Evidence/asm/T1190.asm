; 13102  C4Game.ComingBackDataMgr::get_DailyMissionActiveDegree
L0000  ldr      w0, [x0, #0x48]
L0001  ret

; 13103  C4Game.ComingBackDataMgr::ClearMissionData
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x790]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xf88]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0xf90]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x790]
L0014  ldr      x8, [x19, #0x40]
L0015  cbz      x8, L0042
L0016  ldp      w2, w9, [x8, #0x18]
L0017  add      w9, w9, #1
L0018  cmp      w2, #1
L0019  stp      wzr, w9, [x8, #0x18]
L0020  b.lt     L0025
L0021  ldr      x0, [x8, #0x10]
L0022  mov      w1, wzr
L0023  mov      x3, xzr
L0024  bl       ext_0003
L0025  ldr      x8, [x19, #0x50]
L0026  str      wzr, [x19, #0x48]
L0027  cbz      x8, L0042
L0028  ldp      w2, w9, [x8, #0x18]
L0029  add      w9, w9, #1
L0030  cmp      w2, #1
L0031  stp      wzr, w9, [x8, #0x18]
L0032  b.lt     L0039
L0033  ldr      x0, [x8, #0x10]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      w1, wzr
L0036  mov      x3, xzr
L0037  ldr      x20, [sp], #0x20
L0038  b        ext_0003
L0039  ldp      x19, x30, [sp, #0x10]
L0040  ldr      x20, [sp], #0x20
L0041  ret
L0042  bl       ext_0004

; 13104  C4Game.ComingBackDataMgr::IsQuickGetDailyAward
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x791]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x408]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x440]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x791]
L0014  ldr      x0, [x19, #0x40]
L0015  cbz      x0, L0033
L0016  adrp     x21, ext_0001
L0017  ldr      x21, [x21, #0x440]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0034
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_0003
L0025  cbz      x0, L0033
L0026  ldr      w8, [x0, #0x1c]
L0027  cbz      w8, L0030
L0028  ldrb     w8, [x0, #0x20]
L0029  cbz      w8, L0036
L0030  ldr      x0, [x19, #0x40]
L0031  add      w20, w20, #1
L0032  cbnz     x0, L0019
L0033  bl       ext_0004
L0034  mov      w0, wzr
L0035  b        L0037
L0036  mov      w0, #1
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldp      x21, x20, [sp], #0x20
L0039  ret

; 13105  C4Game.ComingBackDataMgr::UpdateMissionData
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x22, ext_0000
L0007  adrp     x21, ext_0001
L0008  ldrb     w8, [x22, #0x792]
L0009  ldr      x21, [x21, #0xb30]
L0010  mov      x20, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0042
L0013  adrp     x0, ext_0002
L0014  ldr      x0, [x0, #0xff0]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x1d0]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0005
L0020  ldr      x0, [x0, #0x5e0]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0004
L0023  ldr      x0, [x0, #0x1d8]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0002
L0026  ldr      x0, [x0, #0xff8]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0002
L0029  ldr      x0, [x0, #0xf88]
L0030  bl       ext_0003
L0031  adrp     x0, ext_0006
L0032  ldr      x0, [x0]
L0033  bl       ext_0003
L0034  adrp     x0, ext_0005
L0035  ldr      x0, [x0, #0xe28]
L0036  bl       ext_0003
L0037  adrp     x0, ext_0001
L0038  ldr      x0, [x0, #0xb30]
L0039  bl       ext_0003
L0040  mov      w8, #1
L0041  strb     w8, [x22, #0x792]
L0042  ldr      x0, [x21]
L0043  stp      xzr, xzr, [sp]
L0044  bl       ext_0007
L0045  cbz      x20, L0238
L0046  cbz      x0, L0238
L0047  ldr      w1, [x20, #0x10]
L0048  mov      x2, xzr
L0049  bl       ActivityDataMgr::GetActivityTypeById@M2714
L0050  cmp      w0, #0x127
L0051  b.ne     L0231
L0052  ldrb     w8, [x20, #0x18]
L0053  adrp     x22, ext_0002
L0054  adrp     x23, ext_0002
L0055  adrp     x24, ext_0005
L0056  adrp     x25, ext_0006
L0057  ldr      x22, [x22, #0xff0]
L0058  ldr      x23, [x23, #0xff8]
L0059  ldr      x24, [x24, #0xe28]
L0060  ldr      x25, [x25]
L0061  cmp      w8, #1
L0062  b.ne     L0126
L0063  ldr      x8, [x19, #0x40]
L0064  cbz      x8, L0238
L0065  ldp      w2, w9, [x8, #0x18]
L0066  add      w9, w9, #1
L0067  cmp      w2, #1
L0068  stp      wzr, w9, [x8, #0x18]
L0069  b.lt     L0074
L0070  ldr      x0, [x8, #0x10]
L0071  mov      w1, wzr
L0072  mov      x3, xzr
L0073  bl       ext_0008
L0074  ldr      w8, [x20, #0x1c]
L0075  cmp      w8, #1
L0076  b.lt     L0190
L0077  mov      x26, xzr
L0078  ldr      x0, [x22]
L0079  bl       ext_0009
L0080  mov      x1, xzr
L0081  mov      x21, x0
L0082  bl       ext_0010
L0083  str      x21, [sp, #8]
L0084  ldr      x8, [x20, #0x20]
L0085  cbz      x8, L0238
L0086  ldr      w9, [x8, #0x18]
L0087  cmp      x26, x9
L0088  b.hs     L0239
L0089  ldr      x0, [x24]
L0090  add      x8, x8, x26, lsl #3
L0091  ldr      x21, [x8, #0x20]
L0092  ldr      w9, [x0, #0xe0]
L0093  cbnz     w9, L0095
L0094  bl       ext_0011
L0095  ldr      x2, [x25]
L0096  add      x1, sp, #8
L0097  mov      x0, x21
L0098  bl       ext_0012
L0099  ldr      x0, [x19, #0x40]
L0100  cbz      x0, L0238
L0101  ldr      w10, [x0, #0x1c]
L0102  ldr      x1, [sp, #8]
L0103  ldr      x8, [x0, #0x10]
L0104  ldr      x9, [x23]
L0105  add      w10, w10, #1
L0106  str      w10, [x0, #0x1c]
L0107  cbz      x8, L0238
L0108  ldrsw    x10, [x0, #0x18]
L0109  ldr      w11, [x8, #0x18]
L0110  cmp      w10, w11
L0111  b.hs     L0117
L0112  add      w9, w10, #1
L0113  add      x8, x8, x10, lsl #3
L0114  str      w9, [x0, #0x18]
L0115  str      x1, [x8, #0x20]
L0116  b        L0121
L0117  ldr      x8, [x9, #0x20]
L0118  ldr      x8, [x8, #0xc0]
L0119  ldr      x2, [x8, #0x70]
L0120  bl       ext_0013
L0121  ldrsw    x8, [x20, #0x1c]
L0122  add      x26, x26, #1
L0123  cmp      x26, x8
L0124  b.lt     L0078
L0125  b        L0190
L0126  ldr      w8, [x20, #0x1c]
L0127  cmp      w8, #1
L0128  b.lt     L0190
L0129  mov      w26, #4
L0130  ldr      x8, [x20, #0x20]
L0131  cbz      x8, L0238
L0132  ldr      w9, [x8, #0x18]
L0133  sub      x27, x26, #4
L0134  cmp      w27, w9
L0135  b.hs     L0239
L0136  ldr      x8, [x8, x26, lsl #3]
L0137  cbz      x8, L0238
L0138  ldr      w1, [x8, #0x10]
L0139  mov      x0, x19
L0140  bl       ComingBackDataMgr::GetDailyMissionEntry@M13107
L0141  str      x0, [sp]
L0142  cbnz     x0, L0171
L0143  ldr      x0, [x22]
L0144  bl       ext_0009
L0145  mov      x1, xzr
L0146  mov      x21, x0
L0147  bl       ext_0010
L0148  str      x21, [sp]
L0149  ldr      x0, [x19, #0x40]
L0150  cbz      x0, L0238
L0151  ldr      w10, [x0, #0x1c]
L0152  ldr      x8, [x0, #0x10]
L0153  ldr      x9, [x23]
L0154  add      w10, w10, #1
L0155  str      w10, [x0, #0x1c]
L0156  cbz      x8, L0238
L0157  ldrsw    x10, [x0, #0x18]
L0158  ldr      w11, [x8, #0x18]
L0159  cmp      w10, w11
L0160  b.hs     L0166
L0161  add      w9, w10, #1
L0162  add      x8, x8, x10, lsl #3
L0163  str      w9, [x0, #0x18]
L0164  str      x21, [x8, #0x20]
L0165  b        L0171
L0166  ldr      x8, [x9, #0x20]
L0167  mov      x1, x21
L0168  ldr      x8, [x8, #0xc0]
L0169  ldr      x2, [x8, #0x70]
L0170  bl       ext_0013
L0171  ldr      x8, [x20, #0x20]
L0172  cbz      x8, L0238
L0173  ldr      w9, [x8, #0x18]
L0174  cmp      w27, w9
L0175  b.hs     L0239
L0176  ldr      x0, [x24]
L0177  ldr      x21, [x8, x26, lsl #3]
L0178  ldr      w9, [x0, #0xe0]
L0179  cbnz     w9, L0181
L0180  bl       ext_0011
L0181  ldr      x2, [x25]
L0182  mov      x1, sp
L0183  mov      x0, x21
L0184  bl       ext_0012
L0185  ldr      w8, [x20, #0x1c]
L0186  add      x26, x26, #1
L0187  sub      w9, w26, #4
L0188  cmp      w9, w8
L0189  b.lt     L0130
L0190  ldr      x1, [x19, #0x40]
L0191  adrp     x21, ext_0005
L0192  adrp     x20, ext_0004
L0193  ldr      x21, [x21, #0x5e0]
L0194  ldr      x20, [x20, #0x1d0]
L0195  bl       ComingBackDataMgr::SortByCanGet@M13106
L0196  mov      x0, x19
L0197  bl       ComingBackDataMgr::CheckDailyMissionRedPoint@M13111
L0198  ldr      x0, [x21]
L0199  ldr      w8, [x0, #0xe0]
L0200  cbnz     w8, L0202
L0201  bl       ext_0011
L0202  ldr      x0, [x20]
L0203  bl       ext_0014
L0204  cbz      x0, L0238
L0205  adrp     x10, ext_0004
L0206  ldr      x8, [x0]
L0207  ldr      x10, [x10, #0x1d8]
L0208  mov      x19, x0
L0209  ldrh     w9, [x8, #0x12e]
L0210  ldr      x1, [x10]
L0211  cbz      x9, L0220
L0212  ldr      x10, [x8, #0xb0]
L0213  add      x10, x10, #8
L0214  ldur     x11, [x10, #-8]
L0215  cmp      x11, x1
L0216  b.eq     L0224
L0217  subs     x9, x9, #1
L0218  add      x10, x10, #0x10
L0219  b.ne     L0214
L0220  mov      w2, #4
L0221  mov      x0, x19
L0222  bl       ext_0015
L0223  b        L0228
L0224  ldr      w9, [x10]
L0225  add      w9, w9, #4
L0226  add      x8, x8, w9, sxtw #4
L0227  add      x0, x8, #0x138
L0228  ldp      x8, x1, [x0]
L0229  mov      x0, x19
L0230  blr      x8
L0231  ldp      x19, x30, [sp, #0x50]
L0232  ldp      x21, x20, [sp, #0x40]
L0233  ldp      x23, x22, [sp, #0x30]
L0234  ldp      x25, x24, [sp, #0x20]
L0235  ldp      x27, x26, [sp, #0x10]
L0236  add      sp, sp, #0x60
L0237  ret
L0238  bl       ext_0016
L0239  bl       ext_0017

; 13106  C4Game.ComingBackDataMgr::SortByCanGet
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x22, ext_0001
L0005  ldrb     w8, [x20, #0x793]
L0006  ldr      x22, [x22, #0xfd0]
L0007  mov      x19, x1
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_0002
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_0003
L0012  adrp     x0, ext_0002
L0013  ldr      x0, [x0, #0x10]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0002
L0016  ldr      x0, [x0, #0x18]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0xfd0]
L0020  bl       ext_0003
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0x793]
L0023  ldr      x0, [x22]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0028
L0026  bl       ext_0004
L0027  ldr      x0, [x22]
L0028  ldr      x8, [x0, #0xb8]
L0029  ldr      x20, [x8, #0x10]
L0030  cbnz     x20, L0051
L0031  adrp     x23, ext_0002
L0032  adrp     x20, ext_0002
L0033  ldr      w8, [x0, #0xe0]
L0034  ldr      x23, [x23, #8]
L0035  ldr      x20, [x20, #0x18]
L0036  cbnz     w8, L0039
L0037  bl       ext_0004
L0038  ldr      x0, [x22]
L0039  ldr      x8, [x0, #0xb8]
L0040  ldr      x0, [x23]
L0041  ldr      x21, [x8]
L0042  bl       ext_0005
L0043  ldr      x2, [x20]
L0044  mov      x1, x21
L0045  mov      x3, xzr
L0046  mov      x20, x0
L0047  bl       ext_0006
L0048  ldr      x8, [x22]
L0049  ldr      x8, [x8, #0xb8]
L0050  str      x20, [x8, #0x10]
L0051  cbz      x19, L0061
L0052  adrp     x8, ext_0002
L0053  ldr      x8, [x8, #0x10]
L0054  mov      x0, x19
L0055  mov      x1, x20
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldr      x2, [x8]
L0058  ldp      x21, x20, [sp, #0x10]
L0059  ldp      x23, x22, [sp], #0x30
L0060  b        ext_0007
L0061  bl       ext_0008

; 13107  C4Game.ComingBackDataMgr::GetDailyMissionEntry
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x794]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x408]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x440]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x794]
L0016  ldr      x0, [x20, #0x40]
L0017  cbz      x0, L0048
L0018  adrp     x22, ext_0001
L0019  ldr      x22, [x22, #0x440]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0035
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_0003
L0027  cbz      x0, L0048
L0028  ldr      w8, [x0, #0x10]
L0029  cmp      w8, w19
L0030  b.eq     L0040
L0031  ldr      x0, [x20, #0x40]
L0032  add      w21, w21, #1
L0033  cbnz     x0, L0021
L0034  b        L0048
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  mov      x0, xzr
L0038  ldr      x22, [sp], #0x30
L0039  ret
L0040  ldr      x0, [x20, #0x40]
L0041  cbz      x0, L0048
L0042  ldr      x2, [x22]
L0043  mov      w1, w21
L0044  ldp      x19, x30, [sp, #0x20]
L0045  ldp      x21, x20, [sp, #0x10]
L0046  ldr      x22, [sp], #0x30
L0047  b        ext_0003
L0048  bl       ext_0004

; 13108  C4Game.ComingBackDataMgr::UpdateMissionActiveData
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x22, ext_0000
L0007  adrp     x21, ext_0001
L0008  ldrb     w8, [x22, #0x795]
L0009  ldr      x21, [x21, #0xb30]
L0010  mov      x20, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0042
L0013  adrp     x0, ext_0002
L0014  ldr      x0, [x0, #0x20]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x1d0]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0005
L0020  ldr      x0, [x0, #0x5e0]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0004
L0023  ldr      x0, [x0, #0x1d8]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0002
L0026  ldr      x0, [x0, #0x28]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0006
L0029  ldr      x0, [x0, #0xf90]
L0030  bl       ext_0003
L0031  adrp     x0, ext_0002
L0032  ldr      x0, [x0, #0x30]
L0033  bl       ext_0003
L0034  adrp     x0, ext_0005
L0035  ldr      x0, [x0, #0xe28]
L0036  bl       ext_0003
L0037  adrp     x0, ext_0001
L0038  ldr      x0, [x0, #0xb30]
L0039  bl       ext_0003
L0040  mov      w8, #1
L0041  strb     w8, [x22, #0x795]
L0042  ldr      x0, [x21]
L0043  str      xzr, [sp, #8]
L0044  bl       ext_0007
L0045  cbz      x20, L0171
L0046  cbz      x0, L0171
L0047  ldr      w1, [x20, #0x10]
L0048  mov      x2, xzr
L0049  bl       ActivityDataMgr::GetActivityTypeById@M2714
L0050  cmp      w0, #0x127
L0051  b.ne     L0164
L0052  ldr      w9, [x20, #0x14]
L0053  ldr      x8, [x19, #0x50]
L0054  str      w9, [x19, #0x48]
L0055  cbz      x8, L0171
L0056  ldp      w2, w9, [x8, #0x18]
L0057  add      w9, w9, #1
L0058  cmp      w2, #1
L0059  stp      wzr, w9, [x8, #0x18]
L0060  b.lt     L0065
L0061  ldr      x0, [x8, #0x10]
L0062  mov      w1, wzr
L0063  mov      x3, xzr
L0064  bl       ext_0008
L0065  ldr      w8, [x20, #0x18]
L0066  cbz      w8, L0125
L0067  adrp     x23, ext_0002
L0068  adrp     x24, ext_0005
L0069  adrp     x26, ext_0002
L0070  adrp     x27, ext_0002
L0071  ldr      x23, [x23, #0x20]
L0072  ldr      x24, [x24, #0xe28]
L0073  ldr      x26, [x26, #0x30]
L0074  ldr      x27, [x27, #0x28]
L0075  mov      x25, xzr
L0076  ldr      x8, [x20, #0x20]
L0077  cbz      x8, L0171
L0078  ldr      w9, [x8, #0x18]
L0079  cmp      w25, w9
L0080  b.hs     L0172
L0081  add      x8, x8, x25, lsl #3
L0082  ldr      x21, [x8, #0x20]
L0083  cbz      x21, L0120
L0084  ldr      x0, [x23]
L0085  bl       ext_0009
L0086  mov      x1, xzr
L0087  mov      x22, x0
L0088  bl       ext_0010
L0089  ldr      x0, [x24]
L0090  str      x22, [sp, #8]
L0091  ldr      w8, [x0, #0xe0]
L0092  cbnz     w8, L0094
L0093  bl       ext_0011
L0094  ldr      x2, [x26]
L0095  add      x1, sp, #8
L0096  mov      x0, x21
L0097  bl       ext_0012
L0098  ldr      x0, [x19, #0x50]
L0099  cbz      x0, L0171
L0100  ldr      w10, [x0, #0x1c]
L0101  ldr      x1, [sp, #8]
L0102  ldr      x8, [x0, #0x10]
L0103  ldr      x9, [x27]
L0104  add      w10, w10, #1
L0105  str      w10, [x0, #0x1c]
L0106  cbz      x8, L0171
L0107  ldrsw    x10, [x0, #0x18]
L0108  ldr      w11, [x8, #0x18]
L0109  cmp      w10, w11
L0110  b.hs     L0116
L0111  add      w9, w10, #1
L0112  add      x8, x8, x10, lsl #3
L0113  str      w9, [x0, #0x18]
L0114  str      x1, [x8, #0x20]
L0115  b        L0120
L0116  ldr      x8, [x9, #0x20]
L0117  ldr      x8, [x8, #0xc0]
L0118  ldr      x2, [x8, #0x70]
L0119  bl       ext_0013
L0120  ldr      w8, [x20, #0x18]
L0121  add      w9, w25, #1
L0122  sxtw     x25, w9
L0123  cmp      x25, x8
L0124  b.lt     L0076
L0125  adrp     x21, ext_0005
L0126  adrp     x20, ext_0004
L0127  ldr      x21, [x21, #0x5e0]
L0128  ldr      x20, [x20, #0x1d0]
L0129  mov      x0, x19
L0130  bl       ComingBackDataMgr::CheckDailyMissionRedPoint@M13111
L0131  ldr      x0, [x21]
L0132  ldr      w8, [x0, #0xe0]
L0133  cbnz     w8, L0135
L0134  bl       ext_0011
L0135  ldr      x0, [x20]
L0136  bl       ext_0014
L0137  cbz      x0, L0171
L0138  adrp     x10, ext_0004
L0139  ldr      x8, [x0]
L0140  ldr      x10, [x10, #0x1d8]
L0141  mov      x19, x0
L0142  ldrh     w9, [x8, #0x12e]
L0143  ldr      x1, [x10]
L0144  cbz      x9, L0153
L0145  ldr      x10, [x8, #0xb0]
L0146  add      x10, x10, #8
L0147  ldur     x11, [x10, #-8]
L0148  cmp      x11, x1
L0149  b.eq     L0157
L0150  subs     x9, x9, #1
L0151  add      x10, x10, #0x10
L0152  b.ne     L0147
L0153  mov      w2, #4
L0154  mov      x0, x19
L0155  bl       ext_0015
L0156  b        L0161
L0157  ldr      w9, [x10]
L0158  add      w9, w9, #4
L0159  add      x8, x8, w9, sxtw #4
L0160  add      x0, x8, #0x138
L0161  ldp      x8, x1, [x0]
L0162  mov      x0, x19
L0163  blr      x8
L0164  ldp      x19, x30, [sp, #0x50]
L0165  ldp      x21, x20, [sp, #0x40]
L0166  ldp      x23, x22, [sp, #0x30]
L0167  ldp      x25, x24, [sp, #0x20]
L0168  ldp      x27, x26, [sp, #0x10]
L0169  add      sp, sp, #0x60
L0170  ret
L0171  bl       ext_0016
L0172  bl       ext_0017

; 13109  C4Game.ComingBackDataMgr::GetDailyMissionList
L0000  ldr      x0, [x0, #0x40]
L0001  ret

; 13110  C4Game.ComingBackDataMgr::GetDailyMissionActiveDegreeList
L0000  ldr      x0, [x0, #0x50]
L0001  ret

; 13111  C4Game.ComingBackDataMgr::CheckDailyMissionRedPoint
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0x796]
L0006  ldr      x21, [x21, #0x178]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0029
L0009  adrp     x0, ext_0002
L0010  ldr      x0, [x0, #0xaf8]
L0011  bl       ext_0003
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x178]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x408]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x420]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0x428]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0004
L0025  ldr      x0, [x0, #0x440]
L0026  bl       ext_0003
L0027  mov      w8, #1
L0028  strb     w8, [x20, #0x796]
L0029  ldr      x0, [x21]
L0030  bl       ext_0005
L0031  cbz      x0, L0099
L0032  adrp     x21, ext_0002
L0033  ldr      x21, [x21, #0xaf8]
L0034  mov      w1, #0x12d
L0035  mov      w2, wzr
L0036  mov      x3, xzr
L0037  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0038  tbz      w0, #0, L0061
L0039  ldr      x0, [x19, #0x40]
L0040  cbz      x0, L0099
L0041  adrp     x23, ext_0004
L0042  adrp     x22, ext_0004
L0043  ldr      x23, [x23, #0x440]
L0044  ldr      x22, [x22, #0x428]
L0045  mov      w20, wzr
L0046  ldr      w8, [x0, #0x18]
L0047  cmp      w20, w8
L0048  b.ge     L0066
L0049  ldr      x2, [x23]
L0050  mov      w1, w20
L0051  bl       ext_0006
L0052  cbz      x0, L0057
L0053  ldr      w8, [x0, #0x1c]
L0054  cbz      w8, L0057
L0055  ldrb     w8, [x0, #0x20]
L0056  cbz      w8, L0088
L0057  ldr      x0, [x19, #0x40]
L0058  add      w20, w20, #1
L0059  cbnz     x0, L0046
L0060  b        L0099
L0061  ldr      x0, [x21]
L0062  bl       ext_0005
L0063  cbz      x0, L0099
L0064  mov      w19, wzr
L0065  b        L0092
L0066  ldr      x0, [x19, #0x50]
L0067  cbz      x0, L0099
L0068  mov      w20, wzr
L0069  ldr      w8, [x0, #0x18]
L0070  cmp      w20, w8
L0071  b.ge     L0086
L0072  ldr      x2, [x22]
L0073  mov      w1, w20
L0074  bl       ext_0006
L0075  cbz      x0, L0082
L0076  ldr      w8, [x19, #0x48]
L0077  ldr      w9, [x0, #0x10]
L0078  cmp      w8, w9
L0079  b.lo     L0082
L0080  ldrb     w8, [x0, #0x18]
L0081  cbz      w8, L0088
L0082  ldr      x0, [x19, #0x50]
L0083  add      w20, w20, #1
L0084  cbnz     x0, L0069
L0085  b        L0099
L0086  mov      w19, wzr
L0087  b        L0089
L0088  mov      w19, #1
L0089  ldr      x0, [x21]
L0090  bl       ext_0005
L0091  cbz      x0, L0099
L0092  mov      w2, w19
L0093  ldp      x19, x30, [sp, #0x20]
L0094  ldp      x21, x20, [sp, #0x10]
L0095  mov      w1, #0x1f8
L0096  mov      x3, xzr
L0097  ldp      x23, x22, [sp], #0x30
L0098  b        RedNoteMgr::SetNotifyValue@M19515
L0099  bl       ext_0007

; 13112  C4Game.ComingBackDataMgr::UpdateMissionCfg
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_0000
L0005  adrp     x21, ext_0001
L0006  ldrb     w8, [x22, #0x797]
L0007  ldr      x21, [x21, #0xb30]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_0002
L0012  ldr      x0, [x0, #0x38]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0002
L0015  ldr      x0, [x0, #0x40]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0002
L0018  ldr      x0, [x0, #0x48]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0xb30]
L0022  bl       ext_0003
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0x797]
L0025  ldr      x0, [x21]
L0026  str      xzr, [sp, #8]
L0027  bl       ext_0004
L0028  cbz      x19, L0082
L0029  cbz      x0, L0082
L0030  ldr      w1, [x19, #0x10]
L0031  mov      x2, xzr
L0032  bl       ActivityDataMgr::GetActivityTypeById@M2714
L0033  cmp      w0, #0x127
L0034  b.ne     L0077
L0035  ldr      x0, [x20, #0x58]
L0036  cbz      x0, L0082
L0037  adrp     x8, ext_0002
L0038  ldr      x8, [x8, #0x48]
L0039  ldr      x1, [x8]
L0040  bl       ext_0005
L0041  ldr      w8, [x19, #0x20]
L0042  cbz      w8, L0077
L0043  adrp     x22, ext_0002
L0044  adrp     x23, ext_0002
L0045  ldr      x22, [x22, #0x38]
L0046  ldr      x23, [x23, #0x40]
L0047  mov      x24, xzr
L0048  ldr      x0, [x22]
L0049  bl       ext_0006
L0050  mov      x1, xzr
L0051  mov      x21, x0
L0052  bl       ext_0007
L0053  str      x21, [sp, #8]
L0054  ldr      x8, [x19, #0x28]
L0055  cbz      x8, L0082
L0056  ldr      w9, [x8, #0x18]
L0057  cmp      w24, w9
L0058  b.hs     L0083
L0059  add      x8, x8, x24, lsl #3
L0060  ldr      x0, [x8, #0x20]
L0061  cbz      x0, L0082
L0062  add      x1, sp, #8
L0063  mov      x2, xzr
L0064  bl       ext_0008
L0065  ldr      x2, [sp, #8]
L0066  cbz      x2, L0082
L0067  ldr      x0, [x20, #0x58]
L0068  cbz      x0, L0082
L0069  ldr      w1, [x2, #0x14]
L0070  ldr      x3, [x23]
L0071  bl       ext_0009
L0072  ldr      w8, [x19, #0x20]
L0073  add      w9, w24, #1
L0074  sxtw     x24, w9
L0075  cmp      x24, x8
L0076  b.lt     L0048
L0077  ldp      x19, x30, [sp, #0x30]
L0078  ldp      x21, x20, [sp, #0x20]
L0079  ldp      x23, x22, [sp, #0x10]
L0080  ldr      x24, [sp], #0x40
L0081  ret
L0082  bl       ext_0010
L0083  bl       ext_0011

; 13113  C4Game.ComingBackDataMgr::GetDailyMissionCfg
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x798]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x50]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x798]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x58]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0x50]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_0003
L0022  ldr      x8, [sp, #8]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     x0, x8, xzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_0004
