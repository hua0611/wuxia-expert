; 101823  BattlePlayRuntimeData::SnapTaskEventData(data)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0008
L0002  ldr      x8, [x0, #0x58]
L0003  cbz      x8, L0008
L0004  ldr      x9, [x1, #0x10]
L0005  str      x9, [x8, #0x10]
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  bl       ext_00011

; 101824  BattlePlayRuntimeData::GetBootyCnt()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa37]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0x418]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xa37]
L0011  ldr      x8, [x19, #0x30]
L0012  cbz      x8, L0015
L0013  ldr      w0, [x8, #0x18]
L0014  b        L0016
L0015  mov      w0, wzr
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret

; 101825  BattlePlayRuntimeData::GetBootyInfo(idx, itemId, itemCnt, itemType, itemParam)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x25, ext_00000
L0005  ldrb     w8, [x25, #0xa38]
L0006  mov      x19, x5
L0007  mov      x20, x4
L0008  mov      x21, x3
L0009  mov      x22, x2
L0010  mov      w23, w1
L0011  mov      x24, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x418]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x7a0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x25, #0xa38]
L0021  mov      w0, wzr
L0022  str      wzr, [x20]
L0023  str      wzr, [x21]
L0024  str      wzr, [x22]
L0025  str      xzr, [x19]
L0026  tbnz     w23, #0x1f, L0050
L0027  ldr      x8, [x24, #0x30]
L0028  cbz      x8, L0050
L0029  ldr      w9, [x8, #0x18]
L0030  cmp      w9, w23
L0031  b.le     L0049
L0032  adrp     x9, ext_00202
L0033  ldr      x9, [x9, #0x7a0]
L0034  mov      x0, x8
L0035  mov      w1, w23
L0036  ldr      x2, [x9]
L0037  bl       ext_00039
L0038  cbz      x0, L0055
L0039  ldr      w8, [x0, #0x24]
L0040  str      w8, [x22]
L0041  ldr      w8, [x0, #0x28]
L0042  str      w8, [x21]
L0043  ldrb     w8, [x0, #0x22]
L0044  str      w8, [x20]
L0045  ldr      x8, [x0, #0x30]
L0046  mov      w0, #1
L0047  str      x8, [x19]
L0048  b        L0050
L0049  mov      w0, wzr
L0050  ldp      x19, x30, [sp, #0x30]
L0051  ldp      x21, x20, [sp, #0x20]
L0052  ldp      x23, x22, [sp, #0x10]
L0053  ldp      x25, x24, [sp], #0x40
L0054  ret
L0055  bl       ext_00011

; 101826  BattlePlayRuntimeData::Snap(player)
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xa39]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0074
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x7a8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x7b0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x7b8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xa50]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0x7c0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0x7c8]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00202
L0031  ldr      x0, [x0, #0x7d0]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00202
L0034  ldr      x0, [x0, #0x7d8]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00202
L0037  ldr      x0, [x0, #0x7e0]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00202
L0040  ldr      x0, [x0, #0x7e8]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00191
L0043  ldr      x0, [x0, #0xd60]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00001
L0046  ldr      x0, [x0, #0xa08]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00191
L0049  ldr      x0, [x0, #0xf60]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00202
L0052  ldr      x0, [x0, #0x7f0]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00191
L0055  ldr      x0, [x0, #0xe00]
L0056  bl       ext_00002
L0057  adrp     x0, ext_00191
L0058  ldr      x0, [x0, #0xe68]
L0059  bl       ext_00002
L0060  adrp     x0, ext_00191
L0061  ldr      x0, [x0, #0xf68]
L0062  bl       ext_00002
L0063  adrp     x0, ext_00191
L0064  ldr      x0, [x0, #0xe08]
L0065  bl       ext_00002
L0066  adrp     x0, ext_00001
L0067  ldr      x0, [x0, #0xa10]
L0068  bl       ext_00002
L0069  adrp     x0, ext_00202
L0070  ldr      x0, [x0, #0x7f8]
L0071  bl       ext_00002
L0072  mov      w8, #1
L0073  strb     w8, [x21, #0xa39]
L0074  cbz      x19, L0577
L0075  ldr      x8, [x19, #0x18]
L0076  str      x8, [x20, #0x10]
L0077  ldr      w8, [x19, #0x20]
L0078  str      w8, [x20, #0x18]
L0079  ldr      w8, [x19, #0xa8]
L0080  str      w8, [x20, #0x1c]
L0081  ldr      w9, [x19, #0xac]
L0082  add      w8, w9, w8
L0083  str      w8, [x20, #0x20]
L0084  ldr      x8, [x19, #0x48]
L0085  cbz      x8, L0577
L0086  ldr      w8, [x8, #0x4c]
L0087  str      w8, [x20, #0x24]
L0088  ldr      x8, [x19, #0x38]
L0089  cbz      x8, L0577
L0090  ldr      w8, [x8, #0x44]
L0091  str      w8, [x20, #0x28]
L0092  ldr      w8, [x19, #0x98]
L0093  str      w8, [x20, #0x2c]
L0094  ldr      x0, [x19, #0x68]
L0095  cbz      x0, L0577
L0096  mov      x1, xzr
L0097  bl       BattlePlayerBootyData::FinalBootyAward
L0098  str      x0, [x20, #0x30]
L0099  ldr      x1, [x19, #0xc8]
L0100  mov      x0, x20
L0101  bl       BattlePlayRuntimeData::SnapTaskEventData
L0102  mov      x0, x19
L0103  mov      x1, xzr
L0104  bl       BattlePlayer::GetHeroList
L0105  ldr      x8, [x20, #0x38]
L0106  cbz      x8, L0577
L0107  ldp      w2, w9, [x8, #0x18]
L0108  add      w9, w9, #1
L0109  cmp      w2, #1
L0110  stp      wzr, w9, [x8, #0x18]
L0111  b.lt     L0116
L0112  ldr      x0, [x8, #0x10]
L0113  mov      w1, wzr
L0114  mov      x3, xzr
L0115  bl       ext_00059
L0116  ldr      x8, [x19, #0x28]
L0117  cbz      x8, L0577
L0118  ldr      x21, [x8, #0x40]
L0119  cbz      x21, L0577
L0120  ldr      w8, [x21, #0x18]
L0121  adrp     x28, ext_00202
L0122  adrp     x29, ext_00202
L0123  ldr      x28, [x28, #0x7a8]
L0124  ldr      x29, [x29, #0x7c8]
L0125  cmp      w8, #1
L0126  b.lt     L0227
L0127  adrp     x26, ext_00191
L0128  ldr      x26, [x26, #0xe68]
L0129  mov      w22, wzr
L0130  ldr      x2, [x26]
L0131  mov      x0, x21
L0132  mov      w1, w22
L0133  bl       ext_00039
L0134  cbz      x0, L0577
L0135  ldr      x8, [x0]
L0136  ldp      x9, x1, [x8, #0x1a8]
L0137  blr      x9
L0138  ldr      x8, [x19, #0x28]
L0139  cbz      x8, L0577
L0140  mov      w25, w0
L0141  mov      x0, x8
L0142  mov      w1, w25
L0143  mov      x2, xzr
L0144  bl       BattleHeroMgr::GetHeroRunData
L0145  ldr      x8, [x28]
L0146  mov      x24, x0
L0147  mov      x0, x8
L0148  bl       ext_00004
L0149  mov      x1, xzr
L0150  mov      x23, x0
L0151  bl       ext_00015
L0152  cbz      x23, L0577
L0153  str      w25, [x23, #0x10]
L0154  ldr      x2, [x26]
L0155  mov      x0, x21
L0156  mov      w1, w22
L0157  bl       ext_00039
L0158  cbz      x0, L0577
L0159  ldr      w8, [x0, #0x290]
L0160  mov      x0, x21
L0161  mov      w1, w22
L0162  str      w8, [x23, #0x14]
L0163  ldr      x2, [x26]
L0164  bl       ext_00039
L0165  cbz      x0, L0577
L0166  ldr      w8, [x0, #0x28c]
L0167  str      w8, [x23, #0x18]
L0168  cbz      x24, L0577
L0169  ldr      w8, [x24, #0x28]
L0170  mov      x0, x21
L0171  mov      w1, w22
L0172  str      w8, [x23, #0x1c]
L0173  ldr      x2, [x26]
L0174  bl       ext_00039
L0175  cbz      x0, L0577
L0176  ldr      w8, [x0, #0x2a0]
L0177  mov      x0, x21
L0178  mov      w1, w22
L0179  str      w8, [x23, #0xa0]
L0180  ldur     q0, [x24, #0x18]
L0181  str      q0, [x23, #0x20]
L0182  ldr      q0, [x24, #0x30]
L0183  str      q0, [x23, #0x30]
L0184  ldr      q0, [x24, #0x40]
L0185  str      q0, [x23, #0x40]
L0186  ldr      w8, [x24, #0x50]
L0187  str      w8, [x23, #0x50]
L0188  ldur     q0, [x24, #0x58]
L0189  stur     q0, [x23, #0x58]
L0190  ldur     q0, [x24, #0x68]
L0191  stur     q0, [x23, #0x68]
L0192  ldur     q0, [x24, #0x78]
L0193  stur     q0, [x23, #0x78]
L0194  ldr      x2, [x26]
L0195  bl       ext_00039
L0196  cbz      x0, L0577
L0197  ldr      w8, [x0, #0x2a4]
L0198  str      w8, [x23, #0x88]
L0199  ldr      q0, [x24, #0x90]
L0200  str      q0, [x23, #0x90]
L0201  ldr      x0, [x20, #0x38]
L0202  cbz      x0, L0577
L0203  ldr      w10, [x0, #0x1c]
L0204  ldr      x8, [x0, #0x10]
L0205  ldr      x9, [x29]
L0206  add      w10, w10, #1
L0207  str      w10, [x0, #0x1c]
L0208  cbz      x8, L0577
L0209  ldrsw    x10, [x0, #0x18]
L0210  ldr      w11, [x8, #0x18]
L0211  cmp      w10, w11
L0212  b.hs     L0218
L0213  add      w9, w10, #1
L0214  add      x8, x8, x10, lsl #3
L0215  str      w9, [x0, #0x18]
L0216  str      x23, [x8, #0x20]
L0217  b        L0223
L0218  ldr      x8, [x9, #0x20]
L0219  mov      x1, x23
L0220  ldr      x8, [x8, #0xc0]
L0221  ldr      x2, [x8, #0x70]
L0222  bl       ext_00075
L0223  ldr      w8, [x21, #0x18]
L0224  add      w22, w22, #1
L0225  cmp      w22, w8
L0226  b.lt     L0130
L0227  ldr      x8, [x19, #0xd8]
L0228  cbz      x8, L0577
L0229  ldr      x21, [x8, #0x48]
L0230  cbz      x21, L0577
L0231  ldr      w8, [x21, #0x18]
L0232  cmp      w8, #1
L0233  b.lt     L0303
L0234  adrp     x27, ext_00191
L0235  ldr      x27, [x27, #0xe08]
L0236  mov      w22, wzr
L0237  ldr      x2, [x27]
L0238  mov      x0, x21
L0239  mov      w1, w22
L0240  bl       ext_00039
L0241  cbz      x0, L0577
L0242  mov      x24, x0
L0243  ldr      x0, [x19, #0x28]
L0244  cbz      x0, L0577
L0245  ldr      w1, [x24, #0x10]
L0246  mov      x2, xzr
L0247  bl       BattleHeroMgr::HaveHeroEntity
L0248  tbnz     w0, #0, L0299
L0249  ldr      x0, [x28]
L0250  bl       ext_00004
L0251  mov      x1, xzr
L0252  mov      x23, x0
L0253  bl       ext_00015
L0254  cbz      x23, L0577
L0255  ldr      x8, [x24, #0x10]
L0256  str      x8, [x23, #0x10]
L0257  adrp     x8, ext_00001
L0258  ldr      x8, [x8, #0xa50]
L0259  ldp      x26, x25, [x24, #0x30]
L0260  ldr      x0, [x8]
L0261  ldr      w8, [x0, #0xe0]
L0262  cbnz     w8, L0264
L0263  bl       ext_00016
L0264  mov      x0, x26
L0265  mov      x1, x25
L0266  mov      x2, xzr
L0267  bl       Int128::op_Explicit
L0268  mov      x1, xzr
L0269  bl       Int128::op_Implicit
L0270  stp      x0, x1, [x23, #0x30]
L0271  ldp      x0, x1, [x24, #0x90]
L0272  mov      x2, xzr
L0273  bl       Int128::op_Explicit
L0274  mov      x1, xzr
L0275  bl       Int128::op_Implicit
L0276  stp      x0, x1, [x23, #0x90]
L0277  ldr      x0, [x20, #0x38]
L0278  cbz      x0, L0577
L0279  ldr      w10, [x0, #0x1c]
L0280  ldr      x8, [x0, #0x10]
L0281  ldr      x9, [x29]
L0282  add      w10, w10, #1
L0283  str      w10, [x0, #0x1c]
L0284  cbz      x8, L0577
L0285  ldrsw    x10, [x0, #0x18]
L0286  ldr      w11, [x8, #0x18]
L0287  cmp      w10, w11
L0288  b.hs     L0294
L0289  add      w9, w10, #1
L0290  add      x8, x8, x10, lsl #3
L0291  str      w9, [x0, #0x18]
L0292  str      x23, [x8, #0x20]
L0293  b        L0299
L0294  ldr      x8, [x9, #0x20]
L0295  mov      x1, x23
L0296  ldr      x8, [x8, #0xc0]
L0297  ldr      x2, [x8, #0x70]
L0298  bl       ext_00075
L0299  ldr      w8, [x21, #0x18]
L0300  add      w22, w22, #1
L0301  cmp      w22, w8
L0302  b.lt     L0237
L0303  ldr      x8, [x20, #0x40]
L0304  cbz      x8, L0577
L0305  ldp      w2, w9, [x8, #0x18]
L0306  add      w9, w9, #1
L0307  cmp      w2, #1
L0308  stp      wzr, w9, [x8, #0x18]
L0309  b.lt     L0314
L0310  ldr      x0, [x8, #0x10]
L0311  mov      w1, wzr
L0312  mov      x3, xzr
L0313  bl       ext_00059
L0314  ldr      x8, [x19, #0x30]
L0315  cbz      x8, L0577
L0316  ldr      x21, [x8, #0x30]
L0317  cbz      x21, L0577
L0318  ldr      w8, [x21, #0x18]
L0319  adrp     x26, ext_00202
L0320  adrp     x28, ext_00202
L0321  ldr      x26, [x26, #0x7b0]
L0322  ldr      x28, [x28, #0x7d0]
L0323  cmp      w8, #1
L0324  b.lt     L0397
L0325  adrp     x27, ext_00001
L0326  ldr      x27, [x27, #0xa10]
L0327  mov      w22, wzr
L0328  mov      w29, #1
L0329  ldr      x2, [x27]
L0330  mov      x0, x21
L0331  mov      w1, w22
L0332  bl       ext_00039
L0333  cbz      x0, L0577
L0334  ldr      x8, [x0]
L0335  ldp      x9, x1, [x8, #0x1a8]
L0336  blr      x9
L0337  ldr      x8, [x19, #0x30]
L0338  cbz      x8, L0577
L0339  mov      w25, w0
L0340  mov      x0, x8
L0341  mov      w1, w25
L0342  bl       BattleWarPartnerMgr::GetWarPartnerRunData
L0343  cbz      x0, L0393
L0344  mov      x24, x0
L0345  ldr      x0, [x26]
L0346  bl       ext_00004
L0347  mov      x1, xzr
L0348  mov      x23, x0
L0349  bl       ext_00015
L0350  cbz      x23, L0577
L0351  strb     w29, [x23, #0x10]
L0352  str      w25, [x23, #0x14]
L0353  ldur     q0, [x24, #0x18]
L0354  stur     q0, [x23, #0x18]
L0355  ldur     q0, [x24, #0x28]
L0356  stur     q0, [x23, #0x28]
L0357  ldr      w8, [x24, #0x38]
L0358  str      w8, [x23, #0x38]
L0359  ldr      q0, [x24, #0x40]
L0360  str      q0, [x23, #0x40]
L0361  ldr      q0, [x24, #0x50]
L0362  str      q0, [x23, #0x50]
L0363  ldr      w8, [x24, #0x60]
L0364  str      w8, [x23, #0x60]
L0365  ldur     q0, [x24, #0x68]
L0366  stur     q0, [x23, #0x68]
L0367  ldur     q0, [x24, #0x78]
L0368  stur     q0, [x23, #0x78]
L0369  ldur     q0, [x24, #0x88]
L0370  stur     q0, [x23, #0x88]
L0371  ldr      x0, [x20, #0x40]
L0372  cbz      x0, L0577
L0373  ldr      w10, [x0, #0x1c]
L0374  ldr      x8, [x0, #0x10]
L0375  ldr      x9, [x28]
L0376  add      w10, w10, #1
L0377  str      w10, [x0, #0x1c]
L0378  cbz      x8, L0577
L0379  ldrsw    x10, [x0, #0x18]
L0380  ldr      w11, [x8, #0x18]
L0381  cmp      w10, w11
L0382  b.hs     L0388
L0383  add      w9, w10, #1
L0384  add      x8, x8, x10, lsl #3
L0385  str      w9, [x0, #0x18]
L0386  str      x23, [x8, #0x20]
L0387  b        L0393
L0388  ldr      x8, [x9, #0x20]
L0389  mov      x1, x23
L0390  ldr      x8, [x8, #0xc0]
L0391  ldr      x2, [x8, #0x70]
L0392  bl       ext_00075
L0393  ldr      w8, [x21, #0x18]
L0394  add      w22, w22, #1
L0395  cmp      w22, w8
L0396  b.lt     L0329
L0397  ldr      x8, [x19, #0x30]
L0398  cbz      x8, L0577
L0399  adrp     x29, ext_00001
L0400  ldr      x21, [x8, #0x38]
L0401  ldr      x29, [x29, #0xa50]
L0402  cbz      x21, L0577
L0403  ldr      w8, [x21, #0x18]
L0404  cmp      w8, #1
L0405  b.lt     L0467
L0406  adrp     x25, ext_00191
L0407  ldr      x25, [x25, #0xf68]
L0408  mov      w22, wzr
L0409  mov      w27, #1
L0410  ldr      x2, [x25]
L0411  mov      x0, x21
L0412  mov      w1, w22
L0413  bl       ext_00039
L0414  ldr      x8, [x26]
L0415  mov      x24, x0
L0416  mov      x0, x8
L0417  bl       ext_00004
L0418  mov      x1, xzr
L0419  mov      x23, x0
L0420  bl       ext_00015
L0421  cbz      x23, L0577
L0422  strb     w27, [x23, #0x10]
L0423  cbz      x24, L0577
L0424  ldr      w8, [x24, #0x10]
L0425  str      w8, [x23, #0x14]
L0426  ldr      x0, [x29]
L0427  ldr      w8, [x0, #0xe0]
L0428  cbnz     w8, L0430
L0429  bl       ext_00016
L0430  mov      w0, wzr
L0431  mov      x1, xzr
L0432  bl       Int128::op_Implicit
L0433  stp      x0, x1, [x23, #0x18]
L0434  ldr      x0, [x19, #0x30]
L0435  cbz      x0, L0577
L0436  ldr      w1, [x24, #0x10]
L0437  bl       BattleWarPartnerMgr::GetWarPartnerRunData
L0438  cbz      x0, L0441
L0439  ldur     q0, [x0, #0x28]
L0440  stur     q0, [x23, #0x28]
L0441  ldr      x0, [x20, #0x40]
L0442  cbz      x0, L0577
L0443  ldr      w10, [x0, #0x1c]
L0444  ldr      x8, [x0, #0x10]
L0445  ldr      x9, [x28]
L0446  add      w10, w10, #1
L0447  str      w10, [x0, #0x1c]
L0448  cbz      x8, L0577
L0449  ldrsw    x10, [x0, #0x18]
L0450  ldr      w11, [x8, #0x18]
L0451  cmp      w10, w11
L0452  b.hs     L0458
L0453  add      w9, w10, #1
L0454  add      x8, x8, x10, lsl #3
L0455  str      w9, [x0, #0x18]
L0456  str      x23, [x8, #0x20]
L0457  b        L0463
L0458  ldr      x8, [x9, #0x20]
L0459  mov      x1, x23
L0460  ldr      x8, [x8, #0xc0]
L0461  ldr      x2, [x8, #0x70]
L0462  bl       ext_00075
L0463  ldr      w8, [x21, #0x18]
L0464  add      w22, w22, #1
L0465  cmp      w22, w8
L0466  b.lt     L0410
L0467  ldr      x8, [x20, #0x48]
L0468  cbz      x8, L0577
L0469  ldp      w2, w9, [x8, #0x18]
L0470  add      w9, w9, #1
L0471  cmp      w2, #1
L0472  stp      wzr, w9, [x8, #0x18]
L0473  b.lt     L0478
L0474  ldr      x0, [x8, #0x10]
L0475  mov      w1, wzr
L0476  mov      x3, xzr
L0477  bl       ext_00059
L0478  ldr      x8, [x19, #0x38]
L0479  cbz      x8, L0577
L0480  ldr      x21, [x8, #0x20]
L0481  cbz      x21, L0577
L0482  ldr      w8, [x21, #0x18]
L0483  cmp      w8, #1
L0484  b.lt     L0540
L0485  adrp     x25, ext_00202
L0486  adrp     x26, ext_00202
L0487  adrp     x27, ext_00202
L0488  ldr      x25, [x25, #0x7f8]
L0489  ldr      x26, [x26, #0x7b8]
L0490  ldr      x27, [x27, #0x7c0]
L0491  mov      w22, wzr
L0492  ldr      x2, [x25]
L0493  mov      x0, x21
L0494  mov      w1, w22
L0495  bl       ext_00039
L0496  cbz      x0, L0577
L0497  ldr      x8, [x19, #0x38]
L0498  cbz      x8, L0577
L0499  ldr      w1, [x0, #0x10]
L0500  mov      x0, x8
L0501  bl       BattleWarSoulMgr::GetWarSoulRunData
L0502  cbz      x0, L0536
L0503  mov      x24, x0
L0504  ldr      x0, [x26]
L0505  bl       ext_00004
L0506  mov      x1, xzr
L0507  mov      x23, x0
L0508  bl       ext_00015
L0509  cbz      x23, L0577
L0510  ldr      w8, [x24, #0x10]
L0511  str      w8, [x23, #0x10]
L0512  ldur     q0, [x24, #0x18]
L0513  stur     q0, [x23, #0x18]
L0514  ldr      x0, [x20, #0x48]
L0515  cbz      x0, L0577
L0516  ldr      w10, [x0, #0x1c]
L0517  ldr      x8, [x0, #0x10]
L0518  ldr      x9, [x27]
L0519  add      w10, w10, #1
L0520  str      w10, [x0, #0x1c]
L0521  cbz      x8, L0577
L0522  ldrsw    x10, [x0, #0x18]
L0523  ldr      w11, [x8, #0x18]
L0524  cmp      w10, w11
L0525  b.hs     L0531
L0526  add      w9, w10, #1
L0527  add      x8, x8, x10, lsl #3
L0528  str      w9, [x0, #0x18]
L0529  str      x23, [x8, #0x20]
L0530  b        L0536
L0531  ldr      x8, [x9, #0x20]
L0532  mov      x1, x23
L0533  ldr      x8, [x8, #0xc0]
L0534  ldr      x2, [x8, #0x70]
L0535  bl       ext_00075
L0536  ldr      w8, [x21, #0x18]
L0537  add      w22, w22, #1
L0538  cmp      w22, w8
L0539  b.lt     L0492
L0540  ldr      x0, [x19, #0x40]
L0541  cbz      x0, L0577
L0542  ldr      x8, [x0, #0x28]
L0543  cbz      x8, L0577
L0544  ldr      w1, [x8, #0x10]
L0545  mov      x2, xzr
L0546  bl       BattleDoorMgr::GetDoorRunData
L0547  cbz      x0, L0566
L0548  ldr      x8, [x20, #0x60]
L0549  cbz      x8, L0577
L0550  ldr      w9, [x0, #0x10]
L0551  str      w9, [x8, #0x10]
L0552  ldur     q0, [x0, #0x28]
L0553  stur     q0, [x8, #0x28]
L0554  ldr      x8, [x20, #0x60]
L0555  ldur     q0, [x0, #0x18]
L0556  str      q0, [sp, #0x10]
L0557  cbz      x8, L0577
L0558  ldr      q0, [sp, #0x10]
L0559  stur     q0, [x8, #0x18]
L0560  ldr      x8, [x20, #0x60]
L0561  ldur     q0, [x0, #0x38]
L0562  str      q0, [sp]
L0563  cbz      x8, L0577
L0564  ldr      q0, [sp]
L0565  stur     q0, [x8, #0x38]
L0566  ldr      x1, [x20, #0x50]
L0567  mov      x0, x19
L0568  ldp      x29, x30, [sp, #0x70]
L0569  ldp      x20, x19, [sp, #0x60]
L0570  ldp      x22, x21, [sp, #0x50]
L0571  ldp      x24, x23, [sp, #0x40]
L0572  ldp      x26, x25, [sp, #0x30]
L0573  ldp      x28, x27, [sp, #0x20]
L0574  mov      x2, xzr
L0575  add      sp, sp, #0x80
L0576  b        BattlePlayer::GetAllSelectSkillId
L0577  bl       ext_00011

; 101827  BattlePlayRuntimeData::.ctor()
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x29, ext_00000
L0007  adrp     x21, ext_00202
L0008  adrp     x20, ext_00202
L0009  adrp     x28, ext_00202
L0010  adrp     x27, ext_00202
L0011  adrp     x26, ext_00202
L0012  adrp     x25, ext_00202
L0013  adrp     x24, ext_00202
L0014  adrp     x23, ext_00202
L0015  adrp     x22, ext_00202
L0016  ldr      x21, [x21, #0x810]
L0017  ldr      x20, [x20, #0x818]
L0018  ldr      x28, [x28, #0x218]
L0019  ldr      x27, [x27, #0x1c8]
L0020  ldr      x26, [x26, #0x1a0]
L0021  ldrb     w8, [x29, #0xa3a]
L0022  ldr      x25, [x25, #0x1d8]
L0023  ldr      x24, [x24, #0x248]
L0024  ldr      x23, [x23, #0x200]
L0025  ldr      x22, [x22, #0x250]
L0026  mov      x19, x0
L0027  tbnz     w8, #0, L0060
L0028  adrp     x0, ext_00191
L0029  ldr      x0, [x0, #0xc48]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00202
L0032  ldr      x0, [x0, #0x1c8]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00202
L0035  ldr      x0, [x0, #0x1d8]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00202
L0038  ldr      x0, [x0, #0x818]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00202
L0041  ldr      x0, [x0, #0x200]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00202
L0044  ldr      x0, [x0, #0x218]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00202
L0047  ldr      x0, [x0, #0x810]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00202
L0050  ldr      x0, [x0, #0x1a0]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00202
L0053  ldr      x0, [x0, #0x248]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00202
L0056  ldr      x0, [x0, #0x250]
L0057  bl       ext_00002
L0058  mov      w8, #1
L0059  strb     w8, [x29, #0xa3a]
L0060  ldr      x0, [x21]
L0061  bl       ext_00004
L0062  ldr      x1, [x20]
L0063  mov      x20, x0
L0064  bl       ext_00055
L0065  str      x20, [x19, #0x38]
L0066  ldr      x0, [x28]
L0067  bl       ext_00004
L0068  ldr      x2, [x27]
L0069  mov      w1, #2
L0070  mov      x20, x0
L0071  bl       ext_00073
L0072  str      x20, [x19, #0x40]
L0073  ldr      x0, [x26]
L0074  bl       ext_00004
L0075  ldr      x1, [x25]
L0076  mov      x20, x0
L0077  bl       ext_00055
L0078  str      x20, [x19, #0x48]
L0079  ldr      x0, [x24]
L0080  bl       ext_00004
L0081  ldr      x1, [x23]
L0082  mov      x20, x0
L0083  bl       ext_00055
L0084  str      x20, [x19, #0x50]
L0085  ldr      x0, [x22]
L0086  bl       ext_00004
L0087  mov      x1, xzr
L0088  mov      x20, x0
L0089  bl       TaskEventData::.ctor
L0090  str      x20, [x19, #0x58]
L0091  adrp     x8, ext_00191
L0092  ldr      x8, [x8, #0xc48]
L0093  ldr      x0, [x8]
L0094  bl       ext_00004
L0095  mov      x20, x0
L0096  bl       BattleDoorRunData::.ctor
L0097  str      x20, [x19, #0x60]
L0098  mov      x0, x19
L0099  ldp      x29, x30, [sp, #0x50]
L0100  ldp      x20, x19, [sp, #0x40]
L0101  ldp      x22, x21, [sp, #0x30]
L0102  ldp      x24, x23, [sp, #0x20]
L0103  ldp      x26, x25, [sp, #0x10]
L0104  mov      x1, xzr
L0105  ldp      x28, x27, [sp], #0x60
L0106  b        ext_00015
