; 35911  C4Game.GameMainUIController::CheckActivityIsOpen
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  adrp     x22, ext_0001
L0005  ldrb     w8, [x21, #0xaee]
L0006  ldr      x22, [x22, #0x590]
L0007  mov      w19, w1
L0008  mov      w20, w0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x590]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0xf28]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0xaee]
L0018  ldr      x0, [x22]
L0019  bl       ext_0003
L0020  cbz      x0, L0098
L0021  mov      w1, w20
L0022  mov      x2, xzr
L0023  bl       ChallengeDataMgr::GetChallengeActivityEntryByChapterType@M4014
L0024  cbz      x0, L0039
L0025  mov      x21, x0
L0026  ldr      x0, [x22]
L0027  bl       ext_0003
L0028  cbz      x0, L0098
L0029  ldr      w1, [x21, #0x10]
L0030  mov      x2, xzr
L0031  bl       ChallengeDataMgr::GetChallengeTimeDataByID@M4018
L0032  cbz      x0, L0039
L0033  ldr      w8, [x0, #0x14]
L0034  cbz      w8, L0041
L0035  ldr      w8, [x0, #0x1c]
L0036  cmp      w8, #1
L0037  cset     w21, lt
L0038  b        L0042
L0039  mov      w0, #1
L0040  b        L0094
L0041  mov      w21, wzr
L0042  cmp      w20, #0x11
L0043  b.hi     L0064
L0044  mov      w8, #1
L0045  mov      w9, #0x8080
L0046  lsl      w8, w8, w20
L0047  movk     w9, #2, lsl #16
L0048  tst      w8, w9
L0049  b.eq     L0064
L0050  adrp     x22, ext_0001
L0051  ldr      x22, [x22, #0xf28]
L0052  ldr      x0, [x22]
L0053  bl       ext_0003
L0054  cbz      x0, L0098
L0055  cmp      w20, #0x11
L0056  b.eq     L0068
L0057  cmp      w20, #0xf
L0058  b.ne     L0073
L0059  ldr      x0, [x22]
L0060  bl       ext_0003
L0061  cbz      x0, L0098
L0062  add      x8, x0, #0x60
L0063  b        L0074
L0064  eor      w0, w21, #1
L0065  tbz      w19, #0, L0094
L0066  tbz      w0, #0, L0086
L0067  b        L0094
L0068  ldr      x0, [x22]
L0069  bl       ext_0003
L0070  cbz      x0, L0098
L0071  add      x8, x0, #0x50
L0072  b        L0074
L0073  add      x8, x0, #0x58
L0074  ldr      x8, [x8]
L0075  cmp      x8, #0
L0076  cset     w9, eq
L0077  orr      w9, w21, w9
L0078  tbz      w9, #0, L0081
L0079  tbnz     w19, #0, L0086
L0080  b        L0093
L0081  ldrb     w8, [x8, #0x11]
L0082  cmp      w8, #1
L0083  cset     w0, eq
L0084  b.eq     L0094
L0085  tbz      w19, #0, L0094
L0086  mov      x0, xzr
L0087  bl       UISys::get_Mgr@M26000
L0088  cbz      x0, L0098
L0089  mov      w1, #0x32eb
L0090  movk     w1, #0x141, lsl #16
L0091  mov      x2, xzr
L0092  bl       UIManager::ShowTipMsg@M307
L0093  mov      w0, wzr
L0094  ldp      x19, x30, [sp, #0x20]
L0095  ldp      x21, x20, [sp, #0x10]
L0096  ldr      x22, [sp], #0x30
L0097  ret
L0098  bl       ext_0004

; 35912  C4Game.GameMainUIController::OnShowChallenge
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0xaef]
L0005  mov      w19, w1
L0006  tbnz     w8, #0, L0057
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xf30]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0xf38]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x178]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xf40]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0xf48]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0001
L0023  ldr      x0, [x0, #0xf50]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0xf58]
L0027  bl       ext_0002
L0028  adrp     x0, ext_0001
L0029  ldr      x0, [x0, #0xf60]
L0030  bl       ext_0002
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0xf68]
L0033  bl       ext_0002
L0034  adrp     x0, ext_0001
L0035  ldr      x0, [x0, #0xf70]
L0036  bl       ext_0002
L0037  adrp     x0, ext_0001
L0038  ldr      x0, [x0, #0xf78]
L0039  bl       ext_0002
L0040  adrp     x0, ext_0001
L0041  ldr      x0, [x0, #0xf80]
L0042  bl       ext_0002
L0043  adrp     x0, ext_0001
L0044  ldr      x0, [x0, #0xf88]
L0045  bl       ext_0002
L0046  adrp     x0, ext_0001
L0047  ldr      x0, [x0, #0xf90]
L0048  bl       ext_0002
L0049  adrp     x0, ext_0001
L0050  ldr      x0, [x0, #0xf98]
L0051  bl       ext_0002
L0052  adrp     x0, ext_0001
L0053  ldr      x0, [x0, #0xfa0]
L0054  bl       ext_0002
L0055  mov      w8, #1
L0056  strb     w8, [x20, #0xaef]
L0057  sub      w9, w19, #2
L0058  cmp      w9, #0x16
L0059  b.hi     L0321
L0060  adrp     x10, ext_0003
L0061  adrp     x8, ext_0001
L0062  add      x10, x10, #0xe6e
L0063  adrp     x22, ext_0001
L0064  ldr      x8, [x8, #0x178]
L0065  adr      x11, L0070
L0066  ldrh     w12, [x10, x9, lsl #1]
L0067  add      x11, x11, x12, lsl #2
L0068  ldr      x22, [x22, #0xf50]
L0069  br       x11
L0070  ldr      x0, [x8]
L0071  bl       ext_0004
L0072  cbz      x0, L0325
L0073  mov      w1, #0x2e2
L0074  mov      w2, #1
L0075  mov      x3, xzr
L0076  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0077  tbz      w0, #0, L0321
L0078  mov      x0, xzr
L0079  bl       UISys::get_Mgr@M26000
L0080  cbz      x0, L0325
L0081  adrp     x8, ext_0001
L0082  ldr      x8, [x8, #0xf98]
L0083  b        L0313
L0084  ldr      x0, [x8]
L0085  bl       ext_0004
L0086  cbz      x0, L0325
L0087  mov      w1, #0x3c0
L0088  mov      w2, #1
L0089  mov      x3, xzr
L0090  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0091  tbz      w0, #0, L0321
L0092  mov      w1, #1
L0093  mov      w0, w19
L0094  bl       GameMainUIController::CheckActivityIsOpen@M35911
L0095  tbz      w0, #0, L0321
L0096  mov      x0, xzr
L0097  bl       UISys::get_Mgr@M26000
L0098  cbz      x0, L0325
L0099  adrp     x8, ext_0001
L0100  ldr      x8, [x8, #0xf70]
L0101  mov      w3, #1
L0102  mov      x1, xzr
L0103  mov      w2, wzr
L0104  ldr      x4, [x8]
L0105  bl       ext_0005
L0106  mov      x0, xzr
L0107  bl       AudioSys::get_GameMgr@M1695
L0108  cbz      x0, L0325
L0109  ldp      x19, x30, [sp, #0x20]
L0110  ldp      x21, x20, [sp, #0x10]
L0111  mov      w1, #0x4c
L0112  mov      w2, #1
L0113  mov      x3, xzr
L0114  ldp      x23, x22, [sp], #0x30
L0115  b        AudioMgr::PlayUiBgm@M1637
L0116  ldr      x0, [x8]
L0117  bl       ext_0004
L0118  cbz      x0, L0325
L0119  mov      w1, #0x7a
L0120  mov      w2, #1
L0121  mov      x3, xzr
L0122  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0123  tbz      w0, #0, L0321
L0124  mov      x0, xzr
L0125  bl       UISys::get_Mgr@M26000
L0126  cbz      x0, L0325
L0127  adrp     x8, ext_0001
L0128  ldr      x8, [x8, #0xf68]
L0129  b        L0313
L0130  ldr      x0, [x8]
L0131  bl       ext_0004
L0132  cbz      x0, L0325
L0133  mov      w1, #0x67
L0134  mov      w2, #1
L0135  mov      x3, xzr
L0136  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0137  tbz      w0, #0, L0321
L0138  mov      x0, xzr
L0139  bl       UISys::get_Mgr@M26000
L0140  cbz      x0, L0325
L0141  adrp     x8, ext_0001
L0142  ldr      x8, [x8, #0xf58]
L0143  b        L0313
L0144  ldr      x0, [x8]
L0145  bl       ext_0004
L0146  cbz      x0, L0325
L0147  mov      w1, #0x65
L0148  mov      w2, #1
L0149  mov      x3, xzr
L0150  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0151  tbz      w0, #0, L0321
L0152  mov      w0, #2
L0153  mov      w1, #1
L0154  bl       GameMainUIController::CheckActivityIsOpen@M35911
L0155  tbz      w0, #0, L0321
L0156  mov      x0, xzr
L0157  bl       UISys::get_Mgr@M26000
L0158  cbz      x0, L0325
L0159  adrp     x8, ext_0001
L0160  ldr      x8, [x8, #0xfa0]
L0161  b        L0313
L0162  ldr      x0, [x8]
L0163  bl       ext_0004
L0164  cbz      x0, L0325
L0165  mov      w1, #0x78
L0166  mov      w2, #1
L0167  mov      x3, xzr
L0168  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0169  tbz      w0, #0, L0321
L0170  mov      x0, xzr
L0171  bl       UISys::get_Mgr@M26000
L0172  ldr      x8, [x22]
L0173  mov      x19, x0
L0174  ldr      w9, [x8, #0xe0]
L0175  cbnz     w9, L0179
L0176  mov      x0, x8
L0177  bl       ext_0006
L0178  ldr      x8, [x22]
L0179  ldr      x9, [x8, #0xb8]
L0180  ldr      x20, [x9, #8]
L0181  cbnz     x20, L0203
L0182  adrp     x23, ext_0001
L0183  adrp     x20, ext_0001
L0184  ldr      w9, [x8, #0xe0]
L0185  ldr      x23, [x23, #0xf38]
L0186  ldr      x20, [x20, #0xf40]
L0187  cbnz     w9, L0191
L0188  mov      x0, x8
L0189  bl       ext_0006
L0190  ldr      x8, [x22]
L0191  ldr      x8, [x8, #0xb8]
L0192  ldr      x0, [x23]
L0193  ldr      x21, [x8]
L0194  bl       ext_0007
L0195  ldr      x2, [x20]
L0196  mov      x1, x21
L0197  mov      x3, xzr
L0198  mov      x20, x0
L0199  bl       ext_0008
L0200  ldr      x8, [x22]
L0201  ldr      x8, [x8, #0xb8]
L0202  str      x20, [x8, #8]
L0203  cbz      x19, L0325
L0204  adrp     x8, ext_0001
L0205  ldr      x8, [x8, #0xf90]
L0206  b        L0291
L0207  ldr      x0, [x8]
L0208  bl       ext_0004
L0209  cbz      x0, L0325
L0210  mov      w1, #0x6b
L0211  mov      w2, #1
L0212  mov      x3, xzr
L0213  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0214  tbz      w0, #0, L0321
L0215  mov      w0, #7
L0216  mov      w1, #1
L0217  bl       GameMainUIController::CheckActivityIsOpen@M35911
L0218  tbz      w0, #0, L0321
L0219  mov      x0, xzr
L0220  bl       UISys::get_Mgr@M26000
L0221  cbz      x0, L0325
L0222  adrp     x8, ext_0001
L0223  ldr      x8, [x8, #0xf88]
L0224  b        L0313
L0225  ldr      x0, [x8]
L0226  bl       ext_0004
L0227  cbz      x0, L0325
L0228  mov      w1, #0x2df
L0229  mov      w2, #1
L0230  mov      x3, xzr
L0231  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0232  tbz      w0, #0, L0321
L0233  mov      w0, #9
L0234  mov      w1, #1
L0235  bl       GameMainUIController::CheckActivityIsOpen@M35911
L0236  tbz      w0, #0, L0321
L0237  mov      x0, xzr
L0238  bl       UISys::get_Mgr@M26000
L0239  cbz      x0, L0325
L0240  adrp     x8, ext_0001
L0241  ldr      x8, [x8, #0xf80]
L0242  b        L0313
L0243  ldr      x0, [x8]
L0244  bl       ext_0004
L0245  cbz      x0, L0325
L0246  mov      w1, #0x319
L0247  mov      w2, #1
L0248  mov      x3, xzr
L0249  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0250  tbz      w0, #0, L0321
L0251  mov      w0, #0xf
L0252  mov      w1, #1
L0253  bl       GameMainUIController::CheckActivityIsOpen@M35911
L0254  tbz      w0, #0, L0321
L0255  mov      x0, xzr
L0256  bl       UISys::get_Mgr@M26000
L0257  ldr      x8, [x22]
L0258  mov      x19, x0
L0259  ldr      w9, [x8, #0xe0]
L0260  cbnz     w9, L0264
L0261  mov      x0, x8
L0262  bl       ext_0006
L0263  ldr      x8, [x22]
L0264  ldr      x9, [x8, #0xb8]
L0265  ldr      x20, [x9, #0x10]
L0266  cbnz     x20, L0288
L0267  adrp     x23, ext_0001
L0268  adrp     x20, ext_0001
L0269  ldr      w9, [x8, #0xe0]
L0270  ldr      x23, [x23, #0xf30]
L0271  ldr      x20, [x20, #0xf48]
L0272  cbnz     w9, L0276
L0273  mov      x0, x8
L0274  bl       ext_0006
L0275  ldr      x8, [x22]
L0276  ldr      x8, [x8, #0xb8]
L0277  ldr      x0, [x23]
L0278  ldr      x21, [x8]
L0279  bl       ext_0007
L0280  ldr      x2, [x20]
L0281  mov      x1, x21
L0282  mov      x3, xzr
L0283  mov      x20, x0
L0284  bl       ext_0008
L0285  ldr      x8, [x22]
L0286  ldr      x8, [x8, #0xb8]
L0287  str      x20, [x8, #0x10]
L0288  cbz      x19, L0325
L0289  adrp     x8, ext_0001
L0290  ldr      x8, [x8, #0xf60]
L0291  ldr      x4, [x8]
L0292  mov      w3, #1
L0293  mov      x0, x19
L0294  mov      x1, x20
L0295  b        L0316
L0296  ldr      x0, [x8]
L0297  bl       ext_0004
L0298  cbz      x0, L0325
L0299  mov      w1, #0x324
L0300  mov      w2, #1
L0301  mov      x3, xzr
L0302  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0303  tbz      w0, #0, L0321
L0304  mov      w0, #0x11
L0305  mov      w1, #1
L0306  bl       GameMainUIController::CheckActivityIsOpen@M35911
L0307  tbz      w0, #0, L0321
L0308  mov      x0, xzr
L0309  bl       UISys::get_Mgr@M26000
L0310  cbz      x0, L0325
L0311  adrp     x8, ext_0001
L0312  ldr      x8, [x8, #0xf78]
L0313  ldr      x4, [x8]
L0314  mov      w3, #1
L0315  mov      x1, xzr
L0316  ldp      x19, x30, [sp, #0x20]
L0317  ldp      x21, x20, [sp, #0x10]
L0318  mov      w2, wzr
L0319  ldp      x23, x22, [sp], #0x30
L0320  b        ext_0005
L0321  ldp      x19, x30, [sp, #0x20]
L0322  ldp      x21, x20, [sp, #0x10]
L0323  ldp      x23, x22, [sp], #0x30
L0324  ret
L0325  bl       ext_0009
