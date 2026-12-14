; 14207  C4Game.WelfareDataMgr::UpdateSignInData
L0000  sub      sp, sp, #0x60
L0001  str      x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_0000
L0007  ldrb     w8, [x21, #0xa76]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0037
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xfc8]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0xbb0]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x5e0]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0003
L0021  ldr      x0, [x0, #0xbb8]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0001
L0024  ldr      x0, [x0, #0xfd0]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0001
L0027  ldr      x0, [x0, #0xfd8]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0001
L0030  ldr      x0, [x0, #0xfe0]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0004
L0033  ldr      x0, [x0, #0xe28]
L0034  bl       ext_0002
L0035  mov      w8, #1
L0036  strb     w8, [x21, #0xa76]
L0037  str      xzr, [sp, #0x18]
L0038  str      xzr, [sp, #8]
L0039  ldr      x8, [x20, #0x80]
L0040  str      x19, [x20, #0x90]
L0041  cbz      x8, L0219
L0042  ldp      w2, w9, [x8, #0x18]
L0043  add      w9, w9, #1
L0044  cmp      w2, #1
L0045  stp      wzr, w9, [x8, #0x18]
L0046  b.lt     L0051
L0047  ldr      x0, [x8, #0x10]
L0048  mov      w1, wzr
L0049  mov      x3, xzr
L0050  bl       ext_0005
L0051  ldr      x8, [x20, #0x88]
L0052  cbz      x8, L0219
L0053  ldp      w2, w9, [x8, #0x18]
L0054  add      w9, w9, #1
L0055  cmp      w2, #1
L0056  stp      wzr, w9, [x8, #0x18]
L0057  b.lt     L0062
L0058  ldr      x0, [x8, #0x10]
L0059  mov      w1, wzr
L0060  mov      x3, xzr
L0061  bl       ext_0005
L0062  cbz      x19, L0219
L0063  ldr      w8, [x19, #0x14]
L0064  adrp     x22, ext_0001
L0065  adrp     x23, ext_0004
L0066  adrp     x24, ext_0001
L0067  str      w8, [x20, #0x78]
L0068  ldr      w8, [x19, #0x1c]
L0069  adrp     x25, ext_0001
L0070  ldr      x22, [x22, #0xfc8]
L0071  ldr      x23, [x23, #0xe28]
L0072  ldr      x24, [x24, #0xfe0]
L0073  ldr      x25, [x25, #0xfd0]
L0074  cmp      w8, #1
L0075  b.lt     L0124
L0076  mov      x26, xzr
L0077  ldr      x0, [x22]
L0078  bl       ext_0006
L0079  mov      x1, xzr
L0080  mov      x21, x0
L0081  bl       ext_0007
L0082  str      x21, [sp, #0x18]
L0083  ldr      x8, [x19, #0x20]
L0084  cbz      x8, L0219
L0085  ldr      w9, [x8, #0x18]
L0086  cmp      x26, x9
L0087  b.hs     L0220
L0088  ldr      x0, [x23]
L0089  add      x8, x8, x26, lsl #3
L0090  ldr      x21, [x8, #0x20]
L0091  ldr      w9, [x0, #0xe0]
L0092  cbnz     w9, L0094
L0093  bl       ext_0008
L0094  ldr      x2, [x24]
L0095  add      x1, sp, #0x18
L0096  mov      x0, x21
L0097  bl       ext_0009
L0098  ldr      x0, [x20, #0x80]
L0099  cbz      x0, L0219
L0100  ldr      w10, [x0, #0x1c]
L0101  ldr      x1, [sp, #0x18]
L0102  ldr      x8, [x0, #0x10]
L0103  ldr      x9, [x25]
L0104  add      w10, w10, #1
L0105  str      w10, [x0, #0x1c]
L0106  cbz      x8, L0219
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
L0119  bl       ext_0010
L0120  ldrsw    x8, [x19, #0x1c]
L0121  add      x26, x26, #1
L0122  cmp      x26, x8
L0123  b.lt     L0077
L0124  ldrsh    w8, [x19, #0x28]
L0125  cmp      w8, #1
L0126  b.lt     L0175
L0127  mov      x26, xzr
L0128  ldr      x0, [x22]
L0129  bl       ext_0006
L0130  mov      x1, xzr
L0131  mov      x21, x0
L0132  bl       ext_0007
L0133  str      x21, [sp, #8]
L0134  ldr      x8, [x19, #0x30]
L0135  cbz      x8, L0219
L0136  ldr      w9, [x8, #0x18]
L0137  cmp      x26, x9
L0138  b.hs     L0220
L0139  ldr      x0, [x23]
L0140  add      x8, x8, x26, lsl #3
L0141  ldr      x21, [x8, #0x20]
L0142  ldr      w9, [x0, #0xe0]
L0143  cbnz     w9, L0145
L0144  bl       ext_0008
L0145  ldr      x2, [x24]
L0146  add      x1, sp, #8
L0147  mov      x0, x21
L0148  bl       ext_0009
L0149  ldr      x0, [x20, #0x88]
L0150  cbz      x0, L0219
L0151  ldr      w10, [x0, #0x1c]
L0152  ldr      x1, [sp, #8]
L0153  ldr      x8, [x0, #0x10]
L0154  ldr      x9, [x25]
L0155  add      w10, w10, #1
L0156  str      w10, [x0, #0x1c]
L0157  cbz      x8, L0219
L0158  ldrsw    x10, [x0, #0x18]
L0159  ldr      w11, [x8, #0x18]
L0160  cmp      w10, w11
L0161  b.hs     L0167
L0162  add      w9, w10, #1
L0163  add      x8, x8, x10, lsl #3
L0164  str      w9, [x0, #0x18]
L0165  str      x1, [x8, #0x20]
L0166  b        L0171
L0167  ldr      x8, [x9, #0x20]
L0168  ldr      x8, [x8, #0xc0]
L0169  ldr      x2, [x8, #0x70]
L0170  bl       ext_0010
L0171  ldrsh    x8, [x19, #0x28]
L0172  add      x26, x26, #1
L0173  cmp      x26, x8
L0174  b.lt     L0128
L0175  adrp     x8, ext_0004
L0176  ldr      x8, [x8, #0x5e0]
L0177  adrp     x19, ext_0003
L0178  ldr      x0, [x8]
L0179  ldr      w8, [x0, #0xe0]
L0180  ldr      x19, [x19, #0xbb0]
L0181  cbnz     w8, L0183
L0182  bl       ext_0008
L0183  ldr      x0, [x19]
L0184  bl       ext_0011
L0185  cbz      x0, L0219
L0186  adrp     x10, ext_0003
L0187  ldr      x8, [x0]
L0188  ldr      x10, [x10, #0xbb8]
L0189  mov      x19, x0
L0190  ldrh     w9, [x8, #0x12e]
L0191  ldr      x1, [x10]
L0192  cbz      x9, L0201
L0193  ldr      x10, [x8, #0xb0]
L0194  add      x10, x10, #8
L0195  ldur     x11, [x10, #-8]
L0196  cmp      x11, x1
L0197  b.eq     L0205
L0198  subs     x9, x9, #1
L0199  add      x10, x10, #0x10
L0200  b.ne     L0195
L0201  mov      w2, #1
L0202  mov      x0, x19
L0203  bl       ext_0012
L0204  b        L0209
L0205  ldr      w9, [x10]
L0206  add      w9, w9, #1
L0207  add      x8, x8, w9, sxtw #4
L0208  add      x0, x8, #0x138
L0209  ldp      x8, x1, [x0]
L0210  mov      x0, x19
L0211  blr      x8
L0212  ldp      x19, x30, [sp, #0x50]
L0213  ldp      x21, x20, [sp, #0x40]
L0214  ldp      x23, x22, [sp, #0x30]
L0215  ldp      x25, x24, [sp, #0x20]
L0216  ldr      x26, [sp, #0x10]
L0217  add      sp, sp, #0x60
L0218  ret
L0219  bl       ext_0013
L0220  bl       ext_0014

; 14208  C4Game.WelfareDataMgr::IsSignInEnd
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0xa77]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x608]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0xff0]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xa77]
L0014  ldr      x8, [x19, #0x90]
L0015  cbz      x8, L0034
L0016  ldr      x9, [x19, #0x80]
L0017  cbz      x9, L0040
L0018  ldr      w10, [x8, #0x14]
L0019  ldr      w9, [x9, #0x18]
L0020  cmp      w10, w9
L0021  b.lt     L0034
L0022  adrp     x9, ext_0003
L0023  ldr      x9, [x9, #0xff0]
L0024  ldr      w19, [x8, #0x18]
L0025  ldr      x0, [x9]
L0026  ldr      w9, [x0, #0xe0]
L0027  cbnz     w9, L0029
L0028  bl       ext_0004
L0029  mov      x0, xzr
L0030  bl       TimeUtil::GetServerSeconds@M2622
L0031  sub      w8, w19, w0
L0032  cmp      w8, #1
L0033  b.lt     L0038
L0034  mov      w0, wzr
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x20, [sp], #0x20
L0037  ret
L0038  mov      w0, #1
L0039  b        L0035
L0040  bl       ext_0005

; 14209  C4Game.WelfareDataMgr::IsCanSignIn
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xa78]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x608]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x618]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xa78]
L0016  mov      x0, x19
L0017  bl       WelfareDataMgr::IsSignInEnd@M14208
L0018  tbnz     w0, #0, L0056
L0019  ldr      x0, [x19, #0x80]
L0020  cbz      x0, L0055
L0021  adrp     x22, ext_0001
L0022  ldr      x22, [x22, #0x618]
L0023  mov      w21, wzr
L0024  ldr      w8, [x0, #0x18]
L0025  cmp      w21, w8
L0026  b.ge     L0038
L0027  ldr      x2, [x22]
L0028  mov      w1, w21
L0029  bl       ext_0003
L0030  cbz      x0, L0055
L0031  ldrb     w8, [x0, #0x12]
L0032  cmp      w8, #2
L0033  b.eq     L0058
L0034  ldr      x0, [x19, #0x80]
L0035  add      w21, w21, #1
L0036  cbnz     x0, L0024
L0037  b        L0055
L0038  tbnz     w20, #0, L0056
L0039  ldr      x0, [x19, #0x88]
L0040  cbz      x0, L0055
L0041  mov      w20, wzr
L0042  ldr      w8, [x0, #0x18]
L0043  cmp      w20, w8
L0044  b.ge     L0056
L0045  ldr      x2, [x22]
L0046  mov      w1, w20
L0047  bl       ext_0003
L0048  cbz      x0, L0055
L0049  ldrb     w8, [x0, #0x12]
L0050  cmp      w8, #2
L0051  b.eq     L0058
L0052  ldr      x0, [x19, #0x88]
L0053  add      w20, w20, #1
L0054  cbnz     x0, L0042
L0055  bl       ext_0004
L0056  mov      w0, wzr
L0057  b        L0059
L0058  mov      w0, #1
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  ldr      x22, [sp], #0x30
L0062  ret

; 14298  C4Game.WelfareDataMgr::UpdateSevenDayLoginActCfg
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x22, #0xab3]
L0006  ldr      x21, [x21, #0xe28]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0xbb0]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x5e0]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0002
L0017  ldr      x0, [x0, #0xbb8]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0x230]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0001
L0023  ldr      x0, [x0, #0xe28]
L0024  bl       ext_0003
L0025  mov      w8, #1
L0026  strb     w8, [x22, #0xab3]
L0027  ldr      x0, [x21]
L0028  adrp     x21, ext_0004
L0029  adrp     x22, ext_0001
L0030  add      x20, x20, #0x208
L0031  ldr      w8, [x0, #0xe0]
L0032  ldr      x21, [x21, #0x230]
L0033  ldr      x22, [x22, #0x5e0]
L0034  cbnz     w8, L0036
L0035  bl       ext_0005
L0036  ldr      x2, [x21]
L0037  adrp     x21, ext_0002
L0038  ldr      x21, [x21, #0xbb0]
L0039  mov      x0, x19
L0040  mov      x1, x20
L0041  bl       ext_0006
L0042  ldr      x0, [x22]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0046
L0045  bl       ext_0005
L0046  ldr      x0, [x21]
L0047  bl       ext_0007
L0048  cbz      x0, L0078
L0049  adrp     x10, ext_0002
L0050  ldr      x8, [x0]
L0051  ldr      x10, [x10, #0xbb8]
L0052  mov      x19, x0
L0053  ldrh     w9, [x8, #0x12e]
L0054  ldr      x1, [x10]
L0055  cbz      x9, L0064
L0056  ldr      x10, [x8, #0xb0]
L0057  add      x10, x10, #8
L0058  ldur     x11, [x10, #-8]
L0059  cmp      x11, x1
L0060  b.eq     L0068
L0061  subs     x9, x9, #1
L0062  add      x10, x10, #0x10
L0063  b.ne     L0058
L0064  mov      w2, #0x2e
L0065  mov      x0, x19
L0066  bl       ext_0008
L0067  b        L0072
L0068  ldr      w9, [x10]
L0069  add      w9, w9, #0x2e
L0070  add      x8, x8, w9, sxtw #4
L0071  add      x0, x8, #0x138
L0072  ldp      x2, x1, [x0]
L0073  mov      x0, x19
L0074  ldp      x19, x30, [sp, #0x20]
L0075  ldp      x21, x20, [sp, #0x10]
L0076  ldr      x22, [sp], #0x30
L0077  br       x2
L0078  bl       ext_0009

; 14299  C4Game.WelfareDataMgr::UpdateSevenDayLoginActData
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xab4]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x1d8]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0xbb0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0004
L0015  ldr      x0, [x0, #0x5e0]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0xbb8]
L0019  bl       ext_0002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xab4]
L0022  cbz      x19, L0089
L0023  ldr      w8, [x19, #0x18]
L0024  cbz      w8, L0049
L0025  adrp     x21, ext_0001
L0026  ldr      x21, [x21, #0x1d8]
L0027  mov      x8, xzr
L0028  mov      w22, #1
L0029  ldr      x9, [x19, #0x20]
L0030  cbz      x9, L0089
L0031  ldr      w10, [x9, #0x18]
L0032  sub      w11, w22, #1
L0033  cmp      w11, w10
L0034  b.hs     L0090
L0035  add      x8, x9, x8, lsl #3
L0036  ldr      x8, [x8, #0x20]
L0037  cbz      x8, L0089
L0038  ldr      x0, [x20, #0x210]
L0039  cbz      x0, L0089
L0040  ldr      w1, [x8, #0x10]
L0041  ldr      x3, [x21]
L0042  ldrb     w2, [x8, #0x14]
L0043  bl       ext_0005
L0044  ldr      w9, [x19, #0x18]
L0045  sxtw     x8, w22
L0046  add      w22, w22, #1
L0047  cmp      x8, x9
L0048  b.lt     L0029
L0049  adrp     x8, ext_0004
L0050  ldr      x8, [x8, #0x5e0]
L0051  adrp     x19, ext_0003
L0052  ldr      x0, [x8]
L0053  ldr      w8, [x0, #0xe0]
L0054  ldr      x19, [x19, #0xbb0]
L0055  cbnz     w8, L0057
L0056  bl       ext_0006
L0057  ldr      x0, [x19]
L0058  bl       ext_0007
L0059  cbz      x0, L0089
L0060  adrp     x10, ext_0003
L0061  ldr      x8, [x0]
L0062  ldr      x10, [x10, #0xbb8]
L0063  mov      x19, x0
L0064  ldrh     w9, [x8, #0x12e]
L0065  ldr      x1, [x10]
L0066  cbz      x9, L0075
L0067  ldr      x10, [x8, #0xb0]
L0068  add      x10, x10, #8
L0069  ldur     x11, [x10, #-8]
L0070  cmp      x11, x1
L0071  b.eq     L0079
L0072  subs     x9, x9, #1
L0073  add      x10, x10, #0x10
L0074  b.ne     L0069
L0075  mov      w2, #0x2f
L0076  mov      x0, x19
L0077  bl       ext_0008
L0078  b        L0083
L0079  ldr      w9, [x10]
L0080  add      w9, w9, #0x2f
L0081  add      x8, x8, w9, sxtw #4
L0082  add      x0, x8, #0x138
L0083  ldp      x2, x1, [x0]
L0084  mov      x0, x19
L0085  ldp      x19, x30, [sp, #0x20]
L0086  ldp      x21, x20, [sp, #0x10]
L0087  ldr      x22, [sp], #0x30
L0088  br       x2
L0089  bl       ext_0009
L0090  bl       ext_0010

; 14300  C4Game.WelfareDataMgr::GetSevenDayloginStatu
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xab5]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x1e0]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xab5]
L0013  strb     wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0x210]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0x1e0]
L0018  add      x2, sp, #0xc
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_0003
L0022  ldrb     w8, [sp, #0xc]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     w0, w8, wzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_0004

; 14301  C4Game.WelfareDataMgr::CheckSevenDayLoginRedPoint
L0000  sub      sp, sp, #0x60
L0001  str      x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0xab6]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x1e8]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x1f0]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x1f8]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0x200]
L0018  bl       ext_0002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xab6]
L0021  movi     v0.2d, #0000000000000000
L0022  stp      q0, q0, [sp, #0x20]
L0023  ldr      x0, [x19, #0x210]
L0024  cbz      x0, L0048
L0025  adrp     x8, ext_0001
L0026  ldr      x8, [x8, #0x1e8]
L0027  adrp     x19, ext_0001
L0028  ldr      x1, [x8]
L0029  ldr      x19, [x19, #0x1f0]
L0030  mov      x8, sp
L0031  bl       ext_0003
L0032  ldp      q0, q1, [sp]
L0033  stp      q0, q1, [sp, #0x20]
L0034  ldr      x1, [x19]
L0035  add      x0, sp, #0x20
L0036  bl       ext_0004
L0037  tbz      w0, #0, L0043
L0038  ldrb     w8, [sp, #0x34]
L0039  cmp      w8, #2
L0040  b.ne     L0034
L0041  mov      w0, #1
L0042  b        L0044
L0043  mov      w0, wzr
L0044  ldp      x19, x30, [sp, #0x50]
L0045  ldr      x20, [sp, #0x40]
L0046  add      sp, sp, #0x60
L0047  ret
L0048  bl       ext_0005

; 14302  C4Game.WelfareDataMgr::GetSevenDayLoginDayCnt
L0000  sub      sp, sp, #0x60
L0001  stp      x21, x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0xab7]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x1e8]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x1f0]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x1f8]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0x200]
L0018  bl       ext_0002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xab7]
L0021  movi     v0.2d, #0000000000000000
L0022  stp      q0, q0, [sp, #0x20]
L0023  ldr      x0, [x19, #0x210]
L0024  cbz      x0, L0053
L0025  adrp     x8, ext_0001
L0026  ldr      x8, [x8, #0x1e8]
L0027  adrp     x20, ext_0001
L0028  ldr      x1, [x8]
L0029  ldr      x20, [x20, #0x1f0]
L0030  mov      x8, sp
L0031  bl       ext_0003
L0032  ldp      q0, q1, [sp]
L0033  ldr      x1, [x20]
L0034  add      x0, sp, #0x20
L0035  stp      q0, q1, [sp, #0x20]
L0036  bl       ext_0004
L0037  mov      w19, wzr
L0038  tbz      w0, #0, L0048
L0039  mov      x21, #0x200000000
L0040  ldr      x8, [sp, #0x30]
L0041  ldr      x1, [x20]
L0042  add      x0, sp, #0x20
L0043  and      x8, x8, #0xfe00000000
L0044  cmp      x8, x21
L0045  cinc     w19, w19, eq
L0046  bl       ext_0004
L0047  tbnz     w0, #0, L0040
L0048  mov      w0, w19
L0049  ldp      x19, x30, [sp, #0x50]
L0050  ldp      x21, x20, [sp, #0x40]
L0051  add      sp, sp, #0x60
L0052  ret
L0053  bl       ext_0005

; 14303  C4Game.WelfareDataMgr::CheckSevenDayLoginActIsOver
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x208]
L0003  cbz      x8, L0027
L0004  mov      x19, x0
L0005  mov      x20, xzr
L0006  ldr      w9, [x8, #0x14]
L0007  cmp      w20, w9
L0008  b.ge     L0029
L0009  ldr      x8, [x8, #0x18]
L0010  cbz      x8, L0026
L0011  ldr      w9, [x8, #0x18]
L0012  cmp      w20, w9
L0013  b.hs     L0033
L0014  add      x8, x8, x20, lsl #3
L0015  ldr      x8, [x8, #0x20]
L0016  cbz      x8, L0026
L0017  ldr      w1, [x8, #0x14]
L0018  mov      x0, x19
L0019  bl       WelfareDataMgr::GetSevenDayloginStatu@M14300
L0020  and      w8, w0, #0xff
L0021  cmp      w8, #3
L0022  b.ne     L0027
L0023  ldr      x8, [x19, #0x208]
L0024  add      x20, x20, #1
L0025  cbnz     x8, L0006
L0026  bl       ext_0000
L0027  mov      w0, wzr
L0028  b        L0030
L0029  mov      w0, #1
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldr      x20, [sp], #0x20
L0032  ret
L0033  bl       ext_0001
