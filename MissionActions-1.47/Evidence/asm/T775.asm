; 6845  C4Game.FaBaoNewNetMgr::NotifyFaBaoData
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x17e]
L0007  ldr      x21, [x21, #0x6f0]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x6f0]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x3c0]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x17e]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0004
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0005
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0006
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0005
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbnz     w0, #0, L0063
L0048  cbz      x19, L0067
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0067
L0051  ldr      x19, [x8, #0x378]
L0052  cbz      x19, L0063
L0053  adrp     x8, ext_0004
L0054  ldr      x8, [x8, #0x3c0]
L0055  ldr      x0, [x8]
L0056  bl       ext_0007
L0057  cbz      x0, L0067
L0058  mov      x1, x19
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  ldp      x23, x22, [sp], #0x30
L0062  b        FaBaoNewDataMgr::UpdateFaBaoData@M6781
L0063  ldp      x19, x30, [sp, #0x20]
L0064  ldp      x21, x20, [sp, #0x10]
L0065  ldp      x23, x22, [sp], #0x30
L0066  ret
L0067  bl       ext_0008

; 6850  C4Game.FaBaoNewNetMgr::FaBaoNewLvUpReq
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x21, ext_0000
L0008  adrp     x23, ext_0001
L0009  ldrb     w8, [x21, #0x183]
L0010  ldr      x23, [x23, #0xe28]
L0011  mov      w20, w2
L0012  mov      w22, w1
L0013  mov      x29, x0
L0014  tbnz     w8, #0, L0098
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xed0]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0x3c0]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0003
L0022  ldr      x0, [x0, #0x738]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0003
L0025  ldr      x0, [x0, #0x740]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0003
L0028  ldr      x0, [x0, #0x748]
L0029  bl       ext_0002
L0030  adrp     x0, ext_0004
L0031  ldr      x0, [x0, #0x440]
L0032  bl       ext_0002
L0033  adrp     x0, ext_0003
L0034  ldr      x0, [x0, #0x750]
L0035  bl       ext_0002
L0036  adrp     x0, ext_0003
L0037  ldr      x0, [x0, #0x758]
L0038  bl       ext_0002
L0039  adrp     x0, ext_0003
L0040  ldr      x0, [x0, #0x760]
L0041  bl       ext_0002
L0042  adrp     x0, ext_0003
L0043  ldr      x0, [x0, #0x768]
L0044  bl       ext_0002
L0045  adrp     x0, ext_0003
L0046  ldr      x0, [x0, #0x770]
L0047  bl       ext_0002
L0048  adrp     x0, ext_0005
L0049  ldr      x0, [x0, #0xa58]
L0050  bl       ext_0002
L0051  adrp     x0, ext_0005
L0052  ldr      x0, [x0, #0xe28]
L0053  bl       ext_0002
L0054  adrp     x0, ext_0003
L0055  ldr      x0, [x0, #0x778]
L0056  bl       ext_0002
L0057  adrp     x0, ext_0005
L0058  ldr      x0, [x0, #0xa80]
L0059  bl       ext_0002
L0060  adrp     x0, ext_0005
L0061  ldr      x0, [x0, #0xa88]
L0062  bl       ext_0002
L0063  adrp     x0, ext_0003
L0064  ldr      x0, [x0, #0x780]
L0065  bl       ext_0002
L0066  adrp     x0, ext_0005
L0067  ldr      x0, [x0, #0xa70]
L0068  bl       ext_0002
L0069  adrp     x0, ext_0001
L0070  ldr      x0, [x0, #0xe28]
L0071  bl       ext_0002
L0072  adrp     x0, ext_0001
L0073  ldr      x0, [x0, #0xe38]
L0074  bl       ext_0002
L0075  adrp     x0, ext_0003
L0076  ldr      x0, [x0, #0x788]
L0077  bl       ext_0002
L0078  adrp     x0, ext_0003
L0079  ldr      x0, [x0, #0x790]
L0080  bl       ext_0002
L0081  adrp     x0, ext_0003
L0082  ldr      x0, [x0, #0x798]
L0083  bl       ext_0002
L0084  adrp     x0, ext_0003
L0085  ldr      x0, [x0, #0x7a0]
L0086  bl       ext_0002
L0087  adrp     x0, ext_0003
L0088  ldr      x0, [x0, #0x7a8]
L0089  bl       ext_0002
L0090  adrp     x0, ext_0003
L0091  ldr      x0, [x0, #0x7b0]
L0092  bl       ext_0002
L0093  adrp     x0, ext_0006
L0094  ldr      x0, [x0, #0x410]
L0095  bl       ext_0002
L0096  mov      w8, #1
L0097  strb     w8, [x21, #0x183]
L0098  ldr      x0, [x23]
L0099  ldr      w8, [x0, #0xe0]
L0100  cbnz     w8, L0102
L0101  bl       ext_0007
L0102  mov      w0, #0x23a5
L0103  mov      x1, xzr
L0104  bl       ProtoUtil::BuildCSMsg@M19366
L0105  cbz      x0, L0357
L0106  ldr      x8, [x0, #0x18]
L0107  mov      x21, x0
L0108  cbz      x8, L0357
L0109  ldr      x27, [x8, #0x3a0]
L0110  cbz      x27, L0357
L0111  cmp      w20, #1
L0112  str      w22, [x27, #0x10]
L0113  b.lt     L0358
L0114  adrp     x8, ext_0001
L0115  ldr      x8, [x8, #0x3c0]
L0116  ldr      x0, [x8]
L0117  bl       ext_0008
L0118  cbz      x0, L0357
L0119  mov      w1, w22
L0120  bl       FaBaoNewDataMgr::GetCostList@M6836
L0121  cbz      x0, L0312
L0122  adrp     x28, ext_0003
L0123  ldr      x28, [x28, #0x7a0]
L0124  mov      x24, x0
L0125  ldr      x0, [x28]
L0126  ldr      w8, [x0, #0xe0]
L0127  cbnz     w8, L0130
L0128  bl       ext_0007
L0129  ldr      x0, [x28]
L0130  ldr      x8, [x0, #0xb8]
L0131  adrp     x19, ext_0003
L0132  ldr      x23, [x8, #8]
L0133  ldr      x19, [x19, #0x740]
L0134  cbnz     x23, L0155
L0135  adrp     x26, ext_0003
L0136  adrp     x23, ext_0003
L0137  ldr      w8, [x0, #0xe0]
L0138  ldr      x26, [x26, #0x770]
L0139  ldr      x23, [x23, #0x788]
L0140  cbnz     w8, L0143
L0141  bl       ext_0007
L0142  ldr      x0, [x28]
L0143  ldr      x8, [x0, #0xb8]
L0144  ldr      x0, [x26]
L0145  ldr      x25, [x8]
L0146  bl       ext_0009
L0147  ldr      x2, [x23]
L0148  mov      x1, x25
L0149  mov      x3, xzr
L0150  mov      x23, x0
L0151  bl       ext_0010
L0152  ldr      x8, [x28]
L0153  ldr      x8, [x8, #0xb8]
L0154  str      x23, [x8, #8]
L0155  ldr      x2, [x19]
L0156  mov      x0, x24
L0157  mov      x1, x23
L0158  bl       ext_0011
L0159  ldr      x8, [x28]
L0160  mov      x23, x0
L0161  str      x29, [sp, #8]
L0162  ldr      w9, [x8, #0xe0]
L0163  cbnz     w9, L0167
L0164  mov      x0, x8
L0165  bl       ext_0007
L0166  ldr      x8, [x28]
L0167  ldr      x9, [x8, #0xb8]
L0168  adrp     x29, ext_0003
L0169  adrp     x19, ext_0003
L0170  ldr      x25, [x9, #0x10]
L0171  ldr      x29, [x29, #0x750]
L0172  ldr      x19, [x19, #0x748]
L0173  cbnz     x25, L0195
L0174  adrp     x25, ext_0003
L0175  ldr      w9, [x8, #0xe0]
L0176  ldr      x25, [x25, #0x768]
L0177  cbnz     w9, L0181
L0178  mov      x0, x8
L0179  bl       ext_0007
L0180  ldr      x8, [x28]
L0181  ldr      x8, [x8, #0xb8]
L0182  ldr      x0, [x25]
L0183  ldr      x26, [x8]
L0184  bl       ext_0009
L0185  adrp     x8, ext_0003
L0186  ldr      x8, [x8, #0x790]
L0187  mov      x1, x26
L0188  mov      x3, xzr
L0189  mov      x25, x0
L0190  ldr      x2, [x8]
L0191  bl       ext_0012
L0192  ldr      x8, [x28]
L0193  ldr      x8, [x8, #0xb8]
L0194  str      x25, [x8, #0x10]
L0195  ldr      x2, [x29]
L0196  mov      x0, x23
L0197  mov      x1, x25
L0198  bl       ext_0013
L0199  ldr      x1, [x19]
L0200  bl       ext_0014
L0201  cbz      x0, L0357
L0202  ldr      w8, [x0, #0x18]
L0203  ldr      w9, [x24, #0x18]
L0204  mov      x23, x0
L0205  cmp      w8, w9
L0206  b.eq     L0257
L0207  adrp     x8, ext_0001
L0208  ldr      x8, [x8, #0x3c0]
L0209  ldr      x0, [x8]
L0210  bl       ext_0008
L0211  ldr      x8, [x28]
L0212  mov      x24, x0
L0213  ldr      w9, [x8, #0xe0]
L0214  cbnz     w9, L0218
L0215  mov      x0, x8
L0216  bl       ext_0007
L0217  ldr      x8, [x28]
L0218  ldr      x9, [x8, #0xb8]
L0219  adrp     x29, ext_0003
L0220  adrp     x19, ext_0004
L0221  ldr      x25, [x9, #0x18]
L0222  ldr      x29, [x29, #0x738]
L0223  ldr      x19, [x19, #0x440]
L0224  cbnz     x25, L0246
L0225  adrp     x25, ext_0003
L0226  ldr      w9, [x8, #0xe0]
L0227  ldr      x25, [x25, #0x760]
L0228  cbnz     w9, L0232
L0229  mov      x0, x8
L0230  bl       ext_0007
L0231  ldr      x8, [x28]
L0232  ldr      x8, [x8, #0xb8]
L0233  ldr      x0, [x25]
L0234  ldr      x26, [x8]
L0235  bl       ext_0009
L0236  adrp     x8, ext_0003
L0237  ldr      x8, [x8, #0x798]
L0238  mov      x1, x26
L0239  mov      x3, xzr
L0240  mov      x25, x0
L0241  ldr      x2, [x8]
L0242  bl       ext_0015
L0243  ldr      x8, [x28]
L0244  ldr      x8, [x8, #0xb8]
L0245  str      x25, [x8, #0x18]
L0246  ldr      x2, [x29]
L0247  mov      x0, x23
L0248  mov      x1, x25
L0249  bl       ext_0016
L0250  ldr      x1, [x19]
L0251  bl       ext_0017
L0252  cbz      x24, L0357
L0253  mov      x2, x0
L0254  mov      x0, x24
L0255  mov      w1, w22
L0256  bl       FaBaoNewDataMgr::AddCostRange@M6835
L0257  adrp     x8, ext_0005
L0258  ldr      x8, [x8, #0xa70]
L0259  adrp     x19, ext_0005
L0260  ldr      x0, [x8]
L0261  ldr      x19, [x19, #0xe28]
L0262  bl       ext_0009
L0263  ldr      x1, [x19]
L0264  mov      x22, x0
L0265  bl       ext_0018
L0266  ldr      w8, [x23, #0x18]
L0267  cmp      w8, #1
L0268  b.lt     L0320
L0269  adrp     x28, ext_0003
L0270  adrp     x29, ext_0005
L0271  ldr      x28, [x28, #0x780]
L0272  ldr      x29, [x29, #0xa58]
L0273  mov      w26, wzr
L0274  mov      w24, wzr
L0275  ldr      x2, [x28]
L0276  mov      x0, x23
L0277  mov      w1, w24
L0278  bl       ext_0019
L0279  cbz      x0, L0357
L0280  cbz      x22, L0357
L0281  ldr      w10, [x22, #0x1c]
L0282  ldr      w1, [x0, #0x10]
L0283  ldr      x8, [x22, #0x10]
L0284  ldr      x9, [x29]
L0285  mov      x25, x0
L0286  add      w10, w10, #1
L0287  str      w10, [x22, #0x1c]
L0288  cbz      x8, L0357
L0289  ldrsw    x10, [x22, #0x18]
L0290  ldr      w11, [x8, #0x18]
L0291  cmp      w10, w11
L0292  b.hs     L0298
L0293  add      w9, w10, #1
L0294  add      x8, x8, x10, lsl #2
L0295  str      w9, [x22, #0x18]
L0296  str      w1, [x8, #0x20]
L0297  b        L0303
L0298  ldr      x8, [x9, #0x20]
L0299  mov      x0, x22
L0300  ldr      x8, [x8, #0xc0]
L0301  ldr      x2, [x8, #0x70]
L0302  bl       ext_0020
L0303  ldr      w8, [x25, #0x14]
L0304  add      w26, w8, w26
L0305  cmp      w26, w20
L0306  b.ge     L0321
L0307  ldr      w8, [x23, #0x18]
L0308  add      w24, w24, #1
L0309  cmp      w24, w8
L0310  b.lt     L0275
L0311  b        L0321
L0312  ldp      x29, x30, [sp, #0x60]
L0313  ldp      x20, x19, [sp, #0x50]
L0314  ldp      x22, x21, [sp, #0x40]
L0315  ldp      x24, x23, [sp, #0x30]
L0316  ldp      x26, x25, [sp, #0x20]
L0317  ldp      x28, x27, [sp, #0x10]
L0318  add      sp, sp, #0x70
L0319  ret
L0320  cbz      x22, L0357
L0321  ldr      w1, [x22, #0x18]
L0322  adrp     x8, ext_0006
L0323  ldr      x8, [x8, #0x410]
L0324  str      w1, [x27, #0x14]
L0325  ldr      x0, [x8]
L0326  bl       ext_0021
L0327  str      x0, [x27, #0x18]
L0328  ldr      w8, [x22, #0x18]
L0329  ldr      x29, [sp, #8]
L0330  cmp      w8, #1
L0331  b.lt     L0358
L0332  adrp     x23, ext_0005
L0333  ldr      x23, [x23, #0xa88]
L0334  mov      x20, x0
L0335  mov      x0, x22
L0336  mov      w1, wzr
L0337  ldr      x2, [x23]
L0338  bl       ext_0022
L0339  cbz      x20, L0357
L0340  mov      w19, #8
L0341  ldr      w8, [x20, #0x18]
L0342  sub      x9, x19, #8
L0343  cmp      x9, x8
L0344  b.hs     L0390
L0345  str      w0, [x20, x19, lsl #2]
L0346  ldrsw    x8, [x22, #0x18]
L0347  sub      x9, x19, #7
L0348  cmp      x9, x8
L0349  b.ge     L0358
L0350  ldr      x2, [x23]
L0351  ldr      x20, [x27, #0x18]
L0352  sub      w1, w19, #7
L0353  mov      x0, x22
L0354  bl       ext_0022
L0355  add      x19, x19, #1
L0356  cbnz     x20, L0341
L0357  bl       ext_0023
L0358  adrp     x8, ext_0001
L0359  ldr      x8, [x8, #0xe38]
L0360  adrp     x19, ext_0001
L0361  adrp     x22, ext_0003
L0362  ldr      x0, [x8]
L0363  ldr      x19, [x19, #0xed0]
L0364  ldr      x22, [x22, #0x758]
L0365  bl       ext_0024
L0366  ldr      x8, [x19]
L0367  mov      x20, x0
L0368  mov      x0, x8
L0369  bl       ext_0009
L0370  ldr      x2, [x22]
L0371  mov      x1, x29
L0372  mov      x3, xzr
L0373  mov      x22, x0
L0374  bl       CSMsgDelegate::.ctor@M19291
L0375  cbz      x20, L0357
L0376  mov      x0, x20
L0377  mov      x1, x21
L0378  mov      x3, x22
L0379  ldp      x29, x30, [sp, #0x60]
L0380  ldp      x20, x19, [sp, #0x50]
L0381  ldp      x22, x21, [sp, #0x40]
L0382  ldp      x24, x23, [sp, #0x30]
L0383  ldp      x26, x25, [sp, #0x20]
L0384  ldp      x28, x27, [sp, #0x10]
L0385  mov      w2, #0x23a6
L0386  mov      w4, #1
L0387  mov      x5, xzr
L0388  add      sp, sp, #0x70
L0389  b        GameClient::SendCSMsg@M19309
L0390  bl       ext_0025

; 6851  C4Game.FaBaoNewNetMgr::FaBaoNewLvUpRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x184]
L0007  ldr      x21, [x21, #0x7b8]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x7b8]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0x998]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0002
L0019  ldr      x0, [x0, #0xe08]
L0020  bl       ext_0003
L0021  mov      w8, #1
L0022  strb     w8, [x23, #0x184]
L0023  ldr      x0, [x22]
L0024  adrp     x22, ext_0004
L0025  ldr      x21, [x21]
L0026  ldr      w8, [x0, #0xe0]
L0027  ldr      x22, [x22, #0x998]
L0028  cbnz     w8, L0030
L0029  bl       ext_0005
L0030  mov      x0, x21
L0031  mov      x1, xzr
L0032  bl       ext_0006
L0033  ldr      x8, [x22]
L0034  mov      x21, x0
L0035  ldr      w9, [x8, #0xe0]
L0036  cbnz     w9, L0039
L0037  mov      x0, x8
L0038  bl       ext_0005
L0039  mov      w0, w20
L0040  mov      x1, x19
L0041  mov      x2, x21
L0042  mov      x3, xzr
L0043  bl       DodUtil::CheckHaveError@M2462
L0044  tbnz     w0, #0, L0063
L0045  cbz      x19, L0067
L0046  ldr      x8, [x19, #0x18]
L0047  cbz      x8, L0067
L0048  ldr      x19, [x8, #0x3a8]
L0049  cbz      x19, L0067
L0050  ldr      x8, [x19, #0x10]
L0051  cbz      x8, L0067
L0052  ldr      w8, [x8, #0x10]
L0053  cbz      w8, L0063
L0054  mov      x0, xzr
L0055  bl       UISys::get_Mgr@M26000
L0056  cbz      x0, L0067
L0057  ldr      x1, [x19, #0x10]
L0058  ldp      x19, x30, [sp, #0x20]
L0059  ldp      x21, x20, [sp, #0x10]
L0060  mov      x2, xzr
L0061  ldp      x23, x22, [sp], #0x30
L0062  b        UIManager::ShowTipMsg@M305
L0063  ldp      x19, x30, [sp, #0x20]
L0064  ldp      x21, x20, [sp, #0x10]
L0065  ldp      x23, x22, [sp], #0x30
L0066  ret
L0067  bl       ext_0007
