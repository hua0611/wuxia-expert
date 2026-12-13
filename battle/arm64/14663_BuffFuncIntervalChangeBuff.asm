; 98833  BuffFuncIntervalChangeBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00194
L0006  ldrb     w8, [x21, #0xd1d]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x20, [x20, #0x1a0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0043
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x508]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0xb28]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0xa28]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0xf60]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00184
L0024  ldr      x0, [x0, #0xf68]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0x698]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00023
L0030  ldr      x0, [x0, #0x558]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00194
L0033  ldr      x0, [x0, #0x1a0]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00023
L0036  ldr      x0, [x0, #0x580]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00184
L0039  ldr      x0, [x0, #0xf70]
L0040  bl       ext_00002
L0041  mov      w8, #1
L0042  strb     w8, [x21, #0xd1d]
L0043  ldr      x0, [x22]
L0044  bl       ext_00004
L0045  ldr      x2, [x20]
L0046  mov      w1, #2
L0047  mov      x20, x0
L0048  bl       ext_00195
L0049  ldr      x8, [x19, #0x18]
L0050  str      x20, [x19, #0x38]
L0051  cbz      x8, L0220
L0052  ldr      x22, [x8, #0x18]
L0053  cbz      x22, L0220
L0054  adrp     x20, ext_00001
L0055  ldr      x20, [x20, #0x698]
L0056  ldr      x0, [x20]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0060
L0059  bl       ext_00016
L0060  ldr      w8, [x22, #0x18]
L0061  cbz      w8, L0221
L0062  adrp     x21, ext_00023
L0063  ldr      x21, [x21, #0x558]
L0064  add      x0, x22, #0x20
L0065  mov      x1, xzr
L0066  bl       FP::AsInt
L0067  cbz      w0, L0090
L0068  mov      w1, w0
L0069  ldr      x0, [x19, #0x38]
L0070  cbz      x0, L0220
L0071  ldr      w10, [x0, #0x1c]
L0072  ldr      x8, [x0, #0x10]
L0073  ldr      x9, [x21]
L0074  add      w10, w10, #1
L0075  str      w10, [x0, #0x1c]
L0076  cbz      x8, L0220
L0077  ldrsw    x10, [x0, #0x18]
L0078  ldr      w11, [x8, #0x18]
L0079  cmp      w10, w11
L0080  b.hs     L0086
L0081  add      w9, w10, #1
L0082  add      x8, x8, x10, lsl #2
L0083  str      w9, [x0, #0x18]
L0084  str      w1, [x8, #0x20]
L0085  b        L0090
L0086  ldr      x8, [x9, #0x20]
L0087  ldr      x8, [x8, #0xc0]
L0088  ldr      x2, [x8, #0x70]
L0089  bl       ext_00088
L0090  ldr      x8, [x19, #0x18]
L0091  cbz      x8, L0220
L0092  ldr      x22, [x8, #0x18]
L0093  cbz      x22, L0220
L0094  ldr      x0, [x20]
L0095  ldr      w8, [x0, #0xe0]
L0096  cbnz     w8, L0098
L0097  bl       ext_00016
L0098  ldr      w8, [x22, #0x18]
L0099  cmp      w8, #1
L0100  b.ls     L0221
L0101  add      x0, x22, #0x28
L0102  mov      x1, xzr
L0103  bl       FP::AsInt
L0104  cbz      w0, L0127
L0105  mov      w1, w0
L0106  ldr      x0, [x19, #0x38]
L0107  cbz      x0, L0220
L0108  ldr      w10, [x0, #0x1c]
L0109  ldr      x8, [x0, #0x10]
L0110  ldr      x9, [x21]
L0111  add      w10, w10, #1
L0112  str      w10, [x0, #0x1c]
L0113  cbz      x8, L0220
L0114  ldrsw    x10, [x0, #0x18]
L0115  ldr      w11, [x8, #0x18]
L0116  cmp      w10, w11
L0117  b.hs     L0123
L0118  add      w9, w10, #1
L0119  add      x8, x8, x10, lsl #2
L0120  str      w9, [x0, #0x18]
L0121  str      w1, [x8, #0x20]
L0122  b        L0127
L0123  ldr      x8, [x9, #0x20]
L0124  ldr      x8, [x8, #0xc0]
L0125  ldr      x2, [x8, #0x70]
L0126  bl       ext_00088
L0127  ldr      x8, [x19, #0x18]
L0128  cbz      x8, L0220
L0129  ldr      x9, [x8, #0x18]
L0130  cbz      x9, L0220
L0131  ldr      w10, [x9, #0x18]
L0132  cmp      w10, #2
L0133  b.ls     L0221
L0134  ldr      x9, [x9, #0x30]
L0135  str      x9, [x19, #0x48]
L0136  ldr      x21, [x8, #0x18]
L0137  cbz      x21, L0220
L0138  ldr      x0, [x20]
L0139  ldr      w8, [x0, #0xe0]
L0140  cbnz     w8, L0142
L0141  bl       ext_00016
L0142  ldr      w8, [x21, #0x18]
L0143  cmp      w8, #3
L0144  b.ls     L0221
L0145  add      x0, x21, #0x38
L0146  mov      x1, xzr
L0147  bl       FP::AsInt
L0148  ldr      x8, [x19, #0x18]
L0149  str      w0, [x19, #0x50]
L0150  cbz      x8, L0220
L0151  ldr      x8, [x8, #0x18]
L0152  cbz      x8, L0220
L0153  ldr      w9, [x8, #0x18]
L0154  cmp      w9, #4
L0155  b.ls     L0221
L0156  ldr      x20, [x8, #0x40]
L0157  mov      w0, #0x2710
L0158  mov      x1, xzr
L0159  bl       FP::op_Implicit
L0160  mov      x1, x0
L0161  mov      x0, x20
L0162  mov      x2, xzr
L0163  bl       FP::op_Division
L0164  ldr      x8, [x19, #0x20]
L0165  str      x0, [x19, #0x58]
L0166  cbz      x8, L0220
L0167  adrp     x9, ext_00023
L0168  ldr      x9, [x9, #0x508]
L0169  adrp     x21, ext_00184
L0170  ldr      x20, [x8, #0x200]
L0171  ldr      x0, [x9]
L0172  ldr      x21, [x21, #0xf60]
L0173  bl       ext_00004
L0174  ldr      x2, [x21]
L0175  mov      x1, x19
L0176  mov      x3, xzr
L0177  mov      x21, x0
L0178  bl       ext_00199
L0179  cbz      x20, L0220
L0180  adrp     x8, ext_00184
L0181  ldr      x8, [x8, #0xa28]
L0182  ldr      x3, [x19, #0x20]
L0183  mov      w1, #0x2c
L0184  mov      x0, x20
L0185  ldr      x4, [x8]
L0186  mov      x2, x21
L0187  bl       ext_00200
L0188  mov      x0, x19
L0189  bl       BuffFuncIntervalChangeBuff::AddBuff
L0190  mov      x0, x19
L0191  bl       BuffFuncIntervalChangeBuff::ResetIntervalTime
L0192  mov      x0, x19
L0193  mov      x1, xzr
L0194  bl       BuffBaseFunc::get_Context
L0195  cbz      x0, L0220
L0196  adrp     x8, ext_00023
L0197  ldr      x8, [x8, #0xb28]
L0198  ldr      x20, [x0, #0x58]
L0199  adrp     x21, ext_00184
L0200  ldr      x0, [x8]
L0201  ldr      x21, [x21, #0xf68]
L0202  bl       ext_00004
L0203  ldr      x2, [x21]
L0204  mov      x1, x19
L0205  mov      x3, xzr
L0206  mov      x21, x0
L0207  bl       ext_00024
L0208  cbz      x20, L0220
L0209  adrp     x8, ext_00184
L0210  ldr      x8, [x8, #0xf70]
L0211  add      x1, x19, #0x40
L0212  mov      x0, x20
L0213  mov      x3, x21
L0214  ldr      x2, [x8]
L0215  ldp      x19, x30, [sp, #0x20]
L0216  ldp      x21, x20, [sp, #0x10]
L0217  mov      x4, xzr
L0218  ldr      x22, [sp], #0x30
L0219  b        FTimerMgr::CreateLoopFrameTimer
L0220  bl       ext_00011
L0221  bl       ext_00012

; 98834  BuffFuncIntervalChangeBuff::ResetIntervalTime()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd1e]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xd1e]
L0012  ldr      x8, [x19, #0x20]
L0013  cbz      x8, L0050
L0014  ldr      x0, [x8, #0xa0]
L0015  cbz      x0, L0050
L0016  ldr      w1, [x19, #0x50]
L0017  adrp     x22, ext_00001
L0018  ldr      x22, [x22, #0x698]
L0019  mov      x2, xzr
L0020  bl       BuffManger::GetBuffStackCount
L0021  ldr      x8, [x22]
L0022  ldr      x20, [x19, #0x48]
L0023  mov      w21, w0
L0024  ldr      w9, [x8, #0xe0]
L0025  cbnz     w9, L0029
L0026  mov      x0, x8
L0027  bl       ext_00016
L0028  ldr      x8, [x22]
L0029  ldr      x8, [x8, #0xb8]
L0030  mov      w0, w21
L0031  mov      x1, xzr
L0032  ldr      x22, [x8, #0x18]
L0033  bl       FP::op_Implicit
L0034  ldr      x1, [x19, #0x58]
L0035  mov      x2, xzr
L0036  bl       FP::op_Multiply
L0037  mov      x1, x0
L0038  mov      x0, x22
L0039  mov      x2, xzr
L0040  bl       FP::op_Addition
L0041  mov      x1, x0
L0042  mov      x0, x20
L0043  mov      x2, xzr
L0044  bl       FP::op_Multiply
L0045  str      x0, [x19, #0x70]
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  ldr      x22, [sp], #0x30
L0049  ret
L0050  bl       ext_00011

; 98835  BuffFuncIntervalChangeBuff::ChangeBuffStackNum(buffId)
L0000  ldr      w8, [x0, #0x50]
L0001  cmp      w8, w1
L0002  b.ne     L0004
L0003  b        BuffFuncIntervalChangeBuff::ResetIntervalTime
L0004  ret

; 98836  BuffFuncIntervalChangeBuff::Update()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd1f]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xd1f]
L0012  ldr      x20, [x19, #0x68]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       BuffBaseFunc::get_Context
L0016  cbz      x0, L0051
L0017  adrp     x22, ext_00001
L0018  ldr      x22, [x22, #0x698]
L0019  ldr      x21, [x0, #0x10]
L0020  ldr      x8, [x22]
L0021  ldr      w9, [x8, #0xe0]
L0022  cbnz     w9, L0025
L0023  mov      x0, x8
L0024  bl       ext_00016
L0025  mov      x0, x20
L0026  mov      x1, x21
L0027  mov      x2, xzr
L0028  bl       FP::op_Addition
L0029  ldr      x1, [x19, #0x70]
L0030  mov      x2, xzr
L0031  str      x0, [x19, #0x68]
L0032  bl       FP::op_GreaterThanOrEqual
L0033  tbz      w0, #0, L0047
L0034  ldr      x0, [x22]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0039
L0037  bl       ext_00016
L0038  ldr      x0, [x22]
L0039  ldr      x8, [x0, #0xb8]
L0040  mov      x0, x19
L0041  ldr      x8, [x8, #0x30]
L0042  str      x8, [x19, #0x68]
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldr      x22, [sp], #0x30
L0046  b        BuffFuncIntervalChangeBuff::AddBuff
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  ldr      x22, [sp], #0x30
L0050  ret
L0051  bl       ext_00011

; 98837  BuffFuncIntervalChangeBuff::AddBuff()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd20]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x538]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x548]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xd20]
L0014  ldr      x8, [x19, #0x20]
L0015  cbz      x8, L0065
L0016  ldrb     w9, [x8, #0x89]
L0017  cbz      w9, L0062
L0018  adrp     x21, ext_00023
L0019  ldr      w1, [x19, #0x60]
L0020  ldr      x21, [x21, #0x548]
L0021  tbnz     w1, #0x1f, L0036
L0022  ldr      x0, [x19, #0x38]
L0023  cbz      x0, L0065
L0024  ldr      w9, [x0, #0x18]
L0025  cmp      w1, w9
L0026  b.ge     L0036
L0027  ldr      x2, [x21]
L0028  ldr      x20, [x8, #0xa0]
L0029  bl       ext_00193
L0030  cbz      x20, L0065
L0031  mov      w1, w0
L0032  mov      x0, x20
L0033  mov      x2, xzr
L0034  bl       BuffManger::RmvBuff
L0035  ldr      w1, [x19, #0x60]
L0036  ldr      x0, [x19, #0x38]
L0037  add      w1, w1, #1
L0038  str      w1, [x19, #0x60]
L0039  cbz      x0, L0065
L0040  ldr      w8, [x0, #0x18]
L0041  cmp      w1, w8
L0042  b.lt     L0045
L0043  mov      w1, wzr
L0044  str      wzr, [x19, #0x60]
L0045  ldr      x8, [x19, #0x20]
L0046  cbz      x8, L0065
L0047  ldr      x2, [x21]
L0048  ldr      x20, [x8, #0xa0]
L0049  bl       ext_00193
L0050  cbz      x20, L0065
L0051  ldr      x2, [x19, #0x20]
L0052  ldp      x19, x30, [sp, #0x10]
L0053  mov      w1, w0
L0054  mov      x0, x20
L0055  mov      w3, wzr
L0056  mov      w4, wzr
L0057  mov      w5, wzr
L0058  mov      w6, wzr
L0059  mov      x7, xzr
L0060  ldp      x21, x20, [sp], #0x20
L0061  b        BuffManger::AddBuff
L0062  ldp      x19, x30, [sp, #0x10]
L0063  ldp      x21, x20, [sp], #0x20
L0064  ret
L0065  bl       ext_00011

; 98838  BuffFuncIntervalChangeBuff::OnDestroy()
L0000  sub      sp, sp, #0x60
L0001  stp      x21, x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd21]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0030
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x508]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xa38]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xf60]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x4c8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x4d0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x4d8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0x4e0]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xd21]
L0030  stp      xzr, xzr, [sp, #0x28]
L0031  str      xzr, [sp, #0x20]
L0032  ldr      x8, [x19, #0x20]
L0033  cbz      x8, L0099
L0034  adrp     x9, ext_00023
L0035  ldr      x9, [x9, #0x508]
L0036  adrp     x21, ext_00184
L0037  ldr      x20, [x8, #0x200]
L0038  ldr      x0, [x9]
L0039  ldr      x21, [x21, #0xf60]
L0040  bl       ext_00004
L0041  ldr      x2, [x21]
L0042  mov      x1, x19
L0043  mov      x3, xzr
L0044  mov      x21, x0
L0045  bl       ext_00199
L0046  cbz      x20, L0099
L0047  adrp     x8, ext_00184
L0048  ldr      x8, [x8, #0xa38]
L0049  mov      w1, #0x2c
L0050  mov      x0, x20
L0051  mov      x2, x21
L0052  ldr      x3, [x8]
L0053  bl       ext_00201
L0054  mov      x0, x19
L0055  mov      x1, xzr
L0056  bl       BuffBaseFunc::get_Context
L0057  cbz      x0, L0099
L0058  ldr      x0, [x0, #0x58]
L0059  cbz      x0, L0099
L0060  add      x1, x19, #0x40
L0061  mov      x2, xzr
L0062  bl       FTimerMgr::DestroyTimer
L0063  ldr      x0, [x19, #0x38]
L0064  cbz      x0, L0099
L0065  adrp     x8, ext_00202
L0066  ldr      x8, [x8, #0x4e0]
L0067  adrp     x20, ext_00202
L0068  adrp     x21, ext_00202
L0069  ldr      x1, [x8]
L0070  ldr      x20, [x20, #0x4d0]
L0071  ldr      x21, [x21, #0x4c8]
L0072  add      x8, sp, #8
L0073  bl       ext_00203
L0074  ldur     q0, [sp, #8]
L0075  ldr      x8, [sp, #0x18]
L0076  str      q0, [sp, #0x20]
L0077  str      x8, [sp, #0x30]
L0078  ldr      x1, [x20]
L0079  add      x0, sp, #0x20
L0080  bl       ext_00204
L0081  tbz      w0, #0, L0090
L0082  ldr      x8, [x19, #0x20]
L0083  cbz      x8, L0097
L0084  ldr      x0, [x8, #0xa0]
L0085  cbz      x0, L0098
L0086  ldr      w1, [sp, #0x30]
L0087  mov      x2, xzr
L0088  bl       BuffManger::RmvBuff
L0089  b        L0078
L0090  ldr      x1, [x21]
L0091  add      x0, sp, #0x20
L0092  bl       ext_00205
L0093  ldp      x19, x30, [sp, #0x50]
L0094  ldp      x21, x20, [sp, #0x40]
L0095  add      sp, sp, #0x60
L0096  ret
L0097  bl       ext_00011
L0098  bl       ext_00011
L0099  bl       ext_00011
L0100  b        L0103
L0101  b        L0103
L0102  b        L0103
L0103  mov      x19, x0
L0104  cmp      w1, #1
L0105  b.ne     L0116
L0106  mov      x0, x19
L0107  bl       ext_00129
L0108  ldr      x20, [x0]
L0109  bl       ext_00130
L0110  ldr      x1, [x21]
L0111  add      x0, sp, #0x20
L0112  bl       ext_00205
L0113  cbz      x20, L0093
L0114  mov      x0, x20
L0115  bl       ext_00131
L0116  mov      x20, xzr
L0117  b        L0119
L0118  mov      x19, x0
L0119  ldr      x1, [x21]
L0120  add      x0, sp, #0x20
L0121  bl       ext_00205
L0122  cbnz     x20, L0125
L0123  mov      x0, x19
L0124  bl       ext_00132
L0125  mov      x0, x20
L0126  bl       ext_00131
L0127  bl       ext_00133

; 98839  BuffFuncIntervalChangeBuff::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xd22]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xd22]
L0013  mov      w8, #-1
L0014  str      w8, [x19, #0x60]
L0015  ldr      x0, [x20]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x20]
L0020  ldr      x8, [x0, #0xb8]
L0021  mov      x0, x19
L0022  mov      x1, xzr
L0023  ldr      x8, [x8, #0x30]
L0024  str      x8, [x19, #0x68]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  b        BuffBaseFunc::.ctor
