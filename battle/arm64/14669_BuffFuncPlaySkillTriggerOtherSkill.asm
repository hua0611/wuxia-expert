; 98861  BuffFuncPlaySkillTriggerOtherSkill::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd31]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00137
L0008  ldr      x0, [x0, #0x318]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x320]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xfc8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xa58]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xd31]
L0024  ldr      x8, [x19, #0x18]
L0025  cbz      x8, L0323
L0026  ldr      x21, [x8, #0x18]
L0027  cbz      x21, L0323
L0028  adrp     x20, ext_00001
L0029  ldr      x20, [x20, #0x698]
L0030  ldr      x0, [x20]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  ldr      w8, [x21, #0x18]
L0035  cbz      w8, L0324
L0036  add      x0, x21, #0x20
L0037  mov      x1, xzr
L0038  bl       FP::AsInt
L0039  ldr      x8, [x19, #0x18]
L0040  str      w0, [x19, #0x40]
L0041  cbz      x8, L0323
L0042  ldr      x8, [x8, #0x18]
L0043  cbz      x8, L0323
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w9, #1
L0046  b.ls     L0324
L0047  adrp     x21, ext_00001
L0048  ldr      x21, [x21, #0xa58]
L0049  add      x0, x8, #0x28
L0050  mov      x1, xzr
L0051  bl       FP::AsInt
L0052  cbz      w0, L0075
L0053  mov      w1, w0
L0054  ldr      x0, [x19, #0x38]
L0055  cbz      x0, L0323
L0056  ldr      w10, [x0, #0x1c]
L0057  ldr      x8, [x0, #0x10]
L0058  ldr      x9, [x21]
L0059  add      w10, w10, #1
L0060  str      w10, [x0, #0x1c]
L0061  cbz      x8, L0323
L0062  ldrsw    x10, [x0, #0x18]
L0063  ldr      w11, [x8, #0x18]
L0064  cmp      w10, w11
L0065  b.hs     L0071
L0066  add      w9, w10, #1
L0067  add      x8, x8, x10, lsl #2
L0068  str      w9, [x0, #0x18]
L0069  str      w1, [x8, #0x20]
L0070  b        L0075
L0071  ldr      x8, [x9, #0x20]
L0072  ldr      x8, [x8, #0xc0]
L0073  ldr      x2, [x8, #0x70]
L0074  bl       ext_00037
L0075  ldr      x8, [x19, #0x18]
L0076  cbz      x8, L0323
L0077  ldr      x22, [x8, #0x18]
L0078  cbz      x22, L0323
L0079  ldr      x0, [x20]
L0080  ldr      w8, [x0, #0xe0]
L0081  cbnz     w8, L0083
L0082  bl       ext_00016
L0083  ldr      w8, [x22, #0x18]
L0084  cmp      w8, #2
L0085  b.ls     L0324
L0086  add      x0, x22, #0x30
L0087  mov      x1, xzr
L0088  bl       FP::AsInt
L0089  cbz      w0, L0112
L0090  mov      w1, w0
L0091  ldr      x0, [x19, #0x38]
L0092  cbz      x0, L0323
L0093  ldr      w10, [x0, #0x1c]
L0094  ldr      x8, [x0, #0x10]
L0095  ldr      x9, [x21]
L0096  add      w10, w10, #1
L0097  str      w10, [x0, #0x1c]
L0098  cbz      x8, L0323
L0099  ldrsw    x10, [x0, #0x18]
L0100  ldr      w11, [x8, #0x18]
L0101  cmp      w10, w11
L0102  b.hs     L0108
L0103  add      w9, w10, #1
L0104  add      x8, x8, x10, lsl #2
L0105  str      w9, [x0, #0x18]
L0106  str      w1, [x8, #0x20]
L0107  b        L0112
L0108  ldr      x8, [x9, #0x20]
L0109  ldr      x8, [x8, #0xc0]
L0110  ldr      x2, [x8, #0x70]
L0111  bl       ext_00037
L0112  ldr      x8, [x19, #0x18]
L0113  cbz      x8, L0323
L0114  ldr      x22, [x8, #0x18]
L0115  cbz      x22, L0323
L0116  ldr      x0, [x20]
L0117  ldr      w8, [x0, #0xe0]
L0118  cbnz     w8, L0120
L0119  bl       ext_00016
L0120  ldr      w8, [x22, #0x18]
L0121  cmp      w8, #3
L0122  b.ls     L0324
L0123  add      x0, x22, #0x38
L0124  mov      x1, xzr
L0125  bl       FP::AsInt
L0126  cbz      w0, L0149
L0127  mov      w1, w0
L0128  ldr      x0, [x19, #0x38]
L0129  cbz      x0, L0323
L0130  ldr      w10, [x0, #0x1c]
L0131  ldr      x8, [x0, #0x10]
L0132  ldr      x9, [x21]
L0133  add      w10, w10, #1
L0134  str      w10, [x0, #0x1c]
L0135  cbz      x8, L0323
L0136  ldrsw    x10, [x0, #0x18]
L0137  ldr      w11, [x8, #0x18]
L0138  cmp      w10, w11
L0139  b.hs     L0145
L0140  add      w9, w10, #1
L0141  add      x8, x8, x10, lsl #2
L0142  str      w9, [x0, #0x18]
L0143  str      w1, [x8, #0x20]
L0144  b        L0149
L0145  ldr      x8, [x9, #0x20]
L0146  ldr      x8, [x8, #0xc0]
L0147  ldr      x2, [x8, #0x70]
L0148  bl       ext_00037
L0149  ldr      x8, [x19, #0x18]
L0150  cbz      x8, L0323
L0151  ldr      x22, [x8, #0x18]
L0152  cbz      x22, L0323
L0153  ldr      x0, [x20]
L0154  ldr      w8, [x0, #0xe0]
L0155  cbnz     w8, L0157
L0156  bl       ext_00016
L0157  ldr      w8, [x22, #0x18]
L0158  cmp      w8, #4
L0159  b.ls     L0324
L0160  add      x0, x22, #0x40
L0161  mov      x1, xzr
L0162  bl       FP::AsInt
L0163  cbz      w0, L0186
L0164  mov      w1, w0
L0165  ldr      x0, [x19, #0x38]
L0166  cbz      x0, L0323
L0167  ldr      w10, [x0, #0x1c]
L0168  ldr      x8, [x0, #0x10]
L0169  ldr      x9, [x21]
L0170  add      w10, w10, #1
L0171  str      w10, [x0, #0x1c]
L0172  cbz      x8, L0323
L0173  ldrsw    x10, [x0, #0x18]
L0174  ldr      w11, [x8, #0x18]
L0175  cmp      w10, w11
L0176  b.hs     L0182
L0177  add      w9, w10, #1
L0178  add      x8, x8, x10, lsl #2
L0179  str      w9, [x0, #0x18]
L0180  str      w1, [x8, #0x20]
L0181  b        L0186
L0182  ldr      x8, [x9, #0x20]
L0183  ldr      x8, [x8, #0xc0]
L0184  ldr      x2, [x8, #0x70]
L0185  bl       ext_00037
L0186  ldr      x8, [x19, #0x18]
L0187  cbz      x8, L0323
L0188  ldr      x22, [x8, #0x18]
L0189  cbz      x22, L0323
L0190  ldr      x0, [x20]
L0191  ldr      w8, [x0, #0xe0]
L0192  cbnz     w8, L0194
L0193  bl       ext_00016
L0194  ldr      w8, [x22, #0x18]
L0195  cmp      w8, #5
L0196  b.ls     L0324
L0197  add      x0, x22, #0x48
L0198  mov      x1, xzr
L0199  bl       FP::AsInt
L0200  cbz      w0, L0223
L0201  mov      w1, w0
L0202  ldr      x0, [x19, #0x38]
L0203  cbz      x0, L0323
L0204  ldr      w10, [x0, #0x1c]
L0205  ldr      x8, [x0, #0x10]
L0206  ldr      x9, [x21]
L0207  add      w10, w10, #1
L0208  str      w10, [x0, #0x1c]
L0209  cbz      x8, L0323
L0210  ldrsw    x10, [x0, #0x18]
L0211  ldr      w11, [x8, #0x18]
L0212  cmp      w10, w11
L0213  b.hs     L0219
L0214  add      w9, w10, #1
L0215  add      x8, x8, x10, lsl #2
L0216  str      w9, [x0, #0x18]
L0217  str      w1, [x8, #0x20]
L0218  b        L0223
L0219  ldr      x8, [x9, #0x20]
L0220  ldr      x8, [x8, #0xc0]
L0221  ldr      x2, [x8, #0x70]
L0222  bl       ext_00037
L0223  ldr      x8, [x19, #0x18]
L0224  cbz      x8, L0323
L0225  ldr      x22, [x8, #0x18]
L0226  cbz      x22, L0323
L0227  ldr      x0, [x20]
L0228  ldr      w8, [x0, #0xe0]
L0229  cbnz     w8, L0231
L0230  bl       ext_00016
L0231  ldr      w8, [x22, #0x18]
L0232  cmp      w8, #6
L0233  b.ls     L0324
L0234  add      x0, x22, #0x50
L0235  mov      x1, xzr
L0236  bl       FP::AsInt
L0237  cbz      w0, L0260
L0238  mov      w1, w0
L0239  ldr      x0, [x19, #0x38]
L0240  cbz      x0, L0323
L0241  ldr      w10, [x0, #0x1c]
L0242  ldr      x8, [x0, #0x10]
L0243  ldr      x9, [x21]
L0244  add      w10, w10, #1
L0245  str      w10, [x0, #0x1c]
L0246  cbz      x8, L0323
L0247  ldrsw    x10, [x0, #0x18]
L0248  ldr      w11, [x8, #0x18]
L0249  cmp      w10, w11
L0250  b.hs     L0256
L0251  add      w9, w10, #1
L0252  add      x8, x8, x10, lsl #2
L0253  str      w9, [x0, #0x18]
L0254  str      w1, [x8, #0x20]
L0255  b        L0260
L0256  ldr      x8, [x9, #0x20]
L0257  ldr      x8, [x8, #0xc0]
L0258  ldr      x2, [x8, #0x70]
L0259  bl       ext_00037
L0260  ldr      x8, [x19, #0x18]
L0261  cbz      x8, L0323
L0262  ldr      x22, [x8, #0x18]
L0263  cbz      x22, L0323
L0264  ldr      x0, [x20]
L0265  ldr      w8, [x0, #0xe0]
L0266  cbnz     w8, L0268
L0267  bl       ext_00016
L0268  ldr      w8, [x22, #0x18]
L0269  cmp      w8, #7
L0270  b.ls     L0324
L0271  add      x0, x22, #0x58
L0272  mov      x1, xzr
L0273  bl       FP::AsInt
L0274  cbz      w0, L0297
L0275  mov      w1, w0
L0276  ldr      x0, [x19, #0x38]
L0277  cbz      x0, L0323
L0278  ldr      w10, [x0, #0x1c]
L0279  ldr      x8, [x0, #0x10]
L0280  ldr      x9, [x21]
L0281  add      w10, w10, #1
L0282  str      w10, [x0, #0x1c]
L0283  cbz      x8, L0323
L0284  ldrsw    x10, [x0, #0x18]
L0285  ldr      w11, [x8, #0x18]
L0286  cmp      w10, w11
L0287  b.hs     L0293
L0288  add      w9, w10, #1
L0289  add      x8, x8, x10, lsl #2
L0290  str      w9, [x0, #0x18]
L0291  str      w1, [x8, #0x20]
L0292  b        L0297
L0293  ldr      x8, [x9, #0x20]
L0294  ldr      x8, [x8, #0xc0]
L0295  ldr      x2, [x8, #0x70]
L0296  bl       ext_00037
L0297  ldr      x8, [x19, #0x20]
L0298  cbz      x8, L0323
L0299  adrp     x9, ext_00137
L0300  ldr      x9, [x9, #0x318]
L0301  adrp     x21, ext_00184
L0302  ldr      x20, [x8, #0x200]
L0303  ldr      x0, [x9]
L0304  ldr      x21, [x21, #0xfc8]
L0305  bl       ext_00004
L0306  ldr      x2, [x21]
L0307  mov      x1, x19
L0308  mov      x3, xzr
L0309  mov      x21, x0
L0310  bl       ext_00177
L0311  cbz      x20, L0323
L0312  adrp     x8, ext_00137
L0313  ldr      x8, [x8, #0x320]
L0314  mov      x0, x20
L0315  mov      x2, x21
L0316  mov      x3, x19
L0317  ldr      x4, [x8]
L0318  ldp      x19, x30, [sp, #0x20]
L0319  ldp      x21, x20, [sp, #0x10]
L0320  mov      w1, #0xe
L0321  ldr      x22, [sp], #0x30
L0322  b        ext_00178
L0323  bl       ext_00011
L0324  bl       ext_00012

; 98862  BuffFuncPlaySkillTriggerOtherSkill::OnPlaySkill(skillId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xd32]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x458]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xd32]
L0012  ldr      x0, [x19, #0x38]
L0013  cbz      x0, L0043
L0014  adrp     x8, ext_00202
L0015  ldr      x8, [x8, #0x458]
L0016  mov      w1, w20
L0017  ldr      x2, [x8]
L0018  bl       ext_00237
L0019  tbz      w0, #0, L0040
L0020  ldr      x8, [x19, #0x20]
L0021  cbz      x8, L0043
L0022  ldr      x0, [x8, #0x228]
L0023  cbz      x0, L0043
L0024  ldr      w1, [x19, #0x40]
L0025  mov      x2, xzr
L0026  bl       SkillCaster::StopAttachSkill
L0027  ldr      x8, [x19, #0x20]
L0028  cbz      x8, L0043
L0029  ldr      x0, [x8, #0x228]
L0030  cbz      x0, L0043
L0031  ldr      w1, [x19, #0x40]
L0032  ldp      x19, x30, [sp, #0x10]
L0033  mov      w3, #1
L0034  mov      x2, xzr
L0035  mov      w4, wzr
L0036  mov      x5, xzr
L0037  mov      x6, xzr
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        SkillCaster::PlaySkill
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldp      x21, x20, [sp], #0x20
L0042  ret
L0043  bl       ext_00011

; 98863  BuffFuncPlaySkillTriggerOtherSkill::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd33]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x318]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x338]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xfc8]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xd33]
L0017  mov      x0, x19
L0018  mov      x1, xzr
L0019  bl       BuffBaseFunc::OnDestroy
L0020  ldr      x8, [x19, #0x20]
L0021  cbz      x8, L0044
L0022  adrp     x9, ext_00137
L0023  ldr      x9, [x9, #0x318]
L0024  adrp     x21, ext_00184
L0025  ldr      x20, [x8, #0x200]
L0026  ldr      x0, [x9]
L0027  ldr      x21, [x21, #0xfc8]
L0028  bl       ext_00004
L0029  ldr      x2, [x21]
L0030  mov      x1, x19
L0031  mov      x3, xzr
L0032  mov      x21, x0
L0033  bl       ext_00177
L0034  cbz      x20, L0044
L0035  adrp     x8, ext_00137
L0036  ldr      x8, [x8, #0x338]
L0037  ldp      x19, x30, [sp, #0x10]
L0038  mov      w1, #0xe
L0039  mov      x0, x20
L0040  ldr      x3, [x8]
L0041  mov      x2, x21
L0042  ldp      x21, x20, [sp], #0x20
L0043  b        ext_00179
L0044  bl       ext_00011

; 98864  BuffFuncPlaySkillTriggerOtherSkill::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x20, ext_00001
L0006  ldrb     w8, [x21, #0xd34]
L0007  ldr      x22, [x22, #0xa70]
L0008  ldr      x20, [x20, #0xa78]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa78]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa70]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xd34]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x20]
L0022  mov      w1, #7
L0023  mov      x20, x0
L0024  bl       ext_00044
L0025  str      x20, [x19, #0x38]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  mov      x1, xzr
L0030  ldr      x22, [sp], #0x30
L0031  b        BuffBaseFunc::.ctor
