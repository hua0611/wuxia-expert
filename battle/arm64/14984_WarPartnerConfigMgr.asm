; 100918  WarPartnerConfigMgr::.ctor()
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x29, ext_00000
L0007  adrp     x21, ext_00191
L0008  adrp     x20, ext_00191
L0009  adrp     x28, ext_00191
L0010  adrp     x27, ext_00191
L0011  adrp     x26, ext_00191
L0012  adrp     x25, ext_00191
L0013  adrp     x24, ext_00191
L0014  adrp     x22, ext_00191
L0015  adrp     x23, ext_00191
L0016  ldr      x21, [x21, #0x748]
L0017  ldr      x20, [x20, #0x750]
L0018  ldr      x28, [x28, #0x758]
L0019  ldr      x27, [x27, #0x760]
L0020  ldr      x26, [x26, #0x768]
L0021  ldrb     w8, [x29, #0x869]
L0022  ldr      x25, [x25, #0x770]
L0023  ldr      x24, [x24, #0x778]
L0024  ldr      x22, [x22, #0x780]
L0025  ldr      x23, [x23, #0x788]
L0026  mov      x19, x0
L0027  tbnz     w8, #0, L0096
L0028  adrp     x0, ext_00191
L0029  ldr      x0, [x0, #0x790]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00191
L0032  ldr      x0, [x0, #0x798]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00191
L0035  ldr      x0, [x0, #0x7a0]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00191
L0038  ldr      x0, [x0, #0x7a8]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00191
L0041  ldr      x0, [x0, #0x7b0]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00191
L0044  ldr      x0, [x0, #0x7b8]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00191
L0047  ldr      x0, [x0, #0x7c0]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00191
L0050  ldr      x0, [x0, #0x7c8]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00191
L0053  ldr      x0, [x0, #0x7d0]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00191
L0056  ldr      x0, [x0, #0x780]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00191
L0059  ldr      x0, [x0, #0x760]
L0060  bl       ext_00002
L0061  adrp     x0, ext_00191
L0062  ldr      x0, [x0, #0x770]
L0063  bl       ext_00002
L0064  adrp     x0, ext_00191
L0065  ldr      x0, [x0, #0x750]
L0066  bl       ext_00002
L0067  adrp     x0, ext_00191
L0068  ldr      x0, [x0, #0x768]
L0069  bl       ext_00002
L0070  adrp     x0, ext_00191
L0071  ldr      x0, [x0, #0x748]
L0072  bl       ext_00002
L0073  adrp     x0, ext_00191
L0074  ldr      x0, [x0, #0x778]
L0075  bl       ext_00002
L0076  adrp     x0, ext_00191
L0077  ldr      x0, [x0, #0x758]
L0078  bl       ext_00002
L0079  adrp     x0, ext_00191
L0080  ldr      x0, [x0, #0x7d8]
L0081  bl       ext_00002
L0082  adrp     x0, ext_00191
L0083  ldr      x0, [x0, #0x7e0]
L0084  bl       ext_00002
L0085  adrp     x0, ext_00191
L0086  ldr      x0, [x0, #0x7e8]
L0087  bl       ext_00002
L0088  adrp     x0, ext_00191
L0089  ldr      x0, [x0, #0x7f0]
L0090  bl       ext_00002
L0091  adrp     x0, ext_00191
L0092  ldr      x0, [x0, #0x788]
L0093  bl       ext_00002
L0094  mov      w8, #1
L0095  strb     w8, [x29, #0x869]
L0096  ldr      x0, [x21]
L0097  bl       ext_00004
L0098  ldr      x1, [x20]
L0099  mov      x20, x0
L0100  bl       ext_00379
L0101  str      x20, [x19, #0x10]
L0102  ldr      x0, [x28]
L0103  bl       ext_00004
L0104  ldr      x1, [x27]
L0105  mov      x20, x0
L0106  bl       ext_00406
L0107  str      x20, [x19, #0x18]
L0108  ldr      x0, [x26]
L0109  bl       ext_00004
L0110  ldr      x1, [x25]
L0111  mov      x20, x0
L0112  bl       ext_00406
L0113  str      x20, [x19, #0x20]
L0114  ldr      x0, [x24]
L0115  bl       ext_00004
L0116  ldr      x1, [x22]
L0117  mov      x20, x0
L0118  bl       ext_00406
L0119  str      x20, [x19, #0x28]
L0120  adrp     x8, ext_00191
L0121  ldr      x8, [x8, #0x7b0]
L0122  mov      x0, x19
L0123  ldr      x1, [x8]
L0124  bl       ext_00167
L0125  ldr      x0, [x23]
L0126  ldr      x20, [x19, #0x10]
L0127  ldr      w8, [x0, #0xe0]
L0128  cbnz     w8, L0131
L0129  bl       ext_00016
L0130  ldr      x0, [x23]
L0131  ldr      x8, [x0, #0xb8]
L0132  ldr      x21, [x8, #8]
L0133  cbnz     x21, L0154
L0134  adrp     x24, ext_00191
L0135  adrp     x21, ext_00191
L0136  ldr      w8, [x0, #0xe0]
L0137  ldr      x24, [x24, #0x7a8]
L0138  ldr      x21, [x21, #0x7d8]
L0139  cbnz     w8, L0142
L0140  bl       ext_00016
L0141  ldr      x0, [x23]
L0142  ldr      x8, [x0, #0xb8]
L0143  ldr      x0, [x24]
L0144  ldr      x22, [x8]
L0145  bl       ext_00004
L0146  ldr      x2, [x21]
L0147  mov      x1, x22
L0148  mov      x3, xzr
L0149  mov      x21, x0
L0150  bl       ext_00380
L0151  ldr      x8, [x23]
L0152  ldr      x8, [x8, #0xb8]
L0153  str      x21, [x8, #8]
L0154  cbz      x20, L0275
L0155  adrp     x8, ext_00191
L0156  ldr      x8, [x8, #0x7c0]
L0157  mov      x0, x20
L0158  mov      x1, x21
L0159  ldr      x2, [x8]
L0160  bl       ext_00381
L0161  ldr      x0, [x23]
L0162  ldr      x20, [x19, #0x18]
L0163  ldr      w8, [x0, #0xe0]
L0164  cbnz     w8, L0167
L0165  bl       ext_00016
L0166  ldr      x0, [x23]
L0167  ldr      x8, [x0, #0xb8]
L0168  ldr      x21, [x8, #0x10]
L0169  cbnz     x21, L0190
L0170  adrp     x24, ext_00191
L0171  adrp     x21, ext_00191
L0172  ldr      w8, [x0, #0xe0]
L0173  ldr      x24, [x24, #0x798]
L0174  ldr      x21, [x21, #0x7e0]
L0175  cbnz     w8, L0178
L0176  bl       ext_00016
L0177  ldr      x0, [x23]
L0178  ldr      x8, [x0, #0xb8]
L0179  ldr      x0, [x24]
L0180  ldr      x22, [x8]
L0181  bl       ext_00004
L0182  ldr      x2, [x21]
L0183  mov      x1, x22
L0184  mov      x3, xzr
L0185  mov      x21, x0
L0186  bl       ext_00407
L0187  ldr      x8, [x23]
L0188  ldr      x8, [x8, #0xb8]
L0189  str      x21, [x8, #0x10]
L0190  cbz      x20, L0275
L0191  adrp     x8, ext_00191
L0192  ldr      x8, [x8, #0x7d0]
L0193  mov      x0, x20
L0194  mov      x1, x21
L0195  ldr      x2, [x8]
L0196  bl       ext_00408
L0197  ldr      x0, [x23]
L0198  ldr      x20, [x19, #0x20]
L0199  ldr      w8, [x0, #0xe0]
L0200  cbnz     w8, L0203
L0201  bl       ext_00016
L0202  ldr      x0, [x23]
L0203  ldr      x8, [x0, #0xb8]
L0204  ldr      x21, [x8, #0x18]
L0205  cbnz     x21, L0226
L0206  adrp     x24, ext_00191
L0207  adrp     x21, ext_00191
L0208  ldr      w8, [x0, #0xe0]
L0209  ldr      x24, [x24, #0x790]
L0210  ldr      x21, [x21, #0x7e8]
L0211  cbnz     w8, L0214
L0212  bl       ext_00016
L0213  ldr      x0, [x23]
L0214  ldr      x8, [x0, #0xb8]
L0215  ldr      x0, [x24]
L0216  ldr      x22, [x8]
L0217  bl       ext_00004
L0218  ldr      x2, [x21]
L0219  mov      x1, x22
L0220  mov      x3, xzr
L0221  mov      x21, x0
L0222  bl       ext_00407
L0223  ldr      x8, [x23]
L0224  ldr      x8, [x8, #0xb8]
L0225  str      x21, [x8, #0x18]
L0226  cbz      x20, L0275
L0227  adrp     x8, ext_00191
L0228  ldr      x8, [x8, #0x7c8]
L0229  mov      x0, x20
L0230  mov      x1, x21
L0231  ldr      x2, [x8]
L0232  bl       ext_00408
L0233  ldr      x0, [x23]
L0234  ldr      x19, [x19, #0x28]
L0235  ldr      w8, [x0, #0xe0]
L0236  cbnz     w8, L0239
L0237  bl       ext_00016
L0238  ldr      x0, [x23]
L0239  ldr      x8, [x0, #0xb8]
L0240  ldr      x20, [x8, #0x20]
L0241  cbnz     x20, L0262
L0242  adrp     x22, ext_00191
L0243  adrp     x20, ext_00191
L0244  ldr      w8, [x0, #0xe0]
L0245  ldr      x22, [x22, #0x7a0]
L0246  ldr      x20, [x20, #0x7f0]
L0247  cbnz     w8, L0250
L0248  bl       ext_00016
L0249  ldr      x0, [x23]
L0250  ldr      x8, [x0, #0xb8]
L0251  ldr      x0, [x22]
L0252  ldr      x21, [x8]
L0253  bl       ext_00004
L0254  ldr      x2, [x20]
L0255  mov      x1, x21
L0256  mov      x3, xzr
L0257  mov      x20, x0
L0258  bl       ext_00407
L0259  ldr      x8, [x23]
L0260  ldr      x8, [x8, #0xb8]
L0261  str      x20, [x8, #0x20]
L0262  cbz      x19, L0275
L0263  adrp     x8, ext_00191
L0264  ldr      x8, [x8, #0x7b8]
L0265  mov      x0, x19
L0266  mov      x1, x20
L0267  ldp      x29, x30, [sp, #0x50]
L0268  ldr      x2, [x8]
L0269  ldp      x20, x19, [sp, #0x40]
L0270  ldp      x22, x21, [sp, #0x30]
L0271  ldp      x24, x23, [sp, #0x20]
L0272  ldp      x26, x25, [sp, #0x10]
L0273  ldp      x28, x27, [sp], #0x60
L0274  b        ext_00408
L0275  bl       ext_00011

; 100919  WarPartnerConfigMgr::GetLinkSkillConfig(warPartnerId, quality, skillGroupId)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00137
L0006  ldrb     w8, [x24, #0x86a]
L0007  ldr      x23, [x23, #0x480]
L0008  mov      w20, w3
L0009  mov      w21, w2
L0010  mov      w22, w1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x480]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0x7f8]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x24, #0x86a]
L0021  ldr      x0, [x23]
L0022  str      xzr, [sp, #8]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  mov      w0, w22
L0027  mov      w1, w21
L0028  mov      w2, w20
L0029  bl       ResBinUtil::MakeStringKey
L0030  ldr      x8, [x19, #0x28]
L0031  cbz      x8, L0048
L0032  adrp     x9, ext_00191
L0033  ldr      x9, [x9, #0x7f8]
L0034  mov      x1, x0
L0035  add      x2, sp, #8
L0036  mov      x0, x8
L0037  ldr      x4, [x9]
L0038  mov      w3, wzr
L0039  bl       ext_00410
L0040  ldr      x8, [sp, #8]
L0041  ldp      x19, x30, [sp, #0x30]
L0042  ldp      x21, x20, [sp, #0x20]
L0043  ldp      x23, x22, [sp, #0x10]
L0044  tst      w0, #1
L0045  csel     x0, x8, xzr, ne
L0046  ldr      x24, [sp], #0x40
L0047  ret
L0048  bl       ext_00011

; 100920  WarPartnerConfigMgr::GetWarPartnerBaseConfig(id)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x86b]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0x800]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x86b]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x10]
L0015  cbz      x0, L0030
L0016  adrp     x8, ext_00191
L0017  ldr      x8, [x8, #0x800]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  mov      w3, wzr
L0021  ldr      x4, [x8]
L0022  bl       ext_00382
L0023  ldr      x8, [sp, #8]
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  tst      w0, #1
L0027  csel     x0, x8, xzr, ne
L0028  add      sp, sp, #0x30
L0029  ret
L0030  bl       ext_00011

; 100921  WarPartnerConfigMgr::GetWarPartnerBaseConfig(id)
L0000  b        WarPartnerConfigMgr::GetWarPartnerBaseConfig

; 100922  WarPartnerConfigMgr::GetWarPartnerUpQualityConfig(id, quality, star)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00137
L0006  ldrb     w8, [x24, #0x86c]
L0007  ldr      x23, [x23, #0x480]
L0008  mov      w20, w3
L0009  mov      w21, w2
L0010  mov      w22, w1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x480]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0x808]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x24, #0x86c]
L0021  ldr      x0, [x23]
L0022  str      xzr, [sp, #8]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  mov      w0, w22
L0027  mov      w1, w21
L0028  mov      w2, w20
L0029  bl       ResBinUtil::MakeStringKey
L0030  ldr      x8, [x19, #0x18]
L0031  cbz      x8, L0048
L0032  adrp     x9, ext_00191
L0033  ldr      x9, [x9, #0x808]
L0034  mov      x1, x0
L0035  add      x2, sp, #8
L0036  mov      x0, x8
L0037  ldr      x4, [x9]
L0038  mov      w3, wzr
L0039  bl       ext_00410
L0040  ldr      x8, [sp, #8]
L0041  ldp      x19, x30, [sp, #0x30]
L0042  ldp      x21, x20, [sp, #0x20]
L0043  ldp      x23, x22, [sp, #0x10]
L0044  tst      w0, #1
L0045  csel     x0, x8, xzr, ne
L0046  ldr      x24, [sp], #0x40
L0047  ret
L0048  bl       ext_00011

; 100923  WarPartnerConfigMgr::GetWarPartnerBattleUpLevelConfig(id, quality, level)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00137
L0006  ldrb     w8, [x24, #0x86d]
L0007  ldr      x23, [x23, #0x480]
L0008  mov      w20, w3
L0009  mov      w21, w2
L0010  mov      w22, w1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x480]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0x810]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x24, #0x86d]
L0021  ldr      x0, [x23]
L0022  str      xzr, [sp, #8]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  mov      w0, w22
L0027  mov      w1, w21
L0028  mov      w2, w20
L0029  bl       ResBinUtil::MakeStringKey
L0030  ldr      x8, [x19, #0x20]
L0031  cbz      x8, L0048
L0032  adrp     x9, ext_00191
L0033  ldr      x9, [x9, #0x810]
L0034  mov      x1, x0
L0035  add      x2, sp, #8
L0036  mov      x0, x8
L0037  ldr      x4, [x9]
L0038  mov      w3, wzr
L0039  bl       ext_00410
L0040  ldr      x8, [sp, #8]
L0041  ldp      x19, x30, [sp, #0x30]
L0042  ldp      x21, x20, [sp, #0x20]
L0043  ldp      x23, x22, [sp, #0x10]
L0044  tst      w0, #1
L0045  csel     x0, x8, xzr, ne
L0046  ldr      x24, [sp], #0x40
L0047  ret
L0048  bl       ext_00011

; 100924  WarPartnerConfigMgr::GetWarPartnerBattleUpLevelConfig(id, quality, level)
L0000  b        WarPartnerConfigMgr::GetWarPartnerBattleUpLevelConfig

; 100925  WarPartnerConfigMgr::IsMaxLevel(id, quality, level)
L0000  str      x30, [sp, #-0x10]!
L0001  add      w3, w3, #1
L0002  bl       WarPartnerConfigMgr::GetWarPartnerBattleUpLevelConfig
L0003  cmp      x0, #0
L0004  cset     w0, eq
L0005  ldr      x30, [sp], #0x10
L0006  ret

; 100926  WarPartnerConfigMgr::IsMaxLevel(id, quality, level)
L0000  str      x30, [sp, #-0x10]!
L0001  add      w3, w3, #1
L0002  bl       WarPartnerConfigMgr::GetWarPartnerBattleUpLevelConfig
L0003  cmp      x0, #0
L0004  cset     w0, eq
L0005  ldr      x30, [sp], #0x10
L0006  ret
