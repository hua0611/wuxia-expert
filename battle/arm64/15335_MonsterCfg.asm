; 102827  MonsterCfg::.ctor()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x22, ext_00137
L0006  adrp     x21, ext_00018
L0007  adrp     x20, ext_00184
L0008  adrp     x23, ext_00202
L0009  ldrb     w8, [x24, #0xbf2]
L0010  ldr      x22, [x22, #0x410]
L0011  ldr      x21, [x21, #0xea8]
L0012  ldr      x20, [x20, #0x7d0]
L0013  ldr      x23, [x23, #0x60]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0036
L0016  adrp     x0, ext_00018
L0017  ldr      x0, [x0, #0xea8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x820]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0x828]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0x7d0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00202
L0029  ldr      x0, [x0, #0x60]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00137
L0032  ldr      x0, [x0, #0x410]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x24, #0xbf2]
L0036  mov      x0, x19
L0037  mov      x1, xzr
L0038  bl       ext_00015
L0039  ldr      x0, [x22]
L0040  mov      w1, #0xa
L0041  bl       ext_00007
L0042  str      x0, [x19, #0x30]
L0043  ldr      x0, [x21]
L0044  mov      w1, #8
L0045  bl       ext_00007
L0046  str      x0, [x19, #0x38]
L0047  ldr      x0, [x20]
L0048  mov      w1, #4
L0049  bl       ext_00007
L0050  str      x0, [x19, #0x68]
L0051  mov      x20, x0
L0052  ldr      x0, [x23]
L0053  bl       ext_00004
L0054  mov      x1, xzr
L0055  mov      x21, x0
L0056  bl       ResAttrImpactData::.ctor
L0057  cbz      x20, L0118
L0058  adrp     x24, ext_00184
L0059  adrp     x22, ext_00184
L0060  ldr      x24, [x24, #0x820]
L0061  ldr      x22, [x22, #0x828]
L0062  mov      x25, xzr
L0063  cbz      x21, L0069
L0064  ldr      x8, [x20]
L0065  mov      x0, x21
L0066  ldr      x1, [x8, #0x40]
L0067  bl       ext_00019
L0068  cbz      x0, L0125
L0069  ldr      w8, [x20, #0x18]
L0070  cmp      x25, x8
L0071  b.hs     L0124
L0072  add      x8, x20, x25, lsl #3
L0073  cmp      x25, #3
L0074  str      x21, [x8, #0x20]
L0075  b.eq     L0085
L0076  ldr      x0, [x23]
L0077  ldr      x20, [x19, #0x68]
L0078  add      x25, x25, #1
L0079  bl       ext_00004
L0080  mov      x1, xzr
L0081  mov      x21, x0
L0082  bl       ResAttrImpactData::.ctor
L0083  cbnz     x20, L0063
L0084  b        L0118
L0085  ldr      x0, [x24]
L0086  mov      w1, #5
L0087  bl       ext_00007
L0088  str      x0, [x19, #0xa8]
L0089  mov      x20, x0
L0090  ldr      x0, [x22]
L0091  bl       ext_00004
L0092  mov      x1, xzr
L0093  mov      x21, x0
L0094  bl       ext_00015
L0095  cbz      x20, L0118
L0096  mov      x23, xzr
L0097  cbz      x21, L0103
L0098  ldr      x8, [x20]
L0099  mov      x0, x21
L0100  ldr      x1, [x8, #0x40]
L0101  bl       ext_00019
L0102  cbz      x0, L0125
L0103  ldr      w8, [x20, #0x18]
L0104  cmp      x23, x8
L0105  b.hs     L0124
L0106  add      x8, x20, x23, lsl #3
L0107  cmp      x23, #4
L0108  str      x21, [x8, #0x20]
L0109  b.eq     L0119
L0110  ldr      x0, [x22]
L0111  ldr      x20, [x19, #0xa8]
L0112  add      x23, x23, #1
L0113  bl       ext_00004
L0114  mov      x1, xzr
L0115  mov      x21, x0
L0116  bl       ext_00015
L0117  cbnz     x20, L0097
L0118  bl       ext_00011
L0119  ldp      x19, x30, [sp, #0x30]
L0120  ldp      x21, x20, [sp, #0x20]
L0121  ldp      x23, x22, [sp, #0x10]
L0122  ldp      x25, x24, [sp], #0x40
L0123  ret
L0124  bl       ext_00012
L0125  bl       ext_00020
L0126  mov      x1, xzr
L0127  bl       ext_00021

; 102828  MonsterCfg::pack(destBuf, cutVer, stack)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xbf3]
L0005  mov      x21, x3
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xbf3]
L0014  cbz      x19, L0213
L0015  ldr      w1, [x20, #0x10]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00558
L0019  cbnz     w0, L0209
L0020  ldr      w1, [x20, #0x14]
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00558
L0024  cbnz     w0, L0209
L0025  ldr      w1, [x20, #0x18]
L0026  mov      x0, x19
L0027  mov      x2, xzr
L0028  bl       ext_00558
L0029  cbnz     w0, L0209
L0030  adrp     x22, ext_00001
L0031  ldr      x22, [x22, #0x698]
L0032  ldr      x0, [x22]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0036
L0035  bl       ext_00016
L0036  ldr      x1, [x20, #0x20]
L0037  mov      x0, x19
L0038  mov      x2, xzr
L0039  bl       ext_00563
L0040  cbnz     w0, L0209
L0041  ldrb     w1, [x20, #0x28]
L0042  mov      x0, x19
L0043  mov      x2, xzr
L0044  bl       ext_00557
L0045  cbnz     w0, L0209
L0046  mov      x23, xzr
L0047  ldr      x8, [x20, #0x30]
L0048  cbz      x8, L0213
L0049  ldr      w9, [x8, #0x18]
L0050  cmp      x23, x9
L0051  b.hs     L0214
L0052  add      x8, x8, x23, lsl #2
L0053  ldr      w1, [x8, #0x20]
L0054  mov      x0, x19
L0055  mov      x2, xzr
L0056  bl       ext_00558
L0057  cbnz     w0, L0209
L0058  add      x23, x23, #1
L0059  cmp      x23, #0xa
L0060  b.ne     L0047
L0061  mov      x23, xzr
L0062  ldr      x8, [x20, #0x38]
L0063  cbz      x8, L0213
L0064  ldr      w9, [x8, #0x18]
L0065  cmp      x23, x9
L0066  b.hs     L0214
L0067  add      x8, x8, x23, lsl #2
L0068  ldr      w1, [x8, #0x20]
L0069  mov      x0, x19
L0070  mov      x2, xzr
L0071  bl       ext_00560
L0072  cbnz     w0, L0209
L0073  add      x23, x23, #1
L0074  cmp      x23, #8
L0075  b.ne     L0062
L0076  ldr      w1, [x20, #0x40]
L0077  mov      x0, x19
L0078  mov      x2, xzr
L0079  bl       ext_00560
L0080  cbnz     w0, L0209
L0081  ldr      x1, [x20, #0x48]
L0082  mov      x0, x19
L0083  mov      x2, xzr
L0084  bl       ext_00563
L0085  cbnz     w0, L0209
L0086  ldr      x1, [x20, #0x50]
L0087  mov      x0, x19
L0088  mov      x2, xzr
L0089  bl       ext_00563
L0090  cbnz     w0, L0209
L0091  ldr      w1, [x20, #0x58]
L0092  mov      x0, x19
L0093  mov      x2, xzr
L0094  bl       ext_00560
L0095  cbnz     w0, L0209
L0096  ldr      w1, [x20, #0x5c]
L0097  mov      x0, x19
L0098  mov      x2, xzr
L0099  bl       ext_00558
L0100  cbnz     w0, L0209
L0101  ldrb     w1, [x20, #0x60]
L0102  mov      x0, x19
L0103  mov      x2, xzr
L0104  bl       ext_00557
L0105  cbnz     w0, L0209
L0106  mov      x23, xzr
L0107  ldr      x8, [x20, #0x68]
L0108  cbz      x8, L0213
L0109  ldr      w9, [x8, #0x18]
L0110  cmp      w23, w9
L0111  b.hs     L0214
L0112  add      x8, x8, x23, lsl #3
L0113  ldr      x0, [x8, #0x20]
L0114  cbz      x0, L0213
L0115  mov      w2, #1
L0116  mov      x1, x19
L0117  mov      x3, x21
L0118  mov      x4, xzr
L0119  bl       ResAttrImpactData::pack
L0120  cbnz     w0, L0209
L0121  add      x23, x23, #1
L0122  cmp      w23, #4
L0123  b.ne     L0107
L0124  ldr      x1, [x20, #0x70]
L0125  mov      x0, x19
L0126  mov      x2, xzr
L0127  bl       ext_00563
L0128  cbnz     w0, L0209
L0129  ldr      w1, [x20, #0x78]
L0130  mov      x0, x19
L0131  mov      x2, xzr
L0132  bl       ext_00560
L0133  cbnz     w0, L0209
L0134  ldrb     w1, [x20, #0x7c]
L0135  mov      x0, x19
L0136  mov      x2, xzr
L0137  bl       ext_00557
L0138  cbnz     w0, L0209
L0139  ldr      x0, [x22]
L0140  ldr      w8, [x0, #0xe0]
L0141  cbnz     w8, L0143
L0142  bl       ext_00016
L0143  ldr      x1, [x20, #0x80]
L0144  mov      x0, x19
L0145  mov      x2, xzr
L0146  bl       ext_00563
L0147  cbnz     w0, L0209
L0148  ldr      x0, [x22]
L0149  ldr      w8, [x0, #0xe0]
L0150  cbnz     w8, L0152
L0151  bl       ext_00016
L0152  ldr      x1, [x20, #0x88]
L0153  mov      x0, x19
L0154  mov      x2, xzr
L0155  bl       ext_00563
L0156  cbnz     w0, L0209
L0157  ldr      w1, [x20, #0x90]
L0158  mov      x0, x19
L0159  mov      x2, xzr
L0160  bl       ext_00560
L0161  cbnz     w0, L0209
L0162  ldr      w1, [x20, #0x94]
L0163  mov      x0, x19
L0164  mov      x2, xzr
L0165  bl       ext_00558
L0166  cbnz     w0, L0209
L0167  ldr      x0, [x22]
L0168  ldr      w8, [x0, #0xe0]
L0169  cbnz     w8, L0171
L0170  bl       ext_00016
L0171  ldr      x1, [x20, #0x98]
L0172  mov      x0, x19
L0173  mov      x2, xzr
L0174  bl       ext_00563
L0175  cbnz     w0, L0209
L0176  ldrb     w1, [x20, #0xa0]
L0177  mov      x0, x19
L0178  mov      x2, xzr
L0179  bl       ext_00557
L0180  cbnz     w0, L0209
L0181  ldrb     w1, [x20, #0xa1]
L0182  mov      x0, x19
L0183  mov      x2, xzr
L0184  bl       ext_00557
L0185  cbnz     w0, L0209
L0186  mov      x21, xzr
L0187  ldr      x8, [x20, #0xa8]
L0188  cbz      x8, L0213
L0189  ldr      w9, [x8, #0x18]
L0190  cmp      w21, w9
L0191  b.hs     L0214
L0192  add      x8, x8, x21, lsl #3
L0193  ldr      x0, [x8, #0x20]
L0194  cbz      x0, L0213
L0195  mov      w2, #1
L0196  mov      x1, x19
L0197  bl       MonsterAnimationChangeType::pack
L0198  cbnz     w0, L0209
L0199  add      x21, x21, #1
L0200  cmp      w21, #5
L0201  b.ne     L0187
L0202  ldrb     w1, [x20, #0xb0]
L0203  mov      x0, x19
L0204  ldp      x19, x30, [sp, #0x20]
L0205  ldp      x21, x20, [sp, #0x10]
L0206  mov      x2, xzr
L0207  ldp      x23, x22, [sp], #0x30
L0208  b        ext_00557
L0209  ldp      x19, x30, [sp, #0x20]
L0210  ldp      x21, x20, [sp, #0x10]
L0211  ldp      x23, x22, [sp], #0x30
L0212  ret
L0213  bl       ext_00011
L0214  bl       ext_00012

; 102829  MonsterCfg::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x50
L0001  stp      x23, x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  stp      xzr, xzr, [sp, #0x10]
L0005  stp      xzr, xzr, [sp]
L0006  cbz      x1, L0198
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  add      x1, x0, #0x10
L0010  mov      x0, x19
L0011  mov      x2, xzr
L0012  mov      x21, x3
L0013  bl       ext_00373
L0014  cbnz     w0, L0193
L0015  add      x1, x20, #0x14
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00373
L0019  cbnz     w0, L0193
L0020  add      x1, x20, #0x18
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       ext_00373
L0024  cbnz     w0, L0193
L0025  add      x1, sp, #0x18
L0026  mov      x0, x19
L0027  mov      x2, xzr
L0028  bl       ext_00564
L0029  ldr      x8, [sp, #0x18]
L0030  str      x8, [x20, #0x20]
L0031  cbnz     w0, L0193
L0032  add      x1, x20, #0x28
L0033  mov      x0, x19
L0034  mov      x2, xzr
L0035  bl       ext_00559
L0036  cbnz     w0, L0193
L0037  mov      x22, xzr
L0038  mov      w23, #0x20
L0039  ldr      x8, [x20, #0x30]
L0040  cbz      x8, L0198
L0041  ldr      w9, [x8, #0x18]
L0042  cmp      x22, x9
L0043  b.hs     L0199
L0044  add      x1, x8, x23
L0045  mov      x0, x19
L0046  mov      x2, xzr
L0047  bl       ext_00373
L0048  cbnz     w0, L0193
L0049  add      x22, x22, #1
L0050  cmp      x22, #0xa
L0051  add      x23, x23, #4
L0052  b.ne     L0039
L0053  mov      x22, xzr
L0054  mov      w23, #0x20
L0055  ldr      x8, [x20, #0x38]
L0056  cbz      x8, L0198
L0057  ldr      w9, [x8, #0x18]
L0058  cmp      x22, x9
L0059  b.hs     L0199
L0060  add      x1, x8, x23
L0061  mov      x0, x19
L0062  mov      x2, xzr
L0063  bl       ext_00561
L0064  cbnz     w0, L0193
L0065  add      x22, x22, #1
L0066  cmp      x22, #8
L0067  add      x23, x23, #4
L0068  b.ne     L0055
L0069  add      x1, x20, #0x40
L0070  mov      x0, x19
L0071  mov      x2, xzr
L0072  bl       ext_00561
L0073  cbnz     w0, L0193
L0074  add      x1, x20, #0x48
L0075  mov      x0, x19
L0076  mov      x2, xzr
L0077  bl       ext_00564
L0078  cbnz     w0, L0193
L0079  add      x1, x20, #0x50
L0080  mov      x0, x19
L0081  mov      x2, xzr
L0082  bl       ext_00564
L0083  cbnz     w0, L0193
L0084  add      x1, x20, #0x58
L0085  mov      x0, x19
L0086  mov      x2, xzr
L0087  bl       ext_00561
L0088  cbnz     w0, L0193
L0089  add      x1, x20, #0x5c
L0090  mov      x0, x19
L0091  mov      x2, xzr
L0092  bl       ext_00373
L0093  cbnz     w0, L0193
L0094  add      x1, x20, #0x60
L0095  mov      x0, x19
L0096  mov      x2, xzr
L0097  bl       ext_00559
L0098  cbnz     w0, L0193
L0099  mov      w22, wzr
L0100  ldr      x8, [x20, #0x68]
L0101  cbz      x8, L0198
L0102  ldr      w9, [x8, #0x18]
L0103  cmp      w22, w9
L0104  b.hs     L0199
L0105  add      x8, x8, w22, sxtw #3
L0106  ldr      x0, [x8, #0x20]
L0107  cbz      x0, L0198
L0108  mov      w2, #1
L0109  mov      x1, x19
L0110  mov      x3, x21
L0111  mov      x4, xzr
L0112  bl       ResAttrImpactData::unpack
L0113  cbnz     w0, L0193
L0114  add      w22, w22, #1
L0115  cmp      w22, #4
L0116  b.ne     L0100
L0117  add      x1, x20, #0x70
L0118  mov      x0, x19
L0119  mov      x2, xzr
L0120  bl       ext_00564
L0121  cbnz     w0, L0193
L0122  add      x1, x20, #0x78
L0123  mov      x0, x19
L0124  mov      x2, xzr
L0125  bl       ext_00561
L0126  cbnz     w0, L0193
L0127  add      x1, x20, #0x7c
L0128  mov      x0, x19
L0129  mov      x2, xzr
L0130  bl       ext_00559
L0131  cbnz     w0, L0193
L0132  add      x1, sp, #0x10
L0133  mov      x0, x19
L0134  mov      x2, xzr
L0135  bl       ext_00564
L0136  ldr      x8, [sp, #0x10]
L0137  str      x8, [x20, #0x80]
L0138  cbnz     w0, L0193
L0139  add      x1, sp, #8
L0140  mov      x0, x19
L0141  mov      x2, xzr
L0142  bl       ext_00564
L0143  ldr      x8, [sp, #8]
L0144  str      x8, [x20, #0x88]
L0145  cbnz     w0, L0193
L0146  add      x1, x20, #0x90
L0147  mov      x0, x19
L0148  mov      x2, xzr
L0149  bl       ext_00561
L0150  cbnz     w0, L0193
L0151  add      x1, x20, #0x94
L0152  mov      x0, x19
L0153  mov      x2, xzr
L0154  bl       ext_00373
L0155  cbnz     w0, L0193
L0156  mov      x1, sp
L0157  mov      x0, x19
L0158  mov      x2, xzr
L0159  bl       ext_00564
L0160  ldr      x8, [sp]
L0161  str      x8, [x20, #0x98]
L0162  cbnz     w0, L0193
L0163  add      x1, x20, #0xa0
L0164  mov      x0, x19
L0165  mov      x2, xzr
L0166  bl       ext_00559
L0167  cbnz     w0, L0193
L0168  add      x1, x20, #0xa1
L0169  mov      x0, x19
L0170  mov      x2, xzr
L0171  bl       ext_00559
L0172  cbnz     w0, L0193
L0173  mov      x21, xzr
L0174  ldr      x8, [x20, #0xa8]
L0175  cbz      x8, L0198
L0176  ldr      w9, [x8, #0x18]
L0177  cmp      w21, w9
L0178  b.hs     L0199
L0179  add      x8, x8, x21, lsl #3
L0180  ldr      x0, [x8, #0x20]
L0181  cbz      x0, L0198
L0182  mov      w2, #1
L0183  mov      x1, x19
L0184  bl       MonsterAnimationChangeType::unpack
L0185  cbnz     w0, L0193
L0186  add      x21, x21, #1
L0187  cmp      w21, #5
L0188  b.ne     L0174
L0189  add      x1, x20, #0xb0
L0190  mov      x0, x19
L0191  mov      x2, xzr
L0192  bl       ext_00559
L0193  ldp      x19, x30, [sp, #0x40]
L0194  ldp      x21, x20, [sp, #0x30]
L0195  ldp      x23, x22, [sp, #0x20]
L0196  add      sp, sp, #0x50
L0197  ret
L0198  bl       ext_00011
L0199  bl       ext_00012
