; 98604  BuffFuncActiveBuffByHpPercent::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc82]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0xa40]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xa48]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00023
L0020  ldr      x0, [x0, #0x558]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xc82]
L0024  ldr      x8, [x19, #0x18]
L0025  cbz      x8, L0225
L0026  ldr      x20, [x8, #0x18]
L0027  cbz      x20, L0225
L0028  adrp     x21, ext_00001
L0029  ldr      x21, [x21, #0x698]
L0030  ldr      x0, [x21]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  ldr      w8, [x20, #0x18]
L0035  cbz      w8, L0226
L0036  add      x0, x20, #0x20
L0037  mov      x1, xzr
L0038  bl       FP::AsInt
L0039  ldr      x8, [x19, #0x18]
L0040  str      w0, [x19, #0x38]
L0041  cbz      x8, L0225
L0042  ldr      x8, [x8, #0x18]
L0043  cbz      x8, L0225
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w9, #1
L0046  b.ls     L0226
L0047  ldr      x20, [x8, #0x28]
L0048  mov      w0, #0x2710
L0049  mov      x1, xzr
L0050  bl       FP::op_Implicit
L0051  mov      x1, x0
L0052  mov      x0, x20
L0053  mov      x2, xzr
L0054  bl       FP::op_Division
L0055  ldr      x8, [x19, #0x18]
L0056  str      x0, [x19, #0x40]
L0057  cbz      x8, L0225
L0058  ldr      x8, [x8, #0x18]
L0059  cbz      x8, L0225
L0060  ldr      w9, [x8, #0x18]
L0061  cmp      w9, #2
L0062  b.ls     L0226
L0063  adrp     x20, ext_00023
L0064  ldr      x20, [x20, #0x558]
L0065  add      x0, x8, #0x30
L0066  mov      x1, xzr
L0067  bl       FP::AsInt
L0068  cmp      w0, #1
L0069  b.lt     L0092
L0070  mov      w1, w0
L0071  ldr      x0, [x19, #0x48]
L0072  cbz      x0, L0225
L0073  ldr      w10, [x0, #0x1c]
L0074  ldr      x8, [x0, #0x10]
L0075  ldr      x9, [x20]
L0076  add      w10, w10, #1
L0077  str      w10, [x0, #0x1c]
L0078  cbz      x8, L0225
L0079  ldrsw    x10, [x0, #0x18]
L0080  ldr      w11, [x8, #0x18]
L0081  cmp      w10, w11
L0082  b.hs     L0088
L0083  add      w9, w10, #1
L0084  add      x8, x8, x10, lsl #2
L0085  str      w9, [x0, #0x18]
L0086  str      w1, [x8, #0x20]
L0087  b        L0092
L0088  ldr      x8, [x9, #0x20]
L0089  ldr      x8, [x8, #0xc0]
L0090  ldr      x2, [x8, #0x70]
L0091  bl       ext_00088
L0092  ldr      x8, [x19, #0x18]
L0093  cbz      x8, L0225
L0094  ldr      x22, [x8, #0x18]
L0095  cbz      x22, L0225
L0096  ldr      x0, [x21]
L0097  ldr      w8, [x0, #0xe0]
L0098  cbnz     w8, L0100
L0099  bl       ext_00016
L0100  ldr      w8, [x22, #0x18]
L0101  cmp      w8, #3
L0102  b.ls     L0226
L0103  add      x0, x22, #0x38
L0104  mov      x1, xzr
L0105  bl       FP::AsInt
L0106  ldr      x8, [x19, #0x18]
L0107  str      w0, [x19, #0x50]
L0108  cbz      x8, L0225
L0109  ldr      x9, [x8, #0x18]
L0110  cbz      x9, L0225
L0111  ldr      w10, [x9, #0x18]
L0112  cmp      w10, #4
L0113  b.ls     L0226
L0114  ldr      x9, [x9, #0x40]
L0115  str      x9, [x19, #0x58]
L0116  ldr      x22, [x8, #0x18]
L0117  cbz      x22, L0225
L0118  ldr      w8, [x22, #0x18]
L0119  cmp      w8, #6
L0120  b.lt     L0155
L0121  ldr      x0, [x21]
L0122  ldr      w8, [x0, #0xe0]
L0123  cbnz     w8, L0128
L0124  bl       ext_00016
L0125  ldr      w8, [x22, #0x18]
L0126  cmp      w8, #5
L0127  b.ls     L0226
L0128  add      x0, x22, #0x48
L0129  mov      x1, xzr
L0130  bl       FP::AsInt
L0131  cmp      w0, #1
L0132  b.lt     L0155
L0133  mov      w1, w0
L0134  ldr      x0, [x19, #0x48]
L0135  cbz      x0, L0225
L0136  ldr      w10, [x0, #0x1c]
L0137  ldr      x8, [x0, #0x10]
L0138  ldr      x9, [x20]
L0139  add      w10, w10, #1
L0140  str      w10, [x0, #0x1c]
L0141  cbz      x8, L0225
L0142  ldrsw    x10, [x0, #0x18]
L0143  ldr      w11, [x8, #0x18]
L0144  cmp      w10, w11
L0145  b.hs     L0151
L0146  add      w9, w10, #1
L0147  add      x8, x8, x10, lsl #2
L0148  str      w9, [x0, #0x18]
L0149  str      w1, [x8, #0x20]
L0150  b        L0155
L0151  ldr      x8, [x9, #0x20]
L0152  ldr      x8, [x8, #0xc0]
L0153  ldr      x2, [x8, #0x70]
L0154  bl       ext_00088
L0155  ldr      x8, [x19, #0x18]
L0156  cbz      x8, L0225
L0157  ldr      x22, [x8, #0x18]
L0158  cbz      x22, L0225
L0159  ldr      w8, [x22, #0x18]
L0160  cmp      w8, #7
L0161  b.lt     L0196
L0162  ldr      x0, [x21]
L0163  ldr      w8, [x0, #0xe0]
L0164  cbnz     w8, L0169
L0165  bl       ext_00016
L0166  ldr      w8, [x22, #0x18]
L0167  cmp      w8, #6
L0168  b.ls     L0226
L0169  add      x0, x22, #0x50
L0170  mov      x1, xzr
L0171  bl       FP::AsInt
L0172  cmp      w0, #1
L0173  b.lt     L0196
L0174  mov      w1, w0
L0175  ldr      x0, [x19, #0x48]
L0176  cbz      x0, L0225
L0177  ldr      w10, [x0, #0x1c]
L0178  ldr      x8, [x0, #0x10]
L0179  ldr      x9, [x20]
L0180  add      w10, w10, #1
L0181  str      w10, [x0, #0x1c]
L0182  cbz      x8, L0225
L0183  ldrsw    x10, [x0, #0x18]
L0184  ldr      w11, [x8, #0x18]
L0185  cmp      w10, w11
L0186  b.hs     L0192
L0187  add      w9, w10, #1
L0188  add      x8, x8, x10, lsl #2
L0189  str      w9, [x0, #0x18]
L0190  str      w1, [x8, #0x20]
L0191  b        L0196
L0192  ldr      x8, [x9, #0x20]
L0193  ldr      x8, [x8, #0xc0]
L0194  ldr      x2, [x8, #0x70]
L0195  bl       ext_00088
L0196  mov      x0, x19
L0197  str      wzr, [x19, #0x6c]
L0198  bl       BuffFuncActiveBuffByHpPercent::TryChangeBuff
L0199  ldr      x8, [x19, #0x20]
L0200  cbz      x8, L0225
L0201  adrp     x9, ext_00184
L0202  ldr      x9, [x9, #0xa40]
L0203  adrp     x21, ext_00184
L0204  ldr      x20, [x8, #0x200]
L0205  ldr      x0, [x9]
L0206  ldr      x21, [x21, #0xa50]
L0207  bl       ext_00004
L0208  ldr      x2, [x21]
L0209  mov      x1, x19
L0210  mov      x3, xzr
L0211  mov      x21, x0
L0212  bl       ext_00206
L0213  cbz      x20, L0225
L0214  adrp     x8, ext_00184
L0215  ldr      x8, [x8, #0xa48]
L0216  ldr      x3, [x19, #0x20]
L0217  mov      x0, x20
L0218  mov      x2, x21
L0219  ldr      x4, [x8]
L0220  ldp      x19, x30, [sp, #0x20]
L0221  ldp      x21, x20, [sp, #0x10]
L0222  mov      w1, #6
L0223  ldr      x22, [sp], #0x30
L0224  b        ext_00207
L0225  bl       ext_00011
L0226  bl       ext_00012

; 98605  BuffFuncActiveBuffByHpPercent::CanAddBuff()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xc83]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xc83]
L0013  ldr      x0, [x21]
L0014  ldr      x20, [x19, #0x60]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_00016
L0018  ldr      x0, [x21]
L0019  ldr      x8, [x0, #0xb8]
L0020  mov      x0, x20
L0021  mov      x2, xzr
L0022  ldr      x1, [x8, #0x30]
L0023  bl       FP::op_Equality
L0024  tbnz     w0, #0, L0037
L0025  ldr      x0, [x21]
L0026  ldr      x20, [x19, #0x58]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0031
L0029  bl       ext_00016
L0030  ldr      x0, [x21]
L0031  ldr      x8, [x0, #0xb8]
L0032  mov      x0, x20
L0033  mov      x2, xzr
L0034  ldr      x1, [x8, #0x30]
L0035  bl       FP::op_LessThanOrEqual
L0036  tbz      w0, #0, L0041
L0037  ldp      x19, x30, [sp, #0x10]
L0038  mov      w0, #1
L0039  ldp      x21, x20, [sp], #0x20
L0040  ret
L0041  ldr      x8, [x19, #0x20]
L0042  cbz      x8, L0061
L0043  ldr      x8, [x8, #0x10]
L0044  cbz      x8, L0061
L0045  ldr      x0, [x21]
L0046  ldr      x20, [x8, #0x20]
L0047  ldp      x21, x19, [x19, #0x58]
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0051
L0050  bl       ext_00016
L0051  mov      x0, x19
L0052  mov      x1, x21
L0053  mov      x2, xzr
L0054  bl       FP::op_Addition
L0055  ldp      x19, x30, [sp, #0x10]
L0056  mov      x1, x0
L0057  mov      x0, x20
L0058  mov      x2, xzr
L0059  ldp      x21, x20, [sp], #0x20
L0060  b        FP::op_GreaterThanOrEqual
L0061  bl       ext_00011

; 98606  BuffFuncActiveBuffByHpPercent::OnActorHpChanged(changeHpValue)
L0000  b        BuffFuncActiveBuffByHpPercent::TryChangeBuff

; 98607  BuffFuncActiveBuffByHpPercent::TryChangeBuff()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc84]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x538]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x548]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xc84]
L0018  ldr      w8, [x19, #0x38]
L0019  adrp     x23, ext_00001
L0020  adrp     x22, ext_00023
L0021  ldr      x23, [x23, #0x698]
L0022  ldr      x22, [x22, #0x548]
L0023  cmp      w8, #2
L0024  b.eq     L0082
L0025  cmp      w8, #1
L0026  b.ne     L0138
L0027  ldr      x8, [x19, #0x20]
L0028  cbz      x8, L0313
L0029  ldr      x8, [x8, #0x188]
L0030  cbz      x8, L0313
L0031  ldr      x0, [x23]
L0032  ldr      x20, [x8, #0x50]
L0033  ldr      x21, [x19, #0x40]
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  mov      x0, x20
L0038  mov      x1, x21
L0039  mov      x2, xzr
L0040  bl       FP::op_LessThan
L0041  tbz      w0, #0, L0044
L0042  ldrb     w8, [x19, #0x68]
L0043  cbz      w8, L0142
L0044  ldr      x8, [x19, #0x20]
L0045  cbz      x8, L0313
L0046  ldr      x8, [x8, #0x188]
L0047  cbz      x8, L0313
L0048  ldr      x0, [x23]
L0049  ldr      x20, [x8, #0x50]
L0050  ldr      x21, [x19, #0x40]
L0051  ldr      w8, [x0, #0xe0]
L0052  cbnz     w8, L0054
L0053  bl       ext_00016
L0054  mov      x0, x20
L0055  mov      x1, x21
L0056  mov      x2, xzr
L0057  bl       FP::op_GreaterThan
L0058  tbz      w0, #0, L0138
L0059  ldrb     w8, [x19, #0x68]
L0060  cbz      w8, L0138
L0061  ldr      x0, [x19, #0x48]
L0062  cbz      x0, L0313
L0063  mov      w20, wzr
L0064  ldr      w8, [x0, #0x18]
L0065  cmp      w20, w8
L0066  b.ge     L0137
L0067  ldr      x8, [x19, #0x20]
L0068  cbz      x8, L0313
L0069  ldr      x2, [x22]
L0070  ldr      x21, [x8, #0xa0]
L0071  mov      w1, w20
L0072  bl       ext_00193
L0073  cbz      x21, L0313
L0074  mov      w1, w0
L0075  mov      x0, x21
L0076  mov      x2, xzr
L0077  bl       BuffManger::RmvBuffStack
L0078  ldr      x0, [x19, #0x48]
L0079  add      w20, w20, #1
L0080  cbnz     x0, L0064
L0081  b        L0313
L0082  ldr      x8, [x19, #0x20]
L0083  cbz      x8, L0313
L0084  ldr      x8, [x8, #0x188]
L0085  cbz      x8, L0313
L0086  ldr      x0, [x23]
L0087  ldr      x20, [x8, #0x50]
L0088  ldr      x21, [x19, #0x40]
L0089  ldr      w8, [x0, #0xe0]
L0090  cbnz     w8, L0092
L0091  bl       ext_00016
L0092  mov      x0, x20
L0093  mov      x1, x21
L0094  mov      x2, xzr
L0095  bl       FP::op_GreaterThan
L0096  tbz      w0, #0, L0099
L0097  ldrb     w8, [x19, #0x68]
L0098  cbz      w8, L0188
L0099  ldr      x8, [x19, #0x20]
L0100  cbz      x8, L0313
L0101  ldr      x8, [x8, #0x188]
L0102  cbz      x8, L0313
L0103  ldr      x0, [x23]
L0104  ldr      x20, [x8, #0x50]
L0105  ldr      x21, [x19, #0x40]
L0106  ldr      w8, [x0, #0xe0]
L0107  cbnz     w8, L0109
L0108  bl       ext_00016
L0109  mov      x0, x20
L0110  mov      x1, x21
L0111  mov      x2, xzr
L0112  bl       FP::op_LessThan
L0113  tbz      w0, #0, L0138
L0114  ldrb     w8, [x19, #0x68]
L0115  cbz      w8, L0138
L0116  ldr      x0, [x19, #0x48]
L0117  cbz      x0, L0313
L0118  mov      w20, wzr
L0119  ldr      w8, [x0, #0x18]
L0120  cmp      w20, w8
L0121  b.ge     L0137
L0122  ldr      x8, [x19, #0x20]
L0123  cbz      x8, L0313
L0124  ldr      x2, [x22]
L0125  ldr      x21, [x8, #0xa0]
L0126  mov      w1, w20
L0127  bl       ext_00193
L0128  cbz      x21, L0313
L0129  mov      w1, w0
L0130  mov      x0, x21
L0131  mov      x2, xzr
L0132  bl       BuffManger::RmvBuffStack
L0133  ldr      x0, [x19, #0x48]
L0134  add      w20, w20, #1
L0135  cbnz     x0, L0119
L0136  b        L0313
L0137  strb     wzr, [x19, #0x68]
L0138  ldp      x19, x30, [sp, #0x20]
L0139  ldp      x21, x20, [sp, #0x10]
L0140  ldp      x23, x22, [sp], #0x30
L0141  ret
L0142  ldr      w8, [x19, #0x50]
L0143  cmp      w8, #0
L0144  b.le     L0234
L0145  ldr      w9, [x19, #0x6c]
L0146  cmp      w9, w8
L0147  b.ge     L0138
L0148  mov      x0, x19
L0149  bl       BuffFuncActiveBuffByHpPercent::CanAddBuff
L0150  tbz      w0, #0, L0138
L0151  ldr      w9, [x19, #0x6c]
L0152  ldr      x8, [x19, #0x20]
L0153  mov      w10, #1
L0154  strb     w10, [x19, #0x68]
L0155  add      w9, w9, #1
L0156  str      w9, [x19, #0x6c]
L0157  cbz      x8, L0313
L0158  ldr      x8, [x8, #0x10]
L0159  cbz      x8, L0313
L0160  ldr      x8, [x8, #0x20]
L0161  ldr      x0, [x19, #0x48]
L0162  str      x8, [x19, #0x60]
L0163  cbz      x0, L0313
L0164  mov      w20, wzr
L0165  ldr      w8, [x0, #0x18]
L0166  cmp      w20, w8
L0167  b.ge     L0138
L0168  ldr      x8, [x19, #0x20]
L0169  cbz      x8, L0313
L0170  ldr      x2, [x22]
L0171  ldr      x21, [x8, #0xa0]
L0172  mov      w1, w20
L0173  bl       ext_00193
L0174  cbz      x21, L0313
L0175  ldr      x2, [x19, #0x20]
L0176  mov      w1, w0
L0177  mov      x0, x21
L0178  mov      w3, wzr
L0179  mov      w4, wzr
L0180  mov      w5, wzr
L0181  mov      w6, wzr
L0182  mov      x7, xzr
L0183  bl       BuffManger::AddBuff
L0184  ldr      x0, [x19, #0x48]
L0185  add      w20, w20, #1
L0186  cbnz     x0, L0165
L0187  b        L0313
L0188  ldr      w8, [x19, #0x50]
L0189  cmp      w8, #0
L0190  b.le     L0274
L0191  ldr      w9, [x19, #0x6c]
L0192  cmp      w9, w8
L0193  b.ge     L0138
L0194  mov      x0, x19
L0195  bl       BuffFuncActiveBuffByHpPercent::CanAddBuff
L0196  tbz      w0, #0, L0138
L0197  ldr      w9, [x19, #0x6c]
L0198  ldr      x8, [x19, #0x20]
L0199  mov      w10, #1
L0200  strb     w10, [x19, #0x68]
L0201  add      w9, w9, #1
L0202  str      w9, [x19, #0x6c]
L0203  cbz      x8, L0313
L0204  ldr      x8, [x8, #0x10]
L0205  cbz      x8, L0313
L0206  ldr      x8, [x8, #0x20]
L0207  ldr      x0, [x19, #0x48]
L0208  str      x8, [x19, #0x60]
L0209  cbz      x0, L0313
L0210  mov      w20, wzr
L0211  ldr      w8, [x0, #0x18]
L0212  cmp      w20, w8
L0213  b.ge     L0138
L0214  ldr      x8, [x19, #0x20]
L0215  cbz      x8, L0313
L0216  ldr      x2, [x22]
L0217  ldr      x21, [x8, #0xa0]
L0218  mov      w1, w20
L0219  bl       ext_00193
L0220  cbz      x21, L0313
L0221  ldr      x2, [x19, #0x20]
L0222  mov      w1, w0
L0223  mov      x0, x21
L0224  mov      w3, wzr
L0225  mov      w4, wzr
L0226  mov      w5, wzr
L0227  mov      w6, wzr
L0228  mov      x7, xzr
L0229  bl       BuffManger::AddBuff
L0230  ldr      x0, [x19, #0x48]
L0231  add      w20, w20, #1
L0232  cbnz     x0, L0211
L0233  b        L0313
L0234  mov      x0, x19
L0235  bl       BuffFuncActiveBuffByHpPercent::CanAddBuff
L0236  tbz      w0, #0, L0138
L0237  ldr      w9, [x19, #0x6c]
L0238  ldr      x8, [x19, #0x20]
L0239  mov      w10, #1
L0240  strb     w10, [x19, #0x68]
L0241  add      w9, w9, #1
L0242  str      w9, [x19, #0x6c]
L0243  cbz      x8, L0313
L0244  ldr      x8, [x8, #0x10]
L0245  cbz      x8, L0313
L0246  ldr      x8, [x8, #0x20]
L0247  ldr      x0, [x19, #0x48]
L0248  str      x8, [x19, #0x60]
L0249  cbz      x0, L0313
L0250  mov      w20, wzr
L0251  ldr      w8, [x0, #0x18]
L0252  cmp      w20, w8
L0253  b.ge     L0138
L0254  ldr      x8, [x19, #0x20]
L0255  cbz      x8, L0313
L0256  ldr      x2, [x22]
L0257  ldr      x21, [x8, #0xa0]
L0258  mov      w1, w20
L0259  bl       ext_00193
L0260  cbz      x21, L0313
L0261  ldr      x2, [x19, #0x20]
L0262  mov      w1, w0
L0263  mov      x0, x21
L0264  mov      w3, wzr
L0265  mov      w4, wzr
L0266  mov      w5, wzr
L0267  mov      w6, wzr
L0268  mov      x7, xzr
L0269  bl       BuffManger::AddBuff
L0270  ldr      x0, [x19, #0x48]
L0271  add      w20, w20, #1
L0272  cbnz     x0, L0251
L0273  b        L0313
L0274  mov      x0, x19
L0275  bl       BuffFuncActiveBuffByHpPercent::CanAddBuff
L0276  tbz      w0, #0, L0138
L0277  ldr      w9, [x19, #0x6c]
L0278  ldr      x8, [x19, #0x20]
L0279  mov      w10, #1
L0280  strb     w10, [x19, #0x68]
L0281  add      w9, w9, #1
L0282  str      w9, [x19, #0x6c]
L0283  cbz      x8, L0313
L0284  ldr      x8, [x8, #0x10]
L0285  cbz      x8, L0313
L0286  ldr      x8, [x8, #0x20]
L0287  ldr      x0, [x19, #0x48]
L0288  str      x8, [x19, #0x60]
L0289  cbz      x0, L0313
L0290  mov      w20, wzr
L0291  ldr      w8, [x0, #0x18]
L0292  cmp      w20, w8
L0293  b.ge     L0138
L0294  ldr      x8, [x19, #0x20]
L0295  cbz      x8, L0313
L0296  ldr      x2, [x22]
L0297  ldr      x21, [x8, #0xa0]
L0298  mov      w1, w20
L0299  bl       ext_00193
L0300  cbz      x21, L0313
L0301  ldr      x2, [x19, #0x20]
L0302  mov      w1, w0
L0303  mov      x0, x21
L0304  mov      w3, wzr
L0305  mov      w4, wzr
L0306  mov      w5, wzr
L0307  mov      w6, wzr
L0308  mov      x7, xzr
L0309  bl       BuffManger::AddBuff
L0310  ldr      x0, [x19, #0x48]
L0311  add      w20, w20, #1
L0312  cbnz     x0, L0291
L0313  bl       ext_00011

; 98608  BuffFuncActiveBuffByHpPercent::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc85]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xa40]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa58]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xa50]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xc85]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0041
L0019  adrp     x9, ext_00184
L0020  ldr      x9, [x9, #0xa40]
L0021  adrp     x21, ext_00184
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0xa50]
L0025  bl       ext_00004
L0026  ldr      x2, [x21]
L0027  mov      x1, x19
L0028  mov      x3, xzr
L0029  mov      x21, x0
L0030  bl       ext_00206
L0031  cbz      x20, L0041
L0032  adrp     x8, ext_00184
L0033  ldr      x8, [x8, #0xa58]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      w1, #6
L0036  mov      x0, x20
L0037  ldr      x3, [x8]
L0038  mov      x2, x21
L0039  ldp      x21, x20, [sp], #0x20
L0040  b        ext_00208
L0041  bl       ext_00011

; 98609  BuffFuncActiveBuffByHpPercent::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00023
L0005  adrp     x20, ext_00023
L0006  adrp     x21, ext_00001
L0007  ldrb     w8, [x22, #0xc86]
L0008  ldr      x23, [x23, #0x580]
L0009  ldr      x20, [x20, #0x588]
L0010  ldr      x21, [x21, #0x698]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0x588]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00023
L0020  ldr      x0, [x0, #0x580]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0xc86]
L0024  ldr      x0, [x23]
L0025  bl       ext_00004
L0026  ldr      x1, [x20]
L0027  mov      x20, x0
L0028  bl       ext_00095
L0029  str      x20, [x19, #0x48]
L0030  ldr      x0, [x21]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0035
L0033  bl       ext_00016
L0034  ldr      x0, [x21]
L0035  ldr      x8, [x0, #0xb8]
L0036  mov      x0, x19
L0037  mov      x1, xzr
L0038  ldr      x8, [x8, #0x30]
L0039  str      x8, [x19, #0x60]
L0040  ldp      x19, x30, [sp, #0x20]
L0041  ldp      x21, x20, [sp, #0x10]
L0042  ldp      x23, x22, [sp], #0x30
L0043  b        ext_00015
