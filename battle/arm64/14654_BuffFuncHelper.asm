; 98797  BuffFuncHelper::TriggerBuff(buffTriggerTargetType, triggerBuffList, buffOwner, target, heroID, dieCanAdd)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x25, ext_00000
L0008  ldrb     w8, [x25, #0xd03]
L0009  mov      w21, w5
L0010  mov      w22, w4
L0011  mov      x23, x3
L0012  mov      x20, x2
L0013  mov      x19, x1
L0014  mov      w24, w0
L0015  tbnz     w8, #0, L0057
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xae8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0xaf0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0xaf8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xf58]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00137
L0029  ldr      x0, [x0, #0x70]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0xec8]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00001
L0035  ldr      x0, [x0, #0xec0]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00001
L0038  ldr      x0, [x0, #0xee8]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00001
L0041  ldr      x0, [x0, #0xf70]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00184
L0044  ldr      x0, [x0, #0xb00]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00001
L0047  ldr      x0, [x0, #0xcb0]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00001
L0050  ldr      x0, [x0, #0xcb8]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00001
L0053  ldr      x0, [x0, #0xe20]
L0054  bl       ext_00002
L0055  mov      w8, #1
L0056  strb     w8, [x25, #0xd03]
L0057  sub      w8, w24, #1
L0058  cmp      w8, #0x1f
L0059  b.hi     L1143
L0060  adrp     x9, ext_00114
L0061  adrp     x25, ext_00001
L0062  adrp     x27, ext_00001
L0063  adrp     x29, ext_00184
L0064  adrp     x26, ext_00001
L0065  adrp     x24, ext_00001
L0066  add      x9, x9, #0xb82
L0067  adrp     x28, ext_00001
L0068  ldr      x25, [x25, #0xcb8]
L0069  ldr      x27, [x27, #0xf58]
L0070  ldr      x29, [x29, #0xae8]
L0071  ldr      x26, [x26, #0xf70]
L0072  ldr      x24, [x24, #0xee8]
L0073  adr      x10, L0078
L0074  ldrh     w11, [x9, x8, lsl #1]
L0075  add      x10, x10, x11, lsl #2
L0076  ldr      x28, [x28, #0xec0]
L0077  br       x10
L0078  mov      x0, x20
L0079  b        L1072
L0080  cbz      x20, L1162
L0081  ldr      x8, [x20]
L0082  mov      x0, x20
L0083  ldp      x9, x1, [x8, #0x1e8]
L0084  blr      x9
L0085  cmp      w0, #1
L0086  b.ne     L1143
L0087  ldr      x8, [x20, #0x10]
L0088  cbz      x8, L1162
L0089  ldr      x0, [x8, #0x40]
L0090  cbz      x0, L1162
L0091  ldr      w1, [x20, #0x58]
L0092  mov      w2, #1
L0093  mov      w3, #1
L0094  mov      w5, #1
L0095  mov      w4, wzr
L0096  mov      x6, xzr
L0097  bl       ActorEntityMgr::GetAllActorsBySide
L0098  mov      w2, #1
L0099  mov      x1, x20
L0100  bl       BuffFuncHelper::GetSamePlayerActors
L0101  cbz      x0, L1162
L0102  ldr      x2, [x24]
L0103  adrp     x22, ext_00137
L0104  ldr      x22, [x22, #0x70]
L0105  mov      x1, x20
L0106  mov      x21, x0
L0107  bl       ext_00115
L0108  mov      x0, x20
L0109  mov      x1, x20
L0110  mov      x2, x19
L0111  mov      w3, wzr
L0112  bl       BuffFuncHelper::AddBuffList
L0113  mov      w23, #2
L0114  mov      x0, x20
L0115  mov      x1, x21
L0116  mov      x2, x19
L0117  bl       BuffFuncHelper::SelectOneAddBuff
L0118  subs     w23, w23, #1
L0119  b.ne     L0114
L0120  ldp      w2, w8, [x21, #0x18]
L0121  add      w8, w8, #1
L0122  cmp      w2, #1
L0123  stp      wzr, w8, [x21, #0x18]
L0124  b.lt     L0129
L0125  ldr      x0, [x21, #0x10]
L0126  mov      w1, wzr
L0127  mov      x3, xzr
L0128  bl       ext_00059
L0129  ldr      x8, [x20, #0x90]
L0130  cbz      x8, L1162
L0131  ldr      x8, [x8, #0x30]
L0132  cbz      x8, L1162
L0133  ldr      x1, [x8, #0x30]
L0134  ldr      x2, [x22]
L0135  mov      x0, x21
L0136  bl       ext_00155
L0137  ldr      w8, [x21, #0x18]
L0138  cmp      w8, #1
L0139  b.ge     L0702
L0140  b        L1143
L0141  cbz      x20, L1162
L0142  ldr      x8, [x20, #0x10]
L0143  cbz      x8, L1162
L0144  ldr      x0, [x8, #0x40]
L0145  cbz      x0, L1162
L0146  ldr      w1, [x20, #0x58]
L0147  mov      w2, #1
L0148  mov      w3, #1
L0149  mov      w5, #1
L0150  mov      w4, wzr
L0151  mov      x6, xzr
L0152  bl       ActorEntityMgr::GetAllActorsBySide
L0153  mov      w2, #1
L0154  mov      x1, x20
L0155  bl       BuffFuncHelper::GetSamePlayerActors
L0156  cbz      x0, L1162
L0157  ldr      w8, [x0, #0x18]
L0158  mov      x21, x0
L0159  cmp      w8, #1
L0160  b.lt     L1143
L0161  ldr      x0, [x27]
L0162  adrp     x22, ext_00184
L0163  ldr      x22, [x22, #0xaf0]
L0164  bl       ext_00004
L0165  ldr      x2, [x22]
L0166  b        L0868
L0167  mov      x0, x20
L0168  mov      x1, xzr
L0169  mov      x2, xzr
L0170  bl       ActorEntity::op_Inequality
L0171  tbz      w0, #0, L1143
L0172  cbz      x20, L1162
L0173  ldr      x8, [x20, #0x10]
L0174  cbz      x8, L1162
L0175  ldr      x0, [x8, #0x40]
L0176  cbz      x0, L1162
L0177  ldr      w1, [x20, #0x58]
L0178  and      w4, w21, #1
L0179  mov      w5, #1
L0180  mov      w2, wzr
L0181  mov      w3, wzr
L0182  mov      x6, xzr
L0183  bl       ActorEntityMgr::GetAllActorsBySide
L0184  mov      w2, #1
L0185  mov      x1, x20
L0186  bl       BuffFuncHelper::GetSamePlayerActors
L0187  ldr      x8, [x20]
L0188  mov      x22, x0
L0189  mov      x0, x20
L0190  ldp      x9, x1, [x8, #0x1e8]
L0191  blr      x9
L0192  cmp      w0, #1
L0193  b.ne     L1117
L0194  ldr      x8, [x20]
L0195  adrp     x23, ext_00184
L0196  mov      x0, x20
L0197  ldp      x9, x1, [x8, #0x1a8]
L0198  ldr      x23, [x23, #0xaf8]
L0199  blr      x9
L0200  ldr      x8, [x23]
L0201  str      w0, [sp, #8]
L0202  add      x1, sp, #8
L0203  mov      x0, x8
L0204  bl       ext_00040
L0205  cbz      x22, L1162
L0206  adrp     x8, ext_00184
L0207  ldr      x8, [x8, #0xb00]
L0208  mov      x1, x0
L0209  mov      x0, x22
L0210  ldr      x2, [x8]
L0211  bl       ext_00236
L0212  b        L1118
L0213  cbz      x20, L1162
L0214  ldr      x8, [x20, #0x10]
L0215  cbz      x8, L1162
L0216  ldr      x0, [x8, #0x40]
L0217  cbz      x0, L1162
L0218  ldr      w1, [x20, #0x58]
L0219  mov      w5, #1
L0220  mov      w2, wzr
L0221  mov      w3, wzr
L0222  mov      w4, wzr
L0223  mov      x6, xzr
L0224  bl       ActorEntityMgr::GetAllActorsBySide
L0225  mov      w2, #1
L0226  mov      x1, x20
L0227  bl       BuffFuncHelper::GetSamePlayerActors
L0228  ldr      x8, [x20, #0x10]
L0229  cbz      x8, L1162
L0230  mov      x21, x0
L0231  cbnz     x0, L0355
L0232  b        L1162
L0233  cbz      x20, L1162
L0234  ldr      x8, [x20, #0x10]
L0235  cbz      x8, L1162
L0236  ldr      x0, [x8, #0x40]
L0237  cbz      x0, L1162
L0238  ldr      w1, [x20, #0x58]
L0239  mov      w5, #1
L0240  mov      w2, wzr
L0241  mov      w3, wzr
L0242  mov      w4, wzr
L0243  mov      x6, xzr
L0244  bl       ActorEntityMgr::GetAllActorsBySide
L0245  mov      w2, #1
L0246  mov      x1, x20
L0247  bl       BuffFuncHelper::GetSamePlayerActors
L0248  ldr      x8, [x27]
L0249  mov      x21, x0
L0250  mov      x0, x8
L0251  bl       ext_00004
L0252  ldr      x2, [x29]
L0253  mov      x1, xzr
L0254  mov      x3, xzr
L0255  mov      x22, x0
L0256  bl       ext_00123
L0257  cbz      x21, L1162
L0258  ldr      x2, [x26]
L0259  mov      x0, x21
L0260  mov      x1, x22
L0261  bl       ext_00124
L0262  ldr      w8, [x21, #0x18]
L0263  cmp      w8, #1
L0264  b.ge     L0876
L0265  b        L1143
L0266  cbz      x20, L1162
L0267  ldr      x8, [x20, #0x10]
L0268  cbz      x8, L1162
L0269  ldr      x0, [x8, #0x40]
L0270  cbz      x0, L1162
L0271  ldr      w1, [x20, #0x58]
L0272  mov      w5, #1
L0273  mov      w2, wzr
L0274  mov      w3, wzr
L0275  mov      w4, wzr
L0276  mov      x6, xzr
L0277  bl       ActorEntityMgr::GetAllActorsBySide
L0278  mov      w2, #1
L0279  mov      x1, x20
L0280  bl       BuffFuncHelper::GetSamePlayerActors
L0281  ldr      x8, [x27]
L0282  mov      x21, x0
L0283  mov      x0, x8
L0284  bl       ext_00004
L0285  ldr      x2, [x29]
L0286  mov      x1, xzr
L0287  mov      x3, xzr
L0288  mov      x22, x0
L0289  bl       ext_00123
L0290  cbz      x21, L1162
L0291  ldr      x2, [x26]
L0292  mov      x0, x21
L0293  mov      x1, x22
L0294  bl       ext_00124
L0295  b        L1054
L0296  cbz      x20, L1162
L0297  ldr      x8, [x20, #0x10]
L0298  cbz      x8, L1162
L0299  ldr      x0, [x8, #0x40]
L0300  cbz      x0, L1162
L0301  mov      x1, xzr
L0302  bl       ActorEntityMgr::GetCaptainHeroEntity
L0303  b        L1072
L0304  cbz      x20, L1162
L0305  ldr      x8, [x20, #0x90]
L0306  cbz      x8, L1162
L0307  ldr      x0, [x8, #0x28]
L0308  cbz      x0, L1162
L0309  mov      x1, xzr
L0310  bl       BattleHeroMgr::GetLowestShieldHero
L0311  b        L1072
L0312  cbz      x20, L1162
L0313  ldr      x8, [x20, #0x10]
L0314  cbz      x8, L1162
L0315  ldr      x0, [x8, #0x40]
L0316  cbz      x0, L1162
L0317  ldr      w1, [x20, #0x58]
L0318  mov      w2, #1
L0319  mov      w5, #1
L0320  mov      w3, wzr
L0321  mov      w4, wzr
L0322  mov      x6, xzr
L0323  bl       ActorEntityMgr::GetAllActorsBySide
L0324  mov      w2, #1
L0325  mov      x1, x20
L0326  bl       BuffFuncHelper::GetSamePlayerActors
L0327  ldr      x8, [x20, #0x10]
L0328  cbz      x8, L1162
L0329  mov      x21, x0
L0330  cbz      x0, L1162
L0331  ldr      x0, [x8, #0x30]
L0332  cbz      x0, L1162
L0333  ldr      w2, [x21, #0x18]
L0334  mov      w1, wzr
L0335  mov      x3, xzr
L0336  bl       TSRandom::Next
L0337  ldr      w8, [x21, #0x18]
L0338  cmp      w8, #1
L0339  b.lt     L0353
L0340  ldr      x2, [x25]
L0341  mov      w22, w0
L0342  mov      x0, x21
L0343  mov      w1, w22
L0344  bl       ext_00039
L0345  mov      x1, x20
L0346  mov      x2, x19
L0347  mov      w3, wzr
L0348  bl       BuffFuncHelper::AddBuffList
L0349  ldr      x2, [x28]
L0350  mov      x0, x21
L0351  mov      w1, w22
L0352  bl       ext_00086
L0353  ldr      x8, [x20, #0x10]
L0354  cbz      x8, L1162
L0355  ldr      x0, [x8, #0x30]
L0356  cbz      x0, L1162
L0357  ldr      w2, [x21, #0x18]
L0358  mov      w1, wzr
L0359  mov      x3, xzr
L0360  bl       TSRandom::Next
L0361  ldr      w8, [x21, #0x18]
L0362  cmp      w8, #1
L0363  b.ge     L0433
L0364  b        L1143
L0365  cbz      x20, L1162
L0366  ldr      x8, [x20, #0x10]
L0367  cbz      x8, L1162
L0368  ldr      x0, [x8, #0x40]
L0369  cbz      x0, L1162
L0370  ldr      w1, [x20, #0x58]
L0371  mov      w2, #1
L0372  mov      w5, #1
L0373  mov      w3, wzr
L0374  mov      w4, wzr
L0375  mov      x6, xzr
L0376  bl       ActorEntityMgr::GetAllActorsBySide
L0377  mov      w2, #1
L0378  mov      x1, x20
L0379  bl       BuffFuncHelper::GetSamePlayerActors
L0380  cbz      x0, L1162
L0381  ldr      x2, [x24]
L0382  mov      x1, x20
L0383  mov      x21, x0
L0384  bl       ext_00115
L0385  mov      x0, x20
L0386  mov      x1, x20
L0387  mov      x2, x19
L0388  mov      w3, wzr
L0389  bl       BuffFuncHelper::AddBuffList
L0390  mov      w22, #2
L0391  mov      x0, x20
L0392  mov      x1, x21
L0393  mov      x2, x19
L0394  bl       BuffFuncHelper::SelectOneAddBuff
L0395  subs     w22, w22, #1
L0396  b.ne     L0391
L0397  b        L1143
L0398  cbz      x20, L1162
L0399  ldr      x8, [x20, #0x10]
L0400  cbz      x8, L1162
L0401  ldr      x0, [x8, #0x40]
L0402  cbz      x0, L1162
L0403  ldr      w1, [x20, #0x58]
L0404  mov      w2, #1
L0405  mov      w5, #1
L0406  mov      w3, wzr
L0407  mov      w4, wzr
L0408  mov      x6, xzr
L0409  bl       ActorEntityMgr::GetAllActorsBySide
L0410  mov      w2, #1
L0411  mov      x1, x20
L0412  bl       BuffFuncHelper::GetSamePlayerActors
L0413  cbz      x0, L1162
L0414  ldr      x2, [x24]
L0415  mov      x1, x20
L0416  mov      x21, x0
L0417  bl       ext_00115
L0418  mov      x0, x20
L0419  mov      x1, x20
L0420  mov      x2, x19
L0421  mov      w3, wzr
L0422  bl       BuffFuncHelper::AddBuffList
L0423  ldr      w2, [x21, #0x18]
L0424  cmp      w2, #1
L0425  b.lt     L1143
L0426  ldr      x8, [x20, #0x10]
L0427  cbz      x8, L1162
L0428  ldr      x0, [x8, #0x30]
L0429  cbz      x0, L1162
L0430  mov      w1, wzr
L0431  mov      x3, xzr
L0432  bl       TSRandom::Next
L0433  ldr      x2, [x25]
L0434  mov      w1, w0
L0435  b        L1070
L0436  cbz      x23, L1143
L0437  adrp     x8, ext_00001
L0438  ldr      x8, [x8, #0xe20]
L0439  ldr      x9, [x23]
L0440  ldr      x8, [x8]
L0441  ldrb     w11, [x9, #0x130]
L0442  ldrb     w10, [x8, #0x130]
L0443  cmp      w11, w10
L0444  b.lo     L1143
L0445  ldr      x9, [x9, #0xc8]
L0446  add      x9, x9, x10, lsl #3
L0447  ldur     x9, [x9, #-8]
L0448  cmp      x9, x8
L0449  csel     x8, x23, xzr, eq
L0450  b.ne     L1143
L0451  cbz      x8, L1162
L0452  ldr      x8, [x8, #0x248]
L0453  cbz      x8, L1162
L0454  ldrb     w8, [x8, #0x28]
L0455  cbnz     w8, L1143
L0456  mov      x0, x23
L0457  b        L1072
L0458  mov      x0, x20
L0459  mov      x1, xzr
L0460  mov      x2, xzr
L0461  bl       ActorEntity::op_Inequality
L0462  tbz      w0, #0, L1143
L0463  cbz      x20, L1162
L0464  ldr      x8, [x20, #0x10]
L0465  cbz      x8, L1162
L0466  ldr      x0, [x8, #0x40]
L0467  cbz      x0, L1162
L0468  ldr      w1, [x20, #0x58]
L0469  mov      w5, #1
L0470  mov      w2, wzr
L0471  mov      w3, wzr
L0472  mov      w4, wzr
L0473  mov      x6, xzr
L0474  bl       ActorEntityMgr::GetAllActorsBySide
L0475  mov      w2, #1
L0476  mov      x1, x20
L0477  bl       BuffFuncHelper::GetSamePlayerActors
L0478  cbz      x0, L1162
L0479  ldr      w8, [x0, #0x18]
L0480  mov      x21, x0
L0481  cmp      w8, #1
L0482  b.lt     L1143
L0483  mov      w22, wzr
L0484  ldr      x2, [x25]
L0485  mov      x0, x21
L0486  mov      w1, w22
L0487  bl       ext_00039
L0488  mov      x1, x20
L0489  mov      x2, xzr
L0490  mov      x23, x0
L0491  bl       ActorEntity::op_Inequality
L0492  tbz      w0, #0, L0498
L0493  mov      x0, x23
L0494  mov      x1, x20
L0495  mov      x2, x19
L0496  mov      w3, wzr
L0497  bl       BuffFuncHelper::AddBuffList
L0498  ldr      w8, [x21, #0x18]
L0499  add      w22, w22, #1
L0500  cmp      w22, w8
L0501  b.lt     L0484
L0502  b        L1143
L0503  mov      x0, x20
L0504  mov      x1, xzr
L0505  mov      x2, xzr
L0506  bl       ActorEntity::op_Inequality
L0507  tbz      w0, #0, L1143
L0508  cbz      x20, L1162
L0509  ldr      x8, [x20, #0x10]
L0510  cbz      x8, L1162
L0511  ldr      x0, [x8, #0x40]
L0512  cbz      x0, L1162
L0513  ldr      w1, [x20, #0x58]
L0514  mov      w5, #1
L0515  mov      w2, wzr
L0516  mov      w3, wzr
L0517  mov      w4, wzr
L0518  mov      x6, xzr
L0519  bl       ActorEntityMgr::GetAllActorsBySide
L0520  mov      w2, #1
L0521  mov      x1, x20
L0522  bl       BuffFuncHelper::GetSamePlayerActors
L0523  cbz      x0, L1162
L0524  ldr      w8, [x0, #0x18]
L0525  mov      x21, x0
L0526  cmp      w8, #1
L0527  b.lt     L0541
L0528  mov      w22, wzr
L0529  ldr      x2, [x25]
L0530  mov      x0, x21
L0531  mov      w1, w22
L0532  bl       ext_00039
L0533  mov      x1, x20
L0534  mov      x2, x19
L0535  mov      w3, wzr
L0536  bl       BuffFuncHelper::AddBuffList
L0537  ldr      w8, [x21, #0x18]
L0538  add      w22, w22, #1
L0539  cmp      w22, w8
L0540  b.lt     L0529
L0541  ldr      x8, [x20, #0x90]
L0542  cbz      x8, L1135
L0543  ldr      x8, [x8, #0x38]
L0544  cbz      x8, L1162
L0545  ldr      x21, [x8, #0x28]
L0546  b        L1136
L0547  cbz      x20, L1162
L0548  ldr      x8, [x20, #0x10]
L0549  cbz      x8, L1162
L0550  ldr      x0, [x8, #0x40]
L0551  cbz      x0, L1162
L0552  ldr      w1, [x20, #0x58]
L0553  mov      w2, #1
L0554  mov      w5, #1
L0555  mov      w3, wzr
L0556  mov      w4, wzr
L0557  mov      x6, xzr
L0558  bl       ActorEntityMgr::GetAllActorsBySide
L0559  mov      w2, #1
L0560  mov      x1, x20
L0561  bl       BuffFuncHelper::GetSamePlayerActors
L0562  cbz      x0, L1162
L0563  ldr      x2, [x24]
L0564  mov      x1, x20
L0565  mov      x21, x0
L0566  bl       ext_00115
L0567  mov      x0, x20
L0568  mov      x1, x20
L0569  mov      x2, x19
L0570  mov      w3, wzr
L0571  bl       BuffFuncHelper::AddBuffList
L0572  mov      w22, #4
L0573  mov      x0, x20
L0574  mov      x1, x21
L0575  mov      x2, x19
L0576  bl       BuffFuncHelper::SelectOneAddBuff
L0577  subs     w22, w22, #1
L0578  b.ne     L0573
L0579  b        L1143
L0580  mov      x0, x20
L0581  mov      x1, x20
L0582  mov      x2, x19
L0583  mov      w3, wzr
L0584  bl       BuffFuncHelper::AddBuffList
L0585  cbz      x20, L1162
L0586  ldr      x8, [x20, #0x10]
L0587  cbz      x8, L1162
L0588  ldr      x0, [x8, #0x40]
L0589  cbz      x0, L1162
L0590  ldr      w1, [x20, #0x58]
L0591  mov      w2, #1
L0592  mov      w5, #1
L0593  mov      w3, wzr
L0594  mov      w4, wzr
L0595  mov      x6, xzr
L0596  bl       ActorEntityMgr::GetAllActorsBySide
L0597  mov      w2, #1
L0598  mov      x1, x20
L0599  bl       BuffFuncHelper::GetSamePlayerActors
L0600  cbz      x0, L1162
L0601  ldr      x2, [x24]
L0602  mov      x1, x20
L0603  mov      x21, x0
L0604  bl       ext_00115
L0605  ldr      x8, [x20]
L0606  mov      x0, x20
L0607  ldp      x9, x1, [x8, #0x1e8]
L0608  blr      x9
L0609  cmp      w0, #1
L0610  b.ne     L0642
L0611  ldr      x8, [x20]
L0612  mov      x0, x20
L0613  ldp      x9, x1, [x8, #0x1a8]
L0614  blr      x9
L0615  cmp      w0, w22
L0616  b.eq     L0642
L0617  ldr      w8, [x21, #0x18]
L0618  cmp      w8, #1
L0619  b.lt     L0642
L0620  mov      w23, wzr
L0621  ldr      x2, [x25]
L0622  mov      x0, x21
L0623  mov      w1, w23
L0624  bl       ext_00039
L0625  cbz      x0, L1162
L0626  ldr      x8, [x0]
L0627  mov      x24, x0
L0628  ldp      x9, x1, [x8, #0x1e8]
L0629  blr      x9
L0630  cmp      w0, #1
L0631  b.ne     L0638
L0632  ldr      x8, [x24]
L0633  mov      x0, x24
L0634  ldp      x9, x1, [x8, #0x1a8]
L0635  blr      x9
L0636  cmp      w0, w22
L0637  b.eq     L1151
L0638  ldr      w8, [x21, #0x18]
L0639  add      w23, w23, #1
L0640  cmp      w23, w8
L0641  b.lt     L0621
L0642  mov      w22, #4
L0643  mov      x0, x20
L0644  mov      x1, x21
L0645  mov      x2, x19
L0646  bl       BuffFuncHelper::SelectOneAddBuff
L0647  subs     w22, w22, #1
L0648  b.ne     L0643
L0649  b        L1143
L0650  cbz      x20, L1162
L0651  ldr      x8, [x20, #0x10]
L0652  cbz      x8, L1162
L0653  ldr      x0, [x8, #0x40]
L0654  cbz      x0, L1162
L0655  ldr      w1, [x20, #0x58]
L0656  mov      w2, #1
L0657  mov      w3, #1
L0658  b        L0667
L0659  cbz      x20, L1162
L0660  ldr      x8, [x20, #0x10]
L0661  cbz      x8, L1162
L0662  ldr      x0, [x8, #0x40]
L0663  cbz      x0, L1162
L0664  ldr      w1, [x20, #0x58]
L0665  mov      w2, #1
L0666  mov      w3, #5
L0667  mov      w5, #1
L0668  mov      w4, wzr
L0669  mov      x6, xzr
L0670  bl       ActorEntityMgr::GetAllActorsBySide
L0671  mov      w2, #1
L0672  mov      x1, x20
L0673  bl       BuffFuncHelper::GetSamePlayerActors
L0674  mov      x1, x0
L0675  mov      x0, x20
L0676  b        L0704
L0677  cbz      x20, L1162
L0678  ldr      x8, [x20, #0x10]
L0679  cbz      x8, L1162
L0680  ldr      x0, [x8, #0x40]
L0681  cbz      x0, L1162
L0682  ldr      w1, [x20, #0x58]
L0683  mov      w2, #1
L0684  mov      w3, #1
L0685  mov      w5, #1
L0686  mov      w4, wzr
L0687  mov      x6, xzr
L0688  bl       ActorEntityMgr::GetAllActorsBySide
L0689  mov      w2, #1
L0690  mov      x1, x20
L0691  bl       BuffFuncHelper::GetSamePlayerActors
L0692  cbz      x0, L1162
L0693  ldr      x2, [x24]
L0694  mov      x1, x20
L0695  mov      x21, x0
L0696  bl       ext_00115
L0697  mov      x0, x20
L0698  mov      x1, x20
L0699  mov      x2, x19
L0700  mov      w3, wzr
L0701  bl       BuffFuncHelper::AddBuffList
L0702  mov      x0, x20
L0703  mov      x1, x21
L0704  mov      x2, x19
L0705  ldp      x29, x30, [sp, #0x60]
L0706  ldp      x20, x19, [sp, #0x50]
L0707  ldp      x22, x21, [sp, #0x40]
L0708  ldp      x24, x23, [sp, #0x30]
L0709  ldp      x26, x25, [sp, #0x20]
L0710  ldp      x28, x27, [sp, #0x10]
L0711  add      sp, sp, #0x70
L0712  b        BuffFuncHelper::SelectOneAddBuff
L0713  cbz      x20, L1162
L0714  ldr      x8, [x20, #0x10]
L0715  cbz      x8, L1162
L0716  ldr      x0, [x8, #0x40]
L0717  cbz      x0, L1162
L0718  ldr      w1, [x20, #0x58]
L0719  mov      w2, #1
L0720  mov      w3, #1
L0721  mov      w5, #1
L0722  mov      w4, wzr
L0723  mov      x6, xzr
L0724  bl       ActorEntityMgr::GetAllActorsBySide
L0725  mov      w2, #1
L0726  mov      x1, x20
L0727  bl       BuffFuncHelper::GetSamePlayerActors
L0728  cbz      x0, L1162
L0729  ldr      x2, [x24]
L0730  mov      x1, x20
L0731  mov      x21, x0
L0732  bl       ext_00115
L0733  mov      x0, x20
L0734  mov      x1, x20
L0735  mov      x2, x19
L0736  mov      w3, wzr
L0737  bl       BuffFuncHelper::AddBuffList
L0738  mov      w22, #2
L0739  mov      x0, x20
L0740  mov      x1, x21
L0741  mov      x2, x19
L0742  bl       BuffFuncHelper::SelectOneAddBuff
L0743  subs     w22, w22, #1
L0744  b.ne     L0739
L0745  b        L1143
L0746  cbz      x20, L1162
L0747  ldr      x8, [x20, #0x10]
L0748  cbz      x8, L1162
L0749  ldr      x0, [x8, #0x40]
L0750  cbz      x0, L1162
L0751  ldr      w1, [x20, #0x58]
L0752  mov      w2, #1
L0753  mov      w5, #1
L0754  mov      w3, wzr
L0755  mov      w4, wzr
L0756  mov      x6, xzr
L0757  bl       ActorEntityMgr::GetAllActorsBySide
L0758  mov      w2, #1
L0759  mov      x1, x20
L0760  bl       BuffFuncHelper::GetSamePlayerActors
L0761  mov      x21, x0
L0762  mov      w22, #3
L0763  mov      x0, x20
L0764  mov      x1, x21
L0765  mov      x2, x19
L0766  bl       BuffFuncHelper::SelectOneAddBuff
L0767  subs     w22, w22, #1
L0768  b.ne     L0763
L0769  b        L1143
L0770  cbz      x20, L1162
L0771  ldr      x8, [x20, #0x10]
L0772  cbz      x8, L1162
L0773  ldr      x0, [x8, #0x40]
L0774  cbz      x0, L1162
L0775  ldr      w1, [x20, #0x58]
L0776  and      w4, w21, #1
L0777  mov      w2, #1
L0778  mov      w3, #1
L0779  mov      w5, #1
L0780  mov      x6, xzr
L0781  bl       ActorEntityMgr::GetAllActorsBySide
L0782  mov      w2, #1
L0783  mov      x1, x20
L0784  bl       BuffFuncHelper::GetSamePlayerActors
L0785  cbz      x0, L1162
L0786  ldr      w8, [x0, #0x18]
L0787  mov      x22, x0
L0788  cmp      w8, #1
L0789  b.lt     L1143
L0790  mov      w23, wzr
L0791  ldr      x2, [x25]
L0792  mov      x0, x22
L0793  mov      w1, w23
L0794  bl       ext_00039
L0795  and      w3, w21, #1
L0796  mov      x1, x20
L0797  mov      x2, x19
L0798  bl       BuffFuncHelper::AddBuffList
L0799  ldr      w8, [x22, #0x18]
L0800  add      w23, w23, #1
L0801  cmp      w23, w8
L0802  b.lt     L0791
L0803  b        L1143
L0804  cbz      x20, L1162
L0805  ldr      x8, [x20, #0x10]
L0806  cbz      x8, L1162
L0807  ldr      x0, [x8, #0x40]
L0808  cbz      x0, L1162
L0809  ldr      w1, [x20, #0x58]
L0810  mov      w2, #1
L0811  mov      w5, #1
L0812  mov      w3, wzr
L0813  mov      w4, wzr
L0814  mov      x6, xzr
L0815  bl       ActorEntityMgr::GetAllActorsBySide
L0816  mov      w2, #1
L0817  mov      x1, x20
L0818  bl       BuffFuncHelper::GetSamePlayerActors
L0819  cbz      x0, L1162
L0820  ldr      x2, [x24]
L0821  mov      x1, x20
L0822  mov      x21, x0
L0823  bl       ext_00115
L0824  mov      x0, x20
L0825  mov      x1, x20
L0826  mov      x2, x19
L0827  mov      w3, wzr
L0828  bl       BuffFuncHelper::AddBuffList
L0829  mov      w22, #3
L0830  mov      x0, x20
L0831  mov      x1, x21
L0832  mov      x2, x19
L0833  bl       BuffFuncHelper::SelectOneAddBuff
L0834  subs     w22, w22, #1
L0835  b.ne     L0830
L0836  b        L1143
L0837  mov      x0, x20
L0838  mov      x1, x20
L0839  mov      x2, x19
L0840  mov      w3, wzr
L0841  bl       BuffFuncHelper::AddBuffList
L0842  cbz      x20, L1162
L0843  ldr      x8, [x20, #0x10]
L0844  cbz      x8, L1162
L0845  ldr      x0, [x8, #0x40]
L0846  cbz      x0, L1162
L0847  ldr      w1, [x20, #0x58]
L0848  mov      w2, #1
L0849  mov      w3, #1
L0850  mov      w5, #1
L0851  mov      w4, wzr
L0852  mov      x6, xzr
L0853  bl       ActorEntityMgr::GetAllActorsBySide
L0854  mov      w2, #1
L0855  mov      x1, x20
L0856  bl       BuffFuncHelper::GetSamePlayerActors
L0857  cbz      x0, L1162
L0858  ldr      x2, [x24]
L0859  mov      x1, x20
L0860  mov      x21, x0
L0861  bl       ext_00115
L0862  ldr      w8, [x21, #0x18]
L0863  cmp      w8, #1
L0864  b.lt     L1143
L0865  ldr      x0, [x27]
L0866  bl       ext_00004
L0867  ldr      x2, [x29]
L0868  mov      x1, xzr
L0869  mov      x3, xzr
L0870  mov      x22, x0
L0871  bl       ext_00123
L0872  ldr      x2, [x26]
L0873  mov      x0, x21
L0874  mov      x1, x22
L0875  bl       ext_00124
L0876  ldr      x2, [x25]
L0877  mov      x0, x21
L0878  mov      w1, wzr
L0879  b        L1071
L0880  cbz      x20, L1162
L0881  ldr      w0, [x20, #0x58]
L0882  mov      x1, xzr
L0883  bl       ActorEntityHelper::GetEnemySides
L0884  ldr      x8, [x20, #0x10]
L0885  cbz      x8, L1162
L0886  mov      w1, w0
L0887  ldr      x0, [x8, #0x40]
L0888  cbz      x0, L1162
L0889  mov      w2, #1
L0890  mov      w3, #1
L0891  mov      w5, #1
L0892  mov      w4, wzr
L0893  mov      x6, xzr
L0894  bl       ActorEntityMgr::GetAllActorsBySide
L0895  mov      x21, x0
L0896  mov      w22, #2
L0897  mov      x0, x20
L0898  mov      x1, x21
L0899  mov      x2, x19
L0900  bl       BuffFuncHelper::SelectOneAddBuff
L0901  subs     w22, w22, #1
L0902  b.ne     L0897
L0903  b        L1143
L0904  cbz      x20, L1162
L0905  ldr      x8, [x20, #0x10]
L0906  cbz      x8, L1162
L0907  ldr      x0, [x8, #0x40]
L0908  cbz      x0, L1162
L0909  mov      w1, #2
L0910  mov      w2, #1
L0911  mov      w5, #1
L0912  mov      w3, wzr
L0913  mov      w4, wzr
L0914  mov      x6, xzr
L0915  bl       ActorEntityMgr::GetAllActorsBySide
L0916  cbz      x0, L1162
L0917  ldr      w8, [x0, #0x18]
L0918  mov      x22, x0
L0919  cmp      w8, #1
L0920  b.lt     L1143
L0921  mov      w23, wzr
L0922  ldr      x2, [x25]
L0923  mov      x0, x22
L0924  mov      w1, w23
L0925  bl       ext_00039
L0926  cbz      x0, L1162
L0927  ldr      x8, [x0]
L0928  mov      x24, x0
L0929  ldr      x9, [x8, #0x248]
L0930  ldr      x1, [x8, #0x250]
L0931  blr      x9
L0932  tbz      w0, #0, L0938
L0933  and      w3, w21, #1
L0934  mov      x0, x24
L0935  mov      x1, x20
L0936  mov      x2, x19
L0937  bl       BuffFuncHelper::AddBuffList
L0938  ldr      w8, [x22, #0x18]
L0939  add      w23, w23, #1
L0940  cmp      w23, w8
L0941  b.lt     L0922
L0942  b        L1143
L0943  cbz      x20, L1162
L0944  ldr      x8, [x20, #0x10]
L0945  cbz      x8, L1162
L0946  ldr      x0, [x8, #0x40]
L0947  cbz      x0, L1162
L0948  ldr      w1, [x20, #0x58]
L0949  and      w4, w21, #1
L0950  mov      w2, #1
L0951  mov      w3, #1
L0952  mov      w5, #1
L0953  mov      x6, xzr
L0954  bl       ActorEntityMgr::GetAllActorsBySide
L0955  mov      w2, #1
L0956  mov      x1, x20
L0957  bl       BuffFuncHelper::GetSamePlayerActors
L0958  cbz      x0, L1162
L0959  ldr      w8, [x0, #0x18]
L0960  mov      x22, x0
L0961  cmp      w8, #1
L0962  b.lt     L1143
L0963  mov      w23, wzr
L0964  ldr      x2, [x25]
L0965  mov      x0, x22
L0966  mov      w1, w23
L0967  bl       ext_00039
L0968  mov      x1, x20
L0969  mov      x2, xzr
L0970  mov      x24, x0
L0971  bl       ActorEntity::op_Inequality
L0972  tbz      w0, #0, L0978
L0973  and      w3, w21, #1
L0974  mov      x0, x24
L0975  mov      x1, x20
L0976  mov      x2, x19
L0977  bl       BuffFuncHelper::AddBuffList
L0978  ldr      w8, [x22, #0x18]
L0979  add      w23, w23, #1
L0980  cmp      w23, w8
L0981  b.lt     L0964
L0982  b        L1143
L0983  cbz      x20, L1162
L0984  ldr      x8, [x20, #0x10]
L0985  cbz      x8, L1162
L0986  ldr      x0, [x8, #0x40]
L0987  cbz      x0, L1162
L0988  ldr      w1, [x20, #0x58]
L0989  mov      w2, #1
L0990  mov      w3, #1
L0991  mov      w5, #1
L0992  mov      w4, wzr
L0993  mov      x6, xzr
L0994  bl       ActorEntityMgr::GetAllActorsBySide
L0995  mov      w2, #1
L0996  mov      x1, x20
L0997  bl       BuffFuncHelper::GetSamePlayerActors
L0998  cbz      x0, L1162
L0999  ldr      x2, [x24]
L1000  mov      x1, x20
L1001  mov      x21, x0
L1002  bl       ext_00115
L1003  mov      x0, x20
L1004  mov      x1, x20
L1005  mov      x2, x19
L1006  mov      w3, wzr
L1007  bl       BuffFuncHelper::AddBuffList
L1008  mov      w22, #3
L1009  mov      x0, x20
L1010  mov      x1, x21
L1011  mov      x2, x19
L1012  bl       BuffFuncHelper::SelectOneAddBuff
L1013  subs     w22, w22, #1
L1014  b.ne     L1009
L1015  b        L1143
L1016  mov      x0, x20
L1017  mov      x1, x20
L1018  mov      x2, x19
L1019  mov      w3, wzr
L1020  bl       BuffFuncHelper::AddBuffList
L1021  cbz      x20, L1162
L1022  ldr      x8, [x20, #0x10]
L1023  cbz      x8, L1162
L1024  ldr      x0, [x8, #0x40]
L1025  cbz      x0, L1162
L1026  ldr      w1, [x20, #0x58]
L1027  mov      w5, #1
L1028  mov      w2, wzr
L1029  mov      w3, wzr
L1030  mov      w4, wzr
L1031  mov      x6, xzr
L1032  bl       ActorEntityMgr::GetAllActorsBySide
L1033  mov      w2, #1
L1034  mov      x1, x20
L1035  bl       BuffFuncHelper::GetSamePlayerActors
L1036  ldr      x8, [x27]
L1037  mov      x21, x0
L1038  mov      x0, x8
L1039  bl       ext_00004
L1040  ldr      x2, [x29]
L1041  mov      x1, xzr
L1042  mov      x3, xzr
L1043  mov      x22, x0
L1044  bl       ext_00123
L1045  cbz      x21, L1162
L1046  ldr      x2, [x26]
L1047  mov      x0, x21
L1048  mov      x1, x22
L1049  bl       ext_00124
L1050  ldr      x2, [x24]
L1051  mov      x0, x21
L1052  mov      x1, x20
L1053  bl       ext_00115
L1054  ldr      w8, [x21, #0x18]
L1055  cmp      w8, #1
L1056  b.lt     L1143
L1057  ldr      x2, [x25]
L1058  mov      x0, x21
L1059  mov      w1, wzr
L1060  bl       ext_00039
L1061  mov      x1, x20
L1062  mov      x2, x19
L1063  mov      w3, wzr
L1064  bl       BuffFuncHelper::AddBuffList
L1065  ldr      w8, [x21, #0x18]
L1066  cmp      w8, #2
L1067  b.lt     L1143
L1068  ldr      x2, [x25]
L1069  mov      w1, #1
L1070  mov      x0, x21
L1071  bl       ext_00039
L1072  mov      x1, x20
L1073  mov      x2, x19
L1074  ldp      x29, x30, [sp, #0x60]
L1075  ldp      x20, x19, [sp, #0x50]
L1076  ldp      x22, x21, [sp, #0x40]
L1077  ldp      x24, x23, [sp, #0x30]
L1078  ldp      x26, x25, [sp, #0x20]
L1079  ldp      x28, x27, [sp, #0x10]
L1080  mov      w3, wzr
L1081  add      sp, sp, #0x70
L1082  b        BuffFuncHelper::AddBuffList
L1083  cbz      x20, L1162
L1084  ldr      w0, [x20, #0x58]
L1085  mov      x1, xzr
L1086  bl       ActorEntityHelper::GetEnemySides
L1087  ldr      x8, [x20, #0x10]
L1088  cbz      x8, L1162
L1089  mov      w1, w0
L1090  ldr      x0, [x8, #0x40]
L1091  cbz      x0, L1162
L1092  and      w4, w21, #1
L1093  mov      w2, #1
L1094  mov      w5, #1
L1095  mov      w3, wzr
L1096  mov      x6, xzr
L1097  bl       ActorEntityMgr::GetAllActorsBySide
L1098  cbz      x0, L1162
L1099  ldr      w8, [x0, #0x18]
L1100  mov      x22, x0
L1101  cmp      w8, #1
L1102  b.lt     L1143
L1103  mov      w23, wzr
L1104  ldr      x2, [x25]
L1105  mov      x0, x22
L1106  mov      w1, w23
L1107  bl       ext_00039
L1108  and      w3, w21, #1
L1109  mov      x1, x20
L1110  mov      x2, x19
L1111  bl       BuffFuncHelper::AddBuffList
L1112  ldr      w8, [x22, #0x18]
L1113  add      w23, w23, #1
L1114  cmp      w23, w8
L1115  b.lt     L1104
L1116  b        L1143
L1117  cbz      x22, L1162
L1118  ldr      w8, [x22, #0x18]
L1119  cmp      w8, #1
L1120  b.lt     L1143
L1121  mov      w23, wzr
L1122  ldr      x2, [x25]
L1123  mov      x0, x22
L1124  mov      w1, w23
L1125  bl       ext_00039
L1126  and      w3, w21, #1
L1127  mov      x1, x20
L1128  mov      x2, x19
L1129  bl       BuffFuncHelper::AddBuffList
L1130  ldr      w8, [x22, #0x18]
L1131  add      w23, w23, #1
L1132  cmp      w23, w8
L1133  b.lt     L1122
L1134  b        L1143
L1135  mov      x21, xzr
L1136  mov      x0, x21
L1137  mov      x1, xzr
L1138  mov      x2, xzr
L1139  bl       ActorEntity::op_Inequality
L1140  tbz      w0, #0, L1143
L1141  mov      x0, x21
L1142  b        L1072
L1143  ldp      x29, x30, [sp, #0x60]
L1144  ldp      x20, x19, [sp, #0x50]
L1145  ldp      x22, x21, [sp, #0x40]
L1146  ldp      x24, x23, [sp, #0x30]
L1147  ldp      x26, x25, [sp, #0x20]
L1148  ldp      x28, x27, [sp, #0x10]
L1149  add      sp, sp, #0x70
L1150  ret
L1151  mov      x0, x24
L1152  mov      x1, x20
L1153  mov      x2, x19
L1154  mov      w3, wzr
L1155  bl       BuffFuncHelper::AddBuffList
L1156  ldr      x2, [x28]
L1157  mov      x0, x21
L1158  mov      w1, w23
L1159  bl       ext_00086
L1160  mov      w22, #3
L1161  b        L0643
L1162  bl       ext_00011

; 98798  BuffFuncHelper::SelectOneAddBuff(buffOwner, resultList, triggerBuffList)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xd04]
L0005  mov      x20, x2
L0006  mov      x19, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xec0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xcb0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xcb8]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0xd04]
L0020  cbz      x19, L0056
L0021  ldr      w2, [x19, #0x18]
L0022  cmp      w2, #1
L0023  b.lt     L0052
L0024  cbz      x21, L0056
L0025  ldr      x8, [x21, #0x10]
L0026  cbz      x8, L0056
L0027  ldr      x0, [x8, #0x30]
L0028  cbz      x0, L0056
L0029  adrp     x22, ext_00001
L0030  adrp     x23, ext_00001
L0031  ldr      x22, [x22, #0xcb8]
L0032  ldr      x23, [x23, #0xec0]
L0033  mov      w1, wzr
L0034  mov      x3, xzr
L0035  bl       TSRandom::Next
L0036  ldr      x2, [x22]
L0037  mov      w22, w0
L0038  mov      x0, x19
L0039  mov      w1, w22
L0040  bl       ext_00039
L0041  mov      x1, x21
L0042  mov      x2, x20
L0043  mov      w3, wzr
L0044  bl       BuffFuncHelper::AddBuffList
L0045  ldr      x2, [x23]
L0046  mov      x0, x19
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  mov      w1, w22
L0050  ldp      x23, x22, [sp], #0x30
L0051  b        ext_00086
L0052  ldp      x19, x30, [sp, #0x20]
L0053  ldp      x21, x20, [sp, #0x10]
L0054  ldp      x23, x22, [sp], #0x30
L0055  ret
L0056  bl       ext_00011

; 98799  BuffFuncHelper::AddBuff(buffOwner, caster, buffIdList)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xd05]
L0006  mov      x19, x2
L0007  mov      x20, x1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x538]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x548]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xd05]
L0018  cbz      x19, L0050
L0019  ldr      w8, [x19, #0x18]
L0020  cmp      w8, #1
L0021  b.lt     L0045
L0022  adrp     x24, ext_00023
L0023  ldr      x24, [x24, #0x548]
L0024  mov      w22, wzr
L0025  cbz      x21, L0050
L0026  ldr      x2, [x24]
L0027  ldr      x23, [x21, #0xa0]
L0028  mov      x0, x19
L0029  mov      w1, w22
L0030  bl       ext_00193
L0031  cbz      x23, L0050
L0032  mov      w1, w0
L0033  mov      x0, x23
L0034  mov      x2, x20
L0035  mov      w3, wzr
L0036  mov      w4, wzr
L0037  mov      w5, wzr
L0038  mov      w6, wzr
L0039  mov      x7, xzr
L0040  bl       BuffManger::AddBuff
L0041  ldr      w8, [x19, #0x18]
L0042  add      w22, w22, #1
L0043  cmp      w22, w8
L0044  b.lt     L0025
L0045  ldp      x19, x30, [sp, #0x30]
L0046  ldp      x21, x20, [sp, #0x20]
L0047  ldp      x23, x22, [sp, #0x10]
L0048  ldr      x24, [sp], #0x40
L0049  ret
L0050  bl       ext_00011

; 98800  BuffFuncHelper::GetSamePlayerActors(actorList, ownerActor, selectInBattle)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xd06]
L0006  mov      w20, w2
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x70]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xf00]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xf18]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xcb0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xcb8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xea8]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x22, #0xd06]
L0030  cbz      x19, L0127
L0031  adrp     x8, ext_00001
L0032  ldr      x8, [x8, #0xea8]
L0033  adrp     x22, ext_00001
L0034  ldr      w23, [x19, #0x18]
L0035  ldr      x0, [x8]
L0036  ldr      x22, [x22, #0xf18]
L0037  bl       ext_00004
L0038  ldr      x2, [x22]
L0039  mov      w1, w23
L0040  mov      x22, x0
L0041  bl       ext_00073
L0042  cbz      x21, L0127
L0043  ldr      x8, [x21]
L0044  mov      x0, x21
L0045  ldp      x9, x1, [x8, #0x1e8]
L0046  blr      x9
L0047  cmp      w0, #1
L0048  b.eq     L0061
L0049  ldr      x8, [x21]
L0050  mov      x0, x21
L0051  ldp      x9, x1, [x8, #0x1e8]
L0052  blr      x9
L0053  cmp      w0, #4
L0054  b.eq     L0061
L0055  ldr      x8, [x21]
L0056  mov      x0, x21
L0057  ldp      x9, x1, [x8, #0x1e8]
L0058  blr      x9
L0059  cmp      w0, #5
L0060  b.ne     L0119
L0061  ldr      w8, [x19, #0x18]
L0062  cmp      w8, #1
L0063  b.lt     L0113
L0064  adrp     x24, ext_00001
L0065  adrp     x25, ext_00001
L0066  ldr      x24, [x24, #0xcb8]
L0067  ldr      x25, [x25, #0xf00]
L0068  mov      w23, wzr
L0069  ldr      x2, [x24]
L0070  mov      x0, x19
L0071  mov      w1, w23
L0072  bl       ext_00039
L0073  cbz      x0, L0127
L0074  ldr      x8, [x0, #0x90]
L0075  mov      x1, x0
L0076  cbz      x8, L0127
L0077  ldr      x9, [x21, #0x90]
L0078  cbz      x9, L0127
L0079  ldr      x8, [x8, #0x18]
L0080  ldr      x9, [x9, #0x18]
L0081  cmp      x8, x9
L0082  b.ne     L0109
L0083  ldrb     w8, [x1, #0x89]
L0084  tbz      w20, #0, L0102
L0085  cbz      w8, L0109
L0086  cbz      x22, L0127
L0087  ldr      w10, [x22, #0x1c]
L0088  ldr      x8, [x22, #0x10]
L0089  ldr      x9, [x25]
L0090  add      w10, w10, #1
L0091  str      w10, [x22, #0x1c]
L0092  cbz      x8, L0127
L0093  ldrsw    x10, [x22, #0x18]
L0094  ldr      w11, [x8, #0x18]
L0095  cmp      w10, w11
L0096  b.hs     L0104
L0097  add      w9, w10, #1
L0098  add      x8, x8, x10, lsl #3
L0099  str      w9, [x22, #0x18]
L0100  str      x1, [x8, #0x20]
L0101  b        L0109
L0102  cbnz     w8, L0109
L0103  b        L0086
L0104  ldr      x8, [x9, #0x20]
L0105  mov      x0, x22
L0106  ldr      x8, [x8, #0xc0]
L0107  ldr      x2, [x8, #0x70]
L0108  bl       ext_00075
L0109  ldr      w8, [x19, #0x18]
L0110  add      w23, w23, #1
L0111  cmp      w23, w8
L0112  b.lt     L0069
L0113  mov      x0, x22
L0114  ldp      x19, x30, [sp, #0x30]
L0115  ldp      x21, x20, [sp, #0x20]
L0116  ldp      x23, x22, [sp, #0x10]
L0117  ldp      x25, x24, [sp], #0x40
L0118  ret
L0119  cbz      x22, L0127
L0120  adrp     x8, ext_00137
L0121  ldr      x8, [x8, #0x70]
L0122  mov      x0, x22
L0123  mov      x1, x19
L0124  ldr      x2, [x8]
L0125  bl       ext_00155
L0126  b        L0113
L0127  bl       ext_00011

; 98801  BuffFuncHelper::CanTrigger(buffOwner, triggerRate)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xd07]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xd07]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      w0, #1
L0020  mov      x1, xzr
L0021  bl       FP::op_Implicit
L0022  mov      x1, x0
L0023  mov      x0, x19
L0024  mov      x2, xzr
L0025  bl       FP::op_GreaterThanOrEqual
L0026  tbz      w0, #0, L0032
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  mov      w0, #1
L0030  ldr      x22, [sp], #0x30
L0031  ret
L0032  cbz      x20, L0052
L0033  ldr      x8, [x20, #0x10]
L0034  cbz      x8, L0052
L0035  ldr      x0, [x8, #0x30]
L0036  cbz      x0, L0052
L0037  mov      x1, xzr
L0038  bl       TSRandom::Next01
L0039  ldr      x8, [x21]
L0040  mov      x20, x0
L0041  ldr      w9, [x8, #0xe0]
L0042  cbnz     w9, L0045
L0043  mov      x0, x8
L0044  bl       ext_00016
L0045  mov      x0, x19
L0046  mov      x1, x20
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  mov      x2, xzr
L0050  ldr      x22, [sp], #0x30
L0051  b        FP::op_GreaterThanOrEqual
L0052  bl       ext_00011

; 98802  BuffFuncHelper::CompartActorAttack(actorA, actorB)
L0000  sub      sp, sp, #0x60
L0001  stp      x25, x24, [sp, #0x20]
L0002  stp      x23, x22, [sp, #0x30]
L0003  stp      x21, x20, [sp, #0x40]
L0004  stp      x19, x30, [sp, #0x50]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0xd08]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xd08]
L0015  mov      x0, x20
L0016  mov      x1, xzr
L0017  stp      xzr, xzr, [sp, #0x10]
L0018  str      wzr, [sp, #0xc]
L0019  bl       ActorEntityHelper::IsDied
L0020  mov      w21, w0
L0021  mov      x0, x19
L0022  mov      x1, xzr
L0023  bl       ActorEntityHelper::IsDied
L0024  tbnz     w0, #0, L0028
L0025  tbz      w21, #0, L0028
L0026  mov      w0, #1
L0027  b        L0095
L0028  orn      w8, w21, w0
L0029  tbz      w8, #0, L0039
L0030  cbz      x20, L0101
L0031  and      w8, w21, w0
L0032  tbz      w8, #0, L0041
L0033  mov      x0, x20
L0034  mov      x1, xzr
L0035  bl       ActorEntity::get_ActorID
L0036  str      w0, [sp, #0xc]
L0037  cbnz     x19, L0088
L0038  b        L0101
L0039  mov      w0, #-1
L0040  b        L0095
L0041  ldr      x8, [x20, #0x188]
L0042  cbz      x8, L0101
L0043  ldr      x0, [x8, #0x28]
L0044  cbz      x0, L0101
L0045  mov      w1, #1
L0046  mov      x2, xzr
L0047  bl       ActorAttrData::GetBaseAttr
L0048  cbz      x19, L0101
L0049  ldr      x8, [x19, #0x188]
L0050  cbz      x8, L0101
L0051  mov      x21, x0
L0052  ldr      x0, [x8, #0x28]
L0053  cbz      x0, L0101
L0054  adrp     x25, ext_00001
L0055  ldr      x25, [x25, #0xa50]
L0056  mov      x22, x1
L0057  mov      w1, #1
L0058  mov      x2, xzr
L0059  bl       ActorAttrData::GetBaseAttr
L0060  mov      x23, x0
L0061  ldr      x0, [x25]
L0062  stp      x23, x1, [sp, #0x10]
L0063  mov      x24, x1
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0067
L0066  bl       ext_00016
L0067  mov      x0, x21
L0068  mov      x1, x22
L0069  mov      x2, x23
L0070  mov      x3, x24
L0071  mov      x4, xzr
L0072  bl       Int128::op_Inequality
L0073  tbz      w0, #0, L0084
L0074  ldr      x0, [x25]
L0075  ldr      w8, [x0, #0xe0]
L0076  cbnz     w8, L0078
L0077  bl       ext_00016
L0078  add      x0, sp, #0x10
L0079  mov      x1, x21
L0080  mov      x2, x22
L0081  mov      x3, xzr
L0082  bl       Int128::CompareTo
L0083  b        L0095
L0084  mov      x0, x20
L0085  mov      x1, xzr
L0086  bl       ActorEntity::get_ActorID
L0087  str      w0, [sp, #0xc]
L0088  mov      x0, x19
L0089  mov      x1, xzr
L0090  bl       ActorEntity::get_ActorID
L0091  mov      w1, w0
L0092  add      x0, sp, #0xc
L0093  mov      x2, xzr
L0094  bl       ext_00161
L0095  ldp      x19, x30, [sp, #0x50]
L0096  ldp      x21, x20, [sp, #0x40]
L0097  ldp      x23, x22, [sp, #0x30]
L0098  ldp      x25, x24, [sp, #0x20]
L0099  add      sp, sp, #0x60
L0100  ret
L0101  bl       ext_00011

; 98803  BuffFuncHelper::CompareActorHp(actorA, actorB)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xd09]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xd09]
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ActorEntityHelper::IsDied
L0016  mov      w21, w0
L0017  mov      x0, x20
L0018  mov      x1, xzr
L0019  bl       ActorEntityHelper::IsDied
L0020  tbnz     w0, #0, L0024
L0021  tbz      w21, #0, L0024
L0022  mov      w0, #1
L0023  b        L0125
L0024  orn      w8, w21, w0
L0025  tbz      w8, #0, L0124
L0026  cbz      x20, L0129
L0027  ldr      x8, [x20, #0x188]
L0028  cbz      x8, L0129
L0029  cbz      x19, L0129
L0030  ldr      x9, [x19, #0x188]
L0031  cbz      x9, L0129
L0032  adrp     x23, ext_00001
L0033  ldr      x23, [x23, #0x698]
L0034  ldr      x21, [x8, #0x50]
L0035  ldr      x22, [x9, #0x50]
L0036  ldr      x0, [x23]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  mov      x0, x21
L0041  mov      x1, x22
L0042  mov      x2, xzr
L0043  bl       FP::op_LessThan
L0044  tbnz     w0, #0, L0022
L0045  ldr      x8, [x19, #0x188]
L0046  cbz      x8, L0129
L0047  ldr      x9, [x20, #0x188]
L0048  cbz      x9, L0129
L0049  ldr      x0, [x23]
L0050  ldr      x21, [x8, #0x50]
L0051  ldr      x22, [x9, #0x50]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  mov      x0, x21
L0056  mov      x1, x22
L0057  mov      x2, xzr
L0058  bl       FP::op_Equality
L0059  tbz      w0, #0, L0124
L0060  ldr      x8, [x19, #0x188]
L0061  cbz      x8, L0129
L0062  ldr      x0, [x23]
L0063  ldr      x21, [x8, #0x50]
L0064  ldr      w9, [x0, #0xe0]
L0065  cbnz     w9, L0068
L0066  bl       ext_00016
L0067  ldr      x0, [x23]
L0068  ldr      x8, [x0, #0xb8]
L0069  mov      x0, x21
L0070  mov      x2, xzr
L0071  ldr      x1, [x8, #0x18]
L0072  bl       FP::op_GreaterThanOrEqual
L0073  tbz      w0, #0, L0104
L0074  ldr      x8, [x19, #0x188]
L0075  cbz      x8, L0129
L0076  ldr      x9, [x20, #0x188]
L0077  cbz      x9, L0129
L0078  ldr      x0, [x23]
L0079  ldr      x21, [x8, #0x98]
L0080  ldr      x22, [x9, #0x98]
L0081  ldr      w8, [x0, #0xe0]
L0082  cbnz     w8, L0084
L0083  bl       ext_00016
L0084  mov      x0, x21
L0085  mov      x1, x22
L0086  mov      x2, xzr
L0087  bl       FP::op_LessThan
L0088  tbnz     w0, #0, L0124
L0089  ldr      x8, [x19, #0x188]
L0090  cbz      x8, L0129
L0091  ldr      x9, [x20, #0x188]
L0092  cbz      x9, L0129
L0093  ldr      x0, [x23]
L0094  ldr      x21, [x8, #0x98]
L0095  ldr      x22, [x9, #0x98]
L0096  ldr      w8, [x0, #0xe0]
L0097  cbnz     w8, L0099
L0098  bl       ext_00016
L0099  mov      x0, x21
L0100  mov      x1, x22
L0101  mov      x2, xzr
L0102  bl       FP::op_GreaterThan
L0103  tbnz     w0, #0, L0022
L0104  mov      x0, x20
L0105  mov      x1, xzr
L0106  bl       ActorEntity::get_ActorID
L0107  mov      w21, w0
L0108  mov      x0, x19
L0109  mov      x1, xzr
L0110  bl       ActorEntity::get_ActorID
L0111  cmp      w21, w0
L0112  b.lo     L0022
L0113  mov      x0, x20
L0114  mov      x1, xzr
L0115  bl       ActorEntity::get_ActorID
L0116  mov      w20, w0
L0117  mov      x0, x19
L0118  mov      x1, xzr
L0119  bl       ActorEntity::get_ActorID
L0120  cmp      w20, w0
L0121  b.ne     L0124
L0122  mov      w0, wzr
L0123  b        L0125
L0124  mov      w0, #-1
L0125  ldp      x19, x30, [sp, #0x20]
L0126  ldp      x21, x20, [sp, #0x10]
L0127  ldp      x23, x22, [sp], #0x30
L0128  ret
L0129  bl       ext_00011

; 98804  BuffFuncHelper::AddBuffList(buffOwner, caster, triggerBuffList, dieCanAdd)
L0000  sub      sp, sp, #0xb0
L0001  str      x26, [sp, #0x60]
L0002  stp      x25, x24, [sp, #0x70]
L0003  stp      x23, x22, [sp, #0x80]
L0004  stp      x21, x20, [sp, #0x90]
L0005  stp      x19, x30, [sp, #0xa0]
L0006  adrp     x23, ext_00000
L0007  ldrb     w8, [x23, #0xd0a]
L0008  mov      w22, w3
L0009  mov      x21, x2
L0010  mov      x19, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0027
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x4c8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x4d0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x4d8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x4e0]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x23, #0xd0a]
L0027  adrp     x26, ext_00202
L0028  adrp     x25, ext_00202
L0029  adrp     x24, ext_00202
L0030  ldr      x26, [x26, #0x4e0]
L0031  ldr      x25, [x25, #0x4d0]
L0032  ldr      x24, [x24, #0x4c8]
L0033  stp      xzr, xzr, [sp, #0x48]
L0034  str      xzr, [sp, #0x40]
L0035  stp      xzr, xzr, [sp, #0x28]
L0036  str      xzr, [sp, #0x20]
L0037  tbz      w22, #0, L0087
L0038  mov      x0, x20
L0039  mov      x1, xzr
L0040  mov      x2, xzr
L0041  bl       ActorEntity::op_Equality
L0042  tbnz     w0, #0, L0119
L0043  cbz      x21, L0128
L0044  ldr      x1, [x26]
L0045  add      x8, sp, #8
L0046  mov      x0, x21
L0047  bl       ext_00203
L0048  ldur     q0, [sp, #8]
L0049  ldr      x8, [sp, #0x18]
L0050  str      q0, [sp, #0x40]
L0051  str      x8, [sp, #0x50]
L0052  ldr      x1, [x25]
L0053  add      x0, sp, #0x40
L0054  bl       ext_00204
L0055  tbz      w0, #0, L0068
L0056  cbz      x20, L0071
L0057  ldr      x0, [x20, #0xa0]
L0058  cbz      x0, L0072
L0059  ldr      w1, [sp, #0x50]
L0060  mov      w6, #1
L0061  mov      x2, x19
L0062  mov      w3, wzr
L0063  mov      w4, wzr
L0064  mov      w5, wzr
L0065  mov      x7, xzr
L0066  bl       BuffManger::AddBuff
L0067  b        L0052
L0068  ldr      x1, [x24]
L0069  add      x0, sp, #0x40
L0070  b        L0118
L0071  bl       ext_00011
L0072  bl       ext_00011
L0073  b        L0076
L0074  b        L0076
L0075  b        L0076
L0076  mov      x22, x0
L0077  cmp      w1, #1
L0078  b.ne     L0129
L0079  mov      x0, x22
L0080  bl       ext_00129
L0081  ldr      x23, [x0]
L0082  bl       ext_00130
L0083  ldr      x1, [x24]
L0084  add      x0, sp, #0x40
L0085  bl       ext_00205
L0086  cbnz     x23, L0131
L0087  mov      x0, x20
L0088  mov      x1, xzr
L0089  bl       ActorEntityHelper::IsDied
L0090  tbnz     w0, #0, L0119
L0091  cbz      x21, L0128
L0092  ldr      x1, [x26]
L0093  add      x8, sp, #8
L0094  mov      x0, x21
L0095  bl       ext_00203
L0096  ldur     q0, [sp, #8]
L0097  ldr      x8, [sp, #0x18]
L0098  str      q0, [sp, #0x20]
L0099  str      x8, [sp, #0x30]
L0100  ldr      x1, [x25]
L0101  add      x0, sp, #0x20
L0102  bl       ext_00204
L0103  tbz      w0, #0, L0116
L0104  cbz      x20, L0126
L0105  ldr      x0, [x20, #0xa0]
L0106  cbz      x0, L0127
L0107  ldr      w1, [sp, #0x30]
L0108  mov      x2, x19
L0109  mov      w3, wzr
L0110  mov      w4, wzr
L0111  mov      w5, wzr
L0112  mov      w6, wzr
L0113  mov      x7, xzr
L0114  bl       BuffManger::AddBuff
L0115  b        L0100
L0116  ldr      x1, [x24]
L0117  add      x0, sp, #0x20
L0118  bl       ext_00205
L0119  ldp      x19, x30, [sp, #0xa0]
L0120  ldp      x21, x20, [sp, #0x90]
L0121  ldp      x23, x22, [sp, #0x80]
L0122  ldp      x25, x24, [sp, #0x70]
L0123  ldr      x26, [sp, #0x60]
L0124  add      sp, sp, #0xb0
L0125  ret
L0126  bl       ext_00011
L0127  bl       ext_00011
L0128  bl       ext_00011
L0129  mov      x23, xzr
L0130  b        L0136
L0131  mov      x0, x23
L0132  bl       ext_00131
L0133  b        L0143
L0134  b        L0143
L0135  mov      x22, x0
L0136  ldr      x1, [x24]
L0137  add      x0, sp, #0x40
L0138  bl       ext_00205
L0139  cbz      x23, L0163
L0140  mov      x0, x23
L0141  bl       ext_00131
L0142  b        L0143
L0143  mov      x22, x0
L0144  cmp      w1, #1
L0145  b.ne     L0156
L0146  mov      x0, x22
L0147  bl       ext_00129
L0148  ldr      x19, [x0]
L0149  bl       ext_00130
L0150  ldr      x1, [x24]
L0151  add      x0, sp, #0x20
L0152  bl       ext_00205
L0153  cbz      x19, L0119
L0154  mov      x0, x19
L0155  bl       ext_00131
L0156  mov      x19, xzr
L0157  b        L0159
L0158  mov      x22, x0
L0159  ldr      x1, [x24]
L0160  add      x0, sp, #0x20
L0161  bl       ext_00205
L0162  cbnz     x19, L0165
L0163  mov      x0, x22
L0164  bl       ext_00132
L0165  mov      x0, x19
L0166  bl       ext_00131
L0167  bl       ext_00133
