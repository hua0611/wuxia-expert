; 102800  LevelBaseConfig::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x22, ext_00018
L0006  adrp     x20, ext_00184
L0007  adrp     x23, ext_00202
L0008  ldrb     w8, [x21, #0xbe7]
L0009  ldr      x22, [x22, #0xea8]
L0010  ldr      x20, [x20, #0x7d0]
L0011  ldr      x23, [x23, #0x60]
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0025
L0014  adrp     x0, ext_00018
L0015  ldr      x0, [x0, #0xea8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x7d0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x60]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0xbe7]
L0025  mov      x0, x19
L0026  mov      x1, xzr
L0027  bl       ext_00015
L0028  ldr      x0, [x22]
L0029  mov      w1, #2
L0030  bl       ext_00007
L0031  str      x0, [x19, #0x78]
L0032  ldr      x0, [x22]
L0033  mov      w1, #2
L0034  bl       ext_00007
L0035  str      x0, [x19, #0x80]
L0036  ldr      x0, [x20]
L0037  mov      w1, #2
L0038  bl       ext_00007
L0039  str      x0, [x19, #0x98]
L0040  mov      x20, x0
L0041  ldr      x0, [x23]
L0042  bl       ext_00004
L0043  mov      x1, xzr
L0044  mov      x21, x0
L0045  bl       ResAttrImpactData::.ctor
L0046  cbz      x20, L0069
L0047  mov      x24, xzr
L0048  cbz      x21, L0054
L0049  ldr      x8, [x20]
L0050  mov      x0, x21
L0051  ldr      x1, [x8, #0x40]
L0052  bl       ext_00019
L0053  cbz      x0, L0080
L0054  ldr      w8, [x20, #0x18]
L0055  cmp      x24, x8
L0056  b.hs     L0079
L0057  add      x8, x20, x24, lsl #3
L0058  cmp      x24, #1
L0059  str      x21, [x8, #0x20]
L0060  b.eq     L0070
L0061  ldr      x0, [x23]
L0062  ldr      x20, [x19, #0x98]
L0063  add      x24, x24, #1
L0064  bl       ext_00004
L0065  mov      x1, xzr
L0066  mov      x21, x0
L0067  bl       ResAttrImpactData::.ctor
L0068  cbnz     x20, L0048
L0069  bl       ext_00011
L0070  ldr      x0, [x22]
L0071  mov      w1, #5
L0072  bl       ext_00007
L0073  str      x0, [x19, #0xa8]
L0074  ldp      x19, x30, [sp, #0x30]
L0075  ldp      x21, x20, [sp, #0x20]
L0076  ldp      x23, x22, [sp, #0x10]
L0077  ldr      x24, [sp], #0x40
L0078  ret
L0079  bl       ext_00012
L0080  bl       ext_00020
L0081  mov      x1, xzr
L0082  bl       ext_00021

; 102801  LevelBaseConfig::pack(destBuf, cutVer, stack)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xbe8]
L0005  mov      x21, x3
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xbe8]
L0014  cbz      x19, L0219
L0015  ldr      w1, [x20, #0x10]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00558
L0019  cbnz     w0, L0215
L0020  ldr      w1, [x20, #0x14]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00560
L0024  cbnz     w0, L0215
L0025  ldr      w1, [x20, #0x18]
L0026  mov      x0, x19
L0027  mov      x2, xzr
L0028  bl       ext_00560
L0029  cbnz     w0, L0215
L0030  ldr      w1, [x20, #0x1c]
L0031  mov      x0, x19
L0032  mov      x2, xzr
L0033  bl       ext_00560
L0034  cbnz     w0, L0215
L0035  ldrb     w1, [x20, #0x20]
L0036  mov      x0, x19
L0037  mov      x2, xzr
L0038  bl       ext_00557
L0039  cbnz     w0, L0215
L0040  adrp     x22, ext_00001
L0041  ldr      x22, [x22, #0x698]
L0042  ldr      x0, [x22]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0046
L0045  bl       ext_00016
L0046  ldr      x1, [x20, #0x28]
L0047  mov      x0, x19
L0048  mov      x2, xzr
L0049  bl       ext_00563
L0050  cbnz     w0, L0215
L0051  ldr      x0, [x22]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  ldr      x1, [x20, #0x30]
L0056  mov      x0, x19
L0057  mov      x2, xzr
L0058  bl       ext_00563
L0059  cbnz     w0, L0215
L0060  ldr      x0, [x22]
L0061  ldr      w8, [x0, #0xe0]
L0062  cbnz     w8, L0064
L0063  bl       ext_00016
L0064  ldr      x1, [x20, #0x38]
L0065  mov      x0, x19
L0066  mov      x2, xzr
L0067  bl       ext_00563
L0068  cbnz     w0, L0215
L0069  ldr      x0, [x22]
L0070  ldr      w8, [x0, #0xe0]
L0071  cbnz     w8, L0073
L0072  bl       ext_00016
L0073  ldr      x1, [x20, #0x40]
L0074  mov      x0, x19
L0075  mov      x2, xzr
L0076  bl       ext_00563
L0077  cbnz     w0, L0215
L0078  ldr      w1, [x20, #0x48]
L0079  mov      x0, x19
L0080  mov      x2, xzr
L0081  bl       ext_00560
L0082  cbnz     w0, L0215
L0083  ldr      w1, [x20, #0x4c]
L0084  mov      x0, x19
L0085  mov      x2, xzr
L0086  bl       ext_00560
L0087  cbnz     w0, L0215
L0088  ldr      w1, [x20, #0x50]
L0089  mov      x0, x19
L0090  mov      x2, xzr
L0091  bl       ext_00560
L0092  cbnz     w0, L0215
L0093  ldr      w1, [x20, #0x54]
L0094  mov      x0, x19
L0095  mov      x2, xzr
L0096  bl       ext_00560
L0097  cbnz     w0, L0215
L0098  ldr      w1, [x20, #0x58]
L0099  mov      x0, x19
L0100  mov      x2, xzr
L0101  bl       ext_00560
L0102  cbnz     w0, L0215
L0103  ldr      w1, [x20, #0x5c]
L0104  mov      x0, x19
L0105  mov      x2, xzr
L0106  bl       ext_00560
L0107  cbnz     w0, L0215
L0108  ldr      w1, [x20, #0x60]
L0109  mov      x0, x19
L0110  mov      x2, xzr
L0111  bl       ext_00560
L0112  cbnz     w0, L0215
L0113  ldr      w1, [x20, #0x64]
L0114  mov      x0, x19
L0115  mov      x2, xzr
L0116  bl       ext_00558
L0117  cbnz     w0, L0215
L0118  ldr      w1, [x20, #0x68]
L0119  mov      x0, x19
L0120  mov      x2, xzr
L0121  bl       ext_00558
L0122  cbnz     w0, L0215
L0123  ldr      w1, [x20, #0x6c]
L0124  mov      x0, x19
L0125  mov      x2, xzr
L0126  bl       ext_00560
L0127  cbnz     w0, L0215
L0128  ldr      w1, [x20, #0x70]
L0129  mov      x0, x19
L0130  mov      x2, xzr
L0131  bl       ext_00560
L0132  cbnz     w0, L0215
L0133  mov      x23, xzr
L0134  ldr      x8, [x20, #0x78]
L0135  cbz      x8, L0219
L0136  ldr      w9, [x8, #0x18]
L0137  cmp      x23, x9
L0138  b.hs     L0220
L0139  add      x8, x8, x23, lsl #2
L0140  ldr      w1, [x8, #0x20]
L0141  mov      x0, x19
L0142  mov      x2, xzr
L0143  bl       ext_00560
L0144  cbnz     w0, L0215
L0145  add      x23, x23, #1
L0146  cmp      x23, #2
L0147  b.ne     L0134
L0148  mov      x23, xzr
L0149  ldr      x8, [x20, #0x80]
L0150  cbz      x8, L0219
L0151  ldr      w9, [x8, #0x18]
L0152  cmp      x23, x9
L0153  b.hs     L0220
L0154  add      x8, x8, x23, lsl #2
L0155  ldr      w1, [x8, #0x20]
L0156  mov      x0, x19
L0157  mov      x2, xzr
L0158  bl       ext_00560
L0159  cbnz     w0, L0215
L0160  add      x23, x23, #1
L0161  cmp      x23, #2
L0162  b.ne     L0149
L0163  ldrb     w1, [x20, #0x88]
L0164  mov      x0, x19
L0165  mov      x2, xzr
L0166  bl       ext_00557
L0167  cbnz     w0, L0215
L0168  ldr      x0, [x22]
L0169  ldr      w8, [x0, #0xe0]
L0170  cbnz     w8, L0172
L0171  bl       ext_00016
L0172  ldr      x1, [x20, #0x90]
L0173  mov      x0, x19
L0174  mov      x2, xzr
L0175  bl       ext_00563
L0176  cbnz     w0, L0215
L0177  mov      x22, xzr
L0178  ldr      x8, [x20, #0x98]
L0179  cbz      x8, L0219
L0180  ldr      w9, [x8, #0x18]
L0181  cmp      w22, w9
L0182  b.hs     L0220
L0183  add      x8, x8, x22, lsl #3
L0184  ldr      x0, [x8, #0x20]
L0185  cbz      x0, L0219
L0186  mov      w2, #1
L0187  mov      x1, x19
L0188  mov      x3, x21
L0189  mov      x4, xzr
L0190  bl       ResAttrImpactData::pack
L0191  cbnz     w0, L0215
L0192  add      x22, x22, #1
L0193  cmp      w22, #2
L0194  b.ne     L0178
L0195  ldr      w1, [x20, #0xa0]
L0196  mov      x0, x19
L0197  mov      x2, xzr
L0198  bl       ext_00558
L0199  cbnz     w0, L0215
L0200  mov      x21, xzr
L0201  ldr      x8, [x20, #0xa8]
L0202  cbz      x8, L0219
L0203  ldr      w9, [x8, #0x18]
L0204  cmp      x21, x9
L0205  b.hs     L0220
L0206  add      x8, x8, x21, lsl #2
L0207  ldr      w1, [x8, #0x20]
L0208  mov      x0, x19
L0209  mov      x2, xzr
L0210  bl       ext_00560
L0211  cbnz     w0, L0215
L0212  add      x21, x21, #1
L0213  cmp      x21, #5
L0214  b.ne     L0201
L0215  ldp      x19, x30, [sp, #0x20]
L0216  ldp      x21, x20, [sp, #0x10]
L0217  ldp      x23, x22, [sp], #0x30
L0218  ret
L0219  bl       ext_00011
L0220  bl       ext_00012

; 102802  LevelBaseConfig::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x60
L0001  stp      x23, x22, [sp, #0x30]
L0002  stp      x21, x20, [sp, #0x40]
L0003  stp      x19, x30, [sp, #0x50]
L0004  stp      xzr, xzr, [sp, #0x20]
L0005  stp      xzr, xzr, [sp, #0x10]
L0006  str      xzr, [sp, #8]
L0007  cbz      x1, L0207
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  add      x1, x0, #0x10
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  mov      x21, x3
L0014  bl       ext_00373
L0015  cbnz     w0, L0202
L0016  add      x1, x20, #0x14
L0017  mov      x0, x19
L0018  mov      x2, xzr
L0019  bl       ext_00561
L0020  cbnz     w0, L0202
L0021  add      x1, x20, #0x18
L0022  mov      x0, x19
L0023  mov      x2, xzr
L0024  bl       ext_00561
L0025  cbnz     w0, L0202
L0026  add      x1, x20, #0x1c
L0027  mov      x0, x19
L0028  mov      x2, xzr
L0029  bl       ext_00561
L0030  cbnz     w0, L0202
L0031  add      x1, x20, #0x20
L0032  mov      x0, x19
L0033  mov      x2, xzr
L0034  bl       ext_00559
L0035  cbnz     w0, L0202
L0036  add      x1, sp, #0x28
L0037  mov      x0, x19
L0038  mov      x2, xzr
L0039  bl       ext_00564
L0040  ldr      x8, [sp, #0x28]
L0041  str      x8, [x20, #0x28]
L0042  cbnz     w0, L0202
L0043  add      x1, sp, #0x20
L0044  mov      x0, x19
L0045  mov      x2, xzr
L0046  bl       ext_00564
L0047  ldr      x8, [sp, #0x20]
L0048  str      x8, [x20, #0x30]
L0049  cbnz     w0, L0202
L0050  add      x1, sp, #0x18
L0051  mov      x0, x19
L0052  mov      x2, xzr
L0053  bl       ext_00564
L0054  ldr      x8, [sp, #0x18]
L0055  str      x8, [x20, #0x38]
L0056  cbnz     w0, L0202
L0057  add      x1, sp, #0x10
L0058  mov      x0, x19
L0059  mov      x2, xzr
L0060  bl       ext_00564
L0061  ldr      x8, [sp, #0x10]
L0062  str      x8, [x20, #0x40]
L0063  cbnz     w0, L0202
L0064  add      x1, x20, #0x48
L0065  mov      x0, x19
L0066  mov      x2, xzr
L0067  bl       ext_00561
L0068  cbnz     w0, L0202
L0069  add      x1, x20, #0x4c
L0070  mov      x0, x19
L0071  mov      x2, xzr
L0072  bl       ext_00561
L0073  cbnz     w0, L0202
L0074  add      x1, x20, #0x50
L0075  mov      x0, x19
L0076  mov      x2, xzr
L0077  bl       ext_00561
L0078  cbnz     w0, L0202
L0079  add      x1, x20, #0x54
L0080  mov      x0, x19
L0081  mov      x2, xzr
L0082  bl       ext_00561
L0083  cbnz     w0, L0202
L0084  add      x1, x20, #0x58
L0085  mov      x0, x19
L0086  mov      x2, xzr
L0087  bl       ext_00561
L0088  cbnz     w0, L0202
L0089  add      x1, x20, #0x5c
L0090  mov      x0, x19
L0091  mov      x2, xzr
L0092  bl       ext_00561
L0093  cbnz     w0, L0202
L0094  add      x1, x20, #0x60
L0095  mov      x0, x19
L0096  mov      x2, xzr
L0097  bl       ext_00561
L0098  cbnz     w0, L0202
L0099  add      x1, x20, #0x64
L0100  mov      x0, x19
L0101  mov      x2, xzr
L0102  bl       ext_00373
L0103  cbnz     w0, L0202
L0104  add      x1, x20, #0x68
L0105  mov      x0, x19
L0106  mov      x2, xzr
L0107  bl       ext_00373
L0108  cbnz     w0, L0202
L0109  add      x1, x20, #0x6c
L0110  mov      x0, x19
L0111  mov      x2, xzr
L0112  bl       ext_00561
L0113  cbnz     w0, L0202
L0114  add      x1, x20, #0x70
L0115  mov      x0, x19
L0116  mov      x2, xzr
L0117  bl       ext_00561
L0118  cbnz     w0, L0202
L0119  mov      x22, xzr
L0120  mov      w23, #0x20
L0121  ldr      x8, [x20, #0x78]
L0122  cbz      x8, L0207
L0123  ldr      w9, [x8, #0x18]
L0124  cmp      x22, x9
L0125  b.hs     L0208
L0126  add      x1, x8, x23
L0127  mov      x0, x19
L0128  mov      x2, xzr
L0129  bl       ext_00561
L0130  cbnz     w0, L0202
L0131  add      x22, x22, #1
L0132  cmp      x22, #2
L0133  add      x23, x23, #4
L0134  b.ne     L0121
L0135  mov      x22, xzr
L0136  mov      w23, #0x20
L0137  ldr      x8, [x20, #0x80]
L0138  cbz      x8, L0207
L0139  ldr      w9, [x8, #0x18]
L0140  cmp      x22, x9
L0141  b.hs     L0208
L0142  add      x1, x8, x23
L0143  mov      x0, x19
L0144  mov      x2, xzr
L0145  bl       ext_00561
L0146  cbnz     w0, L0202
L0147  add      x22, x22, #1
L0148  cmp      x22, #2
L0149  add      x23, x23, #4
L0150  b.ne     L0137
L0151  add      x1, x20, #0x88
L0152  mov      x0, x19
L0153  mov      x2, xzr
L0154  bl       ext_00559
L0155  cbnz     w0, L0202
L0156  add      x1, sp, #8
L0157  mov      x0, x19
L0158  mov      x2, xzr
L0159  bl       ext_00564
L0160  ldr      x8, [sp, #8]
L0161  str      x8, [x20, #0x90]
L0162  cbnz     w0, L0202
L0163  mov      x22, xzr
L0164  ldr      x8, [x20, #0x98]
L0165  cbz      x8, L0207
L0166  ldr      w9, [x8, #0x18]
L0167  cmp      w22, w9
L0168  b.hs     L0208
L0169  add      x8, x8, x22, lsl #3
L0170  ldr      x0, [x8, #0x20]
L0171  cbz      x0, L0207
L0172  mov      w2, #1
L0173  mov      x1, x19
L0174  mov      x3, x21
L0175  mov      x4, xzr
L0176  bl       ResAttrImpactData::unpack
L0177  cbnz     w0, L0202
L0178  add      x22, x22, #1
L0179  cmp      w22, #2
L0180  b.ne     L0164
L0181  add      x1, x20, #0xa0
L0182  mov      x0, x19
L0183  mov      x2, xzr
L0184  bl       ext_00373
L0185  cbnz     w0, L0202
L0186  mov      x21, xzr
L0187  mov      w22, #0x20
L0188  ldr      x8, [x20, #0xa8]
L0189  cbz      x8, L0207
L0190  ldr      w9, [x8, #0x18]
L0191  cmp      x21, x9
L0192  b.hs     L0208
L0193  add      x1, x8, x22
L0194  mov      x0, x19
L0195  mov      x2, xzr
L0196  bl       ext_00561
L0197  cbnz     w0, L0202
L0198  add      x21, x21, #1
L0199  cmp      x21, #5
L0200  add      x22, x22, #4
L0201  b.ne     L0188
L0202  ldp      x19, x30, [sp, #0x50]
L0203  ldp      x21, x20, [sp, #0x40]
L0204  ldp      x23, x22, [sp, #0x30]
L0205  add      sp, sp, #0x60
L0206  ret
L0207  bl       ext_00011
L0208  bl       ext_00012
