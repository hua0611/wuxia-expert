; 101756  RandomSkillCtrl::get_CacheRandomSikillDataDic()
L0000  ldr      x0, [x0, #0x20]
L0001  ret

; 101757  RandomSkillCtrl::get_SkillRandomLibrary()
L0000  ldr      x0, [x0, #0x40]
L0001  ret

; 101758  RandomSkillCtrl::get_PreSkillRandomLibrary()
L0000  ldr      x0, [x0, #0x48]
L0001  ret

; 101759  RandomSkillCtrl::get_SkillRandomSelectType()
L0000  ldr      w0, [x0, #0x9c]
L0001  ret

; 101760  RandomSkillCtrl::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x10]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        BattlePlayer::get_Context
L0006  bl       ext_00011

; 101761  RandomSkillCtrl::get_RandomLibID()
L0000  ldr      w0, [x0, #0x1c]
L0001  ret

; 101762  RandomSkillCtrl::GetCanDirectSkillProfessionIDLst()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xa0f]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0028
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x558]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x588]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xea8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xdd0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00023
L0024  ldr      x0, [x0, #0x580]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x20, #0xa0f]
L0028  ldr      x8, [x19, #0x10]
L0029  cbz      x8, L0115
L0030  ldr      x8, [x8, #0xd8]
L0031  cbz      x8, L0115
L0032  ldr      x19, [x8, #0xc8]
L0033  cbz      x19, L0115
L0034  ldr      w8, [x19, #0x18]
L0035  cmp      w8, #1
L0036  b.lt     L0108
L0037  adrp     x25, ext_00191
L0038  adrp     x24, ext_00001
L0039  adrp     x23, ext_00023
L0040  adrp     x21, ext_00023
L0041  adrp     x22, ext_00023
L0042  ldr      x25, [x25, #0xdd0]
L0043  ldr      x24, [x24, #0x698]
L0044  ldr      x23, [x23, #0x580]
L0045  ldr      x21, [x21, #0x588]
L0046  ldr      x22, [x22, #0x558]
L0047  mov      w20, wzr
L0048  ldr      x2, [x25]
L0049  mov      x0, x19
L0050  mov      w1, w20
L0051  bl       ext_00039
L0052  cbz      x0, L0115
L0053  ldrh     w8, [x0, #0x10]
L0054  cmp      w8, #0x3d
L0055  b.eq     L0061
L0056  ldr      w8, [x19, #0x18]
L0057  add      w20, w20, #1
L0058  cmp      w20, w8
L0059  b.lt     L0048
L0060  b        L0108
L0061  ldr      x8, [x24]
L0062  add      x19, x0, #0x18
L0063  ldr      w9, [x8, #0xe0]
L0064  cbnz     w9, L0067
L0065  mov      x0, x8
L0066  bl       ext_00016
L0067  mov      x0, x19
L0068  mov      x1, xzr
L0069  bl       FP::AsInt
L0070  cbz      w0, L0108
L0071  mov      w20, w0
L0072  ldr      x0, [x23]
L0073  bl       ext_00004
L0074  ldr      x1, [x21]
L0075  mov      x19, x0
L0076  bl       ext_00095
L0077  mov      w23, #1
L0078  mov      w21, #1
L0079  tst      w20, w23, lsl #1
L0080  b.eq     L0103
L0081  cbz      x19, L0115
L0082  ldr      w10, [x19, #0x1c]
L0083  ldr      x8, [x19, #0x10]
L0084  ldr      x9, [x22]
L0085  add      w10, w10, #1
L0086  str      w10, [x19, #0x1c]
L0087  cbz      x8, L0115
L0088  ldrsw    x10, [x19, #0x18]
L0089  ldr      w11, [x8, #0x18]
L0090  cmp      w10, w11
L0091  b.hs     L0097
L0092  add      w9, w10, #1
L0093  add      x8, x8, x10, lsl #2
L0094  str      w9, [x19, #0x18]
L0095  str      w21, [x8, #0x20]
L0096  b        L0103
L0097  ldr      x8, [x9, #0x20]
L0098  mov      x0, x19
L0099  mov      w1, w21
L0100  ldr      x8, [x8, #0xc0]
L0101  ldr      x2, [x8, #0x70]
L0102  bl       ext_00088
L0103  add      w21, w21, #1
L0104  cmp      w21, #6
L0105  lsl      w23, w23, #1
L0106  b.ne     L0079
L0107  b        L0109
L0108  mov      x19, xzr
L0109  mov      x0, x19
L0110  ldp      x19, x30, [sp, #0x30]
L0111  ldp      x21, x20, [sp, #0x20]
L0112  ldp      x23, x22, [sp, #0x10]
L0113  ldp      x25, x24, [sp], #0x40
L0114  ret
L0115  bl       ext_00011

; 101763  RandomSkillCtrl::.ctor(ownPlayer)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x28, ext_00000
L0008  adrp     x29, ext_00202
L0009  adrp     x21, ext_00202
L0010  adrp     x23, ext_00001
L0011  adrp     x22, ext_00001
L0012  adrp     x25, ext_00137
L0013  adrp     x24, ext_00137
L0014  adrp     x27, ext_00202
L0015  adrp     x26, ext_00202
L0016  ldr      x29, [x29, #0x608]
L0017  ldr      x21, [x21, #0x610]
L0018  ldr      x23, [x23, #0xa70]
L0019  ldr      x22, [x22, #0xe28]
L0020  ldr      x25, [x25, #0xc10]
L0021  ldr      x24, [x24, #0xc18]
L0022  ldrb     w8, [x28, #0xa10]
L0023  ldr      x27, [x27, #0x2c0]
L0024  ldr      x26, [x26, #0x2c8]
L0025  mov      x20, x1
L0026  mov      x19, x0
L0027  tbnz     w8, #0, L0114
L0028  adrp     x0, ext_00202
L0029  ldr      x0, [x0, #0x428]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00202
L0032  ldr      x0, [x0, #0x618]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00202
L0035  ldr      x0, [x0, #0x620]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00202
L0038  ldr      x0, [x0, #0x430]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00202
L0041  ldr      x0, [x0, #0x610]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00202
L0044  ldr      x0, [x0, #0x2c8]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00202
L0047  ldr      x0, [x0, #0x2c0]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00202
L0050  ldr      x0, [x0, #0x608]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00191
L0053  ldr      x0, [x0, #0xf80]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00001
L0056  ldr      x0, [x0, #0xa58]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00137
L0059  ldr      x0, [x0, #0xc28]
L0060  bl       ext_00002
L0061  adrp     x0, ext_00202
L0062  ldr      x0, [x0, #0x628]
L0063  bl       ext_00002
L0064  adrp     x0, ext_00137
L0065  ldr      x0, [x0, #0xc40]
L0066  bl       ext_00002
L0067  adrp     x0, ext_00202
L0068  ldr      x0, [x0, #0x630]
L0069  bl       ext_00002
L0070  adrp     x0, ext_00017
L0071  ldr      x0, [x0, #0x540]
L0072  bl       ext_00002
L0073  adrp     x0, ext_00202
L0074  ldr      x0, [x0, #0x458]
L0075  bl       ext_00002
L0076  adrp     x0, ext_00137
L0077  ldr      x0, [x0, #0xc18]
L0078  bl       ext_00002
L0079  adrp     x0, ext_00001
L0080  ldr      x0, [x0, #0xe28]
L0081  bl       ext_00002
L0082  adrp     x0, ext_00202
L0083  ldr      x0, [x0, #0x638]
L0084  bl       ext_00002
L0085  adrp     x0, ext_00202
L0086  ldr      x0, [x0, #0x200]
L0087  bl       ext_00002
L0088  adrp     x0, ext_00202
L0089  ldr      x0, [x0, #0xb8]
L0090  bl       ext_00002
L0091  adrp     x0, ext_00001
L0092  ldr      x0, [x0, #0xa80]
L0093  bl       ext_00002
L0094  adrp     x0, ext_00202
L0095  ldr      x0, [x0, #0xc0]
L0096  bl       ext_00002
L0097  adrp     x0, ext_00001
L0098  ldr      x0, [x0, #0xa88]
L0099  bl       ext_00002
L0100  adrp     x0, ext_00001
L0101  ldr      x0, [x0, #0xa70]
L0102  bl       ext_00002
L0103  adrp     x0, ext_00137
L0104  ldr      x0, [x0, #0xc10]
L0105  bl       ext_00002
L0106  adrp     x0, ext_00202
L0107  ldr      x0, [x0, #0x248]
L0108  bl       ext_00002
L0109  adrp     x0, ext_00202
L0110  ldr      x0, [x0, #0x640]
L0111  bl       ext_00002
L0112  mov      w8, #1
L0113  strb     w8, [x28, #0xa10]
L0114  ldr      x0, [x29]
L0115  bl       ext_00004
L0116  ldr      x1, [x21]
L0117  mov      x21, x0
L0118  bl       ext_00027
L0119  str      x21, [x19, #0x20]
L0120  ldr      x0, [x23]
L0121  bl       ext_00004
L0122  ldr      x1, [x22]
L0123  mov      x21, x0
L0124  bl       ext_00107
L0125  str      x21, [x19, #0x28]
L0126  ldr      x0, [x25]
L0127  bl       ext_00004
L0128  ldr      x1, [x24]
L0129  mov      x21, x0
L0130  bl       ext_00055
L0131  str      x21, [x19, #0x30]
L0132  ldr      x0, [x25]
L0133  bl       ext_00004
L0134  ldr      x1, [x24]
L0135  mov      x21, x0
L0136  bl       ext_00055
L0137  str      x21, [x19, #0x38]
L0138  ldr      x0, [x25]
L0139  bl       ext_00004
L0140  ldr      x1, [x24]
L0141  mov      x21, x0
L0142  bl       ext_00055
L0143  str      x21, [x19, #0x40]
L0144  ldr      x0, [x25]
L0145  bl       ext_00004
L0146  ldr      x1, [x24]
L0147  mov      x21, x0
L0148  bl       ext_00055
L0149  str      x21, [x19, #0x48]
L0150  ldr      x0, [x25]
L0151  bl       ext_00004
L0152  ldr      x1, [x24]
L0153  mov      x21, x0
L0154  bl       ext_00055
L0155  str      x21, [x19, #0x50]
L0156  ldr      x0, [x25]
L0157  bl       ext_00004
L0158  ldr      x1, [x24]
L0159  mov      x21, x0
L0160  bl       ext_00055
L0161  str      x21, [x19, #0x58]
L0162  ldr      x0, [x25]
L0163  bl       ext_00004
L0164  ldr      x1, [x24]
L0165  mov      x21, x0
L0166  bl       ext_00055
L0167  str      x21, [x19, #0x60]
L0168  ldr      x0, [x25]
L0169  bl       ext_00004
L0170  ldr      x1, [x24]
L0171  mov      x21, x0
L0172  bl       ext_00055
L0173  str      x21, [x19, #0x68]
L0174  ldr      x0, [x25]
L0175  bl       ext_00004
L0176  ldr      x1, [x24]
L0177  mov      x21, x0
L0178  bl       ext_00055
L0179  str      x21, [x19, #0x70]
L0180  ldr      x0, [x25]
L0181  bl       ext_00004
L0182  ldr      x1, [x24]
L0183  mov      x21, x0
L0184  bl       ext_00055
L0185  str      x21, [x19, #0x78]
L0186  ldr      x0, [x25]
L0187  bl       ext_00004
L0188  ldr      x1, [x24]
L0189  mov      x21, x0
L0190  bl       ext_00055
L0191  str      x21, [x19, #0x80]
L0192  adrp     x8, ext_00202
L0193  ldr      x8, [x8, #0x248]
L0194  ldr      x0, [x8]
L0195  bl       ext_00004
L0196  adrp     x8, ext_00202
L0197  ldr      x8, [x8, #0x200]
L0198  mov      x21, x0
L0199  ldr      x1, [x8]
L0200  bl       ext_00055
L0201  str      x21, [x19, #0x88]
L0202  ldr      x0, [x23]
L0203  bl       ext_00004
L0204  ldr      x1, [x22]
L0205  mov      x21, x0
L0206  bl       ext_00107
L0207  adrp     x8, ext_00160
L0208  ldr      d0, [x8, #0xcd8]
L0209  mov      w8, #1
L0210  str      x21, [x19, #0x90]
L0211  strb     w8, [x19, #0x98]
L0212  stur     d0, [x19, #0x9c]
L0213  ldr      x0, [x27]
L0214  bl       ext_00004
L0215  ldr      x1, [x26]
L0216  mov      x21, x0
L0217  bl       ext_00235
L0218  str      x21, [x19, #0xa8]
L0219  ldr      x0, [x27]
L0220  bl       ext_00004
L0221  ldr      x1, [x26]
L0222  mov      x21, x0
L0223  bl       ext_00235
L0224  str      x21, [x19, #0xb0]
L0225  ldr      x0, [x23]
L0226  bl       ext_00004
L0227  ldr      x1, [x22]
L0228  mov      x21, x0
L0229  bl       ext_00107
L0230  str      x21, [x19, #0xb8]
L0231  adrp     x8, ext_00202
L0232  ldr      x8, [x8, #0x640]
L0233  ldr      x0, [x8]
L0234  bl       ext_00004
L0235  adrp     x8, ext_00202
L0236  ldr      x8, [x8, #0x638]
L0237  mov      x21, x0
L0238  ldr      x1, [x8]
L0239  bl       ext_00055
L0240  mov      x0, x19
L0241  mov      x1, xzr
L0242  str      x21, [x19, #0xc0]
L0243  bl       ext_00015
L0244  str      x20, [x19, #0x10]
L0245  cbz      x20, L0672
L0246  mov      x0, x20
L0247  mov      x1, xzr
L0248  bl       BattlePlayer::get_Context
L0249  cbz      x0, L0672
L0250  ldr      x8, [x0, #0x78]
L0251  cbz      x8, L0672
L0252  ldr      x8, [x8, #0x60]
L0253  cbz      x8, L0672
L0254  ldr      w9, [x8, #0x6c]
L0255  ldr      x8, [x19, #0x50]
L0256  str      w9, [x19, #0x1c]
L0257  cbz      x8, L0672
L0258  ldp      w2, w9, [x8, #0x18]
L0259  add      w9, w9, #1
L0260  cmp      w2, #1
L0261  stp      wzr, w9, [x8, #0x18]
L0262  b.lt     L0267
L0263  ldr      x0, [x8, #0x10]
L0264  mov      w1, wzr
L0265  mov      x3, xzr
L0266  bl       ext_00059
L0267  ldr      x8, [x19, #0x58]
L0268  cbz      x8, L0672
L0269  ldp      w2, w9, [x8, #0x18]
L0270  add      w9, w9, #1
L0271  cmp      w2, #1
L0272  stp      wzr, w9, [x8, #0x18]
L0273  b.lt     L0278
L0274  ldr      x0, [x8, #0x10]
L0275  mov      w1, wzr
L0276  mov      x3, xzr
L0277  bl       ext_00059
L0278  ldr      x8, [x19, #0x60]
L0279  cbz      x8, L0672
L0280  ldp      w2, w9, [x8, #0x18]
L0281  add      w9, w9, #1
L0282  cmp      w2, #1
L0283  stp      wzr, w9, [x8, #0x18]
L0284  b.lt     L0289
L0285  ldr      x0, [x8, #0x10]
L0286  mov      w1, wzr
L0287  mov      x3, xzr
L0288  bl       ext_00059
L0289  ldr      x8, [x19, #0x68]
L0290  cbz      x8, L0672
L0291  ldp      w2, w9, [x8, #0x18]
L0292  add      w9, w9, #1
L0293  cmp      w2, #1
L0294  stp      wzr, w9, [x8, #0x18]
L0295  b.lt     L0300
L0296  ldr      x0, [x8, #0x10]
L0297  mov      w1, wzr
L0298  mov      x3, xzr
L0299  bl       ext_00059
L0300  ldr      x0, [x19, #0x20]
L0301  cbz      x0, L0672
L0302  adrp     x8, ext_00202
L0303  ldr      x8, [x8, #0x618]
L0304  ldr      x1, [x8]
L0305  bl       ext_00031
L0306  ldr      x0, [x19, #0xa8]
L0307  cbz      x0, L0672
L0308  adrp     x20, ext_00202
L0309  ldr      x20, [x20, #0x620]
L0310  ldr      x1, [x20]
L0311  bl       ext_00287
L0312  ldr      x0, [x19, #0xb0]
L0313  cbz      x0, L0672
L0314  ldr      x1, [x20]
L0315  bl       ext_00287
L0316  ldr      x8, [x19, #0xb8]
L0317  cbz      x8, L0672
L0318  ldr      w9, [x8, #0x1c]
L0319  add      w9, w9, #1
L0320  stp      wzr, w9, [x8, #0x18]
L0321  ldr      x8, [x19, #0xc0]
L0322  cbz      x8, L0672
L0323  ldp      w2, w9, [x8, #0x18]
L0324  add      w9, w9, #1
L0325  cmp      w2, #1
L0326  stp      wzr, w9, [x8, #0x18]
L0327  b.lt     L0332
L0328  ldr      x0, [x8, #0x10]
L0329  mov      w1, wzr
L0330  mov      x3, xzr
L0331  bl       ext_00059
L0332  mov      x0, x19
L0333  bl       RandomSkillCtrl::GetCanDirectSkillProfessionIDLst
L0334  ldr      x8, [x23]
L0335  str      x0, [sp, #8]
L0336  mov      x0, x8
L0337  bl       ext_00004
L0338  ldr      x1, [x22]
L0339  mov      x20, x0
L0340  bl       ext_00107
L0341  adrp     x8, ext_00191
L0342  ldr      x8, [x8, #0xf80]
L0343  ldr      x0, [x8]
L0344  bl       ext_00030
L0345  cbz      x0, L0672
L0346  ldr      w2, [x19, #0x1c]
L0347  ldr      x1, [x19, #0x10]
L0348  mov      x3, xzr
L0349  bl       GamePlaySkillCfgMgr::GetSkillRandomConfigList
L0350  cbz      x0, L0672
L0351  ldr      w8, [x0, #0x18]
L0352  adrp     x27, ext_00001
L0353  ldr      x27, [x27, #0xa58]
L0354  mov      x22, x0
L0355  cmp      w8, #1
L0356  b.lt     L0597
L0357  adrp     x28, ext_00202
L0358  adrp     x29, ext_00137
L0359  adrp     x21, ext_00202
L0360  adrp     x26, ext_00202
L0361  ldr      x28, [x28, #0xc0]
L0362  ldr      x29, [x29, #0xc28]
L0363  ldr      x21, [x21, #0x430]
L0364  ldr      x26, [x26, #0x458]
L0365  mov      w23, wzr
L0366  ldr      x2, [x28]
L0367  mov      x0, x22
L0368  mov      w1, w23
L0369  bl       ext_00039
L0370  cbz      x0, L0672
L0371  ldrb     w8, [x0, #0x2c]
L0372  mov      x24, x0
L0373  cmp      w8, #2
L0374  b.eq     L0394
L0375  cmp      w8, #1
L0376  b.ne     L0502
L0377  ldr      x0, [x19, #0x38]
L0378  cbz      x0, L0672
L0379  ldr      w10, [x0, #0x1c]
L0380  ldr      x8, [x0, #0x10]
L0381  ldr      x9, [x29]
L0382  add      w10, w10, #1
L0383  str      w10, [x0, #0x1c]
L0384  cbz      x8, L0672
L0385  ldrsw    x10, [x0, #0x18]
L0386  ldr      w11, [x8, #0x18]
L0387  cmp      w10, w11
L0388  b.hs     L0411
L0389  add      w9, w10, #1
L0390  add      x8, x8, x10, lsl #3
L0391  str      w9, [x0, #0x18]
L0392  str      x24, [x8, #0x20]
L0393  b        L0502
L0394  ldr      x0, [x19, #0x40]
L0395  cbz      x0, L0672
L0396  ldr      w10, [x0, #0x1c]
L0397  ldr      x8, [x0, #0x10]
L0398  ldr      x9, [x29]
L0399  add      w10, w10, #1
L0400  str      w10, [x0, #0x1c]
L0401  cbz      x8, L0672
L0402  ldrsw    x10, [x0, #0x18]
L0403  ldr      w11, [x8, #0x18]
L0404  cmp      w10, w11
L0405  b.hs     L0417
L0406  add      w9, w10, #1
L0407  add      x8, x8, x10, lsl #3
L0408  str      w9, [x0, #0x18]
L0409  str      x24, [x8, #0x20]
L0410  b        L0422
L0411  ldr      x8, [x9, #0x20]
L0412  mov      x1, x24
L0413  ldr      x8, [x8, #0xc0]
L0414  ldr      x2, [x8, #0x70]
L0415  bl       ext_00075
L0416  b        L0502
L0417  ldr      x8, [x9, #0x20]
L0418  mov      x1, x24
L0419  ldr      x8, [x8, #0xc0]
L0420  ldr      x2, [x8, #0x70]
L0421  bl       ext_00075
L0422  ldr      x8, [x24, #0x20]
L0423  cbz      x8, L0672
L0424  ldr      w9, [x8, #0x18]
L0425  cbz      w9, L0673
L0426  ldr      w8, [x8, #0x20]
L0427  cbz      w8, L0448
L0428  adrp     x8, ext_00191
L0429  ldr      x8, [x8, #0xf80]
L0430  ldr      x0, [x8]
L0431  bl       ext_00030
L0432  cbz      x0, L0672
L0433  ldr      w1, [x24, #0x28]
L0434  mov      x2, xzr
L0435  bl       GamePlaySkillCfgMgr::GetGongFaCfg
L0436  cbz      x0, L0473
L0437  ldr      w8, [x0, #0x14]
L0438  mov      x25, x0
L0439  cmp      w8, #4
L0440  b.eq     L0451
L0441  cmp      w8, #3
L0442  b.eq     L0543
L0443  cmp      w8, #2
L0444  b.ne     L0473
L0445  ldr      x0, [x19, #0x58]
L0446  cbnz     x0, L0453
L0447  b        L0672
L0448  ldr      x0, [x19, #0x50]
L0449  cbnz     x0, L0453
L0450  b        L0672
L0451  ldr      x0, [x19, #0x68]
L0452  cbz      x0, L0672
L0453  ldr      w10, [x0, #0x1c]
L0454  ldr      x8, [x0, #0x10]
L0455  ldr      x9, [x29]
L0456  add      w10, w10, #1
L0457  str      w10, [x0, #0x1c]
L0458  cbz      x8, L0672
L0459  ldrsw    x10, [x0, #0x18]
L0460  ldr      w11, [x8, #0x18]
L0461  cmp      w10, w11
L0462  b.hs     L0468
L0463  add      w9, w10, #1
L0464  add      x8, x8, x10, lsl #3
L0465  str      w9, [x0, #0x18]
L0466  str      x24, [x8, #0x20]
L0467  b        L0473
L0468  ldr      x8, [x9, #0x20]
L0469  mov      x1, x24
L0470  ldr      x8, [x8, #0xc0]
L0471  ldr      x2, [x8, #0x70]
L0472  bl       ext_00075
L0473  ldr      w1, [x24, #0x18]
L0474  cbz      w1, L0502
L0475  ldr      x0, [x19, #0xa8]
L0476  cbz      x0, L0672
L0477  ldr      x2, [x21]
L0478  bl       ext_00453
L0479  tbnz     w0, #0, L0502
L0480  ldr      x0, [x19, #0xa8]
L0481  cbz      x0, L0672
L0482  adrp     x8, ext_00202
L0483  ldr      w2, [x24, #0x28]
L0484  ldr      w1, [x24, #0x18]
L0485  ldr      x8, [x8, #0x428]
L0486  ldr      x3, [x8]
L0487  bl       ext_00233
L0488  ldr      x0, [x19, #0xb0]
L0489  cbz      x0, L0672
L0490  ldr      w1, [x24, #0x28]
L0491  ldr      x2, [x21]
L0492  bl       ext_00453
L0493  tbnz     w0, #0, L0502
L0494  ldr      x0, [x19, #0xb0]
L0495  cbz      x0, L0672
L0496  adrp     x8, ext_00202
L0497  ldr      w2, [x24, #0x18]
L0498  ldr      w1, [x24, #0x28]
L0499  ldr      x8, [x8, #0x428]
L0500  ldr      x3, [x8]
L0501  bl       ext_00233
L0502  ldr      x8, [x24, #0x20]
L0503  cbz      x8, L0672
L0504  ldr      w9, [x8, #0x18]
L0505  cbz      w9, L0673
L0506  ldr      w1, [x8, #0x20]
L0507  cbz      w1, L0538
L0508  cbz      x20, L0672
L0509  ldr      x2, [x26]
L0510  mov      x0, x20
L0511  bl       ext_00237
L0512  tbnz     w0, #0, L0538
L0513  ldr      x8, [x24, #0x20]
L0514  cbz      x8, L0672
L0515  ldr      w9, [x8, #0x18]
L0516  cbz      w9, L0673
L0517  ldr      w10, [x20, #0x1c]
L0518  ldr      w1, [x8, #0x20]
L0519  ldr      x8, [x20, #0x10]
L0520  ldr      x9, [x27]
L0521  add      w10, w10, #1
L0522  str      w10, [x20, #0x1c]
L0523  cbz      x8, L0672
L0524  ldrsw    x10, [x20, #0x18]
L0525  ldr      w11, [x8, #0x18]
L0526  cmp      w10, w11
L0527  b.hs     L0533
L0528  add      w9, w10, #1
L0529  add      x8, x8, x10, lsl #2
L0530  str      w9, [x20, #0x18]
L0531  str      w1, [x8, #0x20]
L0532  b        L0538
L0533  ldr      x8, [x9, #0x20]
L0534  mov      x0, x20
L0535  ldr      x8, [x8, #0xc0]
L0536  ldr      x2, [x8, #0x70]
L0537  bl       ext_00037
L0538  ldr      w8, [x22, #0x18]
L0539  add      w23, w23, #1
L0540  cmp      w23, w8
L0541  b.lt     L0366
L0542  b        L0597
L0543  ldr      x0, [x19, #0x60]
L0544  cbz      x0, L0672
L0545  ldr      w10, [x0, #0x1c]
L0546  ldr      x8, [x0, #0x10]
L0547  ldr      x9, [x29]
L0548  add      w10, w10, #1
L0549  str      w10, [x0, #0x1c]
L0550  cbz      x8, L0672
L0551  ldrsw    x10, [x0, #0x18]
L0552  ldr      w11, [x8, #0x18]
L0553  cmp      w10, w11
L0554  b.hs     L0560
L0555  add      w9, w10, #1
L0556  add      x8, x8, x10, lsl #3
L0557  str      w9, [x0, #0x18]
L0558  str      x24, [x8, #0x20]
L0559  b        L0565
L0560  ldr      x8, [x9, #0x20]
L0561  mov      x1, x24
L0562  ldr      x8, [x8, #0xc0]
L0563  ldr      x2, [x8, #0x70]
L0564  bl       ext_00075
L0565  ldr      x8, [sp, #8]
L0566  cbz      x8, L0473
L0567  adrp     x8, ext_00017
L0568  ldr      w1, [x25, #0x18]
L0569  ldr      x8, [x8, #0x540]
L0570  ldr      x0, [sp, #8]
L0571  ldr      x2, [x8]
L0572  bl       ext_00087
L0573  tbz      w0, #0, L0473
L0574  ldr      x0, [x19, #0xb8]
L0575  cbz      x0, L0672
L0576  ldr      w10, [x0, #0x1c]
L0577  ldr      w1, [x24, #0x28]
L0578  ldr      x8, [x0, #0x10]
L0579  ldr      x9, [x27]
L0580  add      w10, w10, #1
L0581  str      w10, [x0, #0x1c]
L0582  cbz      x8, L0672
L0583  ldrsw    x10, [x0, #0x18]
L0584  ldr      w11, [x8, #0x18]
L0585  cmp      w10, w11
L0586  b.hs     L0592
L0587  add      w9, w10, #1
L0588  add      x8, x8, x10, lsl #2
L0589  str      w9, [x0, #0x18]
L0590  str      w1, [x8, #0x20]
L0591  b        L0473
L0592  ldr      x8, [x9, #0x20]
L0593  ldr      x8, [x8, #0xc0]
L0594  ldr      x2, [x8, #0x70]
L0595  bl       ext_00037
L0596  b        L0473
L0597  adrp     x8, ext_00191
L0598  ldr      x8, [x8, #0xf80]
L0599  ldr      x0, [x8]
L0600  bl       ext_00030
L0601  cbz      x0, L0672
L0602  ldr      w3, [x19, #0x1c]
L0603  ldr      x2, [x19, #0x10]
L0604  ldr      x1, [x19, #0x48]
L0605  mov      x4, xzr
L0606  bl       GamePlaySkillCfgMgr::GetPreSkillRandomCfgLst
L0607  cbz      x20, L0672
L0608  ldr      w8, [x20, #0x18]
L0609  cmp      w8, #1
L0610  b.lt     L0648
L0611  adrp     x22, ext_00001
L0612  ldr      x22, [x22, #0xa88]
L0613  mov      w21, wzr
L0614  ldr      x2, [x22]
L0615  mov      x0, x20
L0616  mov      w1, w21
L0617  bl       ext_00038
L0618  mov      w1, w0
L0619  mov      x0, x19
L0620  bl       RandomSkillCtrl::GetSkillIDByGroupID
L0621  cbz      w0, L0644
L0622  mov      w1, w0
L0623  ldr      x0, [x19, #0x28]
L0624  cbz      x0, L0672
L0625  ldr      w10, [x0, #0x1c]
L0626  ldr      x8, [x0, #0x10]
L0627  ldr      x9, [x27]
L0628  add      w10, w10, #1
L0629  str      w10, [x0, #0x1c]
L0630  cbz      x8, L0672
L0631  ldrsw    x10, [x0, #0x18]
L0632  ldr      w11, [x8, #0x18]
L0633  cmp      w10, w11
L0634  b.hs     L0640
L0635  add      w9, w10, #1
L0636  add      x8, x8, x10, lsl #2
L0637  str      w9, [x0, #0x18]
L0638  str      w1, [x8, #0x20]
L0639  b        L0644
L0640  ldr      x8, [x9, #0x20]
L0641  ldr      x8, [x8, #0xc0]
L0642  ldr      x2, [x8, #0x70]
L0643  bl       ext_00037
L0644  ldr      w8, [x20, #0x18]
L0645  add      w21, w21, #1
L0646  cmp      w21, w8
L0647  b.lt     L0614
L0648  adrp     x8, ext_00191
L0649  ldr      x8, [x8, #0xf80]
L0650  ldr      x0, [x8]
L0651  bl       ext_00030
L0652  cbz      x0, L0672
L0653  ldr      w1, [x19, #0x1c]
L0654  mov      x2, xzr
L0655  bl       GamePlaySkillCfgMgr::GetRandomLibSelectTypeCfg
L0656  cbz      x0, L0659
L0657  ldrb     w8, [x0, #0x14]
L0658  str      w8, [x19, #0x9c]
L0659  ldr      w8, [x19, #0x9c]
L0660  cmp      w8, #1
L0661  mov      w8, #3
L0662  cinc     w8, w8, ne
L0663  str      w8, [x19, #0xa0]
L0664  ldp      x29, x30, [sp, #0x60]
L0665  ldp      x20, x19, [sp, #0x50]
L0666  ldp      x22, x21, [sp, #0x40]
L0667  ldp      x24, x23, [sp, #0x30]
L0668  ldp      x26, x25, [sp, #0x20]
L0669  ldp      x28, x27, [sp, #0x10]
L0670  add      sp, sp, #0x70
L0671  ret
L0672  bl       ext_00011
L0673  bl       ext_00012

; 101764  RandomSkillCtrl::Update()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x10]
L0003  cbz      x0, L0014
L0004  mov      x1, xzr
L0005  bl       BattlePlayer::get_Context
L0006  cbz      x0, L0014
L0007  ldrb     w8, [x0, #0xa8]
L0008  cbz      w8, L0011
L0009  ldp      x19, x30, [sp], #0x10
L0010  ret
L0011  mov      x0, x19
L0012  ldp      x19, x30, [sp], #0x10
L0013  b        RandomSkillCtrl::TryRandomSkill
L0014  bl       ext_00011

; 101765  RandomSkillCtrl::TryRandomSkill()
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xa11]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0094
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x648]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x650]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0x9b8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x698]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0xb0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0x658]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00202
L0030  ldr      x0, [x0, #0x660]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00202
L0033  ldr      x0, [x0, #0x668]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00202
L0036  ldr      x0, [x0, #0x670]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00202
L0039  ldr      x0, [x0, #0x678]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00202
L0042  ldr      x0, [x0, #0x628]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00202
L0045  ldr      x0, [x0, #0x680]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00202
L0048  ldr      x0, [x0, #0x688]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00202
L0051  ldr      x0, [x0, #0x690]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00202
L0054  ldr      x0, [x0, #0x638]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00202
L0057  ldr      x0, [x0, #0x698]
L0058  bl       ext_00002
L0059  adrp     x0, ext_00001
L0060  ldr      x0, [x0, #0xa80]
L0061  bl       ext_00002
L0062  adrp     x0, ext_00202
L0063  ldr      x0, [x0, #0x6a0]
L0064  bl       ext_00002
L0065  adrp     x0, ext_00001
L0066  ldr      x0, [x0, #0xa88]
L0067  bl       ext_00002
L0068  adrp     x0, ext_00202
L0069  ldr      x0, [x0, #0x5f8]
L0070  bl       ext_00002
L0071  adrp     x0, ext_00202
L0072  ldr      x0, [x0, #0x640]
L0073  bl       ext_00002
L0074  adrp     x0, ext_00202
L0075  ldr      x0, [x0, #0x5f0]
L0076  bl       ext_00002
L0077  adrp     x0, ext_00202
L0078  ldr      x0, [x0, #0x6a8]
L0079  bl       ext_00002
L0080  adrp     x0, ext_00137
L0081  ldr      x0, [x0, #0x458]
L0082  bl       ext_00002
L0083  adrp     x0, ext_00202
L0084  ldr      x0, [x0, #0x6b0]
L0085  bl       ext_00002
L0086  adrp     x0, ext_00202
L0087  ldr      x0, [x0, #0x6b8]
L0088  bl       ext_00002
L0089  adrp     x0, ext_00202
L0090  ldr      x0, [x0, #0x6c0]
L0091  bl       ext_00002
L0092  mov      w8, #1
L0093  strb     w8, [x20, #0xa11]
L0094  str      xzr, [sp, #8]
L0095  ldr      x0, [x19, #0x90]
L0096  cbz      x0, L0490
L0097  ldr      w8, [x0, #0x18]
L0098  cmp      w8, #1
L0099  b.lt     L0509
L0100  ldrb     w8, [x19, #0x98]
L0101  cbz      w8, L0509
L0102  adrp     x8, ext_00001
L0103  ldr      x8, [x8, #0xa88]
L0104  mov      w1, wzr
L0105  ldr      x2, [x8]
L0106  bl       ext_00038
L0107  ldr      x8, [x19, #0x90]
L0108  cbz      x8, L0490
L0109  adrp     x9, ext_00202
L0110  ldr      x9, [x9, #0x680]
L0111  adrp     x21, ext_00202
L0112  mov      w20, w0
L0113  mov      x0, x8
L0114  ldr      x2, [x9]
L0115  ldr      x21, [x21, #0xb0]
L0116  mov      w1, wzr
L0117  bl       ext_00489
L0118  ldr      x0, [x21]
L0119  bl       ext_00030
L0120  cbz      x0, L0490
L0121  mov      w1, w20
L0122  mov      x2, xzr
L0123  bl       DropItemConfigMgr::GetDropItemCfg
L0124  cbz      x0, L0509
L0125  ldr      x23, [x0, #0x18]
L0126  mov      x20, x0
L0127  cbz      x23, L0490
L0128  adrp     x22, ext_00001
L0129  ldr      x22, [x22, #0x698]
L0130  ldr      x0, [x22]
L0131  ldr      w8, [x0, #0xe0]
L0132  cbnz     w8, L0134
L0133  bl       ext_00016
L0134  ldr      w8, [x23, #0x18]
L0135  cbz      w8, L0517
L0136  adrp     x28, ext_00202
L0137  adrp     x24, ext_00202
L0138  adrp     x27, ext_00191
L0139  adrp     x26, ext_00202
L0140  ldr      x28, [x28, #0x5f0]
L0141  ldr      x24, [x24, #0x648]
L0142  ldr      x27, [x27, #0x9b8]
L0143  ldr      x26, [x26, #0x650]
L0144  add      x0, x23, #0x20
L0145  mov      x1, xzr
L0146  bl       FP::AsInt
L0147  cmp      w0, #4
L0148  b.eq     L0220
L0149  mov      w1, w0
L0150  cmp      w0, #3
L0151  b.ne     L0395
L0152  ldr      x20, [x20, #0x18]
L0153  cbz      x20, L0490
L0154  ldr      x0, [x22]
L0155  ldr      w8, [x0, #0xe0]
L0156  cbnz     w8, L0158
L0157  bl       ext_00016
L0158  ldr      w8, [x20, #0x18]
L0159  cmp      w8, #1
L0160  b.ls     L0517
L0161  add      x0, x20, #0x28
L0162  mov      x1, xzr
L0163  bl       FP::AsInt
L0164  ldr      x8, [x19, #0x10]
L0165  cbz      x8, L0490
L0166  mov      w20, w0
L0167  ldr      x0, [x8, #0x28]
L0168  cbz      x0, L0490
L0169  mov      w1, w20
L0170  mov      x2, xzr
L0171  bl       BattleHeroMgr::GetSlaveTeamHero
L0172  mov      x1, xzr
L0173  mov      x2, xzr
L0174  bl       ActorEntity::op_Equality
L0175  tbnz     w0, #0, L0509
L0176  ldr      x0, [x28]
L0177  bl       ext_00004
L0178  mov      x21, x0
L0179  bl       RandomSkillData::.ctor
L0180  ldr      w8, [x19, #0x18]
L0181  add      w1, w8, #1
L0182  str      w1, [x19, #0x18]
L0183  cbz      x21, L0490
L0184  mov      w8, #3
L0185  str      w1, [x21, #0x10]
L0186  strb     w8, [x21, #0x14]
L0187  ldr      x0, [x19, #0x20]
L0188  cbz      x0, L0490
L0189  ldr      x3, [x24]
L0190  mov      x2, x21
L0191  bl       ext_00033
L0192  ldr      x0, [x27]
L0193  ldr      w8, [x0, #0xe0]
L0194  cbnz     w8, L0196
L0195  bl       ext_00016
L0196  ldr      x1, [x26]
L0197  mov      w0, #0x3f3
L0198  bl       ext_00258
L0199  ldr      x8, [x19, #0x10]
L0200  cbz      x8, L0490
L0201  mov      x22, x0
L0202  cbz      x0, L0490
L0203  ldr      x8, [x8, #0x18]
L0204  mov      x0, x21
L0205  str      x8, [x22, #0x10]
L0206  str      w20, [x21, #0x28]
L0207  bl       RandomSkillData::Clone
L0208  str      x0, [x22, #0x18]
L0209  strb     wzr, [x22, #0x20]
L0210  ldr      x0, [x19, #0x10]
L0211  cbz      x0, L0490
L0212  mov      x1, xzr
L0213  bl       BattlePlayer::get_Context
L0214  cbz      x0, L0490
L0215  ldr      x0, [x0, #0x78]
L0216  cbz      x0, L0490
L0217  mov      w1, #0x3f3
L0218  mov      x2, x22
L0219  b        L0504
L0220  ldr      x8, [x19, #0xc0]
L0221  cbz      x8, L0490
L0222  ldr      w8, [x8, #0x18]
L0223  cmp      w8, #2
L0224  b.gt     L0265
L0225  ldr      x0, [x21]
L0226  bl       ext_00030
L0227  ldr      x21, [x20, #0x18]
L0228  cbz      x21, L0490
L0229  mov      x20, x0
L0230  ldr      x0, [x22]
L0231  ldr      w8, [x0, #0xe0]
L0232  cbnz     w8, L0234
L0233  bl       ext_00016
L0234  ldr      w8, [x21, #0x18]
L0235  cmp      w8, #1
L0236  b.ls     L0517
L0237  add      x0, x21, #0x28
L0238  mov      x1, xzr
L0239  bl       FP::AsInt
L0240  cbz      x20, L0490
L0241  mov      w1, w0
L0242  mov      x0, x20
L0243  mov      x2, xzr
L0244  bl       DropItemConfigMgr::GetBattleRougeConfigList
L0245  cbz      x0, L0265
L0246  mov      x20, x0
L0247  ldr      x0, [x19, #0xc0]
L0248  cbz      x0, L0490
L0249  ldp      w2, w8, [x0, #0x18]
L0250  add      w8, w8, #1
L0251  cmp      w2, #1
L0252  stp      wzr, w8, [x0, #0x18]
L0253  b.lt     L0260
L0254  ldr      x0, [x0, #0x10]
L0255  mov      w1, wzr
L0256  mov      x3, xzr
L0257  bl       ext_00059
L0258  ldr      x0, [x19, #0xc0]
L0259  cbz      x0, L0490
L0260  adrp     x8, ext_00202
L0261  ldr      x8, [x8, #0x670]
L0262  mov      x1, x20
L0263  ldr      x2, [x8]
L0264  bl       ext_00155
L0265  ldr      x8, [x19, #0xc0]
L0266  cbz      x8, L0490
L0267  ldr      w8, [x8, #0x18]
L0268  cmp      w8, #3
L0269  b.lt     L0509
L0270  adrp     x8, ext_00202
L0271  ldr      x8, [x8, #0x640]
L0272  adrp     x20, ext_00202
L0273  ldr      x0, [x8]
L0274  ldr      x20, [x20, #0x638]
L0275  bl       ext_00004
L0276  ldr      x1, [x20]
L0277  mov      x20, x0
L0278  bl       ext_00055
L0279  str      x20, [sp, #8]
L0280  ldr      x0, [x19, #0x10]
L0281  cbz      x0, L0490
L0282  adrp     x25, ext_00202
L0283  ldr      x25, [x25, #0x6c0]
L0284  mov      x1, xzr
L0285  bl       BattlePlayer::get_Context
L0286  ldr      x8, [x25]
L0287  ldr      x20, [x19, #0xc0]
L0288  mov      x21, x0
L0289  ldr      w9, [x8, #0xe0]
L0290  cbnz     w9, L0294
L0291  mov      x0, x8
L0292  bl       ext_00016
L0293  ldr      x8, [x25]
L0294  ldr      x9, [x8, #0xb8]
L0295  ldr      x22, [x9, #8]
L0296  cbnz     x22, L0318
L0297  adrp     x24, ext_00202
L0298  adrp     x22, ext_00202
L0299  ldr      w9, [x8, #0xe0]
L0300  ldr      x24, [x24, #0x658]
L0301  ldr      x22, [x22, #0x6b0]
L0302  cbnz     w9, L0306
L0303  mov      x0, x8
L0304  bl       ext_00016
L0305  ldr      x8, [x25]
L0306  ldr      x8, [x8, #0xb8]
L0307  ldr      x0, [x24]
L0308  ldr      x23, [x8]
L0309  bl       ext_00004
L0310  ldr      x2, [x22]
L0311  mov      x1, x23
L0312  mov      x3, xzr
L0313  mov      x22, x0
L0314  bl       ext_00490
L0315  ldr      x8, [x25]
L0316  ldr      x9, [x8, #0xb8]
L0317  str      x22, [x9, #8]
L0318  ldr      w9, [x8, #0xe0]
L0319  cbnz     w9, L0323
L0320  mov      x0, x8
L0321  bl       ext_00016
L0322  ldr      x8, [x25]
L0323  ldr      x9, [x8, #0xb8]
L0324  adrp     x29, ext_00137
L0325  ldr      x23, [x9, #0x10]
L0326  ldr      x29, [x29, #0x458]
L0327  cbnz     x23, L0351
L0328  adrp     x26, ext_00202
L0329  adrp     x23, ext_00202
L0330  ldr      w9, [x8, #0xe0]
L0331  ldr      x26, [x26, #0x660]
L0332  ldr      x23, [x23, #0x6b8]
L0333  cbnz     w9, L0337
L0334  mov      x0, x8
L0335  bl       ext_00016
L0336  ldr      x8, [x25]
L0337  ldr      x8, [x8, #0xb8]
L0338  ldr      x0, [x26]
L0339  ldr      x24, [x8]
L0340  bl       ext_00004
L0341  ldr      x2, [x23]
L0342  mov      x1, x24
L0343  mov      x3, xzr
L0344  mov      x23, x0
L0345  bl       ext_00491
L0346  ldr      x8, [x25]
L0347  adrp     x26, ext_00202
L0348  ldr      x8, [x8, #0xb8]
L0349  str      x23, [x8, #0x10]
L0350  ldr      x26, [x26, #0x650]
L0351  ldr      x0, [x29]
L0352  adrp     x24, ext_00202
L0353  ldr      w8, [x0, #0xe0]
L0354  ldr      x24, [x24, #0x6a8]
L0355  cbnz     w8, L0357
L0356  bl       ext_00016
L0357  ldr      x7, [x24]
L0358  add      x5, sp, #8
L0359  mov      w2, #3
L0360  mov      w6, #1
L0361  mov      x0, x21
L0362  mov      x1, x20
L0363  mov      x3, x22
L0364  mov      x4, x23
L0365  bl       ext_00492
L0366  ldr      x0, [sp, #8]
L0367  cbz      x0, L0490
L0368  adrp     x24, ext_00202
L0369  adrp     x22, ext_00202
L0370  adrp     x23, ext_00202
L0371  adrp     x29, ext_00202
L0372  adrp     x25, ext_00202
L0373  ldr      x24, [x24, #0x6a0]
L0374  ldr      x22, [x22, #0x688]
L0375  ldr      x23, [x23, #0x5f8]
L0376  ldr      x29, [x29, #0x668]
L0377  ldr      x25, [x25, #0x678]
L0378  mov      w20, wzr
L0379  ldr      w8, [x0, #0x18]
L0380  cmp      w20, w8
L0381  b.ge     L0398
L0382  ldr      x2, [x24]
L0383  ldr      x21, [x19, #0xc0]
L0384  mov      w1, w20
L0385  bl       ext_00039
L0386  cbz      x21, L0490
L0387  ldr      x2, [x22]
L0388  mov      x1, x0
L0389  mov      x0, x21
L0390  bl       ext_00115
L0391  ldr      x0, [sp, #8]
L0392  add      w20, w20, #1
L0393  cbnz     x0, L0379
L0394  b        L0490
L0395  mov      x0, x19
L0396  bl       RandomSkillCtrl::RequestRandomSkill
L0397  b        L0509
L0398  ldr      x0, [x28]
L0399  bl       ext_00004
L0400  mov      x20, x0
L0401  bl       RandomSkillData::.ctor
L0402  ldr      w8, [x19, #0x18]
L0403  add      w1, w8, #1
L0404  str      w1, [x19, #0x18]
L0405  cbz      x20, L0490
L0406  mov      w8, #4
L0407  str      w1, [x20, #0x10]
L0408  strb     w8, [x20, #0x14]
L0409  ldr      x0, [x19, #0x20]
L0410  cbz      x0, L0490
L0411  adrp     x8, ext_00202
L0412  ldr      x8, [x8, #0x648]
L0413  mov      x2, x20
L0414  ldr      x3, [x8]
L0415  bl       ext_00033
L0416  ldr      x0, [x27]
L0417  ldr      w8, [x0, #0xe0]
L0418  cbnz     w8, L0420
L0419  bl       ext_00016
L0420  ldr      x1, [x26]
L0421  mov      w0, #0x3f3
L0422  bl       ext_00258
L0423  ldr      x8, [x19, #0x10]
L0424  cbz      x8, L0490
L0425  mov      x21, x0
L0426  cbz      x0, L0490
L0427  ldr      x8, [x8, #0x18]
L0428  str      x8, [x21, #0x10]
L0429  ldr      x0, [x23]
L0430  bl       ext_00004
L0431  adrp     x8, ext_00202
L0432  ldr      x8, [x8, #0x690]
L0433  mov      x22, x0
L0434  ldr      x1, [x8]
L0435  bl       ext_00055
L0436  str      x22, [x20, #0x20]
L0437  ldr      x8, [sp, #8]
L0438  cbz      x8, L0490
L0439  mov      w22, wzr
L0440  ldr      w8, [x8, #0x18]
L0441  cmp      w22, w8
L0442  b.ge     L0491
L0443  ldr      x0, [x29]
L0444  bl       ext_00004
L0445  mov      x1, xzr
L0446  mov      x23, x0
L0447  bl       LevelSelectRandomRougeData::.ctor
L0448  ldr      x0, [sp, #8]
L0449  cbz      x0, L0490
L0450  ldr      x2, [x24]
L0451  mov      w1, w22
L0452  bl       ext_00039
L0453  cbz      x0, L0490
L0454  cbz      x23, L0490
L0455  ldr      w8, [x0, #0x10]
L0456  str      w8, [x23, #0x10]
L0457  ldr      x0, [sp, #8]
L0458  cbz      x0, L0490
L0459  ldr      x2, [x24]
L0460  mov      w1, w22
L0461  bl       ext_00039
L0462  cbz      x0, L0490
L0463  ldr      w8, [x0, #0x14]
L0464  str      w8, [x23, #0x14]
L0465  ldr      x0, [x20, #0x20]
L0466  cbz      x0, L0490
L0467  ldr      w10, [x0, #0x1c]
L0468  ldr      x8, [x0, #0x10]
L0469  ldr      x9, [x25]
L0470  add      w10, w10, #1
L0471  str      w10, [x0, #0x1c]
L0472  cbz      x8, L0490
L0473  ldrsw    x10, [x0, #0x18]
L0474  ldr      w11, [x8, #0x18]
L0475  cmp      w10, w11
L0476  b.hs     L0482
L0477  add      w9, w10, #1
L0478  add      x8, x8, x10, lsl #3
L0479  str      w9, [x0, #0x18]
L0480  str      x23, [x8, #0x20]
L0481  b        L0487
L0482  ldr      x8, [x9, #0x20]
L0483  mov      x1, x23
L0484  ldr      x8, [x8, #0xc0]
L0485  ldr      x2, [x8, #0x70]
L0486  bl       ext_00075
L0487  ldr      x8, [sp, #8]
L0488  add      w22, w22, #1
L0489  cbnz     x8, L0440
L0490  bl       ext_00011
L0491  mov      x0, x20
L0492  bl       RandomSkillData::Clone
L0493  str      x0, [x21, #0x18]
L0494  strb     wzr, [x21, #0x20]
L0495  ldr      x0, [x19, #0x10]
L0496  cbz      x0, L0490
L0497  mov      x1, xzr
L0498  bl       BattlePlayer::get_Context
L0499  cbz      x0, L0490
L0500  ldr      x0, [x0, #0x78]
L0501  cbz      x0, L0490
L0502  mov      w1, #0x3f3
L0503  mov      x2, x21
L0504  mov      w3, wzr
L0505  mov      w4, wzr
L0506  mov      x5, xzr
L0507  bl       Entity::SendVisualEvent
L0508  strb     wzr, [x19, #0x98]
L0509  ldp      x29, x30, [sp, #0x60]
L0510  ldp      x20, x19, [sp, #0x50]
L0511  ldp      x22, x21, [sp, #0x40]
L0512  ldp      x24, x23, [sp, #0x30]
L0513  ldp      x26, x25, [sp, #0x20]
L0514  ldp      x28, x27, [sp, #0x10]
L0515  add      sp, sp, #0x70
L0516  ret
L0517  bl       ext_00012

; 101766  RandomSkillCtrl::ContainsTheSameProfession(heroList, checkHeroId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00191
L0005  ldrb     w8, [x21, #0xa12]
L0006  ldr      x22, [x22, #0xe70]
L0007  mov      w20, w2
L0008  mov      x19, x1
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xe70]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xd60]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xe68]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0xa12]
L0021  ldr      x0, [x22]
L0022  bl       ext_00030
L0023  cbz      x0, L0059
L0024  mov      w1, w20
L0025  mov      x2, xzr
L0026  bl       HeroConfigMgr::GetHeroConfig
L0027  cbz      x0, L0055
L0028  cbz      x19, L0059
L0029  ldr      w8, [x19, #0x18]
L0030  cmp      w8, #1
L0031  b.lt     L0052
L0032  adrp     x22, ext_00191
L0033  ldr      x22, [x22, #0xe68]
L0034  mov      x20, x0
L0035  mov      w21, wzr
L0036  ldr      x2, [x22]
L0037  mov      x0, x19
L0038  mov      w1, w21
L0039  bl       ext_00039
L0040  cbz      x0, L0059
L0041  ldr      x8, [x0]
L0042  ldp      x9, x1, [x8, #0x1b8]
L0043  blr      x9
L0044  ldr      w8, [x20, #0x20]
L0045  sxtw     x9, w0
L0046  cmp      x9, x8
L0047  b.eq     L0054
L0048  ldr      w8, [x19, #0x18]
L0049  add      w21, w21, #1
L0050  cmp      w21, w8
L0051  b.lt     L0036
L0052  mov      w0, wzr
L0053  b        L0055
L0054  mov      w0, #1
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  ldr      x22, [sp], #0x30
L0058  ret
L0059  bl       ext_00011

; 101767  RandomSkillCtrl::ContainsHero(heroDataList, heroId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa13]
L0005  mov      w19, w2
L0006  mov      x20, x1
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x9d8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9e0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xa13]
L0016  cbz      x20, L0042
L0017  ldr      w8, [x20, #0x18]
L0018  cmp      w8, #1
L0019  b.lt     L0035
L0020  adrp     x22, ext_00001
L0021  ldr      x22, [x22, #0x9e0]
L0022  mov      w21, wzr
L0023  ldr      x2, [x22]
L0024  mov      x0, x20
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0042
L0028  ldr      w8, [x0, #0x14]
L0029  cmp      w8, w19
L0030  b.eq     L0037
L0031  ldr      w8, [x20, #0x18]
L0032  add      w21, w21, #1
L0033  cmp      w21, w8
L0034  b.lt     L0023
L0035  mov      w0, wzr
L0036  b        L0038
L0037  mov      w0, #1
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldp      x21, x20, [sp, #0x10]
L0040  ldr      x22, [sp], #0x30
L0041  ret
L0042  bl       ext_00011

; 101768  RandomSkillCtrl::ContainsHero(heroList, heroId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa14]
L0005  mov      w19, w2
L0006  mov      x20, x1
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xd60]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe68]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xa14]
L0016  cbz      x20, L0044
L0017  ldr      w8, [x20, #0x18]
L0018  cmp      w8, #1
L0019  b.lt     L0037
L0020  adrp     x22, ext_00191
L0021  ldr      x22, [x22, #0xe68]
L0022  mov      w21, wzr
L0023  ldr      x2, [x22]
L0024  mov      x0, x20
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0044
L0028  ldr      x8, [x0]
L0029  ldp      x9, x1, [x8, #0x1a8]
L0030  blr      x9
L0031  cmp      w0, w19
L0032  b.eq     L0039
L0033  ldr      w8, [x20, #0x18]
L0034  add      w21, w21, #1
L0035  cmp      w21, w8
L0036  b.lt     L0023
L0037  mov      w0, wzr
L0038  b        L0040
L0039  mov      w0, #1
L0040  ldp      x19, x30, [sp, #0x20]
L0041  ldp      x21, x20, [sp, #0x10]
L0042  ldr      x22, [sp], #0x30
L0043  ret
L0044  bl       ext_00011

; 101769  RandomSkillCtrl::UpdateRandomLib(randomType)
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xa15]
L0009  mov      w22, w1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0047
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xf80]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa58]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0xc28]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0xc40]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0x458]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xe28]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00191
L0031  ldr      x0, [x0, #0xd60]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00202
L0034  ldr      x0, [x0, #0xb8]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00202
L0037  ldr      x0, [x0, #0xc0]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00191
L0040  ldr      x0, [x0, #0xe68]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00001
L0043  ldr      x0, [x0, #0xa70]
L0044  bl       ext_00002
L0045  mov      w8, #1
L0046  strb     w8, [x20, #0xa15]
L0047  str      xzr, [sp, #0x18]
L0048  ldr      x8, [x19, #0x30]
L0049  cbz      x8, L0562
L0050  ldp      w2, w9, [x8, #0x18]
L0051  add      w9, w9, #1
L0052  cmp      w2, #1
L0053  stp      wzr, w9, [x8, #0x18]
L0054  b.lt     L0059
L0055  ldr      x0, [x8, #0x10]
L0056  mov      w1, wzr
L0057  mov      x3, xzr
L0058  bl       ext_00059
L0059  ldr      x8, [x19, #0x10]
L0060  cbz      x8, L0562
L0061  ldr      x8, [x8, #0x28]
L0062  cbz      x8, L0562
L0063  adrp     x9, ext_00001
L0064  ldr      x9, [x9, #0xa70]
L0065  adrp     x20, ext_00001
L0066  ldr      x21, [x8, #0x40]
L0067  ldr      x0, [x9]
L0068  ldr      x20, [x20, #0xe28]
L0069  bl       ext_00004
L0070  ldr      x1, [x20]
L0071  mov      x20, x0
L0072  bl       ext_00107
L0073  cbz      x21, L0562
L0074  ldr      w8, [x21, #0x18]
L0075  cmp      w8, #1
L0076  b.lt     L0116
L0077  adrp     x24, ext_00191
L0078  adrp     x25, ext_00001
L0079  ldr      x24, [x24, #0xe68]
L0080  ldr      x25, [x25, #0xa58]
L0081  mov      w23, wzr
L0082  ldr      x2, [x24]
L0083  mov      x0, x21
L0084  mov      w1, w23
L0085  bl       ext_00039
L0086  cbz      x0, L0562
L0087  ldr      x8, [x0]
L0088  ldp      x9, x1, [x8, #0x1a8]
L0089  blr      x9
L0090  cbz      x20, L0562
L0091  ldr      w10, [x20, #0x1c]
L0092  ldr      x8, [x20, #0x10]
L0093  ldr      x9, [x25]
L0094  add      w10, w10, #1
L0095  str      w10, [x20, #0x1c]
L0096  cbz      x8, L0562
L0097  ldrsw    x10, [x20, #0x18]
L0098  ldr      w11, [x8, #0x18]
L0099  mov      w1, w0
L0100  cmp      w10, w11
L0101  b.hs     L0107
L0102  add      w9, w10, #1
L0103  add      x8, x8, x10, lsl #2
L0104  str      w9, [x20, #0x18]
L0105  str      w1, [x8, #0x20]
L0106  b        L0112
L0107  ldr      x8, [x9, #0x20]
L0108  mov      x0, x20
L0109  ldr      x8, [x8, #0xc0]
L0110  ldr      x2, [x8, #0x70]
L0111  bl       ext_00037
L0112  ldr      w8, [x21, #0x18]
L0113  add      w23, w23, #1
L0114  cmp      w23, w8
L0115  b.lt     L0082
L0116  adrp     x26, ext_00202
L0117  adrp     x27, ext_00202
L0118  adrp     x28, ext_00137
L0119  ldr      x26, [x26, #0xc0]
L0120  ldr      x27, [x27, #0x458]
L0121  ldr      x28, [x28, #0xc28]
L0122  cmp      w22, #2
L0123  b.eq     L0193
L0124  cmp      w22, #1
L0125  b.ne     L0563
L0126  ldr      x8, [x19, #0x10]
L0127  cbz      x8, L0562
L0128  ldr      x8, [x8, #0x28]
L0129  cbz      x8, L0562
L0130  ldr      x0, [x19, #0x38]
L0131  cbz      x0, L0562
L0132  ldr      x22, [x8, #0x50]
L0133  ldr      x23, [x8, #0x28]
L0134  mov      w24, wzr
L0135  ldr      w8, [x0, #0x18]
L0136  cmp      w24, w8
L0137  b.ge     L0563
L0138  ldr      x2, [x26]
L0139  mov      w1, w24
L0140  bl       ext_00039
L0141  cbz      x0, L0562
L0142  cbz      x20, L0562
L0143  ldr      w25, [x0, #0x28]
L0144  ldr      x2, [x27]
L0145  mov      x0, x20
L0146  mov      w1, w25
L0147  bl       ext_00237
L0148  tbnz     w0, #0, L0189
L0149  mov      x1, x22
L0150  mov      w2, w25
L0151  bl       RandomSkillCtrl::ContainsHero
L0152  tbnz     w0, #0, L0189
L0153  mov      x1, x23
L0154  mov      w2, w25
L0155  bl       RandomSkillCtrl::ContainsHero
L0156  tbz      w0, #0, L0189
L0157  mov      x1, x21
L0158  mov      w2, w25
L0159  bl       RandomSkillCtrl::ContainsTheSameProfession
L0160  tbnz     w0, #0, L0189
L0161  ldr      x0, [x19, #0x38]
L0162  cbz      x0, L0562
L0163  ldr      x2, [x26]
L0164  ldr      x25, [x19, #0x30]
L0165  mov      w1, w24
L0166  bl       ext_00039
L0167  cbz      x25, L0562
L0168  ldr      w10, [x25, #0x1c]
L0169  ldr      x8, [x25, #0x10]
L0170  ldr      x9, [x28]
L0171  add      w10, w10, #1
L0172  str      w10, [x25, #0x1c]
L0173  cbz      x8, L0562
L0174  ldrsw    x10, [x25, #0x18]
L0175  ldr      w11, [x8, #0x18]
L0176  mov      x1, x0
L0177  cmp      w10, w11
L0178  b.hs     L0184
L0179  add      w9, w10, #1
L0180  add      x8, x8, x10, lsl #3
L0181  str      w9, [x25, #0x18]
L0182  str      x1, [x8, #0x20]
L0183  b        L0189
L0184  ldr      x8, [x9, #0x20]
L0185  mov      x0, x25
L0186  ldr      x8, [x8, #0xc0]
L0187  ldr      x2, [x8, #0x70]
L0188  bl       ext_00075
L0189  ldr      x0, [x19, #0x38]
L0190  add      w24, w24, #1
L0191  cbnz     x0, L0135
L0192  b        L0562
L0193  ldr      x0, [x19, #0x10]
L0194  cbz      x0, L0562
L0195  mov      x1, xzr
L0196  bl       BattlePlayer::get_Context
L0197  cbz      x0, L0562
L0198  ldr      x8, [x0, #0x78]
L0199  cbz      x8, L0562
L0200  ldr      x9, [x19, #0x10]
L0201  cbz      x9, L0562
L0202  ldr      x0, [x9, #0x58]
L0203  cbz      x0, L0562
L0204  adrp     x29, ext_00191
L0205  ldr      x22, [x8, #0x60]
L0206  ldr      x29, [x29, #0xf80]
L0207  mov      x1, xzr
L0208  bl       GamePlaySkillCtrl::get_SkillCount
L0209  cmp      w0, #5
L0210  str      x22, [sp, #0x10]
L0211  b.le     L0302
L0212  mov      x0, x19
L0213  bl       RandomSkillCtrl::IsHaveEquipCanLvUp
L0214  ldr      x8, [x29]
L0215  mov      w21, w0
L0216  mov      x0, x8
L0217  bl       ext_00030
L0218  cbz      x0, L0562
L0219  ldr      w2, [x19, #0x1c]
L0220  ldr      x1, [x19, #0x10]
L0221  mov      x3, xzr
L0222  bl       GamePlaySkillCfgMgr::GetSkillRandomConfigList
L0223  cbz      x0, L0562
L0224  ldr      w8, [x0, #0x18]
L0225  mov      x22, x0
L0226  cmp      w8, #1
L0227  b.lt     L0484
L0228  mov      w23, wzr
L0229  ldr      x2, [x26]
L0230  mov      x0, x22
L0231  mov      w1, w23
L0232  bl       ext_00039
L0233  ldr      x8, [x29]
L0234  mov      x24, x0
L0235  mov      x0, x8
L0236  bl       ext_00030
L0237  cbz      x24, L0562
L0238  cbz      x0, L0562
L0239  ldr      w1, [x24, #0x28]
L0240  mov      x2, xzr
L0241  bl       GamePlaySkillCfgMgr::IsJueGongFa
L0242  tbz      w0, #0, L0264
L0243  mov      x0, x19
L0244  mov      x1, x24
L0245  bl       RandomSkillCtrl::CanLearnJueGongFa
L0246  tbz      w0, #0, L0297
L0247  ldr      x0, [x19, #0x30]
L0248  cbz      x0, L0562
L0249  ldr      w10, [x0, #0x1c]
L0250  ldr      x8, [x0, #0x10]
L0251  ldr      x9, [x28]
L0252  add      w10, w10, #1
L0253  str      w10, [x0, #0x1c]
L0254  cbz      x8, L0562
L0255  ldrsw    x10, [x0, #0x18]
L0256  ldr      w11, [x8, #0x18]
L0257  cmp      w10, w11
L0258  b.hs     L0292
L0259  add      w9, w10, #1
L0260  add      x8, x8, x10, lsl #3
L0261  str      w9, [x0, #0x18]
L0262  str      x24, [x8, #0x20]
L0263  b        L0297
L0264  tbz      w21, #0, L0297
L0265  ldr      x8, [x24, #0x20]
L0266  cbz      x8, L0562
L0267  ldr      w9, [x8, #0x18]
L0268  cbz      w9, L0571
L0269  ldr      w8, [x8, #0x20]
L0270  cbz      w8, L0297
L0271  ldr      x8, [x19, #0x10]
L0272  cbz      x8, L0562
L0273  ldr      x0, [x8, #0x58]
L0274  cbz      x0, L0562
L0275  ldr      w1, [x24, #0x28]
L0276  mov      x2, xzr
L0277  bl       GamePlaySkillCtrl::IsHaveLearnSkill
L0278  tbnz     w0, #0, L0297
L0279  ldr      x9, [x19, #0x10]
L0280  cbz      x9, L0562
L0281  ldr      x8, [x24, #0x20]
L0282  cbz      x8, L0562
L0283  ldr      w10, [x8, #0x18]
L0284  cbz      w10, L0571
L0285  ldr      x0, [x9, #0x58]
L0286  cbz      x0, L0562
L0287  ldr      w1, [x8, #0x20]
L0288  mov      x2, xzr
L0289  bl       GamePlaySkillCtrl::HasSelectedSkillByGroupID
L0290  tbnz     w0, #0, L0247
L0291  b        L0297
L0292  ldr      x8, [x9, #0x20]
L0293  mov      x1, x24
L0294  ldr      x8, [x8, #0xc0]
L0295  ldr      x2, [x8, #0x70]
L0296  bl       ext_00075
L0297  ldr      w8, [x22, #0x18]
L0298  add      w23, w23, #1
L0299  cmp      w23, w8
L0300  b.lt     L0229
L0301  b        L0484
L0302  mov      w21, w0
L0303  add      x1, sp, #0x1c
L0304  add      x2, sp, #0x18
L0305  mov      x0, x19
L0306  str      xzr, [sp, #0x18]
L0307  bl       RandomSkillCtrl::GetCurOneStageBindId
L0308  ldr      x8, [x19, #0x78]
L0309  cbz      x8, L0562
L0310  ldp      w2, w9, [x8, #0x18]
L0311  ldp      w10, w23, [sp, #0x18]
L0312  add      w9, w9, #1
L0313  cmp      w2, #1
L0314  str      w10, [sp, #0xc]
L0315  stp      wzr, w9, [x8, #0x18]
L0316  b.lt     L0321
L0317  ldr      x0, [x8, #0x10]
L0318  mov      w1, wzr
L0319  mov      x3, xzr
L0320  bl       ext_00059
L0321  ldr      x8, [x19, #0x80]
L0322  cbz      x8, L0562
L0323  ldp      w2, w9, [x8, #0x18]
L0324  add      w9, w9, #1
L0325  cmp      w2, #1
L0326  stp      wzr, w9, [x8, #0x18]
L0327  b.lt     L0332
L0328  ldr      x0, [x8, #0x10]
L0329  mov      w1, wzr
L0330  mov      x3, xzr
L0331  bl       ext_00059
L0332  ldr      x0, [x19, #0x40]
L0333  cbz      x0, L0562
L0334  ldr      w8, [sp, #0xc]
L0335  mov      w24, wzr
L0336  orr      w22, w8, w23
L0337  ldr      w8, [x0, #0x18]
L0338  cmp      w24, w8
L0339  b.ge     L0476
L0340  ldr      x2, [x26]
L0341  mov      w1, w24
L0342  bl       ext_00039
L0343  ldr      x8, [x29]
L0344  mov      x25, x0
L0345  mov      x0, x8
L0346  bl       ext_00030
L0347  cbz      x25, L0562
L0348  cbz      x0, L0562
L0349  ldr      w1, [x25, #0x28]
L0350  mov      x2, xzr
L0351  bl       GamePlaySkillCfgMgr::IsJueGongFa
L0352  tbz      w0, #0, L0374
L0353  mov      x0, x19
L0354  mov      x1, x25
L0355  bl       RandomSkillCtrl::CanLearnJueGongFa
L0356  tbz      w0, #0, L0434
L0357  ldr      x0, [x19, #0x30]
L0358  cbz      x0, L0562
L0359  ldr      w10, [x0, #0x1c]
L0360  ldr      x8, [x0, #0x10]
L0361  ldr      x9, [x28]
L0362  add      w10, w10, #1
L0363  str      w10, [x0, #0x1c]
L0364  cbz      x8, L0562
L0365  ldrsw    x10, [x0, #0x18]
L0366  ldr      w11, [x8, #0x18]
L0367  cmp      w10, w11
L0368  b.hs     L0429
L0369  add      w9, w10, #1
L0370  add      x8, x8, x10, lsl #3
L0371  str      w9, [x0, #0x18]
L0372  str      x25, [x8, #0x20]
L0373  b        L0434
L0374  ldr      x8, [x25, #0x20]
L0375  cbz      x8, L0562
L0376  ldr      w9, [x8, #0x18]
L0377  cbz      w9, L0571
L0378  ldr      w1, [x8, #0x20]
L0379  cbz      w1, L0409
L0380  ldr      x8, [x19, #0x10]
L0381  cbz      x8, L0562
L0382  ldr      x0, [x8, #0x58]
L0383  cbz      x0, L0562
L0384  mov      x2, xzr
L0385  bl       GamePlaySkillCtrl::HasSelectedSkillByGroupID
L0386  tbz      w0, #0, L0434
L0387  ldr      x8, [x19, #0x10]
L0388  cbz      x8, L0562
L0389  ldr      x0, [x8, #0x58]
L0390  cbz      x0, L0562
L0391  ldr      w1, [x25, #0x28]
L0392  mov      x2, xzr
L0393  bl       GamePlaySkillCtrl::IsHaveLearnSkill
L0394  tbnz     w0, #0, L0434
L0395  ldr      w9, [x19, #0x9c]
L0396  ldr      x8, [x25, #0x20]
L0397  cmp      w9, #2
L0398  b.ne     L0438
L0399  cbz      x8, L0562
L0400  ldr      w9, [x8, #0x18]
L0401  cbz      w9, L0571
L0402  ldr      w9, [x8, #0x20]
L0403  cmp      w9, w23
L0404  b.eq     L0439
L0405  ldr      w10, [sp, #0xc]
L0406  cmp      w9, w10
L0407  b.ne     L0357
L0408  b        L0439
L0409  cbnz     w22, L0434
L0410  ldr      x0, [x19, #0x40]
L0411  cbz      x0, L0562
L0412  ldr      x2, [x26]
L0413  mov      w1, w24
L0414  bl       ext_00039
L0415  cbz      x0, L0562
L0416  ldr      w1, [x0, #0x18]
L0417  mov      x0, x19
L0418  bl       RandomSkillCtrl::IsHaveLearnedAllHigherLvEquip
L0419  tbnz     w0, #0, L0434
L0420  cmp      w21, #5
L0421  b.ne     L0450
L0422  ldr      w8, [x19, #0x9c]
L0423  cmp      w8, #2
L0424  b.ne     L0450
L0425  ldr      x0, [x19, #0x40]
L0426  cbz      x0, L0562
L0427  ldr      x25, [x19, #0x78]
L0428  b        L0453
L0429  ldr      x8, [x9, #0x20]
L0430  mov      x1, x25
L0431  ldr      x8, [x8, #0xc0]
L0432  ldr      x2, [x8, #0x70]
L0433  bl       ext_00075
L0434  ldr      x0, [x19, #0x40]
L0435  add      w24, w24, #1
L0436  cbnz     x0, L0337
L0437  b        L0562
L0438  cbz      x8, L0562
L0439  ldr      w9, [x8, #0x18]
L0440  cbz      w9, L0571
L0441  ldr      w8, [x8, #0x20]
L0442  cmp      w8, w23
L0443  b.ne     L0447
L0444  ldr      x0, [x19, #0x78]
L0445  cbnz     x0, L0359
L0446  b        L0562
L0447  ldr      x0, [x19, #0x80]
L0448  cbnz     x0, L0359
L0449  b        L0562
L0450  ldr      x0, [x19, #0x40]
L0451  cbz      x0, L0562
L0452  ldr      x25, [x19, #0x30]
L0453  ldr      x2, [x26]
L0454  mov      w1, w24
L0455  bl       ext_00039
L0456  cbz      x25, L0562
L0457  ldr      w10, [x25, #0x1c]
L0458  ldr      x8, [x25, #0x10]
L0459  ldr      x9, [x28]
L0460  add      w10, w10, #1
L0461  str      w10, [x25, #0x1c]
L0462  cbz      x8, L0562
L0463  ldrsw    x10, [x25, #0x18]
L0464  ldr      w11, [x8, #0x18]
L0465  mov      x1, x0
L0466  cmp      w10, w11
L0467  b.hs     L0473
L0468  add      w9, w10, #1
L0469  add      x8, x8, x10, lsl #3
L0470  str      w9, [x25, #0x18]
L0471  str      x1, [x8, #0x20]
L0472  b        L0434
L0473  ldr      x8, [x9, #0x20]
L0474  mov      x0, x25
L0475  b        L0431
L0476  ldr      x1, [x19, #0x78]
L0477  mov      x0, x19
L0478  mov      w2, w23
L0479  bl       RandomSkillCtrl::LimitSameProfessionEquip
L0480  ldr      x1, [x19, #0x80]
L0481  ldr      w2, [sp, #0xc]
L0482  mov      x0, x19
L0483  bl       RandomSkillCtrl::LimitSameProfessionEquip
L0484  ldr      x8, [sp, #0x10]
L0485  cbz      x8, L0489
L0486  ldrb     w8, [x8, #0x20]
L0487  cmp      w8, #4
L0488  b.eq     L0563
L0489  ldr      x0, [x19, #0x38]
L0490  cbz      x0, L0562
L0491  mov      w21, wzr
L0492  ldr      w8, [x0, #0x18]
L0493  cmp      w21, w8
L0494  b.ge     L0563
L0495  ldr      x2, [x26]
L0496  mov      w1, w21
L0497  bl       ext_00039
L0498  cbz      x0, L0562
L0499  cbz      x20, L0562
L0500  ldr      w1, [x0, #0x28]
L0501  ldr      x2, [x27]
L0502  mov      x0, x20
L0503  bl       ext_00237
L0504  tbz      w0, #0, L0559
L0505  ldr      x8, [x19, #0x10]
L0506  cbz      x8, L0562
L0507  ldr      x0, [x19, #0x38]
L0508  cbz      x0, L0562
L0509  ldr      x2, [x26]
L0510  ldr      x22, [x8, #0x28]
L0511  mov      w1, w21
L0512  bl       ext_00039
L0513  cbz      x0, L0562
L0514  cbz      x22, L0562
L0515  ldr      w1, [x0, #0x28]
L0516  mov      x0, x22
L0517  mov      x2, xzr
L0518  bl       BattleHeroMgr::GetHeroEntityByHeroID
L0519  mov      x1, xzr
L0520  mov      x2, xzr
L0521  mov      x22, x0
L0522  bl       ActorEntity::op_Equality
L0523  tbnz     w0, #0, L0559
L0524  cbz      x22, L0562
L0525  ldr      x8, [x22]
L0526  mov      x0, x22
L0527  ldr      x9, [x8, #0x3b8]
L0528  ldr      x1, [x8, #0x3c0]
L0529  blr      x9
L0530  tbnz     w0, #0, L0559
L0531  ldr      x0, [x19, #0x38]
L0532  cbz      x0, L0562
L0533  ldr      x2, [x26]
L0534  ldr      x22, [x19, #0x30]
L0535  mov      w1, w21
L0536  bl       ext_00039
L0537  cbz      x22, L0562
L0538  ldr      w10, [x22, #0x1c]
L0539  ldr      x8, [x22, #0x10]
L0540  ldr      x9, [x28]
L0541  add      w10, w10, #1
L0542  str      w10, [x22, #0x1c]
L0543  cbz      x8, L0562
L0544  ldrsw    x10, [x22, #0x18]
L0545  ldr      w11, [x8, #0x18]
L0546  mov      x1, x0
L0547  cmp      w10, w11
L0548  b.hs     L0554
L0549  add      w9, w10, #1
L0550  add      x8, x8, x10, lsl #3
L0551  str      w9, [x22, #0x18]
L0552  str      x1, [x8, #0x20]
L0553  b        L0559
L0554  ldr      x8, [x9, #0x20]
L0555  mov      x0, x22
L0556  ldr      x8, [x8, #0xc0]
L0557  ldr      x2, [x8, #0x70]
L0558  bl       ext_00075
L0559  ldr      x0, [x19, #0x38]
L0560  add      w21, w21, #1
L0561  cbnz     x0, L0492
L0562  bl       ext_00011
L0563  ldp      x29, x30, [sp, #0x70]
L0564  ldp      x20, x19, [sp, #0x60]
L0565  ldp      x22, x21, [sp, #0x50]
L0566  ldp      x24, x23, [sp, #0x40]
L0567  ldp      x26, x25, [sp, #0x30]
L0568  ldp      x28, x27, [sp, #0x20]
L0569  add      sp, sp, #0x80
L0570  ret
L0571  bl       ext_00012

; 101770  RandomSkillCtrl::CanLearnJueGongFa(skillRandomConfig)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  ldr      x8, [x0, #0x10]
L0004  cbz      x8, L0056
L0005  mov      x19, x0
L0006  ldr      x0, [x8, #0x58]
L0007  cbz      x0, L0056
L0008  mov      x20, x1
L0009  mov      x1, xzr
L0010  bl       GamePlaySkillCtrl::get_JueSkillCount
L0011  mov      w8, w0
L0012  mov      w0, wzr
L0013  cbz      x20, L0058
L0014  cmp      w8, #5
L0015  b.gt     L0058
L0016  ldr      x8, [x19, #0x10]
L0017  cbz      x8, L0056
L0018  ldr      x0, [x8, #0x58]
L0019  cbz      x0, L0056
L0020  ldr      w1, [x20, #0x28]
L0021  mov      x2, xzr
L0022  bl       GamePlaySkillCtrl::IsHaveLearnSkill
L0023  tbz      w0, #0, L0026
L0024  mov      w0, wzr
L0025  b        L0058
L0026  ldr      x8, [x20, #0x20]
L0027  cbz      x8, L0056
L0028  mov      x22, xzr
L0029  ldr      w9, [x8, #0x18]
L0030  cmp      x22, w9, sxtw
L0031  b.ge     L0057
L0032  cmp      x22, x9
L0033  b.hs     L0062
L0034  add      x8, x8, x22, lsl #2
L0035  ldr      w21, [x8, #0x20]
L0036  cbz      w21, L0053
L0037  ldr      x8, [x19, #0x10]
L0038  cbz      x8, L0056
L0039  ldr      x0, [x8, #0x58]
L0040  cbz      x0, L0056
L0041  mov      w1, w21
L0042  mov      x2, xzr
L0043  bl       GamePlaySkillCtrl::HasSelectedSkillByGroupID
L0044  tbnz     w0, #0, L0053
L0045  ldr      x8, [x19, #0x10]
L0046  cbz      x8, L0056
L0047  ldr      x0, [x8, #0x58]
L0048  cbz      x0, L0056
L0049  mov      w1, w21
L0050  mov      x2, xzr
L0051  bl       GamePlaySkillCtrl::IsHaveLearnSkillByGroupId
L0052  tbz      w0, #0, L0024
L0053  ldr      x8, [x20, #0x20]
L0054  add      x22, x22, #1
L0055  cbnz     x8, L0029
L0056  bl       ext_00011
L0057  mov      w0, #1
L0058  ldp      x19, x30, [sp, #0x20]
L0059  ldp      x21, x20, [sp, #0x10]
L0060  ldr      x22, [sp], #0x30
L0061  ret
L0062  bl       ext_00012

; 101771  RandomSkillCtrl::LimitSameProfessionEquip(skillLst, skillGroupId)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0xa16]
L0008  mov      w21, w2
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0050
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x6e8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x6f0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0xc20]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0xb8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0x298]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0x2a0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00023
L0031  ldr      x0, [x0, #0x40]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00202
L0034  ldr      x0, [x0, #0x6f8]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00137
L0037  ldr      x0, [x0, #0x458]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00202
L0040  ldr      x0, [x0, #0x700]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00202
L0043  ldr      x0, [x0, #0x708]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00202
L0046  ldr      x0, [x0, #0x6c0]
L0047  bl       ext_00002
L0048  mov      w8, #1
L0049  strb     w8, [x22, #0xa16]
L0050  mov      x0, x20
L0051  mov      w1, w21
L0052  bl       RandomSkillCtrl::GetSkillIDByGroupID
L0053  cbz      x19, L0207
L0054  ldr      w8, [x19, #0x18]
L0055  cmp      w8, #1
L0056  b.lt     L0082
L0057  mov      w21, w0
L0058  cbz      w0, L0089
L0059  ldr      x0, [x20, #0x88]
L0060  cbz      x0, L0207
L0061  adrp     x24, ext_00202
L0062  ldr      x24, [x24, #0x2a0]
L0063  mov      w23, wzr
L0064  mov      w22, wzr
L0065  ldr      w8, [x0, #0x18]
L0066  cmp      w22, w8
L0067  b.ge     L0090
L0068  ldr      x2, [x24]
L0069  mov      w1, w22
L0070  bl       ext_00039
L0071  cbz      x0, L0207
L0072  ldp      w2, w1, [x0, #0x14]
L0073  mov      x0, x20
L0074  bl       RandomSkillCtrl::GetOneStateSkillId
L0075  mov      w8, w0
L0076  ldr      x0, [x20, #0x88]
L0077  cmp      w8, w21
L0078  cinc     w23, w23, eq
L0079  add      w22, w22, #1
L0080  cbnz     x0, L0065
L0081  b        L0207
L0082  ldp      x29, x30, [sp, #0x50]
L0083  ldp      x20, x19, [sp, #0x40]
L0084  ldp      x22, x21, [sp, #0x30]
L0085  ldp      x24, x23, [sp, #0x20]
L0086  ldp      x26, x25, [sp, #0x10]
L0087  ldp      x28, x27, [sp], #0x60
L0088  ret
L0089  mov      w23, wzr
L0090  adrp     x8, ext_00023
L0091  ldr      x8, [x8, #0x40]
L0092  ldr      w21, [x20, #0xa0]
L0093  ldr      x0, [x8]
L0094  ldr      w8, [x0, #0xe0]
L0095  cbnz     w8, L0097
L0096  bl       ext_00016
L0097  adrp     x26, ext_00137
L0098  ldr      x26, [x26, #0xc20]
L0099  mov      w1, #3
L0100  mov      w0, w21
L0101  mov      x2, xzr
L0102  bl       ext_00447
L0103  ldrsw    x8, [x19, #0x18]
L0104  sub      w21, w0, w23
L0105  cmp      x8, x21
L0106  b.le     L0196
L0107  ldr      x0, [x20, #0x10]
L0108  cbz      x0, L0207
L0109  adrp     x27, ext_00202
L0110  ldr      x27, [x27, #0x6c0]
L0111  mov      x1, xzr
L0112  bl       BattlePlayer::get_Context
L0113  ldr      x8, [x27]
L0114  mov      x22, x0
L0115  ldr      w9, [x8, #0xe0]
L0116  cbnz     w9, L0120
L0117  mov      x0, x8
L0118  bl       ext_00016
L0119  ldr      x8, [x27]
L0120  ldr      x9, [x8, #0xb8]
L0121  ldr      x23, [x9, #0x18]
L0122  cbnz     x23, L0144
L0123  adrp     x25, ext_00202
L0124  adrp     x23, ext_00202
L0125  ldr      w9, [x8, #0xe0]
L0126  ldr      x25, [x25, #0x6e8]
L0127  ldr      x23, [x23, #0x700]
L0128  cbnz     w9, L0132
L0129  mov      x0, x8
L0130  bl       ext_00016
L0131  ldr      x8, [x27]
L0132  ldr      x8, [x8, #0xb8]
L0133  ldr      x0, [x25]
L0134  ldr      x24, [x8]
L0135  bl       ext_00004
L0136  ldr      x2, [x23]
L0137  mov      x1, x24
L0138  mov      x3, xzr
L0139  mov      x23, x0
L0140  bl       ext_00490
L0141  ldr      x8, [x27]
L0142  ldr      x9, [x8, #0xb8]
L0143  str      x23, [x9, #0x18]
L0144  ldr      w9, [x8, #0xe0]
L0145  cbnz     w9, L0149
L0146  mov      x0, x8
L0147  bl       ext_00016
L0148  ldr      x8, [x27]
L0149  ldr      x9, [x8, #0xb8]
L0150  adrp     x28, ext_00137
L0151  ldr      x24, [x9, #0x20]
L0152  ldr      x28, [x28, #0x458]
L0153  cbnz     x24, L0175
L0154  adrp     x29, ext_00202
L0155  adrp     x24, ext_00202
L0156  ldr      w9, [x8, #0xe0]
L0157  ldr      x29, [x29, #0x6f0]
L0158  ldr      x24, [x24, #0x708]
L0159  cbnz     w9, L0163
L0160  mov      x0, x8
L0161  bl       ext_00016
L0162  ldr      x8, [x27]
L0163  ldr      x8, [x8, #0xb8]
L0164  ldr      x0, [x29]
L0165  ldr      x25, [x8]
L0166  bl       ext_00004
L0167  ldr      x2, [x24]
L0168  mov      x1, x25
L0169  mov      x3, xzr
L0170  mov      x24, x0
L0171  bl       ext_00491
L0172  ldr      x8, [x27]
L0173  ldr      x8, [x8, #0xb8]
L0174  str      x24, [x8, #0x20]
L0175  ldr      x0, [x28]
L0176  adrp     x27, ext_00202
L0177  add      x25, x20, #0x70
L0178  ldr      w8, [x0, #0xe0]
L0179  ldr      x27, [x27, #0x6f8]
L0180  cbnz     w8, L0182
L0181  bl       ext_00016
L0182  ldr      x7, [x27]
L0183  mov      w6, #1
L0184  mov      x0, x22
L0185  mov      x1, x19
L0186  mov      w2, w21
L0187  mov      x3, x23
L0188  mov      x4, x24
L0189  mov      x5, x25
L0190  bl       ext_00492
L0191  ldr      x0, [x20, #0x30]
L0192  cbz      x0, L0207
L0193  ldr      x1, [x25]
L0194  ldr      x2, [x26]
L0195  b        L0200
L0196  ldr      x0, [x20, #0x30]
L0197  cbz      x0, L0207
L0198  ldr      x2, [x26]
L0199  mov      x1, x19
L0200  ldp      x29, x30, [sp, #0x50]
L0201  ldp      x20, x19, [sp, #0x40]
L0202  ldp      x22, x21, [sp, #0x30]
L0203  ldp      x24, x23, [sp, #0x20]
L0204  ldp      x26, x25, [sp, #0x10]
L0205  ldp      x28, x27, [sp], #0x60
L0206  b        ext_00155
L0207  bl       ext_00011

; 101772  RandomSkillCtrl::AutoRandomSelectHero()
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xa17]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0064
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x710]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x718]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa58]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x458]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xe28]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xd60]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00202
L0030  ldr      x0, [x0, #0xb8]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0xa80]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00202
L0036  ldr      x0, [x0, #0xc0]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00191
L0039  ldr      x0, [x0, #0xe68]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00001
L0042  ldr      x0, [x0, #0xa88]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00001
L0045  ldr      x0, [x0, #0xa70]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00202
L0048  ldr      x0, [x0, #0x720]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00137
L0051  ldr      x0, [x0, #0x458]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00202
L0054  ldr      x0, [x0, #0x728]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00202
L0057  ldr      x0, [x0, #0x730]
L0058  bl       ext_00002
L0059  adrp     x0, ext_00202
L0060  ldr      x0, [x0, #0x6c0]
L0061  bl       ext_00002
L0062  mov      w8, #1
L0063  strb     w8, [x20, #0xa17]
L0064  str      xzr, [sp, #8]
L0065  ldr      x8, [x19, #0x10]
L0066  cbz      x8, L0310
L0067  ldr      x8, [x8, #0x28]
L0068  cbz      x8, L0310
L0069  adrp     x25, ext_00001
L0070  ldr      x25, [x25, #0xa70]
L0071  adrp     x24, ext_00001
L0072  ldr      x22, [x8, #0x40]
L0073  ldr      x0, [x25]
L0074  ldr      x24, [x24, #0xe28]
L0075  bl       ext_00004
L0076  ldr      x1, [x24]
L0077  mov      x21, x0
L0078  bl       ext_00107
L0079  ldr      x0, [x25]
L0080  bl       ext_00004
L0081  ldr      x1, [x24]
L0082  mov      x20, x0
L0083  bl       ext_00107
L0084  cbz      x22, L0310
L0085  ldr      w8, [x22, #0x18]
L0086  adrp     x27, ext_00001
L0087  ldr      x27, [x27, #0xa58]
L0088  cmp      w8, #1
L0089  b.lt     L0127
L0090  adrp     x26, ext_00191
L0091  ldr      x26, [x26, #0xe68]
L0092  mov      w23, wzr
L0093  ldr      x2, [x26]
L0094  mov      x0, x22
L0095  mov      w1, w23
L0096  bl       ext_00039
L0097  cbz      x0, L0310
L0098  ldr      x8, [x0]
L0099  ldp      x9, x1, [x8, #0x1a8]
L0100  blr      x9
L0101  cbz      x21, L0310
L0102  ldr      w10, [x21, #0x1c]
L0103  ldr      x8, [x21, #0x10]
L0104  ldr      x9, [x27]
L0105  add      w10, w10, #1
L0106  str      w10, [x21, #0x1c]
L0107  cbz      x8, L0310
L0108  ldrsw    x10, [x21, #0x18]
L0109  ldr      w11, [x8, #0x18]
L0110  mov      w1, w0
L0111  cmp      w10, w11
L0112  b.hs     L0118
L0113  add      w9, w10, #1
L0114  add      x8, x8, x10, lsl #2
L0115  str      w9, [x21, #0x18]
L0116  str      w1, [x8, #0x20]
L0117  b        L0123
L0118  ldr      x8, [x9, #0x20]
L0119  mov      x0, x21
L0120  ldr      x8, [x8, #0xc0]
L0121  ldr      x2, [x8, #0x70]
L0122  bl       ext_00037
L0123  ldr      w8, [x22, #0x18]
L0124  add      w23, w23, #1
L0125  cmp      w23, w8
L0126  b.lt     L0093
L0127  ldr      x0, [x19, #0x38]
L0128  cbz      x0, L0310
L0129  adrp     x23, ext_00202
L0130  adrp     x28, ext_00202
L0131  adrp     x29, ext_00202
L0132  adrp     x26, ext_00001
L0133  ldr      x23, [x23, #0xc0]
L0134  ldr      x28, [x28, #0x458]
L0135  ldr      x29, [x29, #0x6c0]
L0136  ldr      x26, [x26, #0xa88]
L0137  mov      w22, wzr
L0138  ldr      w8, [x0, #0x18]
L0139  cmp      w22, w8
L0140  b.ge     L0183
L0141  ldr      x2, [x23]
L0142  mov      w1, w22
L0143  bl       ext_00039
L0144  cbz      x0, L0310
L0145  cbz      x21, L0310
L0146  ldr      w1, [x0, #0x28]
L0147  ldr      x2, [x28]
L0148  mov      x0, x21
L0149  bl       ext_00237
L0150  tbnz     w0, #0, L0179
L0151  ldr      x0, [x19, #0x38]
L0152  cbz      x0, L0310
L0153  ldr      x2, [x23]
L0154  mov      w1, w22
L0155  bl       ext_00039
L0156  cbz      x0, L0310
L0157  cbz      x20, L0310
L0158  ldr      w10, [x20, #0x1c]
L0159  ldr      w1, [x0, #0x28]
L0160  ldr      x8, [x20, #0x10]
L0161  ldr      x9, [x27]
L0162  add      w10, w10, #1
L0163  str      w10, [x20, #0x1c]
L0164  cbz      x8, L0310
L0165  ldrsw    x10, [x20, #0x18]
L0166  ldr      w11, [x8, #0x18]
L0167  cmp      w10, w11
L0168  b.hs     L0174
L0169  add      w9, w10, #1
L0170  add      x8, x8, x10, lsl #2
L0171  str      w9, [x20, #0x18]
L0172  str      w1, [x8, #0x20]
L0173  b        L0179
L0174  ldr      x8, [x9, #0x20]
L0175  mov      x0, x20
L0176  ldr      x8, [x8, #0xc0]
L0177  ldr      x2, [x8, #0x70]
L0178  bl       ext_00037
L0179  ldr      x0, [x19, #0x38]
L0180  add      w22, w22, #1
L0181  cbnz     x0, L0138
L0182  b        L0310
L0183  cbz      x20, L0310
L0184  ldr      w8, [x20, #0x18]
L0185  cmp      w8, #2
L0186  b.ge     L0202
L0187  cmp      w8, #1
L0188  b.ne     L0311
L0189  ldr      x8, [x19, #0x10]
L0190  cbz      x8, L0310
L0191  ldr      x2, [x26]
L0192  ldr      x19, [x8, #0x28]
L0193  mov      x0, x20
L0194  mov      w1, wzr
L0195  bl       ext_00038
L0196  cbz      x19, L0310
L0197  mov      w1, w0
L0198  mov      x0, x19
L0199  mov      x2, xzr
L0200  bl       BattleHeroMgr::OnSelectHero
L0201  b        L0311
L0202  ldr      x0, [x25]
L0203  bl       ext_00004
L0204  ldr      x1, [x24]
L0205  mov      x21, x0
L0206  bl       ext_00107
L0207  str      x21, [sp, #8]
L0208  ldr      x0, [x19, #0x10]
L0209  cbz      x0, L0310
L0210  mov      x1, xzr
L0211  bl       BattlePlayer::get_Context
L0212  ldr      x8, [x29]
L0213  ldr      w21, [x20, #0x18]
L0214  mov      x22, x0
L0215  ldr      w9, [x8, #0xe0]
L0216  cbnz     w9, L0220
L0217  mov      x0, x8
L0218  bl       ext_00016
L0219  ldr      x8, [x29]
L0220  ldr      x9, [x8, #0xb8]
L0221  ldr      x23, [x9, #0x28]
L0222  cbnz     x23, L0244
L0223  ldr      w9, [x8, #0xe0]
L0224  cbnz     w9, L0228
L0225  mov      x0, x8
L0226  bl       ext_00016
L0227  ldr      x8, [x29]
L0228  adrp     x23, ext_00202
L0229  ldr      x23, [x23, #0x728]
L0230  ldr      x8, [x8, #0xb8]
L0231  ldr      x24, [x8]
L0232  adrp     x8, ext_00202
L0233  ldr      x8, [x8, #0x710]
L0234  ldr      x0, [x8]
L0235  bl       ext_00004
L0236  ldr      x2, [x23]
L0237  mov      x1, x24
L0238  mov      x3, xzr
L0239  mov      x23, x0
L0240  bl       ext_00493
L0241  ldr      x8, [x29]
L0242  ldr      x9, [x8, #0xb8]
L0243  str      x23, [x9, #0x28]
L0244  ldr      w9, [x8, #0xe0]
L0245  cbnz     w9, L0249
L0246  mov      x0, x8
L0247  bl       ext_00016
L0248  ldr      x8, [x29]
L0249  ldr      x9, [x8, #0xb8]
L0250  ldr      x24, [x9, #0x30]
L0251  cbnz     x24, L0273
L0252  ldr      w9, [x8, #0xe0]
L0253  cbnz     w9, L0257
L0254  mov      x0, x8
L0255  bl       ext_00016
L0256  ldr      x8, [x29]
L0257  adrp     x24, ext_00202
L0258  ldr      x24, [x24, #0x730]
L0259  ldr      x8, [x8, #0xb8]
L0260  ldr      x25, [x8]
L0261  adrp     x8, ext_00202
L0262  ldr      x8, [x8, #0x718]
L0263  ldr      x0, [x8]
L0264  bl       ext_00004
L0265  ldr      x2, [x24]
L0266  mov      x1, x25
L0267  mov      x3, xzr
L0268  mov      x24, x0
L0269  bl       ext_00494
L0270  ldr      x8, [x29]
L0271  ldr      x8, [x8, #0xb8]
L0272  str      x24, [x8, #0x30]
L0273  adrp     x8, ext_00137
L0274  ldr      x8, [x8, #0x458]
L0275  ldr      x0, [x8]
L0276  ldr      w8, [x0, #0xe0]
L0277  cbnz     w8, L0279
L0278  bl       ext_00016
L0279  adrp     x8, ext_00202
L0280  ldr      x8, [x8, #0x720]
L0281  add      x5, sp, #8
L0282  mov      w6, #1
L0283  mov      x0, x22
L0284  ldr      x7, [x8]
L0285  mov      x1, x20
L0286  mov      w2, w21
L0287  mov      x3, x23
L0288  mov      x4, x24
L0289  bl       ext_00495
L0290  ldr      x0, [sp, #8]
L0291  cbz      x0, L0310
L0292  mov      w20, wzr
L0293  ldr      w8, [x0, #0x18]
L0294  cmp      w20, w8
L0295  b.ge     L0311
L0296  ldr      x8, [x19, #0x10]
L0297  cbz      x8, L0310
L0298  ldr      x2, [x26]
L0299  ldr      x21, [x8, #0x28]
L0300  mov      w1, w20
L0301  bl       ext_00038
L0302  cbz      x21, L0310
L0303  mov      w1, w0
L0304  mov      x0, x21
L0305  mov      x2, xzr
L0306  bl       BattleHeroMgr::OnSelectHero
L0307  ldr      x0, [sp, #8]
L0308  add      w20, w20, #1
L0309  cbnz     x0, L0293
L0310  bl       ext_00011
L0311  ldp      x29, x30, [sp, #0x60]
L0312  ldp      x20, x19, [sp, #0x50]
L0313  ldp      x22, x21, [sp, #0x40]
L0314  ldp      x24, x23, [sp, #0x30]
L0315  ldp      x26, x25, [sp, #0x20]
L0316  ldp      x28, x27, [sp, #0x10]
L0317  add      sp, sp, #0x70
L0318  ret

; 101773  RandomSkillCtrl::RandomSkill(randomType)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x19, ext_00000
L0007  ldrb     w8, [x19, #0xa18]
L0008  mov      w21, w1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0043
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x6e8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x6f0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0xc20]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00137
L0021  ldr      x0, [x0, #0xc40]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0xb8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0x298]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00202
L0030  ldr      x0, [x0, #0x738]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00202
L0033  ldr      x0, [x0, #0x740]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00202
L0036  ldr      x0, [x0, #0x6f8]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00137
L0039  ldr      x0, [x0, #0x458]
L0040  bl       ext_00002
L0041  mov      w8, #1
L0042  strb     w8, [x19, #0xa18]
L0043  mov      x19, x20
L0044  ldr      x8, [x19, #0x70]!
L0045  cbz      x8, L0138
L0046  ldp      w2, w9, [x8, #0x18]
L0047  add      w9, w9, #1
L0048  cmp      w2, #1
L0049  stp      wzr, w9, [x8, #0x18]
L0050  b.lt     L0055
L0051  ldr      x0, [x8, #0x10]
L0052  mov      w1, wzr
L0053  mov      x3, xzr
L0054  bl       ext_00059
L0055  ldr      x9, [x20, #0x88]
L0056  cbz      x9, L0138
L0057  adrp     x8, ext_00137
L0058  ldr      x8, [x8, #0xc20]
L0059  cmp      w21, #2
L0060  b.eq     L0070
L0061  cmp      w21, #1
L0062  b.ne     L0083
L0063  ldr      x1, [x20, #0x30]
L0064  cbz      x1, L0138
L0065  ldr      w9, [x1, #0x18]
L0066  cmp      w9, #5
L0067  b.le     L0078
L0068  mov      w21, #5
L0069  b        L0084
L0070  ldr      x1, [x20, #0x30]
L0071  cbz      x1, L0138
L0072  ldr      w9, [x9, #0x18]
L0073  ldr      w10, [x20, #0xa0]
L0074  ldrsw    x11, [x1, #0x18]
L0075  sub      w21, w10, w9
L0076  cmp      x11, w21, uxtw
L0077  b.gt     L0084
L0078  ldr      x0, [x19]
L0079  cbz      x0, L0138
L0080  ldr      x2, [x8]
L0081  bl       ext_00155
L0082  b        L0130
L0083  mov      w21, wzr
L0084  ldr      x0, [x20, #0x10]
L0085  cbz      x0, L0138
L0086  adrp     x23, ext_00202
L0087  adrp     x24, ext_00202
L0088  adrp     x25, ext_00202
L0089  adrp     x27, ext_00202
L0090  adrp     x28, ext_00137
L0091  adrp     x26, ext_00202
L0092  ldr      x23, [x23, #0x6e8]
L0093  ldr      x24, [x24, #0x738]
L0094  ldr      x25, [x25, #0x6f0]
L0095  ldr      x27, [x27, #0x740]
L0096  ldr      x28, [x28, #0x458]
L0097  ldr      x26, [x26, #0x6f8]
L0098  mov      x1, xzr
L0099  bl       BattlePlayer::get_Context
L0100  ldr      x8, [x23]
L0101  ldr      x22, [x20, #0x30]
L0102  mov      x23, x0
L0103  mov      x0, x8
L0104  bl       ext_00004
L0105  ldr      x2, [x24]
L0106  mov      x1, x20
L0107  mov      x3, xzr
L0108  mov      x24, x0
L0109  bl       ext_00490
L0110  ldr      x0, [x25]
L0111  bl       ext_00004
L0112  ldr      x2, [x27]
L0113  mov      x1, x20
L0114  mov      x3, xzr
L0115  mov      x25, x0
L0116  bl       ext_00491
L0117  ldr      x0, [x28]
L0118  ldr      w8, [x0, #0xe0]
L0119  cbnz     w8, L0121
L0120  bl       ext_00016
L0121  ldr      x7, [x26]
L0122  mov      x0, x23
L0123  mov      x1, x22
L0124  mov      w2, w21
L0125  mov      x3, x24
L0126  mov      x4, x25
L0127  mov      x5, x19
L0128  mov      w6, wzr
L0129  bl       ext_00492
L0130  ldr      x0, [x19]
L0131  ldp      x19, x30, [sp, #0x50]
L0132  ldp      x21, x20, [sp, #0x40]
L0133  ldp      x23, x22, [sp, #0x30]
L0134  ldp      x25, x24, [sp, #0x20]
L0135  ldp      x27, x26, [sp, #0x10]
L0136  ldr      x28, [sp], #0x60
L0137  ret
L0138  bl       ext_00011

; 101774  RandomSkillCtrl::AddRequestRandomSkillQueue(itemId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xa19]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x748]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa58]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xa19]
L0015  ldr      x0, [x19, #0x90]
L0016  cbz      x0, L0065
L0017  adrp     x9, ext_00001
L0018  ldr      x9, [x9, #0xa58]
L0019  ldr      w10, [x0, #0x1c]
L0020  ldr      x8, [x0, #0x10]
L0021  ldr      x9, [x9]
L0022  add      w10, w10, #1
L0023  str      w10, [x0, #0x1c]
L0024  cbz      x8, L0065
L0025  ldrsw    x10, [x0, #0x18]
L0026  ldr      w11, [x8, #0x18]
L0027  cmp      w10, w11
L0028  b.hs     L0034
L0029  add      w9, w10, #1
L0030  add      x8, x8, x10, lsl #2
L0031  str      w9, [x0, #0x18]
L0032  str      w20, [x8, #0x20]
L0033  b        L0039
L0034  ldr      x8, [x9, #0x20]
L0035  mov      w1, w20
L0036  ldr      x8, [x8, #0xc0]
L0037  ldr      x2, [x8, #0x70]
L0038  bl       ext_00037
L0039  ldr      x0, [x19, #0x20]
L0040  cbz      x0, L0065
L0041  adrp     x8, ext_00202
L0042  ldr      x8, [x8, #0x748]
L0043  ldr      x1, [x8]
L0044  bl       ext_00496
L0045  cmp      w0, #1
L0046  b.lt     L0062
L0047  ldr      x0, [x19, #0x10]
L0048  cbz      x0, L0065
L0049  mov      x1, xzr
L0050  bl       BattlePlayer::get_Context
L0051  cbz      x0, L0065
L0052  ldr      x0, [x0, #0x78]
L0053  cbz      x0, L0065
L0054  ldp      x19, x30, [sp, #0x10]
L0055  mov      w1, #0x423
L0056  mov      w3, #1
L0057  mov      w4, #1
L0058  mov      x2, xzr
L0059  mov      x5, xzr
L0060  ldp      x21, x20, [sp], #0x20
L0061  b        Entity::SendVisualEvent
L0062  ldp      x19, x30, [sp, #0x10]
L0063  ldp      x21, x20, [sp], #0x20
L0064  ret
L0065  bl       ext_00011

; 101775  RandomSkillCtrl::RequestRandomSkill(randomType)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xa1a]
L0009  mov      w22, w1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0047
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x6c8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x648]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x650]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0x9b8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0x6d0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0x6d8]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00202
L0031  ldr      x0, [x0, #0x6e0]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00202
L0034  ldr      x0, [x0, #0x360]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00202
L0037  ldr      x0, [x0, #0xb8]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00202
L0040  ldr      x0, [x0, #0xc0]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00202
L0043  ldr      x0, [x0, #0x5f0]
L0044  bl       ext_00002
L0045  mov      w8, #1
L0046  strb     w8, [x20, #0xa1a]
L0047  mov      x0, x19
L0048  mov      w1, w22
L0049  stp      xzr, xzr, [sp]
L0050  bl       RandomSkillCtrl::UpdateRandomLib
L0051  ldr      x8, [x19, #0x30]
L0052  cbz      x8, L0245
L0053  ldr      w8, [x8, #0x18]
L0054  cmp      w8, #1
L0055  b.lt     L0237
L0056  mov      x0, x19
L0057  mov      w1, w22
L0058  bl       RandomSkillCtrl::RandomSkill
L0059  cbz      x0, L0245
L0060  ldr      w8, [x0, #0x18]
L0061  mov      x21, x0
L0062  cmp      w8, #1
L0063  b.lt     L0235
L0064  adrp     x8, ext_00202
L0065  ldr      x8, [x8, #0x5f0]
L0066  ldr      x0, [x8]
L0067  bl       ext_00004
L0068  mov      x20, x0
L0069  bl       RandomSkillData::.ctor
L0070  ldr      w8, [x19, #0x18]
L0071  add      w8, w8, #1
L0072  str      w8, [x19, #0x18]
L0073  cbz      x20, L0245
L0074  str      w8, [x20, #0x10]
L0075  strb     w22, [x20, #0x14]
L0076  ldr      w8, [x21, #0x18]
L0077  cmp      w8, #1
L0078  b.lt     L0191
L0079  adrp     x27, ext_00202
L0080  adrp     x28, ext_00202
L0081  adrp     x29, ext_00202
L0082  ldr      x27, [x27, #0x6c8]
L0083  ldr      x28, [x28, #0xc0]
L0084  ldr      x29, [x29, #0x360]
L0085  mov      x23, xzr
L0086  mov      w22, wzr
L0087  ldr      x0, [x27]
L0088  bl       ext_00004
L0089  mov      x1, xzr
L0090  mov      x24, x0
L0091  bl       ext_00015
L0092  ldr      x2, [x28]
L0093  mov      x0, x21
L0094  mov      w1, w22
L0095  bl       ext_00039
L0096  cbz      x0, L0245
L0097  cbz      x24, L0245
L0098  ldrb     w8, [x0, #0x2c]
L0099  mov      x0, x21
L0100  mov      w1, w22
L0101  strb     w8, [x24, #0x10]
L0102  ldr      x2, [x28]
L0103  bl       ext_00039
L0104  cbz      x0, L0245
L0105  ldr      w2, [x0, #0x28]
L0106  mov      x25, x0
L0107  str      w2, [x24, #0x14]
L0108  ldr      x8, [x0, #0x20]
L0109  cbz      x8, L0245
L0110  ldr      w9, [x8, #0x18]
L0111  cbz      w9, L0246
L0112  ldr      w9, [x8, #0x20]
L0113  str      w9, [x24, #0x18]
L0114  ldr      w9, [x19, #0x9c]
L0115  cmp      w9, #2
L0116  b.ne     L0140
L0117  ldr      w1, [x8, #0x20]
L0118  mov      x0, x19
L0119  bl       RandomSkillCtrl::GetTwoStateSkillId
L0120  cbz      w0, L0140
L0121  mov      w26, w0
L0122  cbnz     x23, L0133
L0123  adrp     x8, ext_00202
L0124  ldr      x8, [x8, #0x6e0]
L0125  ldr      x0, [x8]
L0126  bl       ext_00004
L0127  adrp     x8, ext_00202
L0128  ldr      x8, [x8, #0x6d8]
L0129  mov      x23, x0
L0130  ldr      x1, [x8]
L0131  bl       ext_00497
L0132  cbz      x23, L0245
L0133  adrp     x8, ext_00202
L0134  ldr      x8, [x8, #0x6d0]
L0135  mov      x0, x23
L0136  mov      w1, w26
L0137  ldr      x2, [x8]
L0138  bl       ext_00498
L0139  tbz      w0, #0, L0164
L0140  add      x2, sp, #0xc
L0141  add      x3, sp, #8
L0142  mov      x0, x19
L0143  mov      x1, x25
L0144  bl       RandomSkillCtrl::IsCanDirectUpSkillLv
L0145  tst      w0, #0xff
L0146  strb     w0, [x24, #0x1d]
L0147  b.eq     L0152
L0148  ldr      w8, [sp, #0xc]
L0149  str      w8, [x24, #0x14]
L0150  ldr      w8, [sp, #8]
L0151  str      w8, [x24, #0x18]
L0152  add      x2, sp, #4
L0153  mov      x3, sp
L0154  mov      x0, x19
L0155  mov      x1, x25
L0156  bl       RandomSkillCtrl::IsCanOneUpFourSkillLv
L0157  and      w8, w0, #1
L0158  strb     w8, [x24, #0x1e]
L0159  tbz      w0, #0, L0164
L0160  ldr      w8, [sp, #4]
L0161  str      w8, [x24, #0x14]
L0162  ldr      w8, [sp]
L0163  str      w8, [x24, #0x18]
L0164  strb     wzr, [x24, #0x1c]
L0165  ldr      x0, [x20, #0x18]
L0166  cbz      x0, L0245
L0167  ldr      w10, [x0, #0x1c]
L0168  ldr      x8, [x0, #0x10]
L0169  ldr      x9, [x29]
L0170  add      w10, w10, #1
L0171  str      w10, [x0, #0x1c]
L0172  cbz      x8, L0245
L0173  ldrsw    x10, [x0, #0x18]
L0174  ldr      w11, [x8, #0x18]
L0175  cmp      w10, w11
L0176  b.hs     L0182
L0177  add      w9, w10, #1
L0178  add      x8, x8, x10, lsl #3
L0179  str      w9, [x0, #0x18]
L0180  str      x24, [x8, #0x20]
L0181  b        L0187
L0182  ldr      x8, [x9, #0x20]
L0183  mov      x1, x24
L0184  ldr      x8, [x8, #0xc0]
L0185  ldr      x2, [x8, #0x70]
L0186  bl       ext_00075
L0187  ldr      w8, [x21, #0x18]
L0188  add      w22, w22, #1
L0189  cmp      w22, w8
L0190  b.lt     L0087
L0191  ldr      x0, [x19, #0x20]
L0192  cbz      x0, L0245
L0193  adrp     x8, ext_00202
L0194  ldr      x8, [x8, #0x648]
L0195  ldr      w1, [x20, #0x10]
L0196  adrp     x22, ext_00191
L0197  adrp     x21, ext_00202
L0198  ldr      x3, [x8]
L0199  ldr      x22, [x22, #0x9b8]
L0200  ldr      x21, [x21, #0x650]
L0201  mov      x2, x20
L0202  bl       ext_00033
L0203  ldr      x0, [x22]
L0204  ldr      w8, [x0, #0xe0]
L0205  cbnz     w8, L0207
L0206  bl       ext_00016
L0207  ldr      x1, [x21]
L0208  mov      w0, #0x3f3
L0209  bl       ext_00258
L0210  ldr      x8, [x19, #0x10]
L0211  cbz      x8, L0245
L0212  mov      x21, x0
L0213  cbz      x0, L0245
L0214  ldr      x8, [x8, #0x18]
L0215  mov      x0, x20
L0216  str      x8, [x21, #0x10]
L0217  bl       RandomSkillData::Clone
L0218  str      x0, [x21, #0x18]
L0219  strb     wzr, [x21, #0x20]
L0220  ldr      x0, [x19, #0x10]
L0221  cbz      x0, L0245
L0222  mov      x1, xzr
L0223  bl       BattlePlayer::get_Context
L0224  cbz      x0, L0245
L0225  ldr      x0, [x0, #0x78]
L0226  cbz      x0, L0245
L0227  mov      w1, #0x3f3
L0228  mov      x2, x21
L0229  mov      w3, wzr
L0230  mov      w4, wzr
L0231  mov      x5, xzr
L0232  bl       Entity::SendVisualEvent
L0233  strb     wzr, [x19, #0x98]
L0234  b        L0237
L0235  mov      x0, x19
L0236  bl       RandomSkillCtrl::TryPickDropItem
L0237  ldp      x29, x30, [sp, #0x60]
L0238  ldp      x20, x19, [sp, #0x50]
L0239  ldp      x22, x21, [sp, #0x40]
L0240  ldp      x24, x23, [sp, #0x30]
L0241  ldp      x26, x25, [sp, #0x20]
L0242  ldp      x28, x27, [sp, #0x10]
L0243  add      sp, sp, #0x70
L0244  ret
L0245  bl       ext_00011
L0246  bl       ext_00012

; 101776  RandomSkillCtrl::TryPickDropItem()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa1b]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0x388]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xa1b]
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0026
L0013  ldr      x0, [x8, #0x48]
L0014  cbz      x0, L0026
L0015  ldr      x8, [x0, #0x20]
L0016  cbz      x8, L0026
L0017  ldr      w8, [x8, #0x18]
L0018  cmp      w8, #1
L0019  b.lt     L0023
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldr      x20, [sp], #0x20
L0022  b        BattleDropItemMgr::ClickDropItem
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldr      x20, [sp], #0x20
L0025  ret
L0026  bl       ext_00011

; 101777  RandomSkillCtrl::SetCanRandomSkillState(canRandomSkill)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x98]
L0002  ret

; 101778  RandomSkillCtrl::RequestReRandSkill(reRandType, gid, skillIdx, skillIdx2)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x24, ext_00000
L0008  ldrb     w8, [x24, #0xa1c]
L0009  mov      w20, w4
L0010  mov      w21, w3
L0011  mov      w23, w2
L0012  mov      w22, w1
L0013  mov      x19, x0
L0014  tbnz     w8, #0, L0062
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x648]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x768]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0x770]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0x650]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00191
L0028  ldr      x0, [x0, #0x9b8]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00202
L0031  ldr      x0, [x0, #0x6d0]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00202
L0034  ldr      x0, [x0, #0x6d8]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00202
L0037  ldr      x0, [x0, #0x6e0]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00202
L0040  ldr      x0, [x0, #0x360]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00202
L0043  ldr      x0, [x0, #0x380]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00202
L0046  ldr      x0, [x0, #0xb8]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00202
L0049  ldr      x0, [x0, #0x298]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00202
L0052  ldr      x0, [x0, #0xc0]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00202
L0055  ldr      x0, [x0, #0x2a0]
L0056  bl       ext_00002
L0057  adrp     x0, ext_00202
L0058  ldr      x0, [x0, #0x5f0]
L0059  bl       ext_00002
L0060  mov      w8, #1
L0061  strb     w8, [x24, #0xa1c]
L0062  and      w8, w22, #0xff
L0063  cmp      w8, #2
L0064  stp      xzr, xzr, [sp]
L0065  b.eq     L0073
L0066  ldr      x0, [x19, #0x10]
L0067  cbz      x0, L0325
L0068  ldr      w24, [x0, #0xb8]
L0069  mov      x1, xzr
L0070  bl       BattlePlayer::GetMaxRerandSkillCnt
L0071  cmp      w24, w0
L0072  b.ge     L0317
L0073  ldr      x0, [x19, #0x20]
L0074  cbz      x0, L0325
L0075  adrp     x8, ext_00202
L0076  ldr      x8, [x8, #0x770]
L0077  add      x2, sp, #8
L0078  mov      w1, w23
L0079  ldr      x3, [x8]
L0080  bl       ext_00032
L0081  tbz      w0, #0, L0317
L0082  ldr      x0, [x19, #0x20]
L0083  cbz      x0, L0325
L0084  adrp     x8, ext_00202
L0085  ldr      x8, [x8, #0x768]
L0086  mov      w1, w23
L0087  ldr      x2, [x8]
L0088  bl       ext_00116
L0089  ldr      x0, [x19, #0x10]
L0090  cbz      x0, L0325
L0091  and      w8, w22, #0xff
L0092  cmp      w8, #2
L0093  b.ne     L0097
L0094  mov      x1, xzr
L0095  bl       BattlePlayer::UseAdRedRandSkill
L0096  b        L0100
L0097  ldr      w8, [x0, #0xb8]
L0098  add      w8, w8, #1
L0099  str      w8, [x0, #0xb8]
L0100  ldr      x1, [sp, #8]
L0101  mov      x0, x19
L0102  mov      w2, w21
L0103  mov      w3, w20
L0104  bl       RandomSkillCtrl::CollectLockSkill
L0105  ldr      x8, [sp, #8]
L0106  cbz      x8, L0325
L0107  ldrb     w1, [x8, #0x14]
L0108  adrp     x22, ext_00202
L0109  ldr      x22, [x22, #0x5f0]
L0110  mov      x0, x19
L0111  bl       RandomSkillCtrl::UpdateRandomLib
L0112  mov      x0, x19
L0113  bl       RandomSkillCtrl::RemoveSkillFromLib
L0114  ldr      x0, [x22]
L0115  bl       ext_00004
L0116  mov      x22, x0
L0117  bl       RandomSkillData::.ctor
L0118  ldr      w8, [x19, #0x18]
L0119  add      w8, w8, #1
L0120  str      w8, [x19, #0x18]
L0121  cbz      x22, L0325
L0122  str      w8, [x22, #0x10]
L0123  ldr      x8, [sp, #8]
L0124  cbz      x8, L0325
L0125  ldrb     w1, [x8, #0x14]
L0126  mov      x0, x19
L0127  strb     w1, [x22, #0x14]
L0128  bl       RandomSkillCtrl::RandomSkill
L0129  str      xzr, [sp]
L0130  ldr      w8, [x19, #0xa0]
L0131  cbz      w8, L0259
L0132  adrp     x28, ext_00202
L0133  adrp     x29, ext_00202
L0134  ldr      x28, [x28, #0x2a0]
L0135  ldr      x29, [x29, #0x360]
L0136  mov      x23, x0
L0137  mov      w24, wzr
L0138  mov      w25, wzr
L0139  cmp      w21, w25
L0140  b.eq     L0175
L0141  cmp      w20, w25
L0142  b.eq     L0175
L0143  cbz      x23, L0325
L0144  ldr      w8, [x23, #0x18]
L0145  cmp      w24, w8
L0146  b.ge     L0254
L0147  adrp     x8, ext_00202
L0148  ldr      x8, [x8, #0xc0]
L0149  mov      x0, x23
L0150  mov      w1, w24
L0151  ldr      x2, [x8]
L0152  bl       ext_00039
L0153  mov      x1, x0
L0154  mov      x2, sp
L0155  mov      x0, x19
L0156  bl       RandomSkillCtrl::CreateSkillData
L0157  ldr      x8, [x22, #0x18]
L0158  cbz      x8, L0325
L0159  ldr      w11, [x8, #0x1c]
L0160  ldr      x9, [x8, #0x10]
L0161  ldr      x10, [x29]
L0162  add      w11, w11, #1
L0163  str      w11, [x8, #0x1c]
L0164  cbz      x9, L0325
L0165  ldrsw    x11, [x8, #0x18]
L0166  ldr      w12, [x9, #0x18]
L0167  mov      x1, x0
L0168  cmp      w11, w12
L0169  b.hs     L0215
L0170  add      w10, w11, #1
L0171  add      x9, x9, x11, lsl #3
L0172  str      w10, [x8, #0x18]
L0173  str      x1, [x9, #0x20]
L0174  b        L0220
L0175  tbnz     w25, #0x1f, L0254
L0176  ldr      x8, [sp, #8]
L0177  cbz      x8, L0325
L0178  ldr      x0, [x8, #0x18]
L0179  cbz      x0, L0325
L0180  ldr      w8, [x0, #0x18]
L0181  cmp      w25, w8
L0182  b.ge     L0254
L0183  ldr      x2, [x28]
L0184  mov      w1, w25
L0185  bl       ext_00039
L0186  cbz      x0, L0325
L0187  mov      w8, #1
L0188  strb     w8, [x0, #0x1c]
L0189  ldr      x8, [sp, #8]
L0190  mov      x26, x0
L0191  cbz      x8, L0325
L0192  ldr      x0, [x8, #0x18]
L0193  cbz      x0, L0325
L0194  ldr      x2, [x28]
L0195  ldr      x27, [x22, #0x18]
L0196  mov      w1, w25
L0197  bl       ext_00039
L0198  cbz      x27, L0325
L0199  ldr      w10, [x27, #0x1c]
L0200  ldr      x8, [x27, #0x10]
L0201  ldr      x9, [x29]
L0202  add      w10, w10, #1
L0203  str      w10, [x27, #0x1c]
L0204  cbz      x8, L0325
L0205  ldrsw    x10, [x27, #0x18]
L0206  ldr      w11, [x8, #0x18]
L0207  mov      x1, x0
L0208  cmp      w10, w11
L0209  b.hs     L0222
L0210  add      w9, w10, #1
L0211  add      x8, x8, x10, lsl #3
L0212  str      w9, [x27, #0x18]
L0213  str      x1, [x8, #0x20]
L0214  b        L0227
L0215  ldr      x9, [x10, #0x20]
L0216  mov      x0, x8
L0217  ldr      x9, [x9, #0xc0]
L0218  ldr      x2, [x9, #0x70]
L0219  bl       ext_00075
L0220  add      w24, w24, #1
L0221  b        L0254
L0222  ldr      x8, [x9, #0x20]
L0223  mov      x0, x27
L0224  ldr      x8, [x8, #0xc0]
L0225  ldr      x2, [x8, #0x70]
L0226  bl       ext_00075
L0227  ldr      w8, [x19, #0x9c]
L0228  cmp      w8, #2
L0229  b.ne     L0254
L0230  ldp      w2, w1, [x26, #0x14]
L0231  mov      x0, x19
L0232  bl       RandomSkillCtrl::GetTwoStateSkillId
L0233  cbz      w0, L0254
L0234  ldr      x27, [sp]
L0235  mov      w26, w0
L0236  cbnz     x27, L0248
L0237  adrp     x8, ext_00202
L0238  ldr      x8, [x8, #0x6e0]
L0239  ldr      x0, [x8]
L0240  bl       ext_00004
L0241  adrp     x8, ext_00202
L0242  ldr      x8, [x8, #0x6d8]
L0243  mov      x27, x0
L0244  ldr      x1, [x8]
L0245  bl       ext_00497
L0246  str      x27, [sp]
L0247  cbz      x27, L0325
L0248  adrp     x8, ext_00202
L0249  ldr      x8, [x8, #0x6d0]
L0250  mov      x0, x27
L0251  mov      w1, w26
L0252  ldr      x2, [x8]
L0253  bl       ext_00498
L0254  ldr      w8, [x19, #0xa0]
L0255  add      w25, w25, #1
L0256  sxtw     x9, w25
L0257  cmp      x9, x8
L0258  b.lt     L0139
L0259  ldr      x1, [sp, #8]
L0260  mov      x0, x19
L0261  mov      x2, x22
L0262  bl       RandomSkillCtrl::TryReplaceOneSkillIfSame
L0263  ldr      x8, [x19, #0x88]
L0264  cbz      x8, L0325
L0265  ldp      w2, w9, [x8, #0x18]
L0266  add      w9, w9, #1
L0267  cmp      w2, #1
L0268  stp      wzr, w9, [x8, #0x18]
L0269  b.lt     L0274
L0270  ldr      x0, [x8, #0x10]
L0271  mov      w1, wzr
L0272  mov      x3, xzr
L0273  bl       ext_00059
L0274  ldr      x0, [x19, #0x20]
L0275  cbz      x0, L0325
L0276  adrp     x8, ext_00202
L0277  ldr      x8, [x8, #0x648]
L0278  ldr      w1, [x22, #0x10]
L0279  adrp     x21, ext_00191
L0280  adrp     x20, ext_00202
L0281  ldr      x3, [x8]
L0282  ldr      x21, [x21, #0x9b8]
L0283  ldr      x20, [x20, #0x650]
L0284  mov      x2, x22
L0285  bl       ext_00033
L0286  ldr      x0, [x21]
L0287  ldr      w8, [x0, #0xe0]
L0288  cbnz     w8, L0290
L0289  bl       ext_00016
L0290  ldr      x1, [x20]
L0291  mov      w0, #0x3f3
L0292  bl       ext_00258
L0293  ldr      x8, [x19, #0x10]
L0294  cbz      x8, L0325
L0295  mov      x20, x0
L0296  cbz      x0, L0325
L0297  ldr      x8, [x8, #0x18]
L0298  mov      x0, x22
L0299  str      x8, [x20, #0x10]
L0300  bl       RandomSkillData::Clone
L0301  mov      w8, #1
L0302  str      x0, [x20, #0x18]
L0303  strb     w8, [x20, #0x20]
L0304  ldr      x0, [x19, #0x10]
L0305  cbz      x0, L0325
L0306  mov      x1, xzr
L0307  bl       BattlePlayer::get_Context
L0308  cbz      x0, L0325
L0309  ldr      x0, [x0, #0x78]
L0310  cbz      x0, L0325
L0311  mov      w1, #0x3f3
L0312  mov      x2, x20
L0313  mov      w3, wzr
L0314  mov      w4, wzr
L0315  mov      x5, xzr
L0316  bl       Entity::SendVisualEvent
L0317  ldp      x29, x30, [sp, #0x60]
L0318  ldp      x20, x19, [sp, #0x50]
L0319  ldp      x22, x21, [sp, #0x40]
L0320  ldp      x24, x23, [sp, #0x30]
L0321  ldp      x26, x25, [sp, #0x20]
L0322  ldp      x28, x27, [sp, #0x10]
L0323  add      sp, sp, #0x70
L0324  ret
L0325  bl       ext_00011

; 101779  RandomSkillCtrl::CreateSkillData(randomConfig, twoStateIdHashSet)
L0000  sub      sp, sp, #0x50
L0001  str      x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00000
L0006  adrp     x21, ext_00202
L0007  ldrb     w8, [x23, #0xa1d]
L0008  ldr      x21, [x21, #0x6c8]
L0009  mov      x22, x2
L0010  mov      x19, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0027
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x6c8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x6d0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x6d8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x6e0]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x23, #0xa1d]
L0027  ldr      x0, [x21]
L0028  str      xzr, [sp, #0x18]
L0029  str      xzr, [sp, #8]
L0030  bl       ext_00004
L0031  mov      x1, xzr
L0032  mov      x21, x0
L0033  bl       ext_00015
L0034  cbz      x19, L0106
L0035  cbz      x21, L0106
L0036  ldrb     w8, [x19, #0x2c]
L0037  strb     w8, [x21, #0x10]
L0038  ldr      w2, [x19, #0x28]
L0039  str      w2, [x21, #0x14]
L0040  ldr      x8, [x19, #0x20]
L0041  cbz      x8, L0106
L0042  ldr      w9, [x8, #0x18]
L0043  cbz      w9, L0107
L0044  ldr      w9, [x8, #0x20]
L0045  str      w9, [x21, #0x18]
L0046  ldr      w9, [x20, #0x9c]
L0047  cmp      w9, #2
L0048  b.ne     L0074
L0049  ldr      w1, [x8, #0x20]
L0050  mov      x0, x20
L0051  bl       RandomSkillCtrl::GetTwoStateSkillId
L0052  cbz      w0, L0074
L0053  ldr      x24, [x22]
L0054  mov      w23, w0
L0055  cbnz     x24, L0067
L0056  adrp     x8, ext_00202
L0057  ldr      x8, [x8, #0x6e0]
L0058  adrp     x24, ext_00202
L0059  ldr      x0, [x8]
L0060  ldr      x24, [x24, #0x6d8]
L0061  bl       ext_00004
L0062  ldr      x1, [x24]
L0063  mov      x24, x0
L0064  bl       ext_00497
L0065  str      x24, [x22]
L0066  cbz      x24, L0106
L0067  adrp     x8, ext_00202
L0068  ldr      x8, [x8, #0x6d0]
L0069  mov      x0, x24
L0070  mov      w1, w23
L0071  ldr      x2, [x8]
L0072  bl       ext_00498
L0073  tbz      w0, #0, L0098
L0074  add      x2, sp, #0x1c
L0075  add      x3, sp, #0x18
L0076  mov      x0, x20
L0077  mov      x1, x19
L0078  bl       RandomSkillCtrl::IsCanDirectUpSkillLv
L0079  tst      w0, #0xff
L0080  strb     w0, [x21, #0x1d]
L0081  b.eq     L0086
L0082  ldr      w8, [sp, #0x1c]
L0083  str      w8, [x21, #0x14]
L0084  ldr      w8, [sp, #0x18]
L0085  str      w8, [x21, #0x18]
L0086  add      x2, sp, #0xc
L0087  add      x3, sp, #8
L0088  mov      x0, x20
L0089  mov      x1, x19
L0090  bl       RandomSkillCtrl::IsCanOneUpFourSkillLv
L0091  and      w8, w0, #1
L0092  strb     w8, [x21, #0x1e]
L0093  tbz      w0, #0, L0098
L0094  ldr      w8, [sp, #0xc]
L0095  str      w8, [x21, #0x14]
L0096  ldr      w8, [sp, #8]
L0097  str      w8, [x21, #0x18]
L0098  strb     wzr, [x21, #0x1c]
L0099  mov      x0, x21
L0100  ldp      x19, x30, [sp, #0x40]
L0101  ldp      x21, x20, [sp, #0x30]
L0102  ldp      x23, x22, [sp, #0x20]
L0103  ldr      x24, [sp, #0x10]
L0104  add      sp, sp, #0x50
L0105  ret
L0106  bl       ext_00011
L0107  bl       ext_00012

; 101780  RandomSkillCtrl::TryReplaceOneSkillIfSame(oldData, newData)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x22, ext_00000
L0008  ldrb     w8, [x22, #0xa1e]
L0009  mov      x19, x2
L0010  mov      x21, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0054
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x558]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0xc28]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0xc18]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00023
L0023  ldr      x0, [x0, #0x588]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0xb8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00202
L0029  ldr      x0, [x0, #0x298]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00023
L0032  ldr      x0, [x0, #0x538]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00202
L0035  ldr      x0, [x0, #0xc0]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00202
L0038  ldr      x0, [x0, #0x2a0]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00023
L0041  ldr      x0, [x0, #0x548]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00202
L0044  ldr      x0, [x0, #0x780]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00023
L0047  ldr      x0, [x0, #0x580]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00137
L0050  ldr      x0, [x0, #0xc10]
L0051  bl       ext_00002
L0052  mov      w8, #1
L0053  strb     w8, [x22, #0xa1e]
L0054  mov      x0, x20
L0055  mov      x1, x21
L0056  mov      x2, x19
L0057  str      xzr, [sp, #8]
L0058  bl       RandomSkillCtrl::IsSameSkillPlan
L0059  tbz      w0, #0, L0236
L0060  adrp     x8, ext_00023
L0061  ldr      x8, [x8, #0x580]
L0062  adrp     x21, ext_00023
L0063  adrp     x22, ext_00137
L0064  adrp     x23, ext_00137
L0065  ldr      x0, [x8]
L0066  ldr      x21, [x21, #0x588]
L0067  ldr      x22, [x22, #0xc10]
L0068  ldr      x23, [x23, #0xc18]
L0069  bl       ext_00004
L0070  ldr      x1, [x21]
L0071  mov      x21, x0
L0072  bl       ext_00095
L0073  ldr      x0, [x22]
L0074  bl       ext_00004
L0075  ldr      x1, [x23]
L0076  mov      x22, x0
L0077  bl       ext_00055
L0078  cbz      x19, L0244
L0079  ldr      x0, [x19, #0x18]
L0080  cbz      x0, L0244
L0081  adrp     x25, ext_00202
L0082  adrp     x27, ext_00202
L0083  adrp     x29, ext_00023
L0084  adrp     x26, ext_00137
L0085  adrp     x28, ext_00023
L0086  ldr      x25, [x25, #0x2a0]
L0087  ldr      x27, [x27, #0xc0]
L0088  ldr      x29, [x29, #0x558]
L0089  ldr      x26, [x26, #0xc28]
L0090  ldr      x28, [x28, #0x548]
L0091  mov      w23, wzr
L0092  ldr      w8, [x0, #0x18]
L0093  cmp      w23, w8
L0094  b.ge     L0173
L0095  ldr      x2, [x25]
L0096  mov      w1, w23
L0097  bl       ext_00039
L0098  cbz      x0, L0244
L0099  ldrb     w8, [x0, #0x1c]
L0100  cbnz     w8, L0169
L0101  ldr      x0, [x20, #0x30]
L0102  cbz      x0, L0244
L0103  mov      w24, wzr
L0104  ldr      w8, [x0, #0x18]
L0105  cmp      w24, w8
L0106  b.ge     L0169
L0107  ldr      x2, [x27]
L0108  mov      w1, w24
L0109  bl       ext_00039
L0110  mov      x3, x0
L0111  mov      x0, x20
L0112  mov      x1, x19
L0113  mov      w2, w23
L0114  bl       RandomSkillCtrl::CanUseAsReplacement
L0115  tbz      w0, #0, L0165
L0116  cbz      x21, L0244
L0117  ldr      w10, [x21, #0x1c]
L0118  ldr      x8, [x21, #0x10]
L0119  ldr      x9, [x29]
L0120  add      w10, w10, #1
L0121  str      w10, [x21, #0x1c]
L0122  cbz      x8, L0244
L0123  ldrsw    x10, [x21, #0x18]
L0124  ldr      w11, [x8, #0x18]
L0125  cmp      w10, w11
L0126  b.hs     L0132
L0127  add      w9, w10, #1
L0128  add      x8, x8, x10, lsl #2
L0129  str      w9, [x21, #0x18]
L0130  str      w23, [x8, #0x20]
L0131  b        L0138
L0132  ldr      x8, [x9, #0x20]
L0133  mov      x0, x21
L0134  mov      w1, w23
L0135  ldr      x8, [x8, #0xc0]
L0136  ldr      x2, [x8, #0x70]
L0137  bl       ext_00088
L0138  ldr      x0, [x20, #0x30]
L0139  cbz      x0, L0244
L0140  ldr      x2, [x27]
L0141  mov      w1, w24
L0142  bl       ext_00039
L0143  cbz      x22, L0244
L0144  ldr      w10, [x22, #0x1c]
L0145  ldr      x8, [x22, #0x10]
L0146  ldr      x9, [x26]
L0147  add      w10, w10, #1
L0148  str      w10, [x22, #0x1c]
L0149  cbz      x8, L0244
L0150  ldrsw    x10, [x22, #0x18]
L0151  ldr      w11, [x8, #0x18]
L0152  mov      x1, x0
L0153  cmp      w10, w11
L0154  b.hs     L0160
L0155  add      w9, w10, #1
L0156  add      x8, x8, x10, lsl #3
L0157  str      w9, [x22, #0x18]
L0158  str      x1, [x8, #0x20]
L0159  b        L0165
L0160  ldr      x8, [x9, #0x20]
L0161  mov      x0, x22
L0162  ldr      x8, [x8, #0xc0]
L0163  ldr      x2, [x8, #0x70]
L0164  bl       ext_00075
L0165  ldr      x0, [x20, #0x30]
L0166  add      w24, w24, #1
L0167  cbnz     x0, L0104
L0168  b        L0244
L0169  ldr      x0, [x19, #0x18]
L0170  add      w23, w23, #1
L0171  cbnz     x0, L0092
L0172  b        L0244
L0173  cbz      x21, L0244
L0174  ldr      w8, [x21, #0x18]
L0175  cmp      w8, #1
L0176  b.lt     L0236
L0177  ldr      x0, [x20, #0x10]
L0178  cbz      x0, L0244
L0179  mov      x1, xzr
L0180  bl       BattlePlayer::get_Context
L0181  cbz      x0, L0244
L0182  ldr      x0, [x0, #0x30]
L0183  cbz      x0, L0244
L0184  ldr      w2, [x21, #0x18]
L0185  mov      w1, wzr
L0186  mov      x3, xzr
L0187  bl       TSRandom::Next
L0188  ldr      w8, [x21, #0x18]
L0189  cmp      w8, #1
L0190  b.lt     L0236
L0191  mov      w23, w0
L0192  mov      w26, wzr
L0193  ldr      x2, [x28]
L0194  add      w9, w23, w26
L0195  sdiv     w10, w9, w8
L0196  msub     w25, w10, w8, w9
L0197  mov      x0, x21
L0198  mov      w1, w25
L0199  bl       ext_00193
L0200  mov      w24, w0
L0201  add      x3, sp, #8
L0202  mov      x0, x20
L0203  mov      x1, x19
L0204  mov      w2, w24
L0205  str      xzr, [sp, #8]
L0206  bl       RandomSkillCtrl::CollectTwoStateId
L0207  cbz      x22, L0244
L0208  ldr      x2, [x27]
L0209  mov      x0, x22
L0210  mov      w1, w25
L0211  bl       ext_00039
L0212  mov      x1, x0
L0213  add      x2, sp, #8
L0214  mov      x0, x20
L0215  bl       RandomSkillCtrl::CreateSkillData
L0216  mov      x25, x0
L0217  mov      x0, x20
L0218  mov      x1, x19
L0219  mov      w2, w24
L0220  mov      x3, x25
L0221  bl       RandomSkillCtrl::CanUseAsReplacement
L0222  tbnz     w0, #0, L0228
L0223  ldr      w8, [x21, #0x18]
L0224  add      w26, w26, #1
L0225  cmp      w26, w8
L0226  b.lt     L0193
L0227  b        L0236
L0228  ldr      x0, [x19, #0x18]
L0229  cbz      x0, L0244
L0230  adrp     x8, ext_00202
L0231  ldr      x8, [x8, #0x780]
L0232  mov      w1, w24
L0233  mov      x2, x25
L0234  ldr      x3, [x8]
L0235  bl       ext_00085
L0236  ldp      x29, x30, [sp, #0x60]
L0237  ldp      x20, x19, [sp, #0x50]
L0238  ldp      x22, x21, [sp, #0x40]
L0239  ldp      x24, x23, [sp, #0x30]
L0240  ldp      x26, x25, [sp, #0x20]
L0241  ldp      x28, x27, [sp, #0x10]
L0242  add      sp, sp, #0x70
L0243  ret
L0244  bl       ext_00011

; 101781  RandomSkillCtrl::IsSameSkillPlan(oldData, newData)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0xa1f]
L0007  mov      x19, x2
L0008  mov      x20, x1
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00017
L0011  ldr      x0, [x0, #0xd60]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x298]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x2a0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0xa1f]
L0021  cbz      x20, L0085
L0022  ldr      x8, [x20, #0x18]
L0023  cbz      x8, L0085
L0024  cbz      x19, L0085
L0025  ldr      x9, [x19, #0x18]
L0026  cbz      x9, L0085
L0027  ldr      w1, [x8, #0x18]
L0028  ldr      w8, [x9, #0x18]
L0029  cmp      w1, w8
L0030  b.ne     L0086
L0031  adrp     x8, ext_00017
L0032  ldr      x8, [x8, #0xd60]
L0033  ldr      x0, [x8]
L0034  bl       ext_00007
L0035  ldr      x8, [x20, #0x18]
L0036  cbz      x8, L0085
L0037  adrp     x25, ext_00202
L0038  ldr      x25, [x25, #0x2a0]
L0039  mov      x21, x0
L0040  mov      w22, wzr
L0041  add      x26, x0, #0x20
L0042  mov      w27, #1
L0043  ldr      w8, [x8, #0x18]
L0044  cmp      w22, w8
L0045  b.ge     L0093
L0046  ldr      x8, [x19, #0x18]
L0047  cbz      x8, L0085
L0048  mov      x23, xzr
L0049  ldrsw    x9, [x8, #0x18]
L0050  cmp      x23, x9
L0051  b.ge     L0086
L0052  cbz      x21, L0085
L0053  ldr      w9, [x21, #0x18]
L0054  cmp      x23, x9
L0055  b.hs     L0095
L0056  ldrb     w9, [x26, x23]
L0057  cbnz     w9, L0075
L0058  ldr      x0, [x20, #0x18]
L0059  cbz      x0, L0085
L0060  ldr      x2, [x25]
L0061  mov      w1, w22
L0062  bl       ext_00039
L0063  ldr      x8, [x19, #0x18]
L0064  cbz      x8, L0085
L0065  ldr      x2, [x25]
L0066  mov      x24, x0
L0067  mov      x0, x8
L0068  mov      w1, w23
L0069  bl       ext_00039
L0070  mov      x1, x24
L0071  mov      x2, x0
L0072  bl       RandomSkillCtrl::IsSameSkillOption
L0073  tbnz     w0, #0, L0078
L0074  ldr      x8, [x19, #0x18]
L0075  add      x23, x23, #1
L0076  cbnz     x8, L0049
L0077  b        L0085
L0078  ldr      w8, [x21, #0x18]
L0079  cmp      w23, w8
L0080  b.hs     L0095
L0081  strb     w27, [x26, x23]
L0082  ldr      x8, [x20, #0x18]
L0083  add      w22, w22, #1
L0084  cbnz     x8, L0043
L0085  bl       ext_00011
L0086  mov      w0, wzr
L0087  ldp      x19, x30, [sp, #0x40]
L0088  ldp      x21, x20, [sp, #0x30]
L0089  ldp      x23, x22, [sp, #0x20]
L0090  ldp      x25, x24, [sp, #0x10]
L0091  ldp      x27, x26, [sp], #0x50
L0092  ret
L0093  mov      w0, #1
L0094  b        L0087
L0095  bl       ext_00012

; 101782  RandomSkillCtrl::IsSameSkillOption(a, b)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0027
L0002  cbz      x2, L0027
L0003  ldrb     w8, [x1, #0x10]
L0004  ldrb     w9, [x2, #0x10]
L0005  cmp      w8, w9
L0006  b.ne     L0024
L0007  ldr      w8, [x1, #0x14]
L0008  ldr      w9, [x2, #0x14]
L0009  cmp      w8, w9
L0010  b.ne     L0024
L0011  ldr      w8, [x1, #0x18]
L0012  ldr      w9, [x2, #0x18]
L0013  cmp      w8, w9
L0014  b.ne     L0024
L0015  ldrb     w8, [x1, #0x1d]
L0016  ldrb     w9, [x2, #0x1d]
L0017  cmp      w8, w9
L0018  b.ne     L0024
L0019  ldrb     w8, [x1, #0x1e]
L0020  ldrb     w9, [x2, #0x1e]
L0021  cmp      w8, w9
L0022  cset     w0, eq
L0023  b        L0025
L0024  mov      w0, wzr
L0025  ldr      x30, [sp], #0x10
L0026  ret
L0027  bl       ext_00011

; 101783  RandomSkillCtrl::IsSameSkillOption(skillData, randomConfig)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0023
L0002  cbz      x2, L0023
L0003  ldrb     w8, [x1, #0x10]
L0004  ldrb     w9, [x2, #0x2c]
L0005  cmp      w8, w9
L0006  b.ne     L0020
L0007  ldr      w8, [x1, #0x14]
L0008  ldr      w9, [x2, #0x28]
L0009  cmp      w8, w9
L0010  b.ne     L0020
L0011  ldr      x8, [x2, #0x20]
L0012  cbz      x8, L0023
L0013  ldr      w9, [x8, #0x18]
L0014  cbz      w9, L0024
L0015  ldr      w9, [x1, #0x18]
L0016  ldr      w8, [x8, #0x20]
L0017  cmp      w9, w8
L0018  cset     w0, eq
L0019  b        L0021
L0020  mov      w0, wzr
L0021  ldr      x30, [sp], #0x10
L0022  ret
L0023  bl       ext_00011
L0024  bl       ext_00012

; 101784  RandomSkillCtrl::CanUseAsReplacement(newData, replaceIndex, randomConfig)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xa20]
L0006  mov      x22, x3
L0007  mov      w19, w2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x298]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x2a0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0xa20]
L0019  cbz      x20, L0049
L0020  ldr      x0, [x20, #0x18]
L0021  cbz      x0, L0049
L0022  adrp     x24, ext_00202
L0023  ldr      x24, [x24, #0x2a0]
L0024  mov      w1, w19
L0025  ldr      x2, [x24]
L0026  bl       ext_00039
L0027  mov      x1, x0
L0028  mov      x2, x22
L0029  bl       RandomSkillCtrl::IsSameSkillOption
L0030  tbnz     w0, #0, L0085
L0031  ldr      x0, [x20, #0x18]
L0032  cbz      x0, L0049
L0033  mov      w23, wzr
L0034  ldr      w8, [x0, #0x18]
L0035  cmp      w23, w8
L0036  b.ge     L0050
L0037  cmp      w19, w23
L0038  b.eq     L0047
L0039  ldr      x2, [x24]
L0040  mov      w1, w23
L0041  bl       ext_00039
L0042  mov      x1, x0
L0043  mov      x2, x22
L0044  bl       RandomSkillCtrl::IsSameSkillOption
L0045  tbnz     w0, #0, L0085
L0046  ldr      x0, [x20, #0x18]
L0047  add      w23, w23, #1
L0048  cbnz     x0, L0034
L0049  bl       ext_00011
L0050  ldr      w8, [x21, #0x9c]
L0051  cmp      w8, #2
L0052  b.ne     L0087
L0053  cbz      x22, L0049
L0054  ldr      x8, [x22, #0x20]
L0055  cbz      x8, L0049
L0056  ldr      w9, [x8, #0x18]
L0057  cbz      w9, L0093
L0058  ldr      w1, [x8, #0x20]
L0059  ldr      w2, [x22, #0x28]
L0060  mov      x0, x21
L0061  bl       RandomSkillCtrl::GetTwoStateSkillId
L0062  cbz      w0, L0087
L0063  mov      w22, w0
L0064  ldr      x0, [x20, #0x18]
L0065  cbz      x0, L0049
L0066  mov      w23, wzr
L0067  ldr      w8, [x0, #0x18]
L0068  cmp      w23, w8
L0069  b.ge     L0087
L0070  cmp      w19, w23
L0071  b.eq     L0082
L0072  ldr      x2, [x24]
L0073  mov      w1, w23
L0074  bl       ext_00039
L0075  cbz      x0, L0049
L0076  ldp      w2, w1, [x0, #0x14]
L0077  mov      x0, x21
L0078  bl       RandomSkillCtrl::GetTwoStateSkillId
L0079  cmp      w22, w0
L0080  b.eq     L0085
L0081  ldr      x0, [x20, #0x18]
L0082  add      w23, w23, #1
L0083  cbnz     x0, L0067
L0084  b        L0049
L0085  mov      w0, wzr
L0086  b        L0088
L0087  mov      w0, #1
L0088  ldp      x19, x30, [sp, #0x30]
L0089  ldp      x21, x20, [sp, #0x20]
L0090  ldp      x23, x22, [sp, #0x10]
L0091  ldr      x24, [sp], #0x40
L0092  ret
L0093  bl       ext_00012

; 101785  RandomSkillCtrl::CanUseAsReplacement(newData, replaceIndex, replaceSkillData)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xa21]
L0006  mov      x22, x3
L0007  mov      w19, w2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x298]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x2a0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0xa21]
L0019  cbz      x20, L0049
L0020  ldr      x0, [x20, #0x18]
L0021  cbz      x0, L0049
L0022  adrp     x24, ext_00202
L0023  ldr      x24, [x24, #0x2a0]
L0024  mov      w1, w19
L0025  ldr      x2, [x24]
L0026  bl       ext_00039
L0027  mov      x1, x0
L0028  mov      x2, x22
L0029  bl       RandomSkillCtrl::IsSameSkillOption
L0030  tbnz     w0, #0, L0080
L0031  ldr      x0, [x20, #0x18]
L0032  cbz      x0, L0049
L0033  mov      w23, wzr
L0034  ldr      w8, [x0, #0x18]
L0035  cmp      w23, w8
L0036  b.ge     L0050
L0037  cmp      w19, w23
L0038  b.eq     L0047
L0039  ldr      x2, [x24]
L0040  mov      w1, w23
L0041  bl       ext_00039
L0042  mov      x1, x0
L0043  mov      x2, x22
L0044  bl       RandomSkillCtrl::IsSameSkillOption
L0045  tbnz     w0, #0, L0080
L0046  ldr      x0, [x20, #0x18]
L0047  add      w23, w23, #1
L0048  cbnz     x0, L0034
L0049  bl       ext_00011
L0050  ldr      w8, [x21, #0x9c]
L0051  cmp      w8, #2
L0052  b.ne     L0082
L0053  cbz      x22, L0049
L0054  ldp      w2, w1, [x22, #0x14]
L0055  mov      x0, x21
L0056  bl       RandomSkillCtrl::GetTwoStateSkillId
L0057  cbz      w0, L0082
L0058  mov      w22, w0
L0059  ldr      x0, [x20, #0x18]
L0060  cbz      x0, L0049
L0061  mov      w23, wzr
L0062  ldr      w8, [x0, #0x18]
L0063  cmp      w23, w8
L0064  b.ge     L0082
L0065  cmp      w19, w23
L0066  b.eq     L0077
L0067  ldr      x2, [x24]
L0068  mov      w1, w23
L0069  bl       ext_00039
L0070  cbz      x0, L0049
L0071  ldp      w2, w1, [x0, #0x14]
L0072  mov      x0, x21
L0073  bl       RandomSkillCtrl::GetTwoStateSkillId
L0074  cmp      w22, w0
L0075  b.eq     L0080
L0076  ldr      x0, [x20, #0x18]
L0077  add      w23, w23, #1
L0078  cbnz     x0, L0062
L0079  b        L0049
L0080  mov      w0, wzr
L0081  b        L0083
L0082  mov      w0, #1
L0083  ldp      x19, x30, [sp, #0x30]
L0084  ldp      x21, x20, [sp, #0x20]
L0085  ldp      x23, x22, [sp, #0x10]
L0086  ldr      x24, [sp], #0x40
L0087  ret

; 101786  RandomSkillCtrl::CollectTwoStateId(newData, excludeIndex, twoStateIdHashSet)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x23, ext_00000
L0007  ldrb     w8, [x23, #0xa22]
L0008  mov      x19, x3
L0009  mov      w20, w2
L0010  mov      x21, x1
L0011  mov      x22, x0
L0012  tbnz     w8, #0, L0030
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x6d0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x6d8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x6e0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x298]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0x2a0]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0xa22]
L0030  ldr      w8, [x22, #0x9c]
L0031  cmp      w8, #2
L0032  b.ne     L0076
L0033  cbz      x21, L0075
L0034  ldr      x0, [x21, #0x18]
L0035  cbz      x0, L0075
L0036  adrp     x26, ext_00202
L0037  adrp     x27, ext_00202
L0038  adrp     x28, ext_00202
L0039  adrp     x29, ext_00202
L0040  ldr      x26, [x26, #0x2a0]
L0041  ldr      x27, [x27, #0x6e0]
L0042  ldr      x28, [x28, #0x6d8]
L0043  ldr      x29, [x29, #0x6d0]
L0044  mov      w23, wzr
L0045  ldr      w8, [x0, #0x18]
L0046  cmp      w23, w8
L0047  b.ge     L0076
L0048  cmp      w20, w23
L0049  b.eq     L0072
L0050  ldr      x2, [x26]
L0051  mov      w1, w23
L0052  bl       ext_00039
L0053  cbz      x0, L0075
L0054  ldp      w2, w1, [x0, #0x14]
L0055  mov      x0, x22
L0056  bl       RandomSkillCtrl::GetTwoStateSkillId
L0057  cbz      w0, L0072
L0058  ldr      x25, [x19]
L0059  mov      w24, w0
L0060  cbnz     x25, L0068
L0061  ldr      x0, [x27]
L0062  bl       ext_00004
L0063  ldr      x1, [x28]
L0064  mov      x25, x0
L0065  bl       ext_00497
L0066  str      x25, [x19]
L0067  cbz      x25, L0075
L0068  ldr      x2, [x29]
L0069  mov      x0, x25
L0070  mov      w1, w24
L0071  bl       ext_00498
L0072  ldr      x0, [x21, #0x18]
L0073  add      w23, w23, #1
L0074  cbnz     x0, L0045
L0075  bl       ext_00011
L0076  ldp      x29, x30, [sp, #0x50]
L0077  ldp      x20, x19, [sp, #0x40]
L0078  ldp      x22, x21, [sp, #0x30]
L0079  ldp      x24, x23, [sp, #0x20]
L0080  ldp      x26, x25, [sp, #0x10]
L0081  ldp      x28, x27, [sp], #0x60
L0082  ret

; 101787  RandomSkillCtrl::CollectLockSkill(removeData, skillIdx, skillIdx2)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xa23]
L0006  mov      w19, w3
L0007  mov      w22, w2
L0008  mov      x21, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x360]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x380]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x2a0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0xa23]
L0022  ldr      x8, [x20, #0x88]
L0023  cbz      x8, L0106
L0024  ldp      w2, w9, [x8, #0x18]
L0025  add      w9, w9, #1
L0026  cmp      w2, #1
L0027  stp      wzr, w9, [x8, #0x18]
L0028  b.lt     L0033
L0029  ldr      x0, [x8, #0x10]
L0030  mov      w1, wzr
L0031  mov      x3, xzr
L0032  bl       ext_00059
L0033  adrp     x25, ext_00202
L0034  adrp     x24, ext_00202
L0035  ldr      x25, [x25, #0x2a0]
L0036  ldr      x24, [x24, #0x360]
L0037  tbnz     w22, #0x1f, L0061
L0038  cbz      x21, L0106
L0039  ldr      x0, [x21, #0x18]
L0040  cbz      x0, L0106
L0041  ldr      x2, [x25]
L0042  ldr      x23, [x20, #0x88]
L0043  mov      w1, w22
L0044  bl       ext_00039
L0045  cbz      x23, L0106
L0046  ldr      w10, [x23, #0x1c]
L0047  ldr      x8, [x23, #0x10]
L0048  ldr      x9, [x24]
L0049  add      w10, w10, #1
L0050  str      w10, [x23, #0x1c]
L0051  cbz      x8, L0106
L0052  ldrsw    x10, [x23, #0x18]
L0053  ldr      w11, [x8, #0x18]
L0054  mov      x1, x0
L0055  cmp      w10, w11
L0056  b.hs     L0086
L0057  add      w9, w10, #1
L0058  add      x8, x8, x10, lsl #3
L0059  str      w9, [x23, #0x18]
L0060  str      x1, [x8, #0x20]
L0061  tbnz     w19, #0x1f, L0092
L0062  cbz      x21, L0106
L0063  ldr      x0, [x21, #0x18]
L0064  cbz      x0, L0106
L0065  ldr      x2, [x25]
L0066  ldr      x20, [x20, #0x88]
L0067  mov      w1, w19
L0068  bl       ext_00039
L0069  cbz      x20, L0106
L0070  ldr      w10, [x20, #0x1c]
L0071  ldr      x8, [x20, #0x10]
L0072  ldr      x9, [x24]
L0073  add      w10, w10, #1
L0074  str      w10, [x20, #0x1c]
L0075  cbz      x8, L0106
L0076  ldrsw    x10, [x20, #0x18]
L0077  ldr      w11, [x8, #0x18]
L0078  mov      x1, x0
L0079  cmp      w10, w11
L0080  b.hs     L0097
L0081  add      w9, w10, #1
L0082  add      x8, x8, x10, lsl #3
L0083  str      w9, [x20, #0x18]
L0084  str      x1, [x8, #0x20]
L0085  b        L0092
L0086  ldr      x8, [x9, #0x20]
L0087  mov      x0, x23
L0088  ldr      x8, [x8, #0xc0]
L0089  ldr      x2, [x8, #0x70]
L0090  bl       ext_00075
L0091  tbz      w19, #0x1f, L0062
L0092  ldp      x19, x30, [sp, #0x30]
L0093  ldp      x21, x20, [sp, #0x20]
L0094  ldp      x23, x22, [sp, #0x10]
L0095  ldp      x25, x24, [sp], #0x40
L0096  ret
L0097  ldr      x8, [x9, #0x20]
L0098  mov      x0, x20
L0099  ldp      x19, x30, [sp, #0x30]
L0100  ldp      x21, x20, [sp, #0x20]
L0101  ldr      x8, [x8, #0xc0]
L0102  ldp      x23, x22, [sp, #0x10]
L0103  ldr      x2, [x8, #0x70]
L0104  ldp      x25, x24, [sp], #0x40
L0105  b        ext_00075
L0106  bl       ext_00011

; 101788  RandomSkillCtrl::RemoveSkillFromLib(removeData, skillIdx, skillIdx2)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xa24]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0x778]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xb8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x298]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0xc0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0x2a0]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xa24]
L0026  ldr      x0, [x19, #0x88]
L0027  cbz      x0, L0116
L0028  adrp     x24, ext_00202
L0029  adrp     x25, ext_00202
L0030  adrp     x26, ext_00202
L0031  ldr      x24, [x24, #0x2a0]
L0032  ldr      x25, [x25, #0xc0]
L0033  ldr      x26, [x26, #0x778]
L0034  mov      w20, wzr
L0035  ldr      w8, [x0, #0x18]
L0036  cmp      w20, w8
L0037  b.ge     L0117
L0038  ldr      x2, [x24]
L0039  mov      w1, w20
L0040  bl       ext_00039
L0041  cbz      x0, L0116
L0042  ldr      x8, [x19, #0x88]
L0043  cbz      x8, L0116
L0044  ldr      x2, [x24]
L0045  ldr      w21, [x0, #0x18]
L0046  mov      x0, x8
L0047  mov      w1, w20
L0048  bl       ext_00039
L0049  cbz      x0, L0116
L0050  ldr      w2, [x0, #0x14]
L0051  mov      x0, x19
L0052  mov      w1, w21
L0053  bl       RandomSkillCtrl::GetTwoStateSkillId
L0054  ldr      x8, [x19, #0x30]
L0055  cbz      x8, L0116
L0056  ldr      w8, [x8, #0x18]
L0057  subs     w22, w8, #1
L0058  b.mi     L0113
L0059  mov      w21, w0
L0060  ldr      x0, [x19, #0x88]
L0061  cbz      x0, L0116
L0062  ldr      x2, [x24]
L0063  mov      w1, w20
L0064  bl       ext_00039
L0065  cbz      x0, L0116
L0066  ldr      x8, [x19, #0x30]
L0067  cbz      x8, L0116
L0068  ldr      x2, [x25]
L0069  ldr      w23, [x0, #0x14]
L0070  mov      x0, x8
L0071  mov      w1, w22
L0072  bl       ext_00039
L0073  cbz      x0, L0116
L0074  ldr      w8, [x0, #0x28]
L0075  cmp      w23, w8
L0076  b.ne     L0085
L0077  ldr      x0, [x19, #0x30]
L0078  cbz      x0, L0116
L0079  ldr      x2, [x26]
L0080  mov      w1, w22
L0081  bl       ext_00086
L0082  subs     w22, w22, #1
L0083  b.pl     L0060
L0084  b        L0113
L0085  cbz      w21, L0082
L0086  ldr      w8, [x19, #0x9c]
L0087  cmp      w8, #2
L0088  b.ne     L0082
L0089  ldr      x0, [x19, #0x30]
L0090  cbz      x0, L0116
L0091  ldr      x2, [x25]
L0092  mov      w1, w22
L0093  bl       ext_00039
L0094  cbz      x0, L0116
L0095  ldr      x8, [x0, #0x20]
L0096  cbz      x8, L0116
L0097  ldr      w9, [x8, #0x18]
L0098  cbz      w9, L0123
L0099  ldr      x0, [x19, #0x30]
L0100  cbz      x0, L0116
L0101  ldr      x2, [x25]
L0102  ldr      w23, [x8, #0x20]
L0103  mov      w1, w22
L0104  bl       ext_00039
L0105  cbz      x0, L0116
L0106  ldr      w2, [x0, #0x28]
L0107  mov      x0, x19
L0108  mov      w1, w23
L0109  bl       RandomSkillCtrl::GetTwoStateSkillId
L0110  cmp      w21, w0
L0111  b.eq     L0077
L0112  b        L0082
L0113  ldr      x0, [x19, #0x88]
L0114  add      w20, w20, #1
L0115  cbnz     x0, L0035
L0116  bl       ext_00011
L0117  ldp      x19, x30, [sp, #0x40]
L0118  ldp      x21, x20, [sp, #0x30]
L0119  ldp      x23, x22, [sp, #0x20]
L0120  ldp      x25, x24, [sp, #0x10]
L0121  ldr      x26, [sp], #0x50
L0122  ret
L0123  bl       ext_00012

; 101789  RandomSkillCtrl::GetOneStateSkillId(preSkillGroupId, bindId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xa25]
L0005  mov      w21, w2
L0006  mov      w20, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xf80]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xa25]
L0014  ldr      x8, [x19, #0x10]
L0015  cbz      x8, L0095
L0016  ldr      x0, [x8, #0x50]
L0017  cbz      x0, L0095
L0018  adrp     x22, ext_00191
L0019  ldr      x22, [x22, #0xf80]
L0020  mov      w1, w20
L0021  bl       RandomSkillCtrl::GetSkillIDByGroupID
L0022  ldr      x8, [x22]
L0023  mov      w20, w0
L0024  mov      x0, x8
L0025  bl       ext_00030
L0026  cbz      x0, L0095
L0027  mov      w1, w21
L0028  mov      x2, xzr
L0029  bl       GamePlaySkillCfgMgr::GetGongFaCfg
L0030  cbz      x0, L0089
L0031  ldr      w8, [x0, #0x14]
L0032  cmp      w8, #2
L0033  b.eq     L0090
L0034  cmp      w8, #4
L0035  b.eq     L0040
L0036  cmp      w8, #3
L0037  b.ne     L0089
L0038  ldr      x0, [x22]
L0039  b        L0065
L0040  ldr      x0, [x22]
L0041  bl       ext_00030
L0042  ldr      x8, [x19, #0x10]
L0043  cbz      x8, L0095
L0044  ldr      x8, [x8, #0x50]
L0045  cbz      x8, L0095
L0046  cbz      x0, L0095
L0047  ldr      w1, [x8, #0x1c]
L0048  mov      w2, w20
L0049  mov      x3, xzr
L0050  bl       GamePlaySkillCfgMgr::GetSkillRandomConfig
L0051  cbz      x0, L0089
L0052  ldr      x8, [x19, #0x10]
L0053  cbz      x8, L0095
L0054  ldr      x9, [x0, #0x20]
L0055  cbz      x9, L0095
L0056  ldr      w10, [x9, #0x18]
L0057  cbz      w10, L0096
L0058  ldr      x0, [x8, #0x50]
L0059  cbz      x0, L0095
L0060  ldr      w1, [x9, #0x20]
L0061  bl       RandomSkillCtrl::GetSkillIDByGroupID
L0062  ldr      x8, [x22]
L0063  mov      w20, w0
L0064  mov      x0, x8
L0065  bl       ext_00030
L0066  ldr      x8, [x19, #0x10]
L0067  cbz      x8, L0095
L0068  ldr      x8, [x8, #0x50]
L0069  cbz      x8, L0095
L0070  cbz      x0, L0095
L0071  ldr      w1, [x8, #0x1c]
L0072  mov      w2, w20
L0073  mov      x3, xzr
L0074  bl       GamePlaySkillCfgMgr::GetSkillRandomConfig
L0075  cbz      x0, L0089
L0076  ldr      x8, [x19, #0x10]
L0077  cbz      x8, L0095
L0078  ldr      x9, [x0, #0x20]
L0079  cbz      x9, L0095
L0080  ldr      w10, [x9, #0x18]
L0081  cbz      w10, L0096
L0082  ldr      x0, [x8, #0x50]
L0083  cbz      x0, L0095
L0084  ldr      w1, [x9, #0x20]
L0085  ldp      x19, x30, [sp, #0x20]
L0086  ldp      x21, x20, [sp, #0x10]
L0087  ldr      x22, [sp], #0x30
L0088  b        RandomSkillCtrl::GetSkillIDByGroupID
L0089  mov      w20, wzr
L0090  mov      w0, w20
L0091  ldp      x19, x30, [sp, #0x20]
L0092  ldp      x21, x20, [sp, #0x10]
L0093  ldr      x22, [sp], #0x30
L0094  ret
L0095  bl       ext_00011
L0096  bl       ext_00012

; 101790  RandomSkillCtrl::GetTwoStateSkillId(preSkillGroupId, bindId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xa26]
L0005  mov      w20, w2
L0006  mov      w21, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xf80]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xa26]
L0014  ldr      x8, [x19, #0x10]
L0015  cbz      x8, L0071
L0016  ldr      x0, [x8, #0x50]
L0017  cbz      x0, L0071
L0018  adrp     x22, ext_00191
L0019  ldr      x22, [x22, #0xf80]
L0020  mov      w1, w21
L0021  bl       RandomSkillCtrl::GetSkillIDByGroupID
L0022  ldr      x8, [x22]
L0023  mov      w21, w0
L0024  mov      x0, x8
L0025  bl       ext_00030
L0026  cbz      x0, L0071
L0027  mov      w1, w20
L0028  mov      x2, xzr
L0029  bl       GamePlaySkillCfgMgr::GetGongFaCfg
L0030  cbz      x0, L0063
L0031  ldr      w8, [x0, #0x14]
L0032  cmp      w8, #2
L0033  b.eq     L0066
L0034  cmp      w8, #3
L0035  b.eq     L0065
L0036  cmp      w8, #4
L0037  b.ne     L0063
L0038  ldr      x0, [x22]
L0039  bl       ext_00030
L0040  ldr      x8, [x19, #0x10]
L0041  cbz      x8, L0071
L0042  ldr      x8, [x8, #0x50]
L0043  cbz      x8, L0071
L0044  cbz      x0, L0071
L0045  ldr      w1, [x8, #0x1c]
L0046  mov      w2, w21
L0047  mov      x3, xzr
L0048  bl       GamePlaySkillCfgMgr::GetSkillRandomConfig
L0049  cbz      x0, L0063
L0050  ldr      x8, [x19, #0x10]
L0051  cbz      x8, L0071
L0052  ldr      x9, [x0, #0x20]
L0053  cbz      x9, L0071
L0054  ldr      w10, [x9, #0x18]
L0055  cbz      w10, L0072
L0056  ldr      x0, [x8, #0x50]
L0057  cbz      x0, L0071
L0058  ldr      w1, [x9, #0x20]
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  ldr      x22, [sp], #0x30
L0062  b        RandomSkillCtrl::GetSkillIDByGroupID
L0063  mov      w20, wzr
L0064  b        L0066
L0065  mov      w20, w21
L0066  mov      w0, w20
L0067  ldp      x19, x30, [sp, #0x20]
L0068  ldp      x21, x20, [sp, #0x10]
L0069  ldr      x22, [sp], #0x30
L0070  ret
L0071  bl       ext_00011
L0072  bl       ext_00012

; 101791  RandomSkillCtrl::CheckAndRmvSkill(gid, skillIdx)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xa27]
L0005  mov      w19, w2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0x770]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x788]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x298]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0xa27]
L0020  str      xzr, [sp, #8]
L0021  ldr      x0, [x21, #0x20]
L0022  cbz      x0, L0042
L0023  adrp     x8, ext_00202
L0024  ldr      x8, [x8, #0x770]
L0025  add      x2, sp, #8
L0026  mov      w1, w20
L0027  ldr      x3, [x8]
L0028  bl       ext_00032
L0029  tbz      w0, #0, L0043
L0030  ldr      x8, [sp, #8]
L0031  cbz      x8, L0042
L0032  ldrb     w9, [x8, #0x14]
L0033  sub      w10, w9, #1
L0034  cmp      w10, #2
L0035  b.lo     L0045
L0036  cmp      w9, #3
L0037  b.eq     L0050
L0038  cmp      w9, #4
L0039  b.ne     L0043
L0040  ldr      x9, [x8, #0x20]
L0041  cbnz     x9, L0047
L0042  bl       ext_00011
L0043  mov      x0, xzr
L0044  b        L0053
L0045  ldr      x9, [x8, #0x18]
L0046  cbz      x9, L0042
L0047  ldr      w9, [x9, #0x18]
L0048  cmp      w9, w19
L0049  b        L0052
L0050  ldr      w9, [x8, #0x28]
L0051  cmp      w9, #0
L0052  csel     x0, x8, xzr, gt
L0053  ldp      x19, x30, [sp, #0x20]
L0054  ldp      x21, x20, [sp, #0x10]
L0055  ldr      x22, [sp], #0x30
L0056  ret

; 101792  RandomSkillCtrl::RemoveSkillGid(gid)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xa28]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x790]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x768]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xa28]
L0015  ldr      x0, [x20, #0x20]
L0016  cbz      x0, L0035
L0017  adrp     x8, ext_00202
L0018  ldr      x8, [x8, #0x790]
L0019  mov      w1, w19
L0020  ldr      x2, [x8]
L0021  bl       ext_00499
L0022  tbz      w0, #0, L0032
L0023  ldr      x0, [x20, #0x20]
L0024  cbz      x0, L0035
L0025  adrp     x8, ext_00202
L0026  ldr      x8, [x8, #0x768]
L0027  mov      w1, w19
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldr      x2, [x8]
L0030  ldp      x21, x20, [sp], #0x20
L0031  b        ext_00116
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldp      x21, x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011

; 101793  RandomSkillCtrl::GetSkillWeight(cfg)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0005
L0002  ldr      w0, [x1, #0x30]
L0003  ldr      x30, [sp], #0x10
L0004  ret
L0005  bl       ext_00011

; 101794  RandomSkillCtrl::SkillIsPutBack(cfg)
L0000  mov      w0, wzr
L0001  ret

; 101795  RandomSkillCtrl::GetCurOneStageBindId(groupID1, groupID2)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xa29]
L0006  mov      x19, x2
L0007  mov      x20, x1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xb8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xc0]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xa29]
L0018  str      wzr, [x20]
L0019  str      wzr, [x19]
L0020  ldr      x0, [x21, #0x50]
L0021  cbz      x0, L0066
L0022  adrp     x24, ext_00202
L0023  ldr      x24, [x24, #0xc0]
L0024  mov      w22, wzr
L0025  ldr      w8, [x0, #0x18]
L0026  cmp      w22, w8
L0027  b.ge     L0067
L0028  ldr      x8, [x21, #0x10]
L0029  cbz      x8, L0066
L0030  ldr      x2, [x24]
L0031  ldr      x23, [x8, #0x58]
L0032  mov      w1, w22
L0033  bl       ext_00039
L0034  cbz      x0, L0066
L0035  cbz      x23, L0066
L0036  ldr      w1, [x0, #0x28]
L0037  mov      x0, x23
L0038  mov      x2, xzr
L0039  bl       GamePlaySkillCtrl::GetSelectedSkillCnt
L0040  cmp      w0, #1
L0041  b.lt     L0063
L0042  ldr      w8, [x20]
L0043  cbz      w8, L0055
L0044  ldr      w8, [x19]
L0045  cbnz     w8, L0063
L0046  ldr      x0, [x21, #0x50]
L0047  cbz      x0, L0066
L0048  ldr      x2, [x24]
L0049  mov      w1, w22
L0050  bl       ext_00039
L0051  cbz      x0, L0066
L0052  ldr      w8, [x0, #0x18]
L0053  str      w8, [x19]
L0054  b        L0063
L0055  ldr      x0, [x21, #0x50]
L0056  cbz      x0, L0066
L0057  ldr      x2, [x24]
L0058  mov      w1, w22
L0059  bl       ext_00039
L0060  cbz      x0, L0066
L0061  ldr      w8, [x0, #0x18]
L0062  str      w8, [x20]
L0063  ldr      x0, [x21, #0x50]
L0064  add      w22, w22, #1
L0065  cbnz     x0, L0025
L0066  bl       ext_00011
L0067  ldp      x19, x30, [sp, #0x30]
L0068  ldp      x21, x20, [sp, #0x20]
L0069  ldp      x23, x22, [sp, #0x10]
L0070  ldr      x24, [sp], #0x40
L0071  ret

; 101796  RandomSkillCtrl::IsHaveEquipCanLvUp()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xa2a]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x458]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa80]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa88]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xa2a]
L0019  ldr      x8, [x19, #0x10]
L0020  cbz      x8, L0058
L0021  ldr      x0, [x8, #0x58]
L0022  cbz      x0, L0058
L0023  mov      x1, xzr
L0024  bl       GamePlaySkillCtrl::get_LearnedSkill
L0025  cbz      x0, L0058
L0026  ldr      w8, [x0, #0x18]
L0027  mov      x20, x0
L0028  cmp      w8, #1
L0029  b.lt     L0050
L0030  adrp     x23, ext_00001
L0031  adrp     x24, ext_00202
L0032  ldr      x23, [x23, #0xa88]
L0033  ldr      x24, [x24, #0x458]
L0034  mov      w21, wzr
L0035  ldr      x2, [x23]
L0036  ldr      x22, [x19, #0x28]
L0037  mov      x0, x20
L0038  mov      w1, w21
L0039  bl       ext_00038
L0040  cbz      x22, L0058
L0041  ldr      x2, [x24]
L0042  mov      w1, w0
L0043  mov      x0, x22
L0044  bl       ext_00237
L0045  tbnz     w0, #0, L0052
L0046  ldr      w8, [x20, #0x18]
L0047  add      w21, w21, #1
L0048  cmp      w21, w8
L0049  b.lt     L0035
L0050  mov      w0, wzr
L0051  b        L0053
L0052  mov      w0, #1
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x21, x20, [sp, #0x20]
L0055  ldp      x23, x22, [sp, #0x10]
L0056  ldr      x24, [sp], #0x40
L0057  ret
L0058  bl       ext_00011

; 101797  RandomSkillCtrl::IsCanOneUpFourSkillLv(randomConfig, bindID, preSkillGroupID)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00000
L0006  ldrb     w8, [x23, #0xa2b]
L0007  mov      x19, x3
L0008  mov      x20, x2
L0009  mov      x21, x1
L0010  mov      x22, x0
L0011  tbnz     w8, #0, L0029
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xea8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0xb8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0xc0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00191
L0025  ldr      x0, [x0, #0xdd0]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x23, #0xa2b]
L0029  cbz      x21, L0159
L0030  ldr      w8, [x21, #0x28]
L0031  str      w8, [x20]
L0032  ldr      x8, [x21, #0x20]
L0033  cbz      x8, L0159
L0034  ldr      w9, [x8, #0x18]
L0035  cbz      w9, L0168
L0036  ldr      w8, [x8, #0x20]
L0037  str      w8, [x19]
L0038  ldrb     w8, [x21, #0x2c]
L0039  cmp      w8, #2
L0040  b.ne     L0160
L0041  ldr      x8, [x22, #0x10]
L0042  cbz      x8, L0159
L0043  ldr      x8, [x8, #0xd8]
L0044  cbz      x8, L0159
L0045  adrp     x26, ext_00001
L0046  ldr      x26, [x26, #0x698]
L0047  ldr      x24, [x8, #0xc8]
L0048  ldr      x0, [x26]
L0049  ldr      w9, [x0, #0xe0]
L0050  cbnz     w9, L0053
L0051  bl       ext_00016
L0052  ldr      x0, [x26]
L0053  cbz      x24, L0159
L0054  ldr      x8, [x0, #0xb8]
L0055  ldr      w9, [x24, #0x18]
L0056  ldr      x23, [x8, #0x30]
L0057  cmp      w9, #1
L0058  b.lt     L0076
L0059  adrp     x27, ext_00191
L0060  ldr      x27, [x27, #0xdd0]
L0061  mov      w25, wzr
L0062  ldr      x2, [x27]
L0063  mov      x0, x24
L0064  mov      w1, w25
L0065  bl       ext_00039
L0066  cbz      x0, L0159
L0067  ldrh     w8, [x0, #0x10]
L0068  cmp      w8, #0x57
L0069  b.eq     L0075
L0070  ldr      w8, [x24, #0x18]
L0071  add      w25, w25, #1
L0072  cmp      w25, w8
L0073  b.lt     L0062
L0074  b        L0076
L0075  ldr      x23, [x0, #0x18]
L0076  ldr      x0, [x26]
L0077  ldr      w8, [x0, #0xe0]
L0078  cbnz     w8, L0081
L0079  bl       ext_00016
L0080  ldr      x0, [x26]
L0081  ldr      x8, [x0, #0xb8]
L0082  mov      x0, x23
L0083  mov      x2, xzr
L0084  ldr      x1, [x8, #0x30]
L0085  bl       FP::op_LessThanOrEqual
L0086  tbnz     w0, #0, L0160
L0087  ldr      x0, [x22, #0x10]
L0088  cbz      x0, L0159
L0089  mov      x1, xzr
L0090  bl       BattlePlayer::get_Context
L0091  cbz      x0, L0159
L0092  ldr      x0, [x0, #0x30]
L0093  cbz      x0, L0159
L0094  mov      x1, xzr
L0095  bl       TSRandom::Next01
L0096  ldr      x8, [x26]
L0097  mov      x24, x0
L0098  ldr      w9, [x8, #0xe0]
L0099  cbnz     w9, L0102
L0100  mov      x0, x8
L0101  bl       ext_00016
L0102  mov      x0, x23
L0103  mov      x1, x24
L0104  mov      x2, xzr
L0105  bl       FP::op_GreaterThanOrEqual
L0106  tbz      w0, #0, L0160
L0107  ldr      x0, [x22, #0x60]
L0108  cbz      x0, L0159
L0109  adrp     x27, ext_00202
L0110  ldr      x27, [x27, #0xc0]
L0111  mov      w26, wzr
L0112  mov      w23, wzr
L0113  ldr      w8, [x0, #0x18]
L0114  cmp      w23, w8
L0115  b.ge     L0161
L0116  ldr      x2, [x27]
L0117  mov      w1, w23
L0118  bl       ext_00039
L0119  cbz      x0, L0159
L0120  ldr      x8, [x0, #0x20]
L0121  mov      x24, x0
L0122  cbz      x8, L0159
L0123  ldr      w9, [x8, #0x18]
L0124  cbz      w9, L0168
L0125  ldr      w9, [x21, #0x18]
L0126  ldr      w8, [x8, #0x20]
L0127  cmp      w9, w8
L0128  b.ne     L0156
L0129  ldr      x0, [x22, #0x68]
L0130  cbz      x0, L0159
L0131  mov      w25, wzr
L0132  ldr      w8, [x0, #0x18]
L0133  cmp      w25, w8
L0134  b.ge     L0156
L0135  ldr      x2, [x27]
L0136  mov      w1, w25
L0137  bl       ext_00039
L0138  cbz      x0, L0159
L0139  ldr      x8, [x0, #0x20]
L0140  cbz      x8, L0159
L0141  ldr      w9, [x8, #0x18]
L0142  cbz      w9, L0168
L0143  ldr      w9, [x24, #0x18]
L0144  ldr      w10, [x8, #0x20]
L0145  cmp      w9, w10
L0146  b.ne     L0152
L0147  ldr      w9, [x0, #0x28]
L0148  mov      w26, #1
L0149  str      w9, [x20]
L0150  ldr      w8, [x8, #0x20]
L0151  str      w8, [x19]
L0152  ldr      x0, [x22, #0x68]
L0153  add      w25, w25, #1
L0154  cbnz     x0, L0132
L0155  b        L0159
L0156  ldr      x0, [x22, #0x60]
L0157  add      w23, w23, #1
L0158  cbnz     x0, L0113
L0159  bl       ext_00011
L0160  mov      w26, wzr
L0161  ldp      x19, x30, [sp, #0x40]
L0162  ldp      x21, x20, [sp, #0x30]
L0163  ldp      x23, x22, [sp, #0x20]
L0164  ldp      x25, x24, [sp, #0x10]
L0165  and      w0, w26, #1
L0166  ldp      x27, x26, [sp], #0x50
L0167  ret
L0168  bl       ext_00012

; 101798  RandomSkillCtrl::IsCanDirectUpSkillLv(randomConfig, bindID, preSkillGroupID)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xa2c]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      x21, x1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x458]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xb8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xc0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0xa2c]
L0022  cbz      x21, L0071
L0023  ldr      w8, [x21, #0x28]
L0024  str      w8, [x20]
L0025  ldr      x8, [x21, #0x20]
L0026  cbz      x8, L0071
L0027  ldr      w9, [x8, #0x18]
L0028  cbz      w9, L0079
L0029  ldr      w8, [x8, #0x20]
L0030  str      w8, [x19]
L0031  ldrb     w8, [x21, #0x2c]
L0032  cmp      w8, #2
L0033  b.ne     L0072
L0034  ldr      x0, [x22, #0xb8]
L0035  cbz      x0, L0071
L0036  adrp     x8, ext_00202
L0037  ldr      x8, [x8, #0x458]
L0038  ldr      w1, [x20]
L0039  ldr      x2, [x8]
L0040  bl       ext_00237
L0041  tbz      w0, #0, L0072
L0042  ldr      x0, [x22, #0x68]
L0043  cbz      x0, L0071
L0044  adrp     x25, ext_00202
L0045  ldr      x25, [x25, #0xc0]
L0046  mov      w23, wzr
L0047  mov      w24, wzr
L0048  ldr      w8, [x0, #0x18]
L0049  cmp      w24, w8
L0050  b.ge     L0073
L0051  ldr      x2, [x25]
L0052  mov      w1, w24
L0053  bl       ext_00039
L0054  cbz      x0, L0071
L0055  ldr      x8, [x0, #0x20]
L0056  cbz      x8, L0071
L0057  ldr      w9, [x8, #0x18]
L0058  cbz      w9, L0079
L0059  ldr      w9, [x21, #0x18]
L0060  ldr      w10, [x8, #0x20]
L0061  cmp      w9, w10
L0062  b.ne     L0068
L0063  ldr      w9, [x0, #0x28]
L0064  mov      w23, #1
L0065  str      w9, [x20]
L0066  ldr      w8, [x8, #0x20]
L0067  str      w8, [x19]
L0068  ldr      x0, [x22, #0x68]
L0069  add      w24, w24, #1
L0070  cbnz     x0, L0048
L0071  bl       ext_00011
L0072  mov      w23, wzr
L0073  mov      w0, w23
L0074  ldp      x19, x30, [sp, #0x30]
L0075  ldp      x21, x20, [sp, #0x20]
L0076  ldp      x23, x22, [sp, #0x10]
L0077  ldp      x25, x24, [sp], #0x40
L0078  ret
L0079  bl       ext_00012

; 101799  RandomSkillCtrl::IsHaveLearnedAllHigherLvEquip(skillGroupID)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa2d]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xb8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xc0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xa2d]
L0016  ldr      x0, [x20, #0x40]
L0017  cbz      x0, L0053
L0018  adrp     x23, ext_00202
L0019  ldr      x23, [x23, #0xc0]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0054
L0024  ldr      x2, [x23]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0053
L0028  ldr      x8, [x0, #0x20]
L0029  cbz      x8, L0053
L0030  ldr      w9, [x8, #0x18]
L0031  cbz      w9, L0061
L0032  ldr      w8, [x8, #0x20]
L0033  cmp      w8, w19
L0034  b.ne     L0050
L0035  ldr      x8, [x20, #0x10]
L0036  cbz      x8, L0053
L0037  ldr      x0, [x20, #0x40]
L0038  cbz      x0, L0053
L0039  ldr      x2, [x23]
L0040  ldr      x22, [x8, #0x58]
L0041  mov      w1, w21
L0042  bl       ext_00039
L0043  cbz      x0, L0053
L0044  cbz      x22, L0053
L0045  ldr      w1, [x0, #0x28]
L0046  mov      x0, x22
L0047  mov      x2, xzr
L0048  bl       GamePlaySkillCtrl::IsHaveLearnSkill
L0049  tbz      w0, #0, L0056
L0050  ldr      x0, [x20, #0x40]
L0051  add      w21, w21, #1
L0052  cbnz     x0, L0021
L0053  bl       ext_00011
L0054  mov      w0, #1
L0055  b        L0057
L0056  mov      w0, wzr
L0057  ldp      x19, x30, [sp, #0x20]
L0058  ldp      x21, x20, [sp, #0x10]
L0059  ldp      x23, x22, [sp], #0x30
L0060  ret
L0061  bl       ext_00012

; 101800  RandomSkillCtrl::GetSkillIDByGroupID(groupID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa2e]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x3c8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xa2e]
L0013  str      wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0xa8]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_00202
L0017  ldr      x8, [x8, #0x3c8]
L0018  add      x2, sp, #0xc
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_00231
L0022  ldr      w8, [sp, #0xc]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     w0, w8, wzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_00011

; 101801  RandomSkillCtrl::GetGroupIDBySkillID(skillID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa2f]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x3c8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xa2f]
L0013  str      wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0xb0]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_00202
L0017  ldr      x8, [x8, #0x3c8]
L0018  add      x2, sp, #0xc
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_00231
L0022  ldr      w8, [sp, #0xc]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     w0, w8, wzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_00011
