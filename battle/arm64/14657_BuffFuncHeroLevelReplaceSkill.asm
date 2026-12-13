; 98815  BuffFuncHeroLevelReplaceSkill::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd10]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0035
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xf48]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x9c8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xa58]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xa78]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xa80]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xa70]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0xd10]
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
L0060  adrp     x8, ext_00001
L0061  ldr      x8, [x8, #0xa70]
L0062  adrp     x20, ext_00001
L0063  ldr      x0, [x8]
L0064  ldr      x20, [x20, #0xa78]
L0065  bl       ext_00004
L0066  ldr      x2, [x20]
L0067  mov      w1, #5
L0068  mov      x20, x0
L0069  bl       ext_00044
L0070  ldr      x8, [x19, #0x18]
L0071  str      x20, [x19, #0x50]
L0072  cbz      x8, L0279
L0073  ldr      x20, [x8, #0x18]
L0074  cbz      x20, L0279
L0075  adrp     x8, ext_00001
L0076  ldr      x8, [x8, #0x698]
L0077  ldr      x0, [x8]
L0078  ldr      w8, [x0, #0xe0]
L0079  cbnz     w8, L0081
L0080  bl       ext_00016
L0081  ldr      w8, [x20, #0x18]
L0082  cbz      w8, L0280
L0083  add      x0, x20, #0x20
L0084  mov      x1, xzr
L0085  bl       FP::AsInt
L0086  ldr      x8, [x19, #0x18]
L0087  str      w0, [x19, #0x38]
L0088  cbz      x8, L0279
L0089  ldr      x8, [x8, #0x18]
L0090  cbz      x8, L0279
L0091  ldr      w9, [x8, #0x18]
L0092  cmp      w9, #1
L0093  b.ls     L0280
L0094  add      x0, x8, #0x28
L0095  mov      x1, xzr
L0096  bl       FP::AsInt
L0097  ldr      x8, [x19, #0x18]
L0098  str      w0, [x19, #0x3c]
L0099  cbz      x8, L0279
L0100  ldr      x8, [x8, #0x18]
L0101  cbz      x8, L0279
L0102  ldr      w9, [x8, #0x18]
L0103  cmp      w9, #2
L0104  b.ls     L0280
L0105  add      x0, x8, #0x30
L0106  mov      x1, xzr
L0107  bl       FP::AsInt
L0108  ldr      x8, [x19, #0x18]
L0109  str      w0, [x19, #0x40]
L0110  cbz      x8, L0279
L0111  ldr      x8, [x8, #0x18]
L0112  cbz      x8, L0279
L0113  ldr      w9, [x8, #0x18]
L0114  cmp      w9, #3
L0115  b.ls     L0280
L0116  add      x0, x8, #0x38
L0117  mov      x1, xzr
L0118  bl       FP::AsInt
L0119  ldr      x8, [x19, #0x18]
L0120  str      w0, [x19, #0x44]
L0121  cbz      x8, L0279
L0122  ldr      x8, [x8, #0x18]
L0123  cbz      x8, L0279
L0124  ldr      w9, [x8, #0x18]
L0125  cmp      w9, #4
L0126  b.ls     L0280
L0127  add      x0, x8, #0x40
L0128  mov      x1, xzr
L0129  bl       FP::AsInt
L0130  ldr      x8, [x19, #0x50]
L0131  str      w0, [x19, #0x48]
L0132  cbz      x8, L0279
L0133  adrp     x20, ext_00001
L0134  ldr      x20, [x20, #0xa58]
L0135  ldr      w11, [x8, #0x1c]
L0136  ldr      w1, [x19, #0x38]
L0137  ldr      x9, [x8, #0x10]
L0138  ldr      x10, [x20]
L0139  add      w11, w11, #1
L0140  str      w11, [x8, #0x1c]
L0141  cbz      x9, L0279
L0142  ldrsw    x11, [x8, #0x18]
L0143  ldr      w12, [x9, #0x18]
L0144  cmp      w11, w12
L0145  b.hs     L0151
L0146  add      w10, w11, #1
L0147  add      x9, x9, x11, lsl #2
L0148  str      w10, [x8, #0x18]
L0149  str      w1, [x9, #0x20]
L0150  b        L0158
L0151  ldr      x9, [x10, #0x20]
L0152  mov      x0, x8
L0153  ldr      x9, [x9, #0xc0]
L0154  ldr      x2, [x9, #0x70]
L0155  bl       ext_00037
L0156  ldr      x8, [x19, #0x50]
L0157  cbz      x8, L0279
L0158  ldr      w11, [x8, #0x1c]
L0159  ldr      w1, [x19, #0x3c]
L0160  ldr      x9, [x8, #0x10]
L0161  ldr      x10, [x20]
L0162  add      w11, w11, #1
L0163  str      w11, [x8, #0x1c]
L0164  cbz      x9, L0279
L0165  ldrsw    x11, [x8, #0x18]
L0166  ldr      w12, [x9, #0x18]
L0167  cmp      w11, w12
L0168  b.hs     L0174
L0169  add      w10, w11, #1
L0170  add      x9, x9, x11, lsl #2
L0171  str      w10, [x8, #0x18]
L0172  str      w1, [x9, #0x20]
L0173  b        L0181
L0174  ldr      x9, [x10, #0x20]
L0175  mov      x0, x8
L0176  ldr      x9, [x9, #0xc0]
L0177  ldr      x2, [x9, #0x70]
L0178  bl       ext_00037
L0179  ldr      x8, [x19, #0x50]
L0180  cbz      x8, L0279
L0181  ldr      w11, [x8, #0x1c]
L0182  ldr      w1, [x19, #0x40]
L0183  ldr      x9, [x8, #0x10]
L0184  ldr      x10, [x20]
L0185  add      w11, w11, #1
L0186  str      w11, [x8, #0x1c]
L0187  cbz      x9, L0279
L0188  ldrsw    x11, [x8, #0x18]
L0189  ldr      w12, [x9, #0x18]
L0190  cmp      w11, w12
L0191  b.hs     L0197
L0192  add      w10, w11, #1
L0193  add      x9, x9, x11, lsl #2
L0194  str      w10, [x8, #0x18]
L0195  str      w1, [x9, #0x20]
L0196  b        L0204
L0197  ldr      x9, [x10, #0x20]
L0198  mov      x0, x8
L0199  ldr      x9, [x9, #0xc0]
L0200  ldr      x2, [x9, #0x70]
L0201  bl       ext_00037
L0202  ldr      x8, [x19, #0x50]
L0203  cbz      x8, L0279
L0204  ldr      w11, [x8, #0x1c]
L0205  ldr      w1, [x19, #0x44]
L0206  ldr      x9, [x8, #0x10]
L0207  ldr      x10, [x20]
L0208  add      w11, w11, #1
L0209  str      w11, [x8, #0x1c]
L0210  cbz      x9, L0279
L0211  ldrsw    x11, [x8, #0x18]
L0212  ldr      w12, [x9, #0x18]
L0213  cmp      w11, w12
L0214  b.hs     L0220
L0215  add      w10, w11, #1
L0216  add      x9, x9, x11, lsl #2
L0217  str      w10, [x8, #0x18]
L0218  str      w1, [x9, #0x20]
L0219  b        L0227
L0220  ldr      x9, [x10, #0x20]
L0221  mov      x0, x8
L0222  ldr      x9, [x9, #0xc0]
L0223  ldr      x2, [x9, #0x70]
L0224  bl       ext_00037
L0225  ldr      x8, [x19, #0x50]
L0226  cbz      x8, L0279
L0227  ldr      w11, [x8, #0x1c]
L0228  ldr      w1, [x19, #0x48]
L0229  ldr      x9, [x8, #0x10]
L0230  ldr      x10, [x20]
L0231  add      w11, w11, #1
L0232  str      w11, [x8, #0x1c]
L0233  cbz      x9, L0279
L0234  ldrsw    x11, [x8, #0x18]
L0235  ldr      w12, [x9, #0x18]
L0236  cmp      w11, w12
L0237  b.hs     L0243
L0238  add      w10, w11, #1
L0239  add      x9, x9, x11, lsl #2
L0240  str      w10, [x8, #0x18]
L0241  str      w1, [x9, #0x20]
L0242  b        L0250
L0243  ldr      x9, [x10, #0x20]
L0244  mov      x0, x8
L0245  ldr      x9, [x9, #0xc0]
L0246  ldr      x2, [x9, #0x70]
L0247  bl       ext_00037
L0248  ldr      x8, [x19, #0x50]
L0249  cbz      x8, L0279
L0250  ldr      w8, [x8, #0x18]
L0251  mov      x0, x19
L0252  str      w8, [x19, #0x64]
L0253  bl       BuffFuncHeroLevelReplaceSkill::PlaySkill
L0254  ldr      x8, [x19, #0x20]
L0255  cbz      x8, L0279
L0256  adrp     x9, ext_00023
L0257  ldr      x9, [x9, #0x508]
L0258  adrp     x21, ext_00184
L0259  ldr      x20, [x8, #0x200]
L0260  ldr      x0, [x9]
L0261  ldr      x21, [x21, #0xf48]
L0262  bl       ext_00004
L0263  ldr      x2, [x21]
L0264  mov      x1, x19
L0265  mov      x3, xzr
L0266  mov      x21, x0
L0267  bl       ext_00199
L0268  cbz      x20, L0279
L0269  adrp     x8, ext_00184
L0270  ldr      x8, [x8, #0xa28]
L0271  ldr      x3, [x19, #0x20]
L0272  ldp      x19, x30, [sp, #0x10]
L0273  mov      w1, #9
L0274  ldr      x4, [x8]
L0275  mov      x0, x20
L0276  mov      x2, x21
L0277  ldp      x21, x20, [sp], #0x20
L0278  b        ext_00200
L0279  bl       ext_00011
L0280  bl       ext_00012

; 98816  BuffFuncHeroLevelReplaceSkill::PlaySkill()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd11]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa88]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd11]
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
L0027  adrp     x9, ext_00001
L0028  ldr      x9, [x9, #0xa88]
L0029  sub      w1, w8, #1
L0030  ldr      x2, [x9]
L0031  bl       ext_00038
L0032  ldr      w1, [x19, #0x60]
L0033  mov      w20, w0
L0034  cbz      w1, L0041
L0035  ldr      x8, [x19, #0x20]
L0036  cbz      x8, L0056
L0037  ldr      x0, [x8, #0x228]
L0038  cbz      x0, L0056
L0039  mov      x2, xzr
L0040  bl       SkillCaster::StopAttachSkill
L0041  ldr      x8, [x19, #0x20]
L0042  cbz      x8, L0056
L0043  ldr      x0, [x8, #0x228]
L0044  cbz      x0, L0056
L0045  mov      w3, #1
L0046  mov      w1, w20
L0047  mov      x2, xzr
L0048  mov      w4, wzr
L0049  mov      x5, xzr
L0050  mov      x6, xzr
L0051  bl       SkillCaster::PlaySkill
L0052  str      w20, [x19, #0x60]
L0053  ldp      x19, x30, [sp, #0x10]
L0054  ldr      x20, [sp], #0x20
L0055  ret
L0056  bl       ext_00011

; 98817  BuffFuncHeroLevelReplaceSkill::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd12]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xf48]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xd12]
L0017  ldr      w1, [x19, #0x60]
L0018  cbz      w1, L0025
L0019  ldr      x8, [x19, #0x20]
L0020  cbz      x8, L0025
L0021  ldr      x0, [x8, #0x228]
L0022  cbz      x0, L0049
L0023  mov      x2, xzr
L0024  bl       SkillCaster::StopAttachSkill
L0025  ldr      x8, [x19, #0x20]
L0026  cbz      x8, L0049
L0027  adrp     x9, ext_00023
L0028  ldr      x9, [x9, #0x508]
L0029  adrp     x21, ext_00184
L0030  ldr      x20, [x8, #0x200]
L0031  ldr      x0, [x9]
L0032  ldr      x21, [x21, #0xf48]
L0033  bl       ext_00004
L0034  ldr      x2, [x21]
L0035  mov      x1, x19
L0036  mov      x3, xzr
L0037  mov      x21, x0
L0038  bl       ext_00199
L0039  cbz      x20, L0049
L0040  adrp     x8, ext_00184
L0041  ldr      x8, [x8, #0xa38]
L0042  ldp      x19, x30, [sp, #0x10]
L0043  mov      w1, #9
L0044  mov      x0, x20
L0045  ldr      x3, [x8]
L0046  mov      x2, x21
L0047  ldp      x21, x20, [sp], #0x20
L0048  b        ext_00201
L0049  bl       ext_00011

; 98818  BuffFuncHeroLevelReplaceSkill::OnHeroLevelChange(heroLevel)
L0000  b        BuffFuncHeroLevelReplaceSkill::PlaySkill

; 98819  BuffFuncHeroLevelReplaceSkill::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
