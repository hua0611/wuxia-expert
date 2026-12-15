; 28261  C4Game.BattleResultUI::CreateFrame
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0xf7a]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0101
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0xb28]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0x3a8]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0x3b0]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x968]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0003
L0022  ldr      x0, [x0, #0x3b8]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0003
L0025  ldr      x0, [x0, #0x3c0]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0003
L0028  ldr      x0, [x0, #0x3c8]
L0029  bl       ext_0002
L0030  adrp     x0, ext_0003
L0031  ldr      x0, [x0, #0x3d0]
L0032  bl       ext_0002
L0033  adrp     x0, ext_0005
L0034  ldr      x0, [x0, #0x380]
L0035  bl       ext_0002
L0036  adrp     x0, ext_0003
L0037  ldr      x0, [x0, #0x390]
L0038  bl       ext_0002
L0039  adrp     x0, ext_0003
L0040  ldr      x0, [x0, #0x398]
L0041  bl       ext_0002
L0042  adrp     x0, ext_0003
L0043  ldr      x0, [x0, #0x3d8]
L0044  bl       ext_0002
L0045  adrp     x0, ext_0003
L0046  ldr      x0, [x0, #0x3e0]
L0047  bl       ext_0002
L0048  adrp     x0, ext_0003
L0049  ldr      x0, [x0, #0x3e8]
L0050  bl       ext_0002
L0051  adrp     x0, ext_0003
L0052  ldr      x0, [x0, #0x3f0]
L0053  bl       ext_0002
L0054  adrp     x0, ext_0003
L0055  ldr      x0, [x0, #0x3f8]
L0056  bl       ext_0002
L0057  adrp     x0, ext_0003
L0058  ldr      x0, [x0, #0x400]
L0059  bl       ext_0002
L0060  adrp     x0, ext_0003
L0061  ldr      x0, [x0, #0x408]
L0062  bl       ext_0002
L0063  adrp     x0, ext_0003
L0064  ldr      x0, [x0, #0x410]
L0065  bl       ext_0002
L0066  adrp     x0, ext_0003
L0067  ldr      x0, [x0, #0x418]
L0068  bl       ext_0002
L0069  adrp     x0, ext_0003
L0070  ldr      x0, [x0, #0x420]
L0071  bl       ext_0002
L0072  adrp     x0, ext_0003
L0073  ldr      x0, [x0, #0x428]
L0074  bl       ext_0002
L0075  adrp     x0, ext_0003
L0076  ldr      x0, [x0, #0x430]
L0077  bl       ext_0002
L0078  adrp     x0, ext_0003
L0079  ldr      x0, [x0, #0x438]
L0080  bl       ext_0002
L0081  adrp     x0, ext_0003
L0082  ldr      x0, [x0, #0x440]
L0083  bl       ext_0002
L0084  adrp     x0, ext_0003
L0085  ldr      x0, [x0, #0x448]
L0086  bl       ext_0002
L0087  adrp     x0, ext_0003
L0088  ldr      x0, [x0, #0x450]
L0089  bl       ext_0002
L0090  adrp     x0, ext_0003
L0091  ldr      x0, [x0, #0x458]
L0092  bl       ext_0002
L0093  adrp     x0, ext_0003
L0094  ldr      x0, [x0, #0x460]
L0095  bl       ext_0002
L0096  adrp     x0, ext_0003
L0097  ldr      x0, [x0, #0x468]
L0098  bl       ext_0002
L0099  mov      w8, #1
L0100  strb     w8, [x21, #0xf7a]
L0101  ldr      x0, [x19, #0xd0]
L0102  cbz      x0, L0620
L0103  mov      x1, xzr
L0104  bl       ext_0006
L0105  cbz      x0, L0620
L0106  mov      w1, #1
L0107  mov      x2, xzr
L0108  bl       ext_0007
L0109  ldr      x8, [x19, #0x160]
L0110  cbz      x8, L0490
L0111  ldr      w8, [x8, #0x18]
L0112  sub      w12, w8, #1
L0113  cmp      w12, #0x1a
L0114  b.hi     L0490
L0115  adrp     x13, ext_0008
L0116  adrp     x8, ext_0003
L0117  adrp     x22, ext_0003
L0118  adrp     x21, ext_0005
L0119  adrp     x9, ext_0003
L0120  adrp     x23, ext_0003
L0121  adrp     x10, ext_0003
L0122  adrp     x24, ext_0003
L0123  adrp     x11, ext_0003
L0124  add      x13, x13, #0x7ba
L0125  adrp     x25, ext_0003
L0126  ldr      x8, [x8, #0x430]
L0127  ldr      x22, [x22, #0x398]
L0128  ldr      x21, [x21, #0x380]
L0129  ldr      x9, [x9, #0x428]
L0130  ldr      x23, [x23, #0x390]
L0131  ldr      x10, [x10, #0x440]
L0132  ldr      x24, [x24, #0x3e0]
L0133  ldr      x11, [x11, #0x438]
L0134  adr      x14, L0139
L0135  ldrh     w15, [x13, x12, lsl #1]
L0136  add      x14, x14, x15, lsl #2
L0137  ldr      x25, [x25, #0x3d8]
L0138  br       x14
L0139  ldrb     w10, [x19, #0x158]
L0140  ldr      x1, [x19, #0xe0]
L0141  cbz      w10, L0164
L0142  ldr      x3, [x8]
L0143  mov      w2, #1
L0144  mov      x0, x19
L0145  bl       ext_0009
L0146  str      x0, [x19, #0x148]
L0147  cbz      x0, L0490
L0148  ldr      x9, [x0]
L0149  ldr      x8, [x22]
L0150  ldrb     w11, [x9, #0x130]
L0151  ldrb     w10, [x8, #0x130]
L0152  cmp      w11, w10
L0153  b.lo     L0490
L0154  ldr      x9, [x9, #0xc8]
L0155  add      x9, x9, x10, lsl #3
L0156  ldur     x9, [x9, #-8]
L0157  cmp      x9, x8
L0158  b.ne     L0490
L0159  mov      x1, x20
L0160  mov      x2, x19
L0161  mov      x3, xzr
L0162  bl       NormalWinResultPage::Init@M28677
L0163  b        L0490
L0164  ldr      x3, [x9]
L0165  mov      w2, #1
L0166  mov      x0, x19
L0167  bl       ext_0009
L0168  str      x0, [x19, #0x148]
L0169  cbz      x0, L0490
L0170  ldr      x9, [x0]
L0171  ldr      x8, [x23]
L0172  ldrb     w11, [x9, #0x130]
L0173  ldrb     w10, [x8, #0x130]
L0174  cmp      w11, w10
L0175  b.lo     L0490
L0176  ldr      x9, [x9, #0xc8]
L0177  add      x9, x9, x10, lsl #3
L0178  ldur     x9, [x9, #-8]
L0179  cmp      x9, x8
L0180  b.ne     L0490
L0181  mov      x1, x20
L0182  mov      x2, x19
L0183  mov      x3, xzr
L0184  bl       NormalLoseResultPage::Init@M28666
L0185  b        L0490
L0186  adrp     x8, ext_0003
L0187  ldr      x8, [x8, #0x458]
L0188  ldr      x1, [x19, #0xe0]
L0189  mov      w2, #1
L0190  mov      x0, x19
L0191  ldr      x3, [x8]
L0192  bl       ext_0009
L0193  str      x0, [x19, #0x148]
L0194  cbz      x0, L0490
L0195  adrp     x8, ext_0003
L0196  ldr      x8, [x8, #0x460]
L0197  ldr      x9, [x0]
L0198  ldr      x8, [x8]
L0199  ldrb     w11, [x9, #0x130]
L0200  ldrb     w10, [x8, #0x130]
L0201  cmp      w11, w10
L0202  b.lo     L0490
L0203  ldr      x9, [x9, #0xc8]
L0204  add      x9, x9, x10, lsl #3
L0205  ldur     x9, [x9, #-8]
L0206  cmp      x9, x8
L0207  b.ne     L0490
L0208  mov      x1, x20
L0209  mov      x2, x19
L0210  mov      x3, xzr
L0211  bl       WorldBossResultPage::Init@M28918
L0212  b        L0490
L0213  adrp     x8, ext_0003
L0214  ldr      x8, [x8, #0x420]
L0215  ldr      x1, [x19, #0xe0]
L0216  mov      w2, #1
L0217  mov      x0, x19
L0218  ldr      x3, [x8]
L0219  bl       ext_0009
L0220  str      x0, [x19, #0x148]
L0221  cbz      x0, L0490
L0222  mov      x1, x20
L0223  mov      x2, x19
L0224  mov      x3, xzr
L0225  bl       GuildWarResultPage::Init@M28654
L0226  b        L0490
L0227  ldrb     w8, [x19, #0x158]
L0228  ldr      x1, [x19, #0xe0]
L0229  cbz      w8, L0415
L0230  adrp     x8, ext_0003
L0231  ldr      x8, [x8, #0x418]
L0232  mov      w2, #1
L0233  mov      x0, x19
L0234  ldr      x3, [x8]
L0235  bl       ext_0009
L0236  str      x0, [x19, #0x148]
L0237  cbz      x0, L0490
L0238  adrp     x8, ext_0003
L0239  ldr      x8, [x8, #0x3d0]
L0240  ldr      x9, [x0]
L0241  ldr      x8, [x8]
L0242  ldrb     w11, [x9, #0x130]
L0243  ldrb     w10, [x8, #0x130]
L0244  cmp      w11, w10
L0245  b.lo     L0490
L0246  ldr      x9, [x9, #0xc8]
L0247  add      x9, x9, x10, lsl #3
L0248  ldur     x9, [x9, #-8]
L0249  cmp      x9, x8
L0250  b.ne     L0490
L0251  mov      x1, x20
L0252  mov      x2, x19
L0253  mov      x3, xzr
L0254  bl       DailyChallengeWinResultPage::Init@M28573
L0255  b        L0490
L0256  adrp     x8, ext_0003
L0257  ldr      x8, [x8, #0x3f8]
L0258  ldr      x1, [x19, #0xe0]
L0259  mov      w2, #1
L0260  mov      x0, x19
L0261  ldr      x3, [x8]
L0262  bl       ext_0009
L0263  str      x0, [x19, #0x148]
L0264  cbz      x0, L0490
L0265  adrp     x8, ext_0003
L0266  ldr      x8, [x8, #0x3a8]
L0267  ldr      x9, [x0]
L0268  ldr      x8, [x8]
L0269  ldrb     w11, [x9, #0x130]
L0270  ldrb     w10, [x8, #0x130]
L0271  cmp      w11, w10
L0272  b.lo     L0490
L0273  ldr      x9, [x9, #0xc8]
L0274  add      x9, x9, x10, lsl #3
L0275  ldur     x9, [x9, #-8]
L0276  cmp      x9, x8
L0277  b.ne     L0490
L0278  mov      x1, x20
L0279  mov      x2, x19
L0280  mov      x3, xzr
L0281  bl       AssociationBossResultPage::Init@M27808
L0282  b        L0490
L0283  ldrb     w8, [x19, #0x158]
L0284  ldr      x1, [x19, #0xe0]
L0285  cbz      w8, L0441
L0286  ldr      x3, [x10]
L0287  mov      w2, #1
L0288  mov      x0, x19
L0289  bl       ext_0009
L0290  str      x0, [x19, #0x148]
L0291  cbz      x0, L0484
L0292  ldr      x9, [x0]
L0293  ldr      x8, [x24]
L0294  ldrb     w11, [x9, #0x130]
L0295  ldrb     w10, [x8, #0x130]
L0296  cmp      w11, w10
L0297  b.lo     L0484
L0298  ldr      x9, [x9, #0xc8]
L0299  add      x9, x9, x10, lsl #3
L0300  ldur     x9, [x9, #-8]
L0301  cmp      x9, x8
L0302  b.ne     L0484
L0303  mov      x1, x20
L0304  mov      x2, x19
L0305  mov      x3, xzr
L0306  bl       PVPWinResultPage::Init@M28689
L0307  b        L0484
L0308  ldrb     w10, [x19, #0x158]
L0309  ldr      x1, [x19, #0xe0]
L0310  cbz      w10, L0463
L0311  ldr      x3, [x8]
L0312  mov      w2, #1
L0313  mov      x0, x19
L0314  bl       ext_0009
L0315  str      x0, [x19, #0x148]
L0316  cbz      x0, L0484
L0317  ldr      x9, [x0]
L0318  ldr      x8, [x22]
L0319  ldrb     w11, [x9, #0x130]
L0320  ldrb     w10, [x8, #0x130]
L0321  cmp      w11, w10
L0322  b.lo     L0484
L0323  ldr      x9, [x9, #0xc8]
L0324  add      x9, x9, x10, lsl #3
L0325  ldur     x9, [x9, #-8]
L0326  cmp      x9, x8
L0327  b.ne     L0484
L0328  mov      x1, x20
L0329  mov      x2, x19
L0330  mov      x3, xzr
L0331  bl       NormalWinResultPage::Init@M28677
L0332  b        L0484
L0333  ldrb     w8, [x19, #0x158]
L0334  ldr      x1, [x19, #0xe0]
L0335  cbz      w8, L0547
L0336  adrp     x8, ext_0003
L0337  ldr      x8, [x8, #0x450]
L0338  mov      w2, #1
L0339  mov      x0, x19
L0340  ldr      x3, [x8]
L0341  bl       ext_0009
L0342  str      x0, [x19, #0x148]
L0343  cbz      x0, L0490
L0344  adrp     x8, ext_0003
L0345  ldr      x8, [x8, #0x3f0]
L0346  ldr      x9, [x0]
L0347  ldr      x8, [x8]
L0348  ldrb     w11, [x9, #0x130]
L0349  ldrb     w10, [x8, #0x130]
L0350  cmp      w11, w10
L0351  b.lo     L0490
L0352  ldr      x9, [x9, #0xc8]
L0353  add      x9, x9, x10, lsl #3
L0354  ldur     x9, [x9, #-8]
L0355  cmp      x9, x8
L0356  b.ne     L0490
L0357  mov      x1, x20
L0358  mov      x2, x19
L0359  mov      x3, xzr
L0360  bl       TeachLevelWinResultPage::Init@M28890
L0361  b        L0490
L0362  ldrb     w8, [x19, #0x158]
L0363  ldr      x1, [x19, #0xe0]
L0364  cbz      w8, L0573
L0365  adrp     x8, ext_0003
L0366  ldr      x8, [x8, #0x408]
L0367  mov      w2, #1
L0368  mov      x0, x19
L0369  ldr      x3, [x8]
L0370  bl       ext_0009
L0371  str      x0, [x19, #0x148]
L0372  cbz      x0, L0490
L0373  adrp     x8, ext_0003
L0374  ldr      x8, [x8, #0x3c0]
L0375  ldr      x9, [x0]
L0376  ldr      x8, [x8]
L0377  ldrb     w11, [x9, #0x130]
L0378  ldrb     w10, [x8, #0x130]
L0379  cmp      w11, w10
L0380  b.lo     L0490
L0381  ldr      x9, [x9, #0xc8]
L0382  add      x9, x9, x10, lsl #3
L0383  ldur     x9, [x9, #-8]
L0384  cmp      x9, x8
L0385  b.ne     L0490
L0386  mov      x1, x20
L0387  mov      x2, x19
L0388  bl       ClimbTowerWinResultPage::Init@M28510
L0389  b        L0490
L0390  ldrb     w8, [x19, #0x158]
L0391  ldr      x1, [x19, #0xe0]
L0392  cbz      w8, L0598
L0393  ldr      x3, [x10]
L0394  mov      w2, #1
L0395  mov      x0, x19
L0396  bl       ext_0009
L0397  str      x0, [x19, #0x148]
L0398  cbz      x0, L0490
L0399  ldr      x9, [x0]
L0400  ldr      x8, [x24]
L0401  ldrb     w11, [x9, #0x130]
L0402  ldrb     w10, [x8, #0x130]
L0403  cmp      w11, w10
L0404  b.lo     L0490
L0405  ldr      x9, [x9, #0xc8]
L0406  add      x9, x9, x10, lsl #3
L0407  ldur     x9, [x9, #-8]
L0408  cmp      x9, x8
L0409  b.ne     L0490
L0410  mov      x1, x20
L0411  mov      x2, x19
L0412  mov      x3, xzr
L0413  bl       PVPWinResultPage::Init@M28689
L0414  b        L0490
L0415  adrp     x8, ext_0003
L0416  ldr      x8, [x8, #0x410]
L0417  mov      w2, #1
L0418  mov      x0, x19
L0419  ldr      x3, [x8]
L0420  bl       ext_0009
L0421  str      x0, [x19, #0x148]
L0422  cbz      x0, L0490
L0423  adrp     x8, ext_0003
L0424  ldr      x8, [x8, #0x3c8]
L0425  ldr      x9, [x0]
L0426  ldr      x8, [x8]
L0427  ldrb     w11, [x9, #0x130]
L0428  ldrb     w10, [x8, #0x130]
L0429  cmp      w11, w10
L0430  b.lo     L0490
L0431  ldr      x9, [x9, #0xc8]
L0432  add      x9, x9, x10, lsl #3
L0433  ldur     x9, [x9, #-8]
L0434  cmp      x9, x8
L0435  b.ne     L0490
L0436  mov      x1, x20
L0437  mov      x2, x19
L0438  mov      x3, xzr
L0439  bl       DailyChallengeLoseResultPage::Init@M28569
L0440  b        L0490
L0441  ldr      x3, [x11]
L0442  mov      w2, #1
L0443  mov      x0, x19
L0444  bl       ext_0009
L0445  str      x0, [x19, #0x148]
L0446  cbz      x0, L0484
L0447  ldr      x9, [x0]
L0448  ldr      x8, [x25]
L0449  ldrb     w11, [x9, #0x130]
L0450  ldrb     w10, [x8, #0x130]
L0451  cmp      w11, w10
L0452  b.lo     L0484
L0453  ldr      x9, [x9, #0xc8]
L0454  add      x9, x9, x10, lsl #3
L0455  ldur     x9, [x9, #-8]
L0456  cmp      x9, x8
L0457  b.ne     L0484
L0458  mov      x1, x20
L0459  mov      x2, x19
L0460  mov      x3, xzr
L0461  bl       PVPLoseResultPage::Init@M28684
L0462  b        L0484
L0463  ldr      x3, [x9]
L0464  mov      w2, #1
L0465  mov      x0, x19
L0466  bl       ext_0009
L0467  str      x0, [x19, #0x148]
L0468  cbz      x0, L0484
L0469  ldr      x9, [x0]
L0470  ldr      x8, [x23]
L0471  ldrb     w11, [x9, #0x130]
L0472  ldrb     w10, [x8, #0x130]
L0473  cmp      w11, w10
L0474  b.lo     L0484
L0475  ldr      x9, [x9, #0xc8]
L0476  add      x9, x9, x10, lsl #3
L0477  ldur     x9, [x9, #-8]
L0478  cmp      x9, x8
L0479  b.ne     L0484
L0480  mov      x1, x20
L0481  mov      x2, x19
L0482  mov      x3, xzr
L0483  bl       NormalLoseResultPage::Init@M28666
L0484  ldr      x0, [x21]
L0485  bl       ext_0010
L0486  cbz      x0, L0620
L0487  ldrb     w1, [x19, #0x158]
L0488  mov      x2, xzr
L0489  bl       ExtractionFightDataMgr::OnExtractionBattleFinished@M6669
L0490  mov      x0, xzr
L0491  bl       AudioSys::get_GameMgr@M1695
L0492  cbz      x0, L0620
L0493  fmov     s0, wzr
L0494  mov      x1, xzr
L0495  bl       AudioMgr::FadeOutBgm@M1624
L0496  mov      x0, xzr
L0497  bl       AudioSys::get_GameMgr@M1695
L0498  cbz      x0, L0620
L0499  ldrb     w8, [x19, #0x158]
L0500  mov      x2, xzr
L0501  cmp      w8, #0
L0502  mov      w8, #0x10f
L0503  cinc     w1, w8, eq
L0504  bl       AudioMgr::PlayUISoundEffect@M1627
L0505  str      w0, [x19, #0x178]
L0506  mov      x0, xzr
L0507  bl       AudioSys::get_GameMgr@M1695
L0508  cbz      x0, L0620
L0509  ldrb     w8, [x19, #0x158]
L0510  adrp     x20, ext_0004
L0511  adrp     x21, ext_0001
L0512  adrp     x22, ext_0003
L0513  ldr      x20, [x20, #0x968]
L0514  ldr      x21, [x21, #0xb28]
L0515  ldr      x22, [x22, #0x3b0]
L0516  cmp      w8, #0
L0517  mov      w8, #0x19d
L0518  cinc     w1, w8, eq
L0519  mov      x2, xzr
L0520  bl       AudioMgr::PlayUISoundEffect@M1627
L0521  ldr      x0, [x20]
L0522  bl       ext_0011
L0523  ldr      x8, [x21]
L0524  mov      x20, x0
L0525  mov      x0, x8
L0526  bl       ext_0012
L0527  ldr      x2, [x22]
L0528  mov      x1, x19
L0529  mov      x3, xzr
L0530  mov      x21, x0
L0531  bl       ext_0013
L0532  cbz      x20, L0620
L0533  adrp     x8, ext_0003
L0534  ldr      x8, [x8, #0x468]
L0535  fmov     s0, #0.50000000
L0536  mov      x0, x20
L0537  mov      x2, x21
L0538  ldr      x1, [x8]
L0539  mov      x3, xzr
L0540  bl       GameTimerMgr::CreateUnscaleOnceTimer@M2520
L0541  str      x0, [x19, #0x140]
L0542  ldp      x19, x30, [sp, #0x30]
L0543  ldp      x21, x20, [sp, #0x20]
L0544  ldp      x23, x22, [sp, #0x10]
L0545  ldp      x25, x24, [sp], #0x40
L0546  ret
L0547  adrp     x8, ext_0003
L0548  ldr      x8, [x8, #0x448]
L0549  mov      w2, #1
L0550  mov      x0, x19
L0551  ldr      x3, [x8]
L0552  bl       ext_0009
L0553  str      x0, [x19, #0x148]
L0554  cbz      x0, L0490
L0555  adrp     x8, ext_0003
L0556  ldr      x8, [x8, #0x3e8]
L0557  ldr      x9, [x0]
L0558  ldr      x8, [x8]
L0559  ldrb     w11, [x9, #0x130]
L0560  ldrb     w10, [x8, #0x130]
L0561  cmp      w11, w10
L0562  b.lo     L0490
L0563  ldr      x9, [x9, #0xc8]
L0564  add      x9, x9, x10, lsl #3
L0565  ldur     x9, [x9, #-8]
L0566  cmp      x9, x8
L0567  b.ne     L0490
L0568  mov      x1, x20
L0569  mov      x2, x19
L0570  mov      x3, xzr
L0571  bl       TeachLevelLoseResultPage::Init@M28871
L0572  b        L0490
L0573  adrp     x8, ext_0003
L0574  ldr      x8, [x8, #0x400]
L0575  mov      w2, #1
L0576  mov      x0, x19
L0577  ldr      x3, [x8]
L0578  bl       ext_0009
L0579  str      x0, [x19, #0x148]
L0580  cbz      x0, L0490
L0581  adrp     x8, ext_0003
L0582  ldr      x8, [x8, #0x3b8]
L0583  ldr      x9, [x0]
L0584  ldr      x8, [x8]
L0585  ldrb     w11, [x9, #0x130]
L0586  ldrb     w10, [x8, #0x130]
L0587  cmp      w11, w10
L0588  b.lo     L0490
L0589  ldr      x9, [x9, #0xc8]
L0590  add      x9, x9, x10, lsl #3
L0591  ldur     x9, [x9, #-8]
L0592  cmp      x9, x8
L0593  b.ne     L0490
L0594  mov      x1, x20
L0595  mov      x2, x19
L0596  bl       ClimbTowerLoseResultPage::Init@M28503
L0597  b        L0490
L0598  ldr      x3, [x11]
L0599  mov      w2, #1
L0600  mov      x0, x19
L0601  bl       ext_0009
L0602  str      x0, [x19, #0x148]
L0603  cbz      x0, L0490
L0604  ldr      x9, [x0]
L0605  ldr      x8, [x25]
L0606  ldrb     w11, [x9, #0x130]
L0607  ldrb     w10, [x8, #0x130]
L0608  cmp      w11, w10
L0609  b.lo     L0490
L0610  ldr      x9, [x9, #0xc8]
L0611  add      x9, x9, x10, lsl #3
L0612  ldur     x9, [x9, #-8]
L0613  cmp      x9, x8
L0614  b.ne     L0490
L0615  mov      x1, x20
L0616  mov      x2, x19
L0617  mov      x3, xzr
L0618  bl       PVPLoseResultPage::Init@M28684
L0619  b        L0490
L0620  bl       ext_0014
