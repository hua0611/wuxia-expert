; 98737  BuffFuncCheckBuffStackOnBuffChange::OnCreate()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xcd6]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x508]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xa28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xc58]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x698]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00023
L0023  ldr      x0, [x0, #0x558]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00017
L0026  ldr      x0, [x0, #0x508]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xcd6]
L0030  ldr      x8, [x19, #0x18]
L0031  cbz      x8, L0217
L0032  ldr      x20, [x8, #0x18]
L0033  cbz      x20, L0217
L0034  adrp     x22, ext_00001
L0035  ldr      x22, [x22, #0x698]
L0036  ldr      x0, [x22]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  ldr      w8, [x20, #0x18]
L0041  cbz      w8, L0218
L0042  add      x0, x20, #0x20
L0043  mov      x1, xzr
L0044  bl       FP::AsInt
L0045  ldr      x8, [x19, #0x18]
L0046  str      w0, [x19, #0x38]
L0047  cbz      x8, L0217
L0048  ldr      x8, [x8, #0x18]
L0049  cbz      x8, L0217
L0050  ldr      w9, [x8, #0x18]
L0051  cmp      w9, #1
L0052  b.ls     L0218
L0053  add      x0, x8, #0x28
L0054  mov      x1, xzr
L0055  bl       FP::AsInt
L0056  ldr      x8, [x19, #0x18]
L0057  str      w0, [x19, #0x3c]
L0058  cbz      x8, L0217
L0059  ldr      x8, [x8, #0x18]
L0060  cbz      x8, L0217
L0061  ldr      w9, [x8, #0x18]
L0062  cmp      w9, #2
L0063  b.ls     L0218
L0064  add      x0, x8, #0x30
L0065  mov      x1, xzr
L0066  bl       FP::AsInt
L0067  ldr      x8, [x19, #0x18]
L0068  str      w0, [x19, #0x40]
L0069  cbz      x8, L0217
L0070  ldr      x8, [x8, #0x18]
L0071  cbz      x8, L0217
L0072  ldr      w9, [x8, #0x18]
L0073  cmp      w9, #3
L0074  b.ls     L0218
L0075  add      x0, x8, #0x38
L0076  mov      x1, xzr
L0077  bl       FP::AsInt
L0078  ldr      x8, [x19, #0x48]
L0079  str      w0, [x19, #0x44]
L0080  cbz      x8, L0217
L0081  adrp     x26, ext_00023
L0082  adrp     x25, ext_00023
L0083  adrp     x24, ext_00184
L0084  ldr      x26, [x26, #0x558]
L0085  ldr      x25, [x25, #0x508]
L0086  ldr      x24, [x24, #0xc58]
L0087  ldr      w9, [x8, #0x1c]
L0088  adrp     x23, ext_00184
L0089  ldr      x23, [x23, #0xa28]
L0090  mov      w27, #5
L0091  add      w9, w9, #1
L0092  mov      w28, #0x40
L0093  stp      wzr, w9, [x8, #0x18]
L0094  strb     wzr, [x19, #0x50]
L0095  ldr      x8, [x19, #0x18]
L0096  cbz      x8, L0217
L0097  ldr      x20, [x8, #0x18]
L0098  cbz      x20, L0217
L0099  ldr      x0, [x22]
L0100  ldr      w8, [x0, #0xe0]
L0101  cbnz     w8, L0103
L0102  bl       ext_00016
L0103  ldr      w8, [x20, #0x18]
L0104  sub      x9, x27, #1
L0105  cmp      x9, x8
L0106  b.hs     L0218
L0107  add      x0, x20, x28
L0108  mov      x1, xzr
L0109  bl       FP::AsInt
L0110  cmp      w0, #1
L0111  b.lt     L0175
L0112  ldr      x8, [x19, #0x18]
L0113  cbz      x8, L0217
L0114  ldr      x20, [x8, #0x18]
L0115  cbz      x20, L0217
L0116  mov      w21, w0
L0117  ldr      x0, [x22]
L0118  ldr      w8, [x0, #0xe0]
L0119  cbnz     w8, L0121
L0120  bl       ext_00016
L0121  ldr      w8, [x20, #0x18]
L0122  cmp      x27, x8
L0123  b.hs     L0218
L0124  add      x8, x20, x28
L0125  add      x0, x8, #8
L0126  mov      x1, xzr
L0127  bl       FP::AsInt
L0128  ldr      x8, [x19, #0x48]
L0129  cbz      x8, L0217
L0130  ldr      w11, [x8, #0x1c]
L0131  ldr      x9, [x8, #0x10]
L0132  ldr      x10, [x26]
L0133  add      w11, w11, #1
L0134  str      w11, [x8, #0x1c]
L0135  cbz      x9, L0217
L0136  ldrsw    x11, [x8, #0x18]
L0137  ldr      w12, [x9, #0x18]
L0138  mov      w20, w0
L0139  cmp      w11, w12
L0140  b.hs     L0146
L0141  add      w10, w11, #1
L0142  add      x9, x9, x11, lsl #2
L0143  str      w10, [x8, #0x18]
L0144  str      w21, [x9, #0x20]
L0145  b        L0154
L0146  ldr      x9, [x10, #0x20]
L0147  mov      x0, x8
L0148  mov      w1, w21
L0149  ldr      x9, [x9, #0xc0]
L0150  ldr      x2, [x9, #0x70]
L0151  bl       ext_00088
L0152  ldr      x8, [x19, #0x48]
L0153  cbz      x8, L0217
L0154  ldr      w11, [x8, #0x1c]
L0155  ldr      x9, [x8, #0x10]
L0156  ldr      x10, [x26]
L0157  add      w11, w11, #1
L0158  str      w11, [x8, #0x1c]
L0159  cbz      x9, L0217
L0160  ldrsw    x11, [x8, #0x18]
L0161  ldr      w12, [x9, #0x18]
L0162  cmp      w11, w12
L0163  b.hs     L0169
L0164  add      w10, w11, #1
L0165  add      x9, x9, x11, lsl #2
L0166  str      w10, [x8, #0x18]
L0167  str      w20, [x9, #0x20]
L0168  b        L0175
L0169  ldr      x9, [x10, #0x20]
L0170  mov      x0, x8
L0171  mov      w1, w20
L0172  ldr      x9, [x9, #0xc0]
L0173  ldr      x2, [x9, #0x70]
L0174  bl       ext_00088
L0175  add      x27, x27, #2
L0176  cmp      x27, #0xd
L0177  add      x28, x28, #0x10
L0178  b.ne     L0095
L0179  ldr      x8, [x19, #0x20]
L0180  cbz      x8, L0217
L0181  ldr      x0, [x8, #0xa0]
L0182  cbz      x0, L0217
L0183  ldr      w1, [x19, #0x38]
L0184  mov      x2, xzr
L0185  bl       BuffManger::GetBuffItem
L0186  cbz      x0, L0194
L0187  ldr      w8, [x0, #0x10]
L0188  ldr      w9, [x19, #0x3c]
L0189  str      w8, [x19, #0x54]
L0190  cmp      w8, w9
L0191  b.lt     L0194
L0192  mov      x0, x19
L0193  bl       BuffFuncCheckBuffStackOnBuffChange::AddBuff
L0194  ldr      x8, [x19, #0x20]
L0195  cbz      x8, L0217
L0196  ldr      x0, [x25]
L0197  ldr      x20, [x8, #0x200]
L0198  bl       ext_00004
L0199  ldr      x2, [x24]
L0200  mov      x1, x19
L0201  mov      x3, xzr
L0202  mov      x21, x0
L0203  bl       ext_00199
L0204  cbz      x20, L0217
L0205  ldr      x3, [x19, #0x20]
L0206  ldr      x4, [x23]
L0207  mov      x0, x20
L0208  mov      x2, x21
L0209  ldp      x19, x30, [sp, #0x50]
L0210  ldp      x21, x20, [sp, #0x40]
L0211  ldp      x23, x22, [sp, #0x30]
L0212  ldp      x25, x24, [sp, #0x20]
L0213  ldp      x27, x26, [sp, #0x10]
L0214  mov      w1, #0x2c
L0215  ldr      x28, [sp], #0x60
L0216  b        ext_00200
L0217  bl       ext_00011
L0218  bl       ext_00012

; 98738  BuffFuncCheckBuffStackOnBuffChange::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcd7]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xc58]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xcd7]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0041
L0019  adrp     x9, ext_00023
L0020  ldr      x9, [x9, #0x508]
L0021  adrp     x21, ext_00184
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0xc58]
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

; 98739  BuffFuncCheckBuffStackOnBuffChange::OnChangeBuffStackNum(buffId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xcd8]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x538]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xcd8]
L0012  ldr      w8, [x19, #0x38]
L0013  cmp      w8, w20
L0014  b.ne     L0053
L0015  ldr      x8, [x19, #0x48]
L0016  cbz      x8, L0056
L0017  ldr      w8, [x8, #0x18]
L0018  cmp      w8, #1
L0019  b.lt     L0053
L0020  ldr      x8, [x19, #0x20]
L0021  cbz      x8, L0056
L0022  ldr      x0, [x8, #0xa0]
L0023  cbz      x0, L0056
L0024  mov      w1, w20
L0025  mov      x2, xzr
L0026  bl       BuffManger::GetBuffItem
L0027  cbz      x0, L0030
L0028  ldr      w20, [x0, #0x10]
L0029  b        L0031
L0030  mov      w20, wzr
L0031  ldr      w8, [x19, #0x54]
L0032  cmp      w20, w8
L0033  b.le     L0037
L0034  ldr      w9, [x19, #0x3c]
L0035  cmp      w20, w9
L0036  b.ge     L0050
L0037  cmp      w20, w8
L0038  b.ge     L0052
L0039  ldr      w8, [x19, #0x3c]
L0040  cmp      w20, w8
L0041  b.ge     L0052
L0042  ldr      w8, [x19, #0x44]
L0043  cmp      w8, #1
L0044  b.eq     L0052
L0045  ldrb     w8, [x19, #0x50]
L0046  cbz      w8, L0052
L0047  mov      x0, x19
L0048  bl       BuffFuncCheckBuffStackOnBuffChange::RemoveBuff
L0049  b        L0052
L0050  mov      x0, x19
L0051  bl       BuffFuncCheckBuffStackOnBuffChange::AddBuff
L0052  str      w20, [x19, #0x54]
L0053  ldp      x19, x30, [sp, #0x10]
L0054  ldp      x21, x20, [sp], #0x20
L0055  ret
L0056  bl       ext_00011

; 98740  BuffFuncCheckBuffStackOnBuffChange::AddBuff()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xcd9]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0x538]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x548]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xcd9]
L0016  ldr      w8, [x19, #0x40]
L0017  cmp      w8, #2
L0018  b.ne     L0026
L0019  ldr      x8, [x19, #0x20]
L0020  cbz      x8, L0111
L0021  ldr      x0, [x8, #0xa0]
L0022  cbz      x0, L0111
L0023  ldr      w1, [x19, #0x38]
L0024  mov      x2, xzr
L0025  bl       BuffManger::RmvBuff
L0026  adrp     x24, ext_00023
L0027  ldrb     w8, [x19, #0x50]
L0028  ldr      x0, [x19, #0x48]
L0029  ldr      x24, [x24, #0x548]
L0030  cbz      w8, L0078
L0031  cbz      x0, L0111
L0032  mov      w20, wzr
L0033  ldr      w8, [x0, #0x18]
L0034  cmp      w20, w8
L0035  b.ge     L0112
L0036  ldr      x8, [x19, #0x20]
L0037  cbz      x8, L0111
L0038  ldr      x2, [x24]
L0039  ldr      x21, [x8, #0xa0]
L0040  mov      w1, w20
L0041  bl       ext_00193
L0042  cbz      x21, L0111
L0043  mov      w1, w0
L0044  mov      x0, x21
L0045  mov      x2, xzr
L0046  bl       BuffManger::GetBuffItem
L0047  cbnz     x0, L0074
L0048  ldr      x8, [x19, #0x20]
L0049  cbz      x8, L0111
L0050  ldr      x0, [x19, #0x48]
L0051  cbz      x0, L0111
L0052  ldr      x2, [x24]
L0053  ldr      x21, [x8, #0xa0]
L0054  mov      w1, w20
L0055  bl       ext_00193
L0056  ldr      x8, [x19, #0x48]
L0057  cbz      x8, L0111
L0058  ldr      x2, [x24]
L0059  ldr      x23, [x19, #0x20]
L0060  mov      w22, w0
L0061  add      w1, w20, #1
L0062  mov      x0, x8
L0063  bl       ext_00193
L0064  cbz      x21, L0111
L0065  mov      w4, w0
L0066  mov      x0, x21
L0067  mov      w1, w22
L0068  mov      x2, x23
L0069  mov      w3, wzr
L0070  mov      w5, wzr
L0071  mov      w6, wzr
L0072  mov      x7, xzr
L0073  bl       BuffManger::AddBuff
L0074  ldr      x0, [x19, #0x48]
L0075  add      w20, w20, #2
L0076  cbnz     x0, L0033
L0077  b        L0111
L0078  cbz      x0, L0111
L0079  mov      w20, wzr
L0080  ldr      w8, [x0, #0x18]
L0081  cmp      w20, w8
L0082  b.ge     L0112
L0083  ldr      x8, [x19, #0x20]
L0084  cbz      x8, L0111
L0085  ldr      x2, [x24]
L0086  ldr      x21, [x8, #0xa0]
L0087  mov      w1, w20
L0088  bl       ext_00193
L0089  ldr      x8, [x19, #0x48]
L0090  cbz      x8, L0111
L0091  ldr      x2, [x24]
L0092  ldr      x23, [x19, #0x20]
L0093  add      w20, w20, #1
L0094  mov      w22, w0
L0095  mov      x0, x8
L0096  mov      w1, w20
L0097  bl       ext_00193
L0098  cbz      x21, L0111
L0099  mov      w4, w0
L0100  mov      x0, x21
L0101  mov      w1, w22
L0102  mov      x2, x23
L0103  mov      w3, wzr
L0104  mov      w5, wzr
L0105  mov      w6, wzr
L0106  mov      x7, xzr
L0107  bl       BuffManger::AddBuff
L0108  ldr      x0, [x19, #0x48]
L0109  add      w20, w20, #1
L0110  cbnz     x0, L0080
L0111  bl       ext_00011
L0112  mov      w8, #1
L0113  strb     w8, [x19, #0x50]
L0114  ldp      x19, x30, [sp, #0x30]
L0115  ldp      x21, x20, [sp, #0x20]
L0116  ldp      x23, x22, [sp, #0x10]
L0117  ldr      x24, [sp], #0x40
L0118  ret

; 98741  BuffFuncCheckBuffStackOnBuffChange::RemoveBuff()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xcda]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x538]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x548]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xcda]
L0015  ldr      x0, [x19, #0x48]
L0016  cbz      x0, L0037
L0017  adrp     x22, ext_00023
L0018  ldr      x22, [x22, #0x548]
L0019  mov      w20, wzr
L0020  ldr      w8, [x0, #0x18]
L0021  cmp      w20, w8
L0022  b.ge     L0038
L0023  ldr      x8, [x19, #0x20]
L0024  cbz      x8, L0037
L0025  ldr      x2, [x22]
L0026  ldr      x21, [x8, #0xa0]
L0027  mov      w1, w20
L0028  bl       ext_00193
L0029  cbz      x21, L0037
L0030  mov      w1, w0
L0031  mov      x0, x21
L0032  mov      x2, xzr
L0033  bl       BuffManger::RmvBuff
L0034  ldr      x0, [x19, #0x48]
L0035  add      w20, w20, #2
L0036  cbnz     x0, L0020
L0037  bl       ext_00011
L0038  strb     wzr, [x19, #0x50]
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  ldr      x22, [sp], #0x30
L0042  ret

; 98742  BuffFuncCheckBuffStackOnBuffChange::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0xcdb]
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
L0018  strb     w8, [x21, #0xcdb]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00095
L0024  str      x20, [x19, #0x48]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        BuffBaseFunc::.ctor
