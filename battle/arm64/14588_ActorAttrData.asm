; 98408  ActorAttrData::get_AtkSpeed()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xc2a]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xaa0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xc2a]
L0016  ldr      x0, [x20]
L0017  adrp     x21, ext_00001
L0018  ldr      x19, [x19, #0x50]
L0019  ldr      w8, [x0, #0xe0]
L0020  ldr      x21, [x21, #0xaa0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      w0, #-8
L0024  mov      x1, xzr
L0025  bl       FP::op_Implicit
L0026  ldr      x8, [x20]
L0027  mov      x2, xzr
L0028  ldr      x8, [x8, #0xb8]
L0029  ldr      x1, [x8, #0x50]
L0030  bl       FP::op_Multiply
L0031  mov      x20, x0
L0032  mov      w0, #5
L0033  mov      x1, xzr
L0034  bl       FP::op_Implicit
L0035  ldr      x8, [x21]
L0036  mov      x21, x0
L0037  ldr      w9, [x8, #0xe0]
L0038  cbnz     w9, L0041
L0039  mov      x0, x8
L0040  bl       ext_00016
L0041  mov      x0, x19
L0042  ldp      x19, x30, [sp, #0x10]
L0043  mov      x1, x20
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  ldp      x21, x20, [sp], #0x20
L0047  b        TSMath::Clamp

; 98409  ActorAttrData::set_AtkSpeed(value)
L0000  str      x1, [x0, #0x50]
L0001  ret

; 98410  ActorAttrData::get_MoveSpeedAdditiveRate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xc2b]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xaa0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xc2b]
L0016  ldr      x0, [x20]
L0017  adrp     x21, ext_00001
L0018  ldr      x19, [x19, #0x80]
L0019  ldr      w8, [x0, #0xe0]
L0020  ldr      x21, [x21, #0xaa0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      w0, #-3
L0024  mov      x1, xzr
L0025  bl       FP::op_Implicit
L0026  ldr      x8, [x20]
L0027  mov      x2, xzr
L0028  ldr      x8, [x8, #0xb8]
L0029  ldr      x1, [x8, #0x50]
L0030  bl       FP::op_Multiply
L0031  mov      x20, x0
L0032  mov      w0, #5
L0033  mov      x1, xzr
L0034  bl       FP::op_Implicit
L0035  ldr      x8, [x21]
L0036  mov      x21, x0
L0037  ldr      w9, [x8, #0xe0]
L0038  cbnz     w9, L0041
L0039  mov      x0, x8
L0040  bl       ext_00016
L0041  mov      x0, x19
L0042  ldp      x19, x30, [sp, #0x10]
L0043  mov      x1, x20
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  ldp      x21, x20, [sp], #0x20
L0047  b        TSMath::Clamp

; 98411  ActorAttrData::set_MoveSpeedAdditiveRate(value)
L0000  str      x1, [x0, #0x80]
L0001  ret

; 98412  ActorAttrData::CalImpact(impact)
L0000  sub      sp, sp, #0x40
L0001  str      x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xc2c]
L0006  mov      x21, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xc2c]
L0014  str      xzr, [sp, #0x18]
L0015  str      xzr, [sp, #8]
L0016  cbz      x21, L0672
L0017  adrp     x22, ext_00001
L0018  ldr      x22, [x22, #0x698]
L0019  ldr      w20, [x21, #0x14]
L0020  ldr      x0, [x22]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  mov      w0, wzr
L0025  mov      x1, xzr
L0026  bl       FP::op_Implicit
L0027  sub      w8, w20, #1
L0028  cmp      w8, #0x65
L0029  str      x0, [sp, #0x18]
L0030  b.hi     L0663
L0031  adrp     x9, ext_00114
L0032  add      x9, x9, #0x8ec
L0033  adr      x10, L0037
L0034  ldrh     w11, [x9, x8, lsl #1]
L0035  add      x10, x10, x11, lsl #2
L0036  br       x10
L0037  ldp      x1, x2, [x19, #0x10]
L0038  mov      x3, x21
L0039  bl       ActorAttrData::CalBigNumberAddVal
L0040  stp      x0, x1, [x19, #0x10]
L0041  b        L0663
L0042  ldr      x1, [x19, #0x348]
L0043  add      x2, sp, #0x18
L0044  mov      x0, x21
L0045  bl       ActorAttrImpactData::CalAddVal
L0046  str      x0, [x19, #0x348]
L0047  b        L0663
L0048  ldr      x1, [x19, #0x2b0]
L0049  add      x2, sp, #0x18
L0050  mov      x0, x21
L0051  bl       ActorAttrImpactData::CalAddVal
L0052  str      x0, [x19, #0x2b0]
L0053  b        L0663
L0054  ldr      x1, [x19, #0x2d8]
L0055  add      x2, sp, #0x18
L0056  mov      x0, x21
L0057  bl       ActorAttrImpactData::CalAddVal
L0058  str      x0, [x19, #0x2d8]
L0059  b        L0663
L0060  ldr      x1, [x19, #0x338]
L0061  add      x2, sp, #0x18
L0062  mov      x0, x21
L0063  bl       ActorAttrImpactData::CalAddVal
L0064  str      x0, [x19, #0x338]
L0065  b        L0663
L0066  ldr      x1, [x19, #0x350]
L0067  add      x2, sp, #0x18
L0068  mov      x0, x21
L0069  bl       ActorAttrImpactData::CalAddVal
L0070  str      x0, [x19, #0x350]
L0071  b        L0663
L0072  ldr      x1, [x19, #0x368]
L0073  add      x2, sp, #0x18
L0074  mov      x0, x21
L0075  bl       ActorAttrImpactData::CalAddVal
L0076  str      x0, [x19, #0x368]
L0077  b        L0663
L0078  ldr      x0, [x22]
L0079  ldr      w22, [x19, #0x1e0]
L0080  ldr      w8, [x0, #0xe0]
L0081  cbnz     w8, L0083
L0082  bl       ext_00016
L0083  mov      w0, w22
L0084  mov      x1, xzr
L0085  bl       FP::op_Implicit
L0086  mov      x1, x0
L0087  add      x2, sp, #0x18
L0088  mov      x0, x21
L0089  bl       ActorAttrImpactData::CalAddVal
L0090  str      x0, [sp, #8]
L0091  add      x0, sp, #8
L0092  mov      x1, xzr
L0093  bl       FP::AsInt
L0094  str      w0, [x19, #0x1e0]
L0095  b        L0663
L0096  ldr      x0, [x22]
L0097  ldr      w22, [x19, #0x1f0]
L0098  ldr      w8, [x0, #0xe0]
L0099  cbnz     w8, L0101
L0100  bl       ext_00016
L0101  mov      w0, w22
L0102  mov      x1, xzr
L0103  bl       FP::op_Implicit
L0104  mov      x1, x0
L0105  add      x2, sp, #0x18
L0106  mov      x0, x21
L0107  bl       ActorAttrImpactData::CalAddVal
L0108  str      x0, [sp, #8]
L0109  add      x0, sp, #8
L0110  mov      x1, xzr
L0111  bl       FP::AsInt
L0112  str      w0, [x19, #0x1f0]
L0113  b        L0663
L0114  ldr      x1, [x19, #0x220]
L0115  add      x2, sp, #0x18
L0116  mov      x0, x21
L0117  bl       ActorAttrImpactData::CalAddVal
L0118  str      x0, [x19, #0x220]
L0119  b        L0663
L0120  ldr      x1, [x19, #0x228]
L0121  add      x2, sp, #0x18
L0122  mov      x0, x21
L0123  bl       ActorAttrImpactData::CalAddVal
L0124  str      x0, [x19, #0x228]
L0125  b        L0663
L0126  ldr      x1, [x19, #0x240]
L0127  add      x2, sp, #0x18
L0128  mov      x0, x21
L0129  bl       ActorAttrImpactData::CalAddVal
L0130  str      x0, [x19, #0x240]
L0131  b        L0663
L0132  ldr      x1, [x19, #0x258]
L0133  add      x2, sp, #0x18
L0134  mov      x0, x21
L0135  bl       ActorAttrImpactData::CalAddVal
L0136  str      x0, [x19, #0x258]
L0137  b        L0663
L0138  ldr      x0, [x22]
L0139  ldr      w22, [x19, #0x2f0]
L0140  ldr      w8, [x0, #0xe0]
L0141  cbnz     w8, L0143
L0142  bl       ext_00016
L0143  mov      w0, w22
L0144  mov      x1, xzr
L0145  bl       FP::op_Implicit
L0146  mov      x1, x0
L0147  add      x2, sp, #0x18
L0148  mov      x0, x21
L0149  bl       ActorAttrImpactData::CalAddVal
L0150  str      x0, [sp, #8]
L0151  add      x0, sp, #8
L0152  mov      x1, xzr
L0153  bl       FP::AsInt
L0154  str      w0, [x19, #0x2f0]
L0155  b        L0663
L0156  ldr      x1, [x19, #0x370]
L0157  add      x2, sp, #0x18
L0158  mov      x0, x21
L0159  bl       ActorAttrImpactData::CalAddVal
L0160  str      x0, [x19, #0x370]
L0161  b        L0663
L0162  ldr      x1, [x19, #0x80]
L0163  add      x2, sp, #0x18
L0164  mov      x0, x21
L0165  bl       ActorAttrImpactData::CalAddVal
L0166  str      x0, [x19, #0x80]
L0167  b        L0663
L0168  ldr      x0, [x22]
L0169  ldr      w22, [x19, #0x98]
L0170  ldr      w8, [x0, #0xe0]
L0171  cbnz     w8, L0173
L0172  bl       ext_00016
L0173  mov      w0, w22
L0174  mov      x1, xzr
L0175  bl       FP::op_Implicit
L0176  mov      x1, x0
L0177  add      x2, sp, #0x18
L0178  mov      x0, x21
L0179  bl       ActorAttrImpactData::CalAddVal
L0180  str      x0, [sp, #8]
L0181  add      x0, sp, #8
L0182  mov      x1, xzr
L0183  bl       FP::AsInt
L0184  str      w0, [x19, #0x98]
L0185  b        L0663
L0186  ldr      x1, [x19, #0xc0]
L0187  add      x2, sp, #0x18
L0188  mov      x0, x21
L0189  bl       ActorAttrImpactData::CalAddVal
L0190  str      x0, [x19, #0xc0]
L0191  b        L0663
L0192  ldr      x1, [x19, #0xd8]
L0193  add      x2, sp, #0x18
L0194  mov      x0, x21
L0195  bl       ActorAttrImpactData::CalAddVal
L0196  str      x0, [x19, #0xd8]
L0197  b        L0663
L0198  ldr      x1, [x19, #0xe8]
L0199  add      x2, sp, #0x18
L0200  mov      x0, x21
L0201  bl       ActorAttrImpactData::CalAddVal
L0202  str      x0, [x19, #0xe8]
L0203  b        L0663
L0204  ldr      x1, [x19, #0xf8]
L0205  add      x2, sp, #0x18
L0206  mov      x0, x21
L0207  bl       ActorAttrImpactData::CalAddVal
L0208  str      x0, [x19, #0xf8]
L0209  b        L0663
L0210  ldr      x1, [x19, #0x328]
L0211  add      x2, sp, #0x18
L0212  mov      x0, x21
L0213  bl       ActorAttrImpactData::CalAddVal
L0214  str      x0, [x19, #0x328]
L0215  b        L0663
L0216  ldr      x1, [x19, #0x1c8]
L0217  add      x2, sp, #0x18
L0218  mov      x0, x21
L0219  bl       ActorAttrImpactData::CalAddVal
L0220  str      x0, [x19, #0x1c8]
L0221  b        L0663
L0222  ldr      x1, [x19, #0x1d8]
L0223  add      x2, sp, #0x18
L0224  mov      x0, x21
L0225  bl       ActorAttrImpactData::CalAddVal
L0226  str      x0, [x19, #0x1d8]
L0227  b        L0663
L0228  ldr      x1, [x19, #0x1f8]
L0229  add      x2, sp, #0x18
L0230  mov      x0, x21
L0231  bl       ActorAttrImpactData::CalAddVal
L0232  str      x0, [x19, #0x1f8]
L0233  b        L0663
L0234  ldr      x1, [x19, #0x2a8]
L0235  add      x2, sp, #0x18
L0236  mov      x0, x21
L0237  bl       ActorAttrImpactData::CalAddVal
L0238  str      x0, [x19, #0x2a8]
L0239  b        L0663
L0240  ldr      x1, [x19, #0x2e0]
L0241  add      x2, sp, #0x18
L0242  mov      x0, x21
L0243  bl       ActorAttrImpactData::CalAddVal
L0244  str      x0, [x19, #0x2e0]
L0245  b        L0663
L0246  ldr      x1, [x19, #0x358]
L0247  add      x2, sp, #0x18
L0248  mov      x0, x21
L0249  bl       ActorAttrImpactData::CalAddVal
L0250  str      x0, [x19, #0x358]
L0251  b        L0663
L0252  ldp      x1, x2, [x19, #0x20]
L0253  mov      x3, x21
L0254  bl       ActorAttrData::CalBigNumberAddVal
L0255  stp      x0, x1, [x19, #0x20]
L0256  b        L0663
L0257  ldp      x1, x2, [x19, #0x38]
L0258  mov      x3, x21
L0259  bl       ActorAttrData::CalBigNumberAddVal
L0260  stp      x0, x1, [x19, #0x38]
L0261  b        L0663
L0262  ldr      x0, [x22]
L0263  ldr      w22, [x19, #0x48]
L0264  ldr      w8, [x0, #0xe0]
L0265  cbnz     w8, L0267
L0266  bl       ext_00016
L0267  mov      w0, w22
L0268  mov      x1, xzr
L0269  bl       FP::op_Implicit
L0270  mov      x1, x0
L0271  add      x2, sp, #0x18
L0272  mov      x0, x21
L0273  bl       ActorAttrImpactData::CalAddVal
L0274  str      x0, [sp, #8]
L0275  add      x0, sp, #8
L0276  mov      x1, xzr
L0277  bl       FP::AsInt
L0278  str      w0, [x19, #0x48]
L0279  b        L0663
L0280  ldr      x1, [x19, #0x50]
L0281  add      x2, sp, #0x18
L0282  mov      x0, x21
L0283  bl       ActorAttrImpactData::CalAddVal
L0284  str      x0, [x19, #0x50]
L0285  b        L0663
L0286  ldr      x1, [x19, #0x58]
L0287  add      x2, sp, #0x18
L0288  mov      x0, x21
L0289  bl       ActorAttrImpactData::CalAddVal
L0290  str      x0, [x19, #0x58]
L0291  b        L0663
L0292  ldr      x1, [x19, #0x60]
L0293  add      x2, sp, #0x18
L0294  mov      x0, x21
L0295  bl       ActorAttrImpactData::CalAddVal
L0296  str      x0, [x19, #0x60]
L0297  b        L0663
L0298  ldr      x1, [x19, #0x68]
L0299  add      x2, sp, #0x18
L0300  mov      x0, x21
L0301  bl       ActorAttrImpactData::CalAddVal
L0302  str      x0, [x19, #0x68]
L0303  b        L0663
L0304  ldr      x1, [x19, #0x70]
L0305  add      x2, sp, #0x18
L0306  mov      x0, x21
L0307  bl       ActorAttrImpactData::CalAddVal
L0308  str      x0, [x19, #0x70]
L0309  b        L0663
L0310  ldr      x1, [x19, #0x78]
L0311  add      x2, sp, #0x18
L0312  mov      x0, x21
L0313  bl       ActorAttrImpactData::CalAddVal
L0314  str      x0, [x19, #0x78]
L0315  b        L0663
L0316  ldr      x1, [x19, #0x88]
L0317  add      x2, sp, #0x18
L0318  mov      x0, x21
L0319  bl       ActorAttrImpactData::CalAddVal
L0320  str      x0, [x19, #0x88]
L0321  b        L0663
L0322  ldr      x1, [x19, #0x90]
L0323  add      x2, sp, #0x18
L0324  mov      x0, x21
L0325  bl       ActorAttrImpactData::CalAddVal
L0326  str      x0, [x19, #0x90]
L0327  b        L0663
L0328  ldr      x1, [x19, #0xa0]
L0329  add      x2, sp, #0x18
L0330  mov      x0, x21
L0331  bl       ActorAttrImpactData::CalAddVal
L0332  str      x0, [x19, #0xa0]
L0333  b        L0663
L0334  ldr      x1, [x19, #0xa8]
L0335  add      x2, sp, #0x18
L0336  mov      x0, x21
L0337  bl       ActorAttrImpactData::CalAddVal
L0338  str      x0, [x19, #0xa8]
L0339  b        L0663
L0340  ldr      x0, [x22]
L0341  ldr      w22, [x19, #0xb0]
L0342  ldr      w8, [x0, #0xe0]
L0343  cbnz     w8, L0345
L0344  bl       ext_00016
L0345  mov      w0, w22
L0346  mov      x1, xzr
L0347  bl       FP::op_Implicit
L0348  mov      x1, x0
L0349  add      x2, sp, #0x18
L0350  mov      x0, x21
L0351  bl       ActorAttrImpactData::CalAddVal
L0352  str      x0, [sp, #8]
L0353  add      x0, sp, #8
L0354  mov      x1, xzr
L0355  bl       FP::AsInt
L0356  str      w0, [x19, #0xb0]
L0357  b        L0663
L0358  ldr      x1, [x19, #0xb8]
L0359  add      x2, sp, #0x18
L0360  mov      x0, x21
L0361  bl       ActorAttrImpactData::CalAddVal
L0362  str      x0, [x19, #0xb8]
L0363  b        L0663
L0364  ldr      x1, [x19, #0xc8]
L0365  add      x2, sp, #0x18
L0366  mov      x0, x21
L0367  bl       ActorAttrImpactData::CalAddVal
L0368  str      x0, [x19, #0xc8]
L0369  b        L0663
L0370  ldr      x1, [x19, #0xe0]
L0371  add      x2, sp, #0x18
L0372  mov      x0, x21
L0373  bl       ActorAttrImpactData::CalAddVal
L0374  str      x0, [x19, #0xe0]
L0375  b        L0663
L0376  ldr      x1, [x19, #0xf0]
L0377  add      x2, sp, #0x18
L0378  mov      x0, x21
L0379  bl       ActorAttrImpactData::CalAddVal
L0380  str      x0, [x19, #0xf0]
L0381  b        L0663
L0382  ldr      x1, [x19, #0x300]
L0383  add      x2, sp, #0x18
L0384  mov      x0, x21
L0385  bl       ActorAttrImpactData::CalAddVal
L0386  str      x0, [x19, #0x300]
L0387  b        L0663
L0388  ldr      x1, [x19, #0x308]
L0389  add      x2, sp, #0x18
L0390  mov      x0, x21
L0391  bl       ActorAttrImpactData::CalAddVal
L0392  str      x0, [x19, #0x308]
L0393  b        L0663
L0394  ldr      x1, [x19, #0x310]
L0395  add      x2, sp, #0x18
L0396  mov      x0, x21
L0397  bl       ActorAttrImpactData::CalAddVal
L0398  str      x0, [x19, #0x310]
L0399  b        L0663
L0400  ldr      x1, [x19, #0x318]
L0401  add      x2, sp, #0x18
L0402  mov      x0, x21
L0403  bl       ActorAttrImpactData::CalAddVal
L0404  str      x0, [x19, #0x318]
L0405  b        L0663
L0406  ldr      x1, [x19, #0x108]
L0407  add      x2, sp, #0x18
L0408  mov      x0, x21
L0409  bl       ActorAttrImpactData::CalAddVal
L0410  str      x0, [x19, #0x108]
L0411  b        L0663
L0412  ldr      x1, [x19, #0x1d0]
L0413  add      x2, sp, #0x18
L0414  mov      x0, x21
L0415  bl       ActorAttrImpactData::CalAddVal
L0416  str      x0, [x19, #0x1d0]
L0417  b        L0663
L0418  ldr      x0, [x22]
L0419  ldr      w22, [x19, #0x1e4]
L0420  ldr      w8, [x0, #0xe0]
L0421  cbnz     w8, L0423
L0422  bl       ext_00016
L0423  mov      w0, w22
L0424  mov      x1, xzr
L0425  bl       FP::op_Implicit
L0426  mov      x1, x0
L0427  add      x2, sp, #0x18
L0428  mov      x0, x21
L0429  bl       ActorAttrImpactData::CalAddVal
L0430  str      x0, [sp, #8]
L0431  add      x0, sp, #8
L0432  mov      x1, xzr
L0433  bl       FP::AsInt
L0434  str      w0, [x19, #0x1e4]
L0435  b        L0663
L0436  ldr      x0, [x22]
L0437  ldr      w22, [x19, #0x1e8]
L0438  ldr      w8, [x0, #0xe0]
L0439  cbnz     w8, L0441
L0440  bl       ext_00016
L0441  mov      w0, w22
L0442  mov      x1, xzr
L0443  bl       FP::op_Implicit
L0444  mov      x1, x0
L0445  add      x2, sp, #0x18
L0446  mov      x0, x21
L0447  bl       ActorAttrImpactData::CalAddVal
L0448  str      x0, [sp, #8]
L0449  add      x0, sp, #8
L0450  mov      x1, xzr
L0451  bl       FP::AsInt
L0452  str      w0, [x19, #0x1e8]
L0453  b        L0663
L0454  ldr      x1, [x19, #0x200]
L0455  add      x2, sp, #0x18
L0456  mov      x0, x21
L0457  bl       ActorAttrImpactData::CalAddVal
L0458  str      x0, [x19, #0x200]
L0459  b        L0663
L0460  ldr      x1, [x19, #0x208]
L0461  add      x2, sp, #0x18
L0462  mov      x0, x21
L0463  bl       ActorAttrImpactData::CalAddVal
L0464  str      x0, [x19, #0x208]
L0465  b        L0663
L0466  ldr      x1, [x19, #0x218]
L0467  add      x2, sp, #0x18
L0468  mov      x0, x21
L0469  bl       ActorAttrImpactData::CalAddVal
L0470  str      x0, [x19, #0x218]
L0471  b        L0663
L0472  ldr      x1, [x19, #0x248]
L0473  add      x2, sp, #0x18
L0474  mov      x0, x21
L0475  bl       ActorAttrImpactData::CalAddVal
L0476  str      x0, [x19, #0x248]
L0477  b        L0663
L0478  ldr      x1, [x19, #0x2c0]
L0479  add      x2, sp, #0x18
L0480  mov      x0, x21
L0481  bl       ActorAttrImpactData::CalAddVal
L0482  str      x0, [x19, #0x2c0]
L0483  b        L0663
L0484  ldr      x1, [x19, #0x2e8]
L0485  add      x2, sp, #0x18
L0486  mov      x0, x21
L0487  bl       ActorAttrImpactData::CalAddVal
L0488  str      x0, [x19, #0x2e8]
L0489  b        L0663
L0490  ldr      x1, [x19, #0x340]
L0491  add      x2, sp, #0x18
L0492  mov      x0, x21
L0493  bl       ActorAttrImpactData::CalAddVal
L0494  str      x0, [x19, #0x340]
L0495  b        L0663
L0496  ldr      x1, [x19, #0x360]
L0497  add      x2, sp, #0x18
L0498  mov      x0, x21
L0499  bl       ActorAttrImpactData::CalAddVal
L0500  str      x0, [x19, #0x360]
L0501  b        L0663
L0502  ldr      x1, [x19, #0xd0]
L0503  add      x2, sp, #0x18
L0504  mov      x0, x21
L0505  bl       ActorAttrImpactData::CalAddVal
L0506  str      x0, [x19, #0xd0]
L0507  b        L0663
L0508  ldr      x1, [x19, #0x100]
L0509  add      x2, sp, #0x18
L0510  mov      x0, x21
L0511  bl       ActorAttrImpactData::CalAddVal
L0512  str      x0, [x19, #0x100]
L0513  b        L0663
L0514  ldr      x1, [x19, #0x2f8]
L0515  add      x2, sp, #0x18
L0516  mov      x0, x21
L0517  bl       ActorAttrImpactData::CalAddVal
L0518  str      x0, [x19, #0x2f8]
L0519  b        L0663
L0520  ldr      x0, [x22]
L0521  ldr      w22, [x19, #0x1ec]
L0522  ldr      w8, [x0, #0xe0]
L0523  cbnz     w8, L0525
L0524  bl       ext_00016
L0525  mov      w0, w22
L0526  mov      x1, xzr
L0527  bl       FP::op_Implicit
L0528  mov      x1, x0
L0529  add      x2, sp, #0x18
L0530  mov      x0, x21
L0531  bl       ActorAttrImpactData::CalAddVal
L0532  str      x0, [sp, #8]
L0533  add      x0, sp, #8
L0534  mov      x1, xzr
L0535  bl       FP::AsInt
L0536  str      w0, [x19, #0x1ec]
L0537  b        L0663
L0538  ldr      x1, [x19, #0x238]
L0539  add      x2, sp, #0x18
L0540  mov      x0, x21
L0541  bl       ActorAttrImpactData::CalAddVal
L0542  str      x0, [x19, #0x238]
L0543  b        L0663
L0544  ldr      x1, [x19, #0x250]
L0545  add      x2, sp, #0x18
L0546  mov      x0, x21
L0547  bl       ActorAttrImpactData::CalAddVal
L0548  str      x0, [x19, #0x250]
L0549  b        L0663
L0550  ldr      x1, [x19, #0x260]
L0551  add      x2, sp, #0x18
L0552  mov      x0, x21
L0553  bl       ActorAttrImpactData::CalAddVal
L0554  str      x0, [x19, #0x260]
L0555  b        L0663
L0556  ldr      x1, [x19, #0x268]
L0557  add      x2, sp, #0x18
L0558  mov      x0, x21
L0559  bl       ActorAttrImpactData::CalAddVal
L0560  str      x0, [x19, #0x268]
L0561  b        L0663
L0562  ldr      x1, [x19, #0x2a0]
L0563  add      x2, sp, #0x18
L0564  mov      x0, x21
L0565  bl       ActorAttrImpactData::CalAddVal
L0566  str      x0, [x19, #0x2a0]
L0567  b        L0663
L0568  ldr      x1, [x19, #0x280]
L0569  add      x2, sp, #0x18
L0570  mov      x0, x21
L0571  bl       ActorAttrImpactData::CalAddVal
L0572  str      x0, [x19, #0x280]
L0573  b        L0663
L0574  ldr      x1, [x19, #0x288]
L0575  add      x2, sp, #0x18
L0576  mov      x0, x21
L0577  bl       ActorAttrImpactData::CalAddVal
L0578  str      x0, [x19, #0x288]
L0579  b        L0663
L0580  ldr      x1, [x19, #0x2d0]
L0581  add      x2, sp, #0x18
L0582  mov      x0, x21
L0583  bl       ActorAttrImpactData::CalAddVal
L0584  str      x0, [x19, #0x2d0]
L0585  b        L0663
L0586  ldr      x1, [x19, #0x320]
L0587  add      x2, sp, #0x18
L0588  mov      x0, x21
L0589  bl       ActorAttrImpactData::CalAddVal
L0590  str      x0, [x19, #0x320]
L0591  b        L0663
L0592  ldr      x0, [x22]
L0593  ldr      w22, [x19, #0x1c0]
L0594  ldr      w8, [x0, #0xe0]
L0595  cbnz     w8, L0597
L0596  bl       ext_00016
L0597  mov      w0, w22
L0598  mov      x1, xzr
L0599  bl       FP::op_Implicit
L0600  mov      x1, x0
L0601  add      x2, sp, #0x18
L0602  mov      x0, x21
L0603  bl       ActorAttrImpactData::CalAddVal
L0604  str      x0, [sp, #8]
L0605  add      x0, sp, #8
L0606  mov      x1, xzr
L0607  bl       FP::AsInt
L0608  str      w0, [x19, #0x1c0]
L0609  b        L0663
L0610  ldr      x1, [x19, #0x210]
L0611  add      x2, sp, #0x18
L0612  mov      x0, x21
L0613  bl       ActorAttrImpactData::CalAddVal
L0614  str      x0, [x19, #0x210]
L0615  b        L0663
L0616  ldr      x1, [x19, #0x230]
L0617  add      x2, sp, #0x18
L0618  mov      x0, x21
L0619  bl       ActorAttrImpactData::CalAddVal
L0620  str      x0, [x19, #0x230]
L0621  b        L0663
L0622  ldr      x1, [x19, #0x298]
L0623  add      x2, sp, #0x18
L0624  mov      x0, x21
L0625  bl       ActorAttrImpactData::CalAddVal
L0626  str      x0, [x19, #0x298]
L0627  b        L0663
L0628  ldr      x1, [x19, #0x278]
L0629  add      x2, sp, #0x18
L0630  mov      x0, x21
L0631  bl       ActorAttrImpactData::CalAddVal
L0632  str      x0, [x19, #0x278]
L0633  b        L0663
L0634  ldr      x1, [x19, #0x290]
L0635  add      x2, sp, #0x18
L0636  mov      x0, x21
L0637  bl       ActorAttrImpactData::CalAddVal
L0638  str      x0, [x19, #0x290]
L0639  b        L0663
L0640  ldr      x1, [x19, #0x2b8]
L0641  add      x2, sp, #0x18
L0642  mov      x0, x21
L0643  bl       ActorAttrImpactData::CalAddVal
L0644  str      x0, [x19, #0x2b8]
L0645  b        L0663
L0646  ldr      x1, [x19, #0x2c8]
L0647  add      x2, sp, #0x18
L0648  mov      x0, x21
L0649  bl       ActorAttrImpactData::CalAddVal
L0650  str      x0, [x19, #0x2c8]
L0651  b        L0663
L0652  ldr      x1, [x19, #0x270]
L0653  add      x2, sp, #0x18
L0654  mov      x0, x21
L0655  bl       ActorAttrImpactData::CalAddVal
L0656  str      x0, [x19, #0x270]
L0657  b        L0663
L0658  ldr      x1, [x19, #0x330]
L0659  add      x2, sp, #0x18
L0660  mov      x0, x21
L0661  bl       ActorAttrImpactData::CalAddVal
L0662  str      x0, [x19, #0x330]
L0663  ldr      x2, [sp, #0x18]
L0664  mov      x0, x19
L0665  mov      w1, w20
L0666  bl       ActorAttrData::CheckAddAttrCharacteristic
L0667  ldp      x19, x30, [sp, #0x30]
L0668  ldp      x21, x20, [sp, #0x20]
L0669  ldr      x22, [sp, #0x10]
L0670  add      sp, sp, #0x40
L0671  ret
L0672  bl       ext_00011

; 98413  ActorAttrData::Set(src)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0216
L0002  ldr      q0, [x1, #0x10]
L0003  add      x9, x1, #0x114
L0004  add      x10, x0, #0x114
L0005  str      q0, [x0, #0x10]
L0006  ldr      q0, [x1, #0x20]
L0007  str      q0, [x0, #0x20]
L0008  ldr      w8, [x1, #0x30]
L0009  str      w8, [x0, #0x30]
L0010  ldur     q0, [x1, #0x38]
L0011  stur     q0, [x0, #0x38]
L0012  ldr      w8, [x1, #0x48]
L0013  str      w8, [x0, #0x48]
L0014  ldr      x8, [x1, #0x50]
L0015  str      x8, [x0, #0x50]
L0016  ldr      x8, [x1, #0x58]
L0017  str      x8, [x0, #0x58]
L0018  ldr      x8, [x1, #0x60]
L0019  str      x8, [x0, #0x60]
L0020  ldr      x8, [x1, #0x68]
L0021  str      x8, [x0, #0x68]
L0022  ldr      x8, [x1, #0x70]
L0023  str      x8, [x0, #0x70]
L0024  ldr      x8, [x1, #0x78]
L0025  str      x8, [x0, #0x78]
L0026  ldr      x8, [x1, #0x80]
L0027  str      x8, [x0, #0x80]
L0028  ldr      x8, [x1, #0x88]
L0029  str      x8, [x0, #0x88]
L0030  ldr      x8, [x1, #0x90]
L0031  str      x8, [x0, #0x90]
L0032  ldr      w8, [x1, #0x98]
L0033  str      w8, [x0, #0x98]
L0034  ldr      x8, [x1, #0xa0]
L0035  str      x8, [x0, #0xa0]
L0036  ldr      x8, [x1, #0xa8]
L0037  str      x8, [x0, #0xa8]
L0038  ldr      x8, [x9]
L0039  str      x8, [x10]
L0040  ldur     q0, [x9, #8]
L0041  stur     q0, [x10, #8]
L0042  ldr      w8, [x1, #0x12c]
L0043  str      w8, [x0, #0x12c]
L0044  ldr      w8, [x1, #0x130]
L0045  str      w8, [x0, #0x130]
L0046  ldr      w8, [x1, #0x110]
L0047  str      w8, [x0, #0x110]
L0048  ldr      x8, [x1, #0x138]
L0049  str      x8, [x0, #0x138]
L0050  ldr      x8, [x1, #0x140]
L0051  str      x8, [x0, #0x140]
L0052  ldr      x8, [x1, #0x148]
L0053  str      x8, [x0, #0x148]
L0054  ldr      x8, [x1, #0x150]
L0055  str      x8, [x0, #0x150]
L0056  ldr      x8, [x1, #0x158]
L0057  str      x8, [x0, #0x158]
L0058  ldr      x8, [x1, #0x160]
L0059  str      x8, [x0, #0x160]
L0060  ldr      x8, [x1, #0x168]
L0061  str      x8, [x0, #0x168]
L0062  ldr      x8, [x1, #0x170]
L0063  str      x8, [x0, #0x170]
L0064  ldr      x8, [x1, #0x178]
L0065  str      x8, [x0, #0x178]
L0066  ldr      x8, [x1, #0x180]
L0067  str      x8, [x0, #0x180]
L0068  ldr      x8, [x1, #0x188]
L0069  str      x8, [x0, #0x188]
L0070  ldr      x8, [x1, #0x190]
L0071  str      x8, [x0, #0x190]
L0072  ldr      x8, [x1, #0x198]
L0073  str      x8, [x0, #0x198]
L0074  ldr      x8, [x1, #0x1a0]
L0075  str      x8, [x0, #0x1a0]
L0076  ldr      x8, [x1, #0x1a8]
L0077  str      x8, [x0, #0x1a8]
L0078  ldr      x8, [x1, #0x1b0]
L0079  str      x8, [x0, #0x1b0]
L0080  ldr      x8, [x1, #0x1b8]
L0081  str      x8, [x0, #0x1b8]
L0082  ldr      w8, [x1, #0x1c0]
L0083  str      w8, [x0, #0x1c0]
L0084  ldr      x8, [x1, #0x1c8]
L0085  str      x8, [x0, #0x1c8]
L0086  ldr      x8, [x1, #0x1d0]
L0087  str      x8, [x0, #0x1d0]
L0088  ldr      x8, [x1, #0x1d8]
L0089  str      x8, [x0, #0x1d8]
L0090  ldr      q0, [x1, #0x1e0]
L0091  str      q0, [x0, #0x1e0]
L0092  ldr      w8, [x1, #0x1f0]
L0093  str      w8, [x0, #0x1f0]
L0094  ldr      w8, [x1, #0xb0]
L0095  str      w8, [x0, #0xb0]
L0096  ldr      x8, [x1, #0xb8]
L0097  str      x8, [x0, #0xb8]
L0098  ldr      x8, [x1, #0xc0]
L0099  str      x8, [x0, #0xc0]
L0100  ldr      x8, [x1, #0xc8]
L0101  str      x8, [x0, #0xc8]
L0102  ldr      x8, [x1, #0xd0]
L0103  str      x8, [x0, #0xd0]
L0104  ldr      x8, [x1, #0xd8]
L0105  str      x8, [x0, #0xd8]
L0106  ldr      x8, [x1, #0xe0]
L0107  str      x8, [x0, #0xe0]
L0108  ldr      x8, [x1, #0xe8]
L0109  str      x8, [x0, #0xe8]
L0110  ldr      x8, [x1, #0xf0]
L0111  str      x8, [x0, #0xf0]
L0112  ldr      x8, [x1, #0xf8]
L0113  str      x8, [x0, #0xf8]
L0114  ldr      x8, [x1, #0x100]
L0115  str      x8, [x0, #0x100]
L0116  ldr      x8, [x1, #0x108]
L0117  str      x8, [x0, #0x108]
L0118  ldr      x8, [x1, #0x1f8]
L0119  str      x8, [x0, #0x1f8]
L0120  ldr      x8, [x1, #0x200]
L0121  str      x8, [x0, #0x200]
L0122  ldr      x8, [x1, #0x208]
L0123  str      x8, [x0, #0x208]
L0124  ldr      x8, [x1, #0x210]
L0125  str      x8, [x0, #0x210]
L0126  ldr      x8, [x1, #0x218]
L0127  str      x8, [x0, #0x218]
L0128  ldr      x8, [x1, #0x220]
L0129  str      x8, [x0, #0x220]
L0130  ldr      x8, [x1, #0x228]
L0131  str      x8, [x0, #0x228]
L0132  ldr      x8, [x1, #0x230]
L0133  str      x8, [x0, #0x230]
L0134  ldr      x8, [x1, #0x238]
L0135  str      x8, [x0, #0x238]
L0136  ldr      x8, [x1, #0x240]
L0137  str      x8, [x0, #0x240]
L0138  ldr      x8, [x1, #0x248]
L0139  str      x8, [x0, #0x248]
L0140  ldr      x8, [x1, #0x250]
L0141  str      x8, [x0, #0x250]
L0142  ldr      x8, [x1, #0x258]
L0143  str      x8, [x0, #0x258]
L0144  ldr      x8, [x1, #0x260]
L0145  str      x8, [x0, #0x260]
L0146  ldr      x8, [x1, #0x268]
L0147  str      x8, [x0, #0x268]
L0148  ldr      x8, [x1, #0x270]
L0149  str      x8, [x0, #0x270]
L0150  ldr      x8, [x1, #0x278]
L0151  str      x8, [x0, #0x278]
L0152  ldr      x8, [x1, #0x280]
L0153  str      x8, [x0, #0x280]
L0154  ldr      x8, [x1, #0x288]
L0155  str      x8, [x0, #0x288]
L0156  ldr      x8, [x1, #0x290]
L0157  str      x8, [x0, #0x290]
L0158  ldr      x8, [x1, #0x298]
L0159  str      x8, [x0, #0x298]
L0160  ldr      x8, [x1, #0x2a0]
L0161  str      x8, [x0, #0x2a0]
L0162  ldr      x8, [x1, #0x2a8]
L0163  str      x8, [x0, #0x2a8]
L0164  ldr      x8, [x1, #0x2b0]
L0165  str      x8, [x0, #0x2b0]
L0166  ldr      x8, [x1, #0x2b8]
L0167  str      x8, [x0, #0x2b8]
L0168  ldr      x8, [x1, #0x2c0]
L0169  str      x8, [x0, #0x2c0]
L0170  ldr      x8, [x1, #0x2c8]
L0171  str      x8, [x0, #0x2c8]
L0172  ldr      x8, [x1, #0x2d0]
L0173  str      x8, [x0, #0x2d0]
L0174  ldr      x8, [x1, #0x2d8]
L0175  str      x8, [x0, #0x2d8]
L0176  ldr      x8, [x1, #0x2e0]
L0177  str      x8, [x0, #0x2e0]
L0178  ldr      x8, [x1, #0x2e8]
L0179  str      x8, [x0, #0x2e8]
L0180  ldr      w8, [x1, #0x2f0]
L0181  str      w8, [x0, #0x2f0]
L0182  ldr      x8, [x1, #0x2f8]
L0183  str      x8, [x0, #0x2f8]
L0184  ldr      x8, [x1, #0x300]
L0185  str      x8, [x0, #0x300]
L0186  ldr      x8, [x1, #0x308]
L0187  str      x8, [x0, #0x308]
L0188  ldr      x8, [x1, #0x310]
L0189  str      x8, [x0, #0x310]
L0190  ldr      x8, [x1, #0x318]
L0191  str      x8, [x0, #0x318]
L0192  ldr      x8, [x1, #0x320]
L0193  str      x8, [x0, #0x320]
L0194  ldr      x8, [x1, #0x328]
L0195  str      x8, [x0, #0x328]
L0196  ldr      x8, [x1, #0x330]
L0197  str      x8, [x0, #0x330]
L0198  ldr      x8, [x1, #0x338]
L0199  str      x8, [x0, #0x338]
L0200  ldr      x8, [x1, #0x340]
L0201  str      x8, [x0, #0x340]
L0202  ldr      x8, [x1, #0x348]
L0203  str      x8, [x0, #0x348]
L0204  ldr      x8, [x1, #0x350]
L0205  str      x8, [x0, #0x350]
L0206  ldr      x8, [x1, #0x358]
L0207  str      x8, [x0, #0x358]
L0208  ldr      x8, [x1, #0x360]
L0209  str      x8, [x0, #0x360]
L0210  ldr      x8, [x1, #0x368]
L0211  str      x8, [x0, #0x368]
L0212  ldr      x8, [x1, #0x370]
L0213  str      x8, [x0, #0x370]
L0214  ldr      x30, [sp], #0x10
L0215  ret
L0216  bl       ext_00011

; 98414  ActorAttrData::GetAttr(type)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xc2d]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xc2d]
L0012  sub      w8, w20, #4
L0013  adrp     x20, ext_00001
L0014  ldr      x20, [x20, #0x698]
L0015  cmp      w8, #0x62
L0016  b.hi     L0094
L0017  adrp     x9, ext_00114
L0018  add      x9, x9, #0x9b8
L0019  adr      x10, L0023
L0020  ldrh     w11, [x9, x8, lsl #1]
L0021  add      x10, x10, x11, lsl #2
L0022  br       x10
L0023  ldr      x0, [x20]
L0024  ldr      w19, [x19, #0x48]
L0025  b        L0190
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldp      x21, x20, [sp], #0x20
L0029  b        ActorAttrData::get_AtkSpeed
L0030  ldr      x0, [x19, #0x58]
L0031  b        L0215
L0032  ldr      x0, [x19, #0x60]
L0033  b        L0215
L0034  ldr      x0, [x19, #0x68]
L0035  b        L0215
L0036  ldr      x0, [x19, #0x70]
L0037  b        L0215
L0038  ldr      x0, [x19, #0x78]
L0039  b        L0215
L0040  mov      x0, x19
L0041  ldp      x19, x30, [sp, #0x10]
L0042  ldp      x21, x20, [sp], #0x20
L0043  b        ActorAttrData::get_MoveSpeedAdditiveRate
L0044  ldr      x0, [x19, #0x88]
L0045  b        L0215
L0046  ldr      x0, [x19, #0x90]
L0047  b        L0215
L0048  ldr      x0, [x20]
L0049  ldr      w19, [x19, #0x98]
L0050  b        L0190
L0051  ldr      x0, [x19, #0xa0]
L0052  b        L0215
L0053  ldr      x0, [x19, #0xa8]
L0054  b        L0215
L0055  ldr      x0, [x20]
L0056  ldr      w19, [x19, #0xb0]
L0057  b        L0190
L0058  ldr      x0, [x19, #0xb8]
L0059  b        L0215
L0060  ldr      x0, [x19, #0xc0]
L0061  b        L0215
L0062  ldr      x0, [x19, #0xc8]
L0063  b        L0215
L0064  ldr      x0, [x19, #0xd0]
L0065  b        L0215
L0066  ldr      x0, [x19, #0xd8]
L0067  b        L0215
L0068  ldr      x0, [x19, #0xe0]
L0069  b        L0215
L0070  ldr      x0, [x19, #0xe8]
L0071  b        L0215
L0072  ldr      x0, [x19, #0xf0]
L0073  b        L0215
L0074  ldr      x0, [x19, #0xf8]
L0075  b        L0215
L0076  ldr      x0, [x19, #0x100]
L0077  b        L0215
L0078  ldr      x0, [x19, #0x2f8]
L0079  b        L0215
L0080  ldr      x0, [x19, #0x300]
L0081  b        L0215
L0082  ldr      x0, [x19, #0x308]
L0083  b        L0215
L0084  ldr      x0, [x19, #0x310]
L0085  b        L0215
L0086  ldr      x0, [x19, #0x318]
L0087  b        L0215
L0088  ldr      x0, [x19, #0x320]
L0089  b        L0215
L0090  ldr      x0, [x19, #0x328]
L0091  b        L0215
L0092  ldr      x0, [x19, #0x108]
L0093  b        L0215
L0094  ldr      x0, [x20]
L0095  ldr      w8, [x0, #0xe0]
L0096  cbnz     w8, L0099
L0097  bl       ext_00016
L0098  ldr      x0, [x20]
L0099  ldr      x8, [x0, #0xb8]
L0100  ldr      x0, [x8, #0x30]
L0101  b        L0215
L0102  ldr      x0, [x20]
L0103  ldr      w19, [x19, #0x1c0]
L0104  b        L0190
L0105  ldr      x0, [x19, #0x1c8]
L0106  b        L0215
L0107  ldr      x0, [x19, #0x1d0]
L0108  b        L0215
L0109  ldr      x0, [x19, #0x1d8]
L0110  b        L0215
L0111  ldr      x0, [x20]
L0112  ldr      w19, [x19, #0x1e0]
L0113  b        L0190
L0114  ldr      x0, [x20]
L0115  ldr      w19, [x19, #0x1e4]
L0116  b        L0190
L0117  ldr      x0, [x20]
L0118  ldr      w19, [x19, #0x1e8]
L0119  b        L0190
L0120  ldr      x0, [x20]
L0121  ldr      w19, [x19, #0x1ec]
L0122  b        L0190
L0123  ldr      x0, [x20]
L0124  ldr      w19, [x19, #0x1f0]
L0125  b        L0190
L0126  ldr      x0, [x19, #0x1f8]
L0127  b        L0215
L0128  ldr      x0, [x19, #0x200]
L0129  b        L0215
L0130  ldr      x0, [x19, #0x208]
L0131  b        L0215
L0132  ldr      x0, [x19, #0x210]
L0133  b        L0215
L0134  ldr      x0, [x19, #0x218]
L0135  b        L0215
L0136  ldr      x0, [x19, #0x220]
L0137  b        L0215
L0138  ldr      x0, [x19, #0x228]
L0139  b        L0215
L0140  ldr      x0, [x19, #0x230]
L0141  b        L0215
L0142  ldr      x0, [x19, #0x238]
L0143  b        L0215
L0144  ldr      x0, [x19, #0x240]
L0145  b        L0215
L0146  ldr      x0, [x19, #0x248]
L0147  b        L0215
L0148  ldr      x0, [x19, #0x250]
L0149  b        L0215
L0150  ldr      x0, [x19, #0x258]
L0151  b        L0215
L0152  ldr      x0, [x19, #0x260]
L0153  b        L0215
L0154  ldr      x0, [x19, #0x268]
L0155  b        L0215
L0156  ldr      x0, [x19, #0x270]
L0157  b        L0215
L0158  ldr      x0, [x19, #0x298]
L0159  b        L0215
L0160  ldr      x0, [x19, #0x278]
L0161  b        L0215
L0162  ldr      x0, [x19, #0x2a0]
L0163  b        L0215
L0164  ldr      x0, [x19, #0x280]
L0165  b        L0215
L0166  ldr      x0, [x19, #0x2a8]
L0167  b        L0215
L0168  ldr      x0, [x19, #0x288]
L0169  b        L0215
L0170  ldr      x0, [x19, #0x2b0]
L0171  b        L0215
L0172  ldr      x0, [x19, #0x290]
L0173  b        L0215
L0174  ldr      x0, [x19, #0x2b8]
L0175  b        L0215
L0176  ldr      x0, [x19, #0x2c0]
L0177  b        L0215
L0178  ldr      x0, [x19, #0x2c8]
L0179  b        L0215
L0180  ldr      x0, [x19, #0x2d0]
L0181  b        L0215
L0182  ldr      x0, [x19, #0x2d8]
L0183  b        L0215
L0184  ldr      x0, [x19, #0x2e0]
L0185  b        L0215
L0186  ldr      x0, [x19, #0x2e8]
L0187  b        L0215
L0188  ldr      x0, [x20]
L0189  ldr      w19, [x19, #0x2f0]
L0190  ldr      w8, [x0, #0xe0]
L0191  cbnz     w8, L0193
L0192  bl       ext_00016
L0193  mov      w0, w19
L0194  ldp      x19, x30, [sp, #0x10]
L0195  mov      x1, xzr
L0196  ldp      x21, x20, [sp], #0x20
L0197  b        FP::op_Implicit
L0198  ldr      x0, [x19, #0x330]
L0199  b        L0215
L0200  ldr      x0, [x19, #0x338]
L0201  b        L0215
L0202  ldr      x0, [x19, #0x340]
L0203  b        L0215
L0204  ldr      x0, [x19, #0x348]
L0205  b        L0215
L0206  ldr      x0, [x19, #0x350]
L0207  b        L0215
L0208  ldr      x0, [x19, #0x358]
L0209  b        L0215
L0210  ldr      x0, [x19, #0x360]
L0211  b        L0215
L0212  ldr      x0, [x19, #0x368]
L0213  b        L0215
L0214  ldr      x0, [x19, #0x370]
L0215  ldp      x19, x30, [sp, #0x10]
L0216  ldp      x21, x20, [sp], #0x20
L0217  ret

; 98415  ActorAttrData::GetAttr(type)
L0000  b        ActorAttrData::GetAttr

; 98416  ActorAttrData::GetBaseAttr(type)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xc2e]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xc2e]
L0012  cmp      w20, #3
L0013  b.eq     L0020
L0014  cmp      w20, #2
L0015  b.eq     L0022
L0016  cmp      w20, #1
L0017  b.ne     L0024
L0018  ldp      x0, x1, [x19, #0x10]
L0019  b        L0033
L0020  ldp      x0, x1, [x19, #0x38]
L0021  b        L0033
L0022  ldp      x0, x1, [x19, #0x20]
L0023  b        L0033
L0024  adrp     x8, ext_00001
L0025  ldr      x8, [x8, #0xa50]
L0026  ldr      x0, [x8]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  mov      w0, wzr
L0031  mov      x1, xzr
L0032  bl       Int128::op_Implicit
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldp      x21, x20, [sp], #0x20
L0035  ret

; 98417  ActorAttrData::SetAttr(type, val)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xc2f]
L0005  mov      x20, x2
L0006  mov      w21, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xc2f]
L0014  sub      w8, w21, #4
L0015  cmp      w8, #0x62
L0016  b.hi     L0258
L0017  adrp     x9, ext_00114
L0018  add      x9, x9, #0xa7e
L0019  adr      x10, L0025
L0020  ldrh     w11, [x9, x8, lsl #1]
L0021  add      x10, x10, x11, lsl #2
L0022  adrp     x8, ext_00001
L0023  ldr      x8, [x8, #0x698]
L0024  br       x10
L0025  ldr      x0, [x8]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      x0, x20
L0030  mov      x1, xzr
L0031  bl       FP::ToInt
L0032  str      w0, [x19, #0x48]
L0033  b        L0258
L0034  str      x20, [x19, #0x50]
L0035  b        L0258
L0036  str      x20, [x19, #0x58]
L0037  b        L0258
L0038  str      x20, [x19, #0x60]
L0039  b        L0258
L0040  str      x20, [x19, #0x68]
L0041  b        L0258
L0042  str      x20, [x19, #0x70]
L0043  b        L0258
L0044  str      x20, [x19, #0x78]
L0045  b        L0258
L0046  str      x20, [x19, #0x80]
L0047  b        L0258
L0048  str      x20, [x19, #0x88]
L0049  b        L0258
L0050  str      x20, [x19, #0x90]
L0051  b        L0258
L0052  ldr      x0, [x8]
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0056
L0055  bl       ext_00016
L0056  mov      x0, x20
L0057  mov      x1, xzr
L0058  bl       FP::ToInt
L0059  str      w0, [x19, #0x98]
L0060  b        L0258
L0061  str      x20, [x19, #0xa0]
L0062  b        L0258
L0063  str      x20, [x19, #0xa8]
L0064  b        L0258
L0065  ldr      x0, [x8]
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0069
L0068  bl       ext_00016
L0069  mov      x0, x20
L0070  mov      x1, xzr
L0071  bl       FP::ToInt
L0072  str      w0, [x19, #0xb0]
L0073  b        L0258
L0074  str      x20, [x19, #0xb8]
L0075  b        L0258
L0076  str      x20, [x19, #0xc0]
L0077  b        L0258
L0078  str      x20, [x19, #0xc8]
L0079  b        L0258
L0080  str      x20, [x19, #0xd0]
L0081  b        L0258
L0082  str      x20, [x19, #0xd8]
L0083  b        L0258
L0084  str      x20, [x19, #0xe0]
L0085  b        L0258
L0086  str      x20, [x19, #0xe8]
L0087  b        L0258
L0088  str      x20, [x19, #0xf0]
L0089  b        L0258
L0090  str      x20, [x19, #0xf8]
L0091  b        L0258
L0092  str      x20, [x19, #0x100]
L0093  b        L0258
L0094  str      x20, [x19, #0x2f8]
L0095  b        L0258
L0096  str      x20, [x19, #0x300]
L0097  b        L0258
L0098  str      x20, [x19, #0x308]
L0099  b        L0258
L0100  str      x20, [x19, #0x310]
L0101  b        L0258
L0102  str      x20, [x19, #0x318]
L0103  b        L0258
L0104  str      x20, [x19, #0x320]
L0105  b        L0258
L0106  str      x20, [x19, #0x328]
L0107  b        L0258
L0108  str      x20, [x19, #0x108]
L0109  b        L0258
L0110  ldr      x0, [x8]
L0111  ldr      w8, [x0, #0xe0]
L0112  cbnz     w8, L0114
L0113  bl       ext_00016
L0114  mov      x0, x20
L0115  mov      x1, xzr
L0116  bl       FP::ToInt
L0117  str      w0, [x19, #0x1c0]
L0118  b        L0258
L0119  str      x20, [x19, #0x1c8]
L0120  b        L0258
L0121  str      x20, [x19, #0x1d0]
L0122  b        L0258
L0123  str      x20, [x19, #0x1d8]
L0124  b        L0258
L0125  ldr      x0, [x8]
L0126  ldr      w8, [x0, #0xe0]
L0127  cbnz     w8, L0129
L0128  bl       ext_00016
L0129  mov      x0, x20
L0130  mov      x1, xzr
L0131  bl       FP::ToInt
L0132  str      w0, [x19, #0x1e0]
L0133  b        L0258
L0134  ldr      x0, [x8]
L0135  ldr      w8, [x0, #0xe0]
L0136  cbnz     w8, L0138
L0137  bl       ext_00016
L0138  mov      x0, x20
L0139  mov      x1, xzr
L0140  bl       FP::ToInt
L0141  str      w0, [x19, #0x1e4]
L0142  b        L0258
L0143  ldr      x0, [x8]
L0144  ldr      w8, [x0, #0xe0]
L0145  cbnz     w8, L0147
L0146  bl       ext_00016
L0147  mov      x0, x20
L0148  mov      x1, xzr
L0149  bl       FP::ToInt
L0150  str      w0, [x19, #0x1e8]
L0151  b        L0258
L0152  ldr      x0, [x8]
L0153  ldr      w8, [x0, #0xe0]
L0154  cbnz     w8, L0156
L0155  bl       ext_00016
L0156  mov      x0, x20
L0157  mov      x1, xzr
L0158  bl       FP::ToInt
L0159  str      w0, [x19, #0x1ec]
L0160  b        L0258
L0161  ldr      x0, [x8]
L0162  ldr      w8, [x0, #0xe0]
L0163  cbnz     w8, L0165
L0164  bl       ext_00016
L0165  mov      x0, x20
L0166  mov      x1, xzr
L0167  bl       FP::ToInt
L0168  str      w0, [x19, #0x1f0]
L0169  b        L0258
L0170  str      x20, [x19, #0x1f8]
L0171  b        L0258
L0172  str      x20, [x19, #0x200]
L0173  b        L0258
L0174  str      x20, [x19, #0x208]
L0175  b        L0258
L0176  str      x20, [x19, #0x210]
L0177  b        L0258
L0178  str      x20, [x19, #0x218]
L0179  b        L0258
L0180  str      x20, [x19, #0x220]
L0181  b        L0258
L0182  str      x20, [x19, #0x228]
L0183  b        L0258
L0184  str      x20, [x19, #0x230]
L0185  b        L0258
L0186  str      x20, [x19, #0x238]
L0187  b        L0258
L0188  str      x20, [x19, #0x240]
L0189  b        L0258
L0190  str      x20, [x19, #0x248]
L0191  b        L0258
L0192  str      x20, [x19, #0x250]
L0193  b        L0258
L0194  str      x20, [x19, #0x258]
L0195  b        L0258
L0196  str      x20, [x19, #0x260]
L0197  b        L0258
L0198  str      x20, [x19, #0x268]
L0199  b        L0258
L0200  str      x20, [x19, #0x270]
L0201  b        L0258
L0202  str      x20, [x19, #0x298]
L0203  b        L0258
L0204  str      x20, [x19, #0x278]
L0205  b        L0258
L0206  str      x20, [x19, #0x2a0]
L0207  b        L0258
L0208  str      x20, [x19, #0x280]
L0209  b        L0258
L0210  str      x20, [x19, #0x2a8]
L0211  b        L0258
L0212  str      x20, [x19, #0x288]
L0213  b        L0258
L0214  str      x20, [x19, #0x2b0]
L0215  b        L0258
L0216  str      x20, [x19, #0x290]
L0217  b        L0258
L0218  str      x20, [x19, #0x2b8]
L0219  b        L0258
L0220  str      x20, [x19, #0x2c0]
L0221  b        L0258
L0222  str      x20, [x19, #0x2c8]
L0223  b        L0258
L0224  str      x20, [x19, #0x2d0]
L0225  b        L0258
L0226  str      x20, [x19, #0x2d8]
L0227  b        L0258
L0228  str      x20, [x19, #0x2e0]
L0229  b        L0258
L0230  str      x20, [x19, #0x2e8]
L0231  b        L0258
L0232  ldr      x0, [x8]
L0233  ldr      w8, [x0, #0xe0]
L0234  cbnz     w8, L0236
L0235  bl       ext_00016
L0236  mov      x0, x20
L0237  mov      x1, xzr
L0238  bl       FP::ToInt
L0239  str      w0, [x19, #0x2f0]
L0240  b        L0258
L0241  str      x20, [x19, #0x330]
L0242  b        L0258
L0243  str      x20, [x19, #0x338]
L0244  b        L0258
L0245  str      x20, [x19, #0x340]
L0246  b        L0258
L0247  str      x20, [x19, #0x348]
L0248  b        L0258
L0249  str      x20, [x19, #0x350]
L0250  b        L0258
L0251  str      x20, [x19, #0x358]
L0252  b        L0258
L0253  str      x20, [x19, #0x360]
L0254  b        L0258
L0255  str      x20, [x19, #0x368]
L0256  b        L0258
L0257  str      x20, [x19, #0x370]
L0258  ldp      x19, x30, [sp, #0x20]
L0259  ldp      x21, x20, [sp, #0x10]
L0260  ldr      x22, [sp], #0x30
L0261  ret

; 98418  ActorAttrData::CalBigNumberAddVal(oriVal, impactData)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  adrp     x24, ext_00001
L0006  ldrb     w8, [x22, #0xc30]
L0007  ldr      x24, [x24, #0xa50]
L0008  mov      x21, x3
L0009  mov      x19, x2
L0010  mov      x20, x1
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa50]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xc30]
L0017  ldr      x0, [x24]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  mov      w0, wzr
L0022  mov      x1, xzr
L0023  bl       Int128::op_Implicit
L0024  cbz      x21, L0066
L0025  ldr      w8, [x21, #0x10]
L0026  sub      w9, w8, #2
L0027  cmp      w9, #3
L0028  b.hs     L0040
L0029  ldr      x0, [x24]
L0030  ldr      x21, [x21, #0x18]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  mov      x0, x20
L0035  mov      x1, x19
L0036  mov      x2, x21
L0037  mov      x3, xzr
L0038  bl       Int128::op_Multiply
L0039  b        L0050
L0040  cmp      w8, #1
L0041  b.ne     L0050
L0042  ldr      x0, [x24]
L0043  ldr      x21, [x21, #0x18]
L0044  ldr      w8, [x0, #0xe0]
L0045  cbnz     w8, L0047
L0046  bl       ext_00016
L0047  mov      x0, x21
L0048  mov      x1, xzr
L0049  bl       Int128::op_Explicit
L0050  mov      x22, x0
L0051  ldr      x0, [x24]
L0052  mov      x23, x1
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0056
L0055  bl       ext_00016
L0056  mov      x0, x20
L0057  mov      x1, x19
L0058  mov      x2, x22
L0059  mov      x3, x23
L0060  ldp      x19, x30, [sp, #0x30]
L0061  ldp      x21, x20, [sp, #0x20]
L0062  ldp      x23, x22, [sp, #0x10]
L0063  mov      x4, xzr
L0064  ldr      x24, [sp], #0x40
L0065  b        Int128::op_Addition
L0066  bl       ext_00011

; 98419  ActorAttrData::AddAttrCharacteristic(attrChangeCharacteristic)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc31]
L0004  mov      x19, x1
L0005  mov      x21, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x868]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x870]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x878]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xc31]
L0018  ldr      x20, [x21, #0x378]
L0019  cbnz     x20, L0031
L0020  adrp     x8, ext_00184
L0021  ldr      x8, [x8, #0x878]
L0022  adrp     x20, ext_00184
L0023  ldr      x0, [x8]
L0024  ldr      x20, [x20, #0x870]
L0025  bl       ext_00004
L0026  ldr      x1, [x20]
L0027  mov      x20, x0
L0028  bl       ext_00055
L0029  str      x20, [x21, #0x378]
L0030  cbz      x20, L0058
L0031  adrp     x9, ext_00184
L0032  ldr      x9, [x9, #0x868]
L0033  ldr      w10, [x20, #0x1c]
L0034  ldr      x8, [x20, #0x10]
L0035  ldr      x9, [x9]
L0036  add      w10, w10, #1
L0037  str      w10, [x20, #0x1c]
L0038  cbz      x8, L0058
L0039  ldrsw    x10, [x20, #0x18]
L0040  ldr      w11, [x8, #0x18]
L0041  cmp      w10, w11
L0042  b.hs     L0050
L0043  add      w9, w10, #1
L0044  add      x8, x8, x10, lsl #3
L0045  str      w9, [x20, #0x18]
L0046  str      x19, [x8, #0x20]
L0047  ldp      x19, x30, [sp, #0x10]
L0048  ldp      x21, x20, [sp], #0x20
L0049  ret
L0050  ldr      x8, [x9, #0x20]
L0051  mov      x1, x19
L0052  ldp      x19, x30, [sp, #0x10]
L0053  mov      x0, x20
L0054  ldr      x8, [x8, #0xc0]
L0055  ldr      x2, [x8, #0x70]
L0056  ldp      x21, x20, [sp], #0x20
L0057  b        ext_00075
L0058  bl       ext_00011

; 98420  ActorAttrData::CheckAddImpactValue(attrType, addValue)
L0000  b        ActorAttrData::CheckAddAttrCharacteristic

; 98421  ActorAttrData::CheckAddAttrCharacteristic(attrType, addValue)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x19, ext_00000
L0008  ldrb     w8, [x19, #0xc32]
L0009  mov      w20, w1
L0010  mov      x21, x0
L0011  str      x2, [sp]
L0012  tbnz     w8, #0, L0042
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x880]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x888]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x890]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0x898]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0x8a0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0x698]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00184
L0032  ldr      x0, [x0, #0x8a8]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00184
L0035  ldr      x0, [x0, #0x8b0]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00001
L0038  ldr      x0, [x0, #0xaa0]
L0039  bl       ext_00002
L0040  mov      w8, #1
L0041  strb     w8, [x19, #0xc32]
L0042  str      xzr, [sp, #8]
L0043  ldr      x8, [x21, #0x378]
L0044  cbz      x8, L0298
L0045  adrp     x28, ext_00001
L0046  ldr      x28, [x28, #0x698]
L0047  ldr      x0, [x28]
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0051
L0050  bl       ext_00016
L0051  mov      w0, wzr
L0052  mov      x1, xzr
L0053  bl       FP::op_Implicit
L0054  mov      x1, x0
L0055  ldr      x0, [sp]
L0056  mov      x2, xzr
L0057  bl       FP::op_Equality
L0058  tbnz     w0, #0, L0298
L0059  ldr      x0, [x21, #0x380]
L0060  cbz      x0, L0297
L0061  adrp     x8, ext_00184
L0062  ldr      x8, [x8, #0x898]
L0063  add      x2, sp, #8
L0064  mov      w1, w20
L0065  ldr      x3, [x8]
L0066  bl       ext_00185
L0067  tbz      w0, #0, L0097
L0068  mov      x0, x21
L0069  mov      w1, w20
L0070  bl       ActorAttrData::GetAttr
L0071  ldr      x8, [x28]
L0072  ldr      x23, [sp, #8]
L0073  mov      x22, x0
L0074  ldr      w9, [x8, #0xe0]
L0075  cbnz     w9, L0078
L0076  mov      x0, x8
L0077  bl       ext_00016
L0078  mov      x0, x22
L0079  mov      x1, x23
L0080  mov      x2, xzr
L0081  bl       FP::op_Multiply
L0082  mov      x1, x0
L0083  mov      x0, x22
L0084  mov      x2, xzr
L0085  bl       FP::op_Addition
L0086  mov      x2, x0
L0087  mov      x0, x21
L0088  mov      w1, w20
L0089  bl       ActorAttrData::SetAttr
L0090  ldr      x0, [x21, #0x380]
L0091  cbz      x0, L0297
L0092  adrp     x8, ext_00184
L0093  ldr      x8, [x8, #0x890]
L0094  mov      w1, w20
L0095  ldr      x2, [x8]
L0096  bl       ext_00186
L0097  ldr      x0, [x21, #0x378]
L0098  cbz      x0, L0297
L0099  adrp     x29, ext_00184
L0100  adrp     x19, ext_00001
L0101  ldr      x29, [x29, #0x8b0]
L0102  ldr      x19, [x19, #0xaa0]
L0103  mov      w22, wzr
L0104  ldr      w8, [x0, #0x18]
L0105  cmp      w22, w8
L0106  b.ge     L0298
L0107  ldr      x2, [x29]
L0108  mov      w1, w22
L0109  bl       ext_00039
L0110  cbz      x0, L0297
L0111  ldr      w8, [x0, #0x10]
L0112  mov      x23, x0
L0113  cmp      w8, w20
L0114  b.ne     L0294
L0115  ldr      w1, [x23, #0x20]
L0116  mov      x0, x21
L0117  bl       ActorAttrData::GetAttr
L0118  ldr      x8, [x28]
L0119  ldr      x25, [x23, #0x18]
L0120  mov      x24, x0
L0121  ldr      w9, [x8, #0xe0]
L0122  cbnz     w9, L0125
L0123  mov      x0, x8
L0124  bl       ext_00016
L0125  ldr      x0, [sp]
L0126  mov      x1, x25
L0127  mov      x2, xzr
L0128  bl       FP::op_Division
L0129  mov      x25, x0
L0130  mov      w0, wzr
L0131  mov      x1, xzr
L0132  bl       FP::op_Implicit
L0133  mov      x1, x0
L0134  mov      x0, x25
L0135  mov      x2, xzr
L0136  bl       FP::op_GreaterThanOrEqual
L0137  ldr      x8, [x19]
L0138  mov      w26, w0
L0139  ldr      w9, [x8, #0xe0]
L0140  cbnz     w9, L0143
L0141  mov      x0, x8
L0142  bl       ext_00016
L0143  mov      x0, x25
L0144  mov      x1, xzr
L0145  tbz      w26, #0, L0148
L0146  bl       TSMath::Floor
L0147  b        L0149
L0148  bl       TSMath::Ceiling
L0149  mov      x25, x0
L0150  ldr      x0, [x19]
L0151  ldr      w8, [x0, #0xe0]
L0152  cbnz     w8, L0154
L0153  bl       ext_00016
L0154  mov      x0, x25
L0155  mov      x1, xzr
L0156  bl       TSMath::Round
L0157  ldr      x8, [x28]
L0158  ldr      x25, [x23, #0x28]
L0159  mov      x26, x0
L0160  ldr      w9, [x8, #0xe0]
L0161  cbnz     w9, L0164
L0162  mov      x0, x8
L0163  bl       ext_00016
L0164  mov      x0, x26
L0165  mov      x1, x25
L0166  mov      x2, xzr
L0167  bl       FP::op_Multiply
L0168  ldr      x27, [x23, #0x30]
L0169  mov      x25, x0
L0170  mov      w0, wzr
L0171  mov      x1, xzr
L0172  bl       FP::op_Implicit
L0173  mov      x1, x0
L0174  mov      x0, x27
L0175  mov      x2, xzr
L0176  bl       FP::op_Inequality
L0177  tbz      w0, #0, L0189
L0178  ldr      x0, [x28]
L0179  ldr      x27, [x23, #0x30]
L0180  ldr      w8, [x0, #0xe0]
L0181  cbnz     w8, L0183
L0182  bl       ext_00016
L0183  mov      x0, x25
L0184  mov      x1, x27
L0185  mov      x2, xzr
L0186  bl       FP::op_GreaterThan
L0187  tbz      w0, #0, L0189
L0188  ldr      x25, [x23, #0x30]
L0189  ldr      w8, [x23, #0x24]
L0190  cmp      w8, #2
L0191  b.ne     L0281
L0192  ldr      w1, [x23, #0x20]
L0193  mov      x0, x21
L0194  bl       ActorAttrData::GetAttr
L0195  ldr      x8, [x28]
L0196  mov      x27, x0
L0197  ldr      w9, [x8, #0xe0]
L0198  cbnz     w9, L0201
L0199  mov      x0, x8
L0200  bl       ext_00016
L0201  mov      x0, x27
L0202  mov      x1, x25
L0203  mov      x2, xzr
L0204  bl       FP::op_Multiply
L0205  ldr      x8, [x28]
L0206  mov      x25, x0
L0207  mov      x0, x27
L0208  mov      x2, xzr
L0209  ldr      x8, [x8, #0xb8]
L0210  ldr      x1, [x8, #0x60]
L0211  bl       FP::op_LessThan
L0212  tbnz     w0, #0, L0227
L0213  ldr      x0, [x28]
L0214  ldr      w8, [x0, #0xe0]
L0215  cbnz     w8, L0218
L0216  bl       ext_00016
L0217  ldr      x0, [x28]
L0218  ldr      x8, [x0, #0xb8]
L0219  mov      x1, xzr
L0220  ldr      x0, [x8, #0x60]
L0221  bl       FP::op_UnaryNegation
L0222  mov      x1, x0
L0223  mov      x0, x27
L0224  mov      x2, xzr
L0225  bl       FP::op_GreaterThan
L0226  tbz      w0, #0, L0281
L0227  ldr      x0, [x28]
L0228  ldr      x27, [x23, #0x28]
L0229  ldr      w8, [x0, #0xe0]
L0230  cbnz     w8, L0232
L0231  bl       ext_00016
L0232  mov      x0, x26
L0233  mov      x1, x27
L0234  mov      x2, xzr
L0235  bl       FP::op_Multiply
L0236  ldr      x27, [x23, #0x30]
L0237  mov      x26, x0
L0238  mov      w0, wzr
L0239  mov      x1, xzr
L0240  bl       FP::op_Implicit
L0241  mov      x1, x0
L0242  mov      x0, x27
L0243  mov      x2, xzr
L0244  bl       FP::op_Inequality
L0245  tbz      w0, #0, L0257
L0246  ldr      x0, [x28]
L0247  ldr      x27, [x23, #0x30]
L0248  ldr      w8, [x0, #0xe0]
L0249  cbnz     w8, L0251
L0250  bl       ext_00016
L0251  mov      x0, x26
L0252  mov      x1, x27
L0253  mov      x2, xzr
L0254  bl       FP::op_GreaterThan
L0255  tbz      w0, #0, L0257
L0256  ldr      x26, [x23, #0x30]
L0257  ldr      x0, [x21, #0x380]
L0258  cbz      x0, L0297
L0259  adrp     x8, ext_00184
L0260  ldr      w1, [x23, #0x20]
L0261  ldr      x8, [x8, #0x888]
L0262  ldr      x2, [x8]
L0263  bl       ext_00187
L0264  ldr      x8, [x21, #0x380]
L0265  cbz      x8, L0297
L0266  ldr      w1, [x23, #0x20]
L0267  tbz      w0, #0, L0275
L0268  adrp     x9, ext_00184
L0269  ldr      x9, [x9, #0x8a0]
L0270  mov      x0, x8
L0271  mov      x2, x26
L0272  ldr      x3, [x9]
L0273  bl       ext_00188
L0274  b        L0281
L0275  adrp     x9, ext_00184
L0276  ldr      x9, [x9, #0x880]
L0277  mov      x0, x8
L0278  mov      x2, x26
L0279  ldr      x3, [x9]
L0280  bl       ext_00189
L0281  ldr      x0, [x28]
L0282  ldr      w23, [x23, #0x20]
L0283  ldr      w8, [x0, #0xe0]
L0284  cbnz     w8, L0286
L0285  bl       ext_00016
L0286  mov      x0, x24
L0287  mov      x1, x25
L0288  mov      x2, xzr
L0289  bl       FP::op_Addition
L0290  mov      x2, x0
L0291  mov      x0, x21
L0292  mov      w1, w23
L0293  bl       ActorAttrData::SetAttr
L0294  ldr      x0, [x21, #0x378]
L0295  add      w22, w22, #1
L0296  cbnz     x0, L0104
L0297  bl       ext_00011
L0298  ldp      x29, x30, [sp, #0x60]
L0299  ldp      x20, x19, [sp, #0x50]
L0300  ldp      x22, x21, [sp, #0x40]
L0301  ldp      x24, x23, [sp, #0x30]
L0302  ldp      x26, x25, [sp, #0x20]
L0303  ldp      x28, x27, [sp, #0x10]
L0304  add      sp, sp, #0x70
L0305  ret

; 98422  ActorAttrData::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00184
L0005  adrp     x20, ext_00184
L0006  ldrb     w8, [x21, #0xc33]
L0007  ldr      x22, [x22, #0x8b8]
L0008  ldr      x20, [x20, #0x8c0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x8c0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x8b8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xc33]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00190
L0024  str      x20, [x19, #0x380]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ext_00015
