; 102476  UdpSocket::SetHandleRead(handleRead)
L0000  str      x1, [x0, #0x20]
L0001  ret

; 102477  UdpSocket::Create(serverIp, localPort, remotePort, onConnected)
L0000  sub      sp, sp, #0x60
L0001  str      x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x24, ext_00000
L0007  ldrb     w8, [x24, #0xb94]
L0008  mov      x20, x4
L0009  mov      w22, w3
L0010  mov      w21, w2
L0011  mov      x23, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0040
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x498]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x658]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0x5a8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00018
L0024  ldr      x0, [x0, #0xbf0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00018
L0027  ldr      x0, [x0, #0xb58]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00184
L0030  ldr      x0, [x0, #0x5a0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00184
L0033  ldr      x0, [x0, #0x660]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00184
L0036  ldr      x0, [x0, #0x668]
L0037  bl       ext_00002
L0038  mov      w8, #1
L0039  strb     w8, [x24, #0xb94]
L0040  str      xzr, [sp, #0x18]
L0041  ldr      x0, [x19, #0x10]
L0042  cbz      x0, L0046
L0043  mov      x1, xzr
L0044  bl       ext_00546
L0045  str      xzr, [x19, #0x10]
L0046  adrp     x25, ext_00018
L0047  adrp     x24, ext_00023
L0048  ldr      x25, [x25, #0xb58]
L0049  ldr      x24, [x24, #0x498]
L0050  mov      x0, x23
L0051  mov      w1, w22
L0052  str      wzr, [x19, #0x3c]
L0053  bl       NetUtil::GetEndPoint
L0054  str      x0, [x19, #0x30]
L0055  cbz      x0, L0131
L0056  mov      x0, x23
L0057  mov      x1, xzr
L0058  bl       ext_00537
L0059  cbz      x0, L0208
L0060  ldr      x8, [x0, #0x18]
L0061  mov      x23, x0
L0062  cbz      x8, L0172
L0063  adrp     x25, ext_00184
L0064  ldr      x25, [x25, #0x5a0]
L0065  str      x23, [sp, #0x18]
L0066  ldr      x0, [x25]
L0067  ldr      w8, [x0, #0xe0]
L0068  cbnz     w8, L0070
L0069  bl       ext_00016
L0070  adrp     x24, ext_00184
L0071  ldr      x24, [x24, #0x658]
L0072  mov      x0, xzr
L0073  bl       ext_00538
L0074  mov      w22, #2
L0075  tbz      w0, #0, L0082
L0076  add      x1, sp, #0x18
L0077  mov      x0, x23
L0078  bl       NetUtil::IsHaveIpV6Address
L0079  tst      w0, #1
L0080  mov      w8, #0x17
L0081  csel     w22, w8, w22, ne
L0082  ldr      x0, [x24]
L0083  adrp     x26, ext_00184
L0084  ldr      w8, [x0, #0xe0]
L0085  ldr      x26, [x26, #0x5a8]
L0086  cbnz     w8, L0089
L0087  bl       ext_00016
L0088  ldr      x0, [x24]
L0089  ldr      x8, [x0, #0xb8]
L0090  cmp      w22, #0x17
L0091  ldr      x0, [x26]
L0092  add      x9, x8, #0x20
L0093  csel     x8, x9, x8, eq
L0094  ldr      x23, [x8]
L0095  bl       ext_00004
L0096  mov      x1, x23
L0097  mov      w2, w21
L0098  mov      x3, xzr
L0099  mov      x24, x0
L0100  bl       ext_00539
L0101  str      x24, [x19, #0x28]
L0102  ldr      x0, [x25]
L0103  bl       ext_00004
L0104  mov      x23, x0
L0105  mov      w2, #2
L0106  mov      w3, #0x11
L0107  mov      w1, w22
L0108  mov      x4, xzr
L0109  bl       ext_00547
L0110  str      x23, [x19, #0x10]
L0111  cbz      x23, L0213
L0112  ldr      x1, [x19, #0x28]
L0113  mov      x0, x23
L0114  mov      x2, xzr
L0115  bl       ext_00548
L0116  ldr      x0, [x19, #0x10]
L0117  cbz      x0, L0214
L0118  mov      w1, wzr
L0119  mov      x2, xzr
L0120  bl       ext_00549
L0121  mov      w0, wzr
L0122  str      w21, [x19, #0x38]
L0123  cbz      x20, L0200
L0124  ldr      x8, [x19, #0x10]
L0125  cbz      x8, L0200
L0126  ldr      x8, [x20, #0x18]
L0127  ldr      x0, [x20, #0x40]
L0128  ldr      x1, [x20, #0x28]
L0129  blr      x8
L0130  b        L0200
L0131  ldr      x0, [x25]
L0132  mov      w1, #2
L0133  bl       ext_00007
L0134  cbz      x0, L0208
L0135  ldr      x19, [x19, #0x30]
L0136  mov      x20, x0
L0137  cbz      x19, L0143
L0138  ldr      x8, [x20]
L0139  mov      x0, x19
L0140  ldr      x1, [x8, #0x40]
L0141  bl       ext_00019
L0142  cbz      x0, L0210
L0143  ldr      w8, [x20, #0x18]
L0144  cbz      w8, L0209
L0145  adrp     x8, ext_00018
L0146  ldr      x8, [x8, #0xbf0]
L0147  str      x19, [x20, #0x20]
L0148  add      x1, sp, #0xc
L0149  str      w22, [sp, #0xc]
L0150  ldr      x0, [x8]
L0151  bl       ext_00040
L0152  mov      x19, x0
L0153  cbz      x0, L0159
L0154  ldr      x8, [x20]
L0155  mov      x0, x19
L0156  ldr      x1, [x8, #0x40]
L0157  bl       ext_00019
L0158  cbz      x0, L0210
L0159  ldr      w8, [x20, #0x18]
L0160  cmp      w8, #1
L0161  b.ls     L0209
L0162  str      x19, [x20, #0x28]
L0163  ldr      x0, [x24]
L0164  adrp     x19, ext_00184
L0165  ldr      w8, [x0, #0xe0]
L0166  ldr      x19, [x19, #0x660]
L0167  cbnz     w8, L0169
L0168  bl       ext_00016
L0169  ldr      x0, [x19]
L0170  mov      x1, x20
L0171  b        L0197
L0172  ldr      x0, [x25]
L0173  mov      w1, #1
L0174  bl       ext_00007
L0175  mov      x19, x0
L0176  mov      x0, xzr
L0177  bl       ext_00550
L0178  cbz      x19, L0208
L0179  mov      x20, x0
L0180  cbz      x0, L0186
L0181  ldr      x8, [x19]
L0182  mov      x0, x20
L0183  ldr      x1, [x8, #0x40]
L0184  bl       ext_00019
L0185  cbz      x0, L0210
L0186  ldr      w8, [x19, #0x18]
L0187  cbz      w8, L0209
L0188  str      x20, [x19, #0x20]
L0189  ldr      x0, [x24]
L0190  adrp     x20, ext_00184
L0191  ldr      w8, [x0, #0xe0]
L0192  ldr      x20, [x20, #0x668]
L0193  cbnz     w8, L0195
L0194  bl       ext_00016
L0195  ldr      x0, [x20]
L0196  mov      x1, x19
L0197  mov      x2, xzr
L0198  bl       ext_00262
L0199  mov      w0, wzr
L0200  ldp      x19, x30, [sp, #0x50]
L0201  ldp      x21, x20, [sp, #0x40]
L0202  ldp      x23, x22, [sp, #0x30]
L0203  ldp      x25, x24, [sp, #0x20]
L0204  ldr      x26, [sp, #0x10]
L0205  and      w0, w0, #1
L0206  add      sp, sp, #0x60
L0207  ret
L0208  bl       ext_00011
L0209  bl       ext_00012
L0210  bl       ext_00020
L0211  mov      x1, xzr
L0212  bl       ext_00021
L0213  bl       ext_00011
L0214  bl       ext_00011
L0215  b        L0217
L0216  b        L0217
L0217  mov      x20, x0
L0218  cmp      w1, #1
L0219  b.ne     L0255
L0220  mov      x0, x20
L0221  bl       ext_00129
L0222  mov      x20, x0
L0223  adrp     x0, ext_00184
L0224  ldr      x0, [x0, #0x670]
L0225  bl       ext_00025
L0226  ldr      x8, [x20]
L0227  ldr      x1, [x8]
L0228  bl       ext_00261
L0229  tbnz     w0, #0, L0237
L0230  adrp     x0, ext_00018
L0231  ldr      x0, [x0, #0xe00]
L0232  bl       ext_00025
L0233  ldr      x8, [x20]
L0234  ldr      x1, [x8]
L0235  bl       ext_00261
L0236  tbz      w0, #0, L0245
L0237  bl       ext_00130
L0238  ldr      x0, [x19, #0x10]
L0239  cbz      x0, L0200
L0240  mov      x1, xzr
L0241  bl       ext_00546
L0242  mov      w0, wzr
L0243  str      xzr, [x19, #0x10]
L0244  b        L0200
L0245  mov      w0, #8
L0246  bl       ext_00263
L0247  ldr      x8, [x20]
L0248  str      x8, [x0]
L0249  adrp     x1, ext_00174
L0250  add      x1, x1, #8
L0251  mov      x2, xzr
L0252  bl       ext_00264
L0253  mov      x20, x0
L0254  bl       ext_00130
L0255  mov      x0, x20
L0256  bl       ext_00132
L0257  bl       ext_00133

; 102478  UdpSocket::Close()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x10]
L0003  cbz      x0, L0007
L0004  mov      x1, xzr
L0005  bl       ext_00546
L0006  str      xzr, [x19, #0x10]
L0007  str      wzr, [x19, #0x3c]
L0008  ldp      x19, x30, [sp], #0x10
L0009  ret

; 102479  UdpSocket::SendTo(data, offset, len)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xb95]
L0006  mov      w20, w3
L0007  mov      w19, w2
L0008  mov      x21, x1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_00018
L0012  ldr      x0, [x0, #0xb50]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x498]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00018
L0018  ldr      x0, [x0, #0xbf0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00018
L0021  ldr      x0, [x0, #0xb58]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00184
L0024  ldr      x0, [x0, #0x678]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00184
L0027  ldr      x0, [x0, #0x680]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x23, #0xb95]
L0031  adrp     x23, ext_00023
L0032  ldr      x0, [x22, #0x10]
L0033  ldr      x23, [x23, #0x498]
L0034  cbz      x0, L0047
L0035  ldr      x5, [x22, #0x30]
L0036  mov      x1, x21
L0037  mov      w2, w19
L0038  mov      w3, w20
L0039  mov      w4, wzr
L0040  mov      x6, xzr
L0041  bl       ext_00551
L0042  mov      w21, w0
L0043  cmp      w0, w20
L0044  b.ne     L0081
L0045  mov      w0, #1
L0046  b        L0130
L0047  adrp     x8, ext_00018
L0048  ldr      x8, [x8, #0xb50]
L0049  ldr      x19, [x8]
L0050  ldr      x8, [x19, #0x38]
L0051  cbnz     x8, L0055
L0052  mov      x0, x19
L0053  bl       ext_00068
L0054  ldr      x8, [x19, #0x38]
L0055  ldr      x0, [x8, #0x10]
L0056  ldrb     w8, [x0, #0x135]
L0057  tbnz     w8, #0, L0059
L0058  bl       ext_00069
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0062
L0061  bl       ext_00016
L0062  ldr      x8, [x19, #0x38]
L0063  ldr      x0, [x8, #0x10]
L0064  ldrb     w8, [x0, #0x135]
L0065  tbnz     w8, #0, L0067
L0066  bl       ext_00069
L0067  ldr      x8, [x23]
L0068  ldr      x9, [x0, #0xb8]
L0069  adrp     x20, ext_00184
L0070  ldr      w10, [x8, #0xe0]
L0071  ldr      x19, [x9]
L0072  ldr      x20, [x20, #0x680]
L0073  cbnz     w10, L0076
L0074  mov      x0, x8
L0075  bl       ext_00016
L0076  ldr      x0, [x20]
L0077  mov      x1, x19
L0078  mov      x2, xzr
L0079  bl       ext_00262
L0080  b        L0129
L0081  adrp     x8, ext_00018
L0082  ldr      x8, [x8, #0xb58]
L0083  ldr      x0, [x8]
L0084  mov      w1, #2
L0085  bl       ext_00007
L0086  adrp     x22, ext_00018
L0087  ldr      x22, [x22, #0xbf0]
L0088  mov      x19, x0
L0089  str      w20, [sp, #0xc]
L0090  ldr      x0, [x22]
L0091  add      x1, sp, #0xc
L0092  bl       ext_00040
L0093  cbz      x19, L0135
L0094  mov      x20, x0
L0095  cbz      x0, L0101
L0096  ldr      x8, [x19]
L0097  ldr      x1, [x8, #0x40]
L0098  mov      x0, x20
L0099  bl       ext_00019
L0100  cbz      x0, L0138
L0101  ldr      w8, [x19, #0x18]
L0102  cbz      w8, L0136
L0103  str      x20, [x19, #0x20]
L0104  ldr      x0, [x22]
L0105  str      w21, [sp, #8]
L0106  add      x1, sp, #8
L0107  bl       ext_00040
L0108  mov      x20, x0
L0109  cbz      x0, L0115
L0110  ldr      x8, [x19]
L0111  ldr      x1, [x8, #0x40]
L0112  mov      x0, x20
L0113  bl       ext_00019
L0114  cbz      x0, L0141
L0115  ldr      w8, [x19, #0x18]
L0116  cmp      w8, #1
L0117  b.ls     L0137
L0118  str      x20, [x19, #0x28]
L0119  ldr      x0, [x23]
L0120  ldr      w8, [x0, #0xe0]
L0121  cbnz     w8, L0123
L0122  bl       ext_00016
L0123  adrp     x8, ext_00184
L0124  ldr      x8, [x8, #0x678]
L0125  ldr      x0, [x8]
L0126  mov      x1, x19
L0127  mov      x2, xzr
L0128  bl       ext_00262
L0129  mov      w0, wzr
L0130  ldp      x19, x30, [sp, #0x30]
L0131  ldp      x21, x20, [sp, #0x20]
L0132  ldp      x23, x22, [sp, #0x10]
L0133  add      sp, sp, #0x40
L0134  ret
L0135  bl       ext_00011
L0136  bl       ext_00012
L0137  bl       ext_00012
L0138  bl       ext_00020
L0139  mov      x1, xzr
L0140  bl       ext_00021
L0141  bl       ext_00020
L0142  mov      x1, xzr
L0143  bl       ext_00021
L0144  b        L0147
L0145  b        L0147
L0146  b        L0147
L0147  mov      x19, x0
L0148  cmp      w1, #1
L0149  b.ne     L0269
L0150  mov      x0, x19
L0151  bl       ext_00129
L0152  mov      x19, x0
L0153  adrp     x0, ext_00184
L0154  ldr      x0, [x0, #0x670]
L0155  bl       ext_00025
L0156  ldr      x8, [x19]
L0157  ldr      x1, [x8]
L0158  bl       ext_00261
L0159  tbz      w0, #0, L0213
L0160  ldr      x20, [x19]
L0161  bl       ext_00130
L0162  adrp     x0, ext_00018
L0163  ldr      x0, [x0, #0xb58]
L0164  bl       ext_00025
L0165  mov      w1, #2
L0166  bl       ext_00007
L0167  cbz      x20, L0254
L0168  mov      x19, x0
L0169  mov      x0, x20
L0170  mov      x1, xzr
L0171  bl       ext_00552
L0172  str      w0, [sp, #4]
L0173  adrp     x0, ext_00359
L0174  ldr      x0, [x0, #0xb0]
L0175  bl       ext_00025
L0176  add      x1, sp, #4
L0177  bl       ext_00040
L0178  cbz      x19, L0254
L0179  mov      x21, x0
L0180  cbz      x0, L0186
L0181  ldr      x8, [x19]
L0182  mov      x0, x21
L0183  ldr      x1, [x8, #0x40]
L0184  bl       ext_00019
L0185  cbz      x0, L0256
L0186  ldr      w8, [x19, #0x18]
L0187  cbz      w8, L0255
L0188  str      x21, [x19, #0x20]
L0189  ldr      x8, [x20]
L0190  mov      x0, x20
L0191  ldp      x9, x1, [x8, #0x168]
L0192  blr      x9
L0193  mov      x20, x0
L0194  cbz      x0, L0200
L0195  ldr      x8, [x19]
L0196  mov      x0, x20
L0197  ldr      x1, [x8, #0x40]
L0198  bl       ext_00019
L0199  cbz      x0, L0256
L0200  ldr      w8, [x19, #0x18]
L0201  cmp      w8, #1
L0202  b.ls     L0255
L0203  str      x20, [x19, #0x28]
L0204  adrp     x0, ext_00023
L0205  ldr      x0, [x0, #0x498]
L0206  bl       ext_00025
L0207  ldr      w8, [x0, #0xe0]
L0208  cbnz     w8, L0210
L0209  bl       ext_00016
L0210  adrp     x0, ext_00184
L0211  ldr      x0, [x0, #0x688]
L0212  b        L0252
L0213  adrp     x0, ext_00018
L0214  ldr      x0, [x0, #0xe00]
L0215  bl       ext_00025
L0216  ldr      x8, [x19]
L0217  ldr      x1, [x8]
L0218  bl       ext_00261
L0219  tbz      w0, #0, L0259
L0220  ldr      x20, [x19]
L0221  bl       ext_00130
L0222  adrp     x0, ext_00018
L0223  ldr      x0, [x0, #0xb58]
L0224  bl       ext_00025
L0225  mov      w1, #1
L0226  bl       ext_00007
L0227  cbz      x20, L0254
L0228  ldr      x8, [x20]
L0229  mov      x19, x0
L0230  mov      x0, x20
L0231  ldp      x9, x1, [x8, #0x168]
L0232  blr      x9
L0233  cbz      x19, L0254
L0234  mov      x20, x0
L0235  cbz      x0, L0241
L0236  ldr      x8, [x19]
L0237  mov      x0, x20
L0238  ldr      x1, [x8, #0x40]
L0239  bl       ext_00019
L0240  cbz      x0, L0256
L0241  ldr      w8, [x19, #0x18]
L0242  cbz      w8, L0255
L0243  str      x20, [x19, #0x20]
L0244  adrp     x0, ext_00023
L0245  ldr      x0, [x0, #0x498]
L0246  bl       ext_00025
L0247  ldr      w8, [x0, #0xe0]
L0248  cbnz     w8, L0250
L0249  bl       ext_00016
L0250  adrp     x0, ext_00184
L0251  ldr      x0, [x0, #0x690]
L0252  bl       ext_00025
L0253  b        L0077
L0254  bl       ext_00011
L0255  bl       ext_00012
L0256  bl       ext_00020
L0257  mov      x1, xzr
L0258  bl       ext_00021
L0259  mov      w0, #8
L0260  bl       ext_00263
L0261  ldr      x8, [x19]
L0262  str      x8, [x0]
L0263  adrp     x1, ext_00174
L0264  add      x1, x1, #8
L0265  mov      x2, xzr
L0266  bl       ext_00264
L0267  mov      x19, x0
L0268  bl       ext_00130
L0269  mov      x0, x19
L0270  bl       ext_00132
L0271  bl       ext_00133

; 102480  UdpSocket::Update()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xb96]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x5a8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xb96]
L0012  str      xzr, [sp, #8]
L0013  ldr      x0, [x19, #0x10]
L0014  cbz      x0, L0059
L0015  adrp     x20, ext_00184
L0016  ldr      x20, [x20, #0x5a8]
L0017  mov      x1, xzr
L0018  bl       ext_00553
L0019  cmp      w0, #0
L0020  b.le     L0059
L0021  ldr      x8, [x19, #0x28]
L0022  str      x8, [sp, #8]
L0023  ldr      x1, [x19, #0x18]
L0024  cbz      x1, L0064
L0025  ldr      x0, [x19, #0x10]
L0026  cbz      x0, L0063
L0027  ldr      w2, [x1, #0x18]
L0028  add      x4, sp, #8
L0029  mov      w3, wzr
L0030  mov      x5, xzr
L0031  bl       ext_00554
L0032  mov      w2, w0
L0033  cmp      w0, #0
L0034  b.le     L0059
L0035  ldr      x8, [x19, #0x20]
L0036  cbz      x8, L0057
L0037  ldr      x9, [sp, #8]
L0038  ldr      x1, [x19, #0x18]
L0039  cbz      x9, L0046
L0040  ldr      x11, [x9]
L0041  ldr      x10, [x20]
L0042  ldrb     w13, [x11, #0x130]
L0043  ldrb     w12, [x10, #0x130]
L0044  cmp      w13, w12
L0045  b.hs     L0048
L0046  mov      x3, xzr
L0047  b        L0053
L0048  ldr      x11, [x11, #0xc8]
L0049  add      x11, x11, x12, lsl #3
L0050  ldur     x11, [x11, #-8]
L0051  cmp      x11, x10
L0052  csel     x3, x9, xzr, eq
L0053  ldr      x0, [x8, #0x40]
L0054  ldr      x9, [x8, #0x18]
L0055  ldr      x4, [x8, #0x28]
L0056  blr      x9
L0057  ldr      x0, [x19, #0x10]
L0058  cbnz     x0, L0017
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  add      sp, sp, #0x30
L0062  ret
L0063  bl       ext_00011
L0064  bl       ext_00011
L0065  b        L0067
L0066  b        L0067
L0067  mov      x19, x0
L0068  cmp      w1, #1
L0069  b.ne     L0207
L0070  mov      x0, x19
L0071  bl       ext_00129
L0072  mov      x19, x0
L0073  adrp     x0, ext_00184
L0074  ldr      x0, [x0, #0x670]
L0075  bl       ext_00025
L0076  ldr      x8, [x19]
L0077  ldr      x1, [x8]
L0078  bl       ext_00261
L0079  tbz      w0, #0, L0133
L0080  ldr      x20, [x19]
L0081  bl       ext_00130
L0082  adrp     x0, ext_00018
L0083  ldr      x0, [x0, #0xb58]
L0084  bl       ext_00025
L0085  mov      w1, #2
L0086  bl       ext_00007
L0087  cbz      x20, L0192
L0088  mov      x19, x0
L0089  mov      x0, x20
L0090  mov      x1, xzr
L0091  bl       ext_00552
L0092  str      w0, [sp, #4]
L0093  adrp     x0, ext_00359
L0094  ldr      x0, [x0, #0xb0]
L0095  bl       ext_00025
L0096  add      x1, sp, #4
L0097  bl       ext_00040
L0098  cbz      x19, L0192
L0099  mov      x21, x0
L0100  cbz      x0, L0106
L0101  ldr      x8, [x19]
L0102  mov      x0, x21
L0103  ldr      x1, [x8, #0x40]
L0104  bl       ext_00019
L0105  cbz      x0, L0194
L0106  ldr      w8, [x19, #0x18]
L0107  cbz      w8, L0193
L0108  str      x21, [x19, #0x20]
L0109  ldr      x8, [x20]
L0110  mov      x0, x20
L0111  ldp      x9, x1, [x8, #0x168]
L0112  blr      x9
L0113  mov      x20, x0
L0114  cbz      x0, L0120
L0115  ldr      x8, [x19]
L0116  mov      x0, x20
L0117  ldr      x1, [x8, #0x40]
L0118  bl       ext_00019
L0119  cbz      x0, L0194
L0120  ldr      w8, [x19, #0x18]
L0121  cmp      w8, #1
L0122  b.ls     L0193
L0123  str      x20, [x19, #0x28]
L0124  adrp     x0, ext_00023
L0125  ldr      x0, [x0, #0x498]
L0126  bl       ext_00025
L0127  ldr      w8, [x0, #0xe0]
L0128  cbnz     w8, L0130
L0129  bl       ext_00016
L0130  adrp     x0, ext_00184
L0131  ldr      x0, [x0, #0x698]
L0132  b        L0187
L0133  adrp     x0, ext_00018
L0134  ldr      x0, [x0, #0xe00]
L0135  bl       ext_00025
L0136  ldr      x8, [x19]
L0137  ldr      x1, [x8]
L0138  bl       ext_00261
L0139  tbz      w0, #0, L0197
L0140  ldr      x20, [x19]
L0141  bl       ext_00130
L0142  adrp     x0, ext_00018
L0143  ldr      x0, [x0, #0xb58]
L0144  bl       ext_00025
L0145  mov      w1, #2
L0146  bl       ext_00007
L0147  cbz      x20, L0192
L0148  ldr      x8, [x20]
L0149  mov      x19, x0
L0150  mov      x0, x20
L0151  ldp      x9, x1, [x8, #0x168]
L0152  blr      x9
L0153  cbz      x19, L0192
L0154  mov      x21, x0
L0155  cbz      x0, L0161
L0156  ldr      x8, [x19]
L0157  mov      x0, x21
L0158  ldr      x1, [x8, #0x40]
L0159  bl       ext_00019
L0160  cbz      x0, L0194
L0161  ldr      w8, [x19, #0x18]
L0162  cbz      w8, L0193
L0163  str      x21, [x19, #0x20]
L0164  ldr      x8, [x20]
L0165  mov      x0, x20
L0166  ldp      x9, x1, [x8, #0x1b8]
L0167  blr      x9
L0168  mov      x20, x0
L0169  cbz      x0, L0175
L0170  ldr      x8, [x19]
L0171  mov      x0, x20
L0172  ldr      x1, [x8, #0x40]
L0173  bl       ext_00019
L0174  cbz      x0, L0194
L0175  ldr      w8, [x19, #0x18]
L0176  cmp      w8, #1
L0177  b.ls     L0193
L0178  str      x20, [x19, #0x28]
L0179  adrp     x0, ext_00023
L0180  ldr      x0, [x0, #0x498]
L0181  bl       ext_00025
L0182  ldr      w8, [x0, #0xe0]
L0183  cbnz     w8, L0185
L0184  bl       ext_00016
L0185  adrp     x0, ext_00184
L0186  ldr      x0, [x0, #0x6a0]
L0187  bl       ext_00025
L0188  mov      x1, x19
L0189  mov      x2, xzr
L0190  bl       ext_00262
L0191  b        L0059
L0192  bl       ext_00011
L0193  bl       ext_00012
L0194  bl       ext_00020
L0195  mov      x1, xzr
L0196  bl       ext_00021
L0197  mov      w0, #8
L0198  bl       ext_00263
L0199  ldr      x8, [x19]
L0200  str      x8, [x0]
L0201  adrp     x1, ext_00174
L0202  add      x1, x1, #8
L0203  mov      x2, xzr
L0204  bl       ext_00264
L0205  mov      x19, x0
L0206  bl       ext_00130
L0207  mov      x0, x19
L0208  bl       ext_00132
L0209  bl       ext_00133

; 102481  UdpSocket::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00018
L0004  ldrb     w8, [x20, #0xb97]
L0005  ldr      x21, [x21, #0xf00]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00018
L0009  ldr      x0, [x0, #0xf00]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb97]
L0013  ldr      x0, [x21]
L0014  mov      w1, #0x800
L0015  bl       ext_00007
L0016  str      x0, [x19, #0x18]
L0017  mov      x0, x19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      x1, xzr
L0020  ldp      x21, x20, [sp], #0x20
L0021  b        ext_00015
