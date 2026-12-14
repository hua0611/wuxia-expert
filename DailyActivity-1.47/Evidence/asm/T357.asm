; 2698  C4Game.ActivityDataMgr::OnActivityOpenConfig
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  ldrb     w8, [x21, #0xca1]
L0007  mov      x20, x2
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0042
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x578]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0x9d0]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0003
L0017  ldr      x0, [x0, #0x5e0]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0003
L0020  ldr      x0, [x0, #0x9d8]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0004
L0023  ldr      x0, [x0, #0xa58]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0x580]
L0027  bl       ext_0002
L0028  adrp     x0, ext_0005
L0029  ldr      x0, [x0, #0x630]
L0030  bl       ext_0002
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0x588]
L0033  bl       ext_0002
L0034  adrp     x0, ext_0001
L0035  ldr      x0, [x0, #0x590]
L0036  bl       ext_0002
L0037  adrp     x0, ext_0003
L0038  ldr      x0, [x0, #0xe28]
L0039  bl       ext_0002
L0040  mov      w8, #1
L0041  strb     w8, [x21, #0xca1]
L0042  str      xzr, [sp, #8]
L0043  ldr      x8, [x19, #0x10]
L0044  cbz      x8, L0202
L0045  ldp      w2, w9, [x8, #0x18]
L0046  add      w9, w9, #1
L0047  cmp      w2, #1
L0048  stp      wzr, w9, [x8, #0x18]
L0049  b.lt     L0054
L0050  ldr      x0, [x8, #0x10]
L0051  mov      w1, wzr
L0052  mov      x3, xzr
L0053  bl       ext_0006
L0054  ldr      x8, [x19, #0x20]
L0055  cbz      x8, L0202
L0056  ldr      w9, [x8, #0x1c]
L0057  adrp     x10, ext_0001
L0058  ldr      x10, [x10, #0x578]
L0059  add      w9, w9, #1
L0060  stp      wzr, w9, [x8, #0x18]
L0061  ldr      x0, [x10]
L0062  bl       ext_0007
L0063  mov      x1, xzr
L0064  mov      x21, x0
L0065  bl       ext_0008
L0066  str      x21, [sp, #8]
L0067  cbz      x20, L0202
L0068  ldr      x8, [x20, #0x18]
L0069  cbz      x8, L0202
L0070  adrp     x9, ext_0003
L0071  ldr      x9, [x9, #0xe28]
L0072  adrp     x21, ext_0001
L0073  ldr      x20, [x8, #0x5c8]
L0074  ldr      x0, [x9]
L0075  ldr      w9, [x0, #0xe0]
L0076  ldr      x21, [x21, #0x590]
L0077  cbnz     w9, L0079
L0078  bl       ext_0009
L0079  ldr      x2, [x21]
L0080  add      x1, sp, #8
L0081  mov      x0, x20
L0082  bl       ext_0010
L0083  ldr      x8, [sp, #8]
L0084  cbz      x8, L0202
L0085  adrp     x23, ext_0001
L0086  adrp     x24, ext_0004
L0087  adrp     x22, ext_0003
L0088  adrp     x21, ext_0003
L0089  adrp     x20, ext_0003
L0090  ldr      x23, [x23, #0x580]
L0091  ldr      x24, [x24, #0xa58]
L0092  ldr      x22, [x22, #0x5e0]
L0093  ldr      x21, [x21, #0x9d0]
L0094  ldr      x20, [x20, #0x9d8]
L0095  mov      w25, #4
L0096  ldr      w9, [x8, #0x10]
L0097  sub      x26, x25, #4
L0098  cmp      w26, w9
L0099  b.ge     L0163
L0100  ldr      x8, [x8, #0x18]
L0101  cbz      x8, L0202
L0102  ldr      w9, [x8, #0x18]
L0103  cmp      w26, w9
L0104  b.hs     L0203
L0105  ldr      x0, [x19, #0x10]
L0106  cbz      x0, L0202
L0107  ldr      w10, [x0, #0x1c]
L0108  ldr      x1, [x8, x25, lsl #3]
L0109  ldr      x8, [x0, #0x10]
L0110  ldr      x9, [x23]
L0111  add      w10, w10, #1
L0112  str      w10, [x0, #0x1c]
L0113  cbz      x8, L0202
L0114  ldrsw    x10, [x0, #0x18]
L0115  ldr      w11, [x8, #0x18]
L0116  cmp      w10, w11
L0117  b.hs     L0123
L0118  add      w9, w10, #1
L0119  add      x8, x8, x10, lsl #3
L0120  str      w9, [x0, #0x18]
L0121  str      x1, [x8, #0x20]
L0122  b        L0127
L0123  ldr      x8, [x9, #0x20]
L0124  ldr      x8, [x8, #0xc0]
L0125  ldr      x2, [x8, #0x70]
L0126  bl       ext_0011
L0127  ldr      x8, [sp, #8]
L0128  cbz      x8, L0202
L0129  ldr      x9, [x8, #0x18]
L0130  cbz      x9, L0202
L0131  ldr      w10, [x9, #0x18]
L0132  cmp      w26, w10
L0133  b.hs     L0203
L0134  ldr      x9, [x9, x25, lsl #3]
L0135  cbz      x9, L0202
L0136  ldr      w1, [x9, #0x28]
L0137  cbz      w1, L0160
L0138  ldr      x0, [x19, #0x20]
L0139  cbz      x0, L0202
L0140  ldr      w11, [x0, #0x1c]
L0141  ldr      x9, [x0, #0x10]
L0142  ldr      x10, [x24]
L0143  add      w11, w11, #1
L0144  str      w11, [x0, #0x1c]
L0145  cbz      x9, L0202
L0146  ldrsw    x11, [x0, #0x18]
L0147  ldr      w12, [x9, #0x18]
L0148  cmp      w11, w12
L0149  b.hs     L0155
L0150  add      w10, w11, #1
L0151  add      x9, x9, x11, lsl #2
L0152  str      w10, [x0, #0x18]
L0153  str      w1, [x9, #0x20]
L0154  b        L0160
L0155  ldr      x8, [x10, #0x20]
L0156  ldr      x8, [x8, #0xc0]
L0157  ldr      x2, [x8, #0x70]
L0158  bl       ext_0012
L0159  ldr      x8, [sp, #8]
L0160  add      x25, x25, #1
L0161  cbnz     x8, L0096
L0162  b        L0202
L0163  mov      x0, x19
L0164  bl       ActivityDataMgr::RefreshPreviewRedNote@M2717
L0165  ldr      x0, [x22]
L0166  ldr      w8, [x0, #0xe0]
L0167  cbnz     w8, L0169
L0168  bl       ext_0009
L0169  ldr      x0, [x21]
L0170  bl       ext_0013
L0171  cbz      x0, L0202
L0172  ldr      x8, [x0]
L0173  ldr      x1, [x20]
L0174  mov      x19, x0
L0175  ldrh     w9, [x8, #0x12e]
L0176  cbz      x9, L0185
L0177  ldr      x10, [x8, #0xb0]
L0178  add      x10, x10, #8
L0179  ldur     x11, [x10, #-8]
L0180  cmp      x11, x1
L0181  b.eq     L0189
L0182  subs     x9, x9, #1
L0183  add      x10, x10, #0x10
L0184  b.ne     L0179
L0185  mov      w2, #0x19
L0186  mov      x0, x19
L0187  bl       ext_0014
L0188  b        L0193
L0189  ldr      w9, [x10]
L0190  add      w9, w9, #0x19
L0191  add      x8, x8, w9, sxtw #4
L0192  add      x0, x8, #0x138
L0193  ldp      x8, x1, [x0]
L0194  mov      x0, x19
L0195  blr      x8
L0196  ldp      x19, x30, [sp, #0x40]
L0197  ldp      x21, x20, [sp, #0x30]
L0198  ldp      x23, x22, [sp, #0x20]
L0199  ldp      x25, x24, [sp, #0x10]
L0200  ldr      x26, [sp], #0x50
L0201  ret
L0202  bl       ext_0015
L0203  bl       ext_0016

; 2699  C4Game.ActivityDataMgr::OnTmpCloseActTypeNotify
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_0000
L0005  adrp     x22, ext_0001
L0006  adrp     x23, ext_0002
L0007  ldrb     w8, [x24, #0xca2]
L0008  ldr      x22, [x22, #0x598]
L0009  ldr      x23, [x23, #0xe08]
L0010  mov      x20, x2
L0011  mov      w21, w1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0040
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x598]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x998]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0004
L0021  ldr      x0, [x0, #0x9d0]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0004
L0024  ldr      x0, [x0, #0x5e0]
L0025  bl       ext_0003
L0026  adrp     x0, ext_0005
L0027  ldr      x0, [x0, #0x6d0]
L0028  bl       ext_0003
L0029  adrp     x0, ext_0006
L0030  ldr      x0, [x0, #0x420]
L0031  bl       ext_0003
L0032  adrp     x0, ext_0004
L0033  ldr      x0, [x0, #0x9d8]
L0034  bl       ext_0003
L0035  adrp     x0, ext_0002
L0036  ldr      x0, [x0, #0xe08]
L0037  bl       ext_0003
L0038  mov      w8, #1
L0039  strb     w8, [x24, #0xca2]
L0040  ldr      x0, [x23]
L0041  adrp     x23, ext_0004
L0042  ldr      x22, [x22]
L0043  ldr      w8, [x0, #0xe0]
L0044  ldr      x23, [x23, #0x998]
L0045  cbnz     w8, L0047
L0046  bl       ext_0007
L0047  mov      x0, x22
L0048  mov      x1, xzr
L0049  bl       ext_0008
L0050  ldr      x8, [x23]
L0051  mov      x22, x0
L0052  ldr      w9, [x8, #0xe0]
L0053  cbnz     w9, L0056
L0054  mov      x0, x8
L0055  bl       ext_0007
L0056  mov      w0, w21
L0057  mov      x1, x20
L0058  mov      x2, x22
L0059  mov      x3, xzr
L0060  bl       DodUtil::CheckHaveError@M2462
L0061  tbz      w0, #0, L0067
L0062  ldp      x19, x30, [sp, #0x30]
L0063  ldp      x21, x20, [sp, #0x20]
L0064  ldp      x23, x22, [sp, #0x10]
L0065  ldr      x24, [sp], #0x40
L0066  ret
L0067  ldr      x0, [x19, #0x18]
L0068  cbz      x0, L0142
L0069  adrp     x8, ext_0006
L0070  ldr      x8, [x8, #0x420]
L0071  ldr      x1, [x8]
L0072  bl       ext_0009
L0073  cbz      x20, L0142
L0074  ldr      x8, [x20, #0x18]
L0075  cbz      x8, L0142
L0076  ldr      x20, [x8, #0x5d0]
L0077  cbz      x20, L0101
L0078  ldr      w8, [x20, #0x10]
L0079  cmp      w8, #1
L0080  b.lt     L0101
L0081  adrp     x22, ext_0005
L0082  ldr      x22, [x22, #0x6d0]
L0083  mov      x21, xzr
L0084  ldr      x8, [x20, #0x18]
L0085  cbz      x8, L0142
L0086  ldr      w9, [x8, #0x18]
L0087  cmp      x21, w9, sxtw
L0088  b.ge     L0101
L0089  cmp      x21, x9
L0090  b.hs     L0143
L0091  ldr      x0, [x19, #0x18]
L0092  cbz      x0, L0142
L0093  add      x8, x8, x21, lsl #2
L0094  ldr      w1, [x8, #0x20]
L0095  ldr      x2, [x22]
L0096  bl       ext_0010
L0097  ldrsw    x8, [x20, #0x10]
L0098  add      x21, x21, #1
L0099  cmp      x21, x8
L0100  b.lt     L0084
L0101  adrp     x8, ext_0004
L0102  ldr      x8, [x8, #0x5e0]
L0103  adrp     x19, ext_0004
L0104  ldr      x0, [x8]
L0105  ldr      w8, [x0, #0xe0]
L0106  ldr      x19, [x19, #0x9d0]
L0107  cbnz     w8, L0109
L0108  bl       ext_0007
L0109  ldr      x0, [x19]
L0110  bl       ext_0011
L0111  cbz      x0, L0142
L0112  adrp     x10, ext_0004
L0113  ldr      x8, [x0]
L0114  ldr      x10, [x10, #0x9d8]
L0115  mov      x19, x0
L0116  ldrh     w9, [x8, #0x12e]
L0117  ldr      x1, [x10]
L0118  cbz      x9, L0127
L0119  ldr      x10, [x8, #0xb0]
L0120  add      x10, x10, #8
L0121  ldur     x11, [x10, #-8]
L0122  cmp      x11, x1
L0123  b.eq     L0131
L0124  subs     x9, x9, #1
L0125  add      x10, x10, #0x10
L0126  b.ne     L0121
L0127  mov      w2, #0x19
L0128  mov      x0, x19
L0129  bl       ext_0012
L0130  b        L0135
L0131  ldr      w9, [x10]
L0132  add      w9, w9, #0x19
L0133  add      x8, x8, w9, sxtw #4
L0134  add      x0, x8, #0x138
L0135  ldp      x2, x1, [x0]
L0136  mov      x0, x19
L0137  ldp      x19, x30, [sp, #0x30]
L0138  ldp      x21, x20, [sp, #0x20]
L0139  ldp      x23, x22, [sp, #0x10]
L0140  ldr      x24, [sp], #0x40
L0141  br       x2
L0142  bl       ext_0013
L0143  bl       ext_0014

; 2700  C4Game.ActivityDataMgr::IsTmpCloseActivityType
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  ldrb     w8, [x21, #0xca3]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x508]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xca3]
L0012  ldr      x0, [x20, #0x18]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_0001
L0015  ldr      x8, [x8, #0x508]
L0016  mov      w1, w19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_0003
L0021  bl       ext_0004

; 2701  C4Game.ActivityDataMgr::IsActivtyOpen
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0xca4]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x728]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x730]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0xff0]
L0017  bl       ext_0002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xca4]
L0020  mov      x0, x20
L0021  mov      w1, w19
L0022  bl       ActivityDataMgr::IsTmpCloseActivityType@M2700
L0023  tbnz     w0, #0, L0057
L0024  ldr      x0, [x20, #0x10]
L0025  cbz      x0, L0045
L0026  adrp     x24, ext_0001
L0027  adrp     x23, ext_0003
L0028  ldr      x24, [x24, #0x730]
L0029  ldr      x23, [x23, #0xff0]
L0030  mov      w22, wzr
L0031  ldr      w8, [x0, #0x18]
L0032  cmp      w22, w8
L0033  b.ge     L0057
L0034  ldr      x2, [x24]
L0035  mov      w1, w22
L0036  bl       ext_0004
L0037  cbz      x0, L0045
L0038  ldr      w8, [x0, #0x14]
L0039  mov      x21, x0
L0040  cmp      w8, w19
L0041  b.eq     L0046
L0042  ldr      x0, [x20, #0x10]
L0043  add      w22, w22, #1
L0044  cbnz     x0, L0031
L0045  bl       ext_0005
L0046  ldr      w8, [x21, #0x18]
L0047  cbz      w8, L0063
L0048  ldr      x0, [x23]
L0049  ldr      w8, [x0, #0xe0]
L0050  cbnz     w8, L0052
L0051  bl       ext_0006
L0052  bl       TimeUtil::GetServerSeconds@M2622
L0053  ldr      w8, [x21, #0x18]
L0054  sxtw     x9, w0
L0055  cmp      x9, x8
L0056  b.ge     L0065
L0057  mov      w0, wzr
L0058  ldp      x19, x30, [sp, #0x30]
L0059  ldp      x21, x20, [sp, #0x20]
L0060  ldp      x23, x22, [sp, #0x10]
L0061  ldr      x24, [sp], #0x40
L0062  ret
L0063  mov      w0, #1
L0064  b        L0058
L0065  ldr      x0, [x23]
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0069
L0068  bl       ext_0006
L0069  bl       TimeUtil::GetServerSeconds@M2622
L0070  ldr      w8, [x21, #0x1c]
L0071  sxtw     x9, w0
L0072  cmp      x9, x8
L0073  cset     w0, le
L0074  b        L0058

; 2702  C4Game.ActivityDataMgr::IsActivityOpenByActivityID
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0xca5]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x728]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x730]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0xff0]
L0017  bl       ext_0002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xca5]
L0020  ldr      x0, [x20, #0x10]
L0021  cbz      x0, L0041
L0022  adrp     x24, ext_0001
L0023  adrp     x23, ext_0003
L0024  ldr      x24, [x24, #0x730]
L0025  ldr      x23, [x23, #0xff0]
L0026  mov      w22, wzr
L0027  ldr      w8, [x0, #0x18]
L0028  cmp      w22, w8
L0029  b.ge     L0057
L0030  ldr      x2, [x24]
L0031  mov      w1, w22
L0032  bl       ext_0004
L0033  cbz      x0, L0041
L0034  ldr      w8, [x0, #0x10]
L0035  mov      x21, x0
L0036  cmp      w8, w19
L0037  b.eq     L0042
L0038  ldr      x0, [x20, #0x10]
L0039  add      w22, w22, #1
L0040  cbnz     x0, L0027
L0041  bl       ext_0005
L0042  ldr      w1, [x21, #0x14]
L0043  mov      x0, x20
L0044  bl       ActivityDataMgr::IsTmpCloseActivityType@M2700
L0045  tbnz     w0, #0, L0057
L0046  ldr      w8, [x21, #0x18]
L0047  cbz      w8, L0063
L0048  ldr      x0, [x23]
L0049  ldr      w8, [x0, #0xe0]
L0050  cbnz     w8, L0052
L0051  bl       ext_0006
L0052  bl       TimeUtil::GetServerSeconds@M2622
L0053  ldr      w8, [x21, #0x18]
L0054  sxtw     x9, w0
L0055  cmp      x9, x8
L0056  b.ge     L0065
L0057  mov      w0, wzr
L0058  ldp      x19, x30, [sp, #0x30]
L0059  ldp      x21, x20, [sp, #0x20]
L0060  ldp      x23, x22, [sp, #0x10]
L0061  ldr      x24, [sp], #0x40
L0062  ret
L0063  mov      w0, #1
L0064  b        L0058
L0065  ldr      x0, [x23]
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0069
L0068  bl       ext_0006
L0069  bl       TimeUtil::GetServerSeconds@M2622
L0070  ldr      w8, [x21, #0x1c]
L0071  sxtw     x9, w0
L0072  cmp      x9, x8
L0073  cset     w0, le
L0074  b        L0058

; 2703  C4Game.ActivityDataMgr::GetActivityEntryByID
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xca6]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x728]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x730]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xca6]
L0016  ldr      x0, [x20, #0x10]
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_0001
L0019  ldr      x22, [x22, #0x730]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0035
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_0003
L0027  cbz      x0, L0034
L0028  ldr      w8, [x0, #0x10]
L0029  cmp      w8, w19
L0030  b.eq     L0036
L0031  ldr      x0, [x20, #0x10]
L0032  add      w21, w21, #1
L0033  cbnz     x0, L0021
L0034  bl       ext_0004
L0035  mov      x0, xzr
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldr      x22, [sp], #0x30
L0039  ret

; 2704  C4Game.ActivityDataMgr::GetActivityEntry
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0xca7]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x728]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x730]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0xff0]
L0017  bl       ext_0002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xca7]
L0020  ldr      x0, [x20, #0x10]
L0021  cbz      x0, L0065
L0022  adrp     x23, ext_0001
L0023  adrp     x24, ext_0003
L0024  ldr      x23, [x23, #0x730]
L0025  ldr      x24, [x24, #0xff0]
L0026  mov      w21, wzr
L0027  ldr      w8, [x0, #0x18]
L0028  cmp      w21, w8
L0029  b.ge     L0066
L0030  ldr      x2, [x23]
L0031  mov      w1, w21
L0032  bl       ext_0004
L0033  cbz      x0, L0065
L0034  ldr      w8, [x0, #0x14]
L0035  mov      x22, x0
L0036  cmp      w8, w19
L0037  b.ne     L0062
L0038  mov      x0, x20
L0039  mov      w1, w19
L0040  bl       ActivityDataMgr::IsTmpCloseActivityType@M2700
L0041  tbnz     w0, #0, L0066
L0042  ldr      w8, [x22, #0x18]
L0043  cbz      w8, L0067
L0044  ldr      x0, [x24]
L0045  ldr      w8, [x0, #0xe0]
L0046  cbnz     w8, L0048
L0047  bl       ext_0005
L0048  bl       TimeUtil::GetServerSeconds@M2622
L0049  ldr      w8, [x22, #0x18]
L0050  sxtw     x9, w0
L0051  cmp      x9, x8
L0052  b.lt     L0062
L0053  ldr      x0, [x24]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0057
L0056  bl       ext_0005
L0057  bl       TimeUtil::GetServerSeconds@M2622
L0058  ldr      w8, [x22, #0x1c]
L0059  sxtw     x9, w0
L0060  cmp      x9, x8
L0061  b.le     L0067
L0062  ldr      x0, [x20, #0x10]
L0063  add      w21, w21, #1
L0064  cbnz     x0, L0027
L0065  bl       ext_0006
L0066  mov      x22, xzr
L0067  mov      x0, x22
L0068  ldp      x19, x30, [sp, #0x30]
L0069  ldp      x21, x20, [sp, #0x20]
L0070  ldp      x23, x22, [sp, #0x10]
L0071  ldr      x24, [sp], #0x40
L0072  ret

; 2705  C4Game.ActivityDataMgr::GetActivityEntryFromOpenActOrDelayAct
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      w19, w1
L0003  mov      x20, x0
L0004  bl       ActivityDataMgr::GetActivityEntry@M2704
L0005  cbz      x0, L0009
L0006  ldp      x19, x30, [sp, #0x10]
L0007  ldr      x20, [sp], #0x20
L0008  ret
L0009  mov      w1, w19
L0010  ldp      x19, x30, [sp, #0x10]
L0011  mov      x0, x20
L0012  ldr      x20, [sp], #0x20
L0013  b        ActivityDataMgr::GetDelayActivityEntry@M2708

; 2706  C4Game.ActivityDataMgr::GetActivityEntrySet
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_0000
L0006  adrp     x23, ext_0001
L0007  adrp     x21, ext_0001
L0008  ldrb     w8, [x22, #0xca8]
L0009  ldr      x23, [x23, #0x5a0]
L0010  ldr      x21, [x21, #0x5a8]
L0011  mov      w19, w1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0037
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x5b0]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x5b8]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0x5a8]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0001
L0024  ldr      x0, [x0, #0x5a0]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0003
L0027  ldr      x0, [x0, #0x728]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0003
L0030  ldr      x0, [x0, #0x730]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0004
L0033  ldr      x0, [x0, #0xff0]
L0034  bl       ext_0002
L0035  mov      w8, #1
L0036  strb     w8, [x22, #0xca8]
L0037  ldr      x0, [x23]
L0038  bl       ext_0005
L0039  ldr      x1, [x21]
L0040  mov      x21, x0
L0041  bl       ext_0006
L0042  ldr      x0, [x20, #0x10]
L0043  cbz      x0, L0101
L0044  adrp     x24, ext_0003
L0045  adrp     x25, ext_0004
L0046  adrp     x26, ext_0001
L0047  adrp     x27, ext_0001
L0048  ldr      x24, [x24, #0x730]
L0049  ldr      x25, [x25, #0xff0]
L0050  ldr      x26, [x26, #0x5b8]
L0051  ldr      x27, [x27, #0x5b0]
L0052  mov      w22, wzr
L0053  ldr      w8, [x0, #0x18]
L0054  cmp      w22, w8
L0055  b.ge     L0102
L0056  ldr      x2, [x24]
L0057  mov      w1, w22
L0058  bl       ext_0007
L0059  cbz      x0, L0101
L0060  ldr      w8, [x0, #0x14]
L0061  mov      x23, x0
L0062  cmp      w8, w19
L0063  b.ne     L0098
L0064  mov      x0, x20
L0065  mov      w1, w19
L0066  bl       ActivityDataMgr::IsTmpCloseActivityType@M2700
L0067  tbnz     w0, #0, L0098
L0068  ldr      w8, [x23, #0x18]
L0069  cbz      w8, L0098
L0070  ldr      x0, [x25]
L0071  ldr      w8, [x0, #0xe0]
L0072  cbnz     w8, L0074
L0073  bl       ext_0008
L0074  bl       TimeUtil::GetServerSeconds@M2622
L0075  ldr      w8, [x23, #0x18]
L0076  sxtw     x9, w0
L0077  cmp      x9, x8
L0078  b.lt     L0098
L0079  ldr      x0, [x25]
L0080  ldr      w8, [x0, #0xe0]
L0081  cbnz     w8, L0083
L0082  bl       ext_0008
L0083  bl       TimeUtil::GetServerSeconds@M2622
L0084  ldr      w8, [x23, #0x1c]
L0085  sxtw     x9, w0
L0086  cmp      x9, x8
L0087  b.gt     L0098
L0088  cbz      x21, L0101
L0089  ldr      x2, [x26]
L0090  mov      x0, x21
L0091  mov      x1, x23
L0092  bl       ext_0009
L0093  tbnz     w0, #0, L0098
L0094  ldr      x2, [x27]
L0095  mov      x0, x21
L0096  mov      x1, x23
L0097  bl       ext_0010
L0098  ldr      x0, [x20, #0x10]
L0099  add      w22, w22, #1
L0100  cbnz     x0, L0053
L0101  bl       ext_0011
L0102  mov      x0, x21
L0103  ldp      x19, x30, [sp, #0x40]
L0104  ldp      x21, x20, [sp, #0x30]
L0105  ldp      x23, x22, [sp, #0x20]
L0106  ldp      x25, x24, [sp, #0x10]
L0107  ldp      x27, x26, [sp], #0x50
L0108  ret

; 2707  C4Game.ActivityDataMgr::GetOpenActivityList
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 2708  C4Game.ActivityDataMgr::GetDelayActivityEntry
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0xca9]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x728]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x730]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0xff0]
L0017  bl       ext_0002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xca9]
L0020  ldr      x0, [x20, #0x10]
L0021  cbz      x0, L0056
L0022  adrp     x23, ext_0001
L0023  adrp     x24, ext_0003
L0024  ldr      x23, [x23, #0x730]
L0025  ldr      x24, [x24, #0xff0]
L0026  mov      w21, wzr
L0027  ldr      w8, [x0, #0x18]
L0028  cmp      w21, w8
L0029  b.ge     L0057
L0030  ldr      x2, [x23]
L0031  mov      w1, w21
L0032  bl       ext_0004
L0033  cbz      x0, L0056
L0034  ldr      w8, [x0, #0x14]
L0035  mov      x22, x0
L0036  cmp      w8, w19
L0037  b.ne     L0053
L0038  mov      x0, x20
L0039  mov      w1, w19
L0040  bl       ActivityDataMgr::IsTmpCloseActivityType@M2700
L0041  tbnz     w0, #0, L0057
L0042  ldr      x0, [x24]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0046
L0045  bl       ext_0005
L0046  bl       TimeUtil::GetServerSeconds@M2622
L0047  ldr      w8, [x22, #0x1c]
L0048  sxtw     x9, w0
L0049  cmp      x9, x8
L0050  b.le     L0053
L0051  ldr      w8, [x22, #0x20]
L0052  cbnz     w8, L0058
L0053  ldr      x0, [x20, #0x10]
L0054  add      w21, w21, #1
L0055  cbnz     x0, L0027
L0056  bl       ext_0006
L0057  mov      x22, xzr
L0058  mov      x0, x22
L0059  ldp      x19, x30, [sp, #0x30]
L0060  ldp      x21, x20, [sp, #0x20]
L0061  ldp      x23, x22, [sp, #0x10]
L0062  ldr      x24, [sp], #0x40
L0063  ret

; 2709  C4Game.ActivityDataMgr::OnRoleLogout
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0xcaa]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0029
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x5c0]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x5c8]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x5d0]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0x420]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x630]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0x588]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0005
L0025  ldr      x0, [x0, #0x508]
L0026  bl       ext_0002
L0027  mov      w8, #1
L0028  strb     w8, [x20, #0xcaa]
L0029  ldr      x8, [x19, #0x10]
L0030  cbz      x8, L0076
L0031  ldp      w2, w9, [x8, #0x18]
L0032  add      w9, w9, #1
L0033  cmp      w2, #1
L0034  stp      wzr, w9, [x8, #0x18]
L0035  b.lt     L0040
L0036  ldr      x0, [x8, #0x10]
L0037  mov      w1, wzr
L0038  mov      x3, xzr
L0039  bl       ext_0006
L0040  ldr      x8, [x19, #0x20]
L0041  cbz      x8, L0076
L0042  ldr      w9, [x8, #0x1c]
L0043  add      w9, w9, #1
L0044  stp      wzr, w9, [x8, #0x18]
L0045  ldr      x0, [x19, #0x28]
L0046  cbz      x0, L0076
L0047  adrp     x8, ext_0001
L0048  ldr      x8, [x8, #0x5c0]
L0049  ldr      x1, [x8]
L0050  bl       ext_0007
L0051  ldr      x8, [x19, #0x30]
L0052  cbz      x8, L0076
L0053  ldr      w9, [x8, #0x1c]
L0054  add      w9, w9, #1
L0055  stp      wzr, w9, [x8, #0x18]
L0056  ldr      x0, [x19, #0x40]
L0057  cbz      x0, L0076
L0058  adrp     x8, ext_0001
L0059  ldr      x8, [x8, #0x5d0]
L0060  ldr      x1, [x8]
L0061  bl       ext_0008
L0062  ldr      x0, [x19, #0x38]
L0063  cbz      x0, L0076
L0064  adrp     x8, ext_0001
L0065  ldr      x8, [x8, #0x5c8]
L0066  ldr      x1, [x8]
L0067  bl       ext_0008
L0068  ldr      x0, [x19, #0x18]
L0069  cbz      x0, L0076
L0070  adrp     x8, ext_0003
L0071  ldr      x8, [x8, #0x420]
L0072  ldp      x19, x30, [sp, #0x10]
L0073  ldr      x1, [x8]
L0074  ldr      x20, [sp], #0x20
L0075  b        ext_0009
L0076  bl       ext_0010

; 2710  C4Game.ActivityDataMgr::IsActivtyOpenAndDelay
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0xcab]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x728]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x730]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0xff0]
L0017  bl       ext_0002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xcab]
L0020  mov      x0, x20
L0021  mov      w1, w19
L0022  bl       ActivityDataMgr::IsTmpCloseActivityType@M2700
L0023  tbnz     w0, #0, L0057
L0024  ldr      x0, [x20, #0x10]
L0025  cbz      x0, L0045
L0026  adrp     x24, ext_0001
L0027  adrp     x23, ext_0003
L0028  ldr      x24, [x24, #0x730]
L0029  ldr      x23, [x23, #0xff0]
L0030  mov      w22, wzr
L0031  ldr      w8, [x0, #0x18]
L0032  cmp      w22, w8
L0033  b.ge     L0057
L0034  ldr      x2, [x24]
L0035  mov      w1, w22
L0036  bl       ext_0004
L0037  cbz      x0, L0045
L0038  ldr      w8, [x0, #0x14]
L0039  mov      x21, x0
L0040  cmp      w8, w19
L0041  b.eq     L0046
L0042  ldr      x0, [x20, #0x10]
L0043  add      w22, w22, #1
L0044  cbnz     x0, L0031
L0045  bl       ext_0005
L0046  ldr      w8, [x21, #0x18]
L0047  cbz      w8, L0063
L0048  ldr      x0, [x23]
L0049  ldr      w8, [x0, #0xe0]
L0050  cbnz     w8, L0052
L0051  bl       ext_0006
L0052  bl       TimeUtil::GetServerSeconds@M2622
L0053  ldr      w8, [x21, #0x18]
L0054  sxtw     x9, w0
L0055  cmp      x9, x8
L0056  b.ge     L0065
L0057  mov      w0, wzr
L0058  ldp      x19, x30, [sp, #0x30]
L0059  ldp      x21, x20, [sp, #0x20]
L0060  ldp      x23, x22, [sp, #0x10]
L0061  ldr      x24, [sp], #0x40
L0062  ret
L0063  mov      w0, #1
L0064  b        L0058
L0065  ldr      x0, [x23]
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0069
L0068  bl       ext_0006
L0069  bl       TimeUtil::GetServerSeconds@M2622
L0070  ldp      w8, w9, [x21, #0x1c]
L0071  sxtw     x10, w0
L0072  add      w8, w9, w8
L0073  cmp      x10, x8
L0074  cset     w0, le
L0075  b        L0058

; 2711  C4Game.ActivityDataMgr::GetActivityEndTimeSpan
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  ldrb     w8, [x21, #0xcac]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xff0]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xcac]
L0012  mov      x0, x20
L0013  mov      w1, w19
L0014  bl       ActivityDataMgr::GetActivityEntry@M2704
L0015  cbz      x0, L0026
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0xff0]
L0018  ldr      w19, [x0, #0x1c]
L0019  ldr      x8, [x8]
L0020  ldr      w9, [x8, #0xe0]
L0021  cbnz     w9, L0024
L0022  mov      x0, x8
L0023  bl       ext_0003
L0024  bl       TimeUtil::GetServerSeconds@M2622
L0025  sub      w0, w19, w0
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldp      x21, x20, [sp], #0x20
L0028  ret

; 2712  C4Game.ActivityDataMgr::GetActivityEndTimeSpan
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xcad]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x728]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x730]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0xff0]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xcad]
L0019  ldr      x0, [x20, #0x10]
L0020  cbz      x0, L0039
L0021  adrp     x23, ext_0001
L0022  adrp     x22, ext_0003
L0023  ldr      x23, [x23, #0x730]
L0024  ldr      x22, [x22, #0xff0]
L0025  mov      w21, wzr
L0026  ldr      w8, [x0, #0x18]
L0027  cmp      w21, w8
L0028  b.ge     L0040
L0029  ldr      x2, [x23]
L0030  mov      w1, w21
L0031  bl       ext_0004
L0032  cbz      x0, L0039
L0033  ldr      w8, [x0, #0x10]
L0034  cmp      w8, w19
L0035  b.eq     L0042
L0036  ldr      x0, [x20, #0x10]
L0037  add      w21, w21, #1
L0038  cbnz     x0, L0026
L0039  bl       ext_0005
L0040  mov      w0, wzr
L0041  b        L0050
L0042  ldr      x8, [x22]
L0043  ldr      w19, [x0, #0x1c]
L0044  ldr      w9, [x8, #0xe0]
L0045  cbnz     w9, L0048
L0046  mov      x0, x8
L0047  bl       ext_0006
L0048  bl       TimeUtil::GetServerSeconds@M2622
L0049  sub      w0, w19, w0
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldp      x23, x22, [sp], #0x30
L0053  ret

; 2714  C4Game.ActivityDataMgr::GetActivityTypeById
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xcaf]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x728]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x730]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xcaf]
L0016  ldr      x0, [x20, #0x10]
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_0001
L0019  ldr      x22, [x22, #0x730]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0035
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_0003
L0027  cbz      x0, L0034
L0028  ldr      w8, [x0, #0x10]
L0029  cmp      w8, w19
L0030  b.eq     L0037
L0031  ldr      x0, [x20, #0x10]
L0032  add      w21, w21, #1
L0033  cbnz     x0, L0021
L0034  bl       ext_0004
L0035  mov      w0, #0x19f
L0036  b        L0038
L0037  ldr      w0, [x0, #0x14]
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldp      x21, x20, [sp, #0x10]
L0040  ldr      x22, [sp], #0x30
L0041  ret

; 2715  C4Game.ActivityDataMgr::UpdataActivityPreviewConfig
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  ldrb     w8, [x21, #0xcb0]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x5d8]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x5c0]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0x5e0]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0x5e8]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0003
L0023  ldr      x0, [x0, #0xe28]
L0024  bl       ext_0002
L0025  mov      w8, #1
L0026  strb     w8, [x21, #0xcb0]
L0027  str      xzr, [sp, #8]
L0028  cbz      x19, L0081
L0029  ldr      w8, [x19, #0x10]
L0030  cbz      w8, L0081
L0031  ldr      x0, [x20, #0x28]
L0032  cbz      x0, L0087
L0033  adrp     x8, ext_0001
L0034  ldr      x8, [x8, #0x5c0]
L0035  ldr      x1, [x8]
L0036  bl       ext_0004
L0037  ldr      w8, [x19, #0x10]
L0038  cbz      w8, L0081
L0039  adrp     x22, ext_0001
L0040  adrp     x23, ext_0003
L0041  adrp     x25, ext_0001
L0042  adrp     x26, ext_0001
L0043  ldr      x22, [x22, #0x5d8]
L0044  ldr      x23, [x23, #0xe28]
L0045  ldr      x25, [x25, #0x5e8]
L0046  ldr      x26, [x26, #0x5e0]
L0047  mov      x24, xzr
L0048  ldr      x0, [x22]
L0049  bl       ext_0005
L0050  mov      x1, xzr
L0051  mov      x21, x0
L0052  bl       ext_0006
L0053  str      x21, [sp, #8]
L0054  ldr      x8, [x19, #0x18]
L0055  cbz      x8, L0087
L0056  ldr      w9, [x8, #0x18]
L0057  cmp      w24, w9
L0058  b.hs     L0088
L0059  ldr      x0, [x23]
L0060  add      x8, x8, x24, lsl #3
L0061  ldr      x21, [x8, #0x20]
L0062  ldr      w9, [x0, #0xe0]
L0063  cbnz     w9, L0065
L0064  bl       ext_0007
L0065  ldr      x2, [x25]
L0066  add      x1, sp, #8
L0067  mov      x0, x21
L0068  bl       ext_0008
L0069  ldr      x2, [sp, #8]
L0070  cbz      x2, L0087
L0071  ldr      x0, [x20, #0x28]
L0072  cbz      x0, L0087
L0073  ldr      w1, [x2, #0x10]
L0074  ldr      x3, [x26]
L0075  bl       ext_0009
L0076  ldr      w8, [x19, #0x10]
L0077  add      w9, w24, #1
L0078  sxtw     x24, w9
L0079  cmp      x24, x8
L0080  b.lt     L0048
L0081  ldp      x19, x30, [sp, #0x40]
L0082  ldp      x21, x20, [sp, #0x30]
L0083  ldp      x23, x22, [sp, #0x20]
L0084  ldp      x25, x24, [sp, #0x10]
L0085  ldr      x26, [sp], #0x50
L0086  ret
L0087  bl       ext_0010
L0088  bl       ext_0011

; 2716  C4Game.ActivityDataMgr::UpdataActivityPreviewData
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xcb1]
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
L0024  strb     w8, [x21, #0xcb1]
L0025  cbz      x20, L0106
L0026  ldr      x0, [x19, #0x30]
L0027  cbz      x0, L0073
L0028  ldr      w8, [x0, #0x1c]
L0029  add      w8, w8, #1
L0030  stp      wzr, w8, [x0, #0x18]
L0031  ldr      w8, [x20, #0x10]
L0032  cbz      w8, L0074
L0033  ldr      x9, [x20, #0x18]
L0034  cbz      x9, L0073
L0035  adrp     x21, ext_0004
L0036  ldr      x21, [x21, #0x558]
L0037  mov      x8, xzr
L0038  mov      w22, #1
L0039  ldr      w10, [x9, #0x18]
L0040  sub      w11, w22, #1
L0041  cmp      w11, w10
L0042  b.hs     L0120
L0043  cbz      x0, L0073
L0044  add      x8, x9, x8, lsl #2
L0045  ldr      w10, [x0, #0x1c]
L0046  ldr      w1, [x8, #0x20]
L0047  ldr      x8, [x0, #0x10]
L0048  ldr      x9, [x21]
L0049  add      w10, w10, #1
L0050  str      w10, [x0, #0x1c]
L0051  cbz      x8, L0073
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
L0065  ldr      w9, [x20, #0x10]
L0066  sxtw     x8, w22
L0067  cmp      x8, x9
L0068  b.ge     L0074
L0069  ldr      x9, [x20, #0x18]
L0070  ldr      x0, [x19, #0x30]
L0071  add      w22, w22, #1
L0072  cbnz     x9, L0039
L0073  bl       ext_0007
L0074  adrp     x21, ext_0003
L0075  adrp     x20, ext_0001
L0076  ldr      x21, [x21, #0x5e0]
L0077  ldr      x20, [x20, #0xbb0]
L0078  mov      x0, x19
L0079  bl       ActivityDataMgr::RefreshPreviewRedNote@M2717
L0080  ldr      x0, [x21]
L0081  ldr      w8, [x0, #0xe0]
L0082  cbnz     w8, L0084
L0083  bl       ext_0008
L0084  ldr      x0, [x20]
L0085  bl       ext_0009
L0086  cbz      x0, L0073
L0087  adrp     x10, ext_0001
L0088  ldr      x8, [x0]
L0089  ldr      x10, [x10, #0xbb8]
L0090  mov      x19, x0
L0091  ldrh     w9, [x8, #0x12e]
L0092  ldr      x1, [x10]
L0093  cbz      x9, L0102
L0094  ldr      x10, [x8, #0xb0]
L0095  add      x10, x10, #8
L0096  ldur     x11, [x10, #-8]
L0097  cmp      x11, x1
L0098  b.eq     L0110
L0099  subs     x9, x9, #1
L0100  add      x10, x10, #0x10
L0101  b.ne     L0096
L0102  mov      w2, #0x58
L0103  mov      x0, x19
L0104  bl       ext_0010
L0105  b        L0114
L0106  ldp      x19, x30, [sp, #0x20]
L0107  ldp      x21, x20, [sp, #0x10]
L0108  ldr      x22, [sp], #0x30
L0109  ret
L0110  ldr      w9, [x10]
L0111  add      w9, w9, #0x58
L0112  add      x8, x8, w9, sxtw #4
L0113  add      x0, x8, #0x138
L0114  ldp      x2, x1, [x0]
L0115  mov      x0, x19
L0116  ldp      x19, x30, [sp, #0x20]
L0117  ldp      x21, x20, [sp, #0x10]
L0118  ldr      x22, [sp], #0x30
L0119  br       x2
L0120  bl       ext_0011

; 2717  C4Game.ActivityDataMgr::RefreshPreviewRedNote
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_0000
L0005  ldrb     w8, [x20, #0xcb2]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xf80]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0xaf8]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xcb2]
L0016  adrp     x23, ext_0003
L0017  adrp     x22, ext_0001
L0018  ldr      x23, [x23, #0xaf8]
L0019  ldr      x22, [x22, #0xf80]
L0020  adrp     x24, ext_0004
L0021  mov      w20, #1
L0022  add      x24, x24, #0x763
L0023  ldr      x0, [x23]
L0024  bl       ext_0005
L0025  cbz      x0, L0086
L0026  mov      w1, #0x10b
L0027  mov      x2, xzr
L0028  bl       RedNoteMgr::GetRedNoteItem@M19514
L0029  sub      w8, w20, #2
L0030  cmp      w8, #3
L0031  b.hi     L0057
L0032  adr      x9, L0036
L0033  ldrb     w10, [x24, x8]
L0034  add      x9, x9, x10, lsl #2
L0035  br       x9
L0036  ldr      x0, [x23]
L0037  bl       ext_0005
L0038  cbz      x0, L0086
L0039  mov      w1, #0xc7
L0040  b        L0055
L0041  ldr      x0, [x23]
L0042  bl       ext_0005
L0043  cbz      x0, L0086
L0044  mov      w1, #0xae
L0045  b        L0055
L0046  ldr      x0, [x23]
L0047  bl       ext_0005
L0048  cbz      x0, L0086
L0049  mov      w1, #0xe7
L0050  b        L0055
L0051  ldr      x0, [x23]
L0052  bl       ext_0005
L0053  cbz      x0, L0086
L0054  mov      w1, #0x203
L0055  mov      x2, xzr
L0056  bl       RedNoteMgr::GetRedNoteItem@M19514
L0057  mov      x21, x0
L0058  mov      x0, x19
L0059  mov      w1, w20
L0060  bl       ActivityDataMgr::GetActivityPreviewCfgByType@M2719
L0061  cbz      x0, L0069
L0062  ldr      w1, [x0, #0x10]
L0063  mov      x0, x19
L0064  bl       ActivityDataMgr::isHaveGetPreviewAward@M2721
L0065  mvn      w8, w0
L0066  and      w1, w8, #1
L0067  cbnz     x21, L0071
L0068  b        L0086
L0069  mov      w1, wzr
L0070  cbz      x21, L0086
L0071  mov      x0, x21
L0072  mov      x2, xzr
L0073  bl       RedNoteBaseItem::set_SelfNote@M19475
L0074  add      w20, w20, #1
L0075  cmp      w20, #6
L0076  b.ne     L0023
L0077  ldr      x0, [x22]
L0078  bl       ext_0006
L0079  cbz      x0, L0086
L0080  ldp      x19, x30, [sp, #0x30]
L0081  ldp      x21, x20, [sp, #0x20]
L0082  ldp      x23, x22, [sp, #0x10]
L0083  mov      x1, xzr
L0084  ldr      x24, [sp], #0x40
L0085  b        CollectItemActDataMgr::RefreshSpringFestivalPreviewRedNote@M13030
L0086  bl       ext_0007

; 2718  C4Game.ActivityDataMgr::isHaveAcvityPreview
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0xcb3]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x5f0]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x5f8]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0xa80]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0003
L0019  ldr      x0, [x0, #0xa88]
L0020  bl       ext_0002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xcb3]
L0023  str      xzr, [sp, #8]
L0024  ldr      x8, [x20, #0x20]
L0025  cbz      x8, L0068
L0026  ldr      w8, [x8, #0x18]
L0027  cmp      w8, #1
L0028  b.lt     L0068
L0029  ldr      x0, [x20, #0x28]
L0030  cbz      x0, L0069
L0031  adrp     x8, ext_0001
L0032  ldr      x8, [x8, #0x5f8]
L0033  ldr      x1, [x8]
L0034  bl       ext_0004
L0035  cmp      w0, #1
L0036  b.lt     L0068
L0037  str      xzr, [sp, #8]
L0038  ldr      x0, [x20, #0x20]
L0039  cbz      x0, L0067
L0040  adrp     x23, ext_0003
L0041  adrp     x24, ext_0001
L0042  ldr      x23, [x23, #0xa88]
L0043  ldr      x24, [x24, #0x5f0]
L0044  mov      w21, wzr
L0045  ldr      w8, [x0, #0x18]
L0046  cmp      w21, w8
L0047  b.ge     L0068
L0048  ldr      x2, [x23]
L0049  ldr      x22, [x20, #0x28]
L0050  mov      w1, w21
L0051  bl       ext_0005
L0052  cbz      x22, L0067
L0053  ldr      x3, [x24]
L0054  mov      w1, w0
L0055  add      x2, sp, #8
L0056  mov      x0, x22
L0057  bl       ext_0006
L0058  tbz      w0, #0, L0064
L0059  ldr      x8, [sp, #8]
L0060  cbz      x8, L0067
L0061  ldr      w8, [x8, #0x20]
L0062  cmp      w8, w19
L0063  b.eq     L0074
L0064  ldr      x0, [x20, #0x20]
L0065  add      w21, w21, #1
L0066  cbnz     x0, L0045
L0067  bl       ext_0007
L0068  mov      w0, wzr
L0069  ldp      x19, x30, [sp, #0x30]
L0070  ldp      x21, x20, [sp, #0x20]
L0071  ldp      x23, x22, [sp, #0x10]
L0072  ldr      x24, [sp], #0x40
L0073  ret
L0074  mov      w0, #1
L0075  b        L0069

; 2719  C4Game.ActivityDataMgr::GetActivityPreviewCfgByType
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0xcb4]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x5f0]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x5f8]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0xa80]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0003
L0019  ldr      x0, [x0, #0xa88]
L0020  bl       ext_0002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xcb4]
L0023  str      xzr, [sp, #8]
L0024  ldr      x8, [x20, #0x20]
L0025  cbz      x8, L0068
L0026  ldr      w8, [x8, #0x18]
L0027  cmp      w8, #1
L0028  b.lt     L0068
L0029  ldr      x0, [x20, #0x28]
L0030  cbz      x0, L0069
L0031  adrp     x8, ext_0001
L0032  ldr      x8, [x8, #0x5f8]
L0033  ldr      x1, [x8]
L0034  bl       ext_0004
L0035  cmp      w0, #1
L0036  b.lt     L0068
L0037  str      xzr, [sp, #8]
L0038  ldr      x0, [x20, #0x20]
L0039  cbz      x0, L0067
L0040  adrp     x23, ext_0003
L0041  adrp     x24, ext_0001
L0042  ldr      x23, [x23, #0xa88]
L0043  ldr      x24, [x24, #0x5f0]
L0044  mov      w21, wzr
L0045  ldr      w8, [x0, #0x18]
L0046  cmp      w21, w8
L0047  b.ge     L0068
L0048  ldr      x2, [x23]
L0049  ldr      x22, [x20, #0x28]
L0050  mov      w1, w21
L0051  bl       ext_0005
L0052  cbz      x22, L0067
L0053  ldr      x3, [x24]
L0054  mov      w1, w0
L0055  add      x2, sp, #8
L0056  mov      x0, x22
L0057  bl       ext_0006
L0058  tbz      w0, #0, L0064
L0059  ldr      x0, [sp, #8]
L0060  cbz      x0, L0067
L0061  ldr      w8, [x0, #0x20]
L0062  cmp      w8, w19
L0063  b.eq     L0069
L0064  ldr      x0, [x20, #0x20]
L0065  add      w21, w21, #1
L0066  cbnz     x0, L0045
L0067  bl       ext_0007
L0068  mov      x0, xzr
L0069  ldp      x19, x30, [sp, #0x30]
L0070  ldp      x21, x20, [sp, #0x20]
L0071  ldp      x23, x22, [sp, #0x10]
L0072  ldr      x24, [sp], #0x40
L0073  ret

; 2720  C4Game.ActivityDataMgr::GetActivityPreviewCfgById
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xcb5]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x5f0]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x5f8]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0xa80]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xcb5]
L0019  str      xzr, [sp, #8]
L0020  ldr      x8, [x20, #0x20]
L0021  cbz      x8, L0045
L0022  ldr      w8, [x8, #0x18]
L0023  cmp      w8, #1
L0024  b.lt     L0045
L0025  ldr      x0, [x20, #0x28]
L0026  cbz      x0, L0046
L0027  adrp     x8, ext_0001
L0028  ldr      x8, [x8, #0x5f8]
L0029  ldr      x1, [x8]
L0030  bl       ext_0004
L0031  cmp      w0, #1
L0032  b.lt     L0045
L0033  ldr      x0, [x20, #0x28]
L0034  cbz      x0, L0050
L0035  adrp     x8, ext_0001
L0036  ldr      x8, [x8, #0x5f0]
L0037  add      x2, sp, #8
L0038  mov      w1, w19
L0039  ldr      x3, [x8]
L0040  bl       ext_0005
L0041  ldr      x8, [sp, #8]
L0042  tst      w0, #1
L0043  csel     x0, x8, xzr, ne
L0044  b        L0046
L0045  mov      x0, xzr
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  add      sp, sp, #0x30
L0049  ret
L0050  bl       ext_0006

; 2721  C4Game.ActivityDataMgr::isHaveGetPreviewAward
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  ldrb     w8, [x21, #0xcb6]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x540]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0x538]
L0012  bl       ext_0002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xcb6]
L0015  ldr      x0, [x20, #0x30]
L0016  cbz      x0, L0027
L0017  ldr      w8, [x0, #0x18]
L0018  cmp      w8, #1
L0019  b.lt     L0027
L0020  adrp     x8, ext_0001
L0021  ldr      x8, [x8, #0x540]
L0022  mov      w1, w19
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldr      x2, [x8]
L0025  ldp      x21, x20, [sp], #0x20
L0026  b        ext_0004
L0027  ldp      x19, x30, [sp, #0x10]
L0028  mov      w0, wzr
L0029  ldp      x21, x20, [sp], #0x20
L0030  ret

; 2727  C4Game.ActivityDataMgr::UpdateActTaskGroupCfg
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0xcbb]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0041
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x628]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x630]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x638]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0x640]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0003
L0022  ldr      x0, [x0, #0x8b0]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0x648]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0003
L0028  ldr      x0, [x0, #0x8c0]
L0029  bl       ext_0002
L0030  adrp     x0, ext_0003
L0031  ldr      x0, [x0, #0x8e0]
L0032  bl       ext_0002
L0033  adrp     x0, ext_0001
L0034  ldr      x0, [x0, #0x650]
L0035  bl       ext_0002
L0036  adrp     x0, ext_0004
L0037  ldr      x0, [x0, #0xe28]
L0038  bl       ext_0002
L0039  mov      w8, #1
L0040  strb     w8, [x21, #0xcbb]
L0041  str      xzr, [sp, #8]
L0042  cbz      x20, L0165
L0043  ldr      w8, [x20, #0x10]
L0044  cbz      w8, L0165
L0045  adrp     x8, ext_0001
L0046  ldr      x8, [x8, #0x628]
L0047  adrp     x23, ext_0004
L0048  adrp     x22, ext_0001
L0049  ldr      x0, [x8]
L0050  ldr      x23, [x23, #0xe28]
L0051  ldr      x22, [x22, #0x650]
L0052  bl       ext_0005
L0053  mov      x1, xzr
L0054  mov      x21, x0
L0055  bl       ext_0006
L0056  ldr      x0, [x23]
L0057  str      x21, [sp, #8]
L0058  ldr      w8, [x0, #0xe0]
L0059  cbnz     w8, L0061
L0060  bl       ext_0007
L0061  ldr      x2, [x22]
L0062  add      x1, sp, #8
L0063  mov      x0, x20
L0064  bl       ext_0008
L0065  ldr      x8, [sp, #8]
L0066  cbz      x8, L0164
L0067  ldr      x8, [x8, #0x18]
L0068  cbz      x8, L0164
L0069  ldr      w9, [x8, #0x18]
L0070  cbz      w9, L0170
L0071  ldr      x8, [x8, #0x20]
L0072  cbz      x8, L0164
L0073  ldr      x0, [x19, #0x40]
L0074  cbz      x0, L0164
L0075  adrp     x9, ext_0001
L0076  ldr      x9, [x9, #0x638]
L0077  ldr      w20, [x8, #0x10]
L0078  adrp     x23, ext_0001
L0079  ldr      x2, [x9]
L0080  ldr      x23, [x23, #0x640]
L0081  mov      w1, w20
L0082  bl       ext_0009
L0083  ldr      x21, [x19, #0x40]
L0084  tbz      w0, #0, L0101
L0085  cbz      x21, L0164
L0086  ldr      x2, [x23]
L0087  mov      x0, x21
L0088  mov      w1, w20
L0089  bl       ext_0010
L0090  cbz      x0, L0164
L0091  ldp      w2, w8, [x0, #0x18]
L0092  add      w8, w8, #1
L0093  cmp      w2, #1
L0094  stp      wzr, w8, [x0, #0x18]
L0095  b.lt     L0118
L0096  ldr      x0, [x0, #0x10]
L0097  mov      w1, wzr
L0098  mov      x3, xzr
L0099  bl       ext_0011
L0100  b        L0118
L0101  adrp     x8, ext_0003
L0102  ldr      x8, [x8, #0x8e0]
L0103  adrp     x22, ext_0003
L0104  ldr      x0, [x8]
L0105  ldr      x22, [x22, #0x8c0]
L0106  bl       ext_0005
L0107  ldr      x1, [x22]
L0108  mov      x22, x0
L0109  bl       ext_0012
L0110  cbz      x21, L0164
L0111  adrp     x8, ext_0001
L0112  ldr      x8, [x8, #0x630]
L0113  mov      x0, x21
L0114  mov      w1, w20
L0115  mov      x2, x22
L0116  ldr      x3, [x8]
L0117  bl       ext_0013
L0118  ldr      x8, [sp, #8]
L0119  cbz      x8, L0164
L0120  adrp     x21, ext_0003
L0121  ldr      x21, [x21, #0x8b0]
L0122  mov      w22, wzr
L0123  ldr      w8, [x8, #0x10]
L0124  sxtw     x22, w22
L0125  cmp      x22, x8
L0126  b.ge     L0165
L0127  ldr      x0, [x19, #0x40]
L0128  cbz      x0, L0164
L0129  ldr      x2, [x23]
L0130  mov      w1, w20
L0131  bl       ext_0010
L0132  ldr      x8, [sp, #8]
L0133  cbz      x8, L0164
L0134  ldr      x8, [x8, #0x18]
L0135  cbz      x8, L0164
L0136  ldr      w9, [x8, #0x18]
L0137  cmp      w22, w9
L0138  b.hs     L0170
L0139  cbz      x0, L0164
L0140  add      x8, x8, x22, lsl #3
L0141  ldr      w10, [x0, #0x1c]
L0142  ldr      x1, [x8, #0x20]
L0143  ldr      x8, [x0, #0x10]
L0144  ldr      x9, [x21]
L0145  add      w10, w10, #1
L0146  str      w10, [x0, #0x1c]
L0147  cbz      x8, L0164
L0148  ldrsw    x10, [x0, #0x18]
L0149  ldr      w11, [x8, #0x18]
L0150  add      w22, w22, #1
L0151  cmp      w10, w11
L0152  b.hs     L0158
L0153  add      w9, w10, #1
L0154  add      x8, x8, x10, lsl #3
L0155  str      w9, [x0, #0x18]
L0156  str      x1, [x8, #0x20]
L0157  b        L0162
L0158  ldr      x8, [x9, #0x20]
L0159  ldr      x8, [x8, #0xc0]
L0160  ldr      x2, [x8, #0x70]
L0161  bl       ext_0014
L0162  ldr      x8, [sp, #8]
L0163  cbnz     x8, L0123
L0164  bl       ext_0015
L0165  ldp      x19, x30, [sp, #0x30]
L0166  ldp      x21, x20, [sp, #0x20]
L0167  ldp      x23, x22, [sp, #0x10]
L0168  add      sp, sp, #0x40
L0169  ret
L0170  bl       ext_0016

; 2728  C4Game.ActivityDataMgr::GetActTaskGroupCfgByActId
L0000  sub      sp, sp, #0x90
L0001  str      x26, [sp, #0x40]
L0002  stp      x25, x24, [sp, #0x50]
L0003  stp      x23, x22, [sp, #0x60]
L0004  stp      x21, x20, [sp, #0x70]
L0005  stp      x19, x30, [sp, #0x80]
L0006  adrp     x23, ext_0000
L0007  adrp     x22, ext_0001
L0008  adrp     x19, ext_0001
L0009  ldrb     w8, [x23, #0xcbc]
L0010  ldr      x22, [x22, #0x8e0]
L0011  ldr      x19, [x19, #0x8c0]
L0012  mov      w20, w1
L0013  mov      x21, x0
L0014  tbnz     w8, #0, L0056
L0015  adrp     x0, ext_0002
L0016  ldr      x0, [x0, #0x658]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0002
L0019  ldr      x0, [x0, #0x638]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0x640]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0x898]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0001
L0028  ldr      x0, [x0, #0x8a0]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0001
L0031  ldr      x0, [x0, #0x8a8]
L0032  bl       ext_0003
L0033  adrp     x0, ext_0001
L0034  ldr      x0, [x0, #0x8b0]
L0035  bl       ext_0003
L0036  adrp     x0, ext_0001
L0037  ldr      x0, [x0, #0x8b8]
L0038  bl       ext_0003
L0039  adrp     x0, ext_0002
L0040  ldr      x0, [x0, #0x660]
L0041  bl       ext_0003
L0042  adrp     x0, ext_0001
L0043  ldr      x0, [x0, #0x8c0]
L0044  bl       ext_0003
L0045  adrp     x0, ext_0001
L0046  ldr      x0, [x0, #0x8e0]
L0047  bl       ext_0003
L0048  adrp     x0, ext_0002
L0049  ldr      x0, [x0, #0x668]
L0050  bl       ext_0003
L0051  adrp     x0, ext_0002
L0052  ldr      x0, [x0, #0x670]
L0053  bl       ext_0003
L0054  mov      w8, #1
L0055  strb     w8, [x23, #0xcbc]
L0056  ldr      x0, [x22]
L0057  stp      xzr, xzr, [sp, #0x28]
L0058  str      xzr, [sp, #0x20]
L0059  bl       ext_0004
L0060  ldr      x1, [x19]
L0061  mov      x19, x0
L0062  bl       ext_0005
L0063  ldr      x0, [x21, #0x40]
L0064  cbz      x0, L0175
L0065  adrp     x8, ext_0002
L0066  ldr      x8, [x8, #0x638]
L0067  mov      w1, w20
L0068  ldr      x2, [x8]
L0069  bl       ext_0006
L0070  tbz      w0, #0, L0129
L0071  ldr      x0, [x21, #0x40]
L0072  cbz      x0, L0175
L0073  adrp     x8, ext_0002
L0074  ldr      x8, [x8, #0x640]
L0075  mov      w1, w20
L0076  ldr      x2, [x8]
L0077  bl       ext_0007
L0078  cbz      x0, L0175
L0079  adrp     x8, ext_0001
L0080  ldr      x8, [x8, #0x8b8]
L0081  adrp     x20, ext_0001
L0082  adrp     x21, ext_0001
L0083  adrp     x23, ext_0002
L0084  adrp     x22, ext_0002
L0085  ldr      x20, [x20, #0x8a0]
L0086  ldr      x21, [x21, #0x8b0]
L0087  ldr      x23, [x23, #0x670]
L0088  ldr      x22, [x22, #0x660]
L0089  ldr      x1, [x8]
L0090  adrp     x25, ext_0002
L0091  adrp     x24, ext_0002
L0092  adrp     x26, ext_0001
L0093  ldr      x25, [x25, #0x658]
L0094  ldr      x24, [x24, #0x668]
L0095  ldr      x26, [x26, #0x898]
L0096  add      x8, sp, #8
L0097  bl       ext_0008
L0098  ldur     q0, [sp, #8]
L0099  ldr      x8, [sp, #0x18]
L0100  str      q0, [sp, #0x20]
L0101  str      x8, [sp, #0x30]
L0102  ldr      x1, [x20]
L0103  add      x0, sp, #0x20
L0104  bl       ext_0009
L0105  tbz      w0, #0, L0131
L0106  cbz      x19, L0173
L0107  ldr      w10, [x19, #0x1c]
L0108  ldr      x1, [sp, #0x30]
L0109  ldr      x8, [x19, #0x10]
L0110  ldr      x9, [x21]
L0111  add      w10, w10, #1
L0112  str      w10, [x19, #0x1c]
L0113  cbz      x8, L0174
L0114  ldrsw    x10, [x19, #0x18]
L0115  ldr      w11, [x8, #0x18]
L0116  cmp      w10, w11
L0117  b.hs     L0123
L0118  add      w9, w10, #1
L0119  add      x8, x8, x10, lsl #3
L0120  str      w9, [x19, #0x18]
L0121  str      x1, [x8, #0x20]
L0122  b        L0102
L0123  ldr      x8, [x9, #0x20]
L0124  ldr      x8, [x8, #0xc0]
L0125  ldr      x2, [x8, #0x70]
L0126  mov      x0, x19
L0127  bl       ext_0010
L0128  b        L0102
L0129  mov      x19, xzr
L0130  b        L0165
L0131  ldr      x1, [x26]
L0132  add      x0, sp, #0x20
L0133  bl       ext_0011
L0134  ldr      x8, [x23]
L0135  ldr      w9, [x8, #0xe0]
L0136  cbnz     w9, L0140
L0137  mov      x0, x8
L0138  bl       ext_0012
L0139  ldr      x8, [x23]
L0140  ldr      x9, [x8, #0xb8]
L0141  ldr      x20, [x9, #8]
L0142  cbnz     x20, L0160
L0143  ldr      w9, [x8, #0xe0]
L0144  cbnz     w9, L0148
L0145  mov      x0, x8
L0146  bl       ext_0012
L0147  ldr      x8, [x23]
L0148  ldr      x8, [x8, #0xb8]
L0149  ldr      x0, [x25]
L0150  ldr      x21, [x8]
L0151  bl       ext_0004
L0152  ldr      x2, [x24]
L0153  mov      x1, x21
L0154  mov      x3, xzr
L0155  mov      x20, x0
L0156  bl       ext_0013
L0157  ldr      x8, [x23]
L0158  ldr      x8, [x8, #0xb8]
L0159  str      x20, [x8, #8]
L0160  cbz      x19, L0175
L0161  ldr      x2, [x22]
L0162  mov      x0, x19
L0163  mov      x1, x20
L0164  bl       ext_0014
L0165  mov      x0, x19
L0166  ldp      x19, x30, [sp, #0x80]
L0167  ldp      x21, x20, [sp, #0x70]
L0168  ldp      x23, x22, [sp, #0x60]
L0169  ldp      x25, x24, [sp, #0x50]
L0170  ldr      x26, [sp, #0x40]
L0171  add      sp, sp, #0x90
L0172  ret
L0173  bl       ext_0015
L0174  bl       ext_0015
L0175  bl       ext_0015
L0176  b        L0178
L0177  b        L0178
L0178  mov      x20, x0
L0179  cmp      w1, #1
L0180  b.ne     L0191
L0181  mov      x0, x20
L0182  bl       ext_0016
L0183  ldr      x21, [x0]
L0184  bl       ext_0017
L0185  ldr      x1, [x26]
L0186  add      x0, sp, #0x20
L0187  bl       ext_0011
L0188  cbz      x21, L0134
L0189  mov      x0, x21
L0190  bl       ext_0018
L0191  mov      x21, xzr
L0192  b        L0194
L0193  mov      x20, x0
L0194  ldr      x1, [x26]
L0195  add      x0, sp, #0x20
L0196  bl       ext_0011
L0197  cbnz     x21, L0200
L0198  mov      x0, x20
L0199  bl       ext_0019
L0200  mov      x0, x21
L0201  bl       ext_0018
L0202  bl       ext_0020
