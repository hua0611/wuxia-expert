; 100589  ProfilerSnapManager::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00332
L0005  adrp     x20, ext_00332
L0006  ldrb     w8, [x21, #0x11e]
L0007  ldr      x22, [x22, #0x910]
L0008  ldr      x20, [x20, #0x918]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x918]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x910]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x11e]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00027
L0024  str      x20, [x19, #0x18]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        BattleSystem::.ctor

; 100590  ProfilerSnapManager::AddEntity(frameId, entity)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  ldrb     w8, [x22, #0x11f]
L0005  mov      x19, x2
L0006  mov      w21, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x920]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x928]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x930]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x938]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00332
L0022  ldr      x0, [x0, #0x940]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x22, #0x11f]
L0026  str      xzr, [sp, #8]
L0027  ldr      x0, [x20, #0x18]
L0028  cbz      x0, L0072
L0029  adrp     x8, ext_00332
L0030  ldr      x8, [x8, #0x928]
L0031  add      x2, sp, #8
L0032  mov      w1, w21
L0033  ldr      x3, [x8]
L0034  bl       ext_00032
L0035  tbnz     w0, #0, L0054
L0036  adrp     x8, ext_00332
L0037  ldr      x8, [x8, #0x940]
L0038  adrp     x22, ext_00332
L0039  ldr      x0, [x8]
L0040  ldr      x22, [x22, #0x930]
L0041  bl       ext_00004
L0042  ldr      x1, [x22]
L0043  mov      x22, x0
L0044  bl       ext_00027
L0045  str      x22, [sp, #8]
L0046  ldr      x0, [x20, #0x18]
L0047  cbz      x0, L0072
L0048  adrp     x8, ext_00332
L0049  ldr      x8, [x8, #0x938]
L0050  mov      w1, w21
L0051  mov      x2, x22
L0052  ldr      x3, [x8]
L0053  bl       ext_00363
L0054  cbz      x19, L0072
L0055  ldr      x21, [sp, #8]
L0056  ldr      w22, [x19, #0x18]
L0057  mov      x0, x20
L0058  mov      x1, x19
L0059  bl       ProfilerSnapManager::GetObjectSerialData
L0060  cbz      x21, L0072
L0061  adrp     x8, ext_00332
L0062  ldr      x8, [x8, #0x920]
L0063  mov      x2, x0
L0064  mov      x0, x21
L0065  mov      w1, w22
L0066  ldr      x3, [x8]
L0067  bl       ext_00033
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldp      x21, x20, [sp, #0x10]
L0070  ldr      x22, [sp], #0x30
L0071  ret
L0072  bl       ext_00011

; 100591  ProfilerSnapManager::GetObjectSerialData(obj)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x23, ext_00336
L0008  adrp     x22, ext_00023
L0009  adrp     x21, ext_00023
L0010  ldrb     w8, [x23, #0x120]
L0011  ldr      x22, [x22, #0x970]
L0012  ldr      x21, [x21, #0x978]
L0013  mov      x19, x1
L0014  mov      x20, x0
L0015  tbnz     w8, #0, L0060
L0016  adrp     x0, ext_00018
L0017  ldr      x0, [x0, #0xd90]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x948]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00332
L0023  ldr      x0, [x0, #0x950]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00023
L0026  ldr      x0, [x0, #0x978]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00023
L0029  ldr      x0, [x0, #0x970]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0x698]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00332
L0035  ldr      x0, [x0, #0x958]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00332
L0038  ldr      x0, [x0, #0x960]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00332
L0041  ldr      x0, [x0, #0x968]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00359
L0044  ldr      x0, [x0, #0xc10]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00332
L0047  ldr      x0, [x0, #0x970]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00332
L0050  ldr      x0, [x0, #0x978]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00332
L0053  ldr      x0, [x0, #0x980]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00359
L0056  ldr      x0, [x0, #0x3a8]
L0057  bl       ext_00002
L0058  mov      w8, #1
L0059  strb     w8, [x23, #0x120]
L0060  ldr      x0, [x22]
L0061  str      xzr, [sp, #8]
L0062  bl       ext_00004
L0063  ldr      x1, [x21]
L0064  mov      x21, x0
L0065  bl       ext_00056
L0066  cbz      x19, L0556
L0067  mov      x0, x19
L0068  mov      x1, xzr
L0069  bl       ext_00303
L0070  cbz      x0, L0556
L0071  ldr      x8, [x0]
L0072  mov      w1, #0x14
L0073  ldr      x9, [x8, #0x678]
L0074  ldr      x2, [x8, #0x680]
L0075  blr      x9
L0076  cbz      x0, L0556
L0077  adrp     x26, ext_00332
L0078  adrp     x27, ext_00332
L0079  adrp     x28, ext_00332
L0080  ldr      x26, [x26, #0x948]
L0081  ldr      x27, [x27, #0x960]
L0082  ldr      x28, [x28, #0x950]
L0083  ldr      w8, [x0, #0x18]
L0084  mov      x22, x0
L0085  cmp      w8, #1
L0086  b.lt     L0312
L0087  mov      w29, wzr
L0088  cmp      w29, w8
L0089  b.hs     L0557
L0090  add      x8, x22, w29, sxtw #3
L0091  ldr      x23, [x8, #0x20]
L0092  ldr      x1, [x26]
L0093  mov      x0, x23
L0094  bl       ext_00364
L0095  cbz      x23, L0556
L0096  ldr      x8, [x23]
L0097  cbz      x0, L0122
L0098  ldp      x9, x1, [x8, #0x1a8]
L0099  mov      x0, x23
L0100  blr      x9
L0101  ldr      x8, [x23]
L0102  mov      x24, x0
L0103  mov      x0, x23
L0104  mov      x1, x19
L0105  ldr      x9, [x8, #0x2a8]
L0106  ldr      x2, [x8, #0x2b0]
L0107  blr      x9
L0108  mov      x1, x0
L0109  mov      x0, x20
L0110  bl       L0000
L0111  cbz      x21, L0556
L0112  ldr      x3, [x28]
L0113  mov      x2, x0
L0114  mov      x0, x21
L0115  mov      x1, x24
L0116  bl       ext_00365
L0117  ldr      w8, [x22, #0x18]
L0118  add      w29, w29, #1
L0119  cmp      w29, w8
L0120  b.lt     L0088
L0121  b        L0312
L0122  ldr      x9, [x8, #0x238]
L0123  ldr      x1, [x8, #0x240]
L0124  mov      x0, x23
L0125  blr      x9
L0126  cbz      x0, L0556
L0127  mov      x1, xzr
L0128  bl       ext_00341
L0129  tbnz     w0, #0, L0141
L0130  ldr      x8, [x23]
L0131  mov      x0, x23
L0132  ldr      x9, [x8, #0x238]
L0133  ldr      x1, [x8, #0x240]
L0134  blr      x9
L0135  cbz      x0, L0556
L0136  ldr      x8, [x0]
L0137  ldr      x9, [x8, #0x568]
L0138  ldr      x1, [x8, #0x570]
L0139  blr      x9
L0140  tbz      w0, #0, L0117
L0141  ldr      x8, [x23]
L0142  mov      x0, x23
L0143  mov      x1, x19
L0144  ldr      x9, [x8, #0x2a8]
L0145  ldr      x2, [x8, #0x2b0]
L0146  blr      x9
L0147  cbz      x0, L0556
L0148  ldr      x8, [x0]
L0149  mov      x25, x0
L0150  ldp      x9, x1, [x8, #0x168]
L0151  blr      x9
L0152  ldr      x8, [x23]
L0153  mov      x24, x0
L0154  mov      x0, x23
L0155  ldr      x9, [x8, #0x238]
L0156  ldr      x1, [x8, #0x240]
L0157  blr      x9
L0158  cbz      x0, L0556
L0159  ldr      x8, [x0]
L0160  ldp      x9, x1, [x8, #0x1a8]
L0161  blr      x9
L0162  ldr      x1, [x27]
L0163  mov      x2, xzr
L0164  bl       ext_00366
L0165  tbz      w0, #0, L0182
L0166  adrp     x9, ext_00018
L0167  ldr      x8, [x25]
L0168  ldr      x9, [x9, #0xd90]
L0169  ldr      x8, [x8, #0x40]
L0170  ldr      x1, [x9]
L0171  ldr      x9, [x1, #0x40]
L0172  cmp      x8, x9
L0173  b.ne     L0558
L0174  mov      x0, x25
L0175  bl       ext_00347
L0176  ldrb     w8, [x0]
L0177  cbz      w8, L0117
L0178  adrp     x8, ext_00359
L0179  ldr      x8, [x8, #0xc10]
L0180  ldr      x24, [x8]
L0181  b        L0259
L0182  ldr      x8, [x23]
L0183  mov      x0, x23
L0184  ldr      x9, [x8, #0x238]
L0185  ldr      x1, [x8, #0x240]
L0186  blr      x9
L0187  cbz      x0, L0556
L0188  ldr      x8, [x0]
L0189  ldr      x9, [x8, #0x568]
L0190  ldr      x1, [x8, #0x570]
L0191  blr      x9
L0192  tbnz     w0, #0, L0238
L0193  ldr      x8, [x23]
L0194  mov      x0, x23
L0195  ldr      x9, [x8, #0x238]
L0196  ldr      x1, [x8, #0x240]
L0197  blr      x9
L0198  cbz      x0, L0556
L0199  ldr      x8, [x0]
L0200  ldp      x9, x1, [x8, #0x1a8]
L0201  blr      x9
L0202  adrp     x8, ext_00332
L0203  ldr      x8, [x8, #0x958]
L0204  mov      x2, xzr
L0205  ldr      x1, [x8]
L0206  bl       ext_00366
L0207  tbnz     w0, #0, L0238
L0208  ldr      x8, [x23]
L0209  mov      x0, x23
L0210  ldr      x9, [x8, #0x238]
L0211  ldr      x1, [x8, #0x240]
L0212  blr      x9
L0213  cbz      x0, L0556
L0214  ldr      x8, [x0]
L0215  ldp      x9, x1, [x8, #0x1a8]
L0216  blr      x9
L0217  adrp     x8, ext_00332
L0218  ldr      x8, [x8, #0x978]
L0219  mov      x2, xzr
L0220  ldr      x1, [x8]
L0221  bl       ext_00366
L0222  tbnz     w0, #0, L0238
L0223  ldr      x8, [x23]
L0224  mov      x0, x23
L0225  ldr      x9, [x8, #0x238]
L0226  ldr      x1, [x8, #0x240]
L0227  blr      x9
L0228  cbz      x0, L0556
L0229  ldr      x8, [x0]
L0230  ldp      x9, x1, [x8, #0x1a8]
L0231  blr      x9
L0232  adrp     x8, ext_00332
L0233  ldr      x8, [x8, #0x980]
L0234  mov      x2, xzr
L0235  ldr      x1, [x8]
L0236  bl       ext_00366
L0237  tbz      w0, #0, L0276
L0238  ldr      x8, [x23]
L0239  mov      x0, x23
L0240  ldr      x9, [x8, #0x238]
L0241  ldr      x1, [x8, #0x240]
L0242  blr      x9
L0243  cbz      x0, L0556
L0244  ldr      x8, [x0]
L0245  ldp      x9, x1, [x8, #0x1a8]
L0246  blr      x9
L0247  mov      x1, x0
L0248  mov      x0, x20
L0249  mov      x2, x25
L0250  bl       ProfilerSnapManager::FixdObjectZero
L0251  adrp     x8, ext_00332
L0252  ldr      x8, [x8, #0x970]
L0253  mov      x1, x24
L0254  mov      x3, xzr
L0255  ldr      x0, [x8]
L0256  mov      x2, x0
L0257  bl       ext_00367
L0258  mov      x24, x0
L0259  adrp     x8, ext_00359
L0260  ldr      x8, [x8, #0x3a8]
L0261  mov      x0, x24
L0262  mov      x2, xzr
L0263  ldr      x1, [x8]
L0264  bl       ext_00366
L0265  tbnz     w0, #0, L0117
L0266  ldr      x8, [x23]
L0267  mov      x0, x23
L0268  ldp      x9, x1, [x8, #0x1a8]
L0269  blr      x9
L0270  cbz      x21, L0556
L0271  ldr      x3, [x28]
L0272  mov      x1, x0
L0273  mov      x0, x21
L0274  mov      x2, x24
L0275  b        L0116
L0276  ldr      x8, [x23]
L0277  mov      x0, x23
L0278  ldr      x9, [x8, #0x238]
L0279  ldr      x1, [x8, #0x240]
L0280  blr      x9
L0281  cbz      x0, L0556
L0282  ldr      x8, [x0]
L0283  ldp      x9, x1, [x8, #0x1a8]
L0284  blr      x9
L0285  adrp     x8, ext_00332
L0286  ldr      x8, [x8, #0x968]
L0287  mov      x2, xzr
L0288  ldr      x1, [x8]
L0289  bl       ext_00366
L0290  tbz      w0, #0, L0259
L0291  adrp     x24, ext_00001
L0292  ldr      x8, [x25]
L0293  ldr      x24, [x24, #0x698]
L0294  ldr      x8, [x8, #0x40]
L0295  ldr      x1, [x24]
L0296  ldr      x9, [x1, #0x40]
L0297  cmp      x8, x9
L0298  b.ne     L0558
L0299  mov      x0, x25
L0300  bl       ext_00347
L0301  mov      x8, x0
L0302  ldr      x0, [x24]
L0303  ldr      x24, [x8]
L0304  ldr      w9, [x0, #0xe0]
L0305  cbnz     w9, L0307
L0306  bl       ext_00016
L0307  add      x0, sp, #8
L0308  mov      x1, xzr
L0309  str      x24, [sp, #8]
L0310  bl       ext_00368
L0311  b        L0258
L0312  mov      x0, x19
L0313  mov      x1, xzr
L0314  bl       ext_00303
L0315  cbz      x0, L0556
L0316  ldr      x8, [x0]
L0317  mov      w1, #0x14
L0318  ldr      x9, [x8, #0x7e8]
L0319  ldr      x2, [x8, #0x7f0]
L0320  blr      x9
L0321  cbz      x0, L0556
L0322  ldr      w8, [x0, #0x18]
L0323  mov      x22, x0
L0324  cmp      w8, #1
L0325  b.lt     L0547
L0326  mov      w29, wzr
L0327  cmp      w29, w8
L0328  b.hs     L0557
L0329  add      x8, x22, w29, sxtw #3
L0330  ldr      x23, [x8, #0x20]
L0331  ldr      x1, [x26]
L0332  mov      x0, x23
L0333  bl       ext_00364
L0334  cbz      x23, L0556
L0335  ldr      x8, [x23]
L0336  cbz      x0, L0359
L0337  ldp      x9, x1, [x8, #0x1a8]
L0338  mov      x0, x23
L0339  blr      x9
L0340  mov      x24, x0
L0341  mov      x0, x23
L0342  mov      x1, x19
L0343  mov      x2, xzr
L0344  bl       ext_00369
L0345  mov      x1, x0
L0346  mov      x0, x20
L0347  bl       L0000
L0348  cbz      x21, L0556
L0349  ldr      x3, [x28]
L0350  mov      x2, x0
L0351  mov      x0, x21
L0352  mov      x1, x24
L0353  bl       ext_00365
L0354  ldr      w8, [x22, #0x18]
L0355  add      w29, w29, #1
L0356  cmp      w29, w8
L0357  b.lt     L0327
L0358  b        L0547
L0359  ldr      x9, [x8, #0x228]
L0360  ldr      x1, [x8, #0x230]
L0361  mov      x0, x23
L0362  blr      x9
L0363  cbz      x0, L0556
L0364  mov      x1, xzr
L0365  bl       ext_00341
L0366  tbnz     w0, #0, L0378
L0367  ldr      x8, [x23]
L0368  mov      x0, x23
L0369  ldr      x9, [x8, #0x228]
L0370  ldr      x1, [x8, #0x230]
L0371  blr      x9
L0372  cbz      x0, L0556
L0373  ldr      x8, [x0]
L0374  ldr      x9, [x8, #0x568]
L0375  ldr      x1, [x8, #0x570]
L0376  blr      x9
L0377  tbz      w0, #0, L0354
L0378  mov      x0, x23
L0379  mov      x1, x19
L0380  mov      x2, xzr
L0381  bl       ext_00369
L0382  cbz      x0, L0556
L0383  ldr      x8, [x0]
L0384  mov      x25, x0
L0385  ldp      x9, x1, [x8, #0x168]
L0386  blr      x9
L0387  ldr      x8, [x23]
L0388  mov      x24, x0
L0389  mov      x0, x23
L0390  ldr      x9, [x8, #0x228]
L0391  ldr      x1, [x8, #0x230]
L0392  blr      x9
L0393  cbz      x0, L0556
L0394  ldr      x8, [x0]
L0395  ldp      x9, x1, [x8, #0x1a8]
L0396  blr      x9
L0397  ldr      x1, [x27]
L0398  mov      x2, xzr
L0399  bl       ext_00366
L0400  tbz      w0, #0, L0417
L0401  adrp     x9, ext_00018
L0402  ldr      x8, [x25]
L0403  ldr      x9, [x9, #0xd90]
L0404  ldr      x8, [x8, #0x40]
L0405  ldr      x1, [x9]
L0406  ldr      x9, [x1, #0x40]
L0407  cmp      x8, x9
L0408  b.ne     L0558
L0409  mov      x0, x25
L0410  bl       ext_00347
L0411  ldrb     w8, [x0]
L0412  cbz      w8, L0354
L0413  adrp     x8, ext_00359
L0414  ldr      x8, [x8, #0xc10]
L0415  ldr      x24, [x8]
L0416  b        L0494
L0417  ldr      x8, [x23]
L0418  mov      x0, x23
L0419  ldr      x9, [x8, #0x228]
L0420  ldr      x1, [x8, #0x230]
L0421  blr      x9
L0422  cbz      x0, L0556
L0423  ldr      x8, [x0]
L0424  ldr      x9, [x8, #0x568]
L0425  ldr      x1, [x8, #0x570]
L0426  blr      x9
L0427  tbnz     w0, #0, L0473
L0428  ldr      x8, [x23]
L0429  mov      x0, x23
L0430  ldr      x9, [x8, #0x228]
L0431  ldr      x1, [x8, #0x230]
L0432  blr      x9
L0433  cbz      x0, L0556
L0434  ldr      x8, [x0]
L0435  ldp      x9, x1, [x8, #0x1a8]
L0436  blr      x9
L0437  adrp     x8, ext_00332
L0438  ldr      x8, [x8, #0x958]
L0439  mov      x2, xzr
L0440  ldr      x1, [x8]
L0441  bl       ext_00366
L0442  tbnz     w0, #0, L0473
L0443  ldr      x8, [x23]
L0444  mov      x0, x23
L0445  ldr      x9, [x8, #0x228]
L0446  ldr      x1, [x8, #0x230]
L0447  blr      x9
L0448  cbz      x0, L0556
L0449  ldr      x8, [x0]
L0450  ldp      x9, x1, [x8, #0x1a8]
L0451  blr      x9
L0452  adrp     x8, ext_00332
L0453  ldr      x8, [x8, #0x978]
L0454  mov      x2, xzr
L0455  ldr      x1, [x8]
L0456  bl       ext_00366
L0457  tbnz     w0, #0, L0473
L0458  ldr      x8, [x23]
L0459  mov      x0, x23
L0460  ldr      x9, [x8, #0x228]
L0461  ldr      x1, [x8, #0x230]
L0462  blr      x9
L0463  cbz      x0, L0556
L0464  ldr      x8, [x0]
L0465  ldp      x9, x1, [x8, #0x1a8]
L0466  blr      x9
L0467  adrp     x8, ext_00332
L0468  ldr      x8, [x8, #0x980]
L0469  mov      x2, xzr
L0470  ldr      x1, [x8]
L0471  bl       ext_00366
L0472  tbz      w0, #0, L0511
L0473  ldr      x8, [x23]
L0474  mov      x0, x23
L0475  ldr      x9, [x8, #0x228]
L0476  ldr      x1, [x8, #0x230]
L0477  blr      x9
L0478  cbz      x0, L0556
L0479  ldr      x8, [x0]
L0480  ldp      x9, x1, [x8, #0x1a8]
L0481  blr      x9
L0482  mov      x1, x0
L0483  mov      x0, x20
L0484  mov      x2, x25
L0485  bl       ProfilerSnapManager::FixdObjectZero
L0486  adrp     x8, ext_00332
L0487  ldr      x8, [x8, #0x970]
L0488  mov      x1, x24
L0489  mov      x3, xzr
L0490  ldr      x0, [x8]
L0491  mov      x2, x0
L0492  bl       ext_00367
L0493  mov      x24, x0
L0494  adrp     x8, ext_00359
L0495  ldr      x8, [x8, #0x3a8]
L0496  mov      x0, x24
L0497  mov      x2, xzr
L0498  ldr      x1, [x8]
L0499  bl       ext_00366
L0500  tbnz     w0, #0, L0354
L0501  ldr      x8, [x23]
L0502  mov      x0, x23
L0503  ldp      x9, x1, [x8, #0x1a8]
L0504  blr      x9
L0505  cbz      x21, L0556
L0506  ldr      x3, [x28]
L0507  mov      x1, x0
L0508  mov      x0, x21
L0509  mov      x2, x24
L0510  b        L0353
L0511  ldr      x8, [x23]
L0512  mov      x0, x23
L0513  ldr      x9, [x8, #0x228]
L0514  ldr      x1, [x8, #0x230]
L0515  blr      x9
L0516  cbz      x0, L0556
L0517  ldr      x8, [x0]
L0518  ldp      x9, x1, [x8, #0x1a8]
L0519  blr      x9
L0520  adrp     x8, ext_00332
L0521  ldr      x8, [x8, #0x968]
L0522  mov      x2, xzr
L0523  ldr      x1, [x8]
L0524  bl       ext_00366
L0525  tbz      w0, #0, L0494
L0526  adrp     x24, ext_00001
L0527  ldr      x8, [x25]
L0528  ldr      x24, [x24, #0x698]
L0529  ldr      x8, [x8, #0x40]
L0530  ldr      x1, [x24]
L0531  ldr      x9, [x1, #0x40]
L0532  cmp      x8, x9
L0533  b.ne     L0558
L0534  mov      x0, x25
L0535  bl       ext_00347
L0536  mov      x8, x0
L0537  ldr      x0, [x24]
L0538  ldr      x24, [x8]
L0539  ldr      w9, [x0, #0xe0]
L0540  cbnz     w9, L0542
L0541  bl       ext_00016
L0542  add      x0, sp, #8
L0543  mov      x1, xzr
L0544  str      x24, [sp, #8]
L0545  bl       ext_00368
L0546  b        L0493
L0547  mov      x0, x21
L0548  ldp      x29, x30, [sp, #0x60]
L0549  ldp      x20, x19, [sp, #0x50]
L0550  ldp      x22, x21, [sp, #0x40]
L0551  ldp      x24, x23, [sp, #0x30]
L0552  ldp      x26, x25, [sp, #0x20]
L0553  ldp      x28, x27, [sp, #0x10]
L0554  add      sp, sp, #0x70
L0555  ret
L0556  bl       ext_00011
L0557  bl       ext_00012
L0558  mov      x0, x25
L0559  bl       ext_00111

; 100592  ProfilerSnapManager::FixdObjectZero(objectName, propertyValue)
L0000  sub      sp, sp, #0x80
L0001  str      x22, [sp, #0x50]
L0002  stp      x21, x20, [sp, #0x60]
L0003  stp      x19, x30, [sp, #0x70]
L0004  adrp     x22, ext_00336
L0005  adrp     x21, ext_00332
L0006  ldrb     w8, [x22, #0x121]
L0007  ldr      x21, [x21, #0x958]
L0008  mov      x19, x2
L0009  mov      x20, x1
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x488]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x778]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x688]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00332
L0021  ldr      x0, [x0, #0x958]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00332
L0024  ldr      x0, [x0, #0x978]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00332
L0027  ldr      x0, [x0, #0x980]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x22, #0x121]
L0031  ldr      x1, [x21]
L0032  movi     v0.2d, #0000000000000000
L0033  mov      x0, x20
L0034  mov      x2, xzr
L0035  stp      xzr, xzr, [sp, #0x38]
L0036  stp      xzr, xzr, [sp, #0x28]
L0037  str      xzr, [sp, #0x20]
L0038  stp      q0, q0, [sp]
L0039  bl       ext_00366
L0040  tbz      w0, #0, L0074
L0041  cbz      x19, L0160
L0042  adrp     x20, ext_00001
L0043  ldr      x20, [x20, #0x688]
L0044  ldr      x8, [x19]
L0045  ldr      x1, [x20]
L0046  ldr      x8, [x8, #0x40]
L0047  ldr      x9, [x1, #0x40]
L0048  cmp      x8, x9
L0049  b.ne     L0161
L0050  mov      x0, x19
L0051  bl       ext_00347
L0052  ldr      q0, [x0]
L0053  ldr      x8, [x0, #0x10]
L0054  str      q0, [sp, #0x30]
L0055  ldr      x1, [sp, #0x30]
L0056  str      x8, [sp, #0x40]
L0057  bl       ProfilerSnapManager::GetZeroFixedValue
L0058  ldr      x1, [sp, #0x38]
L0059  str      x0, [sp, #0x30]
L0060  bl       ProfilerSnapManager::GetZeroFixedValue
L0061  ldr      x1, [sp, #0x40]
L0062  str      x0, [sp, #0x38]
L0063  bl       ProfilerSnapManager::GetZeroFixedValue
L0064  ldr      x8, [x20]
L0065  str      x0, [sp, #0x40]
L0066  ldr      w9, [x8, #0xe0]
L0067  cbnz     w9, L0070
L0068  mov      x0, x8
L0069  bl       ext_00016
L0070  add      x0, sp, #0x30
L0071  mov      x1, xzr
L0072  bl       TSVector::ToString
L0073  b        L0155
L0074  adrp     x8, ext_00332
L0075  ldr      x8, [x8, #0x978]
L0076  mov      x0, x20
L0077  mov      x2, xzr
L0078  ldr      x1, [x8]
L0079  bl       ext_00366
L0080  tbz      w0, #0, L0109
L0081  cbz      x19, L0160
L0082  adrp     x20, ext_00001
L0083  ldr      x20, [x20, #0x778]
L0084  ldr      x8, [x19]
L0085  ldr      x1, [x20]
L0086  ldr      x8, [x8, #0x40]
L0087  ldr      x9, [x1, #0x40]
L0088  cmp      x8, x9
L0089  b.ne     L0161
L0090  mov      x0, x19
L0091  bl       ext_00347
L0092  ldr      q0, [x0]
L0093  str      q0, [sp, #0x20]
L0094  ldr      x1, [sp, #0x20]
L0095  bl       ProfilerSnapManager::GetZeroFixedValue
L0096  ldr      x1, [sp, #0x28]
L0097  str      x0, [sp, #0x20]
L0098  bl       ProfilerSnapManager::GetZeroFixedValue
L0099  ldr      x8, [x20]
L0100  str      x0, [sp, #0x28]
L0101  ldr      w9, [x8, #0xe0]
L0102  cbnz     w9, L0105
L0103  mov      x0, x8
L0104  bl       ext_00016
L0105  add      x0, sp, #0x20
L0106  mov      x1, xzr
L0107  bl       TSVector2::ToString
L0108  b        L0155
L0109  adrp     x8, ext_00332
L0110  ldr      x8, [x8, #0x980]
L0111  mov      x0, x20
L0112  mov      x2, xzr
L0113  ldr      x1, [x8]
L0114  bl       ext_00366
L0115  tbz      w0, #0, L0150
L0116  cbz      x19, L0160
L0117  adrp     x20, ext_00137
L0118  ldr      x20, [x20, #0x488]
L0119  ldr      x8, [x19]
L0120  ldr      x1, [x20]
L0121  ldr      x8, [x8, #0x40]
L0122  ldr      x9, [x1, #0x40]
L0123  cmp      x8, x9
L0124  b.ne     L0161
L0125  mov      x0, x19
L0126  bl       ext_00347
L0127  ldp      q0, q1, [x0]
L0128  stp      q0, q1, [sp]
L0129  ldr      x1, [sp]
L0130  bl       ProfilerSnapManager::GetZeroFixedValue
L0131  ldr      x1, [sp, #8]
L0132  str      x0, [sp]
L0133  bl       ProfilerSnapManager::GetZeroFixedValue
L0134  ldr      x1, [sp, #0x10]
L0135  str      x0, [sp, #8]
L0136  bl       ProfilerSnapManager::GetZeroFixedValue
L0137  ldr      x1, [sp, #0x18]
L0138  str      x0, [sp, #0x10]
L0139  bl       ProfilerSnapManager::GetZeroFixedValue
L0140  ldr      x8, [x20]
L0141  str      x0, [sp, #0x18]
L0142  ldr      w9, [x8, #0xe0]
L0143  cbnz     w9, L0146
L0144  mov      x0, x8
L0145  bl       ext_00016
L0146  mov      x0, sp
L0147  mov      x1, xzr
L0148  bl       TSQuaternion::ToString
L0149  b        L0155
L0150  cbz      x19, L0160
L0151  ldr      x8, [x19]
L0152  mov      x0, x19
L0153  ldp      x9, x1, [x8, #0x168]
L0154  blr      x9
L0155  ldp      x19, x30, [sp, #0x70]
L0156  ldp      x21, x20, [sp, #0x60]
L0157  ldr      x22, [sp, #0x50]
L0158  add      sp, sp, #0x80
L0159  ret
L0160  bl       ext_00011
L0161  mov      x0, x19
L0162  bl       ext_00111

; 100593  ProfilerSnapManager::GetZeroFixedValue(val)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x122]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x1
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x122]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       ext_00016
L0017  mov      w0, wzr
L0018  mov      x1, xzr
L0019  bl       FP::op_Implicit
L0020  mov      x1, x0
L0021  mov      x0, x19
L0022  mov      x2, xzr
L0023  bl       FP::op_GreaterThan
L0024  tbz      w0, #0, L0036
L0025  ldr      x0, [x20]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0030
L0028  bl       ext_00016
L0029  ldr      x0, [x20]
L0030  ldr      x8, [x0, #0xb8]
L0031  mov      x0, x19
L0032  mov      x2, xzr
L0033  ldr      x1, [x8, #0x50]
L0034  bl       FP::op_LessThan
L0035  tbnz     w0, #0, L0065
L0036  ldr      x0, [x20]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  mov      w0, wzr
L0041  mov      x1, xzr
L0042  bl       FP::op_Implicit
L0043  mov      x1, x0
L0044  mov      x0, x19
L0045  mov      x2, xzr
L0046  bl       FP::op_LessThan
L0047  tbz      w0, #0, L0072
L0048  ldr      x0, [x20]
L0049  ldr      w8, [x0, #0xe0]
L0050  cbnz     w8, L0052
L0051  bl       ext_00016
L0052  mov      w0, #-1
L0053  mov      x1, xzr
L0054  bl       FP::op_Implicit
L0055  ldr      x8, [x20]
L0056  mov      x2, xzr
L0057  ldr      x8, [x8, #0xb8]
L0058  ldr      x1, [x8, #0x50]
L0059  bl       FP::op_Multiply
L0060  mov      x1, x0
L0061  mov      x0, x19
L0062  mov      x2, xzr
L0063  bl       FP::op_GreaterThan
L0064  tbz      w0, #0, L0072
L0065  ldr      x0, [x20]
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0070
L0068  bl       ext_00016
L0069  ldr      x0, [x20]
L0070  ldr      x8, [x0, #0xb8]
L0071  ldr      x19, [x8, #0x30]
L0072  mov      x0, x19
L0073  ldp      x19, x30, [sp, #0x10]
L0074  ldp      x21, x20, [sp], #0x20
L0075  ret

; 100594  ProfilerSnapManager::OnDestroy()
L0000  mov      x1, xzr
L0001  b        BattleSystem::OnDestroy

; 100595  ProfilerSnapManager::SaveSnapToFile()
L0000  ret
