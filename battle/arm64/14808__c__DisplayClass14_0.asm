; 99896  <>c__DisplayClass14_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 99897  <>c__DisplayClass14_0::<GetFirePosition>b__0(dummytype, pos, dummyForward)
L0000  str      x28, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  sub      sp, sp, #0x3c0
L0006  adrp     x23, ext_00000
L0007  ldrb     w8, [x23, #0xfaf]
L0008  mov      x21, x3
L0009  mov      x20, x2
L0010  mov      w22, w1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0030
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x860]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x9c8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x688]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xf08]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0xfaf]
L0030  str      xzr, [sp, #0x350]
L0031  str      xzr, [sp, #0x348]
L0032  str      xzr, [sp, #0x340]
L0033  str      xzr, [sp, #0x330]
L0034  str      xzr, [sp, #0x328]
L0035  str      xzr, [sp, #0x320]
L0036  str      xzr, [sp, #0x310]
L0037  str      xzr, [sp, #0x308]
L0038  str      xzr, [sp, #0x300]
L0039  str      xzr, [sp, #0x2f0]
L0040  str      xzr, [sp, #0x2e8]
L0041  str      xzr, [sp, #0x2e0]
L0042  str      xzr, [sp, #0x2d0]
L0043  str      xzr, [sp, #0x2c8]
L0044  str      xzr, [sp, #0x2c0]
L0045  strb     wzr, [sp, #0x2bc]
L0046  strb     wzr, [sp, #0x2b8]
L0047  str      xzr, [sp, #0x2b0]
L0048  str      xzr, [sp, #0x2a8]
L0049  str      xzr, [sp, #0x2a0]
L0050  str      xzr, [sp, #0x290]
L0051  str      xzr, [sp, #0x288]
L0052  str      xzr, [sp, #0x280]
L0053  ldr      x8, [x19, #0x10]
L0054  cbz      x8, L0493
L0055  ldr      w9, [x8, #0x14]
L0056  cmp      w9, w22
L0057  b.ne     L0486
L0058  ldr      x9, [x20, #0x10]
L0059  ldr      q0, [x20]
L0060  str      x9, [sp, #0x350]
L0061  str      q0, [sp, #0x340]
L0062  ldr      w9, [x19, #0x30]
L0063  ldr      x10, [x21, #0x10]
L0064  ldr      q0, [x21]
L0065  add      x21, x19, #0x18
L0066  cmp      w9, #6
L0067  str      x10, [x19, #0x28]
L0068  stur     q0, [x19, #0x18]
L0069  b.eq     L0229
L0070  adrp     x25, ext_00001
L0071  ldr      x25, [x25, #0x688]
L0072  add      x24, sp, #0x1c8
L0073  cmp      w9, #1
L0074  b.eq     L0182
L0075  cbnz     w9, L0455
L0076  ldr      x0, [x19, #0x38]
L0077  mov      x1, xzr
L0078  mov      x2, xzr
L0079  bl       ActorEntity::op_Equality
L0080  tbz      w0, #0, L0272
L0081  ldr      x8, [x19, #0x10]
L0082  cbz      x8, L0493
L0083  ldr      x22, [x19, #0x40]
L0084  cbz      x22, L0493
L0085  ldr      w8, [x8, #0x68]
L0086  ldr      x0, [x22, #0x18]
L0087  cbz      w8, L0347
L0088  mov      x1, xzr
L0089  bl       ActorEntityHelper::GetEnemySide
L0090  ldr      q0, [sp, #0x340]
L0091  ldr      x8, [sp, #0x350]
L0092  str      q0, [sp, #0x3a0]
L0093  str      x8, [sp, #0x3b0]
L0094  ldr      x8, [x19, #0x10]
L0095  cbz      x8, L0493
L0096  ldr      q0, [sp, #0x3a0]
L0097  ldr      x9, [sp, #0x3b0]
L0098  ldr      x4, [x8, #0x78]
L0099  ldr      w7, [x8, #0x68]
L0100  mov      x5, x0
L0101  and      x2, x1, #0xffffffff
L0102  add      x3, sp, #0x260
L0103  mov      x0, x22
L0104  mov      x1, x5
L0105  mov      x5, xzr
L0106  mov      x6, x21
L0107  str      q0, [sp, #0x260]
L0108  str      x9, [sp, #0x270]
L0109  str      xzr, [sp]
L0110  bl       SkillBulletHandle::FindNearEnemyDir
L0111  mov      x1, xzr
L0112  mov      x2, xzr
L0113  mov      x22, x0
L0114  bl       ActorEntity::op_Inequality
L0115  tbz      w0, #0, L0344
L0116  ldr      x8, [x19, #0x40]
L0117  str      x22, [x19, #0x38]
L0118  cbz      x8, L0493
L0119  ldr      x0, [x8, #0x18]
L0120  cbz      x0, L0493
L0121  add      x8, sp, #0x380
L0122  mov      x1, xzr
L0123  bl       ActorEntity::get_Position
L0124  ldr      q0, [sp, #0x380]
L0125  ldr      x8, [sp, #0x390]
L0126  str      q0, [sp, #0x3a0]
L0127  str      x8, [sp, #0x3b0]
L0128  ldr      x8, [x19, #0x10]
L0129  cbz      x8, L0493
L0130  ldr      x9, [x8, #0x28]
L0131  ldur     q0, [x8, #0x18]
L0132  ldr      x0, [x25]
L0133  str      x9, [sp, #0x390]
L0134  str      q0, [sp, #0x380]
L0135  ldr      w8, [x0, #0xe0]
L0136  cbnz     w8, L0138
L0137  bl       ext_00016
L0138  ldr      x8, [sp, #0x3b0]
L0139  ldr      q0, [sp, #0x3a0]
L0140  ldr      q1, [sp, #0x380]
L0141  ldr      x9, [sp, #0x390]
L0142  str      x8, [sp, #0x250]
L0143  add      x8, sp, #0x360
L0144  add      x0, sp, #0x240
L0145  add      x1, sp, #0x220
L0146  mov      x2, xzr
L0147  str      q0, [sp, #0x240]
L0148  str      q1, [sp, #0x220]
L0149  str      x9, [sp, #0x230]
L0150  bl       TSVector::op_Addition
L0151  ldr      q0, [sp, #0x360]
L0152  ldr      x8, [sp, #0x370]
L0153  str      q0, [sp, #0x320]
L0154  str      x8, [sp, #0x330]
L0155  cbz      x22, L0493
L0156  add      x8, sp, #0x360
L0157  mov      x0, x22
L0158  mov      x1, xzr
L0159  bl       ActorEntity::get_Position
L0160  ldr      x8, [sp, #0x370]
L0161  ldr      q0, [sp, #0x360]
L0162  ldr      q1, [sp, #0x320]
L0163  ldr      x9, [sp, #0x330]
L0164  str      x8, [sp, #0x210]
L0165  add      x8, sp, #0x360
L0166  add      x0, sp, #0x200
L0167  add      x1, sp, #0x1e0
L0168  mov      x2, xzr
L0169  str      q0, [sp, #0x200]
L0170  str      q1, [sp, #0x1e0]
L0171  str      x9, [sp, #0x1f0]
L0172  bl       TSVector::op_Subtraction
L0173  ldr      x8, [sp, #0x370]
L0174  ldr      q0, [sp, #0x360]
L0175  add      x0, sp, #0x300
L0176  mov      x1, xzr
L0177  str      x8, [sp, #0x310]
L0178  add      x8, sp, #0x1c8
L0179  str      q0, [sp, #0x300]
L0180  bl       TSVector::get_normalized
L0181  b        L0449
L0182  ldr      x9, [x19, #0x40]
L0183  cbz      x9, L0493
L0184  ldr      x22, [x9, #0x18]
L0185  cbz      x22, L0210
L0186  adrp     x10, ext_00001
L0187  ldr      x10, [x10, #0x9c8]
L0188  ldr      x9, [x22]
L0189  ldr      x11, [x10]
L0190  ldrb     w10, [x9, #0x130]
L0191  ldrb     w12, [x11, #0x130]
L0192  cmp      w10, w12
L0193  b.lo     L0199
L0194  ldr      x13, [x9, #0xc8]
L0195  add      x12, x13, x12, lsl #3
L0196  ldur     x12, [x12, #-8]
L0197  cmp      x12, x11
L0198  b.eq     L0356
L0199  adrp     x11, ext_00001
L0200  ldr      x11, [x11, #0xf08]
L0201  ldr      x11, [x11]
L0202  ldrb     w12, [x11, #0x130]
L0203  cmp      w10, w12
L0204  b.lo     L0210
L0205  ldr      x10, [x9, #0xc8]
L0206  add      x10, x10, x12, lsl #3
L0207  ldur     x10, [x10, #-8]
L0208  cmp      x10, x11
L0209  b.eq     L0402
L0210  ldr      x9, [x19, #0x48]
L0211  cbz      x9, L0493
L0212  ldrb     w8, [x8, #0x90]
L0213  cbz      w8, L0301
L0214  adrp     x8, ext_00184
L0215  ldr      x8, [x8, #0x860]
L0216  ldr      w23, [x9, #0x14]
L0217  ldr      x0, [x8]
L0218  ldr      w8, [x0, #0xe0]
L0219  cbnz     w8, L0221
L0220  bl       ext_00016
L0221  add      x2, sp, #0x2bc
L0222  add      x3, sp, #0x2b8
L0223  mov      x0, x22
L0224  mov      w1, w23
L0225  mov      x4, xzr
L0226  bl       EntitySelectTargetHelper::FindTarget
L0227  mov      x22, x0
L0228  b        L0302
L0229  ldr      x8, [x19, #0x40]
L0230  cbz      x8, L0493
L0231  ldr      x0, [x8, #0x18]
L0232  cbz      x0, L0493
L0233  add      x8, sp, #0x3a0
L0234  mov      x1, xzr
L0235  bl       ActorEntity::get_Forward
L0236  ldr      q0, [sp, #0x3a0]
L0237  ldr      x8, [sp, #0x3b0]
L0238  str      q0, [sp, #0x280]
L0239  str      x8, [sp, #0x290]
L0240  ldr      x22, [x19, #0x40]
L0241  cbz      x22, L0493
L0242  ldr      x0, [x22, #0x18]
L0243  mov      x1, xzr
L0244  bl       ActorEntityHelper::GetEnemySide
L0245  ldr      q0, [sp, #0x340]
L0246  ldr      x8, [sp, #0x350]
L0247  str      q0, [sp, #0x3a0]
L0248  str      x8, [sp, #0x3b0]
L0249  ldr      x8, [x19, #0x40]
L0250  cbz      x8, L0493
L0251  ldr      q0, [sp, #0x3a0]
L0252  ldr      x9, [sp, #0x3b0]
L0253  ldr      x4, [x8, #0x60]
L0254  mov      x5, x0
L0255  and      x2, x1, #0xffffffff
L0256  add      x3, sp, #0x30
L0257  add      x6, sp, #0x280
L0258  mov      x0, x22
L0259  mov      x1, x5
L0260  mov      x5, xzr
L0261  mov      w7, wzr
L0262  str      q0, [sp, #0x30]
L0263  str      x9, [sp, #0x40]
L0264  str      xzr, [sp]
L0265  bl       SkillBulletHandle::FindNearEnemyDir
L0266  str      x0, [x19, #0x38]
L0267  ldr      q0, [sp, #0x280]
L0268  ldr      x8, [sp, #0x290]
L0269  str      q0, [x21]
L0270  str      x8, [x21, #0x10]
L0271  b        L0455
L0272  ldr      x0, [x19, #0x38]
L0273  cbz      x0, L0493
L0274  add      x8, sp, #0x380
L0275  mov      x1, xzr
L0276  bl       ActorEntity::get_Position
L0277  ldr      q0, [sp, #0x380]
L0278  ldr      x8, [sp, #0x390]
L0279  ldr      q1, [sp, #0x340]
L0280  ldr      x9, [sp, #0x350]
L0281  ldr      x0, [x25]
L0282  str      q0, [sp, #0x3a0]
L0283  str      x8, [sp, #0x3b0]
L0284  str      q1, [sp, #0x380]
L0285  str      x9, [sp, #0x390]
L0286  ldr      w8, [x0, #0xe0]
L0287  cbnz     w8, L0289
L0288  bl       ext_00016
L0289  ldr      x8, [sp, #0x3b0]
L0290  ldr      q0, [sp, #0x3a0]
L0291  ldr      q1, [sp, #0x380]
L0292  ldr      x9, [sp, #0x390]
L0293  str      x8, [sp, #0x1c0]
L0294  add      x8, sp, #0x1c8
L0295  add      x0, sp, #0x1b0
L0296  add      x1, sp, #0x190
L0297  str      q0, [sp, #0x1b0]
L0298  str      q1, [sp, #0x190]
L0299  str      x9, [sp, #0x1a0]
L0300  b        L0447
L0301  ldr      x22, [x9, #0x20]
L0302  mov      x0, x22
L0303  mov      x1, xzr
L0304  bl       ActorEntityHelper::IsDied
L0305  tst      w0, #1
L0306  csel     x22, xzr, x22, ne
L0307  mov      x0, x22
L0308  mov      x1, xzr
L0309  mov      x2, xzr
L0310  str      x22, [x19, #0x38]
L0311  bl       ActorEntity::op_Inequality
L0312  tbz      w0, #0, L0344
L0313  cbz      x22, L0493
L0314  add      x8, sp, #0x3a0
L0315  mov      x0, x22
L0316  mov      x1, xzr
L0317  bl       ActorEntity::get_Position
L0318  ldr      q0, [sp, #0x3a0]
L0319  ldr      x8, [sp, #0x3b0]
L0320  ldr      q1, [sp, #0x340]
L0321  ldr      x9, [sp, #0x350]
L0322  ldr      x0, [x25]
L0323  str      q0, [sp, #0x2a0]
L0324  str      x8, [sp, #0x2b0]
L0325  str      q0, [sp, #0x3a0]
L0326  str      x8, [sp, #0x3b0]
L0327  str      q1, [sp, #0x380]
L0328  str      x9, [sp, #0x390]
L0329  ldr      w8, [x0, #0xe0]
L0330  cbnz     w8, L0332
L0331  bl       ext_00016
L0332  ldr      q0, [sp, #0x3a0]
L0333  ldr      x8, [sp, #0x3b0]
L0334  ldr      q1, [sp, #0x380]
L0335  ldr      x9, [sp, #0x390]
L0336  str      q0, [sp, #0x70]
L0337  str      x8, [sp, #0x80]
L0338  str      q1, [sp, #0x50]
L0339  str      x9, [sp, #0x60]
L0340  add      x8, sp, #0x1c8
L0341  add      x0, sp, #0x70
L0342  add      x1, sp, #0x50
L0343  b        L0447
L0344  ldr      x8, [x19, #0x40]
L0345  cbz      x8, L0493
L0346  ldr      x0, [x8, #0x18]
L0347  cbz      x0, L0493
L0348  add      x8, sp, #0x380
L0349  mov      x1, xzr
L0350  bl       ActorEntity::get_Forward
L0351  ldr      x8, [sp, #0x390]
L0352  ldr      q0, [sp, #0x380]
L0353  str      x8, [sp, #0x3b0]
L0354  str      q0, [sp, #0x3a0]
L0355  b        L0453
L0356  ldr      x10, [x9, #0x288]
L0357  ldr      x1, [x9, #0x290]
L0358  add      x8, sp, #0x380
L0359  mov      x0, x22
L0360  blr      x10
L0361  ldr      q0, [sp, #0x380]
L0362  ldr      x8, [sp, #0x390]
L0363  str      q0, [sp, #0x3a0]
L0364  str      x8, [sp, #0x3b0]
L0365  ldr      x8, [x19, #0x10]
L0366  cbz      x8, L0493
L0367  ldr      x9, [x8, #0x50]
L0368  ldr      q0, [x8, #0x40]
L0369  ldr      x0, [x25]
L0370  str      x9, [sp, #0x390]
L0371  str      q0, [sp, #0x380]
L0372  ldr      w8, [x0, #0xe0]
L0373  cbnz     w8, L0375
L0374  bl       ext_00016
L0375  ldr      x8, [sp, #0x3b0]
L0376  ldr      q0, [sp, #0x3a0]
L0377  ldr      q1, [sp, #0x380]
L0378  ldr      x9, [sp, #0x390]
L0379  str      x8, [sp, #0x180]
L0380  add      x8, sp, #0x360
L0381  add      x0, sp, #0x170
L0382  add      x1, sp, #0x150
L0383  mov      x2, xzr
L0384  str      q0, [sp, #0x170]
L0385  str      q1, [sp, #0x150]
L0386  str      x9, [sp, #0x160]
L0387  bl       TSVector::op_Addition
L0388  ldr      x8, [sp, #0x370]
L0389  ldr      q0, [sp, #0x360]
L0390  ldr      q1, [sp, #0x340]
L0391  ldr      x9, [sp, #0x350]
L0392  str      x8, [sp, #0x2f0]
L0393  str      q0, [sp, #0x2e0]
L0394  str      q0, [sp, #0x130]
L0395  str      x8, [sp, #0x140]
L0396  str      q1, [sp, #0x110]
L0397  str      x9, [sp, #0x120]
L0398  add      x8, sp, #0x1c8
L0399  add      x0, sp, #0x130
L0400  add      x1, sp, #0x110
L0401  b        L0447
L0402  ldr      x10, [x9, #0x288]
L0403  ldr      x1, [x9, #0x290]
L0404  add      x8, sp, #0x380
L0405  mov      x0, x22
L0406  blr      x10
L0407  ldr      q0, [sp, #0x380]
L0408  ldr      x8, [sp, #0x390]
L0409  str      q0, [sp, #0x3a0]
L0410  str      x8, [sp, #0x3b0]
L0411  ldr      x8, [x19, #0x10]
L0412  cbz      x8, L0493
L0413  ldr      x9, [x8, #0x50]
L0414  ldr      q0, [x8, #0x40]
L0415  ldr      x0, [x25]
L0416  str      x9, [sp, #0x390]
L0417  str      q0, [sp, #0x380]
L0418  ldr      w8, [x0, #0xe0]
L0419  cbnz     w8, L0421
L0420  bl       ext_00016
L0421  ldr      x8, [sp, #0x3b0]
L0422  ldr      q0, [sp, #0x3a0]
L0423  ldr      q1, [sp, #0x380]
L0424  ldr      x9, [sp, #0x390]
L0425  str      x8, [sp, #0x100]
L0426  add      x8, sp, #0x360
L0427  add      x0, sp, #0xf0
L0428  add      x1, sp, #0xd0
L0429  mov      x2, xzr
L0430  str      q0, [sp, #0xf0]
L0431  str      q1, [sp, #0xd0]
L0432  str      x9, [sp, #0xe0]
L0433  bl       TSVector::op_Addition
L0434  ldr      x8, [sp, #0x370]
L0435  ldr      q0, [sp, #0x360]
L0436  ldr      q1, [sp, #0x340]
L0437  ldr      x9, [sp, #0x350]
L0438  str      x8, [sp, #0x2d0]
L0439  str      q0, [sp, #0x2c0]
L0440  str      q0, [sp, #0xb0]
L0441  str      x8, [sp, #0xc0]
L0442  str      q1, [sp, #0x90]
L0443  str      x9, [sp, #0xa0]
L0444  add      x8, sp, #0x1c8
L0445  add      x0, sp, #0xb0
L0446  add      x1, sp, #0x90
L0447  mov      x2, xzr
L0448  bl       TSVector::op_Subtraction
L0449  ldr      x8, [sp, #0x1d8]
L0450  ldr      q0, [x24]
L0451  str      x8, [sp, #0x370]
L0452  str      q0, [sp, #0x360]
L0453  str      x8, [x21, #0x10]
L0454  str      q0, [x21]
L0455  adrp     x8, ext_00001
L0456  ldr      x8, [x8, #0x698]
L0457  ldr      x0, [x8]
L0458  ldr      w8, [x0, #0xe0]
L0459  cbnz     w8, L0461
L0460  bl       ext_00016
L0461  mov      w0, wzr
L0462  mov      x1, xzr
L0463  bl       FP::op_Implicit
L0464  ldr      x8, [x19, #0x50]
L0465  str      x0, [x19, #0x20]
L0466  cbz      x8, L0486
L0467  ldr      x9, [x20, #0x10]
L0468  ldr      q0, [x20]
L0469  add      x1, sp, #0x3a0
L0470  add      x2, sp, #0x380
L0471  str      x9, [sp, #0x20]
L0472  str      q0, [sp, #0x10]
L0473  ldr      x10, [x21, #0x10]
L0474  ldr      q1, [x21]
L0475  ldr      x3, [x19, #0x38]
L0476  str      x10, [sp, #0x370]
L0477  str      q1, [sp, #0x360]
L0478  ldr      x11, [x8, #0x18]
L0479  ldr      x0, [x8, #0x40]
L0480  str      q0, [sp, #0x3a0]
L0481  str      x9, [sp, #0x3b0]
L0482  str      q1, [sp, #0x380]
L0483  str      x10, [sp, #0x390]
L0484  ldr      x4, [x8, #0x28]
L0485  blr      x11
L0486  add      sp, sp, #0x3c0
L0487  ldp      x19, x30, [sp, #0x40]
L0488  ldp      x21, x20, [sp, #0x30]
L0489  ldp      x23, x22, [sp, #0x20]
L0490  ldp      x25, x24, [sp, #0x10]
L0491  ldr      x28, [sp], #0x50
L0492  ret
L0493  bl       ext_00011
