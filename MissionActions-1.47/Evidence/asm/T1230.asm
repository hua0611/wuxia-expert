; 14031  C4Game.SevenDayHappyDataMgr::UpdateTaskData
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x24, ext_0000
L0008  adrp     x22, ext_0001
L0009  adrp     x23, ext_0002
L0010  ldrb     w8, [x24, #0xa0c]
L0011  ldr      x22, [x22, #0xb50]
L0012  ldr      x23, [x23, #0xe28]
L0013  mov      w20, w2
L0014  mov      x21, x1
L0015  mov      x19, x0
L0016  tbnz     w8, #0, L0070
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0xb50]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0xb48]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0004
L0024  ldr      x0, [x0, #0xbd8]
L0025  bl       ext_0003
L0026  adrp     x0, ext_0005
L0027  ldr      x0, [x0, #0x620]
L0028  bl       ext_0003
L0029  adrp     x0, ext_0001
L0030  ldr      x0, [x0, #0xb58]
L0031  bl       ext_0003
L0032  adrp     x0, ext_0001
L0033  ldr      x0, [x0, #0xb60]
L0034  bl       ext_0003
L0035  adrp     x0, ext_0001
L0036  ldr      x0, [x0, #0xb68]
L0037  bl       ext_0003
L0038  adrp     x0, ext_0001
L0039  ldr      x0, [x0, #0xb70]
L0040  bl       ext_0003
L0041  adrp     x0, ext_0001
L0042  ldr      x0, [x0, #0xb78]
L0043  bl       ext_0003
L0044  adrp     x0, ext_0004
L0045  ldr      x0, [x0, #0xab0]
L0046  bl       ext_0003
L0047  adrp     x0, ext_0006
L0048  ldr      x0, [x0, #0xc80]
L0049  bl       ext_0003
L0050  adrp     x0, ext_0001
L0051  ldr      x0, [x0, #0xb80]
L0052  bl       ext_0003
L0053  adrp     x0, ext_0007
L0054  ldr      x0, [x0, #0xbb0]
L0055  bl       ext_0003
L0056  adrp     x0, ext_0002
L0057  ldr      x0, [x0, #0x5e0]
L0058  bl       ext_0003
L0059  adrp     x0, ext_0007
L0060  ldr      x0, [x0, #0xbb8]
L0061  bl       ext_0003
L0062  adrp     x0, ext_0001
L0063  ldr      x0, [x0, #0xb88]
L0064  bl       ext_0003
L0065  adrp     x0, ext_0002
L0066  ldr      x0, [x0, #0xe28]
L0067  bl       ext_0003
L0068  mov      w8, #1
L0069  strb     w8, [x24, #0xa0c]
L0070  ldr      x0, [x22]
L0071  adrp     x24, ext_0001
L0072  ldr      x24, [x24, #0xb88]
L0073  bl       ext_0008
L0074  mov      x1, xzr
L0075  mov      x22, x0
L0076  bl       ext_0009
L0077  ldr      x0, [x23]
L0078  str      x22, [sp, #8]
L0079  ldr      w8, [x0, #0xe0]
L0080  cbnz     w8, L0082
L0081  bl       ext_0010
L0082  ldr      x2, [x24]
L0083  add      x1, sp, #8
L0084  mov      x0, x21
L0085  bl       ext_0011
L0086  ldr      x8, [sp, #8]
L0087  cbz      x8, L0271
L0088  ldur     q0, [x8, #0x14]
L0089  and      w9, w20, #0xff
L0090  cmp      w9, #1
L0091  str      q0, [x19, #0xa0]
L0092  b.ne     L0113
L0093  ldr      x0, [x19, #0x10]
L0094  cbz      x0, L0271
L0095  adrp     x8, ext_0001
L0096  ldr      x8, [x8, #0xb48]
L0097  ldr      x1, [x8]
L0098  bl       ext_0012
L0099  ldr      x0, [x19, #0x18]
L0100  cbz      x0, L0271
L0101  adrp     x8, ext_0005
L0102  ldr      x8, [x8, #0x620]
L0103  ldr      x1, [x8]
L0104  bl       ext_0013
L0105  ldr      x0, [x19, #0x20]
L0106  cbz      x0, L0271
L0107  adrp     x8, ext_0004
L0108  ldr      x8, [x8, #0xbd8]
L0109  ldr      x1, [x8]
L0110  bl       ext_0014
L0111  ldr      x8, [sp, #8]
L0112  cbz      x8, L0271
L0113  adrp     x28, ext_0001
L0114  adrp     x22, ext_0001
L0115  adrp     x23, ext_0001
L0116  adrp     x24, ext_0001
L0117  adrp     x29, ext_0001
L0118  adrp     x26, ext_0006
L0119  adrp     x25, ext_0004
L0120  ldr      x28, [x28, #0xb58]
L0121  ldr      x22, [x22, #0xb70]
L0122  ldr      x23, [x23, #0xb80]
L0123  ldr      x24, [x24, #0xb60]
L0124  ldr      x29, [x29, #0xb78]
L0125  ldr      x26, [x26, #0xc80]
L0126  ldr      x25, [x25, #0xab0]
L0127  mov      x27, xzr
L0128  ldr      w9, [x8, #0x24]
L0129  cmp      w27, w9
L0130  b.ge     L0178
L0131  ldr      x8, [x8, #0x28]
L0132  cbz      x8, L0271
L0133  ldr      w9, [x8, #0x18]
L0134  cmp      w27, w9
L0135  b.hs     L0272
L0136  add      x8, x8, x27, lsl #3
L0137  ldr      x20, [x8, #0x20]
L0138  cbz      x20, L0271
L0139  ldr      x0, [x19, #0x10]
L0140  cbz      x0, L0271
L0141  ldr      w1, [x20, #0x10]
L0142  ldr      x2, [x28]
L0143  bl       ext_0015
L0144  tbz      w0, #0, L0157
L0145  ldr      x0, [x19, #0x10]
L0146  cbz      x0, L0271
L0147  adrp     x8, ext_0001
L0148  ldr      w1, [x20, #0x10]
L0149  ldr      x8, [x8, #0xb68]
L0150  ldr      x2, [x8]
L0151  bl       ext_0016
L0152  cbz      x0, L0271
L0153  ldr      w1, [x20, #0x14]
L0154  ldr      x3, [x22]
L0155  mov      x2, x20
L0156  b        L0173
L0157  ldr      x0, [x23]
L0158  bl       ext_0008
L0159  ldr      x1, [x24]
L0160  mov      x21, x0
L0161  bl       ext_0017
L0162  cbz      x21, L0271
L0163  ldr      w1, [x20, #0x14]
L0164  ldr      x3, [x22]
L0165  mov      x0, x21
L0166  mov      x2, x20
L0167  bl       ext_0018
L0168  ldr      x0, [x19, #0x10]
L0169  cbz      x0, L0271
L0170  ldr      w1, [x20, #0x10]
L0171  ldr      x3, [x29]
L0172  mov      x2, x21
L0173  bl       ext_0018
L0174  ldr      x8, [sp, #8]
L0175  add      x27, x27, #1
L0176  cbnz     x8, L0128
L0177  b        L0271
L0178  mov      x20, xzr
L0179  ldr      w9, [x8, #0x30]
L0180  cmp      w20, w9
L0181  b.ge     L0199
L0182  ldr      x8, [x8, #0x38]
L0183  cbz      x8, L0271
L0184  ldr      w9, [x8, #0x18]
L0185  cmp      w20, w9
L0186  b.hs     L0272
L0187  add      x8, x8, x20, lsl #3
L0188  ldr      x8, [x8, #0x20]
L0189  cbz      x8, L0271
L0190  ldr      x0, [x19, #0x18]
L0191  cbz      x0, L0271
L0192  ldp      w1, w2, [x8, #0x10]
L0193  ldr      x3, [x26]
L0194  bl       ext_0019
L0195  ldr      x8, [sp, #8]
L0196  add      x20, x20, #1
L0197  cbnz     x8, L0179
L0198  b        L0271
L0199  mov      w20, wzr
L0200  ldr      w10, [x8, #0x40]
L0201  sxtw     x9, w20
L0202  cmp      x9, x10
L0203  b.ge     L0224
L0204  ldr      x8, [x8, #0x48]
L0205  cbz      x8, L0271
L0206  ldr      w10, [x8, #0x18]
L0207  cmp      w9, w10
L0208  b.hs     L0272
L0209  add      x8, x8, x9, lsl #3
L0210  ldr      x8, [x8, #0x20]
L0211  cbz      x8, L0271
L0212  ldr      x0, [x19, #0x20]
L0213  cbz      x0, L0271
L0214  ldrb     w10, [x8, #0x18]
L0215  ldr      w1, [x8, #0x10]
L0216  ldr      x3, [x25]
L0217  add      w20, w9, #1
L0218  cmp      w10, #0
L0219  cset     w2, ne
L0220  bl       ext_0020
L0221  ldr      x8, [sp, #8]
L0222  cbnz     x8, L0200
L0223  b        L0271
L0224  mov      x0, x19
L0225  bl       SevenDayHappyDataMgr::UpdateOtherInfo@M14032
L0226  adrp     x8, ext_0002
L0227  ldr      x8, [x8, #0x5e0]
L0228  ldr      x0, [x8]
L0229  ldr      w8, [x0, #0xe0]
L0230  cbnz     w8, L0232
L0231  bl       ext_0010
L0232  adrp     x8, ext_0007
L0233  ldr      x8, [x8, #0xbb0]
L0234  ldr      x0, [x8]
L0235  bl       ext_0021
L0236  cbz      x0, L0271
L0237  ldr      x8, [x0]
L0238  adrp     x10, ext_0007
L0239  mov      x19, x0
L0240  ldrh     w9, [x8, #0x12e]
L0241  ldr      x10, [x10, #0xbb8]
L0242  ldr      x1, [x10]
L0243  cbz      x9, L0252
L0244  ldr      x10, [x8, #0xb0]
L0245  add      x10, x10, #8
L0246  ldur     x11, [x10, #-8]
L0247  cmp      x11, x1
L0248  b.eq     L0256
L0249  subs     x9, x9, #1
L0250  add      x10, x10, #0x10
L0251  b.ne     L0246
L0252  mov      w2, #0x13
L0253  mov      x0, x19
L0254  bl       ext_0022
L0255  b        L0260
L0256  ldr      w9, [x10]
L0257  add      w9, w9, #0x13
L0258  add      x8, x8, w9, sxtw #4
L0259  add      x0, x8, #0x138
L0260  ldp      x8, x1, [x0]
L0261  mov      x0, x19
L0262  blr      x8
L0263  ldp      x29, x30, [sp, #0x60]
L0264  ldp      x20, x19, [sp, #0x50]
L0265  ldp      x22, x21, [sp, #0x40]
L0266  ldp      x24, x23, [sp, #0x30]
L0267  ldp      x26, x25, [sp, #0x20]
L0268  ldp      x28, x27, [sp, #0x10]
L0269  add      sp, sp, #0x70
L0270  ret
L0271  bl       ext_0023
L0272  bl       ext_0024

; 14033  C4Game.SevenDayHappyDataMgr::UpdateSubTaskCfg
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x23, ext_0000
L0007  adrp     x21, ext_0001
L0008  adrp     x22, ext_0002
L0009  ldrb     w8, [x23, #0xa0e]
L0010  ldr      x21, [x21, #0xbd8]
L0011  ldr      x22, [x22, #0xe28]
L0012  mov      x20, x1
L0013  mov      x19, x0
L0014  tbnz     w8, #0, L0047
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xbd8]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0xb38]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0xbe0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0xbc0]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0001
L0028  ldr      x0, [x0, #0xbe8]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0001
L0031  ldr      x0, [x0, #0xbf0]
L0032  bl       ext_0003
L0033  adrp     x0, ext_0001
L0034  ldr      x0, [x0, #0xbf8]
L0035  bl       ext_0003
L0036  adrp     x0, ext_0001
L0037  ldr      x0, [x0, #0xbb8]
L0038  bl       ext_0003
L0039  adrp     x0, ext_0001
L0040  ldr      x0, [x0, #0xc00]
L0041  bl       ext_0003
L0042  adrp     x0, ext_0002
L0043  ldr      x0, [x0, #0xe28]
L0044  bl       ext_0003
L0045  mov      w8, #1
L0046  strb     w8, [x23, #0xa0e]
L0047  ldr      x0, [x21]
L0048  adrp     x23, ext_0001
L0049  ldr      x23, [x23, #0xc00]
L0050  bl       ext_0004
L0051  mov      x1, xzr
L0052  mov      x21, x0
L0053  bl       ext_0005
L0054  ldr      x0, [x22]
L0055  str      x21, [sp, #8]
L0056  ldr      w8, [x0, #0xe0]
L0057  cbnz     w8, L0059
L0058  bl       ext_0006
L0059  ldr      x2, [x23]
L0060  add      x1, sp, #8
L0061  mov      x0, x20
L0062  bl       ext_0007
L0063  ldr      x0, [x19, #0x28]
L0064  cbz      x0, L0131
L0065  adrp     x8, ext_0001
L0066  ldr      x8, [x8, #0xb38]
L0067  ldr      x1, [x8]
L0068  bl       ext_0008
L0069  ldr      x8, [sp, #8]
L0070  cbz      x8, L0131
L0071  adrp     x23, ext_0001
L0072  adrp     x24, ext_0001
L0073  adrp     x25, ext_0001
L0074  adrp     x26, ext_0001
L0075  adrp     x27, ext_0001
L0076  adrp     x28, ext_0001
L0077  ldr      x23, [x23, #0xbe0]
L0078  ldr      x24, [x24, #0xbe8]
L0079  ldr      x25, [x25, #0xbf8]
L0080  ldr      x26, [x26, #0xbb8]
L0081  ldr      x27, [x27, #0xbc0]
L0082  ldr      x28, [x28, #0xbf0]
L0083  mov      x22, xzr
L0084  ldr      w9, [x8, #0x14]
L0085  cmp      w22, w9
L0086  b.ge     L0132
L0087  ldr      x8, [x8, #0x18]
L0088  cbz      x8, L0131
L0089  ldr      w9, [x8, #0x18]
L0090  cmp      w22, w9
L0091  b.hs     L0139
L0092  add      x8, x8, x22, lsl #3
L0093  ldr      x20, [x8, #0x20]
L0094  cbz      x20, L0131
L0095  ldr      x0, [x19, #0x28]
L0096  cbz      x0, L0131
L0097  ldr      w1, [x20, #0x10]
L0098  ldr      x2, [x23]
L0099  bl       ext_0009
L0100  tbz      w0, #0, L0111
L0101  ldr      x0, [x19, #0x28]
L0102  cbz      x0, L0131
L0103  ldr      w1, [x20, #0x10]
L0104  ldr      x2, [x24]
L0105  bl       ext_0010
L0106  cbz      x0, L0131
L0107  ldr      w1, [x20, #0x14]
L0108  ldr      x3, [x25]
L0109  mov      x2, x20
L0110  b        L0127
L0111  ldr      x0, [x26]
L0112  bl       ext_0004
L0113  ldr      x1, [x27]
L0114  mov      x21, x0
L0115  bl       ext_0011
L0116  cbz      x21, L0131
L0117  ldr      w1, [x20, #0x14]
L0118  ldr      x3, [x25]
L0119  mov      x0, x21
L0120  mov      x2, x20
L0121  bl       ext_0012
L0122  ldr      x0, [x19, #0x28]
L0123  cbz      x0, L0131
L0124  ldr      w1, [x20, #0x10]
L0125  ldr      x3, [x28]
L0126  mov      x2, x21
L0127  bl       ext_0012
L0128  ldr      x8, [sp, #8]
L0129  add      x22, x22, #1
L0130  cbnz     x8, L0084
L0131  bl       ext_0013
L0132  ldp      x19, x30, [sp, #0x50]
L0133  ldp      x21, x20, [sp, #0x40]
L0134  ldp      x23, x22, [sp, #0x30]
L0135  ldp      x25, x24, [sp, #0x20]
L0136  ldp      x27, x26, [sp, #0x10]
L0137  ldr      x28, [sp], #0x60
L0138  ret
L0139  bl       ext_0014

; 14034  C4Game.SevenDayHappyDataMgr::UpdateTaskCfg
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x23, ext_0000
L0008  adrp     x21, ext_0001
L0009  adrp     x22, ext_0002
L0010  ldrb     w8, [x23, #0xa0f]
L0011  ldr      x21, [x21, #0xc08]
L0012  ldr      x22, [x22, #0xe28]
L0013  mov      x20, x1
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0063
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xc08]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0x850]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0005
L0023  ldr      x0, [x0, #0x230]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0xb40]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0001
L0029  ldr      x0, [x0, #0xc10]
L0030  bl       ext_0003
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0xc18]
L0033  bl       ext_0003
L0034  adrp     x0, ext_0001
L0035  ldr      x0, [x0, #0xc20]
L0036  bl       ext_0003
L0037  adrp     x0, ext_0006
L0038  ldr      x0, [x0, #0x528]
L0039  bl       ext_0003
L0040  adrp     x0, ext_0007
L0041  ldr      x0, [x0, #0x558]
L0042  bl       ext_0003
L0043  adrp     x0, ext_0004
L0044  ldr      x0, [x0, #0x860]
L0045  bl       ext_0003
L0046  adrp     x0, ext_0007
L0047  ldr      x0, [x0, #0x588]
L0048  bl       ext_0003
L0049  adrp     x0, ext_0007
L0050  ldr      x0, [x0, #0x580]
L0051  bl       ext_0003
L0052  adrp     x0, ext_0001
L0053  ldr      x0, [x0, #0xc28]
L0054  bl       ext_0003
L0055  adrp     x0, ext_0002
L0056  ldr      x0, [x0, #0xe28]
L0057  bl       ext_0003
L0058  adrp     x0, ext_0001
L0059  ldr      x0, [x0, #0xc30]
L0060  bl       ext_0003
L0061  mov      w8, #1
L0062  strb     w8, [x23, #0xa0f]
L0063  ldr      x0, [x21]
L0064  adrp     x23, ext_0001
L0065  ldr      x23, [x23, #0xc28]
L0066  bl       ext_0008
L0067  mov      x1, xzr
L0068  mov      x21, x0
L0069  bl       ext_0009
L0070  ldr      x0, [x22]
L0071  str      x21, [sp, #8]
L0072  ldr      w8, [x0, #0xe0]
L0073  cbnz     w8, L0075
L0074  bl       ext_0010
L0075  ldr      x2, [x23]
L0076  add      x1, sp, #8
L0077  mov      x0, x20
L0078  bl       ext_0011
L0079  ldr      x0, [x19, #0x30]
L0080  cbz      x0, L0219
L0081  adrp     x8, ext_0001
L0082  ldr      x8, [x8, #0xb40]
L0083  ldr      x1, [x8]
L0084  bl       ext_0012
L0085  ldr      x0, [x19, #0x38]
L0086  cbz      x0, L0219
L0087  adrp     x8, ext_0005
L0088  ldr      x8, [x8, #0x230]
L0089  ldr      x1, [x8]
L0090  bl       ext_0012
L0091  ldr      x8, [sp, #8]
L0092  cbz      x8, L0219
L0093  adrp     x23, ext_0001
L0094  adrp     x24, ext_0001
L0095  adrp     x25, ext_0001
L0096  adrp     x26, ext_0007
L0097  adrp     x27, ext_0004
L0098  adrp     x28, ext_0001
L0099  adrp     x29, ext_0004
L0100  ldr      x23, [x23, #0xc20]
L0101  ldr      x24, [x24, #0xc10]
L0102  ldr      x25, [x25, #0xc18]
L0103  ldr      x26, [x26, #0x558]
L0104  ldr      x27, [x27, #0x850]
L0105  ldr      x28, [x28, #0xc30]
L0106  ldr      x29, [x29, #0x860]
L0107  mov      x22, xzr
L0108  ldr      w9, [x8, #0x14]
L0109  cmp      w22, w9
L0110  b.ge     L0220
L0111  ldr      x8, [x8, #0x18]
L0112  cbz      x8, L0219
L0113  ldr      w9, [x8, #0x18]
L0114  cmp      w22, w9
L0115  b.hs     L0228
L0116  add      x8, x8, x22, lsl #3
L0117  ldr      x20, [x8, #0x20]
L0118  cbz      x20, L0219
L0119  ldr      x0, [x19, #0x30]
L0120  cbz      x0, L0219
L0121  ldr      w1, [x20, #0x10]
L0122  ldr      x3, [x23]
L0123  mov      x2, x20
L0124  bl       ext_0013
L0125  ldr      x0, [x19, #0x38]
L0126  cbz      x0, L0219
L0127  ldr      w1, [x20, #0x20]
L0128  ldr      x2, [x24]
L0129  bl       ext_0014
L0130  tbz      w0, #0, L0153
L0131  ldr      x0, [x19, #0x38]
L0132  cbz      x0, L0219
L0133  ldr      w1, [x20, #0x20]
L0134  ldr      x2, [x25]
L0135  bl       ext_0015
L0136  cbz      x0, L0219
L0137  ldr      w10, [x0, #0x1c]
L0138  ldr      w1, [x20, #0x10]
L0139  ldr      x8, [x0, #0x10]
L0140  ldr      x9, [x26]
L0141  add      w10, w10, #1
L0142  str      w10, [x0, #0x1c]
L0143  cbz      x8, L0219
L0144  ldrsw    x10, [x0, #0x18]
L0145  ldr      w11, [x8, #0x18]
L0146  cmp      w10, w11
L0147  b.hs     L0193
L0148  add      w9, w10, #1
L0149  add      x8, x8, x10, lsl #2
L0150  str      w9, [x0, #0x18]
L0151  str      w1, [x8, #0x20]
L0152  b        L0197
L0153  adrp     x8, ext_0007
L0154  ldr      x8, [x8, #0x580]
L0155  ldr      x0, [x8]
L0156  bl       ext_0008
L0157  adrp     x8, ext_0007
L0158  ldr      x8, [x8, #0x588]
L0159  mov      x21, x0
L0160  ldr      x1, [x8]
L0161  bl       ext_0016
L0162  cbz      x21, L0219
L0163  ldr      w10, [x21, #0x1c]
L0164  ldr      w1, [x20, #0x10]
L0165  ldr      x8, [x21, #0x10]
L0166  ldr      x9, [x26]
L0167  add      w10, w10, #1
L0168  str      w10, [x21, #0x1c]
L0169  cbz      x8, L0219
L0170  ldrsw    x10, [x21, #0x18]
L0171  ldr      w11, [x8, #0x18]
L0172  cmp      w10, w11
L0173  b.hs     L0179
L0174  add      w9, w10, #1
L0175  add      x8, x8, x10, lsl #2
L0176  str      w9, [x21, #0x18]
L0177  str      w1, [x8, #0x20]
L0178  b        L0184
L0179  ldr      x8, [x9, #0x20]
L0180  mov      x0, x21
L0181  ldr      x8, [x8, #0xc0]
L0182  ldr      x2, [x8, #0x70]
L0183  bl       ext_0017
L0184  ldr      x0, [x19, #0x38]
L0185  cbz      x0, L0219
L0186  adrp     x8, ext_0006
L0187  ldr      w1, [x20, #0x20]
L0188  ldr      x8, [x8, #0x528]
L0189  mov      x2, x21
L0190  ldr      x3, [x8]
L0191  bl       ext_0013
L0192  b        L0197
L0193  ldr      x8, [x9, #0x20]
L0194  ldr      x8, [x8, #0xc0]
L0195  ldr      x2, [x8, #0x70]
L0196  bl       ext_0017
L0197  ldr      x0, [x19, #0x38]
L0198  cbz      x0, L0219
L0199  ldr      w1, [x20, #0x20]
L0200  ldr      x2, [x25]
L0201  bl       ext_0015
L0202  ldr      x8, [x27]
L0203  mov      x20, x0
L0204  mov      x0, x8
L0205  bl       ext_0008
L0206  ldr      x2, [x28]
L0207  mov      x1, x19
L0208  mov      x3, xzr
L0209  mov      x21, x0
L0210  bl       ext_0018
L0211  cbz      x20, L0219
L0212  ldr      x2, [x29]
L0213  mov      x0, x20
L0214  mov      x1, x21
L0215  bl       ext_0019
L0216  ldr      x8, [sp, #8]
L0217  add      x22, x22, #1
L0218  cbnz     x8, L0108
L0219  bl       ext_0020
L0220  ldp      x29, x30, [sp, #0x60]
L0221  ldp      x20, x19, [sp, #0x50]
L0222  ldp      x22, x21, [sp, #0x40]
L0223  ldp      x24, x23, [sp, #0x30]
L0224  ldp      x26, x25, [sp, #0x20]
L0225  ldp      x28, x27, [sp, #0x10]
L0226  add      sp, sp, #0x70
L0227  ret
L0228  bl       ext_0021

; 14036  C4Game.SevenDayHappyDataMgr::UpdateTaskAwardCfg
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_0000
L0005  adrp     x21, ext_0001
L0006  adrp     x22, ext_0002
L0007  ldrb     w8, [x23, #0xa10]
L0008  ldr      x21, [x21, #0xc38]
L0009  ldr      x22, [x22, #0xe28]
L0010  mov      x20, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0030
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0xc38]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x268]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0005
L0020  ldr      x0, [x0, #0xbf0]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0001
L0023  ldr      x0, [x0, #0xc40]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0002
L0026  ldr      x0, [x0, #0xe28]
L0027  bl       ext_0003
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0xa10]
L0030  ldr      x0, [x21]
L0031  adrp     x23, ext_0001
L0032  ldr      x23, [x23, #0xc40]
L0033  bl       ext_0006
L0034  mov      x1, xzr
L0035  mov      x21, x0
L0036  bl       ext_0007
L0037  ldr      x0, [x22]
L0038  str      x21, [sp, #8]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_0008
L0042  ldr      x2, [x23]
L0043  add      x1, sp, #8
L0044  mov      x0, x20
L0045  bl       ext_0009
L0046  ldr      x0, [x19, #0x40]
L0047  cbz      x0, L0077
L0048  adrp     x8, ext_0004
L0049  ldr      x8, [x8, #0x268]
L0050  ldr      x1, [x8]
L0051  bl       ext_0010
L0052  ldr      x8, [sp, #8]
L0053  cbz      x8, L0077
L0054  adrp     x21, ext_0005
L0055  ldr      x21, [x21, #0xbf0]
L0056  mov      x20, xzr
L0057  ldr      w9, [x8, #0x14]
L0058  cmp      w20, w9
L0059  b.ge     L0078
L0060  ldr      x8, [x8, #0x18]
L0061  cbz      x8, L0077
L0062  ldr      w9, [x8, #0x18]
L0063  cmp      w20, w9
L0064  b.hs     L0083
L0065  add      x8, x8, x20, lsl #3
L0066  ldr      x8, [x8, #0x20]
L0067  cbz      x8, L0077
L0068  ldr      x0, [x19, #0x40]
L0069  cbz      x0, L0077
L0070  ldr      x2, [x8, #0x18]
L0071  ldr      w1, [x8, #0x10]
L0072  ldr      x3, [x21]
L0073  bl       ext_0011
L0074  ldr      x8, [sp, #8]
L0075  add      x20, x20, #1
L0076  cbnz     x8, L0057
L0077  bl       ext_0012
L0078  ldp      x19, x30, [sp, #0x30]
L0079  ldp      x21, x20, [sp, #0x20]
L0080  ldp      x23, x22, [sp, #0x10]
L0081  add      sp, sp, #0x40
L0082  ret
L0083  bl       ext_0013

; 14038  C4Game.SevenDayHappyDataMgr::GetTaskIDListByDay
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xa12]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x218]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x588]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xa12]
L0019  str      xzr, [sp, #8]
L0020  ldr      x0, [x20, #0x38]
L0021  cbz      x0, L0045
L0022  adrp     x8, ext_0001
L0023  ldr      x8, [x8, #0x218]
L0024  add      x2, sp, #8
L0025  mov      w1, w19
L0026  ldr      x3, [x8]
L0027  bl       ext_0004
L0028  tbz      w0, #0, L0031
L0029  ldr      x19, [sp, #8]
L0030  b        L0040
L0031  adrp     x8, ext_0003
L0032  ldr      x8, [x8, #0x580]
L0033  adrp     x19, ext_0003
L0034  ldr      x0, [x8]
L0035  ldr      x19, [x19, #0x588]
L0036  bl       ext_0005
L0037  ldr      x1, [x19]
L0038  mov      x19, x0
L0039  bl       ext_0006
L0040  mov      x0, x19
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  add      sp, sp, #0x30
L0044  ret
L0045  bl       ext_0007

; 14042  C4Game.SevenDayHappyDataMgr::GetTaskDataEntry
L0000  sub      sp, sp, #0x50
L0001  str      x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x24, ext_0000
L0006  adrp     x23, ext_0001
L0007  adrp     x22, ext_0001
L0008  ldrb     w8, [x24, #0xa15]
L0009  ldr      x23, [x23, #0xb80]
L0010  ldr      x22, [x22, #0xb60]
L0011  mov      w19, w2
L0012  mov      w20, w1
L0013  mov      x21, x0
L0014  tbnz     w8, #0, L0029
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xc60]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0xc68]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0xb60]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0xb80]
L0026  bl       ext_0002
L0027  mov      w8, #1
L0028  strb     w8, [x24, #0xa15]
L0029  ldr      x0, [x23]
L0030  str      xzr, [sp, #8]
L0031  bl       ext_0003
L0032  ldr      x1, [x22]
L0033  mov      x22, x0
L0034  bl       ext_0004
L0035  str      x22, [sp, #0x18]
L0036  ldr      x0, [x21, #0x10]
L0037  cbz      x0, L0064
L0038  adrp     x8, ext_0001
L0039  ldr      x8, [x8, #0xc68]
L0040  add      x2, sp, #0x18
L0041  mov      w1, w20
L0042  ldr      x3, [x8]
L0043  bl       ext_0005
L0044  tbz      w0, #0, L0057
L0045  ldr      x0, [sp, #0x18]
L0046  cbz      x0, L0064
L0047  adrp     x8, ext_0001
L0048  ldr      x8, [x8, #0xc60]
L0049  add      x2, sp, #8
L0050  mov      w1, w19
L0051  ldr      x3, [x8]
L0052  bl       ext_0005
L0053  ldr      x8, [sp, #8]
L0054  tst      w0, #1
L0055  csel     x0, x8, xzr, ne
L0056  b        L0058
L0057  mov      x0, xzr
L0058  ldp      x19, x30, [sp, #0x40]
L0059  ldp      x21, x20, [sp, #0x30]
L0060  ldp      x23, x22, [sp, #0x20]
L0061  ldr      x24, [sp, #0x10]
L0062  add      sp, sp, #0x50
L0063  ret
L0064  bl       ext_0006

; 14043  C4Game.SevenDayHappyDataMgr::GetSubTaskCfgEntry
L0000  sub      sp, sp, #0x50
L0001  str      x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x24, ext_0000
L0006  adrp     x23, ext_0001
L0007  adrp     x22, ext_0001
L0008  ldrb     w8, [x24, #0xa16]
L0009  ldr      x23, [x23, #0xbb8]
L0010  ldr      x22, [x22, #0xbc0]
L0011  mov      w19, w2
L0012  mov      w20, w1
L0013  mov      x21, x0
L0014  tbnz     w8, #0, L0029
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xbc8]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0xc70]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0xbc0]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0xbb8]
L0026  bl       ext_0002
L0027  mov      w8, #1
L0028  strb     w8, [x24, #0xa16]
L0029  ldr      x0, [x23]
L0030  str      xzr, [sp, #8]
L0031  bl       ext_0003
L0032  ldr      x1, [x22]
L0033  mov      x22, x0
L0034  bl       ext_0004
L0035  str      x22, [sp, #0x18]
L0036  ldr      x0, [x21, #0x28]
L0037  cbz      x0, L0058
L0038  adrp     x8, ext_0001
L0039  ldr      x8, [x8, #0xbc8]
L0040  add      x2, sp, #0x18
L0041  mov      w1, w20
L0042  ldr      x3, [x8]
L0043  bl       ext_0005
L0044  tbz      w0, #0, L0057
L0045  ldr      x0, [sp, #0x18]
L0046  cbz      x0, L0064
L0047  adrp     x8, ext_0001
L0048  ldr      x8, [x8, #0xc70]
L0049  add      x2, sp, #8
L0050  mov      w1, w19
L0051  ldr      x3, [x8]
L0052  bl       ext_0005
L0053  ldr      x8, [sp, #8]
L0054  tst      w0, #1
L0055  csel     x0, x8, xzr, ne
L0056  b        L0058
L0057  mov      x0, xzr
L0058  ldp      x19, x30, [sp, #0x40]
L0059  ldp      x21, x20, [sp, #0x30]
L0060  ldp      x23, x22, [sp, #0x20]
L0061  ldr      x24, [sp, #0x10]
L0062  add      sp, sp, #0x50
L0063  ret
L0064  bl       ext_0006

; 14044  C4Game.SevenDayHappyDataMgr::GetGiftBuyNum
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xa17]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x3c8]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xa17]
L0013  str      wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0x18]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0x3c8]
L0018  add      x2, sp, #0xc
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_0003
L0022  ldr      w8, [sp, #0xc]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     w0, w8, wzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_0004

; 14047  C4Game.SevenDayHappyDataMgr::CheckSubTaskHasRed
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  mov      w21, w2
L0004  mov      w22, w1
L0005  mov      x19, x0
L0006  bl       SevenDayHappyDataMgr::GetTaskCfg@M14039
L0007  cbz      x0, L0045
L0008  mov      x20, x0
L0009  mov      x0, x19
L0010  mov      w1, w22
L0011  mov      w2, w21
L0012  bl       SevenDayHappyDataMgr::GetTaskDataEntry@M14042
L0013  cbz      x0, L0016
L0014  ldr      w8, [x0, #0x1c]
L0015  cbz      w8, L0043
L0016  mov      x0, x19
L0017  mov      w1, w22
L0018  mov      w2, w21
L0019  bl       SevenDayHappyDataMgr::GetSubTaskCfgEntry@M14043
L0020  cbz      x0, L0058
L0021  ldr      x8, [x0, #0x38]
L0022  mov      x21, x0
L0023  cbz      x8, L0058
L0024  ldr      w8, [x8, #0x10]
L0025  cmp      w8, #1
L0026  b.lt     L0045
L0027  ldr      w8, [x21, #0x48]
L0028  cbnz     w8, L0045
L0029  ldr      w1, [x21, #0x5c]
L0030  mov      x0, x19
L0031  bl       SevenDayHappyDataMgr::GetGiftBuyNum@M14044
L0032  ldrsw    x8, [x21, #0x4c]
L0033  mov      w9, w0
L0034  cmp      x9, x8
L0035  b.ge     L0045
L0036  ldrsw    x8, [x20, #0x20]
L0037  ldr      w9, [x19, #0xa4]
L0038  cmp      x8, x9
L0039  b.gt     L0045
L0040  ldr      w8, [x21, #0x50]
L0041  cbnz     w8, L0045
L0042  b        L0056
L0043  ldrb     w8, [x0, #0x2c]
L0044  cbz      w8, L0050
L0045  mov      w0, wzr
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  ldr      x22, [sp], #0x30
L0049  ret
L0050  ldr      w8, [x0, #0x28]
L0051  cbz      w8, L0016
L0052  ldrsw    x8, [x20, #0x20]
L0053  ldr      w9, [x19, #0xa4]
L0054  cmp      x8, x9
L0055  b.gt     L0016
L0056  mov      w0, #1
L0057  b        L0046
L0058  bl       ext_0000

; 14048  C4Game.SevenDayHappyDataMgr::TaskCntAwardIsTaked
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xa1a]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x8a0]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xa1a]
L0013  strb     wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0x20]
L0015  cbz      x0, L0030
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0x8a0]
L0018  add      x2, sp, #0xc
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_0003
L0022  ldrb     w8, [sp, #0xc]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  cmp      w8, #0
L0026  cset     w8, ne
L0027  and      w0, w0, w8
L0028  add      sp, sp, #0x30
L0029  ret
L0030  bl       ext_0004

; 14050  C4Game.SevenDayHappyDataMgr::GetLastTime
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0xa1c]
L0005  ldr      x21, [x21, #0xff0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xff0]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xa1c]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       ext_0003
L0017  mov      x0, xzr
L0018  bl       TimeUtil::GetServerSeconds@M2622
L0019  ldr      w8, [x19, #0xac]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  sxtw     x9, w0
L0022  sub      w10, w8, w0
L0023  cmp      x9, x8
L0024  csel     w0, wzr, w10, gt
L0025  ldp      x21, x20, [sp], #0x20
L0026  ret

; 14054  C4Game.SevenDayHappyDataMgr::UpdateTaskDataSec
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x24, ext_0000
L0008  adrp     x22, ext_0001
L0009  adrp     x23, ext_0002
L0010  ldrb     w8, [x24, #0xa1d]
L0011  ldr      x22, [x22, #0xb50]
L0012  ldr      x23, [x23, #0xe28]
L0013  mov      w20, w2
L0014  mov      x21, x1
L0015  mov      x19, x0
L0016  tbnz     w8, #0, L0070
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0xb50]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0xb48]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0004
L0024  ldr      x0, [x0, #0xbd8]
L0025  bl       ext_0003
L0026  adrp     x0, ext_0005
L0027  ldr      x0, [x0, #0x620]
L0028  bl       ext_0003
L0029  adrp     x0, ext_0001
L0030  ldr      x0, [x0, #0xb58]
L0031  bl       ext_0003
L0032  adrp     x0, ext_0001
L0033  ldr      x0, [x0, #0xb60]
L0034  bl       ext_0003
L0035  adrp     x0, ext_0001
L0036  ldr      x0, [x0, #0xb68]
L0037  bl       ext_0003
L0038  adrp     x0, ext_0001
L0039  ldr      x0, [x0, #0xb70]
L0040  bl       ext_0003
L0041  adrp     x0, ext_0001
L0042  ldr      x0, [x0, #0xb78]
L0043  bl       ext_0003
L0044  adrp     x0, ext_0004
L0045  ldr      x0, [x0, #0xab0]
L0046  bl       ext_0003
L0047  adrp     x0, ext_0006
L0048  ldr      x0, [x0, #0xc80]
L0049  bl       ext_0003
L0050  adrp     x0, ext_0001
L0051  ldr      x0, [x0, #0xb80]
L0052  bl       ext_0003
L0053  adrp     x0, ext_0007
L0054  ldr      x0, [x0, #0xbb0]
L0055  bl       ext_0003
L0056  adrp     x0, ext_0002
L0057  ldr      x0, [x0, #0x5e0]
L0058  bl       ext_0003
L0059  adrp     x0, ext_0007
L0060  ldr      x0, [x0, #0xbb8]
L0061  bl       ext_0003
L0062  adrp     x0, ext_0001
L0063  ldr      x0, [x0, #0xb88]
L0064  bl       ext_0003
L0065  adrp     x0, ext_0002
L0066  ldr      x0, [x0, #0xe28]
L0067  bl       ext_0003
L0068  mov      w8, #1
L0069  strb     w8, [x24, #0xa1d]
L0070  ldr      x0, [x22]
L0071  adrp     x24, ext_0001
L0072  ldr      x24, [x24, #0xb88]
L0073  bl       ext_0008
L0074  mov      x1, xzr
L0075  mov      x22, x0
L0076  bl       ext_0009
L0077  ldr      x0, [x23]
L0078  str      x22, [sp, #8]
L0079  ldr      w8, [x0, #0xe0]
L0080  cbnz     w8, L0082
L0081  bl       ext_0010
L0082  ldr      x2, [x24]
L0083  add      x1, sp, #8
L0084  mov      x0, x21
L0085  bl       ext_0011
L0086  ldr      x8, [sp, #8]
L0087  cbz      x8, L0271
L0088  ldur     q0, [x8, #0x14]
L0089  and      w9, w20, #0xff
L0090  cmp      w9, #1
L0091  str      q0, [x19, #0xb0]
L0092  b.ne     L0113
L0093  ldr      x0, [x19, #0x58]
L0094  cbz      x0, L0271
L0095  adrp     x8, ext_0001
L0096  ldr      x8, [x8, #0xb48]
L0097  ldr      x1, [x8]
L0098  bl       ext_0012
L0099  ldr      x0, [x19, #0x60]
L0100  cbz      x0, L0271
L0101  adrp     x8, ext_0005
L0102  ldr      x8, [x8, #0x620]
L0103  ldr      x1, [x8]
L0104  bl       ext_0013
L0105  ldr      x0, [x19, #0x68]
L0106  cbz      x0, L0271
L0107  adrp     x8, ext_0004
L0108  ldr      x8, [x8, #0xbd8]
L0109  ldr      x1, [x8]
L0110  bl       ext_0014
L0111  ldr      x8, [sp, #8]
L0112  cbz      x8, L0271
L0113  adrp     x28, ext_0001
L0114  adrp     x22, ext_0001
L0115  adrp     x23, ext_0001
L0116  adrp     x24, ext_0001
L0117  adrp     x29, ext_0001
L0118  adrp     x26, ext_0006
L0119  adrp     x25, ext_0004
L0120  ldr      x28, [x28, #0xb58]
L0121  ldr      x22, [x22, #0xb70]
L0122  ldr      x23, [x23, #0xb80]
L0123  ldr      x24, [x24, #0xb60]
L0124  ldr      x29, [x29, #0xb78]
L0125  ldr      x26, [x26, #0xc80]
L0126  ldr      x25, [x25, #0xab0]
L0127  mov      x27, xzr
L0128  ldr      w9, [x8, #0x24]
L0129  cmp      w27, w9
L0130  b.ge     L0178
L0131  ldr      x8, [x8, #0x28]
L0132  cbz      x8, L0271
L0133  ldr      w9, [x8, #0x18]
L0134  cmp      w27, w9
L0135  b.hs     L0272
L0136  add      x8, x8, x27, lsl #3
L0137  ldr      x20, [x8, #0x20]
L0138  cbz      x20, L0271
L0139  ldr      x0, [x19, #0x58]
L0140  cbz      x0, L0271
L0141  ldr      w1, [x20, #0x10]
L0142  ldr      x2, [x28]
L0143  bl       ext_0015
L0144  tbz      w0, #0, L0157
L0145  ldr      x0, [x19, #0x58]
L0146  cbz      x0, L0271
L0147  adrp     x8, ext_0001
L0148  ldr      w1, [x20, #0x10]
L0149  ldr      x8, [x8, #0xb68]
L0150  ldr      x2, [x8]
L0151  bl       ext_0016
L0152  cbz      x0, L0271
L0153  ldr      w1, [x20, #0x14]
L0154  ldr      x3, [x22]
L0155  mov      x2, x20
L0156  b        L0173
L0157  ldr      x0, [x23]
L0158  bl       ext_0008
L0159  ldr      x1, [x24]
L0160  mov      x21, x0
L0161  bl       ext_0017
L0162  cbz      x21, L0271
L0163  ldr      w1, [x20, #0x14]
L0164  ldr      x3, [x22]
L0165  mov      x0, x21
L0166  mov      x2, x20
L0167  bl       ext_0018
L0168  ldr      x0, [x19, #0x58]
L0169  cbz      x0, L0271
L0170  ldr      w1, [x20, #0x10]
L0171  ldr      x3, [x29]
L0172  mov      x2, x21
L0173  bl       ext_0018
L0174  ldr      x8, [sp, #8]
L0175  add      x27, x27, #1
L0176  cbnz     x8, L0128
L0177  b        L0271
L0178  mov      x20, xzr
L0179  ldr      w9, [x8, #0x30]
L0180  cmp      w20, w9
L0181  b.ge     L0199
L0182  ldr      x8, [x8, #0x38]
L0183  cbz      x8, L0271
L0184  ldr      w9, [x8, #0x18]
L0185  cmp      w20, w9
L0186  b.hs     L0272
L0187  add      x8, x8, x20, lsl #3
L0188  ldr      x8, [x8, #0x20]
L0189  cbz      x8, L0271
L0190  ldr      x0, [x19, #0x60]
L0191  cbz      x0, L0271
L0192  ldp      w1, w2, [x8, #0x10]
L0193  ldr      x3, [x26]
L0194  bl       ext_0019
L0195  ldr      x8, [sp, #8]
L0196  add      x20, x20, #1
L0197  cbnz     x8, L0179
L0198  b        L0271
L0199  mov      w20, wzr
L0200  ldr      w10, [x8, #0x40]
L0201  sxtw     x9, w20
L0202  cmp      x9, x10
L0203  b.ge     L0224
L0204  ldr      x8, [x8, #0x48]
L0205  cbz      x8, L0271
L0206  ldr      w10, [x8, #0x18]
L0207  cmp      w9, w10
L0208  b.hs     L0272
L0209  add      x8, x8, x9, lsl #3
L0210  ldr      x8, [x8, #0x20]
L0211  cbz      x8, L0271
L0212  ldr      x0, [x19, #0x68]
L0213  cbz      x0, L0271
L0214  ldrb     w10, [x8, #0x18]
L0215  ldr      w1, [x8, #0x10]
L0216  ldr      x3, [x25]
L0217  add      w20, w9, #1
L0218  cmp      w10, #0
L0219  cset     w2, ne
L0220  bl       ext_0020
L0221  ldr      x8, [sp, #8]
L0222  cbnz     x8, L0200
L0223  b        L0271
L0224  mov      x0, x19
L0225  bl       SevenDayHappyDataMgr::UpdateOtherInfoSec@M14055
L0226  adrp     x8, ext_0002
L0227  ldr      x8, [x8, #0x5e0]
L0228  ldr      x0, [x8]
L0229  ldr      w8, [x0, #0xe0]
L0230  cbnz     w8, L0232
L0231  bl       ext_0010
L0232  adrp     x8, ext_0007
L0233  ldr      x8, [x8, #0xbb0]
L0234  ldr      x0, [x8]
L0235  bl       ext_0021
L0236  cbz      x0, L0271
L0237  ldr      x8, [x0]
L0238  adrp     x10, ext_0007
L0239  mov      x19, x0
L0240  ldrh     w9, [x8, #0x12e]
L0241  ldr      x10, [x10, #0xbb8]
L0242  ldr      x1, [x10]
L0243  cbz      x9, L0252
L0244  ldr      x10, [x8, #0xb0]
L0245  add      x10, x10, #8
L0246  ldur     x11, [x10, #-8]
L0247  cmp      x11, x1
L0248  b.eq     L0256
L0249  subs     x9, x9, #1
L0250  add      x10, x10, #0x10
L0251  b.ne     L0246
L0252  mov      w2, #0x13
L0253  mov      x0, x19
L0254  bl       ext_0022
L0255  b        L0260
L0256  ldr      w9, [x10]
L0257  add      w9, w9, #0x13
L0258  add      x8, x8, w9, sxtw #4
L0259  add      x0, x8, #0x138
L0260  ldp      x8, x1, [x0]
L0261  mov      x0, x19
L0262  blr      x8
L0263  ldp      x29, x30, [sp, #0x60]
L0264  ldp      x20, x19, [sp, #0x50]
L0265  ldp      x22, x21, [sp, #0x40]
L0266  ldp      x24, x23, [sp, #0x30]
L0267  ldp      x26, x25, [sp, #0x20]
L0268  ldp      x28, x27, [sp, #0x10]
L0269  add      sp, sp, #0x70
L0270  ret
L0271  bl       ext_0023
L0272  bl       ext_0024

; 14056  C4Game.SevenDayHappyDataMgr::UpdateSubTaskCfgSec
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x23, ext_0000
L0007  adrp     x21, ext_0001
L0008  adrp     x22, ext_0002
L0009  ldrb     w8, [x23, #0xa1f]
L0010  ldr      x21, [x21, #0xbd8]
L0011  ldr      x22, [x22, #0xe28]
L0012  mov      x20, x1
L0013  mov      x19, x0
L0014  tbnz     w8, #0, L0047
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xbd8]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0xb38]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0xbe0]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0xbc0]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0001
L0028  ldr      x0, [x0, #0xbe8]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0001
L0031  ldr      x0, [x0, #0xbf0]
L0032  bl       ext_0003
L0033  adrp     x0, ext_0001
L0034  ldr      x0, [x0, #0xbf8]
L0035  bl       ext_0003
L0036  adrp     x0, ext_0001
L0037  ldr      x0, [x0, #0xbb8]
L0038  bl       ext_0003
L0039  adrp     x0, ext_0001
L0040  ldr      x0, [x0, #0xc00]
L0041  bl       ext_0003
L0042  adrp     x0, ext_0002
L0043  ldr      x0, [x0, #0xe28]
L0044  bl       ext_0003
L0045  mov      w8, #1
L0046  strb     w8, [x23, #0xa1f]
L0047  ldr      x0, [x21]
L0048  adrp     x23, ext_0001
L0049  ldr      x23, [x23, #0xc00]
L0050  bl       ext_0004
L0051  mov      x1, xzr
L0052  mov      x21, x0
L0053  bl       ext_0005
L0054  ldr      x0, [x22]
L0055  str      x21, [sp, #8]
L0056  ldr      w8, [x0, #0xe0]
L0057  cbnz     w8, L0059
L0058  bl       ext_0006
L0059  ldr      x2, [x23]
L0060  add      x1, sp, #8
L0061  mov      x0, x20
L0062  bl       ext_0007
L0063  ldr      x0, [x19, #0x70]
L0064  cbz      x0, L0131
L0065  adrp     x8, ext_0001
L0066  ldr      x8, [x8, #0xb38]
L0067  ldr      x1, [x8]
L0068  bl       ext_0008
L0069  ldr      x8, [sp, #8]
L0070  cbz      x8, L0131
L0071  adrp     x23, ext_0001
L0072  adrp     x24, ext_0001
L0073  adrp     x25, ext_0001
L0074  adrp     x26, ext_0001
L0075  adrp     x27, ext_0001
L0076  adrp     x28, ext_0001
L0077  ldr      x23, [x23, #0xbe0]
L0078  ldr      x24, [x24, #0xbe8]
L0079  ldr      x25, [x25, #0xbf8]
L0080  ldr      x26, [x26, #0xbb8]
L0081  ldr      x27, [x27, #0xbc0]
L0082  ldr      x28, [x28, #0xbf0]
L0083  mov      x22, xzr
L0084  ldr      w9, [x8, #0x14]
L0085  cmp      w22, w9
L0086  b.ge     L0132
L0087  ldr      x8, [x8, #0x18]
L0088  cbz      x8, L0131
L0089  ldr      w9, [x8, #0x18]
L0090  cmp      w22, w9
L0091  b.hs     L0139
L0092  add      x8, x8, x22, lsl #3
L0093  ldr      x20, [x8, #0x20]
L0094  cbz      x20, L0131
L0095  ldr      x0, [x19, #0x70]
L0096  cbz      x0, L0131
L0097  ldr      w1, [x20, #0x10]
L0098  ldr      x2, [x23]
L0099  bl       ext_0009
L0100  tbz      w0, #0, L0111
L0101  ldr      x0, [x19, #0x70]
L0102  cbz      x0, L0131
L0103  ldr      w1, [x20, #0x10]
L0104  ldr      x2, [x24]
L0105  bl       ext_0010
L0106  cbz      x0, L0131
L0107  ldr      w1, [x20, #0x14]
L0108  ldr      x3, [x25]
L0109  mov      x2, x20
L0110  b        L0127
L0111  ldr      x0, [x26]
L0112  bl       ext_0004
L0113  ldr      x1, [x27]
L0114  mov      x21, x0
L0115  bl       ext_0011
L0116  cbz      x21, L0131
L0117  ldr      w1, [x20, #0x14]
L0118  ldr      x3, [x25]
L0119  mov      x0, x21
L0120  mov      x2, x20
L0121  bl       ext_0012
L0122  ldr      x0, [x19, #0x70]
L0123  cbz      x0, L0131
L0124  ldr      w1, [x20, #0x10]
L0125  ldr      x3, [x28]
L0126  mov      x2, x21
L0127  bl       ext_0012
L0128  ldr      x8, [sp, #8]
L0129  add      x22, x22, #1
L0130  cbnz     x8, L0084
L0131  bl       ext_0013
L0132  ldp      x19, x30, [sp, #0x50]
L0133  ldp      x21, x20, [sp, #0x40]
L0134  ldp      x23, x22, [sp, #0x30]
L0135  ldp      x25, x24, [sp, #0x20]
L0136  ldp      x27, x26, [sp, #0x10]
L0137  ldr      x28, [sp], #0x60
L0138  ret
L0139  bl       ext_0014

; 14057  C4Game.SevenDayHappyDataMgr::UpdateTaskCfgSec
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x23, ext_0000
L0008  adrp     x21, ext_0001
L0009  adrp     x22, ext_0002
L0010  ldrb     w8, [x23, #0xa20]
L0011  ldr      x21, [x21, #0xc08]
L0012  ldr      x22, [x22, #0xe28]
L0013  mov      x20, x1
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0063
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xc08]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0x850]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0005
L0023  ldr      x0, [x0, #0x230]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0xb40]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0001
L0029  ldr      x0, [x0, #0xc10]
L0030  bl       ext_0003
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0xc18]
L0033  bl       ext_0003
L0034  adrp     x0, ext_0001
L0035  ldr      x0, [x0, #0xc20]
L0036  bl       ext_0003
L0037  adrp     x0, ext_0006
L0038  ldr      x0, [x0, #0x528]
L0039  bl       ext_0003
L0040  adrp     x0, ext_0007
L0041  ldr      x0, [x0, #0x558]
L0042  bl       ext_0003
L0043  adrp     x0, ext_0004
L0044  ldr      x0, [x0, #0x860]
L0045  bl       ext_0003
L0046  adrp     x0, ext_0007
L0047  ldr      x0, [x0, #0x588]
L0048  bl       ext_0003
L0049  adrp     x0, ext_0007
L0050  ldr      x0, [x0, #0x580]
L0051  bl       ext_0003
L0052  adrp     x0, ext_0001
L0053  ldr      x0, [x0, #0xc28]
L0054  bl       ext_0003
L0055  adrp     x0, ext_0002
L0056  ldr      x0, [x0, #0xe28]
L0057  bl       ext_0003
L0058  adrp     x0, ext_0001
L0059  ldr      x0, [x0, #0xc78]
L0060  bl       ext_0003
L0061  mov      w8, #1
L0062  strb     w8, [x23, #0xa20]
L0063  ldr      x0, [x21]
L0064  adrp     x23, ext_0001
L0065  ldr      x23, [x23, #0xc28]
L0066  bl       ext_0008
L0067  mov      x1, xzr
L0068  mov      x21, x0
L0069  bl       ext_0009
L0070  ldr      x0, [x22]
L0071  str      x21, [sp, #8]
L0072  ldr      w8, [x0, #0xe0]
L0073  cbnz     w8, L0075
L0074  bl       ext_0010
L0075  ldr      x2, [x23]
L0076  add      x1, sp, #8
L0077  mov      x0, x20
L0078  bl       ext_0011
L0079  ldr      x0, [x19, #0x78]
L0080  cbz      x0, L0219
L0081  adrp     x8, ext_0001
L0082  ldr      x8, [x8, #0xb40]
L0083  ldr      x1, [x8]
L0084  bl       ext_0012
L0085  ldr      x0, [x19, #0x80]
L0086  cbz      x0, L0219
L0087  adrp     x8, ext_0005
L0088  ldr      x8, [x8, #0x230]
L0089  ldr      x1, [x8]
L0090  bl       ext_0012
L0091  ldr      x8, [sp, #8]
L0092  cbz      x8, L0219
L0093  adrp     x23, ext_0001
L0094  adrp     x24, ext_0001
L0095  adrp     x25, ext_0001
L0096  adrp     x26, ext_0007
L0097  adrp     x27, ext_0004
L0098  adrp     x28, ext_0001
L0099  adrp     x29, ext_0004
L0100  ldr      x23, [x23, #0xc20]
L0101  ldr      x24, [x24, #0xc10]
L0102  ldr      x25, [x25, #0xc18]
L0103  ldr      x26, [x26, #0x558]
L0104  ldr      x27, [x27, #0x850]
L0105  ldr      x28, [x28, #0xc78]
L0106  ldr      x29, [x29, #0x860]
L0107  mov      x22, xzr
L0108  ldr      w9, [x8, #0x14]
L0109  cmp      w22, w9
L0110  b.ge     L0220
L0111  ldr      x8, [x8, #0x18]
L0112  cbz      x8, L0219
L0113  ldr      w9, [x8, #0x18]
L0114  cmp      w22, w9
L0115  b.hs     L0228
L0116  add      x8, x8, x22, lsl #3
L0117  ldr      x20, [x8, #0x20]
L0118  cbz      x20, L0219
L0119  ldr      x0, [x19, #0x78]
L0120  cbz      x0, L0219
L0121  ldr      w1, [x20, #0x10]
L0122  ldr      x3, [x23]
L0123  mov      x2, x20
L0124  bl       ext_0013
L0125  ldr      x0, [x19, #0x80]
L0126  cbz      x0, L0219
L0127  ldr      w1, [x20, #0x20]
L0128  ldr      x2, [x24]
L0129  bl       ext_0014
L0130  tbz      w0, #0, L0153
L0131  ldr      x0, [x19, #0x80]
L0132  cbz      x0, L0219
L0133  ldr      w1, [x20, #0x20]
L0134  ldr      x2, [x25]
L0135  bl       ext_0015
L0136  cbz      x0, L0219
L0137  ldr      w10, [x0, #0x1c]
L0138  ldr      w1, [x20, #0x10]
L0139  ldr      x8, [x0, #0x10]
L0140  ldr      x9, [x26]
L0141  add      w10, w10, #1
L0142  str      w10, [x0, #0x1c]
L0143  cbz      x8, L0219
L0144  ldrsw    x10, [x0, #0x18]
L0145  ldr      w11, [x8, #0x18]
L0146  cmp      w10, w11
L0147  b.hs     L0193
L0148  add      w9, w10, #1
L0149  add      x8, x8, x10, lsl #2
L0150  str      w9, [x0, #0x18]
L0151  str      w1, [x8, #0x20]
L0152  b        L0197
L0153  adrp     x8, ext_0007
L0154  ldr      x8, [x8, #0x580]
L0155  ldr      x0, [x8]
L0156  bl       ext_0008
L0157  adrp     x8, ext_0007
L0158  ldr      x8, [x8, #0x588]
L0159  mov      x21, x0
L0160  ldr      x1, [x8]
L0161  bl       ext_0016
L0162  cbz      x21, L0219
L0163  ldr      w10, [x21, #0x1c]
L0164  ldr      w1, [x20, #0x10]
L0165  ldr      x8, [x21, #0x10]
L0166  ldr      x9, [x26]
L0167  add      w10, w10, #1
L0168  str      w10, [x21, #0x1c]
L0169  cbz      x8, L0219
L0170  ldrsw    x10, [x21, #0x18]
L0171  ldr      w11, [x8, #0x18]
L0172  cmp      w10, w11
L0173  b.hs     L0179
L0174  add      w9, w10, #1
L0175  add      x8, x8, x10, lsl #2
L0176  str      w9, [x21, #0x18]
L0177  str      w1, [x8, #0x20]
L0178  b        L0184
L0179  ldr      x8, [x9, #0x20]
L0180  mov      x0, x21
L0181  ldr      x8, [x8, #0xc0]
L0182  ldr      x2, [x8, #0x70]
L0183  bl       ext_0017
L0184  ldr      x0, [x19, #0x80]
L0185  cbz      x0, L0219
L0186  adrp     x8, ext_0006
L0187  ldr      w1, [x20, #0x20]
L0188  ldr      x8, [x8, #0x528]
L0189  mov      x2, x21
L0190  ldr      x3, [x8]
L0191  bl       ext_0013
L0192  b        L0197
L0193  ldr      x8, [x9, #0x20]
L0194  ldr      x8, [x8, #0xc0]
L0195  ldr      x2, [x8, #0x70]
L0196  bl       ext_0017
L0197  ldr      x0, [x19, #0x80]
L0198  cbz      x0, L0219
L0199  ldr      w1, [x20, #0x20]
L0200  ldr      x2, [x25]
L0201  bl       ext_0015
L0202  ldr      x8, [x27]
L0203  mov      x20, x0
L0204  mov      x0, x8
L0205  bl       ext_0008
L0206  ldr      x2, [x28]
L0207  mov      x1, x19
L0208  mov      x3, xzr
L0209  mov      x21, x0
L0210  bl       ext_0018
L0211  cbz      x20, L0219
L0212  ldr      x2, [x29]
L0213  mov      x0, x20
L0214  mov      x1, x21
L0215  bl       ext_0019
L0216  ldr      x8, [sp, #8]
L0217  add      x22, x22, #1
L0218  cbnz     x8, L0108
L0219  bl       ext_0020
L0220  ldp      x29, x30, [sp, #0x60]
L0221  ldp      x20, x19, [sp, #0x50]
L0222  ldp      x22, x21, [sp, #0x40]
L0223  ldp      x24, x23, [sp, #0x30]
L0224  ldp      x26, x25, [sp, #0x20]
L0225  ldp      x28, x27, [sp, #0x10]
L0226  add      sp, sp, #0x70
L0227  ret
L0228  bl       ext_0021

; 14059  C4Game.SevenDayHappyDataMgr::UpdateTaskAwardCfgSec
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_0000
L0005  adrp     x21, ext_0001
L0006  adrp     x22, ext_0002
L0007  ldrb     w8, [x23, #0xa21]
L0008  ldr      x21, [x21, #0xc38]
L0009  ldr      x22, [x22, #0xe28]
L0010  mov      x20, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0030
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0xc38]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x268]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0005
L0020  ldr      x0, [x0, #0xbf0]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0001
L0023  ldr      x0, [x0, #0xc40]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0002
L0026  ldr      x0, [x0, #0xe28]
L0027  bl       ext_0003
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0xa21]
L0030  ldr      x0, [x21]
L0031  adrp     x23, ext_0001
L0032  ldr      x23, [x23, #0xc40]
L0033  bl       ext_0006
L0034  mov      x1, xzr
L0035  mov      x21, x0
L0036  bl       ext_0007
L0037  ldr      x0, [x22]
L0038  str      x21, [sp, #8]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_0008
L0042  ldr      x2, [x23]
L0043  add      x1, sp, #8
L0044  mov      x0, x20
L0045  bl       ext_0009
L0046  ldr      x0, [x19, #0x88]
L0047  cbz      x0, L0077
L0048  adrp     x8, ext_0004
L0049  ldr      x8, [x8, #0x268]
L0050  ldr      x1, [x8]
L0051  bl       ext_0010
L0052  ldr      x8, [sp, #8]
L0053  cbz      x8, L0077
L0054  adrp     x21, ext_0005
L0055  ldr      x21, [x21, #0xbf0]
L0056  mov      x20, xzr
L0057  ldr      w9, [x8, #0x14]
L0058  cmp      w20, w9
L0059  b.ge     L0078
L0060  ldr      x8, [x8, #0x18]
L0061  cbz      x8, L0077
L0062  ldr      w9, [x8, #0x18]
L0063  cmp      w20, w9
L0064  b.hs     L0083
L0065  add      x8, x8, x20, lsl #3
L0066  ldr      x8, [x8, #0x20]
L0067  cbz      x8, L0077
L0068  ldr      x0, [x19, #0x88]
L0069  cbz      x0, L0077
L0070  ldr      x2, [x8, #0x18]
L0071  ldr      w1, [x8, #0x10]
L0072  ldr      x3, [x21]
L0073  bl       ext_0011
L0074  ldr      x8, [sp, #8]
L0075  add      x20, x20, #1
L0076  cbnz     x8, L0057
L0077  bl       ext_0012
L0078  ldp      x19, x30, [sp, #0x30]
L0079  ldp      x21, x20, [sp, #0x20]
L0080  ldp      x23, x22, [sp, #0x10]
L0081  add      sp, sp, #0x40
L0082  ret
L0083  bl       ext_0013

; 14069  C4Game.SevenDayHappyDataMgr::CheckSubTaskHasRedSec
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  mov      w21, w2
L0004  mov      w22, w1
L0005  mov      x19, x0
L0006  bl       SevenDayHappyDataMgr::GetTaskCfgSec@M14061
L0007  cbz      x0, L0045
L0008  mov      x20, x0
L0009  mov      x0, x19
L0010  mov      w1, w22
L0011  mov      w2, w21
L0012  bl       SevenDayHappyDataMgr::GetTaskDataEntrySec@M14064
L0013  cbz      x0, L0016
L0014  ldr      w8, [x0, #0x1c]
L0015  cbz      w8, L0043
L0016  mov      x0, x19
L0017  mov      w1, w22
L0018  mov      w2, w21
L0019  bl       SevenDayHappyDataMgr::GetSubTaskCfgEntrySec@M14065
L0020  cbz      x0, L0058
L0021  ldr      x8, [x0, #0x38]
L0022  mov      x21, x0
L0023  cbz      x8, L0058
L0024  ldr      w8, [x8, #0x10]
L0025  cmp      w8, #1
L0026  b.lt     L0045
L0027  ldr      w8, [x21, #0x48]
L0028  cbnz     w8, L0045
L0029  ldr      w1, [x21, #0x5c]
L0030  mov      x0, x19
L0031  bl       SevenDayHappyDataMgr::GetGiftBuyNumSec@M14066
L0032  ldrsw    x8, [x21, #0x4c]
L0033  mov      w9, w0
L0034  cmp      x9, x8
L0035  b.ge     L0045
L0036  ldrsw    x8, [x20, #0x20]
L0037  ldr      w9, [x19, #0xa4]
L0038  cmp      x8, x9
L0039  b.gt     L0045
L0040  ldr      w8, [x21, #0x50]
L0041  cbnz     w8, L0045
L0042  b        L0056
L0043  ldrb     w8, [x0, #0x2c]
L0044  cbz      w8, L0050
L0045  mov      w0, wzr
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  ldr      x22, [sp], #0x30
L0049  ret
L0050  ldr      w8, [x0, #0x28]
L0051  cbz      w8, L0016
L0052  ldrsw    x8, [x20, #0x20]
L0053  ldr      w9, [x19, #0xb4]
L0054  cmp      x8, x9
L0055  b.gt     L0016
L0056  mov      w0, #1
L0057  b        L0046
L0058  bl       ext_0000

; 14070  C4Game.SevenDayHappyDataMgr::TaskCntAwardIsTakedSec
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xa2a]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x8a0]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xa2a]
L0013  strb     wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0x68]
L0015  cbz      x0, L0030
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0x8a0]
L0018  add      x2, sp, #0xc
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_0003
L0022  ldrb     w8, [sp, #0xc]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  cmp      w8, #0
L0026  cset     w8, ne
L0027  and      w0, w0, w8
L0028  add      sp, sp, #0x30
L0029  ret
L0030  bl       ext_0004

; 14072  C4Game.SevenDayHappyDataMgr::GetLastTimeSec
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0xa2c]
L0005  ldr      x21, [x21, #0xff0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xff0]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xa2c]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       ext_0003
L0017  mov      x0, xzr
L0018  bl       TimeUtil::GetServerSeconds@M2622
L0019  ldr      w8, [x19, #0xbc]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  sxtw     x9, w0
L0022  sub      w10, w8, w0
L0023  cmp      x9, x8
L0024  csel     w0, wzr, w10, gt
L0025  ldp      x21, x20, [sp], #0x20
L0026  ret
