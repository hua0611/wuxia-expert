; 98810  HeroLevelReplaceBuff::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd0d]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0035
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x9c8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0xf40]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00023
L0022  ldr      x0, [x0, #0x558]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00194
L0025  ldr      x0, [x0, #0x1a0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00023
L0028  ldr      x0, [x0, #0x538]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00023
L0031  ldr      x0, [x0, #0x580]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0xd0d]
L0035  ldr      x8, [x19, #0x20]
L0036  cbz      x8, L0045
L0037  adrp     x9, ext_00001
L0038  ldr      x9, [x9, #0x9c8]
L0039  ldr      x10, [x8]
L0040  ldr      x9, [x9]
L0041  ldrb     w12, [x10, #0x130]
L0042  ldrb     w11, [x9, #0x130]
L0043  cmp      w12, w11
L0044  b.hs     L0047
L0045  mov      x0, xzr
L0046  b        L0052
L0047  ldr      x10, [x10, #0xc8]
L0048  add      x10, x10, x11, lsl #3
L0049  ldur     x10, [x10, #-8]
L0050  cmp      x10, x9
L0051  csel     x0, x8, xzr, eq
L0052  mov      x1, xzr
L0053  mov      x2, xzr
L0054  str      x0, [x19, #0x58]
L0055  bl       ActorEntity::op_Equality
L0056  tbz      w0, #0, L0060
L0057  ldp      x19, x30, [sp, #0x10]
L0058  ldp      x21, x20, [sp], #0x20
L0059  ret
L0060  adrp     x8, ext_00023
L0061  ldr      x8, [x8, #0x580]
L0062  adrp     x20, ext_00194
L0063  ldr      x0, [x8]
L0064  ldr      x20, [x20, #0x1a0]
L0065  bl       ext_00004
L0066  ldr      x2, [x20]
L0067  mov      w1, #6
L0068  mov      x20, x0
L0069  bl       ext_00195
L0070  ldr      x8, [x19, #0x18]
L0071  str      x20, [x19, #0x50]
L0072  cbz      x8, L0313
L0073  ldr      x20, [x8, #0x18]
L0074  cbz      x20, L0313
L0075  adrp     x8, ext_00001
L0076  ldr      x8, [x8, #0x698]
L0077  ldr      x0, [x8]
L0078  ldr      w8, [x0, #0xe0]
L0079  cbnz     w8, L0081
L0080  bl       ext_00016
L0081  ldr      w8, [x20, #0x18]
L0082  cbz      w8, L0314
L0083  add      x0, x20, #0x20
L0084  mov      x1, xzr
L0085  bl       FP::AsInt
L0086  ldr      x8, [x19, #0x18]
L0087  str      w0, [x19, #0x38]
L0088  cbz      x8, L0313
L0089  ldr      x8, [x8, #0x18]
L0090  cbz      x8, L0313
L0091  ldr      w9, [x8, #0x18]
L0092  cmp      w9, #1
L0093  b.ls     L0314
L0094  add      x0, x8, #0x28
L0095  mov      x1, xzr
L0096  bl       FP::AsInt
L0097  ldr      x8, [x19, #0x18]
L0098  str      w0, [x19, #0x3c]
L0099  cbz      x8, L0313
L0100  ldr      x8, [x8, #0x18]
L0101  cbz      x8, L0313
L0102  ldr      w9, [x8, #0x18]
L0103  cmp      w9, #2
L0104  b.ls     L0314
L0105  add      x0, x8, #0x30
L0106  mov      x1, xzr
L0107  bl       FP::AsInt
L0108  ldr      x8, [x19, #0x18]
L0109  str      w0, [x19, #0x40]
L0110  cbz      x8, L0313
L0111  ldr      x8, [x8, #0x18]
L0112  cbz      x8, L0313
L0113  ldr      w9, [x8, #0x18]
L0114  cmp      w9, #3
L0115  b.ls     L0314
L0116  add      x0, x8, #0x38
L0117  mov      x1, xzr
L0118  bl       FP::AsInt
L0119  ldr      x8, [x19, #0x18]
L0120  str      w0, [x19, #0x44]
L0121  cbz      x8, L0313
L0122  ldr      x8, [x8, #0x18]
L0123  cbz      x8, L0313
L0124  ldr      w9, [x8, #0x18]
L0125  cmp      w9, #4
L0126  b.ls     L0314
L0127  add      x0, x8, #0x40
L0128  mov      x1, xzr
L0129  bl       FP::AsInt
L0130  ldr      x8, [x19, #0x18]
L0131  str      w0, [x19, #0x48]
L0132  cbz      x8, L0313
L0133  ldr      x8, [x8, #0x18]
L0134  cbz      x8, L0313
L0135  ldr      w9, [x8, #0x18]
L0136  cmp      w9, #5
L0137  b.ls     L0314
L0138  add      x0, x8, #0x48
L0139  mov      x1, xzr
L0140  bl       FP::AsInt
L0141  ldr      x8, [x19, #0x50]
L0142  str      w0, [x19, #0x4c]
L0143  cbz      x8, L0313
L0144  adrp     x20, ext_00023
L0145  ldr      x20, [x20, #0x558]
L0146  ldr      w11, [x8, #0x1c]
L0147  ldr      w1, [x19, #0x38]
L0148  ldr      x9, [x8, #0x10]
L0149  ldr      x10, [x20]
L0150  add      w11, w11, #1
L0151  str      w11, [x8, #0x1c]
L0152  cbz      x9, L0313
L0153  ldrsw    x11, [x8, #0x18]
L0154  ldr      w12, [x9, #0x18]
L0155  cmp      w11, w12
L0156  b.hs     L0162
L0157  add      w10, w11, #1
L0158  add      x9, x9, x11, lsl #2
L0159  str      w10, [x8, #0x18]
L0160  str      w1, [x9, #0x20]
L0161  b        L0169
L0162  ldr      x9, [x10, #0x20]
L0163  mov      x0, x8
L0164  ldr      x9, [x9, #0xc0]
L0165  ldr      x2, [x9, #0x70]
L0166  bl       ext_00088
L0167  ldr      x8, [x19, #0x50]
L0168  cbz      x8, L0313
L0169  ldr      w11, [x8, #0x1c]
L0170  ldr      w1, [x19, #0x3c]
L0171  ldr      x9, [x8, #0x10]
L0172  ldr      x10, [x20]
L0173  add      w11, w11, #1
L0174  str      w11, [x8, #0x1c]
L0175  cbz      x9, L0313
L0176  ldrsw    x11, [x8, #0x18]
L0177  ldr      w12, [x9, #0x18]
L0178  cmp      w11, w12
L0179  b.hs     L0185
L0180  add      w10, w11, #1
L0181  add      x9, x9, x11, lsl #2
L0182  str      w10, [x8, #0x18]
L0183  str      w1, [x9, #0x20]
L0184  b        L0192
L0185  ldr      x9, [x10, #0x20]
L0186  mov      x0, x8
L0187  ldr      x9, [x9, #0xc0]
L0188  ldr      x2, [x9, #0x70]
L0189  bl       ext_00088
L0190  ldr      x8, [x19, #0x50]
L0191  cbz      x8, L0313
L0192  ldr      w11, [x8, #0x1c]
L0193  ldr      w1, [x19, #0x40]
L0194  ldr      x9, [x8, #0x10]
L0195  ldr      x10, [x20]
L0196  add      w11, w11, #1
L0197  str      w11, [x8, #0x1c]
L0198  cbz      x9, L0313
L0199  ldrsw    x11, [x8, #0x18]
L0200  ldr      w12, [x9, #0x18]
L0201  cmp      w11, w12
L0202  b.hs     L0208
L0203  add      w10, w11, #1
L0204  add      x9, x9, x11, lsl #2
L0205  str      w10, [x8, #0x18]
L0206  str      w1, [x9, #0x20]
L0207  b        L0215
L0208  ldr      x9, [x10, #0x20]
L0209  mov      x0, x8
L0210  ldr      x9, [x9, #0xc0]
L0211  ldr      x2, [x9, #0x70]
L0212  bl       ext_00088
L0213  ldr      x8, [x19, #0x50]
L0214  cbz      x8, L0313
L0215  ldr      w11, [x8, #0x1c]
L0216  ldr      w1, [x19, #0x44]
L0217  ldr      x9, [x8, #0x10]
L0218  ldr      x10, [x20]
L0219  add      w11, w11, #1
L0220  str      w11, [x8, #0x1c]
L0221  cbz      x9, L0313
L0222  ldrsw    x11, [x8, #0x18]
L0223  ldr      w12, [x9, #0x18]
L0224  cmp      w11, w12
L0225  b.hs     L0231
L0226  add      w10, w11, #1
L0227  add      x9, x9, x11, lsl #2
L0228  str      w10, [x8, #0x18]
L0229  str      w1, [x9, #0x20]
L0230  b        L0238
L0231  ldr      x9, [x10, #0x20]
L0232  mov      x0, x8
L0233  ldr      x9, [x9, #0xc0]
L0234  ldr      x2, [x9, #0x70]
L0235  bl       ext_00088
L0236  ldr      x8, [x19, #0x50]
L0237  cbz      x8, L0313
L0238  ldr      w11, [x8, #0x1c]
L0239  ldr      w1, [x19, #0x48]
L0240  ldr      x9, [x8, #0x10]
L0241  ldr      x10, [x20]
L0242  add      w11, w11, #1
L0243  str      w11, [x8, #0x1c]
L0244  cbz      x9, L0313
L0245  ldrsw    x11, [x8, #0x18]
L0246  ldr      w12, [x9, #0x18]
L0247  cmp      w11, w12
L0248  b.hs     L0254
L0249  add      w10, w11, #1
L0250  add      x9, x9, x11, lsl #2
L0251  str      w10, [x8, #0x18]
L0252  str      w1, [x9, #0x20]
L0253  b        L0261
L0254  ldr      x9, [x10, #0x20]
L0255  mov      x0, x8
L0256  ldr      x9, [x9, #0xc0]
L0257  ldr      x2, [x9, #0x70]
L0258  bl       ext_00088
L0259  ldr      x8, [x19, #0x50]
L0260  cbz      x8, L0313
L0261  ldr      w11, [x8, #0x1c]
L0262  ldr      w1, [x19, #0x4c]
L0263  ldr      x9, [x8, #0x10]
L0264  ldr      x10, [x20]
L0265  add      w11, w11, #1
L0266  str      w11, [x8, #0x1c]
L0267  cbz      x9, L0313
L0268  ldrsw    x11, [x8, #0x18]
L0269  ldr      w12, [x9, #0x18]
L0270  cmp      w11, w12
L0271  b.hs     L0277
L0272  add      w10, w11, #1
L0273  add      x9, x9, x11, lsl #2
L0274  str      w10, [x8, #0x18]
L0275  str      w1, [x9, #0x20]
L0276  b        L0284
L0277  ldr      x9, [x10, #0x20]
L0278  mov      x0, x8
L0279  ldr      x9, [x9, #0xc0]
L0280  ldr      x2, [x9, #0x70]
L0281  bl       ext_00088
L0282  ldr      x8, [x19, #0x50]
L0283  cbz      x8, L0313
L0284  ldr      w8, [x8, #0x18]
L0285  mov      x0, x19
L0286  str      w8, [x19, #0x64]
L0287  bl       HeroLevelReplaceBuff::ReplaceBuff
L0288  ldr      x8, [x19, #0x20]
L0289  cbz      x8, L0313
L0290  adrp     x9, ext_00023
L0291  ldr      x9, [x9, #0x508]
L0292  adrp     x21, ext_00184
L0293  ldr      x20, [x8, #0x200]
L0294  ldr      x0, [x9]
L0295  ldr      x21, [x21, #0xf40]
L0296  bl       ext_00004
L0297  ldr      x2, [x21]
L0298  mov      x1, x19
L0299  mov      x3, xzr
L0300  mov      x21, x0
L0301  bl       ext_00199
L0302  cbz      x20, L0313
L0303  adrp     x8, ext_00184
L0304  ldr      x8, [x8, #0xa28]
L0305  ldr      x3, [x19, #0x20]
L0306  ldp      x19, x30, [sp, #0x10]
L0307  mov      w1, #9
L0308  ldr      x4, [x8]
L0309  mov      x0, x20
L0310  mov      x2, x21
L0311  ldp      x21, x20, [sp], #0x20
L0312  b        ext_00200
L0313  bl       ext_00011
L0314  bl       ext_00012

; 98811  HeroLevelReplaceBuff::ReplaceBuff()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd0e]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x548]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd0e]
L0011  ldr      x0, [x19, #0x58]
L0012  mov      x1, xzr
L0013  mov      x2, xzr
L0014  bl       ActorEntity::op_Equality
L0015  tbnz     w0, #0, L0053
L0016  ldr      x8, [x19, #0x58]
L0017  cbz      x8, L0056
L0018  ldr      w8, [x8, #0x29c]
L0019  ldr      w9, [x19, #0x64]
L0020  ldr      x0, [x19, #0x50]
L0021  cmp      w8, w9
L0022  b.ge     L0025
L0023  cbnz     x0, L0027
L0024  b        L0056
L0025  mov      w8, w9
L0026  cbz      x0, L0056
L0027  adrp     x9, ext_00023
L0028  ldr      x9, [x9, #0x548]
L0029  sub      w1, w8, #1
L0030  ldr      x2, [x9]
L0031  bl       ext_00193
L0032  ldr      w1, [x19, #0x60]
L0033  mov      w20, w0
L0034  cbz      w1, L0041
L0035  ldr      x8, [x19, #0x20]
L0036  cbz      x8, L0056
L0037  ldr      x0, [x8, #0xa0]
L0038  cbz      x0, L0056
L0039  mov      x2, xzr
L0040  bl       BuffManger::RmvBuffStack
L0041  ldr      x2, [x19, #0x20]
L0042  cbz      x2, L0056
L0043  ldr      x0, [x2, #0xa0]
L0044  cbz      x0, L0056
L0045  mov      w1, w20
L0046  mov      w3, wzr
L0047  mov      w4, wzr
L0048  mov      w5, wzr
L0049  mov      w6, wzr
L0050  mov      x7, xzr
L0051  bl       BuffManger::AddBuff
L0052  str      w20, [x19, #0x60]
L0053  ldp      x19, x30, [sp, #0x10]
L0054  ldr      x20, [sp], #0x20
L0055  ret
L0056  bl       ext_00011

; 98812  HeroLevelReplaceBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd0f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xf40]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xd0f]
L0017  ldr      w1, [x19, #0x60]
L0018  cbz      w1, L0026
L0019  ldr      x8, [x19, #0x20]
L0020  cbz      x8, L0025
L0021  ldr      x0, [x8, #0xa0]
L0022  cbz      x0, L0050
L0023  mov      x2, xzr
L0024  bl       BuffManger::RmvBuffStack
L0025  str      wzr, [x19, #0x60]
L0026  ldr      x8, [x19, #0x20]
L0027  cbz      x8, L0050
L0028  adrp     x9, ext_00023
L0029  ldr      x9, [x9, #0x508]
L0030  adrp     x21, ext_00184
L0031  ldr      x20, [x8, #0x200]
L0032  ldr      x0, [x9]
L0033  ldr      x21, [x21, #0xf40]
L0034  bl       ext_00004
L0035  ldr      x2, [x21]
L0036  mov      x1, x19
L0037  mov      x3, xzr
L0038  mov      x21, x0
L0039  bl       ext_00199
L0040  cbz      x20, L0050
L0041  adrp     x8, ext_00184
L0042  ldr      x8, [x8, #0xa38]
L0043  ldp      x19, x30, [sp, #0x10]
L0044  mov      w1, #9
L0045  mov      x0, x20
L0046  ldr      x3, [x8]
L0047  mov      x2, x21
L0048  ldp      x21, x20, [sp], #0x20
L0049  b        ext_00201
L0050  bl       ext_00011

; 98813  HeroLevelReplaceBuff::OnHeroCompositeGradeChange(heroLevel)
L0000  b        HeroLevelReplaceBuff::ReplaceBuff

; 98814  HeroLevelReplaceBuff::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
