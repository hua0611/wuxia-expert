; 102914  SoulFormationStarConfig::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  adrp     x20, ext_00137
L0006  ldrb     w8, [x22, #0xc10]
L0007  ldr      x21, [x21, #0x750]
L0008  ldr      x20, [x20, #0x410]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x750]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x410]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xc10]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       ext_00015
L0022  ldr      x0, [x21]
L0023  mov      w1, #2
L0024  bl       ext_00007
L0025  str      x0, [x19, #0x20]
L0026  ldr      x0, [x20]
L0027  mov      w1, #2
L0028  bl       ext_00007
L0029  str      x0, [x19, #0x28]
L0030  ldr      x0, [x21]
L0031  mov      w1, #2
L0032  bl       ext_00007
L0033  str      x0, [x19, #0x40]
L0034  ldr      x0, [x20]
L0035  mov      w1, #2
L0036  bl       ext_00007
L0037  str      x0, [x19, #0x48]
L0038  ldr      x0, [x21]
L0039  mov      w1, #2
L0040  bl       ext_00007
L0041  str      x0, [x19, #0x58]
L0042  ldr      x0, [x20]
L0043  mov      w1, #2
L0044  bl       ext_00007
L0045  str      x0, [x19, #0x60]
L0046  ldr      x0, [x20]
L0047  mov      w1, #2
L0048  bl       ext_00007
L0049  str      x0, [x19, #0x68]
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldr      x22, [sp], #0x30
L0053  ret

; 102915  SoulFormationStarConfig::pack(destBuf, cutVer, stack)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xc11]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xc11]
L0013  cbz      x19, L0180
L0014  ldr      w1, [x20, #0x10]
L0015  mov      x0, x19
L0016  mov      x2, xzr
L0017  bl       ext_00558
L0018  cbnz     w0, L0176
L0019  ldrb     w1, [x20, #0x14]
L0020  mov      x0, x19
L0021  mov      x2, xzr
L0022  bl       ext_00557
L0023  cbnz     w0, L0176
L0024  ldrb     w1, [x20, #0x15]
L0025  mov      x0, x19
L0026  mov      x2, xzr
L0027  bl       ext_00557
L0028  cbnz     w0, L0176
L0029  adrp     x21, ext_00001
L0030  ldr      x21, [x21, #0x698]
L0031  ldr      x0, [x21]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  ldr      x1, [x20, #0x18]
L0036  mov      x0, x19
L0037  mov      x2, xzr
L0038  bl       ext_00563
L0039  cbnz     w0, L0176
L0040  mov      x22, xzr
L0041  ldr      x23, [x20, #0x20]
L0042  cbz      x23, L0180
L0043  ldr      x0, [x21]
L0044  ldr      w8, [x0, #0xe0]
L0045  cbnz     w8, L0047
L0046  bl       ext_00016
L0047  ldr      w8, [x23, #0x18]
L0048  cmp      x22, x8
L0049  b.hs     L0181
L0050  add      x8, x23, x22, lsl #3
L0051  ldr      x1, [x8, #0x20]
L0052  mov      x0, x19
L0053  mov      x2, xzr
L0054  bl       ext_00563
L0055  cbnz     w0, L0176
L0056  add      x22, x22, #1
L0057  cmp      x22, #2
L0058  b.ne     L0041
L0059  mov      x22, xzr
L0060  ldr      x8, [x20, #0x28]
L0061  cbz      x8, L0180
L0062  ldr      w9, [x8, #0x18]
L0063  cmp      x22, x9
L0064  b.hs     L0181
L0065  add      x8, x8, x22, lsl #2
L0066  ldr      w1, [x8, #0x20]
L0067  mov      x0, x19
L0068  mov      x2, xzr
L0069  bl       ext_00558
L0070  cbnz     w0, L0176
L0071  add      x22, x22, #1
L0072  cmp      x22, #2
L0073  b.ne     L0060
L0074  ldrb     w1, [x20, #0x30]
L0075  mov      x0, x19
L0076  mov      x2, xzr
L0077  bl       ext_00557
L0078  cbnz     w0, L0176
L0079  ldr      x0, [x21]
L0080  ldr      w8, [x0, #0xe0]
L0081  cbnz     w8, L0083
L0082  bl       ext_00016
L0083  ldr      x1, [x20, #0x38]
L0084  mov      x0, x19
L0085  mov      x2, xzr
L0086  bl       ext_00563
L0087  cbnz     w0, L0176
L0088  mov      x22, xzr
L0089  ldr      x23, [x20, #0x40]
L0090  cbz      x23, L0180
L0091  ldr      x0, [x21]
L0092  ldr      w8, [x0, #0xe0]
L0093  cbnz     w8, L0095
L0094  bl       ext_00016
L0095  ldr      w8, [x23, #0x18]
L0096  cmp      x22, x8
L0097  b.hs     L0181
L0098  add      x8, x23, x22, lsl #3
L0099  ldr      x1, [x8, #0x20]
L0100  mov      x0, x19
L0101  mov      x2, xzr
L0102  bl       ext_00563
L0103  cbnz     w0, L0176
L0104  add      x22, x22, #1
L0105  cmp      x22, #2
L0106  b.ne     L0089
L0107  mov      x22, xzr
L0108  ldr      x8, [x20, #0x48]
L0109  cbz      x8, L0180
L0110  ldr      w9, [x8, #0x18]
L0111  cmp      x22, x9
L0112  b.hs     L0181
L0113  add      x8, x8, x22, lsl #2
L0114  ldr      w1, [x8, #0x20]
L0115  mov      x0, x19
L0116  mov      x2, xzr
L0117  bl       ext_00558
L0118  cbnz     w0, L0176
L0119  add      x22, x22, #1
L0120  cmp      x22, #2
L0121  b.ne     L0108
L0122  ldrb     w1, [x20, #0x50]
L0123  mov      x0, x19
L0124  mov      x2, xzr
L0125  bl       ext_00557
L0126  cbnz     w0, L0176
L0127  mov      x22, xzr
L0128  ldr      x23, [x20, #0x58]
L0129  cbz      x23, L0180
L0130  ldr      x0, [x21]
L0131  ldr      w8, [x0, #0xe0]
L0132  cbnz     w8, L0134
L0133  bl       ext_00016
L0134  ldr      w8, [x23, #0x18]
L0135  cmp      x22, x8
L0136  b.hs     L0181
L0137  add      x8, x23, x22, lsl #3
L0138  ldr      x1, [x8, #0x20]
L0139  mov      x0, x19
L0140  mov      x2, xzr
L0141  bl       ext_00563
L0142  cbnz     w0, L0176
L0143  add      x22, x22, #1
L0144  cmp      x22, #2
L0145  b.ne     L0128
L0146  mov      x21, xzr
L0147  ldr      x8, [x20, #0x60]
L0148  cbz      x8, L0180
L0149  ldr      w9, [x8, #0x18]
L0150  cmp      x21, x9
L0151  b.hs     L0181
L0152  add      x8, x8, x21, lsl #2
L0153  ldr      w1, [x8, #0x20]
L0154  mov      x0, x19
L0155  mov      x2, xzr
L0156  bl       ext_00558
L0157  cbnz     w0, L0176
L0158  add      x21, x21, #1
L0159  cmp      x21, #2
L0160  b.ne     L0147
L0161  mov      x21, xzr
L0162  ldr      x8, [x20, #0x68]
L0163  cbz      x8, L0180
L0164  ldr      w9, [x8, #0x18]
L0165  cmp      x21, x9
L0166  b.hs     L0181
L0167  add      x8, x8, x21, lsl #2
L0168  ldr      w1, [x8, #0x20]
L0169  mov      x0, x19
L0170  mov      x2, xzr
L0171  bl       ext_00558
L0172  cbnz     w0, L0176
L0173  add      x21, x21, #1
L0174  cmp      x21, #2
L0175  b.ne     L0162
L0176  ldp      x19, x30, [sp, #0x20]
L0177  ldp      x21, x20, [sp, #0x10]
L0178  ldp      x23, x22, [sp], #0x30
L0179  ret
L0180  bl       ext_00011
L0181  bl       ext_00012

; 102916  SoulFormationStarConfig::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x50
L0001  stp      x22, xzr, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  stp      xzr, xzr, [sp, #0x10]
L0005  stp      xzr, xzr, [sp]
L0006  cbz      x1, L0168
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  add      x1, x0, #0x10
L0010  mov      x0, x19
L0011  mov      x2, xzr
L0012  bl       ext_00373
L0013  cbnz     w0, L0163
L0014  add      x1, x20, #0x14
L0015  mov      x0, x19
L0016  mov      x2, xzr
L0017  bl       ext_00559
L0018  cbnz     w0, L0163
L0019  add      x1, x20, #0x15
L0020  mov      x0, x19
L0021  mov      x2, xzr
L0022  bl       ext_00559
L0023  cbnz     w0, L0163
L0024  add      x1, sp, #0x28
L0025  mov      x0, x19
L0026  mov      x2, xzr
L0027  bl       ext_00564
L0028  ldr      x8, [sp, #0x28]
L0029  str      x8, [x20, #0x18]
L0030  cbnz     w0, L0163
L0031  mov      x21, xzr
L0032  add      x1, sp, #0x18
L0033  mov      x0, x19
L0034  mov      x2, xzr
L0035  bl       ext_00564
L0036  ldr      x8, [x20, #0x20]
L0037  cbz      x8, L0168
L0038  ldr      w9, [x8, #0x18]
L0039  cmp      x21, x9
L0040  b.hs     L0169
L0041  ldr      x9, [sp, #0x18]
L0042  add      x8, x8, x21, lsl #3
L0043  str      x9, [x8, #0x20]
L0044  cbnz     w0, L0163
L0045  add      x21, x21, #1
L0046  cmp      x21, #2
L0047  b.ne     L0032
L0048  mov      x21, xzr
L0049  mov      w22, #0x20
L0050  ldr      x8, [x20, #0x28]
L0051  cbz      x8, L0168
L0052  ldr      w9, [x8, #0x18]
L0053  cmp      x21, x9
L0054  b.hs     L0169
L0055  add      x1, x8, x22
L0056  mov      x0, x19
L0057  mov      x2, xzr
L0058  bl       ext_00373
L0059  cbnz     w0, L0163
L0060  add      x21, x21, #1
L0061  cmp      x21, #2
L0062  add      x22, x22, #4
L0063  b.ne     L0050
L0064  add      x1, x20, #0x30
L0065  mov      x0, x19
L0066  mov      x2, xzr
L0067  bl       ext_00559
L0068  cbnz     w0, L0163
L0069  add      x1, sp, #0x10
L0070  mov      x0, x19
L0071  mov      x2, xzr
L0072  bl       ext_00564
L0073  ldr      x8, [sp, #0x10]
L0074  str      x8, [x20, #0x38]
L0075  cbnz     w0, L0163
L0076  mov      x21, xzr
L0077  add      x1, sp, #8
L0078  mov      x0, x19
L0079  mov      x2, xzr
L0080  bl       ext_00564
L0081  ldr      x8, [x20, #0x40]
L0082  cbz      x8, L0168
L0083  ldr      w9, [x8, #0x18]
L0084  cmp      x21, x9
L0085  b.hs     L0169
L0086  ldr      x9, [sp, #8]
L0087  add      x8, x8, x21, lsl #3
L0088  str      x9, [x8, #0x20]
L0089  cbnz     w0, L0163
L0090  add      x21, x21, #1
L0091  cmp      x21, #2
L0092  b.ne     L0077
L0093  mov      x21, xzr
L0094  mov      w22, #0x20
L0095  ldr      x8, [x20, #0x48]
L0096  cbz      x8, L0168
L0097  ldr      w9, [x8, #0x18]
L0098  cmp      x21, x9
L0099  b.hs     L0169
L0100  add      x1, x8, x22
L0101  mov      x0, x19
L0102  mov      x2, xzr
L0103  bl       ext_00373
L0104  cbnz     w0, L0163
L0105  add      x21, x21, #1
L0106  cmp      x21, #2
L0107  add      x22, x22, #4
L0108  b.ne     L0095
L0109  add      x1, x20, #0x50
L0110  mov      x0, x19
L0111  mov      x2, xzr
L0112  bl       ext_00559
L0113  cbnz     w0, L0163
L0114  mov      x21, xzr
L0115  mov      x1, sp
L0116  mov      x0, x19
L0117  mov      x2, xzr
L0118  bl       ext_00564
L0119  ldr      x8, [x20, #0x58]
L0120  cbz      x8, L0168
L0121  ldr      w9, [x8, #0x18]
L0122  cmp      x21, x9
L0123  b.hs     L0169
L0124  ldr      x9, [sp]
L0125  add      x8, x8, x21, lsl #3
L0126  str      x9, [x8, #0x20]
L0127  cbnz     w0, L0163
L0128  add      x21, x21, #1
L0129  cmp      x21, #2
L0130  b.ne     L0115
L0131  mov      x21, xzr
L0132  mov      w22, #0x20
L0133  ldr      x8, [x20, #0x60]
L0134  cbz      x8, L0168
L0135  ldr      w9, [x8, #0x18]
L0136  cmp      x21, x9
L0137  b.hs     L0169
L0138  add      x1, x8, x22
L0139  mov      x0, x19
L0140  mov      x2, xzr
L0141  bl       ext_00373
L0142  cbnz     w0, L0163
L0143  add      x21, x21, #1
L0144  cmp      x21, #2
L0145  add      x22, x22, #4
L0146  b.ne     L0133
L0147  mov      x21, xzr
L0148  mov      w22, #0x20
L0149  ldr      x8, [x20, #0x68]
L0150  cbz      x8, L0168
L0151  ldr      w9, [x8, #0x18]
L0152  cmp      x21, x9
L0153  b.hs     L0169
L0154  add      x1, x8, x22
L0155  mov      x0, x19
L0156  mov      x2, xzr
L0157  bl       ext_00373
L0158  cbnz     w0, L0163
L0159  add      x21, x21, #1
L0160  cmp      x21, #2
L0161  add      x22, x22, #4
L0162  b.ne     L0149
L0163  ldp      x19, x30, [sp, #0x40]
L0164  ldp      x21, x20, [sp, #0x30]
L0165  ldr      x22, [sp, #0x20]
L0166  add      sp, sp, #0x50
L0167  ret
L0168  bl       ext_00011
L0169  bl       ext_00012
