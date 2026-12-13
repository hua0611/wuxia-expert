; 102574  BattleFrameData::create(select)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xbab]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0063
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x6e0]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x728]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x730]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x6f0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x6f8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0x6a8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0x6c8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00184
L0029  ldr      x0, [x0, #0x720]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00184
L0032  ldr      x0, [x0, #0x6b8]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00184
L0035  ldr      x0, [x0, #0x708]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00184
L0038  ldr      x0, [x0, #0x6b0]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00184
L0041  ldr      x0, [x0, #0x6d0]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00184
L0044  ldr      x0, [x0, #0x6c0]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00184
L0047  ldr      x0, [x0, #0x710]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00184
L0050  ldr      x0, [x0, #0x718]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00184
L0053  ldr      x0, [x0, #0x6d8]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00184
L0056  ldr      x0, [x0, #0x6e8]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00184
L0059  ldr      x0, [x0, #0x700]
L0060  bl       ext_00002
L0061  mov      w8, #1
L0062  strb     w8, [x21, #0xbab]
L0063  cmp      w20, #0x14
L0064  b.hi     L0286
L0065  adrp     x9, ext_00114
L0066  mov      w8, w20
L0067  add      x9, x9, #0x856
L0068  adr      x10, L0072
L0069  ldrb     w11, [x9, x8]
L0070  add      x10, x10, x11, lsl #2
L0071  br       x10
L0072  ldr      x20, [x19, #0x10]
L0073  cbnz     x20, L0285
L0074  adrp     x8, ext_00184
L0075  ldr      x8, [x8, #0x6a8]
L0076  ldr      x0, [x8]
L0077  bl       ext_00004
L0078  mov      x1, xzr
L0079  mov      x20, x0
L0080  bl       ext_00015
L0081  str      x20, [x19, #0x10]
L0082  cbnz     x20, L0286
L0083  b        L0289
L0084  ldr      x20, [x19, #0x60]
L0085  cbnz     x20, L0285
L0086  adrp     x8, ext_00184
L0087  ldr      x8, [x8, #0x6f8]
L0088  ldr      x0, [x8]
L0089  bl       ext_00004
L0090  mov      x1, xzr
L0091  mov      x20, x0
L0092  bl       ext_00015
L0093  str      x20, [x19, #0x60]
L0094  cbnz     x20, L0286
L0095  b        L0289
L0096  ldr      x20, [x19, #0x78]
L0097  cbnz     x20, L0285
L0098  adrp     x8, ext_00184
L0099  ldr      x8, [x8, #0x718]
L0100  ldr      x0, [x8]
L0101  bl       ext_00004
L0102  mov      x1, xzr
L0103  mov      x20, x0
L0104  bl       ext_00015
L0105  str      x20, [x19, #0x78]
L0106  cbnz     x20, L0286
L0107  b        L0289
L0108  ldr      x20, [x19, #0x20]
L0109  cbnz     x20, L0285
L0110  adrp     x8, ext_00184
L0111  ldr      x8, [x8, #0x6b8]
L0112  ldr      x0, [x8]
L0113  bl       ext_00004
L0114  mov      x1, xzr
L0115  mov      x20, x0
L0116  bl       ext_00015
L0117  str      x20, [x19, #0x20]
L0118  cbnz     x20, L0286
L0119  b        L0289
L0120  ldr      x20, [x19, #0x18]
L0121  cbnz     x20, L0285
L0122  adrp     x8, ext_00184
L0123  ldr      x8, [x8, #0x6b0]
L0124  ldr      x0, [x8]
L0125  bl       ext_00004
L0126  mov      x1, xzr
L0127  mov      x20, x0
L0128  bl       ext_00015
L0129  str      x20, [x19, #0x18]
L0130  cbnz     x20, L0286
L0131  b        L0289
L0132  ldr      x20, [x19, #0x30]
L0133  cbnz     x20, L0285
L0134  adrp     x8, ext_00184
L0135  ldr      x8, [x8, #0x6c8]
L0136  ldr      x0, [x8]
L0137  bl       ext_00004
L0138  mov      x1, xzr
L0139  mov      x20, x0
L0140  bl       ext_00015
L0141  str      x20, [x19, #0x30]
L0142  cbnz     x20, L0286
L0143  b        L0289
L0144  ldr      x20, [x19, #0x38]
L0145  cbnz     x20, L0285
L0146  adrp     x8, ext_00184
L0147  ldr      x8, [x8, #0x6d0]
L0148  ldr      x0, [x8]
L0149  bl       ext_00004
L0150  mov      x1, xzr
L0151  mov      x20, x0
L0152  bl       ext_00015
L0153  str      x20, [x19, #0x38]
L0154  cbnz     x20, L0286
L0155  b        L0289
L0156  ldr      x20, [x19, #0x68]
L0157  cbnz     x20, L0285
L0158  adrp     x8, ext_00184
L0159  ldr      x8, [x8, #0x708]
L0160  ldr      x0, [x8]
L0161  bl       ext_00004
L0162  mov      x1, xzr
L0163  mov      x20, x0
L0164  bl       ext_00015
L0165  str      x20, [x19, #0x68]
L0166  cbnz     x20, L0286
L0167  b        L0289
L0168  ldr      x20, [x19, #0x70]
L0169  cbnz     x20, L0285
L0170  adrp     x8, ext_00184
L0171  ldr      x8, [x8, #0x710]
L0172  ldr      x0, [x8]
L0173  bl       ext_00004
L0174  mov      x20, x0
L0175  bl       FrameCmdSmallGameMoveWeapon::.ctor
L0176  str      x20, [x19, #0x70]
L0177  cbnz     x20, L0286
L0178  b        L0289
L0179  ldr      x20, [x19, #0x28]
L0180  cbnz     x20, L0285
L0181  adrp     x8, ext_00184
L0182  ldr      x8, [x8, #0x6c0]
L0183  ldr      x0, [x8]
L0184  bl       ext_00004
L0185  mov      x1, xzr
L0186  mov      x20, x0
L0187  bl       ext_00015
L0188  str      x20, [x19, #0x28]
L0189  cbnz     x20, L0286
L0190  b        L0289
L0191  ldr      x20, [x19, #0x40]
L0192  cbnz     x20, L0285
L0193  adrp     x8, ext_00184
L0194  ldr      x8, [x8, #0x6d8]
L0195  ldr      x0, [x8]
L0196  bl       ext_00004
L0197  mov      x1, xzr
L0198  mov      x20, x0
L0199  bl       ext_00015
L0200  str      x20, [x19, #0x40]
L0201  cbnz     x20, L0286
L0202  b        L0289
L0203  ldr      x20, [x19, #0x48]
L0204  cbnz     x20, L0285
L0205  adrp     x8, ext_00184
L0206  ldr      x8, [x8, #0x6e0]
L0207  ldr      x0, [x8]
L0208  bl       ext_00004
L0209  mov      x1, xzr
L0210  mov      x20, x0
L0211  bl       ext_00015
L0212  str      x20, [x19, #0x48]
L0213  cbnz     x20, L0286
L0214  b        L0289
L0215  ldr      x20, [x19, #0x80]
L0216  cbnz     x20, L0285
L0217  adrp     x8, ext_00184
L0218  ldr      x8, [x8, #0x700]
L0219  ldr      x0, [x8]
L0220  bl       ext_00004
L0221  mov      x1, xzr
L0222  mov      x20, x0
L0223  bl       ext_00015
L0224  str      x20, [x19, #0x80]
L0225  cbnz     x20, L0286
L0226  b        L0289
L0227  ldr      x20, [x19, #0x50]
L0228  cbnz     x20, L0285
L0229  adrp     x8, ext_00184
L0230  ldr      x8, [x8, #0x6e8]
L0231  ldr      x0, [x8]
L0232  bl       ext_00004
L0233  mov      x1, xzr
L0234  mov      x20, x0
L0235  bl       ext_00015
L0236  str      x20, [x19, #0x50]
L0237  cbnz     x20, L0286
L0238  b        L0289
L0239  ldr      x20, [x19, #0x58]
L0240  cbnz     x20, L0285
L0241  adrp     x8, ext_00184
L0242  ldr      x8, [x8, #0x6f0]
L0243  ldr      x0, [x8]
L0244  bl       ext_00004
L0245  mov      x1, xzr
L0246  mov      x20, x0
L0247  bl       ext_00015
L0248  str      x20, [x19, #0x58]
L0249  cbnz     x20, L0286
L0250  b        L0289
L0251  ldr      x20, [x19, #0x88]
L0252  cbnz     x20, L0285
L0253  adrp     x8, ext_00184
L0254  ldr      x8, [x8, #0x720]
L0255  ldr      x0, [x8]
L0256  bl       ext_00004
L0257  mov      x1, xzr
L0258  mov      x20, x0
L0259  bl       ext_00015
L0260  str      x20, [x19, #0x88]
L0261  cbnz     x20, L0286
L0262  b        L0289
L0263  ldr      x20, [x19, #0x98]
L0264  cbnz     x20, L0285
L0265  adrp     x8, ext_00184
L0266  ldr      x8, [x8, #0x730]
L0267  ldr      x0, [x8]
L0268  bl       ext_00004
L0269  mov      x1, xzr
L0270  mov      x20, x0
L0271  bl       ext_00015
L0272  str      x20, [x19, #0x98]
L0273  cbnz     x20, L0286
L0274  b        L0289
L0275  ldr      x20, [x19, #0x90]
L0276  cbnz     x20, L0285
L0277  adrp     x8, ext_00184
L0278  ldr      x8, [x8, #0x728]
L0279  ldr      x0, [x8]
L0280  bl       ext_00004
L0281  mov      x1, xzr
L0282  mov      x20, x0
L0283  bl       ext_00015
L0284  str      x20, [x19, #0x90]
L0285  cbz      x20, L0289
L0286  ldp      x19, x30, [sp, #0x10]
L0287  ldp      x21, x20, [sp], #0x20
L0288  ret
L0289  bl       ext_00011

; 102575  BattleFrameData::CopyTo(select, other)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  ldrb     w8, [x19, #0xbac]
L0005  mov      x22, x2
L0006  mov      w21, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0x738]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x19, #0xbac]
L0014  ldr      x19, [x22]
L0015  cbnz     x19, L0024
L0016  adrp     x8, ext_00184
L0017  ldr      x8, [x8, #0x738]
L0018  ldr      x0, [x8]
L0019  bl       ext_00004
L0020  mov      x1, xzr
L0021  mov      x19, x0
L0022  bl       ext_00015
L0023  str      x19, [x22]
L0024  cmp      w21, #0x14
L0025  b.hi     L0230
L0026  adrp     x9, ext_00114
L0027  mov      w8, w21
L0028  add      x9, x9, #0x86b
L0029  adr      x10, L0033
L0030  ldrb     w11, [x9, x8]
L0031  add      x10, x10, x11, lsl #2
L0032  br       x10
L0033  ldr      x0, [x20, #0x10]
L0034  cbz      x0, L0186
L0035  cbz      x19, L0234
L0036  add      x1, x19, #0x10
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  ldr      x22, [sp], #0x30
L0040  b        FrameCmdGmInfo::CopyTo
L0041  ldr      x0, [x20, #0x60]
L0042  cbz      x0, L0177
L0043  cbz      x19, L0234
L0044  add      x1, x19, #0x60
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldp      x21, x20, [sp, #0x10]
L0047  ldr      x22, [sp], #0x30
L0048  b        FrameCmdGetDummyPoint::CopyTo
L0049  ldr      x0, [x20, #0x78]
L0050  cbz      x0, L0180
L0051  cbz      x19, L0234
L0052  add      x1, x19, #0x78
L0053  ldp      x19, x30, [sp, #0x20]
L0054  ldp      x21, x20, [sp, #0x10]
L0055  ldr      x22, [sp], #0x30
L0056  b        FrameCmdTeamSendEmoji::CopyTo
L0057  ldr      x0, [x20, #0x20]
L0058  cbz      x0, L0183
L0059  cbz      x19, L0234
L0060  add      x1, x19, #0x20
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  ldr      x22, [sp], #0x30
L0064  b        FrameCmdReRandomSkill::CopyTo
L0065  ldr      x0, [x20, #0x18]
L0066  cbz      x0, L0189
L0067  cbz      x19, L0234
L0068  add      x1, x19, #0x18
L0069  ldp      x19, x30, [sp, #0x20]
L0070  ldp      x21, x20, [sp, #0x10]
L0071  ldr      x22, [sp], #0x30
L0072  b        FrameCmdRelive::CopyTo
L0073  ldr      x0, [x20, #0x30]
L0074  cbz      x0, L0192
L0075  cbz      x19, L0234
L0076  add      x1, x19, #0x30
L0077  ldp      x19, x30, [sp, #0x20]
L0078  ldp      x21, x20, [sp, #0x10]
L0079  ldr      x22, [sp], #0x30
L0080  b        FrameCmdLearnAllRandomSkill::CopyTo
L0081  ldr      x0, [x20, #0x38]
L0082  cbz      x0, L0195
L0083  cbz      x19, L0234
L0084  add      x1, x19, #0x38
L0085  ldp      x19, x30, [sp, #0x20]
L0086  ldp      x21, x20, [sp, #0x10]
L0087  ldr      x22, [sp], #0x30
L0088  b        FrameCmdSelectHero::CopyTo
L0089  ldr      x0, [x20, #0x68]
L0090  cbz      x0, L0198
L0091  cbz      x19, L0234
L0092  add      x1, x19, #0x68
L0093  ldp      x19, x30, [sp, #0x20]
L0094  ldp      x21, x20, [sp, #0x10]
L0095  ldr      x22, [sp], #0x30
L0096  b        FrameCmdReRandomSmallGameWeapon::CopyTo
L0097  ldr      x0, [x20, #0x70]
L0098  cbz      x0, L0201
L0099  cbz      x19, L0234
L0100  add      x1, x19, #0x70
L0101  ldp      x19, x30, [sp, #0x20]
L0102  ldp      x21, x20, [sp, #0x10]
L0103  ldr      x22, [sp], #0x30
L0104  b        FrameCmdSmallGameMoveWeapon::CopyTo
L0105  ldr      x0, [x20, #0x28]
L0106  cbz      x0, L0204
L0107  cbz      x19, L0234
L0108  add      x1, x19, #0x28
L0109  ldp      x19, x30, [sp, #0x20]
L0110  ldp      x21, x20, [sp, #0x10]
L0111  ldr      x22, [sp], #0x30
L0112  b        FrameCmdSelectRandomSkill::CopyTo
L0113  ldr      x0, [x20, #0x40]
L0114  cbz      x0, L0207
L0115  cbz      x19, L0234
L0116  add      x1, x19, #0x40
L0117  ldp      x19, x30, [sp, #0x20]
L0118  ldp      x21, x20, [sp, #0x10]
L0119  ldr      x22, [sp], #0x30
L0120  b        FrameCmdTouchScreen::CopyTo
L0121  ldr      x0, [x20, #0x48]
L0122  cbz      x0, L0210
L0123  cbz      x19, L0234
L0124  add      x1, x19, #0x48
L0125  ldp      x19, x30, [sp, #0x20]
L0126  ldp      x21, x20, [sp, #0x10]
L0127  ldr      x22, [sp], #0x30
L0128  b        FrameCmdAutoAtk::CopyTo
L0129  ldr      x0, [x20, #0x80]
L0130  cbz      x0, L0213
L0131  cbz      x19, L0234
L0132  add      x1, x19, #0x80
L0133  ldp      x19, x30, [sp, #0x20]
L0134  ldp      x21, x20, [sp, #0x10]
L0135  ldr      x22, [sp], #0x30
L0136  b        FrameCmdWarSoulEnter::CopyTo
L0137  ldr      x0, [x20, #0x50]
L0138  cbz      x0, L0222
L0139  cbz      x19, L0234
L0140  add      x1, x19, #0x50
L0141  ldp      x19, x30, [sp, #0x20]
L0142  ldp      x21, x20, [sp, #0x10]
L0143  ldr      x22, [sp], #0x30
L0144  b        FrameCmdUpgradeHero::CopyTo
L0145  ldr      x0, [x20, #0x58]
L0146  cbz      x0, L0216
L0147  cbz      x19, L0234
L0148  add      x1, x19, #0x58
L0149  ldp      x19, x30, [sp, #0x20]
L0150  ldp      x21, x20, [sp, #0x10]
L0151  ldr      x22, [sp], #0x30
L0152  b        FrameCmdClickDropItem::CopyTo
L0153  ldr      x0, [x20, #0x88]
L0154  cbz      x0, L0219
L0155  cbz      x19, L0234
L0156  add      x1, x19, #0x88
L0157  ldp      x19, x30, [sp, #0x20]
L0158  ldp      x21, x20, [sp, #0x10]
L0159  ldr      x22, [sp], #0x30
L0160  b        FrameCmdPlaySuperSkill::CopyTo
L0161  ldr      x0, [x20, #0x98]
L0162  cbz      x0, L0225
L0163  cbz      x19, L0234
L0164  add      x1, x19, #0x98
L0165  ldp      x19, x30, [sp, #0x20]
L0166  ldp      x21, x20, [sp, #0x10]
L0167  ldr      x22, [sp], #0x30
L0168  b        FrameCmdChangeHero::CopyTo
L0169  ldr      x0, [x20, #0x90]
L0170  cbz      x0, L0228
L0171  cbz      x19, L0234
L0172  add      x1, x19, #0x90
L0173  ldp      x19, x30, [sp, #0x20]
L0174  ldp      x21, x20, [sp, #0x10]
L0175  ldr      x22, [sp], #0x30
L0176  b        FrameCmdAutoPlaySuperSkill::CopyTo
L0177  cbz      x19, L0234
L0178  str      xzr, [x19, #0x60]
L0179  b        L0230
L0180  cbz      x19, L0234
L0181  str      xzr, [x19, #0x78]
L0182  b        L0230
L0183  cbz      x19, L0234
L0184  str      xzr, [x19, #0x20]
L0185  b        L0230
L0186  cbz      x19, L0234
L0187  str      xzr, [x19, #0x10]
L0188  b        L0230
L0189  cbz      x19, L0234
L0190  str      xzr, [x19, #0x18]
L0191  b        L0230
L0192  cbz      x19, L0234
L0193  str      xzr, [x19, #0x30]
L0194  b        L0230
L0195  cbz      x19, L0234
L0196  str      xzr, [x19, #0x38]
L0197  b        L0230
L0198  cbz      x19, L0234
L0199  str      xzr, [x19, #0x68]
L0200  b        L0230
L0201  cbz      x19, L0234
L0202  str      xzr, [x19, #0x70]
L0203  b        L0230
L0204  cbz      x19, L0234
L0205  str      xzr, [x19, #0x28]
L0206  b        L0230
L0207  cbz      x19, L0234
L0208  str      xzr, [x19, #0x40]
L0209  b        L0230
L0210  cbz      x19, L0234
L0211  str      xzr, [x19, #0x48]
L0212  b        L0230
L0213  cbz      x19, L0234
L0214  str      xzr, [x19, #0x80]
L0215  b        L0230
L0216  cbz      x19, L0234
L0217  str      xzr, [x19, #0x58]
L0218  b        L0230
L0219  cbz      x19, L0234
L0220  str      xzr, [x19, #0x88]
L0221  b        L0230
L0222  cbz      x19, L0234
L0223  str      xzr, [x19, #0x50]
L0224  b        L0230
L0225  cbz      x19, L0234
L0226  str      xzr, [x19, #0x98]
L0227  b        L0230
L0228  cbz      x19, L0234
L0229  str      xzr, [x19, #0x90]
L0230  ldp      x19, x30, [sp, #0x20]
L0231  ldp      x21, x20, [sp, #0x10]
L0232  ldr      x22, [sp], #0x30
L0233  ret
L0234  bl       ext_00011

; 102576  BattleFrameData::pack(select, destBuf, cutVer, stack)
L0000  str      x30, [sp, #-0x10]!
L0001  mov      x9, x0
L0002  cmp      w1, #0x14
L0003  mov      w0, wzr
L0004  b.hi     L0110
L0005  adrp     x11, ext_00114
L0006  mov      w10, w1
L0007  add      x11, x11, #0x880
L0008  adr      x12, L0013
L0009  ldrb     w13, [x11, x10]
L0010  add      x12, x12, x13, lsl #2
L0011  mov      x8, x2
L0012  br       x12
L0013  ldr      x9, [x9, #0x10]
L0014  cbz      x9, L0109
L0015  cbz      x8, L0112
L0016  ldr      x1, [x9, #0x10]
L0017  mov      w2, #0x80
L0018  mov      x0, x8
L0019  mov      x3, xzr
L0020  ldr      x30, [sp], #0x10
L0021  b        ext_00555
L0022  ldr      x9, [x9, #0x78]
L0023  cbnz     x9, L0095
L0024  b        L0109
L0025  ldr      x0, [x9, #0x60]
L0026  cbz      x0, L0109
L0027  mov      x1, x8
L0028  mov      w2, w3
L0029  ldr      x30, [sp], #0x10
L0030  b        FrameCmdGetDummyPoint::pack
L0031  ldr      x0, [x9, #0x20]
L0032  cbz      x0, L0109
L0033  mov      x1, x8
L0034  mov      w2, w3
L0035  ldr      x30, [sp], #0x10
L0036  b        FrameCmdReRandomSkill::pack
L0037  ldr      x0, [x9, #0x18]
L0038  cbz      x0, L0109
L0039  mov      x1, x8
L0040  mov      w2, w3
L0041  ldr      x30, [sp], #0x10
L0042  b        FrameCmdRelive::pack
L0043  ldr      x9, [x9, #0x38]
L0044  cbnz     x9, L0087
L0045  b        L0109
L0046  ldr      x9, [x9, #0x68]
L0047  cbnz     x9, L0087
L0048  b        L0109
L0049  ldr      x0, [x9, #0x70]
L0050  cbz      x0, L0109
L0051  mov      x1, x8
L0052  mov      w2, w3
L0053  ldr      x30, [sp], #0x10
L0054  b        FrameCmdSmallGameMoveWeapon::pack
L0055  ldr      x9, [x9, #0x30]
L0056  cbnz     x9, L0087
L0057  b        L0109
L0058  ldr      x0, [x9, #0x28]
L0059  cbz      x0, L0109
L0060  mov      x1, x8
L0061  mov      w2, w3
L0062  ldr      x30, [sp], #0x10
L0063  b        FrameCmdSelectRandomSkill::pack
L0064  ldr      x0, [x9, #0x40]
L0065  cbz      x0, L0109
L0066  mov      x1, x8
L0067  mov      w2, w3
L0068  ldr      x30, [sp], #0x10
L0069  b        FrameCmdTouchScreen::pack
L0070  ldr      x9, [x9, #0x48]
L0071  cbnz     x9, L0103
L0072  b        L0109
L0073  ldr      x0, [x9, #0x80]
L0074  cbz      x0, L0109
L0075  mov      x1, x8
L0076  mov      w2, w3
L0077  ldr      x30, [sp], #0x10
L0078  b        FrameCmdWarSoulEnter::pack
L0079  ldr      x9, [x9, #0x88]
L0080  cbnz     x9, L0087
L0081  b        L0109
L0082  ldr      x9, [x9, #0x58]
L0083  cbnz     x9, L0087
L0084  b        L0109
L0085  ldr      x9, [x9, #0x50]
L0086  cbz      x9, L0109
L0087  cbz      x8, L0112
L0088  ldr      w1, [x9, #0x10]
L0089  mov      x0, x8
L0090  mov      x2, xzr
L0091  ldr      x30, [sp], #0x10
L0092  b        ext_00558
L0093  ldr      x9, [x9, #0x98]
L0094  cbz      x9, L0109
L0095  cbz      x8, L0112
L0096  ldr      w1, [x9, #0x10]
L0097  mov      x0, x8
L0098  mov      x2, xzr
L0099  ldr      x30, [sp], #0x10
L0100  b        ext_00560
L0101  ldr      x9, [x9, #0x90]
L0102  cbz      x9, L0109
L0103  cbz      x8, L0112
L0104  ldrb     w1, [x9, #0x10]
L0105  mov      x0, x8
L0106  mov      x2, xzr
L0107  ldr      x30, [sp], #0x10
L0108  b        ext_00557
L0109  mov      w0, #-0x16
L0110  ldr      x30, [sp], #0x10
L0111  ret
L0112  bl       ext_00011

; 102577  BattleFrameData::unpack(select, srcBuf, cutVer, stack)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0xbad]
L0005  mov      w21, w3
L0006  mov      x19, x2
L0007  mov      w22, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0066
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x6e0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x728]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x730]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x6f0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0x6f8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0x6a8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00184
L0029  ldr      x0, [x0, #0x6c8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00184
L0032  ldr      x0, [x0, #0x720]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00184
L0035  ldr      x0, [x0, #0x6b8]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00184
L0038  ldr      x0, [x0, #0x708]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00184
L0041  ldr      x0, [x0, #0x6b0]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00184
L0044  ldr      x0, [x0, #0x6d0]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00184
L0047  ldr      x0, [x0, #0x6c0]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00184
L0050  ldr      x0, [x0, #0x710]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00184
L0053  ldr      x0, [x0, #0x718]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00184
L0056  ldr      x0, [x0, #0x6d8]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00184
L0059  ldr      x0, [x0, #0x6e8]
L0060  bl       ext_00002
L0061  adrp     x0, ext_00184
L0062  ldr      x0, [x0, #0x700]
L0063  bl       ext_00002
L0064  mov      w8, #1
L0065  strb     w8, [x23, #0xbad]
L0066  cmp      w22, #0x14
L0067  b.hi     L0190
L0068  adrp     x9, ext_00114
L0069  mov      w8, w22
L0070  add      x9, x9, #0x896
L0071  adr      x10, L0075
L0072  ldrh     w11, [x9, x8, lsl #1]
L0073  add      x10, x10, x11, lsl #2
L0074  br       x10
L0075  ldr      x21, [x20, #0x10]
L0076  cbnz     x21, L0086
L0077  adrp     x8, ext_00184
L0078  ldr      x8, [x8, #0x6a8]
L0079  ldr      x0, [x8]
L0080  bl       ext_00004
L0081  mov      x1, xzr
L0082  mov      x21, x0
L0083  bl       ext_00015
L0084  str      x21, [x20, #0x10]
L0085  cbz      x21, L0366
L0086  cbz      x19, L0366
L0087  add      x1, x21, #0x10
L0088  mov      x0, x19
L0089  ldp      x19, x30, [sp, #0x20]
L0090  ldp      x21, x20, [sp, #0x10]
L0091  mov      w2, #0x80
L0092  mov      x3, xzr
L0093  ldp      x23, x22, [sp], #0x30
L0094  b        ext_00556
L0095  ldr      x21, [x20, #0x78]
L0096  cbnz     x21, L0339
L0097  adrp     x8, ext_00184
L0098  ldr      x8, [x8, #0x718]
L0099  ldr      x0, [x8]
L0100  bl       ext_00004
L0101  mov      x1, xzr
L0102  mov      x21, x0
L0103  bl       ext_00015
L0104  str      x21, [x20, #0x78]
L0105  cbnz     x21, L0339
L0106  b        L0366
L0107  ldr      x22, [x20, #0x60]
L0108  cbnz     x22, L0118
L0109  adrp     x8, ext_00184
L0110  ldr      x8, [x8, #0x6f8]
L0111  ldr      x0, [x8]
L0112  bl       ext_00004
L0113  mov      x1, xzr
L0114  mov      x22, x0
L0115  bl       ext_00015
L0116  str      x22, [x20, #0x60]
L0117  cbz      x22, L0366
L0118  mov      x1, x19
L0119  mov      w2, w21
L0120  ldp      x19, x30, [sp, #0x20]
L0121  ldp      x21, x20, [sp, #0x10]
L0122  mov      x0, x22
L0123  ldp      x23, x22, [sp], #0x30
L0124  b        FrameCmdGetDummyPoint::unpack
L0125  ldr      x22, [x20, #0x20]
L0126  cbnz     x22, L0136
L0127  adrp     x8, ext_00184
L0128  ldr      x8, [x8, #0x6b8]
L0129  ldr      x0, [x8]
L0130  bl       ext_00004
L0131  mov      x1, xzr
L0132  mov      x22, x0
L0133  bl       ext_00015
L0134  str      x22, [x20, #0x20]
L0135  cbz      x22, L0366
L0136  mov      x1, x19
L0137  mov      w2, w21
L0138  ldp      x19, x30, [sp, #0x20]
L0139  ldp      x21, x20, [sp, #0x10]
L0140  mov      x0, x22
L0141  ldp      x23, x22, [sp], #0x30
L0142  b        FrameCmdReRandomSkill::unpack
L0143  ldr      x22, [x20, #0x70]
L0144  cbnz     x22, L0153
L0145  adrp     x8, ext_00184
L0146  ldr      x8, [x8, #0x710]
L0147  ldr      x0, [x8]
L0148  bl       ext_00004
L0149  mov      x22, x0
L0150  bl       FrameCmdSmallGameMoveWeapon::.ctor
L0151  str      x22, [x20, #0x70]
L0152  cbz      x22, L0366
L0153  mov      x1, x19
L0154  mov      w2, w21
L0155  ldp      x19, x30, [sp, #0x20]
L0156  ldp      x21, x20, [sp, #0x10]
L0157  mov      x0, x22
L0158  ldp      x23, x22, [sp], #0x30
L0159  b        FrameCmdSmallGameMoveWeapon::unpack
L0160  ldr      x22, [x20, #0x18]
L0161  cbnz     x22, L0171
L0162  adrp     x8, ext_00184
L0163  ldr      x8, [x8, #0x6b0]
L0164  ldr      x0, [x8]
L0165  bl       ext_00004
L0166  mov      x1, xzr
L0167  mov      x22, x0
L0168  bl       ext_00015
L0169  str      x22, [x20, #0x18]
L0170  cbz      x22, L0366
L0171  mov      x1, x19
L0172  mov      w2, w21
L0173  ldp      x19, x30, [sp, #0x20]
L0174  ldp      x21, x20, [sp, #0x10]
L0175  mov      x0, x22
L0176  ldp      x23, x22, [sp], #0x30
L0177  b        FrameCmdRelive::unpack
L0178  ldr      x21, [x20, #0x30]
L0179  cbnz     x21, L0320
L0180  adrp     x8, ext_00184
L0181  ldr      x8, [x8, #0x6c8]
L0182  ldr      x0, [x8]
L0183  bl       ext_00004
L0184  mov      x1, xzr
L0185  mov      x21, x0
L0186  bl       ext_00015
L0187  str      x21, [x20, #0x30]
L0188  cbnz     x21, L0320
L0189  b        L0366
L0190  ldp      x19, x30, [sp, #0x20]
L0191  ldp      x21, x20, [sp, #0x10]
L0192  mov      w0, wzr
L0193  ldp      x23, x22, [sp], #0x30
L0194  ret
L0195  ldr      x21, [x20, #0x38]
L0196  cbnz     x21, L0320
L0197  adrp     x8, ext_00184
L0198  ldr      x8, [x8, #0x6d0]
L0199  ldr      x0, [x8]
L0200  bl       ext_00004
L0201  mov      x1, xzr
L0202  mov      x21, x0
L0203  bl       ext_00015
L0204  str      x21, [x20, #0x38]
L0205  cbnz     x21, L0320
L0206  b        L0366
L0207  ldr      x21, [x20, #0x68]
L0208  cbnz     x21, L0320
L0209  adrp     x8, ext_00184
L0210  ldr      x8, [x8, #0x708]
L0211  ldr      x0, [x8]
L0212  bl       ext_00004
L0213  mov      x1, xzr
L0214  mov      x21, x0
L0215  bl       ext_00015
L0216  str      x21, [x20, #0x68]
L0217  cbnz     x21, L0320
L0218  b        L0366
L0219  ldr      x22, [x20, #0x28]
L0220  cbnz     x22, L0230
L0221  adrp     x8, ext_00184
L0222  ldr      x8, [x8, #0x6c0]
L0223  ldr      x0, [x8]
L0224  bl       ext_00004
L0225  mov      x1, xzr
L0226  mov      x22, x0
L0227  bl       ext_00015
L0228  str      x22, [x20, #0x28]
L0229  cbz      x22, L0366
L0230  mov      x1, x19
L0231  mov      w2, w21
L0232  ldp      x19, x30, [sp, #0x20]
L0233  ldp      x21, x20, [sp, #0x10]
L0234  mov      x0, x22
L0235  ldp      x23, x22, [sp], #0x30
L0236  b        FrameCmdSelectRandomSkill::unpack
L0237  ldr      x22, [x20, #0x40]
L0238  cbnz     x22, L0248
L0239  adrp     x8, ext_00184
L0240  ldr      x8, [x8, #0x6d8]
L0241  ldr      x0, [x8]
L0242  bl       ext_00004
L0243  mov      x1, xzr
L0244  mov      x22, x0
L0245  bl       ext_00015
L0246  str      x22, [x20, #0x40]
L0247  cbz      x22, L0366
L0248  mov      x1, x19
L0249  mov      w2, w21
L0250  ldp      x19, x30, [sp, #0x20]
L0251  ldp      x21, x20, [sp, #0x10]
L0252  mov      x0, x22
L0253  ldp      x23, x22, [sp], #0x30
L0254  b        FrameCmdTouchScreen::unpack
L0255  ldr      x21, [x20, #0x48]
L0256  cbnz     x21, L0358
L0257  adrp     x8, ext_00184
L0258  ldr      x8, [x8, #0x6e0]
L0259  ldr      x0, [x8]
L0260  bl       ext_00004
L0261  mov      x1, xzr
L0262  mov      x21, x0
L0263  bl       ext_00015
L0264  str      x21, [x20, #0x48]
L0265  cbnz     x21, L0358
L0266  b        L0366
L0267  ldr      x22, [x20, #0x80]
L0268  cbnz     x22, L0278
L0269  adrp     x8, ext_00184
L0270  ldr      x8, [x8, #0x700]
L0271  ldr      x0, [x8]
L0272  bl       ext_00004
L0273  mov      x1, xzr
L0274  mov      x22, x0
L0275  bl       ext_00015
L0276  str      x22, [x20, #0x80]
L0277  cbz      x22, L0366
L0278  mov      x1, x19
L0279  mov      w2, w21
L0280  ldp      x19, x30, [sp, #0x20]
L0281  ldp      x21, x20, [sp, #0x10]
L0282  mov      x0, x22
L0283  ldp      x23, x22, [sp], #0x30
L0284  b        FrameCmdWarSoulEnter::unpack
L0285  ldr      x21, [x20, #0x88]
L0286  cbnz     x21, L0320
L0287  adrp     x8, ext_00184
L0288  ldr      x8, [x8, #0x720]
L0289  ldr      x0, [x8]
L0290  bl       ext_00004
L0291  mov      x1, xzr
L0292  mov      x21, x0
L0293  bl       ext_00015
L0294  str      x21, [x20, #0x88]
L0295  cbnz     x21, L0320
L0296  b        L0366
L0297  ldr      x21, [x20, #0x50]
L0298  cbnz     x21, L0320
L0299  adrp     x8, ext_00184
L0300  ldr      x8, [x8, #0x6e8]
L0301  ldr      x0, [x8]
L0302  bl       ext_00004
L0303  mov      x1, xzr
L0304  mov      x21, x0
L0305  bl       ext_00015
L0306  str      x21, [x20, #0x50]
L0307  cbnz     x21, L0320
L0308  b        L0366
L0309  ldr      x21, [x20, #0x58]
L0310  cbnz     x21, L0320
L0311  adrp     x8, ext_00184
L0312  ldr      x8, [x8, #0x6f0]
L0313  ldr      x0, [x8]
L0314  bl       ext_00004
L0315  mov      x1, xzr
L0316  mov      x21, x0
L0317  bl       ext_00015
L0318  str      x21, [x20, #0x58]
L0319  cbz      x21, L0366
L0320  cbz      x19, L0366
L0321  add      x1, x21, #0x10
L0322  mov      x0, x19
L0323  ldp      x19, x30, [sp, #0x20]
L0324  ldp      x21, x20, [sp, #0x10]
L0325  mov      x2, xzr
L0326  ldp      x23, x22, [sp], #0x30
L0327  b        ext_00373
L0328  ldr      x21, [x20, #0x98]
L0329  cbnz     x21, L0339
L0330  adrp     x8, ext_00184
L0331  ldr      x8, [x8, #0x730]
L0332  ldr      x0, [x8]
L0333  bl       ext_00004
L0334  mov      x1, xzr
L0335  mov      x21, x0
L0336  bl       ext_00015
L0337  str      x21, [x20, #0x98]
L0338  cbz      x21, L0366
L0339  cbz      x19, L0366
L0340  add      x1, x21, #0x10
L0341  mov      x0, x19
L0342  ldp      x19, x30, [sp, #0x20]
L0343  ldp      x21, x20, [sp, #0x10]
L0344  mov      x2, xzr
L0345  ldp      x23, x22, [sp], #0x30
L0346  b        ext_00561
L0347  ldr      x21, [x20, #0x90]
L0348  cbnz     x21, L0358
L0349  adrp     x8, ext_00184
L0350  ldr      x8, [x8, #0x728]
L0351  ldr      x0, [x8]
L0352  bl       ext_00004
L0353  mov      x1, xzr
L0354  mov      x21, x0
L0355  bl       ext_00015
L0356  str      x21, [x20, #0x90]
L0357  cbz      x21, L0366
L0358  cbz      x19, L0366
L0359  add      x1, x21, #0x10
L0360  mov      x0, x19
L0361  ldp      x19, x30, [sp, #0x20]
L0362  ldp      x21, x20, [sp, #0x10]
L0363  mov      x2, xzr
L0364  ldp      x23, x22, [sp], #0x30
L0365  b        ext_00559
L0366  bl       ext_00011

; 102578  BattleFrameData::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
