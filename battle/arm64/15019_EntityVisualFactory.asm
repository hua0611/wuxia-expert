; 101022  EntityVisualFactory::RegVisualFactory(typeId, alloc, free)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0x899]
L0005  mov      x19, x3
L0006  mov      x21, x2
L0007  mov      w20, w1
L0008  mov      x22, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xa88]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xa90]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x23, #0x899]
L0018  ldr      x0, [x22, #0x10]
L0019  cbz      x0, L0037
L0020  adrp     x8, ext_00191
L0021  ldr      x8, [x8, #0xa88]
L0022  mov      w1, w20
L0023  mov      x2, x21
L0024  ldr      x3, [x8]
L0025  bl       ext_00090
L0026  ldr      x0, [x22, #0x18]
L0027  cbz      x0, L0037
L0028  adrp     x8, ext_00191
L0029  ldr      x8, [x8, #0xa90]
L0030  mov      w1, w20
L0031  mov      x2, x19
L0032  ldp      x19, x30, [sp, #0x20]
L0033  ldr      x3, [x8]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  ldp      x23, x22, [sp], #0x30
L0036  b        ext_00090
L0037  bl       ext_00011

; 101023  EntityVisualFactory::CreateVisual(entity)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x89a]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xa50]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x89a]
L0013  str      xzr, [sp, #8]
L0014  cbz      x20, L0161
L0015  ldr      x8, [x20]
L0016  mov      x0, x20
L0017  ldp      x9, x1, [x8, #0x198]
L0018  blr      x9
L0019  ldr      x8, [x19, #0x10]
L0020  cbz      x8, L0161
L0021  adrp     x9, ext_00191
L0022  ldr      x9, [x9, #0xa50]
L0023  mov      w19, w0
L0024  add      x2, sp, #8
L0025  mov      x0, x8
L0026  ldr      x3, [x9]
L0027  mov      w1, w19
L0028  bl       ext_00013
L0029  tbz      w0, #0, L0156
L0030  ldr      x8, [sp, #8]
L0031  cbz      x8, L0039
L0032  ldr      x0, [x8, #0x40]
L0033  ldr      x9, [x8, #0x18]
L0034  ldr      x3, [x8, #0x28]
L0035  mov      w1, w19
L0036  mov      x2, x20
L0037  blr      x9
L0038  b        L0157
L0039  bl       ext_00011
L0040  b        L0041
L0041  mov      x20, x0
L0042  cmp      w1, #1
L0043  b.ne     L0176
L0044  mov      x0, x20
L0045  bl       ext_00129
L0046  mov      x20, x0
L0047  adrp     x0, ext_00018
L0048  ldr      x0, [x0, #0xe00]
L0049  bl       ext_00025
L0050  ldr      x8, [x20]
L0051  ldr      x1, [x8]
L0052  bl       ext_00261
L0053  tbz      w0, #0, L0166
L0054  ldr      x21, [x20]
L0055  bl       ext_00130
L0056  str      w19, [sp, #4]
L0057  adrp     x0, ext_00018
L0058  ldr      x0, [x0, #0xbf0]
L0059  bl       ext_00025
L0060  add      x1, sp, #4
L0061  bl       ext_00040
L0062  mov      x19, x0
L0063  adrp     x0, ext_00191
L0064  ldr      x0, [x0, #0xa58]
L0065  bl       ext_00025
L0066  mov      x1, x19
L0067  mov      x2, xzr
L0068  bl       ext_00041
L0069  cbz      x21, L0161
L0070  ldr      x8, [x21]
L0071  mov      x20, x0
L0072  mov      x0, x21
L0073  ldp      x9, x1, [x8, #0x168]
L0074  blr      x9
L0075  adrp     x21, ext_00000
L0076  ldrb     w8, [x21, #0x6ec]
L0077  mov      x19, x0
L0078  cbnz     w8, L0084
L0079  adrp     x0, ext_00001
L0080  ldr      x0, [x0, #0xa00]
L0081  bl       ext_00002
L0082  mov      w8, #1
L0083  strb     w8, [x21, #0x6ec]
L0084  adrp     x8, ext_00001
L0085  ldr      x8, [x8, #0xa00]
L0086  ldr      x8, [x8]
L0087  ldr      x8, [x8, #0xb8]
L0088  ldr      x21, [x8]
L0089  cbz      x21, L0161
L0090  adrp     x0, ext_00001
L0091  ldr      x0, [x0, #0x9d0]
L0092  bl       ext_00025
L0093  ldr      x8, [x21]
L0094  mov      x1, x0
L0095  ldrh     w9, [x8, #0x12e]
L0096  cbz      x9, L0105
L0097  ldr      x10, [x8, #0xb0]
L0098  add      x10, x10, #8
L0099  ldur     x11, [x10, #-8]
L0100  cmp      x11, x1
L0101  b.eq     L0109
L0102  subs     x9, x9, #1
L0103  add      x10, x10, #0x10
L0104  b.ne     L0099
L0105  mov      w2, #5
L0106  mov      x0, x21
L0107  bl       ext_00042
L0108  b        L0113
L0109  ldr      w9, [x10]
L0110  add      w9, w9, #5
L0111  add      x8, x8, w9, sxtw #4
L0112  add      x0, x8, #0x138
L0113  ldp      x8, x3, [x0]
L0114  mov      x0, x21
L0115  mov      x1, x20
L0116  mov      x2, x19
L0117  blr      x8
L0118  adrp     x0, ext_00018
L0119  ldr      x0, [x0, #0xb58]
L0120  bl       ext_00025
L0121  mov      w1, #2
L0122  bl       ext_00007
L0123  cbz      x0, L0161
L0124  mov      x21, x0
L0125  cbz      x20, L0131
L0126  ldr      x8, [x21]
L0127  mov      x0, x20
L0128  ldr      x1, [x8, #0x40]
L0129  bl       ext_00019
L0130  cbz      x0, L0163
L0131  ldr      w8, [x21, #0x18]
L0132  cbz      w8, L0162
L0133  str      x20, [x21, #0x20]
L0134  cbz      x19, L0141
L0135  ldr      x8, [x21]
L0136  mov      x0, x19
L0137  ldr      x1, [x8, #0x40]
L0138  bl       ext_00019
L0139  cbz      x0, L0163
L0140  ldr      w8, [x21, #0x18]
L0141  cmp      w8, #1
L0142  b.ls     L0162
L0143  str      x19, [x21, #0x28]
L0144  adrp     x0, ext_00023
L0145  ldr      x0, [x0, #0x498]
L0146  bl       ext_00025
L0147  ldr      w8, [x0, #0xe0]
L0148  cbnz     w8, L0150
L0149  bl       ext_00016
L0150  adrp     x0, ext_00191
L0151  ldr      x0, [x0, #0xa30]
L0152  bl       ext_00025
L0153  mov      x1, x21
L0154  mov      x2, xzr
L0155  bl       ext_00262
L0156  mov      x0, xzr
L0157  ldp      x19, x30, [sp, #0x20]
L0158  ldp      x21, x20, [sp, #0x10]
L0159  add      sp, sp, #0x30
L0160  ret
L0161  bl       ext_00011
L0162  bl       ext_00012
L0163  bl       ext_00020
L0164  mov      x1, xzr
L0165  bl       ext_00021
L0166  mov      w0, #8
L0167  bl       ext_00263
L0168  ldr      x8, [x20]
L0169  str      x8, [x0]
L0170  adrp     x1, ext_00174
L0171  add      x1, x1, #8
L0172  mov      x2, xzr
L0173  bl       ext_00264
L0174  mov      x20, x0
L0175  bl       ext_00130
L0176  mov      x0, x20
L0177  bl       ext_00132
L0178  bl       ext_00133

; 101024  EntityVisualFactory::FreeVisual(entity)
L0000  sub      sp, sp, #0x40
L0001  str      x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x89b]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xa60]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x89b]
L0014  str      xzr, [sp, #0x18]
L0015  cbz      x19, L0047
L0016  ldr      x8, [x19, #0x38]
L0017  cbz      x8, L0042
L0018  ldr      x8, [x19]
L0019  mov      x0, x19
L0020  ldp      x9, x1, [x8, #0x198]
L0021  blr      x9
L0022  ldr      x8, [x20, #0x18]
L0023  cbz      x8, L0047
L0024  adrp     x9, ext_00191
L0025  ldr      x9, [x9, #0xa60]
L0026  mov      w22, w0
L0027  add      x2, sp, #0x18
L0028  mov      x0, x8
L0029  ldr      x3, [x9]
L0030  mov      w1, w22
L0031  bl       ext_00013
L0032  tbz      w0, #0, L0042
L0033  ldr      x8, [sp, #0x18]
L0034  cbz      x8, L0048
L0035  ldr      x0, [x8, #0x40]
L0036  ldr      x2, [x19, #0x38]
L0037  ldr      x9, [x8, #0x18]
L0038  ldr      x3, [x8, #0x28]
L0039  mov      w1, w22
L0040  blr      x9
L0041  str      xzr, [x19, #0x38]
L0042  ldp      x19, x30, [sp, #0x30]
L0043  ldp      x21, x20, [sp, #0x20]
L0044  ldr      x22, [sp, #0x10]
L0045  add      sp, sp, #0x40
L0046  ret
L0047  bl       ext_00011
L0048  bl       ext_00011
L0049  mov      x21, x1
L0050  cmp      w21, #1
L0051  mov      x20, x0
L0052  b.ne     L0200
L0053  mov      x0, x20
L0054  bl       ext_00129
L0055  mov      x20, x0
L0056  adrp     x0, ext_00018
L0057  ldr      x0, [x0, #0xe00]
L0058  bl       ext_00025
L0059  ldr      x8, [x20]
L0060  ldr      x1, [x8]
L0061  bl       ext_00261
L0062  tbz      w0, #0, L0170
L0063  ldr      x20, [x20]
L0064  bl       ext_00130
L0065  str      w22, [sp, #0xc]
L0066  adrp     x0, ext_00018
L0067  ldr      x0, [x0, #0xbf0]
L0068  bl       ext_00025
L0069  add      x1, sp, #0xc
L0070  bl       ext_00040
L0071  mov      x21, x0
L0072  adrp     x0, ext_00191
L0073  ldr      x0, [x0, #0xa68]
L0074  bl       ext_00025
L0075  mov      x1, x21
L0076  mov      x2, xzr
L0077  bl       ext_00041
L0078  cbz      x20, L0166
L0079  ldr      x8, [x20]
L0080  mov      x21, x0
L0081  ldp      x9, x1, [x8, #0x168]
L0082  mov      x0, x20
L0083  blr      x9
L0084  adrp     x22, ext_00000
L0085  ldrb     w8, [x22, #0x6ec]
L0086  mov      x20, x0
L0087  cbnz     w8, L0093
L0088  adrp     x0, ext_00001
L0089  ldr      x0, [x0, #0xa00]
L0090  bl       ext_00002
L0091  mov      w8, #1
L0092  strb     w8, [x22, #0x6ec]
L0093  adrp     x8, ext_00001
L0094  ldr      x8, [x8, #0xa00]
L0095  ldr      x8, [x8]
L0096  ldr      x8, [x8, #0xb8]
L0097  ldr      x22, [x8]
L0098  cbz      x22, L0167
L0099  adrp     x0, ext_00001
L0100  ldr      x0, [x0, #0x9d0]
L0101  bl       ext_00025
L0102  mov      x1, x0
L0103  ldr      x8, [x22]
L0104  ldrh     w9, [x8, #0x12e]
L0105  cbz      x9, L0114
L0106  ldr      x10, [x8, #0xb0]
L0107  add      x10, x10, #8
L0108  ldur     x11, [x10, #-8]
L0109  cmp      x11, x1
L0110  b.eq     L0118
L0111  subs     x9, x9, #1
L0112  add      x10, x10, #0x10
L0113  b.ne     L0108
L0114  mov      w2, #5
L0115  mov      x0, x22
L0116  bl       ext_00042
L0117  b        L0122
L0118  ldr      w9, [x10]
L0119  add      w9, w9, #5
L0120  add      x8, x8, w9, sxtw #4
L0121  add      x0, x8, #0x138
L0122  ldp      x8, x3, [x0]
L0123  mov      x0, x22
L0124  mov      x1, x21
L0125  mov      x2, x20
L0126  blr      x8
L0127  adrp     x0, ext_00018
L0128  ldr      x0, [x0, #0xb58]
L0129  bl       ext_00025
L0130  mov      w1, #2
L0131  bl       ext_00007
L0132  mov      x22, x0
L0133  cbz      x0, L0168
L0134  cbz      x21, L0140
L0135  ldr      x8, [x22]
L0136  ldr      x1, [x8, #0x40]
L0137  mov      x0, x21
L0138  bl       ext_00019
L0139  cbz      x0, L0182
L0140  ldr      w8, [x22, #0x18]
L0141  cbz      w8, L0169
L0142  str      x21, [x22, #0x20]
L0143  cbz      x20, L0150
L0144  ldr      x8, [x22]
L0145  ldr      x1, [x8, #0x40]
L0146  mov      x0, x20
L0147  bl       ext_00019
L0148  cbz      x0, L0179
L0149  ldr      w8, [x22, #0x18]
L0150  cmp      w8, #1
L0151  b.ls     L0178
L0152  str      x20, [x22, #0x28]
L0153  adrp     x0, ext_00023
L0154  ldr      x0, [x0, #0x498]
L0155  bl       ext_00025
L0156  ldr      w8, [x0, #0xe0]
L0157  cbnz     w8, L0159
L0158  bl       ext_00016
L0159  adrp     x0, ext_00191
L0160  ldr      x0, [x0, #0xa30]
L0161  bl       ext_00025
L0162  mov      x1, x22
L0163  mov      x2, xzr
L0164  bl       ext_00262
L0165  b        L0041
L0166  bl       ext_00011
L0167  bl       ext_00011
L0168  bl       ext_00011
L0169  bl       ext_00012
L0170  mov      w0, #8
L0171  bl       ext_00263
L0172  ldr      x8, [x20]
L0173  str      x8, [x0]
L0174  adrp     x1, ext_00174
L0175  add      x1, x1, #8
L0176  mov      x2, xzr
L0177  bl       ext_00264
L0178  bl       ext_00012
L0179  bl       ext_00020
L0180  mov      x1, xzr
L0181  bl       ext_00021
L0182  bl       ext_00020
L0183  mov      x1, xzr
L0184  bl       ext_00021
L0185  b        L0198
L0186  b        L0198
L0187  b        L0198
L0188  b        L0198
L0189  b        L0198
L0190  b        L0198
L0191  b        L0198
L0192  b        L0198
L0193  mov      x21, x1
L0194  mov      x20, x0
L0195  bl       ext_00130
L0196  b        L0200
L0197  b        L0198
L0198  mov      x21, x1
L0199  mov      x20, x0
L0200  mov      w8, #1
L0201  cmp      w21, w8
L0202  b.ne     L0211
L0203  mov      x0, x20
L0204  bl       ext_00129
L0205  ldr      x21, [x0]
L0206  bl       ext_00130
L0207  str      xzr, [x19, #0x38]
L0208  cbz      x21, L0042
L0209  mov      x0, x21
L0210  bl       ext_00131
L0211  str      xzr, [x19, #0x38]
L0212  b        L0216
L0213  str      xzr, [x19, #0x38]
L0214  cbnz     x21, L0218
L0215  mov      x20, x0
L0216  mov      x0, x20
L0217  bl       ext_00132
L0218  mov      x0, x21
L0219  bl       ext_00131
L0220  bl       ext_00133

; 101025  EntityVisualFactory::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00191
L0006  adrp     x20, ext_00191
L0007  adrp     x22, ext_00191
L0008  adrp     x21, ext_00191
L0009  ldrb     w8, [x23, #0x89c]
L0010  ldr      x24, [x24, #0xa98]
L0011  ldr      x20, [x20, #0xaa0]
L0012  ldr      x22, [x22, #0xaa8]
L0013  ldr      x21, [x21, #0xab0]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xab0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xaa0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xaa8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00191
L0026  ldr      x0, [x0, #0xa98]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0x89c]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x1, [x20]
L0033  mov      x20, x0
L0034  bl       ext_00006
L0035  str      x20, [x19, #0x10]
L0036  ldr      x0, [x22]
L0037  bl       ext_00004
L0038  ldr      x1, [x21]
L0039  mov      x20, x0
L0040  bl       ext_00006
L0041  str      x20, [x19, #0x18]
L0042  mov      x0, x19
L0043  ldp      x19, x30, [sp, #0x30]
L0044  ldp      x21, x20, [sp, #0x20]
L0045  ldp      x23, x22, [sp, #0x10]
L0046  mov      x1, xzr
L0047  ldr      x24, [sp], #0x40
L0048  b        ext_00015
