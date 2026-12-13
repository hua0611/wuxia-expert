; 102812  LevelWaveConfig::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00018
L0004  ldrb     w8, [x21, #0xbed]
L0005  ldr      x20, [x20, #0xea8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00018
L0009  ldr      x0, [x0, #0xea8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbed]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ext_00015
L0016  ldr      x0, [x20]
L0017  mov      w1, #2
L0018  bl       ext_00007
L0019  str      x0, [x19, #0x48]
L0020  ldr      x0, [x20]
L0021  mov      w1, #2
L0022  bl       ext_00007
L0023  str      x0, [x19, #0x58]
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldp      x21, x20, [sp], #0x20
L0026  ret

; 102813  LevelWaveConfig::pack(destBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xbee]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xbee]
L0013  cbz      x19, L0199
L0014  ldr      w1, [x20, #0x10]
L0015  mov      x0, x19
L0016  mov      x2, xzr
L0017  bl       ext_00558
L0018  cbnz     w0, L0195
L0019  ldr      w1, [x20, #0x14]
L0020  mov      x0, x19
L0021  mov      x2, xzr
L0022  bl       ext_00558
L0023  cbnz     w0, L0195
L0024  ldr      w1, [x20, #0x18]
L0025  mov      x0, x19
L0026  mov      x2, xzr
L0027  bl       ext_00558
L0028  cbnz     w0, L0195
L0029  ldrb     w1, [x20, #0x1c]
L0030  mov      x0, x19
L0031  mov      x2, xzr
L0032  bl       ext_00557
L0033  cbnz     w0, L0195
L0034  adrp     x21, ext_00001
L0035  ldr      x21, [x21, #0x698]
L0036  ldr      x0, [x21]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  ldr      x1, [x20, #0x20]
L0041  mov      x0, x19
L0042  mov      x2, xzr
L0043  bl       ext_00563
L0044  cbnz     w0, L0195
L0045  ldr      x0, [x21]
L0046  ldr      w8, [x0, #0xe0]
L0047  cbnz     w8, L0049
L0048  bl       ext_00016
L0049  ldr      x1, [x20, #0x28]
L0050  mov      x0, x19
L0051  mov      x2, xzr
L0052  bl       ext_00563
L0053  cbnz     w0, L0195
L0054  ldr      w1, [x20, #0x30]
L0055  mov      x0, x19
L0056  mov      x2, xzr
L0057  bl       ext_00560
L0058  cbnz     w0, L0195
L0059  ldr      w1, [x20, #0x34]
L0060  mov      x0, x19
L0061  mov      x2, xzr
L0062  bl       ext_00560
L0063  cbnz     w0, L0195
L0064  ldr      w1, [x20, #0x38]
L0065  mov      x0, x19
L0066  mov      x2, xzr
L0067  bl       ext_00560
L0068  cbnz     w0, L0195
L0069  ldr      w1, [x20, #0x3c]
L0070  mov      x0, x19
L0071  mov      x2, xzr
L0072  bl       ext_00558
L0073  cbnz     w0, L0195
L0074  ldr      w1, [x20, #0x40]
L0075  mov      x0, x19
L0076  mov      x2, xzr
L0077  bl       ext_00558
L0078  cbnz     w0, L0195
L0079  ldrb     w1, [x20, #0x44]
L0080  mov      x0, x19
L0081  mov      x2, xzr
L0082  bl       ext_00557
L0083  cbnz     w0, L0195
L0084  ldrb     w1, [x20, #0x45]
L0085  mov      x0, x19
L0086  mov      x2, xzr
L0087  bl       ext_00557
L0088  cbnz     w0, L0195
L0089  mov      x22, xzr
L0090  ldr      x8, [x20, #0x48]
L0091  cbz      x8, L0199
L0092  ldr      w9, [x8, #0x18]
L0093  cmp      x22, x9
L0094  b.hs     L0211
L0095  add      x8, x8, x22, lsl #2
L0096  ldr      w1, [x8, #0x20]
L0097  mov      x0, x19
L0098  mov      x2, xzr
L0099  bl       ext_00560
L0100  cbnz     w0, L0195
L0101  add      x22, x22, #1
L0102  cmp      x22, #2
L0103  b.ne     L0090
L0104  ldrb     w1, [x20, #0x50]
L0105  mov      x0, x19
L0106  mov      x2, xzr
L0107  bl       ext_00557
L0108  cbnz     w0, L0195
L0109  mov      x22, xzr
L0110  ldr      x8, [x20, #0x58]
L0111  cbz      x8, L0199
L0112  ldr      w9, [x8, #0x18]
L0113  cmp      x22, x9
L0114  b.hs     L0211
L0115  add      x8, x8, x22, lsl #2
L0116  ldr      w1, [x8, #0x20]
L0117  mov      x0, x19
L0118  mov      x2, xzr
L0119  bl       ext_00560
L0120  cbnz     w0, L0195
L0121  add      x22, x22, #1
L0122  cmp      x22, #2
L0123  b.ne     L0110
L0124  ldrb     w1, [x20, #0x60]
L0125  mov      x0, x19
L0126  mov      x2, xzr
L0127  bl       ext_00557
L0128  cbnz     w0, L0195
L0129  ldr      w1, [x20, #0x64]
L0130  mov      x0, x19
L0131  mov      x2, xzr
L0132  bl       ext_00558
L0133  cbnz     w0, L0195
L0134  ldr      w1, [x20, #0x68]
L0135  mov      x0, x19
L0136  mov      x2, xzr
L0137  bl       ext_00558
L0138  cbnz     w0, L0195
L0139  ldrb     w1, [x20, #0x6c]
L0140  mov      x0, x19
L0141  mov      x2, xzr
L0142  bl       ext_00557
L0143  cbnz     w0, L0195
L0144  ldr      x0, [x21]
L0145  ldr      w8, [x0, #0xe0]
L0146  cbnz     w8, L0148
L0147  bl       ext_00016
L0148  ldr      x1, [x20, #0x70]
L0149  mov      x0, x19
L0150  mov      x2, xzr
L0151  bl       ext_00563
L0152  cbnz     w0, L0195
L0153  ldr      w1, [x20, #0x78]
L0154  mov      x0, x19
L0155  mov      x2, xzr
L0156  bl       ext_00560
L0157  cbnz     w0, L0195
L0158  ldr      w1, [x20, #0x7c]
L0159  mov      x0, x19
L0160  mov      x2, xzr
L0161  bl       ext_00558
L0162  cbnz     w0, L0195
L0163  ldr      w1, [x20, #0x80]
L0164  mov      x0, x19
L0165  mov      x2, xzr
L0166  bl       ext_00560
L0167  cbnz     w0, L0195
L0168  ldr      x0, [x21]
L0169  ldr      w8, [x0, #0xe0]
L0170  cbnz     w8, L0172
L0171  bl       ext_00016
L0172  ldr      x1, [x20, #0x88]
L0173  mov      x0, x19
L0174  mov      x2, xzr
L0175  bl       ext_00563
L0176  cbnz     w0, L0195
L0177  ldr      x0, [x21]
L0178  ldr      w8, [x0, #0xe0]
L0179  cbnz     w8, L0181
L0180  bl       ext_00016
L0181  ldr      x1, [x20, #0x90]
L0182  mov      x0, x19
L0183  mov      x2, xzr
L0184  bl       ext_00563
L0185  cbnz     w0, L0195
L0186  ldr      x0, [x21]
L0187  ldr      w8, [x0, #0xe0]
L0188  cbnz     w8, L0190
L0189  bl       ext_00016
L0190  ldr      x1, [x20, #0x98]
L0191  mov      x0, x19
L0192  mov      x2, xzr
L0193  bl       ext_00563
L0194  cbz      w0, L0200
L0195  ldp      x19, x30, [sp, #0x20]
L0196  ldp      x21, x20, [sp, #0x10]
L0197  ldr      x22, [sp], #0x30
L0198  ret
L0199  bl       ext_00011
L0200  ldr      x0, [x21]
L0201  ldr      w8, [x0, #0xe0]
L0202  cbnz     w8, L0204
L0203  bl       ext_00016
L0204  ldr      x1, [x20, #0xa0]
L0205  mov      x0, x19
L0206  ldp      x19, x30, [sp, #0x20]
L0207  ldp      x21, x20, [sp, #0x10]
L0208  mov      x2, xzr
L0209  ldr      x22, [sp], #0x30
L0210  b        ext_00563
L0211  bl       ext_00012

; 102814  LevelWaveConfig::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x60
L0001  stp      x22, xzr, [sp, #0x30]
L0002  stp      x21, x20, [sp, #0x40]
L0003  stp      x19, x30, [sp, #0x50]
L0004  stp      xzr, xzr, [sp, #0x20]
L0005  stp      xzr, xzr, [sp, #0x10]
L0006  stp      xzr, xzr, [sp]
L0007  cbz      x1, L0190
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  add      x1, x0, #0x10
L0011  mov      x0, x20
L0012  mov      x2, xzr
L0013  bl       ext_00373
L0014  cbnz     w0, L0185
L0015  add      x1, x19, #0x14
L0016  mov      x0, x20
L0017  mov      x2, xzr
L0018  bl       ext_00373
L0019  cbnz     w0, L0185
L0020  add      x1, x19, #0x18
L0021  mov      x0, x20
L0022  mov      x2, xzr
L0023  bl       ext_00373
L0024  cbnz     w0, L0185
L0025  add      x1, x19, #0x1c
L0026  mov      x0, x20
L0027  mov      x2, xzr
L0028  bl       ext_00559
L0029  cbnz     w0, L0185
L0030  add      x1, sp, #0x38
L0031  mov      x0, x20
L0032  mov      x2, xzr
L0033  bl       ext_00564
L0034  ldr      x8, [sp, #0x38]
L0035  str      x8, [x19, #0x20]
L0036  cbnz     w0, L0185
L0037  add      x1, sp, #0x28
L0038  mov      x0, x20
L0039  mov      x2, xzr
L0040  bl       ext_00564
L0041  ldr      x8, [sp, #0x28]
L0042  str      x8, [x19, #0x28]
L0043  cbnz     w0, L0185
L0044  add      x1, x19, #0x30
L0045  mov      x0, x20
L0046  mov      x2, xzr
L0047  bl       ext_00561
L0048  cbnz     w0, L0185
L0049  add      x1, x19, #0x34
L0050  mov      x0, x20
L0051  mov      x2, xzr
L0052  bl       ext_00561
L0053  cbnz     w0, L0185
L0054  add      x1, x19, #0x38
L0055  mov      x0, x20
L0056  mov      x2, xzr
L0057  bl       ext_00561
L0058  cbnz     w0, L0185
L0059  add      x1, x19, #0x3c
L0060  mov      x0, x20
L0061  mov      x2, xzr
L0062  bl       ext_00373
L0063  cbnz     w0, L0185
L0064  add      x1, x19, #0x40
L0065  mov      x0, x20
L0066  mov      x2, xzr
L0067  bl       ext_00373
L0068  cbnz     w0, L0185
L0069  add      x1, x19, #0x44
L0070  mov      x0, x20
L0071  mov      x2, xzr
L0072  bl       ext_00559
L0073  cbnz     w0, L0185
L0074  add      x1, x19, #0x45
L0075  mov      x0, x20
L0076  mov      x2, xzr
L0077  bl       ext_00559
L0078  cbnz     w0, L0185
L0079  mov      x21, xzr
L0080  mov      w22, #0x20
L0081  ldr      x8, [x19, #0x48]
L0082  cbz      x8, L0190
L0083  ldr      w9, [x8, #0x18]
L0084  cmp      x21, x9
L0085  b.hs     L0191
L0086  add      x1, x8, x22
L0087  mov      x0, x20
L0088  mov      x2, xzr
L0089  bl       ext_00561
L0090  cbnz     w0, L0185
L0091  add      x21, x21, #1
L0092  cmp      x21, #2
L0093  add      x22, x22, #4
L0094  b.ne     L0081
L0095  add      x1, x19, #0x50
L0096  mov      x0, x20
L0097  mov      x2, xzr
L0098  bl       ext_00559
L0099  cbnz     w0, L0185
L0100  mov      x21, xzr
L0101  mov      w22, #0x20
L0102  ldr      x8, [x19, #0x58]
L0103  cbz      x8, L0190
L0104  ldr      w9, [x8, #0x18]
L0105  cmp      x21, x9
L0106  b.hs     L0191
L0107  add      x1, x8, x22
L0108  mov      x0, x20
L0109  mov      x2, xzr
L0110  bl       ext_00561
L0111  cbnz     w0, L0185
L0112  add      x21, x21, #1
L0113  cmp      x21, #2
L0114  add      x22, x22, #4
L0115  b.ne     L0102
L0116  add      x1, x19, #0x60
L0117  mov      x0, x20
L0118  mov      x2, xzr
L0119  bl       ext_00559
L0120  cbnz     w0, L0185
L0121  add      x1, x19, #0x64
L0122  mov      x0, x20
L0123  mov      x2, xzr
L0124  bl       ext_00373
L0125  cbnz     w0, L0185
L0126  add      x1, x19, #0x68
L0127  mov      x0, x20
L0128  mov      x2, xzr
L0129  bl       ext_00373
L0130  cbnz     w0, L0185
L0131  add      x1, x19, #0x6c
L0132  mov      x0, x20
L0133  mov      x2, xzr
L0134  bl       ext_00559
L0135  cbnz     w0, L0185
L0136  add      x1, sp, #0x20
L0137  mov      x0, x20
L0138  mov      x2, xzr
L0139  bl       ext_00564
L0140  ldr      x8, [sp, #0x20]
L0141  str      x8, [x19, #0x70]
L0142  cbnz     w0, L0185
L0143  add      x1, x19, #0x78
L0144  mov      x0, x20
L0145  mov      x2, xzr
L0146  bl       ext_00561
L0147  cbnz     w0, L0185
L0148  add      x1, x19, #0x7c
L0149  mov      x0, x20
L0150  mov      x2, xzr
L0151  bl       ext_00373
L0152  cbnz     w0, L0185
L0153  add      x1, x19, #0x80
L0154  mov      x0, x20
L0155  mov      x2, xzr
L0156  bl       ext_00561
L0157  cbnz     w0, L0185
L0158  add      x1, sp, #0x18
L0159  mov      x0, x20
L0160  mov      x2, xzr
L0161  bl       ext_00564
L0162  ldr      x8, [sp, #0x18]
L0163  str      x8, [x19, #0x88]
L0164  cbnz     w0, L0185
L0165  add      x1, sp, #0x10
L0166  mov      x0, x20
L0167  mov      x2, xzr
L0168  bl       ext_00564
L0169  ldr      x8, [sp, #0x10]
L0170  str      x8, [x19, #0x90]
L0171  cbnz     w0, L0185
L0172  add      x1, sp, #8
L0173  mov      x0, x20
L0174  mov      x2, xzr
L0175  bl       ext_00564
L0176  ldr      x8, [sp, #8]
L0177  str      x8, [x19, #0x98]
L0178  cbnz     w0, L0185
L0179  mov      x1, sp
L0180  mov      x0, x20
L0181  mov      x2, xzr
L0182  bl       ext_00564
L0183  ldr      x8, [sp]
L0184  str      x8, [x19, #0xa0]
L0185  ldp      x19, x30, [sp, #0x50]
L0186  ldp      x21, x20, [sp, #0x40]
L0187  ldr      x22, [sp, #0x30]
L0188  add      sp, sp, #0x60
L0189  ret
L0190  bl       ext_00011
L0191  bl       ext_00012
