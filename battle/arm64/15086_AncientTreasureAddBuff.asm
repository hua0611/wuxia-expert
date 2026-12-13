; 101630  AncientTreasureAddBuff::OnInit()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x9b6]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x9b6]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0105
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0105
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0106
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  str      w0, [x19, #0x20]
L0028  cbz      x8, L0105
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0105
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0106
L0034  add      x0, x8, #0x28
L0035  mov      x1, xzr
L0036  bl       FP::AsInt
L0037  ldr      x8, [x19, #0x18]
L0038  str      w0, [x19, #0x24]
L0039  cbz      x8, L0105
L0040  ldr      x8, [x8, #0x18]
L0041  cbz      x8, L0105
L0042  ldr      w9, [x8, #0x18]
L0043  cmp      w9, #2
L0044  b.ls     L0106
L0045  add      x0, x8, #0x30
L0046  mov      x1, xzr
L0047  bl       FP::AsInt
L0048  ldr      x8, [x19, #0x18]
L0049  str      w0, [x19, #0x28]
L0050  cbz      x8, L0105
L0051  ldr      x8, [x8, #0x18]
L0052  cbz      x8, L0105
L0053  ldr      w9, [x8, #0x18]
L0054  cmp      w9, #3
L0055  b.ls     L0106
L0056  add      x0, x8, #0x38
L0057  mov      x1, xzr
L0058  bl       FP::AsInt
L0059  ldr      x8, [x19, #0x18]
L0060  str      w0, [x19, #0x2c]
L0061  cbz      x8, L0105
L0062  ldr      x8, [x8, #0x18]
L0063  cbz      x8, L0105
L0064  ldr      w9, [x8, #0x18]
L0065  cmp      w9, #4
L0066  b.ls     L0106
L0067  add      x0, x8, #0x40
L0068  mov      x1, xzr
L0069  bl       FP::AsInt
L0070  ldr      x8, [x19, #0x18]
L0071  str      w0, [x19, #0x30]
L0072  cbz      x8, L0105
L0073  ldr      x8, [x8, #0x18]
L0074  cbz      x8, L0105
L0075  ldr      w9, [x8, #0x18]
L0076  cmp      w9, #5
L0077  b.ls     L0106
L0078  add      x0, x8, #0x48
L0079  mov      x1, xzr
L0080  bl       FP::AsInt
L0081  ldr      x8, [x19, #0x10]
L0082  str      w0, [x19, #0x34]
L0083  cbz      x8, L0105
L0084  ldr      x8, [x8, #0xd8]
L0085  cbz      x8, L0105
L0086  ldr      x1, [x8, #0x30]
L0087  mov      x0, x19
L0088  bl       AncientTreasureAddBuff::CheckAddBuff
L0089  ldr      x8, [x19, #0x10]
L0090  cbz      x8, L0105
L0091  ldr      x8, [x8, #0xd8]
L0092  cbz      x8, L0105
L0093  ldr      x1, [x8, #0x38]
L0094  mov      x0, x19
L0095  bl       AncientTreasureAddBuff::CheckAddBuff
L0096  ldr      x8, [x19, #0x10]
L0097  cbz      x8, L0105
L0098  ldr      x8, [x8, #0xd8]
L0099  cbz      x8, L0105
L0100  ldr      x1, [x8, #0x40]
L0101  mov      x0, x19
L0102  ldp      x19, x30, [sp, #0x10]
L0103  ldr      x20, [sp], #0x20
L0104  b        AncientTreasureAddBuff::CheckAddBuff
L0105  bl       ext_00011
L0106  bl       ext_00012

; 101631  AncientTreasureAddBuff::CheckAddBuff(heroDataList)
L0000  sub      sp, sp, #0xa0
L0001  stp      x28, x27, [sp, #0x40]
L0002  stp      x26, x25, [sp, #0x50]
L0003  stp      x24, x23, [sp, #0x60]
L0004  stp      x22, x21, [sp, #0x70]
L0005  stp      x20, x19, [sp, #0x80]
L0006  stp      x29, x30, [sp, #0x90]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0x9b7]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0041
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x4f8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0x558]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x500]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00194
L0022  ldr      x0, [x0, #0x1a0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x9d8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00023
L0028  ldr      x0, [x0, #0x538]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0x9e0]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00023
L0034  ldr      x0, [x0, #0x548]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00023
L0037  ldr      x0, [x0, #0x580]
L0038  bl       ext_00002
L0039  mov      w8, #1
L0040  strb     w8, [x21, #0x9b7]
L0041  strh     wzr, [sp, #0x1c]
L0042  strb     wzr, [sp, #0x1e]
L0043  strh     wzr, [sp, #0x18]
L0044  strb     wzr, [sp, #0x1a]
L0045  strh     wzr, [sp, #0x14]
L0046  strb     wzr, [sp, #0x16]
L0047  strh     wzr, [sp, #0x10]
L0048  strb     wzr, [sp, #0x12]
L0049  cbz      x19, L0355
L0050  ldr      w8, [x19, #0x18]
L0051  cmp      w8, #1
L0052  b.lt     L0347
L0053  adrp     x26, ext_00023
L0054  adrp     x27, ext_00202
L0055  ldr      x26, [x26, #0x548]
L0056  ldr      x27, [x27, #0x4f8]
L0057  add      x8, sp, #0x28
L0058  mov      w21, wzr
L0059  add      x29, x8, #0xd
L0060  add      x28, x8, #0x15
L0061  adrp     x8, ext_00001
L0062  ldr      x8, [x8, #0x9e0]
L0063  mov      x0, x19
L0064  mov      w1, w21
L0065  ldr      x2, [x8]
L0066  bl       ext_00039
L0067  cbz      x0, L0355
L0068  mov      x22, x0
L0069  ldr      x0, [x0, #0x88]
L0070  cbz      x0, L0355
L0071  mov      w23, wzr
L0072  mov      w25, wzr
L0073  ldr      w8, [x0, #0x18]
L0074  cmp      w23, w8
L0075  b.ge     L0095
L0076  ldr      x2, [x26]
L0077  mov      w1, w23
L0078  bl       ext_00193
L0079  ldr      x8, [x27]
L0080  mov      w24, w0
L0081  mov      x0, x8
L0082  bl       ext_00030
L0083  cbz      x0, L0355
L0084  mov      w1, w24
L0085  mov      x2, xzr
L0086  bl       AncientTreasureConfigMgr::GetGroupQuality
L0087  ldr      w9, [x20, #0x20]
L0088  mov      w8, w0
L0089  ldr      x0, [x22, #0x88]
L0090  add      w23, w23, #1
L0091  cmp      w8, w9
L0092  cinc     w25, w25, eq
L0093  cbnz     x0, L0073
L0094  b        L0355
L0095  ldr      w8, [x20, #0x24]
L0096  cmp      w8, #1
L0097  b.lt     L0347
L0098  sdiv     w24, w25, w8
L0099  cmp      w24, #1
L0100  b.lt     L0343
L0101  ldr      w8, [x20, #0x2c]
L0102  cmp      w8, #1
L0103  b.lt     L0222
L0104  ldr      w8, [x20, #0x28]
L0105  cmp      w8, #1
L0106  b.lt     L0222
L0107  strb     wzr, [sp, #0x1e]
L0108  adrp     x8, ext_00023
L0109  ldr      x8, [x8, #0x580]
L0110  strh     wzr, [sp, #0x1c]
L0111  strh     wzr, [sp, #0x18]
L0112  strb     wzr, [sp, #0x1a]
L0113  ldr      x0, [x8]
L0114  bl       ext_00004
L0115  adrp     x8, ext_00194
L0116  ldr      x8, [x8, #0x1a0]
L0117  mov      w1, #1
L0118  mov      x23, x0
L0119  ldr      x2, [x8]
L0120  bl       ext_00195
L0121  cbz      x23, L0355
L0122  adrp     x9, ext_00023
L0123  ldr      w1, [x20, #0x2c]
L0124  ldr      w10, [x23, #0x1c]
L0125  ldr      x8, [x23, #0x10]
L0126  ldr      x9, [x9, #0x558]
L0127  add      w10, w10, #1
L0128  ldr      x9, [x9]
L0129  str      w10, [x23, #0x1c]
L0130  cbz      x8, L0355
L0131  ldrsw    x10, [x23, #0x18]
L0132  ldr      w11, [x8, #0x18]
L0133  cmp      w10, w11
L0134  b.hs     L0140
L0135  add      w9, w10, #1
L0136  add      x8, x8, x10, lsl #2
L0137  str      w9, [x23, #0x18]
L0138  str      w1, [x8, #0x20]
L0139  b        L0145
L0140  ldr      x8, [x9, #0x20]
L0141  mov      x0, x23
L0142  ldr      x8, [x8, #0xc0]
L0143  ldr      x2, [x8, #0x70]
L0144  bl       ext_00088
L0145  ldr      x8, [x20, #0x10]
L0146  cbz      x8, L0355
L0147  ldr      x10, [x8, #0x58]
L0148  cbz      x10, L0355
L0149  ldr      w9, [x20, #0x28]
L0150  ldr      w8, [x22, #0x14]
L0151  ldr      x0, [x10, #0x58]
L0152  ldrh     w10, [sp, #0x1c]
L0153  ldrb     w11, [sp, #0x1e]
L0154  ldrh     w12, [sp, #0x18]
L0155  ldrb     w13, [sp, #0x1a]
L0156  strh     w10, [sp, #0xc]
L0157  strb     w11, [sp, #0xe]
L0158  strh     w12, [sp, #8]
L0159  strb     w13, [sp, #0xa]
L0160  cbz      x0, L0355
L0161  ldrh     w10, [sp, #0xc]
L0162  ldrb     w11, [sp, #0xe]
L0163  ldrh     w12, [sp, #8]
L0164  ldrb     w13, [sp, #0xa]
L0165  strh     w10, [sp, #0x24]
L0166  strb     w11, [sp, #0x26]
L0167  strh     w12, [sp, #0x20]
L0168  strb     w13, [sp, #0x22]
L0169  adrp     x11, ext_00202
L0170  ldr      w12, [x0, #0x1c]
L0171  ldr      x10, [x0, #0x10]
L0172  ldr      x11, [x11, #0x500]
L0173  add      w12, w12, #1
L0174  ldr      x11, [x11]
L0175  str      w12, [x0, #0x1c]
L0176  cbz      x10, L0355
L0177  ldrsw    x12, [x0, #0x18]
L0178  ldr      w13, [x10, #0x18]
L0179  mul      w9, w9, w24
L0180  cmp      w12, w13
L0181  b.hs     L0202
L0182  mov      w13, #0x18
L0183  add      w11, w12, #1
L0184  madd     x10, x12, x13, x10
L0185  str      w11, [x0, #0x18]
L0186  str      w9, [x10, #0x28]
L0187  mov      w9, #1
L0188  str      x23, [x10, #0x20]
L0189  strb     w9, [x10, #0x2c]
L0190  ldrb     w9, [sp, #0x26]
L0191  ldrh     w11, [sp, #0x24]
L0192  str      w8, [x10, #0x30]
L0193  mov      w8, #0xa
L0194  strb     w8, [x10, #0x34]
L0195  strb     w9, [x10, #0x2f]
L0196  sturh    w11, [x10, #0x2d]
L0197  ldrb     w8, [sp, #0x22]
L0198  ldrh     w9, [sp, #0x20]
L0199  strb     w8, [x10, #0x37]
L0200  sturh    w9, [x10, #0x35]
L0201  b        L0222
L0202  ldr      x10, [x11, #0x20]
L0203  mov      w11, #1
L0204  add      x1, sp, #0x28
L0205  ldr      x10, [x10, #0xc0]
L0206  ldr      x2, [x10, #0x70]
L0207  ldrb     w10, [sp, #0x26]
L0208  str      w9, [sp, #0x30]
L0209  ldrh     w9, [sp, #0x24]
L0210  str      x23, [sp, #0x28]
L0211  strb     w11, [sp, #0x34]
L0212  strb     w10, [x29, #2]
L0213  ldrb     w10, [sp, #0x22]
L0214  strh     w9, [x29]
L0215  ldrh     w9, [sp, #0x20]
L0216  str      w8, [sp, #0x38]
L0217  mov      w8, #0xa
L0218  strb     w8, [sp, #0x3c]
L0219  strb     w10, [x28, #2]
L0220  strh     w9, [x28]
L0221  bl       ext_00474
L0222  ldr      w8, [x20, #0x34]
L0223  cmp      w8, #1
L0224  b.lt     L0343
L0225  ldr      w8, [x20, #0x30]
L0226  cmp      w8, #1
L0227  b.lt     L0343
L0228  strb     wzr, [sp, #0x16]
L0229  adrp     x8, ext_00023
L0230  ldr      x8, [x8, #0x580]
L0231  strh     wzr, [sp, #0x14]
L0232  strh     wzr, [sp, #0x10]
L0233  strb     wzr, [sp, #0x12]
L0234  ldr      x0, [x8]
L0235  bl       ext_00004
L0236  adrp     x8, ext_00194
L0237  ldr      x8, [x8, #0x1a0]
L0238  mov      w1, #1
L0239  mov      x23, x0
L0240  ldr      x2, [x8]
L0241  bl       ext_00195
L0242  cbz      x23, L0355
L0243  adrp     x9, ext_00023
L0244  ldr      w1, [x20, #0x34]
L0245  ldr      w10, [x23, #0x1c]
L0246  ldr      x8, [x23, #0x10]
L0247  ldr      x9, [x9, #0x558]
L0248  add      w10, w10, #1
L0249  ldr      x9, [x9]
L0250  str      w10, [x23, #0x1c]
L0251  cbz      x8, L0355
L0252  ldrsw    x10, [x23, #0x18]
L0253  ldr      w11, [x8, #0x18]
L0254  cmp      w10, w11
L0255  b.hs     L0261
L0256  add      w9, w10, #1
L0257  add      x8, x8, x10, lsl #2
L0258  str      w9, [x23, #0x18]
L0259  str      w1, [x8, #0x20]
L0260  b        L0266
L0261  ldr      x8, [x9, #0x20]
L0262  mov      x0, x23
L0263  ldr      x8, [x8, #0xc0]
L0264  ldr      x2, [x8, #0x70]
L0265  bl       ext_00088
L0266  ldr      x8, [x20, #0x10]
L0267  cbz      x8, L0355
L0268  ldr      x10, [x8, #0x58]
L0269  cbz      x10, L0355
L0270  ldr      w9, [x20, #0x30]
L0271  ldr      w8, [x22, #0x14]
L0272  ldr      x0, [x10, #0x58]
L0273  ldrh     w10, [sp, #0x14]
L0274  ldrb     w11, [sp, #0x16]
L0275  ldrh     w12, [sp, #0x10]
L0276  ldrb     w13, [sp, #0x12]
L0277  strh     w10, [sp, #0xc]
L0278  strb     w11, [sp, #0xe]
L0279  strh     w12, [sp, #8]
L0280  strb     w13, [sp, #0xa]
L0281  cbz      x0, L0355
L0282  ldrh     w10, [sp, #0xc]
L0283  ldrb     w11, [sp, #0xe]
L0284  ldrh     w12, [sp, #8]
L0285  ldrb     w13, [sp, #0xa]
L0286  strh     w10, [sp, #0x24]
L0287  strb     w11, [sp, #0x26]
L0288  strh     w12, [sp, #0x20]
L0289  strb     w13, [sp, #0x22]
L0290  adrp     x11, ext_00202
L0291  ldr      w12, [x0, #0x1c]
L0292  ldr      x10, [x0, #0x10]
L0293  ldr      x11, [x11, #0x500]
L0294  add      w12, w12, #1
L0295  ldr      x11, [x11]
L0296  str      w12, [x0, #0x1c]
L0297  cbz      x10, L0355
L0298  ldrsw    x12, [x0, #0x18]
L0299  ldr      w13, [x10, #0x18]
L0300  mul      w9, w9, w24
L0301  cmp      w12, w13
L0302  b.hs     L0323
L0303  mov      w13, #0x18
L0304  add      w11, w12, #1
L0305  madd     x10, x12, x13, x10
L0306  str      w11, [x0, #0x18]
L0307  str      w9, [x10, #0x28]
L0308  mov      w9, #1
L0309  str      x23, [x10, #0x20]
L0310  strb     w9, [x10, #0x2c]
L0311  ldrb     w9, [sp, #0x26]
L0312  ldrh     w11, [sp, #0x24]
L0313  str      w8, [x10, #0x30]
L0314  mov      w8, #0xa
L0315  strb     w8, [x10, #0x34]
L0316  strb     w9, [x10, #0x2f]
L0317  sturh    w11, [x10, #0x2d]
L0318  ldrb     w8, [sp, #0x22]
L0319  ldrh     w9, [sp, #0x20]
L0320  strb     w8, [x10, #0x37]
L0321  sturh    w9, [x10, #0x35]
L0322  b        L0343
L0323  ldr      x10, [x11, #0x20]
L0324  mov      w11, #1
L0325  add      x1, sp, #0x28
L0326  ldr      x10, [x10, #0xc0]
L0327  ldr      x2, [x10, #0x70]
L0328  ldrb     w10, [sp, #0x26]
L0329  str      w9, [sp, #0x30]
L0330  ldrh     w9, [sp, #0x24]
L0331  str      x23, [sp, #0x28]
L0332  strb     w11, [sp, #0x34]
L0333  strb     w10, [x29, #2]
L0334  ldrb     w10, [sp, #0x22]
L0335  strh     w9, [x29]
L0336  ldrh     w9, [sp, #0x20]
L0337  str      w8, [sp, #0x38]
L0338  mov      w8, #0xa
L0339  strb     w8, [sp, #0x3c]
L0340  strb     w10, [x28, #2]
L0341  strh     w9, [x28]
L0342  bl       ext_00474
L0343  ldr      w8, [x19, #0x18]
L0344  add      w21, w21, #1
L0345  cmp      w21, w8
L0346  b.lt     L0061
L0347  ldp      x29, x30, [sp, #0x90]
L0348  ldp      x20, x19, [sp, #0x80]
L0349  ldp      x22, x21, [sp, #0x70]
L0350  ldp      x24, x23, [sp, #0x60]
L0351  ldp      x26, x25, [sp, #0x50]
L0352  ldp      x28, x27, [sp, #0x40]
L0353  add      sp, sp, #0xa0
L0354  ret
L0355  bl       ext_00011

; 101632  AncientTreasureAddBuff::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
