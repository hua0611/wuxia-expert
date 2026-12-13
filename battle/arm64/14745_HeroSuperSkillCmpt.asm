; 99409  HeroSuperSkillCmpt::get_IsPlayingSuperSkill()
L0000  ldr      w8, [x0, #0x48]
L0001  cmp      w8, #0
L0002  cset     w0, ne
L0003  ret

; 99410  HeroSuperSkillCmpt::GetShowSkillItem()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xe7e]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x4e8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x4f0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xe7e]
L0020  ldr      x0, [x19, #0x38]
L0021  cbz      x0, L0059
L0022  adrp     x25, ext_00241
L0023  adrp     x26, ext_00001
L0024  ldr      x25, [x25, #0x4f0]
L0025  ldr      x26, [x26, #0x698]
L0026  mov      x21, xzr
L0027  mov      w20, wzr
L0028  ldr      w8, [x0, #0x18]
L0029  cmp      w20, w8
L0030  b.ge     L0060
L0031  ldr      x2, [x25]
L0032  mov      w1, w20
L0033  bl       ext_00039
L0034  mov      x22, x0
L0035  cbz      x21, L0055
L0036  cbz      x22, L0059
L0037  mov      x0, x22
L0038  bl       BattleSuperSkillItem::get_Progress
L0039  mov      x23, x0
L0040  mov      x0, x21
L0041  bl       BattleSuperSkillItem::get_Progress
L0042  ldr      x8, [x26]
L0043  mov      x24, x0
L0044  ldr      w9, [x8, #0xe0]
L0045  cbnz     w9, L0048
L0046  mov      x0, x8
L0047  bl       ext_00016
L0048  mov      x0, x23
L0049  mov      x1, x24
L0050  mov      x2, xzr
L0051  bl       FP::op_GreaterThan
L0052  tst      w0, #1
L0053  csel     x21, x22, x21, ne
L0054  b        L0056
L0055  mov      x21, x22
L0056  ldr      x0, [x19, #0x38]
L0057  add      w20, w20, #1
L0058  cbnz     x0, L0028
L0059  bl       ext_00011
L0060  mov      x0, x21
L0061  ldp      x19, x30, [sp, #0x40]
L0062  ldp      x21, x20, [sp, #0x30]
L0063  ldp      x23, x22, [sp, #0x20]
L0064  ldp      x25, x24, [sp, #0x10]
L0065  ldr      x26, [sp], #0x50
L0066  ret

; 99411  HeroSuperSkillCmpt::InitSuperSkillData()
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xe7f]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0063
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x6f0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x6f8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0x700]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0x9c8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00241
L0029  ldr      x0, [x0, #0x708]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00023
L0032  ldr      x0, [x0, #0x558]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00241
L0035  ldr      x0, [x0, #0x710]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00017
L0038  ldr      x0, [x0, #0x508]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00241
L0041  ldr      x0, [x0, #0x718]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00241
L0044  ldr      x0, [x0, #0x720]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00191
L0047  ldr      x0, [x0, #0xdc0]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00191
L0050  ldr      x0, [x0, #0xdc8]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00241
L0053  ldr      x0, [x0, #0x728]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00241
L0056  ldr      x0, [x0, #0x730]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00241
L0059  ldr      x0, [x0, #0x738]
L0060  bl       ext_00002
L0061  mov      w8, #1
L0062  strb     w8, [x20, #0xe7f]
L0063  ldr      x8, [x19, #0x10]
L0064  cbz      x8, L0073
L0065  adrp     x9, ext_00001
L0066  ldr      x9, [x9, #0x9c8]
L0067  ldr      x10, [x8]
L0068  ldr      x9, [x9]
L0069  ldrb     w12, [x10, #0x130]
L0070  ldrb     w11, [x9, #0x130]
L0071  cmp      w12, w11
L0072  b.hs     L0075
L0073  mov      x0, xzr
L0074  b        L0080
L0075  ldr      x10, [x10, #0xc8]
L0076  add      x10, x10, x11, lsl #3
L0077  ldur     x10, [x10, #-8]
L0078  cmp      x10, x9
L0079  csel     x0, x8, xzr, eq
L0080  mov      x1, xzr
L0081  mov      x2, xzr
L0082  str      x0, [x19, #0x20]
L0083  bl       ActorEntity::op_Equality
L0084  tbnz     w0, #0, L0413
L0085  ldr      x8, [x19, #0x20]
L0086  cbz      x8, L0469
L0087  ldr      x8, [x8, #0x50]
L0088  cbz      x8, L0469
L0089  ldr      x8, [x8, #0x70]
L0090  cbz      x8, L0469
L0091  ldr      x8, [x8, #0x60]
L0092  str      x8, [x19, #0x30]
L0093  cbz      x8, L0413
L0094  ldr      w8, [x8, #0x18]
L0095  cmp      w8, #1
L0096  b.lt     L0413
L0097  adrp     x8, ext_00241
L0098  ldr      x8, [x8, #0x730]
L0099  adrp     x20, ext_00241
L0100  ldr      x0, [x8]
L0101  ldr      x20, [x20, #0x718]
L0102  bl       ext_00004
L0103  ldr      x2, [x20]
L0104  mov      w1, #3
L0105  mov      x20, x0
L0106  bl       ext_00073
L0107  ldr      x0, [x19, #0x30]
L0108  str      x20, [x19, #0x38]
L0109  cbz      x0, L0469
L0110  adrp     x29, ext_00001
L0111  adrp     x28, ext_00023
L0112  ldr      x29, [x29, #0x698]
L0113  ldr      x28, [x28, #0x558]
L0114  mov      x20, xzr
L0115  ldrsw    x8, [x0, #0x18]
L0116  cmp      x20, x8
L0117  b.ge     L0420
L0118  adrp     x8, ext_00191
L0119  ldr      x8, [x8, #0xdc8]
L0120  mov      w1, w20
L0121  ldr      x2, [x8]
L0122  bl       ext_00039
L0123  adrp     x8, ext_00241
L0124  ldr      x8, [x8, #0x700]
L0125  mov      x22, x0
L0126  ldr      x8, [x8]
L0127  mov      x0, x8
L0128  bl       ext_00030
L0129  cbz      x22, L0469
L0130  cbz      x0, L0469
L0131  ldp      w2, w3, [x22, #0x18]
L0132  ldr      w1, [x22, #0x10]
L0133  mov      x4, xzr
L0134  bl       SuperSkillConfigMgr::GetUpStarConfig
L0135  cbz      x0, L0409
L0136  adrp     x8, ext_00241
L0137  ldr      x8, [x8, #0x6f0]
L0138  mov      x21, x0
L0139  ldr      x0, [x8]
L0140  bl       ext_00004
L0141  mov      x23, x0
L0142  bl       BattleSuperSkillItem::.ctor
L0143  cbz      x23, L0469
L0144  str      x22, [x23, #0x18]
L0145  ldr      x0, [x29]
L0146  ldr      w8, [x0, #0xe0]
L0147  cbnz     w8, L0149
L0148  bl       ext_00016
L0149  mov      w0, wzr
L0150  mov      x1, xzr
L0151  bl       FP::op_Implicit
L0152  str      x0, [x23, #0x20]
L0153  str      w20, [x23, #0x10]
L0154  ldr      x8, [x21, #0x38]
L0155  cbz      x8, L0469
L0156  ldr      w9, [x8, #0x18]
L0157  cmp      x20, w9, sxtw
L0158  b.ge     L0164
L0159  cmp      x20, x9
L0160  b.hs     L0470
L0161  ldr      x0, [x29]
L0162  add      x8, x8, x20, lsl #2
L0163  b        L0166
L0164  cbz      w9, L0470
L0165  ldr      x0, [x29]
L0166  ldr      w9, [x0, #0xe0]
L0167  ldr      w24, [x8, #0x20]
L0168  cbnz     w9, L0170
L0169  bl       ext_00016
L0170  mov      w0, w24
L0171  mov      x1, xzr
L0172  bl       FP::op_Implicit
L0173  str      x0, [x23, #0x28]
L0174  ldrb     w8, [x21, #0x1c]
L0175  strb     w8, [x23, #0x30]
L0176  ldr      x8, [x21, #0x20]
L0177  stur     x8, [x23, #0x34]
L0178  ldr      x0, [x29]
L0179  ldr      w8, [x0, #0xe0]
L0180  cbnz     w8, L0183
L0181  bl       ext_00016
L0182  ldr      x0, [x29]
L0183  ldr      x8, [x0, #0xb8]
L0184  ldr      x8, [x8, #0x30]
L0185  str      x8, [x23, #0x40]
L0186  ldr      x8, [x0, #0xb8]
L0187  ldr      x9, [x8, #0x30]
L0188  ldr      x8, [x23, #0x50]
L0189  str      x9, [x23, #0x48]
L0190  cbz      x8, L0469
L0191  ldr      w9, [x8, #0x1c]
L0192  add      w9, w9, #1
L0193  stp      wzr, w9, [x8, #0x18]
L0194  ldr      x0, [x22, #0x28]
L0195  cbz      x0, L0469
L0196  mov      w24, wzr
L0197  ldr      w8, [x0, #0x18]
L0198  cmp      w24, w8
L0199  b.ge     L0329
L0200  adrp     x8, ext_00241
L0201  ldr      x8, [x8, #0x728]
L0202  mov      w1, w24
L0203  ldr      x2, [x8]
L0204  bl       ext_00039
L0205  adrp     x8, ext_00241
L0206  ldr      x8, [x8, #0x6f8]
L0207  mov      x25, x0
L0208  ldr      x8, [x8]
L0209  mov      x0, x8
L0210  bl       ext_00030
L0211  cbz      x25, L0469
L0212  cbz      x0, L0469
L0213  ldp      w1, w2, [x25, #0x14]
L0214  mov      x3, xzr
L0215  bl       ExtractionCollectionConfigMgr::GetCollectionConfig
L0216  cbz      x0, L0325
L0217  mov      x25, x0
L0218  ldr      x0, [x29]
L0219  ldr      x26, [x25, #0x18]
L0220  ldr      w8, [x0, #0xe0]
L0221  cbnz     w8, L0224
L0222  bl       ext_00016
L0223  ldr      x0, [x29]
L0224  ldr      x8, [x0, #0xb8]
L0225  mov      x0, x26
L0226  mov      x2, xzr
L0227  ldr      x1, [x8, #0x30]
L0228  bl       FP::op_Inequality
L0229  tbz      w0, #0, L0241
L0230  ldr      x0, [x29]
L0231  ldr      x26, [x23, #0x40]
L0232  ldr      x27, [x25, #0x18]
L0233  ldr      w8, [x0, #0xe0]
L0234  cbnz     w8, L0236
L0235  bl       ext_00016
L0236  mov      x0, x26
L0237  mov      x1, x27
L0238  mov      x2, xzr
L0239  bl       FP::op_Addition
L0240  str      x0, [x23, #0x40]
L0241  ldr      x0, [x29]
L0242  ldr      x26, [x25, #0x20]
L0243  ldr      w8, [x0, #0xe0]
L0244  cbnz     w8, L0247
L0245  bl       ext_00016
L0246  ldr      x0, [x29]
L0247  ldr      x8, [x0, #0xb8]
L0248  mov      x0, x26
L0249  mov      x2, xzr
L0250  ldr      x1, [x8, #0x30]
L0251  bl       FP::op_Inequality
L0252  tbz      w0, #0, L0264
L0253  ldr      x0, [x29]
L0254  ldr      x26, [x23, #0x48]
L0255  ldr      x27, [x25, #0x20]
L0256  ldr      w8, [x0, #0xe0]
L0257  cbnz     w8, L0259
L0258  bl       ext_00016
L0259  mov      x0, x26
L0260  mov      x1, x27
L0261  mov      x2, xzr
L0262  bl       FP::op_Addition
L0263  str      x0, [x23, #0x48]
L0264  ldr      x8, [x25, #0x28]
L0265  cbz      x8, L0469
L0266  mov      x26, xzr
L0267  ldr      w9, [x8, #0x18]
L0268  cmp      x26, w9, sxtw
L0269  b.ge     L0300
L0270  cmp      x26, x9
L0271  b.hs     L0470
L0272  add      x9, x8, x26, lsl #2
L0273  ldr      w1, [x9, #0x20]
L0274  cbz      w1, L0297
L0275  ldr      x0, [x23, #0x50]
L0276  cbz      x0, L0469
L0277  ldr      w11, [x0, #0x1c]
L0278  ldr      x9, [x0, #0x10]
L0279  ldr      x10, [x28]
L0280  add      w11, w11, #1
L0281  str      w11, [x0, #0x1c]
L0282  cbz      x9, L0469
L0283  ldrsw    x11, [x0, #0x18]
L0284  ldr      w12, [x9, #0x18]
L0285  cmp      w11, w12
L0286  b.hs     L0292
L0287  add      w10, w11, #1
L0288  add      x9, x9, x11, lsl #2
L0289  str      w10, [x0, #0x18]
L0290  str      w1, [x9, #0x20]
L0291  b        L0297
L0292  ldr      x8, [x10, #0x20]
L0293  ldr      x8, [x8, #0xc0]
L0294  ldr      x2, [x8, #0x70]
L0295  bl       ext_00088
L0296  ldr      x8, [x25, #0x28]
L0297  add      x26, x26, #1
L0298  cbnz     x8, L0267
L0299  b        L0469
L0300  ldr      x8, [x25, #0x30]
L0301  cbz      x8, L0469
L0302  mov      x26, xzr
L0303  ldr      w9, [x8, #0x18]
L0304  cmp      x26, w9, sxtw
L0305  b.ge     L0325
L0306  cmp      x26, x9
L0307  b.hs     L0470
L0308  add      x9, x8, x26, lsl #2
L0309  ldr      w1, [x9, #0x20]
L0310  cbz      w1, L0322
L0311  ldr      x2, [x19, #0x20]
L0312  cbz      x2, L0469
L0313  ldr      x0, [x2, #0xa0]
L0314  cbz      x0, L0469
L0315  mov      w3, wzr
L0316  mov      w4, wzr
L0317  mov      w5, wzr
L0318  mov      w6, wzr
L0319  mov      x7, xzr
L0320  bl       BuffManger::AddBuff
L0321  ldr      x8, [x25, #0x30]
L0322  add      x26, x26, #1
L0323  cbnz     x8, L0303
L0324  b        L0469
L0325  ldr      x0, [x22, #0x28]
L0326  add      w24, w24, #1
L0327  cbnz     x0, L0197
L0328  b        L0469
L0329  ldr      x0, [x19, #0x38]
L0330  cbz      x0, L0469
L0331  adrp     x9, ext_00241
L0332  ldr      w10, [x0, #0x1c]
L0333  ldr      x8, [x0, #0x10]
L0334  ldr      x9, [x9, #0x710]
L0335  add      w10, w10, #1
L0336  ldr      x9, [x9]
L0337  str      w10, [x0, #0x1c]
L0338  cbz      x8, L0469
L0339  ldrsw    x10, [x0, #0x18]
L0340  ldr      w11, [x8, #0x18]
L0341  cmp      w10, w11
L0342  b.hs     L0348
L0343  add      w9, w10, #1
L0344  add      x8, x8, x10, lsl #3
L0345  str      w9, [x0, #0x18]
L0346  str      x23, [x8, #0x20]
L0347  b        L0353
L0348  ldr      x8, [x9, #0x20]
L0349  mov      x1, x23
L0350  ldr      x8, [x8, #0xc0]
L0351  ldr      x2, [x8, #0x70]
L0352  bl       ext_00075
L0353  ldr      x8, [x21, #0x28]
L0354  cbz      x8, L0469
L0355  mov      x22, xzr
L0356  ldr      w9, [x8, #0x18]
L0357  cmp      x22, w9, sxtw
L0358  b.ge     L0377
L0359  cmp      x22, x9
L0360  b.hs     L0470
L0361  ldr      x2, [x19, #0x20]
L0362  cbz      x2, L0469
L0363  ldr      x0, [x2, #0xa0]
L0364  cbz      x0, L0469
L0365  add      x8, x8, x22, lsl #2
L0366  ldr      w1, [x8, #0x20]
L0367  mov      w3, wzr
L0368  mov      w4, wzr
L0369  mov      w5, wzr
L0370  mov      w6, wzr
L0371  mov      x7, xzr
L0372  bl       BuffManger::AddBuff
L0373  ldr      x8, [x21, #0x28]
L0374  add      x22, x22, #1
L0375  cbnz     x8, L0356
L0376  b        L0469
L0377  ldr      x0, [x19, #0x20]
L0378  cbz      x0, L0469
L0379  ldr      x8, [x0]
L0380  ldp      x9, x1, [x8, #0x1b8]
L0381  blr      x9
L0382  ldrb     w8, [x21, #0x1c]
L0383  cmp      w0, w8
L0384  b.ne     L0409
L0385  ldr      x8, [x21, #0x30]
L0386  cbz      x8, L0469
L0387  mov      x22, xzr
L0388  ldr      w9, [x8, #0x18]
L0389  cmp      x22, w9, sxtw
L0390  b.ge     L0409
L0391  cmp      x22, x9
L0392  b.hs     L0470
L0393  ldr      x2, [x19, #0x20]
L0394  cbz      x2, L0469
L0395  ldr      x0, [x2, #0xa0]
L0396  cbz      x0, L0469
L0397  add      x8, x8, x22, lsl #2
L0398  ldr      w1, [x8, #0x20]
L0399  mov      w3, wzr
L0400  mov      w4, wzr
L0401  mov      w5, wzr
L0402  mov      w6, wzr
L0403  mov      x7, xzr
L0404  bl       BuffManger::AddBuff
L0405  ldr      x8, [x21, #0x30]
L0406  add      x22, x22, #1
L0407  cbnz     x8, L0388
L0408  b        L0469
L0409  ldr      x0, [x19, #0x30]
L0410  add      x20, x20, #1
L0411  cbnz     x0, L0115
L0412  b        L0469
L0413  ldp      x29, x30, [sp, #0x50]
L0414  ldp      x20, x19, [sp, #0x40]
L0415  ldp      x22, x21, [sp, #0x30]
L0416  ldp      x24, x23, [sp, #0x20]
L0417  ldp      x26, x25, [sp, #0x10]
L0418  ldp      x28, x27, [sp], #0x60
L0419  ret
L0420  adrp     x8, ext_00241
L0421  ldr      x8, [x8, #0x700]
L0422  ldr      x0, [x8]
L0423  bl       ext_00030
L0424  cbz      x0, L0469
L0425  mov      w1, #1
L0426  mov      x2, xzr
L0427  bl       SuperSkillConfigMgr::GetParamValue
L0428  str      x0, [x19, #0x40]
L0429  mov      x0, x19
L0430  mov      x1, xzr
L0431  bl       ActorEntityCmpt::get_Context
L0432  cbz      x0, L0469
L0433  mov      x8, x0
L0434  ldr      x0, [x29]
L0435  ldr      x20, [x8, #0x58]
L0436  ldr      w9, [x0, #0xe0]
L0437  cbnz     w9, L0440
L0438  bl       ext_00016
L0439  ldr      x0, [x29]
L0440  ldr      x8, [x0, #0xb8]
L0441  ldr      x21, [x8, #0x18]
L0442  adrp     x8, ext_00023
L0443  ldr      x8, [x8, #0xb28]
L0444  ldr      x0, [x8]
L0445  bl       ext_00004
L0446  adrp     x8, ext_00241
L0447  ldr      x8, [x8, #0x708]
L0448  mov      x1, x19
L0449  mov      x3, xzr
L0450  mov      x22, x0
L0451  ldr      x2, [x8]
L0452  bl       ext_00024
L0453  cbz      x20, L0469
L0454  adrp     x8, ext_00241
L0455  ldr      x8, [x8, #0x738]
L0456  add      x1, x19, #0x28
L0457  mov      x0, x20
L0458  mov      x3, x21
L0459  ldr      x2, [x8]
L0460  mov      x4, x22
L0461  ldp      x29, x30, [sp, #0x50]
L0462  ldp      x20, x19, [sp, #0x40]
L0463  ldp      x22, x21, [sp, #0x30]
L0464  ldp      x24, x23, [sp, #0x20]
L0465  ldp      x26, x25, [sp, #0x10]
L0466  mov      x5, xzr
L0467  ldp      x28, x27, [sp], #0x60
L0468  b        FTimerMgr::CreateLoopTimer
L0469  bl       ext_00011
L0470  bl       ext_00012

; 99412  HeroSuperSkillCmpt::Awake()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe80]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0xb28]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x740]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe80]
L0014  ldr      x8, [x19, #0x10]
L0015  cbz      x8, L0035
L0016  adrp     x9, ext_00023
L0017  ldr      x9, [x9, #0xb28]
L0018  adrp     x21, ext_00241
L0019  ldr      x20, [x8, #0x200]
L0020  ldr      x0, [x9]
L0021  ldr      x21, [x21, #0x740]
L0022  bl       ext_00004
L0023  ldr      x2, [x21]
L0024  mov      x1, x19
L0025  mov      x3, xzr
L0026  mov      x21, x0
L0027  bl       ext_00024
L0028  cbz      x20, L0039
L0029  ldr      x3, [x19, #0x10]
L0030  mov      w1, #4
L0031  mov      x0, x20
L0032  mov      x2, x21
L0033  mov      x4, xzr
L0034  bl       ActorEntityEventDispatcher::AddEventListener
L0035  mov      x0, x19
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  b        HeroSuperSkillCmpt::InitSuperSkillData
L0039  bl       ext_00011

; 99413  HeroSuperSkillCmpt::OnActorMuteAttack()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0028
L0003  mov      x1, xzr
L0004  mov      x19, x0
L0005  strh     wzr, [x8, #0xe8]
L0006  strb     wzr, [x8, #0xea]
L0007  str      xzr, [x8, #0xf0]
L0008  bl       ActorEntityCmpt::get_Context
L0009  cbz      x0, L0028
L0010  ldr      x0, [x0, #0x58]
L0011  cbz      x0, L0028
L0012  add      x1, x19, #0x70
L0013  mov      x2, xzr
L0014  bl       FTimerMgr::DestroyTimer
L0015  ldr      x8, [x19, #0x20]
L0016  cbz      x8, L0028
L0017  ldrb     w9, [x8, #0xea]
L0018  cbz      w9, L0026
L0019  ldrb     w9, [x8, #0xe8]
L0020  cbz      w9, L0026
L0021  str      wzr, [x19, #0x48]
L0022  str      xzr, [x19, #0x50]
L0023  ldr      x8, [x8, #0x248]
L0024  cbz      x8, L0028
L0025  strb     wzr, [x8, #0x33]
L0026  ldp      x19, x30, [sp], #0x10
L0027  ret
L0028  bl       ext_00011

; 99414  HeroSuperSkillCmpt::AddEnergy()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xe81]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x700]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x4e8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x4f0]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xe81]
L0023  ldr      x8, [x19, #0x38]
L0024  cbz      x8, L0136
L0025  ldr      x8, [x19, #0x10]
L0026  cbz      x8, L0135
L0027  ldrb     w9, [x8, #0x89]
L0028  cbz      w9, L0136
L0029  ldr      x8, [x8, #0x188]
L0030  cbz      x8, L0135
L0031  ldr      x0, [x8, #0x28]
L0032  cbz      x0, L0135
L0033  adrp     x26, ext_00001
L0034  adrp     x23, ext_00241
L0035  ldr      x26, [x26, #0x698]
L0036  ldr      x23, [x23, #0x700]
L0037  mov      w1, #0x3e
L0038  mov      x2, xzr
L0039  bl       ActorAttrData::GetAttr
L0040  ldr      x8, [x26]
L0041  mov      x20, x0
L0042  ldr      w9, [x8, #0xe0]
L0043  cbnz     w9, L0047
L0044  mov      x0, x8
L0045  bl       ext_00016
L0046  ldr      x8, [x26]
L0047  ldr      x8, [x8, #0xb8]
L0048  ldr      x0, [x23]
L0049  ldr      x21, [x8, #0x30]
L0050  bl       ext_00030
L0051  cbz      x0, L0135
L0052  mov      w1, #2
L0053  mov      x2, xzr
L0054  bl       SuperSkillConfigMgr::GetParamValue
L0055  mov      x22, x0
L0056  mov      x0, x19
L0057  mov      x1, xzr
L0058  bl       ActorEntityCmpt::get_Context
L0059  cbz      x0, L0135
L0060  ldr      x0, [x0, #0x30]
L0061  cbz      x0, L0135
L0062  mov      x1, xzr
L0063  bl       TSRandom::Next01
L0064  mov      x1, x0
L0065  mov      x0, x22
L0066  mov      x2, xzr
L0067  bl       FP::op_GreaterThanOrEqual
L0068  tbz      w0, #0, L0076
L0069  ldr      x0, [x23]
L0070  bl       ext_00030
L0071  cbz      x0, L0135
L0072  mov      w1, #3
L0073  mov      x2, xzr
L0074  bl       SuperSkillConfigMgr::GetParamValue
L0075  mov      x21, x0
L0076  ldr      x0, [x19, #0x38]
L0077  cbz      x0, L0135
L0078  adrp     x27, ext_00241
L0079  ldr      x27, [x27, #0x4f0]
L0080  mov      w22, wzr
L0081  ldr      w8, [x0, #0x18]
L0082  cmp      w22, w8
L0083  b.ge     L0136
L0084  ldr      x2, [x27]
L0085  mov      w1, w22
L0086  bl       ext_00039
L0087  cbz      x0, L0135
L0088  mov      x23, x0
L0089  ldr      x0, [x26]
L0090  ldp      x25, x24, [x23, #0x20]
L0091  ldr      w8, [x0, #0xe0]
L0092  cbnz     w8, L0094
L0093  bl       ext_00016
L0094  mov      x0, x25
L0095  mov      x1, x24
L0096  mov      x2, xzr
L0097  bl       FP::op_GreaterThanOrEqual
L0098  tbnz     w0, #0, L0132
L0099  ldr      x0, [x26]
L0100  ldr      x24, [x19, #0x40]
L0101  ldr      w8, [x0, #0xe0]
L0102  cbnz     w8, L0105
L0103  bl       ext_00016
L0104  ldr      x0, [x26]
L0105  ldr      x8, [x0, #0xb8]
L0106  mov      x1, x20
L0107  mov      x2, xzr
L0108  ldr      x0, [x8, #0x18]
L0109  bl       FP::op_Addition
L0110  ldr      x1, [x23, #0x48]
L0111  mov      x2, xzr
L0112  bl       FP::op_Addition
L0113  mov      x1, x0
L0114  mov      x0, x24
L0115  mov      x2, xzr
L0116  bl       FP::op_Multiply
L0117  mov      x1, x21
L0118  mov      x2, xzr
L0119  bl       FP::op_Addition
L0120  ldr      x8, [x23, #0x20]
L0121  mov      x1, x0
L0122  mov      x2, xzr
L0123  mov      x0, x8
L0124  bl       FP::op_Addition
L0125  ldr      x1, [x23, #0x28]
L0126  mov      x2, xzr
L0127  str      x0, [x23, #0x20]
L0128  bl       FP::op_GreaterThan
L0129  tbz      w0, #0, L0132
L0130  ldr      x8, [x23, #0x28]
L0131  str      x8, [x23, #0x20]
L0132  ldr      x0, [x19, #0x38]
L0133  add      w22, w22, #1
L0134  cbnz     x0, L0081
L0135  bl       ext_00011
L0136  ldp      x19, x30, [sp, #0x40]
L0137  ldp      x21, x20, [sp, #0x30]
L0138  ldp      x23, x22, [sp, #0x20]
L0139  ldp      x25, x24, [sp, #0x10]
L0140  ldp      x27, x26, [sp], #0x50
L0141  ret

; 99415  HeroSuperSkillCmpt::TriggerPlaySuperSkill()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xe82]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x4e8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x4f0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xe82]
L0019  ldr      x0, [x19, #0x20]
L0020  mov      x1, xzr
L0021  mov      x2, xzr
L0022  bl       ActorEntity::op_Equality
L0023  tbnz     w0, #0, L0074
L0024  ldr      w8, [x19, #0x48]
L0025  cbnz     w8, L0074
L0026  ldr      x0, [x19, #0x38]
L0027  cbz      x0, L0079
L0028  adrp     x24, ext_00241
L0029  adrp     x25, ext_00001
L0030  ldr      x24, [x24, #0x4f0]
L0031  ldr      x25, [x25, #0x698]
L0032  mov      w21, wzr
L0033  ldr      w8, [x0, #0x18]
L0034  cmp      w21, w8
L0035  b.ge     L0074
L0036  ldr      x2, [x24]
L0037  mov      w1, w21
L0038  bl       ext_00039
L0039  cbz      x0, L0079
L0040  mov      x20, x0
L0041  ldr      x0, [x25]
L0042  ldp      x23, x22, [x20, #0x20]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0046
L0045  bl       ext_00016
L0046  mov      x0, x23
L0047  mov      x1, x22
L0048  mov      x2, xzr
L0049  bl       FP::op_LessThan
L0050  tbz      w0, #0, L0055
L0051  ldr      x0, [x19, #0x38]
L0052  add      w21, w21, #1
L0053  cbnz     x0, L0033
L0054  b        L0079
L0055  ldr      x0, [x19, #0x20]
L0056  cbz      x0, L0079
L0057  ldr      x8, [x0]
L0058  ldp      x9, x1, [x8, #0x1b8]
L0059  blr      x9
L0060  ldrb     w8, [x20, #0x30]
L0061  ldr      x9, [x19, #0x20]
L0062  mov      w10, #0x34
L0063  cmp      w0, w8
L0064  mov      w8, #0x38
L0065  csel     x8, x8, x10, eq
L0066  cbz      x9, L0079
L0067  ldr      x9, [x9, #0x248]
L0068  cbz      x9, L0079
L0069  ldr      w8, [x20, x8]
L0070  mov      w10, #1
L0071  strb     w10, [x9, #0x33]
L0072  str      x20, [x19, #0x50]
L0073  str      w8, [x19, #0x48]
L0074  ldp      x19, x30, [sp, #0x30]
L0075  ldp      x21, x20, [sp, #0x20]
L0076  ldp      x23, x22, [sp, #0x10]
L0077  ldp      x25, x24, [sp], #0x40
L0078  ret
L0079  bl       ext_00011

; 99416  HeroSuperSkillCmpt::PlaySuperSkill(skillId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xe83]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x748]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x538]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00023
L0018  ldr      x0, [x0, #0x548]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00137
L0021  ldr      x0, [x0, #0x148]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0xe83]
L0025  mov      w1, w20
L0026  bl       HeroSuperSkillCmpt::GetSuperSkillIntervalTime
L0027  str      x0, [x19, #0x60]
L0028  mov      x0, x19
L0029  bl       HeroSuperSkillCmpt::CheckDoubleHit
L0030  ldr      x8, [x19, #0x50]
L0031  cbz      x8, L0146
L0032  ldr      x8, [x8, #0x18]
L0033  cbz      x8, L0146
L0034  adrp     x9, ext_00137
L0035  ldr      x9, [x9, #0x148]
L0036  ldr      w8, [x8, #0x10]
L0037  ldr      x21, [x19, #0x20]
L0038  add      x1, sp, #0xc
L0039  ldr      x0, [x9]
L0040  str      w8, [sp, #0xc]
L0041  bl       ext_00040
L0042  cbz      x21, L0146
L0043  mov      x2, x0
L0044  mov      w1, #0x422
L0045  mov      w3, #1
L0046  mov      x0, x21
L0047  mov      w4, wzr
L0048  mov      x5, xzr
L0049  bl       Entity::SendVisualEvent
L0050  ldr      x2, [x19, #0x20]
L0051  cbz      x2, L0146
L0052  ldr      x0, [x2, #0x200]
L0053  cbz      x0, L0146
L0054  adrp     x8, ext_00241
L0055  ldr      x8, [x8, #0x748]
L0056  mov      w1, #0x29
L0057  ldr      x3, [x8]
L0058  bl       ext_00097
L0059  ldr      x8, [x19, #0x50]
L0060  cbz      x8, L0146
L0061  ldr      x0, [x8, #0x50]
L0062  cbz      x0, L0146
L0063  ldr      w8, [x0, #0x18]
L0064  cmp      w8, #1
L0065  b.lt     L0094
L0066  adrp     x22, ext_00023
L0067  ldr      x22, [x22, #0x548]
L0068  mov      w21, wzr
L0069  ldr      w8, [x0, #0x18]
L0070  cmp      w21, w8
L0071  b.ge     L0094
L0072  ldr      x2, [x22]
L0073  mov      w1, w21
L0074  bl       ext_00193
L0075  cbz      w0, L0088
L0076  ldr      x8, [x19, #0x20]
L0077  cbz      x8, L0146
L0078  mov      w1, w0
L0079  ldr      x0, [x8, #0xa0]
L0080  cbz      x0, L0146
L0081  ldr      x2, [x19, #0x10]
L0082  mov      w3, wzr
L0083  mov      w4, wzr
L0084  mov      w5, wzr
L0085  mov      w6, wzr
L0086  mov      x7, xzr
L0087  bl       BuffManger::AddBuff
L0088  ldr      x8, [x19, #0x50]
L0089  cbz      x8, L0146
L0090  ldr      x0, [x8, #0x50]
L0091  add      w21, w21, #1
L0092  cbnz     x0, L0069
L0093  b        L0146
L0094  ldr      x8, [x19, #0x20]
L0095  cbz      x8, L0146
L0096  ldr      x0, [x8, #0x228]
L0097  cbz      x0, L0146
L0098  adrp     x21, ext_00001
L0099  ldr      x21, [x21, #0x698]
L0100  mov      w3, #1
L0101  mov      w1, w20
L0102  mov      x2, xzr
L0103  mov      w4, wzr
L0104  mov      x5, xzr
L0105  mov      x6, xzr
L0106  bl       SkillCaster::PlaySkill
L0107  ldr      x8, [x19, #0x20]
L0108  cbz      x8, L0128
L0109  ldr      x8, [x8, #0xf0]
L0110  cbz      x8, L0128
L0111  mov      x0, x19
L0112  mov      x1, xzr
L0113  bl       ActorEntityCmpt::get_Context
L0114  cbz      x0, L0146
L0115  ldr      x8, [x21]
L0116  ldr      x20, [x0, #0x20]
L0117  ldr      x21, [x19, #0x60]
L0118  ldr      w9, [x8, #0xe0]
L0119  cbnz     w9, L0122
L0120  mov      x0, x8
L0121  bl       ext_00016
L0122  mov      x0, x20
L0123  mov      x1, x21
L0124  mov      x2, xzr
L0125  bl       FP::op_Addition
L0126  str      x0, [x19, #0x68]
L0127  b        L0142
L0128  ldr      x0, [x21]
L0129  ldr      x20, [x19, #0x50]
L0130  ldr      w8, [x0, #0xe0]
L0131  cbnz     w8, L0133
L0132  bl       ext_00016
L0133  mov      w0, wzr
L0134  mov      x1, xzr
L0135  bl       FP::op_Implicit
L0136  cbz      x20, L0146
L0137  str      x0, [x20, #0x20]
L0138  mov      x0, x19
L0139  bl       HeroSuperSkillCmpt::DelayEndSuperSkill
L0140  str      wzr, [x19, #0x48]
L0141  str      xzr, [x19, #0x50]
L0142  ldp      x19, x30, [sp, #0x20]
L0143  ldp      x21, x20, [sp, #0x10]
L0144  ldr      x22, [sp], #0x30
L0145  ret
L0146  bl       ext_00011

; 99417  HeroSuperSkillCmpt::get_HaveCopyDoubleHitSKill()
L0000  ldr      x8, [x0, #0x20]
L0001  cbz      x8, L0006
L0002  ldr      x8, [x8, #0xf0]
L0003  cmp      x8, #0
L0004  cset     w0, ne
L0005  ret
L0006  mov      w0, wzr
L0007  ret

; 99418  HeroSuperSkillCmpt::CheckDoubleHit()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe84]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x750]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xaa0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x4a8]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xe84]
L0024  ldr      x0, [x19, #0x20]
L0025  cbz      x0, L0131
L0026  ldr      x8, [x0, #0xf0]
L0027  mov      x1, xzr
L0028  cmp      x8, #0
L0029  cset     w8, ne
L0030  strb     w8, [x0, #0xea]
L0031  bl       ActorEntity::ClearCopySKillData
L0032  ldr      x20, [x19, #0x20]
L0033  cbz      x20, L0131
L0034  ldr      x8, [x20, #0xf0]
L0035  cbz      x8, L0042
L0036  ldr      w9, [x19, #0x48]
L0037  str      w9, [x20, #0xf8]
L0038  ldr      x8, [x8, #0x10]
L0039  str      x8, [x20, #0x100]
L0040  ldr      x20, [x19, #0x20]
L0041  cbz      x20, L0131
L0042  ldr      x0, [x20, #0xa0]
L0043  cbz      x0, L0131
L0044  ldrb     w1, [x20, #0xea]
L0045  mov      x2, xzr
L0046  bl       BuffManger::GetDoubleHitData
L0047  str      x0, [x20, #0xf0]
L0048  ldr      x8, [x19, #0x20]
L0049  cbz      x8, L0131
L0050  ldr      x9, [x8, #0xf0]
L0051  cbz      x9, L0058
L0052  mov      w9, #0x101
L0053  strh     w9, [x8, #0xe8]
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldp      x23, x22, [sp], #0x30
L0057  ret
L0058  ldrb     w9, [x8, #0xea]
L0059  strb     wzr, [x8, #0xe9]
L0060  cbz      w9, L0054
L0061  ldrb     w8, [x8, #0xe8]
L0062  cbz      w8, L0054
L0063  adrp     x20, ext_00001
L0064  ldr      x20, [x20, #0x698]
L0065  ldr      x0, [x20]
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0070
L0068  bl       ext_00016
L0069  ldr      x0, [x20]
L0070  ldr      x8, [x0, #0xb8]
L0071  ldr      x21, [x19, #0x60]
L0072  mov      x0, x19
L0073  mov      x1, xzr
L0074  ldr      x20, [x8, #0x58]
L0075  bl       ActorEntityCmpt::get_Context
L0076  cbz      x0, L0131
L0077  ldr      x1, [x0, #0x10]
L0078  adrp     x22, ext_00001
L0079  ldr      x22, [x22, #0xaa0]
L0080  mov      x0, x21
L0081  mov      x2, xzr
L0082  bl       FP::op_Subtraction
L0083  ldr      x8, [x22]
L0084  mov      x21, x0
L0085  ldr      w9, [x8, #0xe0]
L0086  cbnz     w9, L0089
L0087  mov      x0, x8
L0088  bl       ext_00016
L0089  mov      x0, x20
L0090  mov      x1, x21
L0091  mov      x2, xzr
L0092  bl       TSMath::Max
L0093  mov      x20, x0
L0094  mov      x0, x19
L0095  mov      x1, xzr
L0096  bl       ActorEntityCmpt::get_Context
L0097  cbz      x0, L0131
L0098  ldr      x0, [x0, #0x58]
L0099  cbz      x0, L0131
L0100  add      x21, x19, #0x70
L0101  mov      x1, x21
L0102  mov      x2, xzr
L0103  bl       FTimerMgr::DestroyTimer
L0104  mov      x0, x19
L0105  mov      x1, xzr
L0106  bl       ActorEntityCmpt::get_Context
L0107  cbz      x0, L0131
L0108  adrp     x8, ext_00023
L0109  ldr      x8, [x8, #0xb28]
L0110  ldr      x22, [x0, #0x58]
L0111  adrp     x23, ext_00241
L0112  ldr      x0, [x8]
L0113  ldr      x23, [x23, #0x750]
L0114  bl       ext_00004
L0115  ldr      x2, [x23]
L0116  mov      x1, x19
L0117  mov      x3, xzr
L0118  mov      x23, x0
L0119  bl       ext_00024
L0120  cbz      x22, L0131
L0121  adrp     x8, ext_00241
L0122  ldr      x8, [x8, #0x4a8]
L0123  mov      x0, x22
L0124  mov      x2, x20
L0125  mov      x3, x23
L0126  ldr      x1, [x8]
L0127  mov      x4, xzr
L0128  bl       FTimerMgr::CreateOnceTimer
L0129  str      x0, [x21]
L0130  b        L0054
L0131  bl       ext_00011

; 99419  HeroSuperSkillCmpt::FixedUpdate(deltaTime)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xe85]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x4e8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x4f0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xb60]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xe85]
L0023  mov      x0, x19
L0024  mov      x1, x20
L0025  mov      x2, xzr
L0026  bl       ActorEntityCmpt::FixedUpdate
L0027  ldr      x0, [x19, #0x20]
L0028  mov      x1, xzr
L0029  mov      x2, xzr
L0030  bl       ActorEntity::op_Equality
L0031  tbnz     w0, #0, L0115
L0032  ldr      x8, [x19, #0x20]
L0033  cbz      x8, L0138
L0034  ldrb     w8, [x8, #0x89]
L0035  cbz      w8, L0115
L0036  adrp     x23, ext_00001
L0037  ldr      w8, [x19, #0x48]
L0038  ldr      x23, [x23, #0x698]
L0039  cbnz     w8, L0081
L0040  ldr      x0, [x19, #0x38]
L0041  cbz      x0, L0138
L0042  adrp     x25, ext_00241
L0043  adrp     x24, ext_00191
L0044  ldr      x25, [x25, #0x4f0]
L0045  ldr      x24, [x24, #0xb60]
L0046  mov      w20, wzr
L0047  ldr      w8, [x0, #0x18]
L0048  cmp      w20, w8
L0049  b.ge     L0079
L0050  ldr      x2, [x25]
L0051  mov      w1, w20
L0052  bl       ext_00039
L0053  cbz      x0, L0138
L0054  ldr      x8, [x23]
L0055  ldp      x22, x21, [x0, #0x20]
L0056  ldr      w9, [x8, #0xe0]
L0057  cbnz     w9, L0060
L0058  mov      x0, x8
L0059  bl       ext_00016
L0060  mov      x0, x22
L0061  mov      x1, x21
L0062  mov      x2, xzr
L0063  bl       FP::op_GreaterThanOrEqual
L0064  tbnz     w0, #0, L0069
L0065  ldr      x0, [x19, #0x38]
L0066  add      w20, w20, #1
L0067  cbnz     x0, L0047
L0068  b        L0138
L0069  ldr      x8, [x19, #0x20]
L0070  cbz      x8, L0138
L0071  ldr      x8, [x8, #0x90]
L0072  cbz      x8, L0138
L0073  ldr      x8, [x8, #0x28]
L0074  cbz      x8, L0138
L0075  ldrb     w8, [x8, #0xa1]
L0076  cbz      w8, L0120
L0077  mov      x0, x19
L0078  bl       HeroSuperSkillCmpt::TriggerPlaySuperSkill
L0079  ldr      w8, [x19, #0x48]
L0080  cbz      w8, L0115
L0081  ldr      x8, [x19, #0x20]
L0082  cbz      x8, L0138
L0083  ldr      x0, [x8, #0x228]
L0084  cbz      x0, L0138
L0085  mov      x1, xzr
L0086  bl       SkillCaster::HaveWaitingSkillPlay
L0087  tbnz     w0, #0, L0115
L0088  mov      x0, x19
L0089  mov      x1, xzr
L0090  bl       ActorEntityCmpt::get_Context
L0091  cbz      x0, L0138
L0092  ldr      x8, [x23]
L0093  ldr      x20, [x0, #0x20]
L0094  ldr      x21, [x19, #0x68]
L0095  ldr      w9, [x8, #0xe0]
L0096  cbnz     w9, L0099
L0097  mov      x0, x8
L0098  bl       ext_00016
L0099  mov      x0, x20
L0100  mov      x1, x21
L0101  mov      x2, xzr
L0102  bl       FP::op_GreaterThanOrEqual
L0103  tbz      w0, #0, L0115
L0104  ldr      x0, [x19, #0x20]
L0105  cbz      x0, L0138
L0106  bl       HeroEntity::CheckCanPlaySuperSkill
L0107  tbz      w0, #0, L0115
L0108  ldr      w1, [x19, #0x48]
L0109  mov      x0, x19
L0110  ldp      x19, x30, [sp, #0x30]
L0111  ldp      x21, x20, [sp, #0x20]
L0112  ldp      x23, x22, [sp, #0x10]
L0113  ldp      x25, x24, [sp], #0x40
L0114  b        HeroSuperSkillCmpt::PlaySuperSkill
L0115  ldp      x19, x30, [sp, #0x30]
L0116  ldp      x21, x20, [sp, #0x20]
L0117  ldp      x23, x22, [sp, #0x10]
L0118  ldp      x25, x24, [sp], #0x40
L0119  ret
L0120  mov      x0, x19
L0121  mov      x1, xzr
L0122  bl       ActorEntityCmpt::get_Context
L0123  cbz      x0, L0138
L0124  ldr      x8, [x0, #0x78]
L0125  cbz      x8, L0079
L0126  ldr      x9, [x8]
L0127  ldr      x8, [x24]
L0128  ldrb     w11, [x9, #0x130]
L0129  ldrb     w10, [x8, #0x130]
L0130  cmp      w11, w10
L0131  b.lo     L0079
L0132  ldr      x9, [x9, #0xc8]
L0133  add      x9, x9, x10, lsl #3
L0134  ldur     x9, [x9, #-8]
L0135  cmp      x9, x8
L0136  b.ne     L0079
L0137  b        L0077
L0138  bl       ext_00011

; 99420  HeroSuperSkillCmpt::DelayEndSuperSkill(skillId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe86]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x758]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x760]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xe86]
L0018  mov      x0, x19
L0019  mov      x1, xzr
L0020  bl       ActorEntityCmpt::get_Context
L0021  cbz      x0, L0059
L0022  ldr      x0, [x0, #0x58]
L0023  cbz      x0, L0059
L0024  add      x20, x19, #0x58
L0025  mov      x1, x20
L0026  mov      x2, xzr
L0027  bl       FTimerMgr::DestroyTimer
L0028  mov      x0, x19
L0029  mov      x1, xzr
L0030  bl       ActorEntityCmpt::get_Context
L0031  cbz      x0, L0059
L0032  adrp     x8, ext_00023
L0033  ldr      x8, [x8, #0xb28]
L0034  ldr      x22, [x0, #0x58]
L0035  adrp     x23, ext_00241
L0036  ldr      x21, [x19, #0x60]
L0037  ldr      x0, [x8]
L0038  ldr      x23, [x23, #0x758]
L0039  bl       ext_00004
L0040  ldr      x2, [x23]
L0041  mov      x1, x19
L0042  mov      x3, xzr
L0043  mov      x23, x0
L0044  bl       ext_00024
L0045  cbz      x22, L0059
L0046  adrp     x8, ext_00241
L0047  ldr      x8, [x8, #0x760]
L0048  mov      x0, x22
L0049  mov      x2, x21
L0050  mov      x3, x23
L0051  ldr      x1, [x8]
L0052  mov      x4, xzr
L0053  bl       FTimerMgr::CreateOnceTimer
L0054  str      x0, [x20]
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  ldp      x23, x22, [sp], #0x30
L0058  ret
L0059  bl       ext_00011

; 99421  HeroSuperSkillCmpt::GetSuperSkillIntervalTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe87]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe87]
L0011  adrp     x20, ext_00001
L0012  ldr      w1, [x19, #0x48]
L0013  ldr      x20, [x20, #0x698]
L0014  cbz      w1, L0035
L0015  ldr      x8, [x19, #0x20]
L0016  cbz      x8, L0046
L0017  ldr      x0, [x8, #0x228]
L0018  cbz      x0, L0046
L0019  mov      x2, xzr
L0020  bl       SkillCaster::FindAttachPlayData
L0021  cbz      x0, L0035
L0022  ldr      x8, [x0, #0x38]
L0023  cbz      x8, L0035
L0024  ldr      x8, [x8, #0x10]
L0025  cbz      x8, L0035
L0026  ldr      x9, [x8, #0x18]
L0027  cbz      x9, L0035
L0028  cbz      w9, L0047
L0029  ldr      x8, [x8, #0x20]
L0030  cbz      x8, L0046
L0031  ldr      x8, [x8, #0x68]
L0032  cbz      x8, L0046
L0033  add      x8, x8, #0x10
L0034  b        L0042
L0035  ldr      x0, [x20]
L0036  ldr      w8, [x0, #0xe0]
L0037  cbnz     w8, L0040
L0038  bl       ext_00016
L0039  ldr      x0, [x20]
L0040  ldr      x8, [x0, #0xb8]
L0041  add      x8, x8, #0x30
L0042  ldr      x0, [x8]
L0043  ldp      x19, x30, [sp, #0x10]
L0044  ldr      x20, [sp], #0x20
L0045  ret
L0046  bl       ext_00011
L0047  bl       ext_00012

; 99422  HeroSuperSkillCmpt::GetSuperSkillIntervalTime(skillId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xe88]
L0005  ldr      x21, [x21, #0xc40]
L0006  mov      w19, w1
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xc40]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xe88]
L0016  ldr      x0, [x21]
L0017  bl       ext_00030
L0018  cbz      x0, L0038
L0019  mov      w1, w19
L0020  mov      x2, xzr
L0021  bl       SkillConfigMgr::GetSkillBaseConfig
L0022  cbz      x0, L0025
L0023  add      x8, x0, #0x38
L0024  b        L0034
L0025  adrp     x19, ext_00001
L0026  ldr      x19, [x19, #0x698]
L0027  ldr      x0, [x19]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0032
L0030  bl       ext_00016
L0031  ldr      x0, [x19]
L0032  ldr      x8, [x0, #0xb8]
L0033  add      x8, x8, #0x30
L0034  ldr      x0, [x8]
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldp      x21, x20, [sp], #0x20
L0037  ret
L0038  bl       ext_00011

; 99423  HeroSuperSkillCmpt::IsHaveExclusiveCollection(skillId, collectionId)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xe89]
L0007  mov      w19, w2
L0008  mov      w20, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x720]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x4e8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0x4f0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0x728]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0xe89]
L0025  ldr      x0, [x21, #0x38]
L0026  cbz      x0, L0070
L0027  adrp     x25, ext_00241
L0028  adrp     x26, ext_00241
L0029  ldr      x25, [x25, #0x4f0]
L0030  ldr      x26, [x26, #0x728]
L0031  mov      w22, wzr
L0032  ldr      w8, [x0, #0x18]
L0033  cmp      w22, w8
L0034  b.ge     L0076
L0035  ldr      x2, [x25]
L0036  mov      w1, w22
L0037  bl       ext_00039
L0038  cbz      x0, L0068
L0039  ldr      w8, [x0, #0x34]
L0040  mov      x23, x0
L0041  cmp      w8, w20
L0042  b.eq     L0046
L0043  ldr      w8, [x23, #0x38]
L0044  cmp      w8, w20
L0045  b.ne     L0065
L0046  ldr      x8, [x23, #0x18]
L0047  cbz      x8, L0068
L0048  mov      w24, wzr
L0049  ldr      x0, [x8, #0x28]
L0050  cbz      x0, L0068
L0051  ldr      w8, [x0, #0x18]
L0052  cmp      w24, w8
L0053  b.ge     L0065
L0054  ldr      x2, [x26]
L0055  mov      w1, w24
L0056  bl       ext_00039
L0057  cbz      x0, L0068
L0058  ldr      w8, [x0, #0x14]
L0059  cmp      w8, w19
L0060  b.eq     L0069
L0061  ldr      x8, [x23, #0x18]
L0062  add      w24, w24, #1
L0063  cbnz     x8, L0049
L0064  b        L0068
L0065  ldr      x0, [x21, #0x38]
L0066  add      w22, w22, #1
L0067  cbnz     x0, L0032
L0068  bl       ext_00011
L0069  mov      w0, #1
L0070  ldp      x19, x30, [sp, #0x40]
L0071  ldp      x21, x20, [sp, #0x30]
L0072  ldp      x23, x22, [sp, #0x20]
L0073  ldp      x25, x24, [sp, #0x10]
L0074  ldr      x26, [sp], #0x50
L0075  ret
L0076  mov      w0, wzr
L0077  b        L0070

; 99424  HeroSuperSkillCmpt::CalculateCollectionDamageRate(skillId, damageRate)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xe8a]
L0007  mov      x19, x2
L0008  mov      w20, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x4e8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0x4f0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x22, #0xe8a]
L0022  ldr      x0, [x21, #0x38]
L0023  cbz      x0, L0058
L0024  adrp     x25, ext_00241
L0025  adrp     x26, ext_00001
L0026  ldr      x25, [x25, #0x4f0]
L0027  ldr      x26, [x26, #0x698]
L0028  mov      w22, wzr
L0029  ldr      w8, [x0, #0x18]
L0030  cmp      w22, w8
L0031  b.ge     L0058
L0032  ldr      x2, [x25]
L0033  mov      w1, w22
L0034  bl       ext_00039
L0035  cbz      x0, L0057
L0036  ldr      w8, [x0, #0x34]
L0037  cmp      w8, w20
L0038  b.eq     L0042
L0039  ldr      w8, [x0, #0x38]
L0040  cmp      w8, w20
L0041  b.ne     L0054
L0042  ldr      x8, [x26]
L0043  ldr      x23, [x19]
L0044  ldr      x24, [x0, #0x40]
L0045  ldr      w9, [x8, #0xe0]
L0046  cbnz     w9, L0049
L0047  mov      x0, x8
L0048  bl       ext_00016
L0049  mov      x0, x23
L0050  mov      x1, x24
L0051  mov      x2, xzr
L0052  bl       FP::op_Addition
L0053  str      x0, [x19]
L0054  ldr      x0, [x21, #0x38]
L0055  add      w22, w22, #1
L0056  cbnz     x0, L0029
L0057  bl       ext_00011
L0058  ldp      x19, x30, [sp, #0x40]
L0059  ldp      x21, x20, [sp, #0x30]
L0060  ldp      x23, x22, [sp, #0x20]
L0061  ldp      x25, x24, [sp, #0x10]
L0062  ldr      x26, [sp], #0x50
L0063  ret

; 99425  HeroSuperSkillCmpt::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe8b]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0xb28]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x740]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe8b]
L0014  mov      x0, x19
L0015  mov      x1, xzr
L0016  bl       ActorEntityCmpt::get_Context
L0017  cbz      x0, L0063
L0018  ldr      x0, [x0, #0x58]
L0019  cbz      x0, L0063
L0020  add      x1, x19, #0x28
L0021  mov      x2, xzr
L0022  bl       FTimerMgr::DestroyTimer
L0023  mov      x0, x19
L0024  mov      x1, xzr
L0025  bl       ActorEntityCmpt::get_Context
L0026  cbz      x0, L0063
L0027  ldr      x0, [x0, #0x58]
L0028  cbz      x0, L0063
L0029  add      x1, x19, #0x58
L0030  mov      x2, xzr
L0031  bl       FTimerMgr::DestroyTimer
L0032  ldr      x8, [x19, #0x10]
L0033  cbz      x8, L0052
L0034  adrp     x9, ext_00023
L0035  ldr      x9, [x9, #0xb28]
L0036  adrp     x21, ext_00241
L0037  ldr      x20, [x8, #0x200]
L0038  ldr      x0, [x9]
L0039  ldr      x21, [x21, #0x740]
L0040  bl       ext_00004
L0041  ldr      x2, [x21]
L0042  mov      x1, x19
L0043  mov      x3, xzr
L0044  mov      x21, x0
L0045  bl       ext_00024
L0046  cbz      x20, L0063
L0047  mov      w1, #4
L0048  mov      x0, x20
L0049  mov      x2, x21
L0050  mov      x3, xzr
L0051  bl       ActorEntityEventDispatcher::RemoveEventListener
L0052  mov      x0, x19
L0053  mov      x1, xzr
L0054  bl       ActorEntityCmpt::get_Context
L0055  cbz      x0, L0063
L0056  ldr      x0, [x0, #0x58]
L0057  cbz      x0, L0063
L0058  add      x1, x19, #0x70
L0059  ldp      x19, x30, [sp, #0x10]
L0060  mov      x2, xzr
L0061  ldp      x21, x20, [sp], #0x20
L0062  b        FTimerMgr::DestroyTimer
L0063  bl       ext_00011

; 99426  HeroSuperSkillCmpt::.ctor()
L0000  mov      x1, xzr
L0001  b        ActorEntityCmpt::.ctor

; 99427  HeroSuperSkillCmpt::<CheckDoubleHit>b__24_0()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0006
L0003  strb     wzr, [x8, #0xe8]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 99428  HeroSuperSkillCmpt::<DelayEndSuperSkill>b__26_0()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0008
L0003  ldr      x8, [x8, #0x248]
L0004  cbz      x8, L0008
L0005  strb     wzr, [x8, #0x33]
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  bl       ext_00011
