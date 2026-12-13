; 98743  BuffFuncCombineBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xcdc]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x508]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xa28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xc60]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00023
L0020  ldr      x0, [x0, #0x558]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xcdc]
L0024  ldr      x8, [x19, #0x18]
L0025  cbz      x8, L0239
L0026  ldr      x21, [x8, #0x18]
L0027  cbz      x21, L0239
L0028  adrp     x20, ext_00001
L0029  ldr      x20, [x20, #0x698]
L0030  ldr      x0, [x20]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  ldr      w8, [x21, #0x18]
L0035  cbz      w8, L0240
L0036  add      x0, x21, #0x20
L0037  mov      x1, xzr
L0038  bl       FP::AsInt
L0039  ldr      x8, [x19, #0x18]
L0040  str      w0, [x19, #0x38]
L0041  cbz      x8, L0239
L0042  ldr      x8, [x8, #0x18]
L0043  cbz      x8, L0239
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w9, #1
L0046  b.ls     L0240
L0047  add      x0, x8, #0x28
L0048  mov      x1, xzr
L0049  bl       FP::AsInt
L0050  ldr      x8, [x19, #0x18]
L0051  str      w0, [x19, #0x3c]
L0052  cbz      x8, L0239
L0053  ldr      x8, [x8, #0x18]
L0054  cbz      x8, L0239
L0055  ldr      w9, [x8, #0x18]
L0056  cmp      w9, #2
L0057  b.ls     L0240
L0058  add      x0, x8, #0x30
L0059  mov      x1, xzr
L0060  bl       FP::AsInt
L0061  ldr      x8, [x19, #0x18]
L0062  str      w0, [x19, #0x40]
L0063  cbz      x8, L0239
L0064  ldr      x8, [x8, #0x18]
L0065  cbz      x8, L0239
L0066  ldr      w9, [x8, #0x18]
L0067  cmp      w9, #3
L0068  b.ls     L0240
L0069  add      x0, x8, #0x38
L0070  mov      x1, xzr
L0071  bl       FP::AsInt
L0072  ldr      x8, [x19, #0x18]
L0073  str      w0, [x19, #0x44]
L0074  cbz      x8, L0239
L0075  ldr      x8, [x8, #0x18]
L0076  cbz      x8, L0239
L0077  ldr      w9, [x8, #0x18]
L0078  cmp      w9, #4
L0079  b.ls     L0240
L0080  adrp     x21, ext_00023
L0081  ldr      x21, [x21, #0x558]
L0082  add      x0, x8, #0x40
L0083  mov      x1, xzr
L0084  bl       FP::AsInt
L0085  cmp      w0, #1
L0086  b.lt     L0109
L0087  mov      w1, w0
L0088  ldr      x0, [x19, #0x48]
L0089  cbz      x0, L0239
L0090  ldr      w10, [x0, #0x1c]
L0091  ldr      x8, [x0, #0x10]
L0092  ldr      x9, [x21]
L0093  add      w10, w10, #1
L0094  str      w10, [x0, #0x1c]
L0095  cbz      x8, L0239
L0096  ldrsw    x10, [x0, #0x18]
L0097  ldr      w11, [x8, #0x18]
L0098  cmp      w10, w11
L0099  b.hs     L0105
L0100  add      w9, w10, #1
L0101  add      x8, x8, x10, lsl #2
L0102  str      w9, [x0, #0x18]
L0103  str      w1, [x8, #0x20]
L0104  b        L0109
L0105  ldr      x8, [x9, #0x20]
L0106  ldr      x8, [x8, #0xc0]
L0107  ldr      x2, [x8, #0x70]
L0108  bl       ext_00088
L0109  ldr      x8, [x19, #0x18]
L0110  cbz      x8, L0239
L0111  ldr      x22, [x8, #0x18]
L0112  cbz      x22, L0239
L0113  ldr      x0, [x20]
L0114  ldr      w8, [x0, #0xe0]
L0115  cbnz     w8, L0117
L0116  bl       ext_00016
L0117  ldr      w8, [x22, #0x18]
L0118  cmp      w8, #5
L0119  b.ls     L0240
L0120  add      x0, x22, #0x48
L0121  mov      x1, xzr
L0122  bl       FP::AsInt
L0123  cmp      w0, #1
L0124  b.lt     L0147
L0125  mov      w1, w0
L0126  ldr      x0, [x19, #0x48]
L0127  cbz      x0, L0239
L0128  ldr      w10, [x0, #0x1c]
L0129  ldr      x8, [x0, #0x10]
L0130  ldr      x9, [x21]
L0131  add      w10, w10, #1
L0132  str      w10, [x0, #0x1c]
L0133  cbz      x8, L0239
L0134  ldrsw    x10, [x0, #0x18]
L0135  ldr      w11, [x8, #0x18]
L0136  cmp      w10, w11
L0137  b.hs     L0143
L0138  add      w9, w10, #1
L0139  add      x8, x8, x10, lsl #2
L0140  str      w9, [x0, #0x18]
L0141  str      w1, [x8, #0x20]
L0142  b        L0147
L0143  ldr      x8, [x9, #0x20]
L0144  ldr      x8, [x8, #0xc0]
L0145  ldr      x2, [x8, #0x70]
L0146  bl       ext_00088
L0147  ldr      x8, [x19, #0x18]
L0148  cbz      x8, L0239
L0149  ldr      x22, [x8, #0x18]
L0150  cbz      x22, L0239
L0151  ldr      x0, [x20]
L0152  ldr      w8, [x0, #0xe0]
L0153  cbnz     w8, L0155
L0154  bl       ext_00016
L0155  ldr      w8, [x22, #0x18]
L0156  cmp      w8, #6
L0157  b.ls     L0240
L0158  add      x0, x22, #0x50
L0159  mov      x1, xzr
L0160  bl       FP::AsInt
L0161  cmp      w0, #1
L0162  b.lt     L0185
L0163  mov      w1, w0
L0164  ldr      x0, [x19, #0x48]
L0165  cbz      x0, L0239
L0166  ldr      w10, [x0, #0x1c]
L0167  ldr      x8, [x0, #0x10]
L0168  ldr      x9, [x21]
L0169  add      w10, w10, #1
L0170  str      w10, [x0, #0x1c]
L0171  cbz      x8, L0239
L0172  ldrsw    x10, [x0, #0x18]
L0173  ldr      w11, [x8, #0x18]
L0174  cmp      w10, w11
L0175  b.hs     L0181
L0176  add      w9, w10, #1
L0177  add      x8, x8, x10, lsl #2
L0178  str      w9, [x0, #0x18]
L0179  str      w1, [x8, #0x20]
L0180  b        L0185
L0181  ldr      x8, [x9, #0x20]
L0182  ldr      x8, [x8, #0xc0]
L0183  ldr      x2, [x8, #0x70]
L0184  bl       ext_00088
L0185  ldr      x8, [x19, #0x18]
L0186  cbz      x8, L0239
L0187  ldr      x21, [x8, #0x18]
L0188  cbz      x21, L0239
L0189  ldr      x0, [x20]
L0190  ldr      w8, [x0, #0xe0]
L0191  cbnz     w8, L0193
L0192  bl       ext_00016
L0193  ldr      w8, [x21, #0x18]
L0194  cmp      w8, #7
L0195  b.ls     L0240
L0196  add      x0, x21, #0x58
L0197  mov      x1, xzr
L0198  bl       FP::AsInt
L0199  ldr      x8, [x19, #0x18]
L0200  cmp      w0, #1
L0201  cset     w9, lt
L0202  strb     w9, [x19, #0x50]
L0203  cbz      x8, L0239
L0204  ldr      x8, [x8, #0x18]
L0205  cbz      x8, L0239
L0206  ldr      w9, [x8, #0x18]
L0207  cmp      w9, #8
L0208  b.ls     L0240
L0209  ldr      x9, [x8, #0x60]
L0210  ldr      x8, [x19, #0x20]
L0211  str      x9, [x19, #0x58]
L0212  cbz      x8, L0239
L0213  adrp     x9, ext_00023
L0214  ldr      x9, [x9, #0x508]
L0215  adrp     x21, ext_00184
L0216  ldr      x20, [x8, #0x200]
L0217  ldr      x0, [x9]
L0218  ldr      x21, [x21, #0xc60]
L0219  bl       ext_00004
L0220  ldr      x2, [x21]
L0221  mov      x1, x19
L0222  mov      x3, xzr
L0223  mov      x21, x0
L0224  bl       ext_00199
L0225  cbz      x20, L0239
L0226  adrp     x8, ext_00184
L0227  ldr      x8, [x8, #0xa28]
L0228  ldr      x3, [x19, #0x20]
L0229  mov      w1, #0x2c
L0230  mov      x0, x20
L0231  ldr      x4, [x8]
L0232  mov      x2, x21
L0233  bl       ext_00200
L0234  mov      x0, x19
L0235  ldp      x19, x30, [sp, #0x20]
L0236  ldp      x21, x20, [sp, #0x10]
L0237  ldr      x22, [sp], #0x30
L0238  b        BuffFuncCombineBuff::TryCombine
L0239  bl       ext_00011
L0240  bl       ext_00012

; 98744  BuffFuncCombineBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcdd]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xc60]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xcdd]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0050
L0019  adrp     x9, ext_00023
L0020  ldr      x9, [x9, #0x508]
L0021  adrp     x21, ext_00184
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0xc60]
L0025  bl       ext_00004
L0026  ldr      x2, [x21]
L0027  mov      x1, x19
L0028  mov      x3, xzr
L0029  mov      x21, x0
L0030  bl       ext_00199
L0031  cbz      x20, L0050
L0032  adrp     x8, ext_00184
L0033  ldr      x8, [x8, #0xa38]
L0034  mov      w1, #0x2c
L0035  mov      x0, x20
L0036  mov      x2, x21
L0037  ldr      x3, [x8]
L0038  bl       ext_00201
L0039  mov      x0, x19
L0040  mov      x1, xzr
L0041  bl       BuffBaseFunc::get_Context
L0042  cbz      x0, L0050
L0043  ldr      x0, [x0, #0x58]
L0044  cbz      x0, L0050
L0045  add      x1, x19, #0x70
L0046  ldp      x19, x30, [sp, #0x10]
L0047  mov      x2, xzr
L0048  ldp      x21, x20, [sp], #0x20
L0049  b        FTimerMgr::DestroyTimer
L0050  bl       ext_00011

; 98745  BuffFuncCombineBuff::ChangeBuffStackNum(buffId)
L0000  ldr      w8, [x0, #0x38]
L0001  cmp      w8, w1
L0002  b.eq     L0006
L0003  ldr      w8, [x0, #0x40]
L0004  cmp      w8, w1
L0005  b.ne     L0007
L0006  b        BuffFuncCombineBuff::TryCombine
L0007  ret

; 98746  BuffFuncCombineBuff::IsInCD()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xcde]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xcde]
L0013  ldr      x0, [x21]
L0014  ldr      x20, [x19, #0x58]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_00016
L0018  ldr      x0, [x21]
L0019  ldr      x8, [x0, #0xb8]
L0020  mov      x0, x20
L0021  mov      x2, xzr
L0022  ldr      x1, [x8, #0x30]
L0023  bl       FP::op_GreaterThan
L0024  tbz      w0, #0, L0048
L0025  ldrb     w8, [x19, #0x68]
L0026  cbz      w8, L0048
L0027  mov      x0, x19
L0028  mov      x1, xzr
L0029  bl       BuffBaseFunc::get_Context
L0030  cbz      x0, L0052
L0031  ldr      x8, [x21]
L0032  ldr      x20, [x0, #0x20]
L0033  ldp      x21, x19, [x19, #0x58]
L0034  ldr      w9, [x8, #0xe0]
L0035  cbnz     w9, L0038
L0036  mov      x0, x8
L0037  bl       ext_00016
L0038  mov      x0, x19
L0039  mov      x1, x21
L0040  mov      x2, xzr
L0041  bl       FP::op_Addition
L0042  ldp      x19, x30, [sp, #0x10]
L0043  mov      x1, x0
L0044  mov      x0, x20
L0045  mov      x2, xzr
L0046  ldp      x21, x20, [sp], #0x20
L0047  b        FP::op_LessThan
L0048  ldp      x19, x30, [sp, #0x10]
L0049  mov      w0, wzr
L0050  ldp      x21, x20, [sp], #0x20
L0051  ret
L0052  bl       ext_00011

; 98747  BuffFuncCombineBuff::TryCombine()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0039
L0003  mov      x19, x0
L0004  ldr      x0, [x8, #0xa0]
L0005  cbz      x0, L0039
L0006  ldr      w1, [x19, #0x38]
L0007  mov      x2, xzr
L0008  bl       BuffManger::GetBuffItem
L0009  cbz      x0, L0012
L0010  ldr      w8, [x0, #0x10]
L0011  b        L0013
L0012  mov      w8, wzr
L0013  ldr      w9, [x19, #0x3c]
L0014  cmp      w8, w9
L0015  b.lt     L0034
L0016  ldr      w1, [x19, #0x40]
L0017  cbz      w1, L0031
L0018  ldr      x8, [x19, #0x20]
L0019  cbz      x8, L0039
L0020  ldr      x0, [x8, #0xa0]
L0021  cbz      x0, L0039
L0022  mov      x2, xzr
L0023  bl       BuffManger::GetBuffItem
L0024  cbz      x0, L0027
L0025  ldr      w8, [x0, #0x10]
L0026  b        L0028
L0027  mov      w8, wzr
L0028  ldr      w9, [x19, #0x44]
L0029  cmp      w8, w9
L0030  b.lt     L0034
L0031  mov      x0, x19
L0032  bl       BuffFuncCombineBuff::IsInCD
L0033  tbz      w0, #0, L0036
L0034  ldp      x19, x30, [sp], #0x10
L0035  ret
L0036  mov      x0, x19
L0037  ldp      x19, x30, [sp], #0x10
L0038  b        BuffFuncCombineBuff::DoCombine
L0039  bl       ext_00011

; 98748  BuffFuncCombineBuff::OnCombineCDExpired()
L0000  b        BuffFuncCombineBuff::TryCombine

; 98749  BuffFuncCombineBuff::DoCombine()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xcdf]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0028
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0xb28]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0xc68]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00023
L0018  ldr      x0, [x0, #0x538]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00023
L0021  ldr      x0, [x0, #0x548]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00184
L0024  ldr      x0, [x0, #0xc70]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x20, #0xcdf]
L0028  mov      w8, #1
L0029  mov      x0, x19
L0030  mov      x1, xzr
L0031  strb     w8, [x19, #0x68]
L0032  bl       BuffBaseFunc::get_Context
L0033  cbz      x0, L0136
L0034  ldr      x8, [x0, #0x20]
L0035  ldr      x0, [x19, #0x48]
L0036  str      x8, [x19, #0x60]
L0037  cbz      x0, L0136
L0038  adrp     x21, ext_00023
L0039  adrp     x22, ext_00001
L0040  adrp     x25, ext_00023
L0041  adrp     x23, ext_00184
L0042  adrp     x24, ext_00184
L0043  ldr      x21, [x21, #0x548]
L0044  ldr      x22, [x22, #0x698]
L0045  ldr      x25, [x25, #0xb28]
L0046  ldr      x23, [x23, #0xc68]
L0047  ldr      x24, [x24, #0xc70]
L0048  mov      w20, wzr
L0049  ldr      w8, [x0, #0x18]
L0050  cmp      w20, w8
L0051  b.ge     L0070
L0052  ldr      x2, [x21]
L0053  mov      w1, w20
L0054  bl       ext_00193
L0055  ldr      x2, [x19, #0x20]
L0056  cbz      x2, L0136
L0057  mov      w1, w0
L0058  ldr      x0, [x2, #0xa0]
L0059  cbz      x0, L0136
L0060  mov      w3, wzr
L0061  mov      w4, wzr
L0062  mov      w5, wzr
L0063  mov      w6, wzr
L0064  mov      x7, xzr
L0065  bl       BuffManger::AddBuff
L0066  ldr      x0, [x19, #0x48]
L0067  add      w20, w20, #1
L0068  cbnz     x0, L0049
L0069  b        L0136
L0070  ldrb     w8, [x19, #0x50]
L0071  cbz      w8, L0088
L0072  ldr      x8, [x19, #0x20]
L0073  cbz      x8, L0136
L0074  ldr      x0, [x8, #0xa0]
L0075  cbz      x0, L0136
L0076  ldp      w1, w2, [x19, #0x38]
L0077  mov      x3, xzr
L0078  bl       BuffManger::RmvBuffStack
L0079  ldr      w1, [x19, #0x40]
L0080  cbz      w1, L0088
L0081  ldr      x8, [x19, #0x20]
L0082  cbz      x8, L0136
L0083  ldr      x0, [x8, #0xa0]
L0084  cbz      x0, L0136
L0085  ldr      w2, [x19, #0x44]
L0086  mov      x3, xzr
L0087  bl       BuffManger::RmvBuffStack
L0088  mov      x0, x19
L0089  mov      x1, xzr
L0090  bl       BuffBaseFunc::get_Context
L0091  cbz      x0, L0136
L0092  ldr      x0, [x0, #0x58]
L0093  cbz      x0, L0136
L0094  add      x20, x19, #0x70
L0095  mov      x1, x20
L0096  mov      x2, xzr
L0097  bl       FTimerMgr::DestroyTimer
L0098  ldr      x0, [x22]
L0099  ldr      x21, [x19, #0x58]
L0100  ldr      w8, [x0, #0xe0]
L0101  cbnz     w8, L0104
L0102  bl       ext_00016
L0103  ldr      x0, [x22]
L0104  ldr      x8, [x0, #0xb8]
L0105  mov      x0, x21
L0106  mov      x2, xzr
L0107  ldr      x1, [x8, #0x30]
L0108  bl       FP::op_GreaterThan
L0109  tbz      w0, #0, L0131
L0110  mov      x0, x19
L0111  mov      x1, xzr
L0112  bl       BuffBaseFunc::get_Context
L0113  cbz      x0, L0136
L0114  ldr      x22, [x0, #0x58]
L0115  ldr      x0, [x25]
L0116  ldr      x21, [x19, #0x58]
L0117  bl       ext_00004
L0118  ldr      x2, [x23]
L0119  mov      x1, x19
L0120  mov      x3, xzr
L0121  mov      x23, x0
L0122  bl       ext_00024
L0123  cbz      x22, L0136
L0124  ldr      x1, [x24]
L0125  mov      x0, x22
L0126  mov      x2, x21
L0127  mov      x3, x23
L0128  mov      x4, xzr
L0129  bl       FTimerMgr::CreateOnceTimer
L0130  str      x0, [x20]
L0131  ldp      x19, x30, [sp, #0x30]
L0132  ldp      x21, x20, [sp, #0x20]
L0133  ldp      x23, x22, [sp, #0x10]
L0134  ldp      x25, x24, [sp], #0x40
L0135  ret
L0136  bl       ext_00011

; 98750  BuffFuncCombineBuff::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00023
L0005  adrp     x20, ext_00023
L0006  adrp     x21, ext_00001
L0007  ldrb     w8, [x22, #0xce0]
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
L0023  strb     w8, [x22, #0xce0]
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
L0043  b        BuffBaseFunc::.ctor
