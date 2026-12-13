; 100966  EntityVisualEventCache::.ctor(entity)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00191
L0005  adrp     x21, ext_00191
L0006  ldrb     w8, [x22, #0x886]
L0007  ldr      x23, [x23, #0x9d8]
L0008  ldr      x21, [x21, #0x9e0]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0x9e0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0x9d8]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0x886]
L0020  ldr      x0, [x23]
L0021  bl       ext_00004
L0022  ldr      x1, [x21]
L0023  mov      x21, x0
L0024  bl       ext_00055
L0025  mov      x0, x20
L0026  mov      x1, xzr
L0027  str      x21, [x20, #0x18]
L0028  bl       ext_00015
L0029  str      x19, [x20, #0x10]
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  ldp      x23, x22, [sp], #0x30
L0033  ret

; 100967  EntityVisualEventCache::SendEvent(eventId, parma, canMerge)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00000
L0006  ldrb     w8, [x23, #0x887]
L0007  mov      w22, w3
L0008  mov      x19, x2
L0009  mov      w20, w1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0x9e8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0x9f0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0x9f8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0xa00]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00191
L0025  ldr      x0, [x0, #0xa08]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00191
L0028  ldr      x0, [x0, #0xa10]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x23, #0x887]
L0032  ldr      x8, [x21, #0x10]
L0033  cbz      x8, L0143
L0034  ldr      x8, [x8, #0x38]
L0035  cbz      x8, L0098
L0036  adrp     x24, ext_00191
L0037  ldr      x24, [x24, #0x9f8]
L0038  tbz      w22, #0, L0061
L0039  ldr      x0, [x21, #0x18]
L0040  cbz      x0, L0143
L0041  adrp     x26, ext_00191
L0042  adrp     x25, ext_00191
L0043  ldr      x26, [x26, #0xa10]
L0044  ldr      x25, [x25, #0xa00]
L0045  mov      w23, wzr
L0046  ldr      w8, [x0, #0x18]
L0047  cmp      w23, w8
L0048  b.ge     L0061
L0049  ldr      x2, [x26]
L0050  mov      w1, w23
L0051  bl       ext_00039
L0052  cbz      x0, L0143
L0053  ldr      w8, [x0, #0x10]
L0054  mov      x22, x0
L0055  cmp      w8, w20
L0056  b.eq     L0104
L0057  ldr      x0, [x21, #0x18]
L0058  add      w23, w23, #1
L0059  cbnz     x0, L0046
L0060  b        L0143
L0061  adrp     x8, ext_00191
L0062  ldr      x8, [x8, #0x9f0]
L0063  ldr      x0, [x8]
L0064  bl       ext_00030
L0065  cbz      x0, L0143
L0066  adrp     x8, ext_00191
L0067  ldr      x8, [x8, #0x9e8]
L0068  ldr      x1, [x8]
L0069  bl       ext_00058
L0070  ldr      x8, [x21, #0x18]
L0071  cbz      x8, L0143
L0072  ldr      w11, [x8, #0x1c]
L0073  ldr      x9, [x8, #0x10]
L0074  ldr      x10, [x24]
L0075  add      w11, w11, #1
L0076  str      w11, [x8, #0x1c]
L0077  cbz      x9, L0143
L0078  ldrsw    x11, [x8, #0x18]
L0079  ldr      w12, [x9, #0x18]
L0080  mov      x21, x0
L0081  cmp      w11, w12
L0082  b.hs     L0089
L0083  add      w10, w11, #1
L0084  add      x9, x9, x11, lsl #3
L0085  str      w10, [x8, #0x18]
L0086  str      x21, [x9, #0x20]
L0087  cbnz     x21, L0096
L0088  b        L0143
L0089  ldr      x9, [x10, #0x20]
L0090  mov      x0, x8
L0091  mov      x1, x21
L0092  ldr      x9, [x9, #0xc0]
L0093  ldr      x2, [x9, #0x70]
L0094  bl       ext_00075
L0095  cbz      x21, L0143
L0096  str      w20, [x21, #0x10]
L0097  str      x19, [x21, #0x18]
L0098  ldp      x19, x30, [sp, #0x40]
L0099  ldp      x21, x20, [sp, #0x30]
L0100  ldp      x23, x22, [sp, #0x20]
L0101  ldp      x25, x24, [sp, #0x10]
L0102  ldr      x26, [sp], #0x50
L0103  ret
L0104  ldr      x0, [x21, #0x18]
L0105  cbz      x0, L0143
L0106  ldr      w8, [x0, #0x18]
L0107  sub      w8, w8, #1
L0108  cmp      w23, w8
L0109  b.ge     L0135
L0110  ldr      x2, [x25]
L0111  mov      w1, w23
L0112  bl       ext_00086
L0113  ldr      x0, [x21, #0x18]
L0114  cbz      x0, L0143
L0115  ldr      w10, [x0, #0x1c]
L0116  ldr      x8, [x0, #0x10]
L0117  ldr      x9, [x24]
L0118  add      w10, w10, #1
L0119  str      w10, [x0, #0x1c]
L0120  cbz      x8, L0143
L0121  ldrsw    x10, [x0, #0x18]
L0122  ldr      w11, [x8, #0x18]
L0123  cmp      w10, w11
L0124  b.hs     L0130
L0125  add      w9, w10, #1
L0126  add      x8, x8, x10, lsl #3
L0127  str      w9, [x0, #0x18]
L0128  str      x22, [x8, #0x20]
L0129  b        L0135
L0130  ldr      x8, [x9, #0x20]
L0131  mov      x1, x22
L0132  ldr      x8, [x8, #0xc0]
L0133  ldr      x2, [x8, #0x70]
L0134  bl       ext_00075
L0135  mov      x0, x22
L0136  mov      x1, x19
L0137  ldp      x19, x30, [sp, #0x40]
L0138  ldp      x21, x20, [sp, #0x30]
L0139  ldp      x23, x22, [sp, #0x20]
L0140  ldp      x25, x24, [sp, #0x10]
L0141  ldr      x26, [sp], #0x50
L0142  b        EntityVisualEventNode::UpdateEventParam
L0143  bl       ext_00011

; 100968  EntityVisualEventCache::Flush()
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0x888]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xa18]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0x9f0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xa20]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xa28]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00191
L0024  ldr      x0, [x0, #0xa08]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xa10]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x20, #0x888]
L0031  ldr      x0, [x19, #0x18]
L0032  cbz      x0, L0239
L0033  ldr      w2, [x0, #0x18]
L0034  cmp      w2, #1
L0035  b.lt     L0231
L0036  ldr      x8, [x19, #0x10]
L0037  cbz      x8, L0239
L0038  ldr      x20, [x8, #0x38]
L0039  cbz      x20, L0222
L0040  cmp      w2, #1
L0041  b.lt     L0222
L0042  adrp     x24, ext_00191
L0043  adrp     x25, ext_00191
L0044  adrp     x26, ext_00191
L0045  adrp     x27, ext_00191
L0046  adrp     x29, ext_00191
L0047  ldr      x24, [x24, #0xa10]
L0048  ldr      x25, [x25, #0xa20]
L0049  ldr      x26, [x26, #0x9f0]
L0050  ldr      x27, [x27, #0xa18]
L0051  ldr      x28, [x8, #0x20]
L0052  ldr      x29, [x29, #0xa30]
L0053  mov      w21, wzr
L0054  ldr      x2, [x24]
L0055  mov      w1, w21
L0056  bl       ext_00039
L0057  cbz      x0, L0239
L0058  cbz      x28, L0239
L0059  ldr      w23, [x0, #0x10]
L0060  ldr      x8, [x0, #0x18]
L0061  mov      x22, x0
L0062  str      w23, [x28, #0x10]
L0063  str      x8, [x28, #0x18]
L0064  ldr      x8, [x20]
L0065  ldr      x1, [x25]
L0066  ldrh     w9, [x8, #0x12e]
L0067  cbz      x9, L0076
L0068  ldr      x10, [x8, #0xb0]
L0069  add      x10, x10, #8
L0070  ldur     x11, [x10, #-8]
L0071  cmp      x11, x1
L0072  b.eq     L0080
L0073  subs     x9, x9, #1
L0074  add      x10, x10, #0x10
L0075  b.ne     L0070
L0076  mov      x0, x20
L0077  mov      w2, wzr
L0078  bl       ext_00042
L0079  b        L0083
L0080  ldrsw    x9, [x10]
L0081  add      x8, x8, x9, lsl #4
L0082  add      x0, x8, #0x138
L0083  ldp      x8, x2, [x0]
L0084  mov      x0, x20
L0085  mov      w1, w23
L0086  blr      x8
L0087  str      wzr, [x28, #0x10]
L0088  str      xzr, [x28, #0x18]
L0089  ldr      x0, [x26]
L0090  bl       ext_00030
L0091  cbz      x0, L0239
L0092  ldr      x2, [x27]
L0093  mov      x1, x22
L0094  bl       ext_00065
L0095  ldr      x0, [x19, #0x18]
L0096  cbz      x0, L0239
L0097  ldr      w2, [x0, #0x18]
L0098  add      w21, w21, #1
L0099  cmp      w21, w2
L0100  b.lt     L0054
L0101  b        L0222
L0102  cmp      w1, #1
L0103  mov      x23, x0
L0104  b.ne     L0255
L0105  mov      x0, x23
L0106  bl       ext_00129
L0107  mov      x23, x0
L0108  adrp     x0, ext_00018
L0109  ldr      x0, [x0, #0xe00]
L0110  bl       ext_00025
L0111  ldr      x8, [x23]
L0112  ldr      x1, [x8]
L0113  bl       ext_00261
L0114  tbz      w0, #0, L0240
L0115  ldr      x23, [x23]
L0116  bl       ext_00130
L0117  ldr      w8, [x22, #0x10]
L0118  adrp     x0, ext_00018
L0119  str      w8, [sp, #0x1c]
L0120  ldr      x0, [x0, #0xbf0]
L0121  bl       ext_00025
L0122  add      x1, sp, #0x1c
L0123  bl       ext_00040
L0124  str      x0, [sp, #0x10]
L0125  adrp     x0, ext_00191
L0126  ldr      x0, [x0, #0xa38]
L0127  bl       ext_00025
L0128  ldr      x1, [sp, #0x10]
L0129  mov      x2, xzr
L0130  bl       ext_00041
L0131  str      x0, [sp, #0x10]
L0132  cbz      x23, L0239
L0133  ldr      x8, [x23]
L0134  mov      x0, x23
L0135  ldp      x9, x1, [x8, #0x168]
L0136  blr      x9
L0137  adrp     x8, ext_00000
L0138  ldrb     w8, [x8, #0x6ec]
L0139  str      x0, [sp, #8]
L0140  cbnz     w8, L0147
L0141  adrp     x0, ext_00001
L0142  ldr      x0, [x0, #0xa00]
L0143  bl       ext_00002
L0144  adrp     x8, ext_00000
L0145  mov      w9, #1
L0146  strb     w9, [x8, #0x6ec]
L0147  adrp     x8, ext_00001
L0148  ldr      x8, [x8, #0xa00]
L0149  ldr      x8, [x8]
L0150  ldr      x8, [x8, #0xb8]
L0151  ldr      x23, [x8]
L0152  cbz      x23, L0239
L0153  adrp     x0, ext_00001
L0154  ldr      x0, [x0, #0x9d0]
L0155  bl       ext_00025
L0156  ldr      x8, [x23]
L0157  mov      x1, x0
L0158  ldrh     w9, [x8, #0x12e]
L0159  cbz      x9, L0168
L0160  ldr      x10, [x8, #0xb0]
L0161  add      x10, x10, #8
L0162  ldur     x11, [x10, #-8]
L0163  cmp      x11, x1
L0164  b.eq     L0172
L0165  subs     x9, x9, #1
L0166  add      x10, x10, #0x10
L0167  b.ne     L0162
L0168  mov      w2, #5
L0169  mov      x0, x23
L0170  bl       ext_00042
L0171  b        L0176
L0172  ldr      w9, [x10]
L0173  add      w9, w9, #5
L0174  add      x8, x8, w9, sxtw #4
L0175  add      x0, x8, #0x138
L0176  ldp      x8, x3, [x0]
L0177  ldp      x2, x1, [sp, #8]
L0178  mov      x0, x23
L0179  blr      x8
L0180  adrp     x0, ext_00018
L0181  ldr      x0, [x0, #0xb58]
L0182  bl       ext_00025
L0183  mov      w1, #2
L0184  bl       ext_00007
L0185  cbz      x0, L0239
L0186  ldr      x8, [sp, #0x10]
L0187  mov      x23, x0
L0188  cbz      x8, L0194
L0189  ldr      x8, [x23]
L0190  ldr      x0, [sp, #0x10]
L0191  ldr      x1, [x8, #0x40]
L0192  bl       ext_00019
L0193  cbz      x0, L0248
L0194  ldr      w8, [x23, #0x18]
L0195  cbz      w8, L0251
L0196  ldr      x9, [sp, #0x10]
L0197  str      x9, [x23, #0x20]
L0198  ldr      x9, [sp, #8]
L0199  cbz      x9, L0206
L0200  ldr      x8, [x23]
L0201  ldr      x0, [sp, #8]
L0202  ldr      x1, [x8, #0x40]
L0203  bl       ext_00019
L0204  cbz      x0, L0248
L0205  ldr      w8, [x23, #0x18]
L0206  cmp      w8, #1
L0207  b.ls     L0251
L0208  ldr      x8, [sp, #8]
L0209  adrp     x0, ext_00023
L0210  str      x8, [x23, #0x28]
L0211  ldr      x0, [x0, #0x498]
L0212  bl       ext_00025
L0213  ldr      w8, [x0, #0xe0]
L0214  cbnz     w8, L0216
L0215  bl       ext_00016
L0216  mov      x0, x29
L0217  bl       ext_00025
L0218  mov      x1, x23
L0219  mov      x2, xzr
L0220  bl       ext_00262
L0221  b        L0087
L0222  ldr      w8, [x0, #0x1c]
L0223  cmp      w2, #1
L0224  add      w8, w8, #1
L0225  stp      wzr, w8, [x0, #0x18]
L0226  b.lt     L0231
L0227  ldr      x0, [x0, #0x10]
L0228  mov      w1, wzr
L0229  mov      x3, xzr
L0230  bl       ext_00059
L0231  ldp      x29, x30, [sp, #0x70]
L0232  ldp      x20, x19, [sp, #0x60]
L0233  ldp      x22, x21, [sp, #0x50]
L0234  ldp      x24, x23, [sp, #0x40]
L0235  ldp      x26, x25, [sp, #0x30]
L0236  ldp      x28, x27, [sp, #0x20]
L0237  add      sp, sp, #0x80
L0238  ret
L0239  bl       ext_00011
L0240  mov      w0, #8
L0241  bl       ext_00263
L0242  ldr      x8, [x23]
L0243  str      x8, [x0]
L0244  adrp     x1, ext_00174
L0245  add      x1, x1, #8
L0246  mov      x2, xzr
L0247  bl       ext_00264
L0248  bl       ext_00020
L0249  mov      x1, xzr
L0250  bl       ext_00021
L0251  bl       ext_00012
L0252  b        L0253
L0253  mov      x23, x0
L0254  bl       ext_00130
L0255  mov      x0, x23
L0256  bl       ext_00132
L0257  bl       ext_00133

; 100969  EntityVisualEventCache::Clear()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x889]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xa18]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0x9f0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xa28]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xa08]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xa10]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0x889]
L0025  ldr      x8, [x19, #0x18]
L0026  cbz      x8, L0054
L0027  adrp     x22, ext_00191
L0028  adrp     x23, ext_00191
L0029  adrp     x24, ext_00191
L0030  ldr      x22, [x22, #0x9f0]
L0031  ldr      x23, [x23, #0xa10]
L0032  ldr      x24, [x24, #0xa18]
L0033  mov      w20, wzr
L0034  ldr      w2, [x8, #0x18]
L0035  cmp      w20, w2
L0036  b.ge     L0055
L0037  ldr      x0, [x22]
L0038  bl       ext_00030
L0039  ldr      x8, [x19, #0x18]
L0040  cbz      x8, L0054
L0041  ldr      x2, [x23]
L0042  mov      x21, x0
L0043  mov      x0, x8
L0044  mov      w1, w20
L0045  bl       ext_00039
L0046  cbz      x21, L0054
L0047  ldr      x2, [x24]
L0048  mov      x1, x0
L0049  mov      x0, x21
L0050  bl       ext_00065
L0051  ldr      x8, [x19, #0x18]
L0052  add      w20, w20, #1
L0053  cbnz     x8, L0034
L0054  bl       ext_00011
L0055  ldr      w9, [x8, #0x1c]
L0056  cmp      w2, #1
L0057  add      w9, w9, #1
L0058  stp      wzr, w9, [x8, #0x18]
L0059  b.lt     L0068
L0060  ldr      x0, [x8, #0x10]
L0061  ldp      x19, x30, [sp, #0x30]
L0062  ldp      x21, x20, [sp, #0x20]
L0063  ldp      x23, x22, [sp, #0x10]
L0064  mov      w1, wzr
L0065  mov      x3, xzr
L0066  ldr      x24, [sp], #0x40
L0067  b        ext_00059
L0068  ldp      x19, x30, [sp, #0x30]
L0069  ldp      x21, x20, [sp, #0x20]
L0070  ldp      x23, x22, [sp, #0x10]
L0071  ldr      x24, [sp], #0x40
L0072  ret

; 100970  EntityVisualEventCache::HasEvent()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x88a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xa08]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x88a]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0019
L0013  ldr      w8, [x8, #0x18]
L0014  ldp      x19, x30, [sp, #0x10]
L0015  cmp      w8, #0
L0016  cset     w0, gt
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011

; 100971  EntityVisualEventCache::.cctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00003
L0005  adrp     x19, ext_00003
L0006  adrp     x20, ext_00191
L0007  ldrb     w8, [x21, #0x88b]
L0008  ldr      x22, [x22, #0xec0]
L0009  ldr      x19, [x19, #0xec8]
L0010  ldr      x20, [x20, #0xa40]
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_00003
L0013  ldr      x0, [x0, #0xec8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00003
L0016  ldr      x0, [x0, #0xec0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xa40]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0x88b]
L0023  ldr      x0, [x22]
L0024  bl       ext_00004
L0025  ldr      x1, [x19]
L0026  mov      x19, x0
L0027  bl       ext_00006
L0028  ldr      x8, [x20]
L0029  ldr      x8, [x8, #0xb8]
L0030  str      x19, [x8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  ldr      x22, [sp], #0x30
L0034  ret
