; 100750  GamePlaySkillCfgMgr::.ctor()
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  adrp     x23, ext_00137
L0008  adrp     x20, ext_00137
L0009  adrp     x21, ext_00137
L0010  adrp     x29, ext_00137
L0011  adrp     x28, ext_00137
L0012  adrp     x27, ext_00137
L0013  adrp     x26, ext_00137
L0014  adrp     x25, ext_00137
L0015  adrp     x24, ext_00137
L0016  ldr      x23, [x23, #0xb18]
L0017  ldr      x20, [x20, #0xb20]
L0018  ldr      x21, [x21, #0xb28]
L0019  ldr      x29, [x29, #0xb30]
L0020  ldr      x28, [x28, #0xb38]
L0021  ldr      x27, [x27, #0xb40]
L0022  ldr      x26, [x26, #0xb48]
L0023  ldrb     w8, [x22, #0x7ff]
L0024  ldr      x25, [x25, #0xb50]
L0025  ldr      x24, [x24, #0xb58]
L0026  mov      x19, x0
L0027  tbnz     w8, #0, L0111
L0028  adrp     x0, ext_00137
L0029  ldr      x0, [x0, #0xb60]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00137
L0032  ldr      x0, [x0, #0xb68]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00137
L0035  ldr      x0, [x0, #0xb70]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00137
L0038  ldr      x0, [x0, #0xb78]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00137
L0041  ldr      x0, [x0, #0xb80]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00137
L0044  ldr      x0, [x0, #0xb88]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00137
L0047  ldr      x0, [x0, #0xb90]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00137
L0050  ldr      x0, [x0, #0xb40]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00137
L0053  ldr      x0, [x0, #0xb38]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00137
L0056  ldr      x0, [x0, #0xb98]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00137
L0059  ldr      x0, [x0, #0xba0]
L0060  bl       ext_00002
L0061  adrp     x0, ext_00137
L0062  ldr      x0, [x0, #0xba8]
L0063  bl       ext_00002
L0064  adrp     x0, ext_00137
L0065  ldr      x0, [x0, #0xbb0]
L0066  bl       ext_00002
L0067  adrp     x0, ext_00137
L0068  ldr      x0, [x0, #0xb50]
L0069  bl       ext_00002
L0070  adrp     x0, ext_00137
L0071  ldr      x0, [x0, #0xbb8]
L0072  bl       ext_00002
L0073  adrp     x0, ext_00137
L0074  ldr      x0, [x0, #0xb20]
L0075  bl       ext_00002
L0076  adrp     x0, ext_00137
L0077  ldr      x0, [x0, #0xb30]
L0078  bl       ext_00002
L0079  adrp     x0, ext_00137
L0080  ldr      x0, [x0, #0xb18]
L0081  bl       ext_00002
L0082  adrp     x0, ext_00137
L0083  ldr      x0, [x0, #0xb48]
L0084  bl       ext_00002
L0085  adrp     x0, ext_00137
L0086  ldr      x0, [x0, #0xb28]
L0087  bl       ext_00002
L0088  adrp     x0, ext_00137
L0089  ldr      x0, [x0, #0xbc0]
L0090  bl       ext_00002
L0091  adrp     x0, ext_00137
L0092  ldr      x0, [x0, #0xbc8]
L0093  bl       ext_00002
L0094  adrp     x0, ext_00137
L0095  ldr      x0, [x0, #0xbd0]
L0096  bl       ext_00002
L0097  adrp     x0, ext_00137
L0098  ldr      x0, [x0, #0xbd8]
L0099  bl       ext_00002
L0100  adrp     x0, ext_00137
L0101  ldr      x0, [x0, #0xbe0]
L0102  bl       ext_00002
L0103  adrp     x0, ext_00137
L0104  ldr      x0, [x0, #0xbe8]
L0105  bl       ext_00002
L0106  adrp     x0, ext_00137
L0107  ldr      x0, [x0, #0xb58]
L0108  bl       ext_00002
L0109  mov      w8, #1
L0110  strb     w8, [x22, #0x7ff]
L0111  ldr      x0, [x23]
L0112  bl       ext_00004
L0113  ldr      x1, [x20]
L0114  mov      x20, x0
L0115  bl       ext_00383
L0116  str      x20, [x19, #0x10]
L0117  ldr      x0, [x21]
L0118  bl       ext_00004
L0119  ldr      x1, [x29]
L0120  mov      x20, x0
L0121  bl       ext_00395
L0122  str      x20, [x19, #0x18]
L0123  ldr      x0, [x28]
L0124  bl       ext_00004
L0125  ldr      x1, [x27]
L0126  mov      x20, x0
L0127  bl       ext_00375
L0128  str      x20, [x19, #0x20]
L0129  ldr      x0, [x26]
L0130  bl       ext_00004
L0131  ldr      x1, [x25]
L0132  mov      x20, x0
L0133  bl       ext_00383
L0134  str      x20, [x19, #0x28]
L0135  adrp     x8, ext_00137
L0136  ldr      x8, [x8, #0xbc0]
L0137  ldr      x0, [x8]
L0138  bl       ext_00004
L0139  adrp     x8, ext_00137
L0140  ldr      x8, [x8, #0xbb8]
L0141  mov      x20, x0
L0142  ldr      x1, [x8]
L0143  bl       ext_00383
L0144  str      x20, [x19, #0x30]
L0145  adrp     x8, ext_00137
L0146  ldr      x8, [x8, #0xb88]
L0147  mov      x0, x19
L0148  ldr      x1, [x8]
L0149  bl       ext_00167
L0150  ldr      x0, [x24]
L0151  ldr      x20, [x19, #0x10]
L0152  ldr      w8, [x0, #0xe0]
L0153  cbnz     w8, L0156
L0154  bl       ext_00016
L0155  ldr      x0, [x24]
L0156  ldr      x8, [x0, #0xb8]
L0157  ldr      x21, [x8, #8]
L0158  cbnz     x21, L0179
L0159  adrp     x23, ext_00137
L0160  adrp     x21, ext_00137
L0161  ldr      w8, [x0, #0xe0]
L0162  ldr      x23, [x23, #0xb70]
L0163  ldr      x21, [x21, #0xbc8]
L0164  cbnz     w8, L0167
L0165  bl       ext_00016
L0166  ldr      x0, [x24]
L0167  ldr      x8, [x0, #0xb8]
L0168  ldr      x0, [x23]
L0169  ldr      x22, [x8]
L0170  bl       ext_00004
L0171  ldr      x2, [x21]
L0172  mov      x1, x22
L0173  mov      x3, xzr
L0174  mov      x21, x0
L0175  bl       ext_00376
L0176  ldr      x8, [x24]
L0177  ldr      x8, [x8, #0xb8]
L0178  str      x21, [x8, #8]
L0179  cbz      x20, L0338
L0180  adrp     x8, ext_00137
L0181  ldr      x8, [x8, #0xba0]
L0182  mov      x0, x20
L0183  mov      x1, x21
L0184  ldr      x2, [x8]
L0185  bl       ext_00385
L0186  ldr      x0, [x24]
L0187  ldr      x20, [x19, #0x18]
L0188  ldr      w8, [x0, #0xe0]
L0189  cbnz     w8, L0192
L0190  bl       ext_00016
L0191  ldr      x0, [x24]
L0192  ldr      x8, [x0, #0xb8]
L0193  ldr      x21, [x8, #0x10]
L0194  cbnz     x21, L0215
L0195  adrp     x23, ext_00137
L0196  adrp     x21, ext_00137
L0197  ldr      w8, [x0, #0xe0]
L0198  ldr      x23, [x23, #0xb80]
L0199  ldr      x21, [x21, #0xbd0]
L0200  cbnz     w8, L0203
L0201  bl       ext_00016
L0202  ldr      x0, [x24]
L0203  ldr      x8, [x0, #0xb8]
L0204  ldr      x0, [x23]
L0205  ldr      x22, [x8]
L0206  bl       ext_00004
L0207  ldr      x2, [x21]
L0208  mov      x1, x22
L0209  mov      x3, xzr
L0210  mov      x21, x0
L0211  bl       ext_00391
L0212  ldr      x8, [x24]
L0213  ldr      x8, [x8, #0xb8]
L0214  str      x21, [x8, #0x10]
L0215  cbz      x20, L0338
L0216  adrp     x8, ext_00137
L0217  ldr      x8, [x8, #0xbb0]
L0218  mov      x0, x20
L0219  mov      x1, x21
L0220  ldr      x2, [x8]
L0221  bl       ext_00401
L0222  ldr      x0, [x24]
L0223  ldp      x20, x21, [x19, #0x18]
L0224  ldr      w8, [x0, #0xe0]
L0225  cbnz     w8, L0228
L0226  bl       ext_00016
L0227  ldr      x0, [x24]
L0228  ldr      x8, [x0, #0xb8]
L0229  ldr      x22, [x8, #0x18]
L0230  cbnz     x22, L0251
L0231  adrp     x25, ext_00137
L0232  adrp     x22, ext_00137
L0233  ldr      w8, [x0, #0xe0]
L0234  ldr      x25, [x25, #0xb78]
L0235  ldr      x22, [x22, #0xbd8]
L0236  cbnz     w8, L0239
L0237  bl       ext_00016
L0238  ldr      x0, [x24]
L0239  ldr      x8, [x0, #0xb8]
L0240  ldr      x0, [x25]
L0241  ldr      x23, [x8]
L0242  bl       ext_00004
L0243  ldr      x2, [x22]
L0244  mov      x1, x23
L0245  mov      x3, xzr
L0246  mov      x22, x0
L0247  bl       ext_00376
L0248  ldr      x8, [x24]
L0249  ldr      x8, [x8, #0xb8]
L0250  str      x22, [x8, #0x18]
L0251  cbz      x21, L0338
L0252  adrp     x8, ext_00137
L0253  ldr      x8, [x8, #0xb90]
L0254  mov      x0, x21
L0255  mov      x1, x20
L0256  mov      x2, x22
L0257  ldr      x4, [x8]
L0258  mov      x3, xzr
L0259  bl       ext_00403
L0260  ldr      x0, [x24]
L0261  ldr      x20, [x19, #0x28]
L0262  ldr      w8, [x0, #0xe0]
L0263  cbnz     w8, L0266
L0264  bl       ext_00016
L0265  ldr      x0, [x24]
L0266  ldr      x8, [x0, #0xb8]
L0267  ldr      x21, [x8, #0x20]
L0268  cbnz     x21, L0289
L0269  adrp     x23, ext_00137
L0270  adrp     x21, ext_00137
L0271  ldr      w8, [x0, #0xe0]
L0272  ldr      x23, [x23, #0xb68]
L0273  ldr      x21, [x21, #0xbe0]
L0274  cbnz     w8, L0277
L0275  bl       ext_00016
L0276  ldr      x0, [x24]
L0277  ldr      x8, [x0, #0xb8]
L0278  ldr      x0, [x23]
L0279  ldr      x22, [x8]
L0280  bl       ext_00004
L0281  ldr      x2, [x21]
L0282  mov      x1, x22
L0283  mov      x3, xzr
L0284  mov      x21, x0
L0285  bl       ext_00376
L0286  ldr      x8, [x24]
L0287  ldr      x8, [x8, #0xb8]
L0288  str      x21, [x8, #0x20]
L0289  cbz      x20, L0338
L0290  adrp     x8, ext_00137
L0291  ldr      x8, [x8, #0xba8]
L0292  mov      x0, x20
L0293  mov      x1, x21
L0294  ldr      x2, [x8]
L0295  bl       ext_00385
L0296  ldr      x0, [x24]
L0297  ldr      x19, [x19, #0x30]
L0298  ldr      w8, [x0, #0xe0]
L0299  cbnz     w8, L0302
L0300  bl       ext_00016
L0301  ldr      x0, [x24]
L0302  ldr      x8, [x0, #0xb8]
L0303  ldr      x20, [x8, #0x28]
L0304  cbnz     x20, L0325
L0305  adrp     x22, ext_00137
L0306  adrp     x20, ext_00137
L0307  ldr      w8, [x0, #0xe0]
L0308  ldr      x22, [x22, #0xb60]
L0309  ldr      x20, [x20, #0xbe8]
L0310  cbnz     w8, L0313
L0311  bl       ext_00016
L0312  ldr      x0, [x24]
L0313  ldr      x8, [x0, #0xb8]
L0314  ldr      x0, [x22]
L0315  ldr      x21, [x8]
L0316  bl       ext_00004
L0317  ldr      x2, [x20]
L0318  mov      x1, x21
L0319  mov      x3, xzr
L0320  mov      x20, x0
L0321  bl       ext_00376
L0322  ldr      x8, [x24]
L0323  ldr      x8, [x8, #0xb8]
L0324  str      x20, [x8, #0x28]
L0325  cbz      x19, L0338
L0326  adrp     x8, ext_00137
L0327  ldr      x8, [x8, #0xb98]
L0328  mov      x0, x19
L0329  mov      x1, x20
L0330  ldp      x29, x30, [sp, #0x50]
L0331  ldr      x2, [x8]
L0332  ldp      x20, x19, [sp, #0x40]
L0333  ldp      x22, x21, [sp, #0x30]
L0334  ldp      x24, x23, [sp, #0x20]
L0335  ldp      x26, x25, [sp, #0x10]
L0336  ldp      x28, x27, [sp], #0x60
L0337  b        ext_00385
L0338  bl       ext_00011

; 100751  GamePlaySkillCfgMgr::GetGamePlaySkillCfg(skillId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x800]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0xbf0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x800]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x10]
L0015  cbz      x0, L0028
L0016  adrp     x8, ext_00137
L0017  ldr      x8, [x8, #0xbf0]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  mov      w3, wzr
L0021  ldr      x4, [x8]
L0022  bl       ext_00387
L0023  ldr      x0, [sp, #8]
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  add      sp, sp, #0x30
L0027  ret
L0028  bl       ext_00011

; 100752  GamePlaySkillCfgMgr::GetPreGongFaIdData(battlePlayer, gongFaId, twoStageGongFaId, threeStageGongFaId, fourStageGongFaId)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  cbz      x1, L0076
L0005  ldr      x8, [x1, #0x50]
L0006  mov      x20, x1
L0007  cbz      x8, L0076
L0008  ldr      w1, [x8, #0x1c]
L0009  mov      x23, x5
L0010  mov      x22, x4
L0011  mov      x19, x3
L0012  mov      w25, w2
L0013  mov      x21, x0
L0014  bl       GamePlaySkillCfgMgr::GetSkillRandomConfig
L0015  cbz      x0, L0071
L0016  mov      x24, x0
L0017  mov      x0, x21
L0018  mov      w1, w25
L0019  bl       GamePlaySkillCfgMgr::GetGongFaCfg
L0020  cbz      x0, L0071
L0021  ldr      w8, [x0, #0x14]
L0022  cmp      w8, #2
L0023  b.eq     L0064
L0024  cmp      w8, #3
L0025  b.eq     L0044
L0026  cmp      w8, #4
L0027  b.ne     L0070
L0028  ldr      w8, [x0, #0x10]
L0029  str      w8, [x23]
L0030  ldr      x8, [x24, #0x20]
L0031  cbz      x8, L0076
L0032  ldr      w9, [x8, #0x18]
L0033  cbz      w9, L0077
L0034  ldr      x0, [x20, #0x50]
L0035  cbz      x0, L0076
L0036  ldr      w1, [x8, #0x20]
L0037  mov      x2, xzr
L0038  bl       RandomSkillCtrl::GetSkillIDByGroupID
L0039  str      w0, [x22]
L0040  ldr      x8, [x20, #0x50]
L0041  cbz      x8, L0076
L0042  mov      w2, w0
L0043  b        L0049
L0044  str      wzr, [x23]
L0045  ldr      w2, [x0, #0x10]
L0046  str      w2, [x22]
L0047  ldr      x8, [x20, #0x50]
L0048  cbz      x8, L0076
L0049  ldr      w1, [x8, #0x1c]
L0050  mov      x0, x21
L0051  bl       GamePlaySkillCfgMgr::GetSkillRandomConfig
L0052  cbz      x0, L0068
L0053  ldr      x8, [x0, #0x20]
L0054  cbz      x8, L0076
L0055  ldr      w9, [x8, #0x18]
L0056  cbz      w9, L0077
L0057  ldr      x0, [x20, #0x50]
L0058  cbz      x0, L0076
L0059  ldr      w1, [x8, #0x20]
L0060  mov      x2, xzr
L0061  bl       RandomSkillCtrl::GetSkillIDByGroupID
L0062  str      w0, [x19]
L0063  b        L0068
L0064  str      wzr, [x23]
L0065  str      wzr, [x22]
L0066  ldr      w8, [x0, #0x10]
L0067  str      w8, [x19]
L0068  mov      w0, #1
L0069  b        L0071
L0070  mov      w0, wzr
L0071  ldp      x19, x30, [sp, #0x30]
L0072  ldp      x21, x20, [sp, #0x20]
L0073  ldp      x23, x22, [sp, #0x10]
L0074  ldp      x25, x24, [sp], #0x40
L0075  ret
L0076  bl       ext_00011
L0077  bl       ext_00012

; 100753  GamePlaySkillCfgMgr::GetSkillRandomConfigList(player, randomLibID)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00137
L0006  adrp     x21, ext_00137
L0007  ldrb     w8, [x23, #0x801]
L0008  ldr      x24, [x24, #0xc10]
L0009  ldr      x21, [x21, #0xc18]
L0010  mov      w19, w2
L0011  mov      x22, x1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0034
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0xc20]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0xc28]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00137
L0021  ldr      x0, [x0, #0xc18]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xa80]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xa88]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00137
L0030  ldr      x0, [x0, #0xc10]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x23, #0x801]
L0034  ldr      x0, [x24]
L0035  bl       ext_00004
L0036  ldr      x1, [x21]
L0037  mov      x21, x0
L0038  bl       ext_00055
L0039  cbz      x22, L0109
L0040  mov      x0, x22
L0041  mov      x1, xzr
L0042  bl       BattlePlayer::get_Context
L0043  cbz      x0, L0115
L0044  ldr      x0, [x0, #0x78]
L0045  cbz      x0, L0062
L0046  mov      x1, xzr
L0047  bl       BattleLevelLogic::GetChapterType
L0048  cmp      w0, #0x19
L0049  b.ne     L0062
L0050  mov      x0, x20
L0051  mov      w1, w19
L0052  bl       GamePlaySkillCfgMgr::GetSkillRandomConfigList
L0053  cbz      x0, L0109
L0054  cbz      x21, L0115
L0055  adrp     x8, ext_00137
L0056  ldr      x8, [x8, #0xc20]
L0057  mov      x1, x0
L0058  mov      x0, x21
L0059  ldr      x2, [x8]
L0060  bl       ext_00155
L0061  b        L0109
L0062  ldr      x8, [x22, #0xd8]
L0063  cbz      x8, L0115
L0064  ldr      x22, [x8, #0x90]
L0065  cbz      x22, L0115
L0066  ldr      w8, [x22, #0x18]
L0067  cmp      w8, #1
L0068  b.lt     L0109
L0069  adrp     x24, ext_00001
L0070  adrp     x25, ext_00137
L0071  ldr      x24, [x24, #0xa88]
L0072  ldr      x25, [x25, #0xc28]
L0073  mov      w23, wzr
L0074  ldr      x2, [x24]
L0075  mov      x0, x22
L0076  mov      w1, w23
L0077  bl       ext_00038
L0078  mov      w2, w0
L0079  mov      x0, x20
L0080  mov      w1, w19
L0081  bl       GamePlaySkillCfgMgr::GetSkillRandomConfig
L0082  cbz      x0, L0105
L0083  cbz      x21, L0115
L0084  ldr      w10, [x21, #0x1c]
L0085  ldr      x8, [x21, #0x10]
L0086  ldr      x9, [x25]
L0087  add      w10, w10, #1
L0088  str      w10, [x21, #0x1c]
L0089  cbz      x8, L0115
L0090  ldrsw    x10, [x21, #0x18]
L0091  ldr      w11, [x8, #0x18]
L0092  mov      x1, x0
L0093  cmp      w10, w11
L0094  b.hs     L0100
L0095  add      w9, w10, #1
L0096  add      x8, x8, x10, lsl #3
L0097  str      w9, [x21, #0x18]
L0098  str      x1, [x8, #0x20]
L0099  b        L0105
L0100  ldr      x8, [x9, #0x20]
L0101  mov      x0, x21
L0102  ldr      x8, [x8, #0xc0]
L0103  ldr      x2, [x8, #0x70]
L0104  bl       ext_00075
L0105  ldr      w8, [x22, #0x18]
L0106  add      w23, w23, #1
L0107  cmp      w23, w8
L0108  b.lt     L0074
L0109  mov      x0, x21
L0110  ldp      x19, x30, [sp, #0x30]
L0111  ldp      x21, x20, [sp, #0x20]
L0112  ldp      x23, x22, [sp, #0x10]
L0113  ldp      x25, x24, [sp], #0x40
L0114  ret
L0115  bl       ext_00011

; 100754  GamePlaySkillCfgMgr::GetPreSkillRandomCfgLst(ret, player, randomLibID)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x802]
L0006  mov      w19, w3
L0007  mov      x22, x2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0xc28]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0xc40]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa80]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa88]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0x802]
L0025  cbz      x20, L0087
L0026  ldp      w2, w8, [x20, #0x18]
L0027  add      w8, w8, #1
L0028  cmp      w2, #1
L0029  stp      wzr, w8, [x20, #0x18]
L0030  b.lt     L0035
L0031  ldr      x0, [x20, #0x10]
L0032  mov      w1, wzr
L0033  mov      x3, xzr
L0034  bl       ext_00059
L0035  cbz      x22, L0082
L0036  ldr      x8, [x22, #0xd8]
L0037  cbz      x8, L0087
L0038  ldr      x22, [x8, #0xa0]
L0039  cbz      x22, L0087
L0040  ldr      w8, [x22, #0x18]
L0041  cmp      w8, #1
L0042  b.lt     L0082
L0043  adrp     x24, ext_00001
L0044  adrp     x25, ext_00137
L0045  ldr      x24, [x24, #0xa88]
L0046  ldr      x25, [x25, #0xc28]
L0047  mov      w23, wzr
L0048  ldr      x2, [x24]
L0049  mov      x0, x22
L0050  mov      w1, w23
L0051  bl       ext_00038
L0052  mov      w2, w0
L0053  mov      x0, x21
L0054  mov      w1, w19
L0055  bl       GamePlaySkillCfgMgr::GetSkillRandomConfig
L0056  cbz      x0, L0078
L0057  ldr      w10, [x20, #0x1c]
L0058  ldr      x8, [x20, #0x10]
L0059  ldr      x9, [x25]
L0060  add      w10, w10, #1
L0061  str      w10, [x20, #0x1c]
L0062  cbz      x8, L0087
L0063  ldrsw    x10, [x20, #0x18]
L0064  ldr      w11, [x8, #0x18]
L0065  mov      x1, x0
L0066  cmp      w10, w11
L0067  b.hs     L0073
L0068  add      w9, w10, #1
L0069  add      x8, x8, x10, lsl #3
L0070  str      w9, [x20, #0x18]
L0071  str      x1, [x8, #0x20]
L0072  b        L0078
L0073  ldr      x8, [x9, #0x20]
L0074  mov      x0, x20
L0075  ldr      x8, [x8, #0xc0]
L0076  ldr      x2, [x8, #0x70]
L0077  bl       ext_00075
L0078  ldr      w8, [x22, #0x18]
L0079  add      w23, w23, #1
L0080  cmp      w23, w8
L0081  b.lt     L0048
L0082  ldp      x19, x30, [sp, #0x30]
L0083  ldp      x21, x20, [sp, #0x20]
L0084  ldp      x23, x22, [sp, #0x10]
L0085  ldp      x25, x24, [sp], #0x40
L0086  ret
L0087  bl       ext_00011

; 100755  GamePlaySkillCfgMgr::GetSkillRandomConfig(randomLibID, randomID)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x803]
L0005  mov      w19, w2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0xbf8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x480]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0xc00]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0x803]
L0020  str      xzr, [sp, #8]
L0021  ldr      x0, [x21, #0x18]
L0022  cbz      x0, L0049
L0023  adrp     x8, ext_00137
L0024  ldr      x8, [x8, #0xc00]
L0025  adrp     x21, ext_00137
L0026  ldr      x1, [x8]
L0027  ldr      x21, [x21, #0x480]
L0028  bl       ext_00402
L0029  ldr      x8, [x21]
L0030  mov      x21, x0
L0031  ldr      w9, [x8, #0xe0]
L0032  cbnz     w9, L0035
L0033  mov      x0, x8
L0034  bl       ext_00016
L0035  cbz      x21, L0049
L0036  adrp     x8, ext_00137
L0037  ldr      x8, [x8, #0xbf8]
L0038  mov      w1, w19
L0039  bfi      x1, x20, #0x20, #0x20
L0040  add      x2, sp, #8
L0041  ldr      x3, [x8]
L0042  mov      x0, x21
L0043  bl       ext_00299
L0044  ldr      x0, [sp, #8]
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldp      x21, x20, [sp, #0x10]
L0047  ldr      x22, [sp], #0x30
L0048  ret
L0049  bl       ext_00011

; 100756  GamePlaySkillCfgMgr::GetSkillRandomConfigList(randomLibID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x804]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0xc30]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0xc38]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x804]
L0016  str      xzr, [sp, #8]
L0017  ldr      x0, [x20, #0x20]
L0018  cbz      x0, L0035
L0019  adrp     x8, ext_00137
L0020  ldr      x8, [x8, #0xc38]
L0021  ldr      x1, [x8]
L0022  bl       ext_00378
L0023  cbz      x0, L0035
L0024  adrp     x8, ext_00137
L0025  ldr      x8, [x8, #0xc30]
L0026  add      x2, sp, #8
L0027  mov      w1, w19
L0028  ldr      x3, [x8]
L0029  bl       ext_00032
L0030  ldr      x0, [sp, #8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  add      sp, sp, #0x30
L0034  ret
L0035  bl       ext_00011

; 100757  GamePlaySkillCfgMgr::GetGongFaCfg(gongfaID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x805]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0xc08]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x805]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x28]
L0015  cbz      x0, L0028
L0016  adrp     x8, ext_00137
L0017  ldr      x8, [x8, #0xc08]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  mov      w3, wzr
L0021  ldr      x4, [x8]
L0022  bl       ext_00387
L0023  ldr      x0, [sp, #8]
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  add      sp, sp, #0x30
L0027  ret
L0028  bl       ext_00011

; 100758  GamePlaySkillCfgMgr::IsJueGongFa(gongfaID)
L0000  str      x30, [sp, #-0x10]!
L0001  bl       GamePlaySkillCfgMgr::GetGongFaCfg
L0002  cbz      x0, L0006
L0003  ldr      w8, [x0, #0x14]
L0004  cmp      w8, #5
L0005  cset     w0, eq
L0006  ldr      x30, [sp], #0x10
L0007  ret

; 100759  GamePlaySkillCfgMgr::GetRandomLibSelectTypeCfg(randomLibID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x806]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0xc48]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x806]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x30]
L0015  cbz      x0, L0028
L0016  adrp     x8, ext_00137
L0017  ldr      x8, [x8, #0xc48]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  mov      w3, wzr
L0021  ldr      x4, [x8]
L0022  bl       ext_00387
L0023  ldr      x0, [sp, #8]
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  add      sp, sp, #0x30
L0027  ret
L0028  bl       ext_00011
