; 35968  C4Game.MainLevelPage::OnCreate
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_0000
L0005  ldrb     w8, [x20, #0xb12]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0103
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xf28]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x7f8]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0004
L0015  ldr      x0, [x0, #0xb28]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x318]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #0x760]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0005
L0024  ldr      x0, [x0, #0x968]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0003
L0027  ldr      x0, [x0, #0x800]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0006
L0030  ldr      x0, [x0, #0xaf8]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0003
L0033  ldr      x0, [x0, #0x808]
L0034  bl       ext_0002
L0035  adrp     x0, ext_0003
L0036  ldr      x0, [x0, #0x810]
L0037  bl       ext_0002
L0038  adrp     x0, ext_0005
L0039  ldr      x0, [x0, #0x5e0]
L0040  bl       ext_0002
L0041  adrp     x0, ext_0007
L0042  ldr      x0, [x0, #0x3b8]
L0043  bl       ext_0002
L0044  adrp     x0, ext_0003
L0045  ldr      x0, [x0, #0x818]
L0046  bl       ext_0002
L0047  adrp     x0, ext_0003
L0048  ldr      x0, [x0, #0x820]
L0049  bl       ext_0002
L0050  adrp     x0, ext_0003
L0051  ldr      x0, [x0, #0x828]
L0052  bl       ext_0002
L0053  adrp     x0, ext_0003
L0054  ldr      x0, [x0, #0x830]
L0055  bl       ext_0002
L0056  adrp     x0, ext_0008
L0057  ldr      x0, [x0, #0xf90]
L0058  bl       ext_0002
L0059  adrp     x0, ext_0003
L0060  ldr      x0, [x0, #0x838]
L0061  bl       ext_0002
L0062  adrp     x0, ext_0006
L0063  ldr      x0, [x0, #0xd8]
L0064  bl       ext_0002
L0065  adrp     x0, ext_0003
L0066  ldr      x0, [x0, #0x840]
L0067  bl       ext_0002
L0068  adrp     x0, ext_0003
L0069  ldr      x0, [x0, #0x848]
L0070  bl       ext_0002
L0071  adrp     x0, ext_0003
L0072  ldr      x0, [x0, #0x850]
L0073  bl       ext_0002
L0074  adrp     x0, ext_0003
L0075  ldr      x0, [x0, #0x858]
L0076  bl       ext_0002
L0077  adrp     x0, ext_0003
L0078  ldr      x0, [x0, #0x860]
L0079  bl       ext_0002
L0080  adrp     x0, ext_0003
L0081  ldr      x0, [x0, #0x868]
L0082  bl       ext_0002
L0083  adrp     x0, ext_0003
L0084  ldr      x0, [x0, #0x870]
L0085  bl       ext_0002
L0086  adrp     x0, ext_0003
L0087  ldr      x0, [x0, #0x878]
L0088  bl       ext_0002
L0089  adrp     x0, ext_0003
L0090  ldr      x0, [x0, #0x880]
L0091  bl       ext_0002
L0092  adrp     x0, ext_0003
L0093  ldr      x0, [x0, #0x888]
L0094  bl       ext_0002
L0095  adrp     x0, ext_0003
L0096  ldr      x0, [x0, #0x890]
L0097  bl       ext_0002
L0098  adrp     x0, ext_0003
L0099  ldr      x0, [x0, #0x898]
L0100  bl       ext_0002
L0101  mov      w8, #1
L0102  strb     w8, [x20, #0xb12]
L0103  ldr      x0, [x19, #0x230]
L0104  cbz      x0, L0535
L0105  ldr      x8, [x0]
L0106  adrp     x21, ext_0003
L0107  adrp     x20, ext_0006
L0108  ldr      x9, [x8, #0x408]
L0109  ldr      x1, [x8, #0x410]
L0110  ldr      x21, [x21, #0x840]
L0111  ldr      x20, [x20, #0xaf8]
L0112  blr      x9
L0113  mov      x0, x19
L0114  bl       MainLevelPage::InitMiddleRightRedPointEffect@M35981
L0115  ldr      x1, [x19, #0x1f0]
L0116  ldr      x3, [x21]
L0117  mov      w2, #1
L0118  mov      x0, x19
L0119  bl       ext_0009
L0120  str      x0, [x19, #0x328]
L0121  ldr      x0, [x20]
L0122  bl       ext_0010
L0123  cbz      x0, L0535
L0124  mov      w1, #2
L0125  mov      x2, xzr
L0126  bl       RedNoteMgr::GetRedNoteItem@M19514
L0127  ldr      x8, [x19, #0x328]
L0128  cbz      x8, L0535
L0129  mov      x1, x0
L0130  mov      x0, x8
L0131  mov      w2, wzr
L0132  mov      x3, xzr
L0133  bl       RedNoteIcon::Bind@M31153
L0134  ldr      x1, [x19, #0x208]
L0135  ldr      x3, [x21]
L0136  mov      w2, #1
L0137  mov      x0, x19
L0138  bl       ext_0009
L0139  str      x0, [x19, #0x330]
L0140  ldr      x0, [x20]
L0141  bl       ext_0010
L0142  cbz      x0, L0535
L0143  mov      w1, #0x50
L0144  mov      x2, xzr
L0145  bl       RedNoteMgr::GetRedNoteItem@M19514
L0146  ldr      x8, [x19, #0x330]
L0147  cbz      x8, L0535
L0148  mov      x1, x0
L0149  mov      x0, x8
L0150  mov      w2, wzr
L0151  mov      x3, xzr
L0152  bl       RedNoteIcon::Bind@M31153
L0153  ldr      x1, [x19, #0x1e0]
L0154  ldr      x3, [x21]
L0155  mov      w2, #1
L0156  mov      x0, x19
L0157  bl       ext_0009
L0158  str      x0, [x19, #0x338]
L0159  ldr      x0, [x20]
L0160  bl       ext_0010
L0161  cbz      x0, L0535
L0162  mov      w1, #0x51
L0163  mov      x2, xzr
L0164  bl       RedNoteMgr::GetRedNoteItem@M19514
L0165  ldr      x8, [x19, #0x338]
L0166  cbz      x8, L0535
L0167  mov      x1, x0
L0168  mov      w2, #3
L0169  mov      x0, x8
L0170  mov      x3, xzr
L0171  bl       RedNoteIcon::Bind@M31153
L0172  ldr      x1, [x19, #0x220]
L0173  ldr      x3, [x21]
L0174  mov      w2, #1
L0175  mov      x0, x19
L0176  bl       ext_0009
L0177  ldr      x8, [x20]
L0178  mov      x20, x0
L0179  mov      x0, x8
L0180  bl       ext_0010
L0181  cbz      x0, L0535
L0182  mov      w1, #0x3f
L0183  mov      x2, xzr
L0184  bl       RedNoteMgr::GetRedNoteItem@M19514
L0185  str      x0, [x19, #0x2b8]
L0186  cbz      x20, L0535
L0187  adrp     x21, ext_0006
L0188  ldr      x21, [x21, #0xd8]
L0189  mov      x1, x0
L0190  mov      x0, x20
L0191  mov      w2, wzr
L0192  mov      x3, xzr
L0193  bl       RedNoteIcon::Bind@M31153
L0194  ldr      x0, [x21]
L0195  bl       ext_0011
L0196  cbz      x0, L0535
L0197  adrp     x20, ext_0003
L0198  adrp     x21, ext_0003
L0199  adrp     x22, ext_0003
L0200  adrp     x23, ext_0003
L0201  adrp     x24, ext_0003
L0202  ldr      x20, [x20, #0x860]
L0203  ldr      x21, [x21, #0x850]
L0204  ldr      x22, [x22, #0x898]
L0205  ldr      x23, [x23, #0x870]
L0206  ldr      x24, [x24, #0x880]
L0207  mov      w1, #1
L0208  mov      x2, xzr
L0209  bl       LevelCfgMgr::GetAllChapterNum@M2148
L0210  str      x0, [x19, #0x2b0]
L0211  ldr      x1, [x20]
L0212  ldr      x2, [x21]
L0213  mov      x0, x19
L0214  bl       ext_0012
L0215  str      x0, [x19, #0x308]
L0216  ldr      x1, [x22]
L0217  ldr      x2, [x21]
L0218  mov      x0, x19
L0219  bl       ext_0012
L0220  str      x0, [x19, #0x310]
L0221  ldr      x1, [x23]
L0222  ldr      x2, [x21]
L0223  mov      x0, x19
L0224  bl       ext_0012
L0225  str      x0, [x19, #0x318]
L0226  ldr      x1, [x24]
L0227  ldr      x2, [x21]
L0228  mov      x0, x19
L0229  bl       ext_0012
L0230  ldr      x8, [x19, #0x250]
L0231  str      x0, [x19, #0x320]
L0232  cbz      x8, L0535
L0233  adrp     x20, ext_0003
L0234  adrp     x21, ext_0004
L0235  ldr      x20, [x20, #0x848]
L0236  ldr      x21, [x21, #0x318]
L0237  mov      x0, x8
L0238  mov      x1, xzr
L0239  bl       ext_0013
L0240  ldr      x3, [x20]
L0241  mov      x1, x0
L0242  mov      w2, #1
L0243  mov      x0, x19
L0244  bl       ext_0014
L0245  str      x0, [x19, #0x2c0]
L0246  ldr      x8, [x21]
L0247  ldr      x8, [x8, #0xb8]
L0248  ldr      w8, [x8, #0x2c]
L0249  cmp      w8, #5
L0250  b.ne     L0306
L0251  ldr      x0, [x19, #0x248]
L0252  cbz      x0, L0535
L0253  adrp     x8, ext_0007
L0254  ldr      x8, [x8, #0x3b8]
L0255  adrp     x22, ext_0008
L0256  ldr      x1, [x8]
L0257  ldr      x22, [x22, #0xf90]
L0258  bl       ext_0015
L0259  ldr      x8, [x22]
L0260  mov      x20, x0
L0261  ldr      w9, [x8, #0xe0]
L0262  cbnz     w9, L0265
L0263  mov      x0, x8
L0264  bl       ext_0016
L0265  mov      x0, x20
L0266  mov      x1, xzr
L0267  mov      x2, xzr
L0268  bl       ext_0017
L0269  tbz      w0, #0, L0278
L0270  cbz      x20, L0535
L0271  adrp     x8, ext_0018
L0272  ldr      s1, [x8, #0x814]
L0273  mov      w8, #0x42400000
L0274  fmov     s0, w8
L0275  mov      x0, x20
L0276  mov      x1, xzr
L0277  bl       ext_0019
L0278  ldr      x0, [x19, #0x110]
L0279  cbz      x0, L0535
L0280  adrp     x8, ext_0003
L0281  ldr      x8, [x8, #0x800]
L0282  ldr      x1, [x8]
L0283  bl       ext_0020
L0284  ldr      x8, [x22]
L0285  mov      x20, x0
L0286  ldr      w9, [x8, #0xe0]
L0287  cbnz     w9, L0290
L0288  mov      x0, x8
L0289  bl       ext_0016
L0290  mov      x0, x20
L0291  mov      x1, xzr
L0292  mov      x2, xzr
L0293  bl       ext_0017
L0294  tbz      w0, #0, L0306
L0295  cbz      x20, L0535
L0296  ldr      x0, [x20, #0x20]
L0297  cbz      x0, L0535
L0298  mov      w1, #0x10
L0299  mov      x2, xzr
L0300  bl       ext_0021
L0301  adrp     x8, ext_0022
L0302  ldr      s0, [x8, #0x844]
L0303  mov      x0, x20
L0304  mov      x1, xzr
L0305  bl       ext_0023
L0306  mov      x0, x19
L0307  bl       MainLevelPage::CheckAllFuncOpen@M35990
L0308  ldr      x0, [x19, #0x280]
L0309  cbz      x0, L0535
L0310  bl       LevelPageRoleInfoUI::UpdateUI@M35930
L0311  mov      x0, x19
L0312  mov      w1, wzr
L0313  bl       MainLevelPage::ShowMoreUI@M35993
L0314  mov      x0, x19
L0315  bl       MainLevelPage::RefreshChapterNum@M35996
L0316  ldr      x0, [x19, #0x268]
L0317  cbz      x0, L0535
L0318  mov      w1, wzr
L0319  mov      x2, xzr
L0320  bl       ext_0024
L0321  ldr      x0, [x19, #0x278]
L0322  cbz      x0, L0535
L0323  mov      w1, wzr
L0324  mov      x2, xzr
L0325  bl       ext_0024
L0326  ldr      x8, [x21]
L0327  ldr      x8, [x8, #0xb8]
L0328  ldr      w8, [x8, #0x2c]
L0329  cmp      w8, #7
L0330  b.ne     L0369
L0331  ldr      x0, [x19, #0xc8]
L0332  cbz      x0, L0535
L0333  mov      x1, xzr
L0334  bl       ext_0025
L0335  cbz      x0, L0535
L0336  adrp     x20, ext_0003
L0337  adrp     x21, ext_0003
L0338  adrp     x22, ext_0001
L0339  adrp     x23, ext_0003
L0340  ldr      x20, [x20, #0x7f8]
L0341  ldr      x21, [x21, #0x830]
L0342  ldr      x22, [x22, #0xf28]
L0343  ldr      x23, [x23, #0x828]
L0344  mov      w1, #1
L0345  mov      x2, xzr
L0346  bl       ext_0024
L0347  ldr      x0, [x20]
L0348  bl       ext_0026
L0349  ldr      x2, [x21]
L0350  mov      x1, x19
L0351  mov      x3, xzr
L0352  mov      x20, x0
L0353  bl       ext_0027
L0354  mov      x0, x20
L0355  mov      x1, xzr
L0356  bl       ext_0028
L0357  ldr      x0, [x22]
L0358  bl       ext_0026
L0359  ldr      x2, [x23]
L0360  mov      x1, x19
L0361  mov      x3, xzr
L0362  mov      x20, x0
L0363  bl       ext_0029
L0364  mov      x0, x20
L0365  mov      x1, xzr
L0366  bl       ext_0030
L0367  mov      x0, x19
L0368  bl       MainLevelPage::RefreshSmallPkgLoadBtn@M36005
L0369  ldr      x8, [x19, #0x228]
L0370  cbz      x8, L0535
L0371  ldr      x0, [x8, #0xd8]
L0372  cbz      x0, L0535
L0373  adrp     x21, ext_0003
L0374  ldr      x21, [x21, #0x838]
L0375  mov      x1, xzr
L0376  bl       ext_0031
L0377  str      x0, [x19, #0x2c8]
L0378  mov      x0, x19
L0379  bl       MainLevelPage::RefreshZhaoMu@M35974
L0380  mov      x0, x19
L0381  bl       MainLevelPage::RefreshSystemBtnInfo@M35977
L0382  mov      x0, x19
L0383  bl       MainLevelPage::RefreshSystemOpen@M35978
L0384  mov      x0, x19
L0385  bl       MainLevelPage::UpdateDeductText@M35998
L0386  ldr      x0, [x21]
L0387  bl       ext_0011
L0388  ldr      x8, [x19, #0x1b0]
L0389  cbz      x8, L0535
L0390  mov      x20, x0
L0391  mov      x0, x8
L0392  mov      x1, xzr
L0393  bl       ext_0032
L0394  cbz      x20, L0535
L0395  adrp     x8, ext_0003
L0396  ldr      x8, [x8, #0x878]
L0397  mov      x1, x0
L0398  mov      x0, x20
L0399  mov      w3, wzr
L0400  ldr      x2, [x8]
L0401  mov      x4, xzr
L0402  bl       UISpriteHelper::SetSprite@M222
L0403  ldr      x0, [x21]
L0404  bl       ext_0011
L0405  ldr      x8, [x19, #0x1e8]
L0406  cbz      x8, L0535
L0407  mov      x20, x0
L0408  mov      x0, x8
L0409  mov      x1, xzr
L0410  bl       ext_0032
L0411  cbz      x20, L0535
L0412  adrp     x8, ext_0003
L0413  ldr      x8, [x8, #0x890]
L0414  mov      x1, x0
L0415  mov      x0, x20
L0416  mov      w3, wzr
L0417  ldr      x2, [x8]
L0418  mov      x4, xzr
L0419  bl       UISpriteHelper::SetSprite@M222
L0420  ldr      x0, [x21]
L0421  bl       ext_0011
L0422  ldr      x8, [x19, #0x200]
L0423  cbz      x8, L0535
L0424  mov      x20, x0
L0425  mov      x0, x8
L0426  mov      x1, xzr
L0427  bl       ext_0032
L0428  cbz      x20, L0535
L0429  adrp     x8, ext_0003
L0430  ldr      x8, [x8, #0x858]
L0431  mov      x1, x0
L0432  mov      x0, x20
L0433  mov      w3, wzr
L0434  ldr      x2, [x8]
L0435  mov      x4, xzr
L0436  bl       UISpriteHelper::SetSprite@M222
L0437  ldr      x0, [x21]
L0438  bl       ext_0011
L0439  cbz      x0, L0535
L0440  adrp     x8, ext_0003
L0441  ldr      x8, [x8, #0x888]
L0442  ldr      x1, [x19, #0x230]
L0443  adrp     x20, ext_0003
L0444  mov      w3, wzr
L0445  ldr      x2, [x8]
L0446  ldr      x20, [x20, #0x808]
L0447  mov      x4, xzr
L0448  bl       UISpriteHelper::SetSprite@M222
L0449  ldr      x0, [x20]
L0450  bl       ext_0010
L0451  cbz      x0, L0535
L0452  ldr      w1, [x0, #0x20]
L0453  adrp     x21, ext_0005
L0454  adrp     x20, ext_0003
L0455  ldr      x21, [x21, #0x5e0]
L0456  ldr      x20, [x20, #0x810]
L0457  mov      x0, x19
L0458  bl       MainLevelPage::RefreshMainPageSkinUI@M35976
L0459  ldr      x0, [x21]
L0460  ldr      w8, [x0, #0xe0]
L0461  cbnz     w8, L0463
L0462  bl       ext_0016
L0463  ldr      x0, [x20]
L0464  bl       ext_0033
L0465  cbz      x0, L0535
L0466  adrp     x10, ext_0003
L0467  ldr      x8, [x0]
L0468  ldr      x10, [x10, #0x818]
L0469  adrp     x21, ext_0005
L0470  mov      x20, x0
L0471  ldrh     w9, [x8, #0x12e]
L0472  ldr      x1, [x10]
L0473  ldr      x21, [x21, #0x760]
L0474  cbz      x9, L0483
L0475  ldr      x10, [x8, #0xb0]
L0476  add      x10, x10, #8
L0477  ldur     x11, [x10, #-8]
L0478  cmp      x11, x1
L0479  b.eq     L0487
L0480  subs     x9, x9, #1
L0481  add      x10, x10, #0x10
L0482  b.ne     L0477
L0483  mov      w2, #4
L0484  mov      x0, x20
L0485  bl       ext_0034
L0486  b        L0491
L0487  ldr      w9, [x10]
L0488  add      w9, w9, #4
L0489  add      x8, x8, w9, sxtw #4
L0490  add      x0, x8, #0x138
L0491  ldp      x8, x1, [x0]
L0492  mov      x0, x20
L0493  blr      x8
L0494  ldr      x0, [x21]
L0495  bl       ext_0035
L0496  cbz      x0, L0535
L0497  mov      x1, xzr
L0498  bl       LocalizationManager::get_IsTha@M19522
L0499  tbz      w0, #0, L0529
L0500  adrp     x20, ext_0005
L0501  adrp     x21, ext_0004
L0502  adrp     x22, ext_0003
L0503  ldr      x20, [x20, #0x968]
L0504  ldr      x21, [x21, #0xb28]
L0505  ldr      x22, [x22, #0x820]
L0506  bl       MainLevelPage::CheckKeFuMessage@M35975
L0507  ldr      x0, [x20]
L0508  bl       ext_0036
L0509  ldr      x8, [x21]
L0510  mov      x20, x0
L0511  mov      x0, x8
L0512  bl       ext_0026
L0513  ldr      x2, [x22]
L0514  mov      x1, x19
L0515  mov      x3, xzr
L0516  mov      x21, x0
L0517  bl       ext_0037
L0518  cbz      x20, L0535
L0519  adrp     x8, ext_0003
L0520  ldr      x8, [x8, #0x868]
L0521  add      x1, x19, #0x2d0
L0522  mov      x0, x20
L0523  mov      x3, x21
L0524  ldr      x2, [x8]
L0525  mov      w8, #0x43960000
L0526  fmov     s0, w8
L0527  mov      x4, xzr
L0528  bl       GameTimerMgr::CreateLoopTimer@M2512
L0529  mov      x0, x19
L0530  ldp      x19, x30, [sp, #0x30]
L0531  ldp      x21, x20, [sp, #0x20]
L0532  ldp      x23, x22, [sp, #0x10]
L0533  ldr      x24, [sp], #0x40
L0534  b        MainLevelPage::RefreshSensonOpen@M35969
L0535  bl       ext_0038

; 35972  C4Game.MainLevelPage::OnVisible
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0xb15]
L0005  ldr      x21, [x21, #0x178]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x178]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x8c8]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xb15]
L0016  ldr      x0, [x21]
L0017  bl       ext_0004
L0018  cbz      x0, L0045
L0019  adrp     x21, ext_0003
L0020  ldr      x21, [x21, #0x8c8]
L0021  mov      w1, #0x25c
L0022  mov      w2, wzr
L0023  mov      x3, xzr
L0024  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0025  ldr      x8, [x21]
L0026  ldr      x20, [x19, #0x2b8]
L0027  mov      w21, w0
L0028  mov      x0, x8
L0029  bl       ext_0004
L0030  cbz      x0, L0045
L0031  mov      x1, xzr
L0032  bl       DrawCardDataMgr::IsDrawCardRed@M5645
L0033  cbz      x20, L0045
L0034  and      w8, w21, w0
L0035  and      w1, w8, #1
L0036  mov      x0, x20
L0037  mov      x2, xzr
L0038  bl       RedNoteBaseItem::set_SelfNote@M19475
L0039  mov      x0, x19
L0040  bl       MainLevelPage::RefreshMiddleRightLayoutInfo@M35984
L0041  mov      x0, x19
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldp      x21, x20, [sp], #0x20
L0044  b        MainLevelPage::RefreshMiddleRightRedTip@M35985
L0045  bl       ext_0005

; 35973  C4Game.MainLevelPage::Visible
L0000  ldr      x8, [x0]
L0001  ldr      x2, [x8, #0x238]
L0002  ldr      x1, [x8, #0x240]
L0003  br       x2

; 35978  C4Game.MainLevelPage::RefreshSystemOpen
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x21, #0xb1a]
L0005  ldr      x20, [x20, #0x178]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x178]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xb1a]
L0013  ldr      x2, [x19, #0x210]
L0014  mov      w1, #0x14e
L0015  bl       MainLevelPage::SetSystemBtnImgIsGray@M35986
L0016  ldr      x2, [x19, #0x1f8]
L0017  mov      w1, #5
L0018  bl       MainLevelPage::SetSystemBtnImgIsGray@M35986
L0019  ldr      x2, [x19, #0x238]
L0020  mov      w1, #6
L0021  bl       MainLevelPage::SetSystemBtnImgIsGray@M35986
L0022  ldr      x0, [x20]
L0023  bl       ext_0003
L0024  cbz      x0, L0045
L0025  mov      w1, #5
L0026  mov      w2, wzr
L0027  mov      x3, xzr
L0028  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0029  ldr      x8, [x19, #0x1f0]
L0030  cbz      x8, L0045
L0031  mov      w20, w0
L0032  mov      x0, x8
L0033  mov      x1, xzr
L0034  bl       ext_0004
L0035  cbz      x0, L0045
L0036  and      w1, w20, #1
L0037  mov      x2, xzr
L0038  bl       ext_0005
L0039  mov      x0, x19
L0040  bl       MainLevelPage::ChangeMiddleRightTrans@M35979
L0041  mov      x0, x19
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldp      x21, x20, [sp], #0x20
L0044  b        MainLevelPage::SortMiddleRightBtns@M35980
L0045  bl       ext_0006

; 35987  C4Game.MainLevelPage::OnActivityOpenChg
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       MainLevelPage::CheckAllFuncOpen@M35990
L0003  mov      x0, x19
L0004  bl       MainLevelPage::ChangeMiddleRightTrans@M35979
L0005  mov      x0, x19
L0006  ldp      x19, x30, [sp], #0x10
L0007  b        MainLevelPage::SortMiddleRightBtns@M35980

; 35988  C4Game.MainLevelPage::OnUpdateMissionData
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0xb22]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xa00]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x8b0]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xb22]
L0014  str      xzr, [sp, #8]
L0015  ldr      x0, [x19, #0x288]
L0016  cbz      x0, L0053
L0017  adrp     x8, ext_0001
L0018  ldr      x8, [x8, #0xa00]
L0019  add      x2, sp, #8
L0020  mov      w1, #0x12d
L0021  ldr      x3, [x8]
L0022  bl       ext_0003
L0023  tbz      w0, #0, L0050
L0024  ldr      x19, [sp, #8]
L0025  cbz      x19, L0053
L0026  adrp     x10, ext_0001
L0027  ldr      x8, [x19]
L0028  ldr      x10, [x10, #0x8b0]
L0029  ldrh     w9, [x8, #0x12e]
L0030  ldr      x1, [x10]
L0031  cbz      x9, L0040
L0032  ldr      x10, [x8, #0xb0]
L0033  add      x10, x10, #8
L0034  ldur     x11, [x10, #-8]
L0035  cmp      x11, x1
L0036  b.eq     L0044
L0037  subs     x9, x9, #1
L0038  add      x10, x10, #0x10
L0039  b.ne     L0034
L0040  mov      x0, x19
L0041  mov      w2, wzr
L0042  bl       ext_0004
L0043  b        L0047
L0044  ldrsw    x9, [x10]
L0045  add      x8, x8, x9, lsl #4
L0046  add      x0, x8, #0x138
L0047  ldp      x8, x1, [x0]
L0048  mov      x0, x19
L0049  blr      x8
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldr      x20, [sp], #0x20
L0052  ret
L0053  bl       ext_0005

; 35990  C4Game.MainLevelPage::CheckAllFuncOpen
L0000  sub      sp, sp, #0x60
L0001  str      x22, [sp, #0x30]
L0002  stp      x21, x20, [sp, #0x40]
L0003  stp      x19, x30, [sp, #0x50]
L0004  adrp     x20, ext_0000
L0005  ldrb     w8, [x20, #0xb23]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0028
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x178]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x750]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0x760]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0x768]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0003
L0021  ldr      x0, [x0, #0x8b0]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0003
L0024  ldr      x0, [x0, #0x780]
L0025  bl       ext_0002
L0026  mov      w8, #1
L0027  strb     w8, [x20, #0xb23]
L0028  movi     v0.2d, #0000000000000000
L0029  str      xzr, [sp, #0x20]
L0030  stp      q0, q0, [sp]
L0031  ldr      x0, [x19, #0x288]
L0032  cbz      x0, L0114
L0033  adrp     x8, ext_0003
L0034  ldr      x8, [x8, #0x750]
L0035  adrp     x21, ext_0003
L0036  ldr      x1, [x8]
L0037  ldr      x21, [x21, #0x760]
L0038  mov      x8, sp
L0039  bl       ext_0004
L0040  ldr      x1, [x21]
L0041  mov      x0, sp
L0042  bl       ext_0005
L0043  tbz      w0, #0, L0074
L0044  adrp     x22, ext_0003
L0045  ldr      x22, [x22, #0x8b0]
L0046  ldr      x20, [sp, #0x18]
L0047  cbz      x20, L0114
L0048  ldr      x8, [x20]
L0049  ldr      x1, [x22]
L0050  ldrh     w9, [x8, #0x12e]
L0051  cbz      x9, L0060
L0052  ldr      x10, [x8, #0xb0]
L0053  add      x10, x10, #8
L0054  ldur     x11, [x10, #-8]
L0055  cmp      x11, x1
L0056  b.eq     L0064
L0057  subs     x9, x9, #1
L0058  add      x10, x10, #0x10
L0059  b.ne     L0054
L0060  mov      x0, x20
L0061  mov      w2, wzr
L0062  bl       ext_0006
L0063  b        L0067
L0064  ldrsw    x9, [x10]
L0065  add      x8, x8, x9, lsl #4
L0066  add      x0, x8, #0x138
L0067  ldp      x8, x1, [x0]
L0068  mov      x0, x20
L0069  blr      x8
L0070  ldr      x1, [x21]
L0071  mov      x0, sp
L0072  bl       ext_0005
L0073  tbnz     w0, #0, L0046
L0074  ldr      x0, [x19, #0x168]
L0075  cbz      x0, L0114
L0076  adrp     x21, ext_0001
L0077  ldr      x21, [x21, #0x178]
L0078  mov      x1, xzr
L0079  bl       ext_0007
L0080  ldr      x8, [x21]
L0081  mov      x20, x0
L0082  mov      x0, x8
L0083  bl       ext_0008
L0084  cbz      x0, L0114
L0085  mov      w1, #0x14e
L0086  mov      w2, wzr
L0087  mov      x3, xzr
L0088  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0089  cbz      x20, L0114
L0090  and      w1, w0, #1
L0091  mov      x0, x20
L0092  mov      x2, xzr
L0093  bl       ext_0009
L0094  ldr      x0, [x21]
L0095  ldr      x20, [x19, #0x2c0]
L0096  bl       ext_0008
L0097  cbz      x0, L0114
L0098  mov      w1, #0x2bd
L0099  mov      w2, wzr
L0100  mov      x3, xzr
L0101  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0102  cbz      x20, L0114
L0103  and      w1, w0, #1
L0104  mov      x0, x20
L0105  mov      x2, xzr
L0106  bl       UIWindowBase::Show@M22530
L0107  mov      x0, x19
L0108  bl       MainLevelPage::SortMiddleRightBtns@M35980
L0109  ldp      x19, x30, [sp, #0x50]
L0110  ldp      x21, x20, [sp, #0x40]
L0111  ldr      x22, [sp, #0x30]
L0112  add      sp, sp, #0x60
L0113  ret
L0114  bl       ext_0010

; 35992  C4Game.MainLevelPage::OnFuncOpenDataChange
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  ldrb     w8, [x21, #0xb24]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x178]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0xa00]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0003
L0017  ldr      x0, [x0, #0x8b0]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0003
L0020  ldr      x0, [x0, #0xa08]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0003
L0023  ldr      x0, [x0, #0xa10]
L0024  bl       ext_0002
L0025  mov      w8, #1
L0026  strb     w8, [x21, #0xb24]
L0027  str      xzr, [sp, #8]
L0028  cbz      x20, L0122
L0029  ldr      x0, [x20, #0x10]
L0030  cbz      x0, L0122
L0031  adrp     x24, ext_0003
L0032  adrp     x25, ext_0003
L0033  adrp     x26, ext_0003
L0034  adrp     x23, ext_0001
L0035  ldr      x24, [x24, #0xa10]
L0036  ldr      x25, [x25, #0xa00]
L0037  ldr      x26, [x26, #0x8b0]
L0038  ldr      x23, [x23, #0x178]
L0039  mov      w21, wzr
L0040  ldr      w8, [x0, #0x18]
L0041  cmp      w21, w8
L0042  b.ge     L0083
L0043  ldr      x2, [x24]
L0044  mov      w1, w21
L0045  bl       ext_0004
L0046  cbz      x0, L0122
L0047  ldr      w1, [x0, #0x10]
L0048  str      xzr, [sp, #8]
L0049  ldr      x0, [x19, #0x288]
L0050  cbz      x0, L0122
L0051  ldr      x3, [x25]
L0052  add      x2, sp, #8
L0053  bl       ext_0005
L0054  tbz      w0, #0, L0079
L0055  ldr      x22, [sp, #8]
L0056  cbz      x22, L0122
L0057  ldr      x8, [x22]
L0058  ldr      x1, [x26]
L0059  ldrh     w9, [x8, #0x12e]
L0060  cbz      x9, L0069
L0061  ldr      x10, [x8, #0xb0]
L0062  add      x10, x10, #8
L0063  ldur     x11, [x10, #-8]
L0064  cmp      x11, x1
L0065  b.eq     L0073
L0066  subs     x9, x9, #1
L0067  add      x10, x10, #0x10
L0068  b.ne     L0063
L0069  mov      x0, x22
L0070  mov      w2, wzr
L0071  bl       ext_0006
L0072  b        L0076
L0073  ldrsw    x9, [x10]
L0074  add      x8, x8, x9, lsl #4
L0075  add      x0, x8, #0x138
L0076  ldp      x8, x1, [x0]
L0077  mov      x0, x22
L0078  blr      x8
L0079  ldr      x0, [x20, #0x10]
L0080  add      w21, w21, #1
L0081  cbnz     x0, L0040
L0082  b        L0122
L0083  ldr      x0, [x19, #0x168]
L0084  cbz      x0, L0122
L0085  mov      x1, xzr
L0086  bl       ext_0007
L0087  ldr      x8, [x23]
L0088  mov      x20, x0
L0089  mov      x0, x8
L0090  bl       ext_0008
L0091  cbz      x0, L0122
L0092  mov      w1, #0x14e
L0093  mov      w2, wzr
L0094  mov      x3, xzr
L0095  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0096  cbz      x20, L0122
L0097  and      w1, w0, #1
L0098  mov      x0, x20
L0099  mov      x2, xzr
L0100  bl       ext_0009
L0101  ldr      x0, [x23]
L0102  ldr      x20, [x19, #0x2c0]
L0103  bl       ext_0008
L0104  cbz      x0, L0122
L0105  mov      w1, #0x2bd
L0106  mov      w2, wzr
L0107  mov      x3, xzr
L0108  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0109  cbz      x20, L0122
L0110  and      w1, w0, #1
L0111  mov      x0, x20
L0112  mov      x2, xzr
L0113  bl       UIWindowBase::Show@M22530
L0114  mov      x0, x19
L0115  bl       MainLevelPage::SortMiddleRightBtns@M35980
L0116  ldp      x19, x30, [sp, #0x40]
L0117  ldp      x21, x20, [sp, #0x30]
L0118  ldp      x23, x22, [sp, #0x20]
L0119  ldp      x25, x24, [sp, #0x10]
L0120  ldr      x26, [sp], #0x50
L0121  ret
L0122  bl       ext_0010
