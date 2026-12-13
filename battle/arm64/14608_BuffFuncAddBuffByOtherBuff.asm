; 98624  BuffFuncAddBuffByOtherBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc8f]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x508]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xa28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xab0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00023
L0020  ldr      x0, [x0, #0x558]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xc8f]
L0024  ldr      x8, [x19, #0x18]
L0025  cbz      x8, L0218
L0026  ldr      x21, [x8, #0x18]
L0027  cbz      x21, L0218
L0028  adrp     x20, ext_00001
L0029  ldr      x20, [x20, #0x698]
L0030  ldr      x0, [x20]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  ldr      w8, [x21, #0x18]
L0035  cbz      w8, L0219
L0036  add      x0, x21, #0x20
L0037  mov      x1, xzr
L0038  bl       FP::AsInt
L0039  ldr      x8, [x19, #0x18]
L0040  str      w0, [x19, #0x38]
L0041  cbz      x8, L0218
L0042  ldr      x8, [x8, #0x18]
L0043  cbz      x8, L0218
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w9, #1
L0046  b.ls     L0219
L0047  adrp     x21, ext_00023
L0048  ldr      x21, [x21, #0x558]
L0049  add      x0, x8, #0x28
L0050  mov      x1, xzr
L0051  bl       FP::AsInt
L0052  cmp      w0, #1
L0053  b.lt     L0076
L0054  mov      w1, w0
L0055  ldr      x0, [x19, #0x40]
L0056  cbz      x0, L0218
L0057  ldr      w10, [x0, #0x1c]
L0058  ldr      x8, [x0, #0x10]
L0059  ldr      x9, [x21]
L0060  add      w10, w10, #1
L0061  str      w10, [x0, #0x1c]
L0062  cbz      x8, L0218
L0063  ldrsw    x10, [x0, #0x18]
L0064  ldr      w11, [x8, #0x18]
L0065  cmp      w10, w11
L0066  b.hs     L0072
L0067  add      w9, w10, #1
L0068  add      x8, x8, x10, lsl #2
L0069  str      w9, [x0, #0x18]
L0070  str      w1, [x8, #0x20]
L0071  b        L0076
L0072  ldr      x8, [x9, #0x20]
L0073  ldr      x8, [x8, #0xc0]
L0074  ldr      x2, [x8, #0x70]
L0075  bl       ext_00088
L0076  ldr      x8, [x19, #0x18]
L0077  cbz      x8, L0218
L0078  ldr      x22, [x8, #0x18]
L0079  cbz      x22, L0218
L0080  ldr      x0, [x20]
L0081  ldr      w8, [x0, #0xe0]
L0082  cbnz     w8, L0084
L0083  bl       ext_00016
L0084  ldr      w8, [x22, #0x18]
L0085  cmp      w8, #2
L0086  b.ls     L0219
L0087  add      x0, x22, #0x30
L0088  mov      x1, xzr
L0089  bl       FP::AsInt
L0090  cmp      w0, #1
L0091  b.lt     L0114
L0092  mov      w1, w0
L0093  ldr      x0, [x19, #0x40]
L0094  cbz      x0, L0218
L0095  ldr      w10, [x0, #0x1c]
L0096  ldr      x8, [x0, #0x10]
L0097  ldr      x9, [x21]
L0098  add      w10, w10, #1
L0099  str      w10, [x0, #0x1c]
L0100  cbz      x8, L0218
L0101  ldrsw    x10, [x0, #0x18]
L0102  ldr      w11, [x8, #0x18]
L0103  cmp      w10, w11
L0104  b.hs     L0110
L0105  add      w9, w10, #1
L0106  add      x8, x8, x10, lsl #2
L0107  str      w9, [x0, #0x18]
L0108  str      w1, [x8, #0x20]
L0109  b        L0114
L0110  ldr      x8, [x9, #0x20]
L0111  ldr      x8, [x8, #0xc0]
L0112  ldr      x2, [x8, #0x70]
L0113  bl       ext_00088
L0114  ldr      x8, [x19, #0x18]
L0115  cbz      x8, L0218
L0116  ldr      x22, [x8, #0x18]
L0117  cbz      x22, L0218
L0118  ldr      x0, [x20]
L0119  ldr      w8, [x0, #0xe0]
L0120  cbnz     w8, L0122
L0121  bl       ext_00016
L0122  ldr      w8, [x22, #0x18]
L0123  cmp      w8, #3
L0124  b.ls     L0219
L0125  add      x0, x22, #0x38
L0126  mov      x1, xzr
L0127  bl       FP::AsInt
L0128  cmp      w0, #1
L0129  b.lt     L0152
L0130  mov      w1, w0
L0131  ldr      x0, [x19, #0x40]
L0132  cbz      x0, L0218
L0133  ldr      w10, [x0, #0x1c]
L0134  ldr      x8, [x0, #0x10]
L0135  ldr      x9, [x21]
L0136  add      w10, w10, #1
L0137  str      w10, [x0, #0x1c]
L0138  cbz      x8, L0218
L0139  ldrsw    x10, [x0, #0x18]
L0140  ldr      w11, [x8, #0x18]
L0141  cmp      w10, w11
L0142  b.hs     L0148
L0143  add      w9, w10, #1
L0144  add      x8, x8, x10, lsl #2
L0145  str      w9, [x0, #0x18]
L0146  str      w1, [x8, #0x20]
L0147  b        L0152
L0148  ldr      x8, [x9, #0x20]
L0149  ldr      x8, [x8, #0xc0]
L0150  ldr      x2, [x8, #0x70]
L0151  bl       ext_00088
L0152  ldr      x8, [x19, #0x18]
L0153  cbz      x8, L0218
L0154  ldr      x22, [x8, #0x18]
L0155  cbz      x22, L0218
L0156  ldr      x0, [x20]
L0157  ldr      w8, [x0, #0xe0]
L0158  cbnz     w8, L0160
L0159  bl       ext_00016
L0160  ldr      w8, [x22, #0x18]
L0161  cmp      w8, #4
L0162  b.ls     L0219
L0163  add      x0, x22, #0x40
L0164  mov      x1, xzr
L0165  bl       FP::AsInt
L0166  cmp      w0, #1
L0167  b.lt     L0190
L0168  mov      w1, w0
L0169  ldr      x0, [x19, #0x40]
L0170  cbz      x0, L0218
L0171  ldr      w10, [x0, #0x1c]
L0172  ldr      x8, [x0, #0x10]
L0173  ldr      x9, [x21]
L0174  add      w10, w10, #1
L0175  str      w10, [x0, #0x1c]
L0176  cbz      x8, L0218
L0177  ldrsw    x10, [x0, #0x18]
L0178  ldr      w11, [x8, #0x18]
L0179  cmp      w10, w11
L0180  b.hs     L0186
L0181  add      w9, w10, #1
L0182  add      x8, x8, x10, lsl #2
L0183  str      w9, [x0, #0x18]
L0184  str      w1, [x8, #0x20]
L0185  b        L0190
L0186  ldr      x8, [x9, #0x20]
L0187  ldr      x8, [x8, #0xc0]
L0188  ldr      x2, [x8, #0x70]
L0189  bl       ext_00088
L0190  mov      x0, x19
L0191  bl       BuffFuncAddBuffByOtherBuff::InitBuff
L0192  ldr      x8, [x19, #0x20]
L0193  cbz      x8, L0218
L0194  adrp     x9, ext_00023
L0195  ldr      x9, [x9, #0x508]
L0196  adrp     x21, ext_00184
L0197  ldr      x20, [x8, #0x200]
L0198  ldr      x0, [x9]
L0199  ldr      x21, [x21, #0xab0]
L0200  bl       ext_00004
L0201  ldr      x2, [x21]
L0202  mov      x1, x19
L0203  mov      x3, xzr
L0204  mov      x21, x0
L0205  bl       ext_00199
L0206  cbz      x20, L0218
L0207  adrp     x8, ext_00184
L0208  ldr      x8, [x8, #0xa28]
L0209  ldr      x3, [x19, #0x20]
L0210  mov      x0, x20
L0211  mov      x2, x21
L0212  ldr      x4, [x8]
L0213  ldp      x19, x30, [sp, #0x20]
L0214  ldp      x21, x20, [sp, #0x10]
L0215  mov      w1, #0x2c
L0216  ldr      x22, [sp], #0x30
L0217  b        ext_00200
L0218  bl       ext_00011
L0219  bl       ext_00012

; 98625  BuffFuncAddBuffByOtherBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc90]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xab0]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xc90]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0041
L0019  adrp     x9, ext_00023
L0020  ldr      x9, [x9, #0x508]
L0021  adrp     x21, ext_00184
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0xab0]
L0025  bl       ext_00004
L0026  ldr      x2, [x21]
L0027  mov      x1, x19
L0028  mov      x3, xzr
L0029  mov      x21, x0
L0030  bl       ext_00199
L0031  cbz      x20, L0041
L0032  adrp     x8, ext_00184
L0033  ldr      x8, [x8, #0xa38]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      w1, #0x2c
L0036  mov      x0, x20
L0037  ldr      x3, [x8]
L0038  mov      x2, x21
L0039  ldp      x21, x20, [sp], #0x20
L0040  b        ext_00201
L0041  bl       ext_00011

; 98626  BuffFuncAddBuffByOtherBuff::InitBuff()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x20]
L0003  cbz      x8, L0025
L0004  mov      x19, x0
L0005  ldr      x0, [x8, #0xa0]
L0006  cbz      x0, L0025
L0007  ldr      w1, [x19, #0x38]
L0008  mov      x2, xzr
L0009  bl       BuffManger::GetBuffItem
L0010  cbz      x0, L0022
L0011  ldr      w8, [x0, #0x10]
L0012  cmp      w8, #1
L0013  str      w8, [x19, #0x48]
L0014  b.lt     L0022
L0015  mov      w20, wzr
L0016  mov      x0, x19
L0017  bl       BuffFuncAddBuffByOtherBuff::AddBBuff
L0018  ldr      w8, [x19, #0x48]
L0019  add      w20, w20, #1
L0020  cmp      w20, w8
L0021  b.lt     L0016
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldr      x20, [sp], #0x20
L0024  ret
L0025  bl       ext_00011

; 98627  BuffFuncAddBuffByOtherBuff::AddBBuff()
L0000  sub      sp, sp, #0x60
L0001  stp      x21, x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc91]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x4c8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x4d0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x4d8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x4e0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xc91]
L0021  stp      xzr, xzr, [sp, #0x28]
L0022  str      xzr, [sp, #0x20]
L0023  ldr      x0, [x19, #0x40]
L0024  cbz      x0, L0063
L0025  adrp     x8, ext_00202
L0026  ldr      x8, [x8, #0x4e0]
L0027  adrp     x21, ext_00202
L0028  adrp     x20, ext_00202
L0029  ldr      x1, [x8]
L0030  ldr      x21, [x21, #0x4d0]
L0031  ldr      x20, [x20, #0x4c8]
L0032  add      x8, sp, #8
L0033  bl       ext_00203
L0034  ldur     q0, [sp, #8]
L0035  ldr      x8, [sp, #0x18]
L0036  str      q0, [sp, #0x20]
L0037  str      x8, [sp, #0x30]
L0038  ldr      x1, [x21]
L0039  add      x0, sp, #0x20
L0040  bl       ext_00204
L0041  tbz      w0, #0, L0054
L0042  ldr      x2, [x19, #0x20]
L0043  cbz      x2, L0061
L0044  ldr      x0, [x2, #0xa0]
L0045  cbz      x0, L0062
L0046  ldr      w1, [sp, #0x30]
L0047  mov      w3, wzr
L0048  mov      w4, wzr
L0049  mov      w5, wzr
L0050  mov      w6, wzr
L0051  mov      x7, xzr
L0052  bl       BuffManger::AddBuff
L0053  b        L0038
L0054  ldr      x1, [x20]
L0055  add      x0, sp, #0x20
L0056  bl       ext_00205
L0057  ldp      x19, x30, [sp, #0x50]
L0058  ldp      x21, x20, [sp, #0x40]
L0059  add      sp, sp, #0x60
L0060  ret
L0061  bl       ext_00011
L0062  bl       ext_00011
L0063  bl       ext_00011
L0064  b        L0067
L0065  b        L0067
L0066  b        L0067
L0067  mov      x19, x0
L0068  cmp      w1, #1
L0069  b.ne     L0082
L0070  mov      x0, x19
L0071  bl       ext_00129
L0072  ldr      x20, [x0]
L0073  bl       ext_00130
L0074  adrp     x8, ext_00202
L0075  ldr      x8, [x8, #0x4c8]
L0076  add      x0, sp, #0x20
L0077  ldr      x1, [x8]
L0078  bl       ext_00205
L0079  cbz      x20, L0057
L0080  mov      x0, x20
L0081  bl       ext_00131
L0082  mov      x20, xzr
L0083  b        L0085
L0084  mov      x19, x0
L0085  adrp     x8, ext_00202
L0086  ldr      x8, [x8, #0x4c8]
L0087  ldr      x1, [x8]
L0088  add      x0, sp, #0x20
L0089  bl       ext_00205
L0090  cbnz     x20, L0093
L0091  mov      x0, x19
L0092  bl       ext_00132
L0093  mov      x0, x20
L0094  bl       ext_00131
L0095  bl       ext_00133

; 98628  BuffFuncAddBuffByOtherBuff::RemoveBBuffStack(removeCount, minCount)
L0000  sub      sp, sp, #0x90
L0001  str      x26, [sp, #0x40]
L0002  stp      x25, x24, [sp, #0x50]
L0003  stp      x23, x22, [sp, #0x60]
L0004  stp      x21, x20, [sp, #0x70]
L0005  stp      x19, x30, [sp, #0x80]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0xc92]
L0008  mov      w19, w2
L0009  mov      w20, w1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0029
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x4c8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x4d0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x4d8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0x4e0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00023
L0025  ldr      x0, [x0, #0x40]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x22, #0xc92]
L0029  stp      xzr, xzr, [sp, #0x28]
L0030  str      xzr, [sp, #0x20]
L0031  ldr      x0, [x21, #0x40]
L0032  cbz      x0, L0097
L0033  adrp     x8, ext_00202
L0034  ldr      x8, [x8, #0x4e0]
L0035  adrp     x24, ext_00202
L0036  adrp     x25, ext_00023
L0037  adrp     x23, ext_00202
L0038  ldr      x1, [x8]
L0039  ldr      x24, [x24, #0x4d0]
L0040  ldr      x25, [x25, #0x40]
L0041  ldr      x23, [x23, #0x4c8]
L0042  add      x8, sp, #8
L0043  bl       ext_00203
L0044  ldur     q0, [sp, #8]
L0045  ldr      x8, [sp, #0x18]
L0046  str      q0, [sp, #0x20]
L0047  str      x8, [sp, #0x30]
L0048  ldr      x1, [x24]
L0049  add      x0, sp, #0x20
L0050  bl       ext_00204
L0051  tbz      w0, #0, L0083
L0052  ldr      x8, [x21, #0x20]
L0053  cbz      x8, L0093
L0054  ldr      x0, [x8, #0xa0]
L0055  cbz      x0, L0094
L0056  ldr      w22, [sp, #0x30]
L0057  mov      w1, w22
L0058  mov      x2, xzr
L0059  bl       BuffManger::GetBuffItem
L0060  cbz      x0, L0063
L0061  ldr      w26, [x0, #0x10]
L0062  b        L0064
L0063  mov      w26, wzr
L0064  ldr      x0, [x25]
L0065  ldr      w8, [x0, #0xe0]
L0066  cbnz     w8, L0068
L0067  bl       ext_00016
L0068  sub      w0, w26, w20
L0069  mov      w1, w19
L0070  mov      x2, xzr
L0071  bl       ext_00213
L0072  sub      w2, w26, w0
L0073  cmp      w2, #1
L0074  b.lt     L0048
L0075  ldr      x8, [x21, #0x20]
L0076  cbz      x8, L0095
L0077  ldr      x0, [x8, #0xa0]
L0078  cbz      x0, L0096
L0079  mov      w1, w22
L0080  mov      x3, xzr
L0081  bl       BuffManger::RmvBuffStack
L0082  b        L0048
L0083  ldr      x1, [x23]
L0084  add      x0, sp, #0x20
L0085  bl       ext_00205
L0086  ldp      x19, x30, [sp, #0x80]
L0087  ldp      x21, x20, [sp, #0x70]
L0088  ldp      x23, x22, [sp, #0x60]
L0089  ldp      x25, x24, [sp, #0x50]
L0090  ldr      x26, [sp, #0x40]
L0091  add      sp, sp, #0x90
L0092  ret
L0093  bl       ext_00011
L0094  bl       ext_00011
L0095  bl       ext_00011
L0096  bl       ext_00011
L0097  bl       ext_00011
L0098  b        L0106
L0099  b        L0106
L0100  b        L0106
L0101  b        L0106
L0102  b        L0106
L0103  b        L0106
L0104  b        L0106
L0105  b        L0106
L0106  mov      x19, x0
L0107  cmp      w1, #1
L0108  b.ne     L0119
L0109  mov      x0, x19
L0110  bl       ext_00129
L0111  ldr      x20, [x0]
L0112  bl       ext_00130
L0113  ldr      x1, [x23]
L0114  add      x0, sp, #0x20
L0115  bl       ext_00205
L0116  cbz      x20, L0086
L0117  mov      x0, x20
L0118  bl       ext_00131
L0119  mov      x20, xzr
L0120  b        L0122
L0121  mov      x19, x0
L0122  ldr      x1, [x23]
L0123  add      x0, sp, #0x20
L0124  bl       ext_00205
L0125  cbnz     x20, L0128
L0126  mov      x0, x19
L0127  bl       ext_00132
L0128  mov      x0, x20
L0129  bl       ext_00131
L0130  bl       ext_00133

; 98629  BuffFuncAddBuffByOtherBuff::ChangeBuffStackNum(buffId)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      w8, [x0, #0x38]
L0003  cmp      w8, w1
L0004  b.ne     L0025
L0005  ldr      x8, [x0, #0x20]
L0006  mov      x19, x0
L0007  cbz      x8, L0034
L0008  ldr      x0, [x8, #0xa0]
L0009  cbz      x0, L0034
L0010  mov      x2, xzr
L0011  bl       BuffManger::GetBuffItem
L0012  cbz      x0, L0015
L0013  ldr      w2, [x0, #0x10]
L0014  b        L0016
L0015  mov      w2, wzr
L0016  ldr      w8, [x19, #0x48]
L0017  str      w2, [x19, #0x48]
L0018  sub      w20, w2, w8
L0019  cmp      w20, #1
L0020  b.lt     L0028
L0021  mov      x0, x19
L0022  bl       BuffFuncAddBuffByOtherBuff::AddBBuff
L0023  subs     w20, w20, #1
L0024  b.ne     L0021
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldr      x20, [sp], #0x20
L0027  ret
L0028  cbz      w20, L0025
L0029  mov      x0, x19
L0030  ldp      x19, x30, [sp, #0x10]
L0031  neg      w1, w20
L0032  ldr      x20, [sp], #0x20
L0033  b        BuffFuncAddBuffByOtherBuff::RemoveBBuffStack
L0034  bl       ext_00011

; 98630  BuffFuncAddBuffByOtherBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0xc93]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x20, [x20, #0x588]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x588]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xc93]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00095
L0024  str      x20, [x19, #0x40]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ext_00015
