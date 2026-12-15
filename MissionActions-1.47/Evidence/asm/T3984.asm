; 35517  C4Game.FriendListPage::OnClickOneKeyGiveBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x19, #0x2d3]
L0005  ldr      x20, [x20, #0x338]
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x338]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0xae8]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0004
L0014  ldr      x0, [x0, #0x640]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x19, #0x2d3]
L0018  ldr      x0, [x20]
L0019  bl       ext_0005
L0020  cbz      x0, L0056
L0021  mov      x1, xzr
L0022  bl       FriendMgr::CanSendTiLiCnt@M7093
L0023  cmp      w0, #0
L0024  b.le     L0036
L0025  adrp     x8, ext_0003
L0026  ldr      x8, [x8, #0xae8]
L0027  ldr      x0, [x8]
L0028  bl       ext_0006
L0029  cbz      x0, L0056
L0030  ldp      x19, x30, [sp, #0x10]
L0031  mov      w2, #1
L0032  mov      x1, xzr
L0033  mov      x3, xzr
L0034  ldr      x20, [sp], #0x20
L0035  b        FriendNetMsgMgr::FriendSendTiliReq@M7140
L0036  adrp     x19, ext_0004
L0037  ldr      x19, [x19, #0x640]
L0038  mov      x0, xzr
L0039  bl       UISys::get_Mgr@M26000
L0040  ldr      x8, [x19]
L0041  mov      x19, x0
L0042  mov      x0, x8
L0043  bl       ext_0006
L0044  cbz      x0, L0056
L0045  mov      w1, #0x134f
L0046  movk     w1, #0x134, lsl #16
L0047  mov      x2, xzr
L0048  bl       TextConfigMgr::GetText@M19652
L0049  cbz      x19, L0056
L0050  mov      x1, x0
L0051  mov      x0, x19
L0052  ldp      x19, x30, [sp, #0x10]
L0053  mov      x2, xzr
L0054  ldr      x20, [sp], #0x20
L0055  b        UIManager::ShowTipMsg@M311
L0056  bl       ext_0007

; 35523  C4Game.FriendListPage::RefreshPage
L0000  sub      sp, sp, #0x80
L0001  str      d8, [sp, #0x10]
L0002  stp      x28, x27, [sp, #0x20]
L0003  stp      x26, x25, [sp, #0x30]
L0004  stp      x24, x23, [sp, #0x40]
L0005  stp      x22, x21, [sp, #0x50]
L0006  stp      x20, x19, [sp, #0x60]
L0007  stp      x29, x30, [sp, #0x70]
L0008  adrp     x20, ext_0000
L0009  adrp     x27, ext_0001
L0010  ldrb     w8, [x20, #0x2d8]
L0011  ldr      x27, [x27, #0x338]
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0052
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x338]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0xb48]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0004
L0021  ldr      x0, [x0, #0x6f0]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0005
L0024  ldr      x0, [x0, #0x178]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0006
L0027  ldr      x0, [x0, #0xbf0]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0001
L0030  ldr      x0, [x0, #0x348]
L0031  bl       ext_0002
L0032  adrp     x0, ext_0006
L0033  ldr      x0, [x0, #0xb58]
L0034  bl       ext_0002
L0035  adrp     x0, ext_0007
L0036  ldr      x0, [x0, #0x110]
L0037  bl       ext_0002
L0038  adrp     x0, ext_0008
L0039  ldr      x0, [x0, #0x640]
L0040  bl       ext_0002
L0041  adrp     x0, ext_0009
L0042  ldr      x0, [x0, #0xfc0]
L0043  bl       ext_0002
L0044  adrp     x0, ext_0010
L0045  ldr      x0, [x0, #0x148]
L0046  bl       ext_0002
L0047  adrp     x0, ext_0011
L0048  ldr      x0, [x0, #0x88]
L0049  bl       ext_0002
L0050  mov      w8, #1
L0051  strb     w8, [x20, #0x2d8]
L0052  ldr      x0, [x27]
L0053  bl       ext_0012
L0054  cbz      x0, L0384
L0055  ldr      x8, [x0, #0x10]
L0056  str      x8, [x19, #0xc0]
L0057  cbz      x8, L0384
L0058  ldr      x9, [x19, #0xc8]
L0059  cbz      x9, L0384
L0060  ldr      x0, [x9, #0xb0]
L0061  cbz      x0, L0384
L0062  ldr      w1, [x8, #0x18]
L0063  ldr      w8, [x19, #0x140]
L0064  mov      x3, xzr
L0065  cmp      w1, w8
L0066  cset     w2, ge
L0067  bl       ext_0013
L0068  ldr      x8, [x19, #0xc8]
L0069  cbz      x8, L0384
L0070  ldr      x0, [x8, #0xb0]
L0071  cbz      x0, L0384
L0072  mov      x1, xzr
L0073  bl       ext_0014
L0074  ldr      x8, [x19, #0xc0]
L0075  cbz      x8, L0384
L0076  ldr      w8, [x8, #0x18]
L0077  ldr      x0, [x19, #0x108]
L0078  str      w8, [x19, #0x140]
L0079  cbz      x0, L0384
L0080  adrp     x20, ext_0003
L0081  ldr      x20, [x20, #0xb48]
L0082  cmp      w8, #1
L0083  cset     w1, lt
L0084  mov      x2, xzr
L0085  bl       ext_0015
L0086  ldr      x0, [x20]
L0087  bl       ext_0016
L0088  cbz      x0, L0384
L0089  mov      x1, xzr
L0090  bl       FriendCfgMgr::GetSendMaxCnt@M7040
L0091  ldr      x8, [x27]
L0092  mov      w23, w0
L0093  mov      x0, x8
L0094  bl       ext_0012
L0095  cbz      x0, L0384
L0096  adrp     x28, ext_0008
L0097  ldr      x28, [x28, #0x640]
L0098  adrp     x21, ext_0006
L0099  ldr      x21, [x21, #0xb58]
L0100  ldr      s0, [x0, #0x40]
L0101  ldr      x0, [x28]
L0102  ucvtf    d1, w23
L0103  ldr      x20, [x19, #0x130]
L0104  ucvtf    d0, d0
L0105  fcvt     s0, d0
L0106  fcvt     s1, d1
L0107  fcmp     s0, s1
L0108  fcsel    s8, s0, s1, mi
L0109  bl       ext_0017
L0110  ldr      x8, [x21]
L0111  mov      x21, x0
L0112  mov      w1, #3
L0113  mov      x0, x8
L0114  bl       ext_0018
L0115  cbz      x0, L0384
L0116  adrp     x26, ext_0011
L0117  ldr      x26, [x26, #0x88]
L0118  mov      x22, x0
L0119  ldr      x0, [x26]
L0120  cbz      x0, L0125
L0121  ldr      x8, [x22]
L0122  ldr      x1, [x8, #0x40]
L0123  bl       ext_0019
L0124  cbz      x0, L0386
L0125  ldr      w8, [x22, #0x18]
L0126  cbz      w8, L0385
L0127  ldr      x8, [x26]
L0128  adrp     x25, ext_0007
L0129  ldr      x25, [x25, #0x110]
L0130  add      x1, sp, #0x1c
L0131  str      x8, [x22, #0x20]
L0132  str      s8, [sp, #0x1c]
L0133  ldr      x0, [x25]
L0134  bl       ext_0020
L0135  mov      x24, x0
L0136  cbz      x0, L0142
L0137  ldr      x8, [x22]
L0138  mov      x0, x24
L0139  ldr      x1, [x8, #0x40]
L0140  bl       ext_0019
L0141  cbz      x0, L0386
L0142  ldr      w8, [x22, #0x18]
L0143  cmp      w8, #1
L0144  b.ls     L0385
L0145  adrp     x29, ext_0010
L0146  ldr      x29, [x29, #0x148]
L0147  str      x24, [x22, #0x28]
L0148  add      x1, sp, #0x18
L0149  str      w23, [sp, #0x18]
L0150  ldr      x0, [x29]
L0151  bl       ext_0020
L0152  mov      x23, x0
L0153  cbz      x0, L0159
L0154  ldr      x8, [x22]
L0155  mov      x0, x23
L0156  ldr      x1, [x8, #0x40]
L0157  bl       ext_0019
L0158  cbz      x0, L0386
L0159  ldr      w8, [x22, #0x18]
L0160  cmp      w8, #2
L0161  b.ls     L0385
L0162  str      x23, [x22, #0x30]
L0163  cbz      x21, L0384
L0164  mov      w8, #0x1614
L0165  movk     w8, #0x141, lsl #16
L0166  orr      w1, w8, #1
L0167  mov      x0, x21
L0168  mov      x2, x22
L0169  mov      x3, xzr
L0170  mov      x24, x27
L0171  bl       TextConfigMgr::GetText@M19654
L0172  cbz      x20, L0384
L0173  ldr      x8, [x20]
L0174  mov      x1, x0
L0175  mov      x0, x20
L0176  ldr      x9, [x8, #0x5e8]
L0177  ldr      x2, [x8, #0x5f0]
L0178  blr      x9
L0179  ldr      x0, [x24]
L0180  bl       ext_0012
L0181  cbz      x0, L0384
L0182  mov      x1, xzr
L0183  bl       FriendMgr::CanReceiveTiLiCnt@M7094
L0184  adrp     x8, ext_0003
L0185  ldr      x8, [x8, #0xb48]
L0186  mov      w20, w0
L0187  ldr      x8, [x8]
L0188  mov      x0, x8
L0189  bl       ext_0016
L0190  cbz      x0, L0384
L0191  mov      x1, xzr
L0192  bl       FriendCfgMgr::GetMaxGetTiLi@M7044
L0193  mov      w23, w0
L0194  sub      w8, w0, w20
L0195  ucvtf    d0, w0
L0196  ldr      x0, [x28]
L0197  ldr      x20, [x19, #0x118]
L0198  ucvtf    d1, w8
L0199  fcvt     s1, d1
L0200  fcvt     s0, d0
L0201  fcmp     s1, s0
L0202  fcsel    s8, s1, s0, mi
L0203  bl       ext_0017
L0204  adrp     x8, ext_0006
L0205  ldr      x8, [x8, #0xb58]
L0206  mov      x21, x0
L0207  mov      w1, #3
L0208  ldr      x8, [x8]
L0209  mov      x0, x8
L0210  bl       ext_0018
L0211  cbz      x0, L0384
L0212  mov      x22, x0
L0213  ldr      x0, [x26]
L0214  cbz      x0, L0219
L0215  ldr      x8, [x22]
L0216  ldr      x1, [x8, #0x40]
L0217  bl       ext_0019
L0218  cbz      x0, L0386
L0219  ldr      w8, [x22, #0x18]
L0220  cbz      w8, L0385
L0221  ldr      x8, [x26]
L0222  add      x1, sp, #0xc
L0223  str      x8, [x22, #0x20]
L0224  ldr      x0, [x25]
L0225  str      s8, [sp, #0xc]
L0226  bl       ext_0020
L0227  mov      x24, x0
L0228  cbz      x0, L0234
L0229  ldr      x8, [x22]
L0230  mov      x0, x24
L0231  ldr      x1, [x8, #0x40]
L0232  bl       ext_0019
L0233  cbz      x0, L0386
L0234  ldr      w8, [x22, #0x18]
L0235  cmp      w8, #1
L0236  b.ls     L0385
L0237  str      x24, [x22, #0x28]
L0238  ldr      x0, [x29]
L0239  add      x1, sp, #8
L0240  str      w23, [sp, #8]
L0241  bl       ext_0020
L0242  mov      x23, x0
L0243  cbz      x0, L0249
L0244  ldr      x8, [x22]
L0245  mov      x0, x23
L0246  ldr      x1, [x8, #0x40]
L0247  bl       ext_0019
L0248  cbz      x0, L0386
L0249  ldr      w8, [x22, #0x18]
L0250  cmp      w8, #2
L0251  b.ls     L0385
L0252  str      x23, [x22, #0x30]
L0253  cbz      x21, L0384
L0254  mov      w1, #0x1614
L0255  movk     w1, #0x141, lsl #16
L0256  mov      x0, x21
L0257  mov      x2, x22
L0258  mov      x3, xzr
L0259  bl       TextConfigMgr::GetText@M19654
L0260  cbz      x20, L0384
L0261  ldr      x8, [x20]
L0262  mov      x1, x0
L0263  mov      x0, x20
L0264  ldr      x9, [x8, #0x5e8]
L0265  ldr      x2, [x8, #0x5f0]
L0266  blr      x9
L0267  ldr      x0, [x28]
L0268  ldr      x20, [x19, #0xe0]
L0269  bl       ext_0017
L0270  adrp     x8, ext_0006
L0271  ldr      x8, [x8, #0xb58]
L0272  mov      x21, x0
L0273  mov      w1, #2
L0274  ldr      x8, [x8]
L0275  mov      x0, x8
L0276  bl       ext_0018
L0277  ldr      x8, [x27]
L0278  mov      x22, x0
L0279  mov      x0, x8
L0280  bl       ext_0012
L0281  cbz      x0, L0384
L0282  adrp     x23, ext_0006
L0283  ldr      x23, [x23, #0xbf0]
L0284  mov      x1, xzr
L0285  bl       FriendMgr::GetFriendCnt@M7065
L0286  ldr      x8, [x23]
L0287  str      w0, [sp, #4]
L0288  add      x1, sp, #4
L0289  mov      x0, x8
L0290  bl       ext_0020
L0291  cbz      x22, L0384
L0292  mov      x23, x0
L0293  cbz      x0, L0299
L0294  ldr      x8, [x22]
L0295  mov      x0, x23
L0296  ldr      x1, [x8, #0x40]
L0297  bl       ext_0019
L0298  cbz      x0, L0386
L0299  ldr      w8, [x22, #0x18]
L0300  cbz      w8, L0385
L0301  str      x23, [x22, #0x20]
L0302  adrp     x8, ext_0003
L0303  ldr      x8, [x8, #0xb48]
L0304  ldr      x0, [x8]
L0305  bl       ext_0016
L0306  cbz      x0, L0384
L0307  mov      x1, xzr
L0308  bl       FriendCfgMgr::GetFriendMaxLimitCnt@M7041
L0309  ldr      x8, [x29]
L0310  str      w0, [sp]
L0311  mov      x1, sp
L0312  mov      x0, x8
L0313  bl       ext_0020
L0314  mov      x23, x0
L0315  cbz      x0, L0321
L0316  ldr      x8, [x22]
L0317  mov      x0, x23
L0318  ldr      x1, [x8, #0x40]
L0319  bl       ext_0019
L0320  cbz      x0, L0386
L0321  ldr      w8, [x22, #0x18]
L0322  cmp      w8, #1
L0323  b.ls     L0385
L0324  str      x23, [x22, #0x28]
L0325  cbz      x21, L0384
L0326  mov      w1, #0x1348
L0327  movk     w1, #0x134, lsl #16
L0328  mov      x0, x21
L0329  mov      x2, x22
L0330  mov      x3, xzr
L0331  bl       TextConfigMgr::GetText@M19654
L0332  cbz      x20, L0384
L0333  ldr      x8, [x20]
L0334  mov      x1, x0
L0335  mov      x0, x20
L0336  ldr      x9, [x8, #0x5e8]
L0337  ldr      x2, [x8, #0x5f0]
L0338  blr      x9
L0339  ldr      x0, [x19, #0x120]
L0340  cbz      x0, L0384
L0341  mov      x1, xzr
L0342  bl       ext_0021
L0343  ldr      x8, [x27]
L0344  mov      x20, x0
L0345  mov      x0, x8
L0346  bl       ext_0012
L0347  cbz      x0, L0384
L0348  mov      x1, xzr
L0349  bl       FriendMgr::CheckTiLiRedNode@M7090
L0350  cbz      x20, L0384
L0351  adrp     x21, ext_0005
L0352  ldr      x21, [x21, #0x178]
L0353  and      w1, w0, #1
L0354  mov      x0, x20
L0355  mov      x2, xzr
L0356  bl       ext_0015
L0357  ldr      x0, [x21]
L0358  bl       ext_0022
L0359  cbz      x0, L0384
L0360  mov      w1, #0x2fd
L0361  mov      w2, wzr
L0362  mov      x3, xzr
L0363  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0364  tbz      w0, #0, L0373
L0365  adrp     x8, ext_0004
L0366  ldr      x8, [x8, #0x6f0]
L0367  ldr      x0, [x8]
L0368  bl       ext_0022
L0369  cbz      x0, L0384
L0370  mov      x1, xzr
L0371  mov      x2, xzr
L0372  bl       HomeNetMgr::HomeFarmGetFriendFarmDataReq@M8144
L0373  mov      x0, x19
L0374  bl       FriendListPage::RefreshFriendVal@M35524
L0375  ldp      x29, x30, [sp, #0x70]
L0376  ldp      x20, x19, [sp, #0x60]
L0377  ldp      x22, x21, [sp, #0x50]
L0378  ldp      x24, x23, [sp, #0x40]
L0379  ldp      x26, x25, [sp, #0x30]
L0380  ldp      x28, x27, [sp, #0x20]
L0381  ldr      d8, [sp, #0x10]
L0382  add      sp, sp, #0x80
L0383  ret
L0384  bl       ext_0023
L0385  bl       ext_0024
L0386  bl       ext_0025
L0387  mov      x1, xzr
L0388  bl       ext_0026

; 35524  C4Game.FriendListPage::RefreshFriendVal
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0x2d9]
L0006  ldr      x21, [x21, #0xd8]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0xd8]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xb58]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x640]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x148]
L0020  bl       ext_0002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0x2d9]
L0023  ldr      x0, [x21]
L0024  bl       ext_0005
L0025  cbz      x0, L0077
L0026  adrp     x8, ext_0001
L0027  ldr      x8, [x8, #0x640]
L0028  ldr      x22, [x0, #0x48]
L0029  adrp     x20, ext_0003
L0030  ldr      x19, [x19, #0xe8]
L0031  ldr      x0, [x8]
L0032  ldr      x20, [x20, #0xb58]
L0033  bl       ext_0006
L0034  ldr      x8, [x20]
L0035  mov      x20, x0
L0036  mov      w1, #1
L0037  mov      x0, x8
L0038  bl       ext_0007
L0039  cbz      x22, L0077
L0040  adrp     x8, ext_0004
L0041  ldr      x8, [x8, #0x148]
L0042  mov      x21, x0
L0043  ldr      w9, [x22, #0x4c]
L0044  add      x1, sp, #0xc
L0045  ldr      x0, [x8]
L0046  str      w9, [sp, #0xc]
L0047  bl       ext_0008
L0048  cbz      x21, L0077
L0049  mov      x22, x0
L0050  cbz      x0, L0056
L0051  ldr      x8, [x21]
L0052  mov      x0, x22
L0053  ldr      x1, [x8, #0x40]
L0054  bl       ext_0009
L0055  cbz      x0, L0079
L0056  ldr      w8, [x21, #0x18]
L0057  cbz      w8, L0078
L0058  str      x22, [x21, #0x20]
L0059  cbz      x20, L0077
L0060  mov      w1, #0x162f
L0061  movk     w1, #0x141, lsl #16
L0062  mov      x0, x20
L0063  mov      x2, x21
L0064  mov      x3, xzr
L0065  bl       TextConfigMgr::GetText@M19654
L0066  cbz      x19, L0077
L0067  ldr      x8, [x19]
L0068  mov      x1, x0
L0069  mov      x0, x19
L0070  ldr      x9, [x8, #0x5e8]
L0071  ldr      x2, [x8, #0x5f0]
L0072  blr      x9
L0073  ldp      x19, x30, [sp, #0x20]
L0074  ldp      x21, x20, [sp, #0x10]
L0075  ldr      x22, [sp], #0x30
L0076  ret
L0077  bl       ext_0010
L0078  bl       ext_0011
L0079  bl       ext_0012
L0080  mov      x1, xzr
L0081  bl       ext_0013

; 35525  C4Game.FriendListPage::RefreshFriendTiLiData
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0x2da]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x338]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0xfe8]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0xff0]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0003
L0017  ldr      x0, [x0, #0xff8]
L0018  bl       ext_0002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x2da]
L0021  ldr      x0, [x19, #0xc8]
L0022  cbz      x0, L0066
L0023  adrp     x8, ext_0003
L0024  ldr      x8, [x8, #0xff8]
L0025  ldr      x1, [x8]
L0026  bl       ext_0004
L0027  cbz      x0, L0066
L0028  ldr      w8, [x0, #0x18]
L0029  mov      x20, x0
L0030  cmp      w8, #1
L0031  b.lt     L0045
L0032  adrp     x22, ext_0003
L0033  ldr      x22, [x22, #0xff0]
L0034  mov      w21, wzr
L0035  ldr      x2, [x22]
L0036  mov      x0, x20
L0037  mov      w1, w21
L0038  bl       ext_0005
L0039  cbz      x0, L0066
L0040  bl       FriendListItem::RefreshTiLiBtnState@M35542
L0041  ldr      w8, [x20, #0x18]
L0042  add      w21, w21, #1
L0043  cmp      w21, w8
L0044  b.lt     L0035
L0045  ldr      x0, [x19, #0x120]
L0046  cbz      x0, L0066
L0047  adrp     x19, ext_0001
L0048  ldr      x19, [x19, #0x338]
L0049  mov      x1, xzr
L0050  bl       ext_0006
L0051  ldr      x8, [x19]
L0052  mov      x19, x0
L0053  mov      x0, x8
L0054  bl       ext_0007
L0055  cbz      x0, L0066
L0056  mov      x1, xzr
L0057  bl       FriendMgr::CheckTiLiRedNode@M7090
L0058  cbz      x19, L0066
L0059  and      w1, w0, #1
L0060  mov      x0, x19
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  mov      x2, xzr
L0064  ldr      x22, [sp], #0x30
L0065  b        ext_0008
L0066  bl       ext_0009
