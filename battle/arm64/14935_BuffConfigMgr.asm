; 100698  BuffConfigMgr::.ctor()
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  adrp     x29, ext_00000
L0008  adrp     x28, ext_00137
L0009  adrp     x20, ext_00137
L0010  adrp     x27, ext_00137
L0011  adrp     x21, ext_00137
L0012  adrp     x26, ext_00137
L0013  adrp     x25, ext_00137
L0014  adrp     x23, ext_00137
L0015  adrp     x22, ext_00137
L0016  adrp     x24, ext_00137
L0017  ldr      x28, [x28, #0x6e8]
L0018  ldr      x20, [x20, #0x6f0]
L0019  ldr      x27, [x27, #0x6f8]
L0020  ldr      x21, [x21, #0x700]
L0021  ldrb     w8, [x29, #0x7e3]
L0022  ldr      x26, [x26, #0x708]
L0023  ldr      x25, [x25, #0x710]
L0024  ldr      x23, [x23, #0x718]
L0025  ldr      x22, [x22, #0x720]
L0026  ldr      x24, [x24, #0x728]
L0027  mov      x19, x0
L0028  tbnz     w8, #0, L0130
L0029  adrp     x0, ext_00018
L0030  ldr      x0, [x0, #0xb50]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00023
L0033  ldr      x0, [x0, #0x498]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00137
L0036  ldr      x0, [x0, #0x730]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00137
L0039  ldr      x0, [x0, #0x718]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00137
L0042  ldr      x0, [x0, #0x738]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00137
L0045  ldr      x0, [x0, #0x740]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00137
L0048  ldr      x0, [x0, #0x748]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00137
L0051  ldr      x0, [x0, #0x750]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00137
L0054  ldr      x0, [x0, #0x6f0]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00137
L0057  ldr      x0, [x0, #0x700]
L0058  bl       ext_00002
L0059  adrp     x0, ext_00137
L0060  ldr      x0, [x0, #0x6f8]
L0061  bl       ext_00002
L0062  adrp     x0, ext_00137
L0063  ldr      x0, [x0, #0x6e8]
L0064  bl       ext_00002
L0065  adrp     x0, ext_00137
L0066  ldr      x0, [x0, #0x720]
L0067  bl       ext_00002
L0068  adrp     x0, ext_00018
L0069  ldr      x0, [x0, #0xbf0]
L0070  bl       ext_00002
L0071  adrp     x0, ext_00137
L0072  ldr      x0, [x0, #0x758]
L0073  bl       ext_00002
L0074  adrp     x0, ext_00137
L0075  ldr      x0, [x0, #0x6c8]
L0076  bl       ext_00002
L0077  adrp     x0, ext_00137
L0078  ldr      x0, [x0, #0x760]
L0079  bl       ext_00002
L0080  adrp     x0, ext_00137
L0081  ldr      x0, [x0, #0x768]
L0082  bl       ext_00002
L0083  adrp     x0, ext_00137
L0084  ldr      x0, [x0, #0x770]
L0085  bl       ext_00002
L0086  adrp     x0, ext_00137
L0087  ldr      x0, [x0, #0x778]
L0088  bl       ext_00002
L0089  adrp     x0, ext_00018
L0090  ldr      x0, [x0, #0xb58]
L0091  bl       ext_00002
L0092  adrp     x0, ext_00137
L0093  ldr      x0, [x0, #0x780]
L0094  bl       ext_00002
L0095  adrp     x0, ext_00137
L0096  ldr      x0, [x0, #0x788]
L0097  bl       ext_00002
L0098  adrp     x0, ext_00137
L0099  ldr      x0, [x0, #0x790]
L0100  bl       ext_00002
L0101  adrp     x0, ext_00137
L0102  ldr      x0, [x0, #0x480]
L0103  bl       ext_00002
L0104  adrp     x0, ext_00137
L0105  ldr      x0, [x0, #0x798]
L0106  bl       ext_00002
L0107  adrp     x0, ext_00137
L0108  ldr      x0, [x0, #0x710]
L0109  bl       ext_00002
L0110  adrp     x0, ext_00137
L0111  ldr      x0, [x0, #0x708]
L0112  bl       ext_00002
L0113  adrp     x0, ext_00137
L0114  ldr      x0, [x0, #0x7a0]
L0115  bl       ext_00002
L0116  adrp     x0, ext_00137
L0117  ldr      x0, [x0, #0x7a8]
L0118  bl       ext_00002
L0119  adrp     x0, ext_00137
L0120  ldr      x0, [x0, #0x728]
L0121  bl       ext_00002
L0122  adrp     x0, ext_00137
L0123  ldr      x0, [x0, #0x7b0]
L0124  bl       ext_00002
L0125  adrp     x0, ext_00137
L0126  ldr      x0, [x0, #0x7b8]
L0127  bl       ext_00002
L0128  mov      w8, #1
L0129  strb     w8, [x29, #0x7e3]
L0130  ldr      x0, [x28]
L0131  str      xzr, [sp, #0x18]
L0132  bl       ext_00004
L0133  ldr      x1, [x20]
L0134  mov      x20, x0
L0135  bl       ext_00006
L0136  str      x20, [x19, #0x10]
L0137  ldr      x0, [x27]
L0138  bl       ext_00004
L0139  ldr      x1, [x21]
L0140  mov      x21, x0
L0141  bl       ext_00302
L0142  mov      x20, x19
L0143  str      x21, [x20, #0x18]!
L0144  ldr      x0, [x26]
L0145  bl       ext_00004
L0146  ldr      x1, [x25]
L0147  mov      x21, x0
L0148  bl       ext_00379
L0149  str      x21, [x19, #0x20]
L0150  ldr      x0, [x23]
L0151  mov      w1, #0x22
L0152  bl       ext_00007
L0153  str      x0, [x19, #0x28]
L0154  ldr      x1, [x22]
L0155  mov      x0, x19
L0156  bl       ext_00167
L0157  ldr      x0, [x24]
L0158  ldr      x21, [x19, #0x20]
L0159  ldr      w8, [x0, #0xe0]
L0160  cbnz     w8, L0163
L0161  bl       ext_00016
L0162  ldr      x0, [x24]
L0163  ldr      x8, [x0, #0xb8]
L0164  ldr      x22, [x8, #8]
L0165  cbnz     x22, L0186
L0166  adrp     x25, ext_00137
L0167  adrp     x22, ext_00137
L0168  ldr      w8, [x0, #0xe0]
L0169  ldr      x25, [x25, #0x738]
L0170  ldr      x22, [x22, #0x7a0]
L0171  cbnz     w8, L0174
L0172  bl       ext_00016
L0173  ldr      x0, [x24]
L0174  ldr      x8, [x0, #0xb8]
L0175  ldr      x0, [x25]
L0176  ldr      x23, [x8]
L0177  bl       ext_00004
L0178  ldr      x2, [x22]
L0179  mov      x1, x23
L0180  mov      x3, xzr
L0181  mov      x22, x0
L0182  bl       ext_00380
L0183  ldr      x8, [x24]
L0184  ldr      x8, [x8, #0xb8]
L0185  str      x22, [x8, #8]
L0186  cbz      x21, L0450
L0187  adrp     x8, ext_00137
L0188  ldr      x8, [x8, #0x798]
L0189  mov      x0, x21
L0190  mov      x1, x22
L0191  ldr      x2, [x8]
L0192  bl       ext_00381
L0193  ldr      x0, [x24]
L0194  ldr      w8, [x0, #0xe0]
L0195  cbnz     w8, L0198
L0196  bl       ext_00016
L0197  ldr      x0, [x24]
L0198  ldr      x8, [x0, #0xb8]
L0199  adrp     x27, ext_00137
L0200  ldr      x21, [x8, #0x10]
L0201  ldr      x27, [x27, #0x480]
L0202  cbnz     x21, L0223
L0203  adrp     x23, ext_00137
L0204  adrp     x21, ext_00137
L0205  ldr      w8, [x0, #0xe0]
L0206  ldr      x23, [x23, #0x740]
L0207  ldr      x21, [x21, #0x7a8]
L0208  cbnz     w8, L0211
L0209  bl       ext_00016
L0210  ldr      x0, [x24]
L0211  ldr      x8, [x0, #0xb8]
L0212  ldr      x0, [x23]
L0213  ldr      x22, [x8]
L0214  bl       ext_00004
L0215  ldr      x2, [x21]
L0216  mov      x1, x22
L0217  mov      x3, xzr
L0218  mov      x21, x0
L0219  bl       ext_00391
L0220  ldr      x8, [x24]
L0221  ldr      x8, [x8, #0xb8]
L0222  str      x21, [x8, #0x10]
L0223  ldr      x0, [x27]
L0224  adrp     x23, ext_00137
L0225  adrp     x22, ext_00137
L0226  ldr      w8, [x0, #0xe0]
L0227  ldr      x23, [x23, #0x780]
L0228  ldr      x22, [x22, #0x790]
L0229  cbnz     w8, L0231
L0230  bl       ext_00016
L0231  ldr      x2, [x23]
L0232  mov      x0, x20
L0233  mov      x1, x21
L0234  bl       ext_00392
L0235  ldr      x0, [x22]
L0236  bl       ext_00393
L0237  cbz      x0, L0314
L0238  ldr      w8, [x0, #0x18]
L0239  mov      x20, x0
L0240  cmp      w8, #1
L0241  b.lt     L0349
L0242  adrp     x25, ext_00137
L0243  adrp     x26, ext_00018
L0244  adrp     x28, ext_00018
L0245  adrp     x29, ext_00137
L0246  ldr      x25, [x25, #0x770]
L0247  ldr      x26, [x26, #0xb58]
L0248  ldr      x28, [x28, #0xbf0]
L0249  ldr      x29, [x29, #0x7b8]
L0250  mov      w21, wzr
L0251  ldr      x2, [x25]
L0252  mov      x0, x20
L0253  mov      w1, w21
L0254  bl       ext_00039
L0255  cbz      x0, L0450
L0256  ldr      w23, [x0, #0x10]
L0257  sub      w8, w23, #1
L0258  cmp      w8, #0x20
L0259  b.ls     L0290
L0260  ldr      x0, [x26]
L0261  mov      w1, #1
L0262  bl       ext_00007
L0263  mov      x22, x0
L0264  ldr      x0, [x28]
L0265  add      x1, sp, #0x14
L0266  str      w23, [sp, #0x14]
L0267  bl       ext_00040
L0268  cbz      x22, L0450
L0269  mov      x23, x0
L0270  cbz      x0, L0276
L0271  ldr      x8, [x22]
L0272  mov      x0, x23
L0273  ldr      x1, [x8, #0x40]
L0274  bl       ext_00019
L0275  cbz      x0, L0452
L0276  ldr      w8, [x22, #0x18]
L0277  cbz      w8, L0451
L0278  str      x23, [x22, #0x20]
L0279  adrp     x8, ext_00023
L0280  ldr      x8, [x8, #0x498]
L0281  ldr      x0, [x8]
L0282  ldr      w8, [x0, #0xe0]
L0283  cbnz     w8, L0285
L0284  bl       ext_00016
L0285  ldr      x0, [x29]
L0286  mov      x1, x22
L0287  mov      x2, xzr
L0288  bl       ext_00262
L0289  b        L0309
L0290  ldr      x2, [x25]
L0291  ldr      x24, [x19, #0x28]
L0292  mov      x0, x20
L0293  mov      w1, w21
L0294  bl       ext_00039
L0295  cbz      x24, L0450
L0296  mov      x22, x0
L0297  cbz      x0, L0303
L0298  ldr      x8, [x24]
L0299  mov      x0, x22
L0300  ldr      x1, [x8, #0x40]
L0301  bl       ext_00019
L0302  cbz      x0, L0452
L0303  ldr      w8, [x24, #0x18]
L0304  cmp      w23, w8
L0305  b.hs     L0451
L0306  sxtw     x8, w23
L0307  add      x8, x24, x8, lsl #3
L0308  str      x22, [x8, #0x20]
L0309  ldr      w8, [x20, #0x18]
L0310  add      w21, w21, #1
L0311  cmp      w21, w8
L0312  b.lt     L0251
L0313  b        L0349
L0314  adrp     x8, ext_00018
L0315  ldr      x8, [x8, #0xb50]
L0316  ldr      x20, [x8]
L0317  ldr      x8, [x20, #0x38]
L0318  cbnz     x8, L0322
L0319  mov      x0, x20
L0320  bl       ext_00068
L0321  ldr      x8, [x20, #0x38]
L0322  ldr      x0, [x8, #0x10]
L0323  ldrb     w8, [x0, #0x135]
L0324  tbnz     w8, #0, L0326
L0325  bl       ext_00069
L0326  ldr      w8, [x0, #0xe0]
L0327  cbnz     w8, L0329
L0328  bl       ext_00016
L0329  ldr      x8, [x20, #0x38]
L0330  ldr      x0, [x8, #0x10]
L0331  ldrb     w8, [x0, #0x135]
L0332  tbnz     w8, #0, L0334
L0333  bl       ext_00069
L0334  adrp     x8, ext_00023
L0335  ldr      x8, [x8, #0x498]
L0336  ldr      x9, [x0, #0xb8]
L0337  adrp     x21, ext_00137
L0338  ldr      x8, [x8]
L0339  ldr      x20, [x9]
L0340  ldr      w10, [x8, #0xe0]
L0341  ldr      x21, [x21, #0x7b0]
L0342  cbnz     w10, L0345
L0343  mov      x0, x8
L0344  bl       ext_00016
L0345  ldr      x0, [x21]
L0346  mov      x1, x20
L0347  mov      x2, xzr
L0348  bl       ext_00262
L0349  ldp      x9, x19, [x19, #0x10]
L0350  ldr      x0, [x27]
L0351  adrp     x21, ext_00137
L0352  str      x9, [sp, #8]
L0353  ldr      w8, [x0, #0xe0]
L0354  ldr      x21, [x21, #0x788]
L0355  cbnz     w8, L0357
L0356  bl       ext_00016
L0357  ldr      x0, [x21]
L0358  bl       ext_00393
L0359  cbz      x0, L0450
L0360  ldr      w8, [x0, #0x18]
L0361  mov      x20, x0
L0362  cmp      w8, #1
L0363  str      w8, [sp, #0x10]
L0364  b.lt     L0442
L0365  adrp     x29, ext_00137
L0366  adrp     x28, ext_00137
L0367  ldr      x29, [x29, #0x750]
L0368  ldr      x28, [x28, #0x758]
L0369  mov      w22, wzr
L0370  adrp     x8, ext_00137
L0371  ldr      x8, [x8, #0x778]
L0372  mov      x0, x20
L0373  mov      w1, w22
L0374  ldr      x2, [x8]
L0375  bl       ext_00039
L0376  cbz      x0, L0450
L0377  adrp     x8, ext_00137
L0378  ldr      w23, [x0, #0x10]
L0379  ldr      x8, [x8, #0x730]
L0380  mov      x26, x0
L0381  ldr      x0, [x8]
L0382  bl       ext_00004
L0383  mov      x24, x0
L0384  bl       BuffConfigClient::.ctor
L0385  cbz      x24, L0450
L0386  ldr      x25, [x24, #0x18]
L0387  str      x26, [x24, #0x10]
L0388  lsl      x26, x23, #0x20
L0389  mov      w21, #1
L0390  ldr      x0, [x27]
L0391  ldr      w8, [x0, #0xe0]
L0392  cbnz     w8, L0394
L0393  bl       ext_00016
L0394  cbz      x19, L0450
L0395  ldr      x3, [x29]
L0396  mov      w8, w21
L0397  orr      x1, x26, x8
L0398  add      x2, sp, #0x18
L0399  mov      x0, x19
L0400  bl       ext_00299
L0401  tbz      w0, #0, L0426
L0402  cbz      x25, L0450
L0403  ldr      w10, [x25, #0x1c]
L0404  ldr      x1, [sp, #0x18]
L0405  ldr      x8, [x25, #0x10]
L0406  ldr      x9, [x28]
L0407  add      w10, w10, #1
L0408  str      w10, [x25, #0x1c]
L0409  cbz      x8, L0450
L0410  ldrsw    x10, [x25, #0x18]
L0411  ldr      w11, [x8, #0x18]
L0412  cmp      w10, w11
L0413  b.hs     L0419
L0414  add      w9, w10, #1
L0415  add      x8, x8, x10, lsl #3
L0416  str      w9, [x25, #0x18]
L0417  str      x1, [x8, #0x20]
L0418  b        L0424
L0419  ldr      x8, [x9, #0x20]
L0420  mov      x0, x25
L0421  ldr      x8, [x8, #0xc0]
L0422  ldr      x2, [x8, #0x70]
L0423  bl       ext_00075
L0424  add      w21, w21, #1
L0425  b        L0390
L0426  cbz      x25, L0450
L0427  ldr      w8, [x25, #0x18]
L0428  cmp      w8, #1
L0429  b.lt     L0438
L0430  ldr      x0, [sp, #8]
L0431  cbz      x0, L0450
L0432  adrp     x8, ext_00137
L0433  ldr      x8, [x8, #0x748]
L0434  mov      w1, w23
L0435  mov      x2, x24
L0436  ldr      x3, [x8]
L0437  bl       ext_00090
L0438  ldr      w8, [sp, #0x10]
L0439  add      w22, w22, #1
L0440  cmp      w22, w8
L0441  b.ne     L0370
L0442  ldp      x29, x30, [sp, #0x70]
L0443  ldp      x20, x19, [sp, #0x60]
L0444  ldp      x22, x21, [sp, #0x50]
L0445  ldp      x24, x23, [sp, #0x40]
L0446  ldp      x26, x25, [sp, #0x30]
L0447  ldp      x28, x27, [sp, #0x20]
L0448  add      sp, sp, #0x80
L0449  ret
L0450  bl       ext_00011
L0451  bl       ext_00012
L0452  bl       ext_00020
L0453  mov      x1, xzr
L0454  bl       ext_00021

; 100699  BuffConfigMgr::GetBuffConfig(buffID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x7e4]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x7c0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x7e4]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x10]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_00137
L0017  ldr      x8, [x8, #0x7c0]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_00013
L0022  ldr      x8, [sp, #8]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     x0, x8, xzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_00011

; 100700  BuffConfigMgr::GetBuffForbidRule(buffStateId)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x28]
L0002  cbz      x8, L0010
L0003  ldr      w9, [x8, #0x18]
L0004  cmp      w9, w1
L0005  b.ls     L0011
L0006  add      x8, x8, w1, sxtw #3
L0007  ldr      x0, [x8, #0x20]
L0008  ldr      x30, [sp], #0x10
L0009  ret
L0010  bl       ext_00011
L0011  bl       ext_00012

; 100701  BuffConfigMgr::GetBuffGlobalAttrCfg(globalID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x7e5]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x7c8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x7e5]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x20]
L0015  cbz      x0, L0030
L0016  adrp     x8, ext_00137
L0017  ldr      x8, [x8, #0x7c8]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  mov      w3, wzr
L0021  ldr      x4, [x8]
L0022  bl       ext_00382
L0023  ldr      x8, [sp, #8]
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  tst      w0, #1
L0027  csel     x0, x8, xzr, ne
L0028  add      sp, sp, #0x30
L0029  ret
L0030  bl       ext_00011
