; 100471  DodObjectCompare::Compare(obj1, obj2, stack, error)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x23, ext_00336
L0008  ldrb     w8, [x23, #0xe8]
L0009  mov      x19, x3
L0010  mov      x20, x2
L0011  mov      x21, x1
L0012  mov      x22, x0
L0013  tbnz     w8, #0, L0058
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x7c8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00018
L0018  ldr      x0, [x0, #0xbf0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00332
L0021  ldr      x0, [x0, #0x7d0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00018
L0024  ldr      x0, [x0, #0xb58]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00332
L0027  ldr      x0, [x0, #0x7d8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00018
L0030  ldr      x0, [x0, #0xe08]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00023
L0033  ldr      x0, [x0, #0x5d0]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00332
L0036  ldr      x0, [x0, #0x7e0]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00332
L0039  ldr      x0, [x0, #0x7e8]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00332
L0042  ldr      x0, [x0, #0x7f0]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00332
L0045  ldr      x0, [x0, #0x7f8]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00332
L0048  ldr      x0, [x0, #0x800]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00332
L0051  ldr      x0, [x0, #0x808]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00332
L0054  ldr      x0, [x0, #0x810]
L0055  bl       ext_00002
L0056  mov      w8, #1
L0057  strb     w8, [x23, #0xe8]
L0058  cmp      x22, #0
L0059  cset     w8, eq
L0060  cmp      x21, #0
L0061  cset     w9, eq
L0062  cmp      w8, w9
L0063  b.eq     L0069
L0064  adrp     x8, ext_00332
L0065  ldr      x8, [x8, #0x7f8]
L0066  mov      w0, wzr
L0067  ldr      x8, [x8]
L0068  b        L0106
L0069  cmp      x22, x21
L0070  b.eq     L0119
L0071  cbz      x22, L0434
L0072  mov      x0, x22
L0073  mov      x1, xzr
L0074  bl       ext_00303
L0075  cbz      x21, L0434
L0076  adrp     x27, ext_00018
L0077  ldr      x27, [x27, #0xe08]
L0078  mov      x23, x0
L0079  mov      x0, x21
L0080  mov      x1, xzr
L0081  bl       ext_00303
L0082  ldr      x8, [x27]
L0083  mov      x24, x0
L0084  ldr      w9, [x8, #0xe0]
L0085  cbnz     w9, L0088
L0086  mov      x0, x8
L0087  bl       ext_00016
L0088  mov      x0, x23
L0089  mov      x1, x24
L0090  mov      x2, xzr
L0091  bl       ext_00340
L0092  tbz      w0, #0, L0108
L0093  adrp     x20, ext_00332
L0094  ldr      x20, [x20, #0x800]
L0095  mov      x0, x21
L0096  mov      x1, xzr
L0097  bl       ext_00303
L0098  ldr      x8, [x20]
L0099  mov      x2, x0
L0100  mov      x1, x23
L0101  mov      x0, x8
L0102  mov      x3, xzr
L0103  bl       ext_00324
L0104  mov      x8, x0
L0105  mov      w0, wzr
L0106  str      x8, [x19]
L0107  b        L0120
L0108  cbz      x23, L0434
L0109  mov      x0, x23
L0110  mov      x1, xzr
L0111  bl       ext_00341
L0112  tbz      w0, #0, L0128
L0113  ldr      x8, [x22]
L0114  mov      x0, x22
L0115  mov      x1, x21
L0116  ldp      x9, x2, [x8, #0x138]
L0117  blr      x9
L0118  tbz      w0, #0, L0144
L0119  mov      w0, #1
L0120  ldp      x29, x30, [sp, #0x60]
L0121  ldp      x20, x19, [sp, #0x50]
L0122  ldp      x22, x21, [sp, #0x40]
L0123  ldp      x24, x23, [sp, #0x30]
L0124  ldp      x26, x25, [sp, #0x20]
L0125  ldp      x28, x27, [sp, #0x10]
L0126  add      sp, sp, #0x70
L0127  ret
L0128  adrp     x26, ext_00018
L0129  ldr      x26, [x26, #0xbf0]
L0130  mov      x0, x23
L0131  mov      x1, xzr
L0132  bl       ext_00342
L0133  tbz      w0, #0, L0150
L0134  adrp     x8, ext_00332
L0135  ldr      x8, [x8, #0x7d8]
L0136  ldr      x10, [x22]
L0137  ldr      x8, [x8]
L0138  ldrb     w11, [x10, #0x130]
L0139  ldrb     w9, [x8, #0x130]
L0140  cmp      w11, w9
L0141  b.hs     L0281
L0142  mov      x22, xzr
L0143  b        L0286
L0144  adrp     x8, ext_00332
L0145  ldr      x8, [x8, #0x7e0]
L0146  mov      x1, x22
L0147  mov      x2, x21
L0148  ldr      x0, [x8]
L0149  b        L0102
L0150  mov      x0, x23
L0151  mov      x1, xzr
L0152  bl       ext_00343
L0153  tbz      w0, #0, L0436
L0154  ldr      x8, [x23]
L0155  mov      x0, x23
L0156  ldr      x9, [x8, #0x3a8]
L0157  ldr      x1, [x8, #0x3b0]
L0158  blr      x9
L0159  ldr      x8, [x23]
L0160  tbz      w0, #0, L0339
L0161  ldr      x9, [x8, #0x428]
L0162  ldr      x1, [x8, #0x430]
L0163  adrp     x24, ext_00332
L0164  ldr      x24, [x24, #0x7d0]
L0165  mov      x0, x23
L0166  blr      x9
L0167  ldr      x8, [x27]
L0168  ldr      x25, [x24]
L0169  mov      x24, x0
L0170  ldr      w9, [x8, #0xe0]
L0171  cbnz     w9, L0174
L0172  mov      x0, x8
L0173  bl       ext_00016
L0174  mov      x0, x25
L0175  mov      x1, xzr
L0176  bl       ext_00304
L0177  mov      x1, x0
L0178  mov      x0, x24
L0179  mov      x2, xzr
L0180  bl       ext_00305
L0181  tbz      w0, #0, L0403
L0182  adrp     x8, ext_00332
L0183  ldr      x8, [x8, #0x7e8]
L0184  adrp     x24, ext_00332
L0185  mov      x0, x23
L0186  mov      x2, xzr
L0187  ldr      x1, [x8]
L0188  ldr      x24, [x24, #0x808]
L0189  bl       ext_00344
L0190  ldr      x1, [x24]
L0191  mov      x24, x0
L0192  mov      x0, x23
L0193  mov      x2, xzr
L0194  bl       ext_00344
L0195  cbz      x0, L0434
L0196  mov      x1, xzr
L0197  bl       ext_00345
L0198  cbz      x24, L0434
L0199  mov      x23, x0
L0200  mov      x0, x24
L0201  mov      x1, xzr
L0202  bl       ext_00345
L0203  cbz      x0, L0434
L0204  mov      x1, x22
L0205  mov      x2, xzr
L0206  mov      x3, xzr
L0207  mov      x24, x0
L0208  bl       ext_00346
L0209  cbz      x0, L0434
L0210  ldr      x8, [x0]
L0211  ldr      x1, [x26]
L0212  ldr      x8, [x8, #0x40]
L0213  ldr      x9, [x1, #0x40]
L0214  cmp      x8, x9
L0215  b.ne     L0457
L0216  bl       ext_00347
L0217  ldr      w27, [x0]
L0218  mov      x0, x24
L0219  mov      x1, x21
L0220  mov      x2, xzr
L0221  mov      x3, xzr
L0222  bl       ext_00346
L0223  cbz      x0, L0434
L0224  ldr      x8, [x0]
L0225  ldr      x1, [x26]
L0226  ldr      x8, [x8, #0x40]
L0227  ldr      x9, [x1, #0x40]
L0228  cmp      x8, x9
L0229  b.ne     L0457
L0230  bl       ext_00347
L0231  ldr      w24, [x0]
L0232  cmp      w27, w24
L0233  b.ne     L0421
L0234  cmp      w27, #1
L0235  b.lt     L0119
L0236  adrp     x29, ext_00018
L0237  ldr      x29, [x29, #0xb58]
L0238  mov      w28, wzr
L0239  ldr      x0, [x29]
L0240  mov      w1, #1
L0241  bl       ext_00007
L0242  mov      x24, x0
L0243  ldr      x0, [x26]
L0244  add      x1, sp, #0xc
L0245  str      w28, [sp, #0xc]
L0246  bl       ext_00040
L0247  cbz      x24, L0434
L0248  mov      x25, x0
L0249  cbz      x0, L0255
L0250  ldr      x8, [x24]
L0251  mov      x0, x25
L0252  ldr      x1, [x8, #0x40]
L0253  bl       ext_00019
L0254  cbz      x0, L0454
L0255  ldr      w8, [x24, #0x18]
L0256  cbz      w8, L0435
L0257  str      x25, [x24, #0x20]
L0258  cbz      x23, L0434
L0259  mov      x0, x23
L0260  mov      x1, x22
L0261  mov      x2, x24
L0262  mov      x3, xzr
L0263  bl       ext_00346
L0264  mov      x25, x0
L0265  mov      x0, x23
L0266  mov      x1, x21
L0267  mov      x2, x24
L0268  mov      x3, xzr
L0269  bl       ext_00346
L0270  mov      x1, x0
L0271  mov      x0, x25
L0272  mov      x2, x20
L0273  mov      x3, x19
L0274  bl       L0000
L0275  tbz      w0, #0, L0401
L0276  add      w28, w28, #1
L0277  cmp      w27, w28
L0278  mov      w0, #1
L0279  b.ne     L0239
L0280  b        L0120
L0281  ldr      x10, [x10, #0xc8]
L0282  add      x10, x10, x9, lsl #3
L0283  ldur     x10, [x10, #-8]
L0284  cmp      x10, x8
L0285  csel     x22, x22, xzr, eq
L0286  ldr      x10, [x21]
L0287  ldrb     w11, [x10, #0x130]
L0288  cmp      w11, w9
L0289  b.hs     L0293
L0290  mov      x21, xzr
L0291  cbnz     x22, L0299
L0292  b        L0434
L0293  ldr      x10, [x10, #0xc8]
L0294  add      x9, x10, x9, lsl #3
L0295  ldur     x9, [x9, #-8]
L0296  cmp      x9, x8
L0297  csel     x21, x21, xzr, eq
L0298  cbz      x22, L0434
L0299  mov      x0, x22
L0300  mov      x1, xzr
L0301  bl       ext_00348
L0302  cbz      x21, L0434
L0303  mov      w23, w0
L0304  mov      x0, x21
L0305  mov      x1, xzr
L0306  bl       ext_00348
L0307  mov      w24, w0
L0308  mov      x0, x22
L0309  mov      x1, xzr
L0310  bl       ext_00348
L0311  cmp      w23, w24
L0312  b.ne     L0380
L0313  cmp      w0, #1
L0314  b.lt     L0119
L0315  mov      w23, wzr
L0316  mov      x0, x22
L0317  mov      w1, w23
L0318  mov      x2, xzr
L0319  bl       ext_00349
L0320  mov      x24, x0
L0321  mov      x0, x21
L0322  mov      w1, w23
L0323  mov      x2, xzr
L0324  bl       ext_00349
L0325  mov      x1, x0
L0326  mov      x0, x24
L0327  mov      x2, x20
L0328  mov      x3, x19
L0329  bl       L0000
L0330  tbz      w0, #0, L0401
L0331  mov      x0, x22
L0332  mov      x1, xzr
L0333  add      w23, w23, #1
L0334  bl       ext_00348
L0335  cmp      w23, w0
L0336  mov      w0, #1
L0337  b.lt     L0316
L0338  b        L0120
L0339  ldr      x9, [x8, #0x678]
L0340  ldr      x2, [x8, #0x680]
L0341  mov      w1, #0x34
L0342  mov      x0, x23
L0343  blr      x9
L0344  cbz      x0, L0434
L0345  ldr      w8, [x0, #0x18]
L0346  mov      x23, x0
L0347  cmp      w8, #1
L0348  b.lt     L0119
L0349  mov      w26, wzr
L0350  cmp      w26, w8
L0351  b.hs     L0435
L0352  add      x8, x23, w26, sxtw #3
L0353  ldr      x24, [x8, #0x20]
L0354  cbz      x24, L0434
L0355  ldr      x8, [x24]
L0356  mov      x0, x24
L0357  mov      x1, x22
L0358  ldr      x9, [x8, #0x2a8]
L0359  ldr      x2, [x8, #0x2b0]
L0360  blr      x9
L0361  ldr      x8, [x24]
L0362  mov      x25, x0
L0363  mov      x0, x24
L0364  mov      x1, x21
L0365  ldr      x9, [x8, #0x2a8]
L0366  ldr      x2, [x8, #0x2b0]
L0367  blr      x9
L0368  mov      x1, x0
L0369  mov      x0, x25
L0370  mov      x2, x20
L0371  mov      x3, x19
L0372  bl       L0000
L0373  tbz      w0, #0, L0401
L0374  ldr      w8, [x23, #0x18]
L0375  add      w26, w26, #1
L0376  mov      w0, #1
L0377  cmp      w26, w8
L0378  b.lt     L0350
L0379  b        L0120
L0380  ldr      x8, [x26]
L0381  adrp     x22, ext_00332
L0382  ldr      x22, [x22, #0x7f0]
L0383  str      w0, [sp, #0xc]
L0384  add      x1, sp, #0xc
L0385  mov      x0, x8
L0386  bl       ext_00040
L0387  mov      x20, x0
L0388  mov      x0, x21
L0389  mov      x1, xzr
L0390  bl       ext_00348
L0391  ldr      x8, [x26]
L0392  str      w0, [sp, #8]
L0393  add      x1, sp, #8
L0394  mov      x0, x8
L0395  bl       ext_00040
L0396  ldr      x8, [x22]
L0397  mov      x2, x0
L0398  mov      x0, x8
L0399  mov      x1, x20
L0400  b        L0102
L0401  mov      w0, wzr
L0402  b        L0120
L0403  adrp     x8, ext_00332
L0404  ldr      x0, [x27]
L0405  ldr      x8, [x8, #0x7c8]
L0406  ldr      w9, [x0, #0xe0]
L0407  ldr      x20, [x8]
L0408  cbnz     w9, L0410
L0409  bl       ext_00016
L0410  mov      x0, x20
L0411  mov      x1, xzr
L0412  bl       ext_00304
L0413  mov      x1, x0
L0414  mov      x0, x24
L0415  mov      x2, xzr
L0416  bl       ext_00305
L0417  tbnz     w0, #0, L0119
L0418  adrp     x8, ext_00023
L0419  ldr      x8, [x8, #0x5d0]
L0420  b        L0066
L0421  ldr      x0, [x26]
L0422  adrp     x21, ext_00332
L0423  ldr      x21, [x21, #0x810]
L0424  add      x1, sp, #0xc
L0425  str      w27, [sp, #0xc]
L0426  bl       ext_00040
L0427  mov      x20, x0
L0428  ldr      x0, [x26]
L0429  add      x1, sp, #8
L0430  str      w24, [sp, #8]
L0431  bl       ext_00040
L0432  ldr      x8, [x21]
L0433  b        L0397
L0434  bl       ext_00011
L0435  bl       ext_00012
L0436  adrp     x0, ext_00023
L0437  ldr      x0, [x0, #0x3e0]
L0438  bl       ext_00025
L0439  bl       ext_00004
L0440  mov      x19, x0
L0441  adrp     x0, ext_00332
L0442  ldr      x0, [x0, #0x818]
L0443  bl       ext_00025
L0444  mov      x1, x0
L0445  mov      x0, x19
L0446  mov      x2, xzr
L0447  bl       ext_00350
L0448  adrp     x0, ext_00332
L0449  ldr      x0, [x0, #0x820]
L0450  bl       ext_00025
L0451  mov      x1, x0
L0452  mov      x0, x19
L0453  bl       ext_00021
L0454  bl       ext_00020
L0455  mov      x1, xzr
L0456  bl       ext_00021
L0457  bl       ext_00111
