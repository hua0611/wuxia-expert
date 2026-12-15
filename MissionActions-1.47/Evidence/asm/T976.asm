; 9852  C4Game.PVPDataMgr::UpdatePvpActStatus
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0xdbe]
L0005  mov      x21, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xf70]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0xf10]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0004
L0015  ldr      x0, [x0, #0x5e0]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0xf18]
L0019  bl       ext_0002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0xdbe]
L0022  cbz      x21, L0092
L0023  ldrb     w20, [x21, #0x10]
L0024  cmp      w20, #3
L0025  b.eq     L0037
L0026  cmp      w20, #2
L0027  b.eq     L0032
L0028  cmp      w20, #1
L0029  b.ne     L0047
L0030  add      x1, x19, #0x58
L0031  b        L0033
L0032  add      x1, x19, #0x60
L0033  mov      x0, x21
L0034  mov      x2, xzr
L0035  bl       ext_0005
L0036  b        L0047
L0037  adrp     x22, ext_0001
L0038  ldr      x22, [x22, #0xf70]
L0039  add      x1, x19, #0x50
L0040  mov      x0, x21
L0041  mov      x2, xzr
L0042  bl       ext_0005
L0043  ldr      x0, [x22]
L0044  bl       ext_0006
L0045  cbz      x0, L0092
L0046  bl       MultiTeamPvpDataMgr::CheckTeamRed@M9716
L0047  adrp     x22, ext_0004
L0048  adrp     x21, ext_0003
L0049  ldr      x22, [x22, #0x5e0]
L0050  ldr      x21, [x21, #0xf10]
L0051  mov      x0, x19
L0052  mov      w1, w20
L0053  bl       PVPDataMgr::CheckPVPChallengeRedPoint@M9857
L0054  mov      x0, x19
L0055  bl       PVPDataMgr::CheckPVPLineUpRedPoint@M9859
L0056  ldr      x0, [x22]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0060
L0059  bl       ext_0007
L0060  ldr      x0, [x21]
L0061  bl       ext_0008
L0062  cbz      x0, L0092
L0063  adrp     x10, ext_0003
L0064  ldr      x8, [x0]
L0065  ldr      x10, [x10, #0xf18]
L0066  mov      x19, x0
L0067  ldrh     w9, [x8, #0x12e]
L0068  ldr      x1, [x10]
L0069  cbz      x9, L0078
L0070  ldr      x10, [x8, #0xb0]
L0071  add      x10, x10, #8
L0072  ldur     x11, [x10, #-8]
L0073  cmp      x11, x1
L0074  b.eq     L0082
L0075  subs     x9, x9, #1
L0076  add      x10, x10, #0x10
L0077  b.ne     L0072
L0078  mov      w2, #5
L0079  mov      x0, x19
L0080  bl       ext_0009
L0081  b        L0086
L0082  ldr      w9, [x10]
L0083  add      w9, w9, #5
L0084  add      x8, x8, w9, sxtw #4
L0085  add      x0, x8, #0x138
L0086  ldp      x2, x1, [x0]
L0087  mov      x0, x19
L0088  ldp      x19, x30, [sp, #0x20]
L0089  ldp      x21, x20, [sp, #0x10]
L0090  ldr      x22, [sp], #0x30
L0091  br       x2
L0092  bl       ext_0010

; 9854  C4Game.PVPDataMgr::UpdateRecommendData
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x20, ext_0000
L0007  adrp     x22, ext_0001
L0008  ldrb     w8, [x20, #0xdc0]
L0009  ldr      x22, [x22, #0x140]
L0010  mov      x21, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0042
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x148]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0003
L0017  ldr      x0, [x0, #0xf10]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0x5e0]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0003
L0023  ldr      x0, [x0, #0xf18]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0x150]
L0027  bl       ext_0002
L0028  adrp     x0, ext_0001
L0029  ldr      x0, [x0, #0x158]
L0030  bl       ext_0002
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0x160]
L0033  bl       ext_0002
L0034  adrp     x0, ext_0001
L0035  ldr      x0, [x0, #0x168]
L0036  bl       ext_0002
L0037  adrp     x0, ext_0001
L0038  ldr      x0, [x0, #0x140]
L0039  bl       ext_0002
L0040  mov      w8, #1
L0041  strb     w8, [x20, #0xdc0]
L0042  ldr      x0, [x22]
L0043  bl       ext_0005
L0044  mov      x1, xzr
L0045  mov      x20, x0
L0046  bl       ext_0006
L0047  cbz      x20, L0111
L0048  str      x21, [x20, #0x10]
L0049  ldr      x8, [x19, #0x10]
L0050  cbz      x8, L0111
L0051  ldp      w2, w9, [x8, #0x18]
L0052  add      w9, w9, #1
L0053  cmp      w2, #1
L0054  stp      wzr, w9, [x8, #0x18]
L0055  b.lt     L0061
L0056  ldr      x0, [x8, #0x10]
L0057  mov      w1, wzr
L0058  mov      x3, xzr
L0059  bl       ext_0007
L0060  ldr      x21, [x20, #0x10]
L0061  cbz      x21, L0111
L0062  adrp     x29, ext_0001
L0063  adrp     x24, ext_0004
L0064  adrp     x23, ext_0003
L0065  adrp     x22, ext_0003
L0066  adrp     x27, ext_0001
L0067  adrp     x26, ext_0001
L0068  adrp     x25, ext_0001
L0069  ldr      x29, [x29, #0x150]
L0070  ldr      x24, [x24, #0x5e0]
L0071  ldr      x23, [x23, #0xf10]
L0072  ldr      x22, [x22, #0xf18]
L0073  ldr      x27, [x27, #0x148]
L0074  ldr      x26, [x26, #0x168]
L0075  ldr      x25, [x25, #0x160]
L0076  mov      x28, xzr
L0077  ldrb     w8, [x21, #0x11]
L0078  cmp      x28, x8
L0079  b.hs     L0112
L0080  ldr      x8, [x21, #0x18]
L0081  cbz      x8, L0111
L0082  ldr      w9, [x8, #0x18]
L0083  cmp      x28, x9
L0084  b.hs     L0166
L0085  ldr      x0, [x19, #0x10]
L0086  cbz      x0, L0111
L0087  add      x8, x8, x28, lsl #3
L0088  ldr      w10, [x0, #0x1c]
L0089  ldr      x1, [x8, #0x20]
L0090  ldr      x8, [x0, #0x10]
L0091  ldr      x9, [x29]
L0092  add      w10, w10, #1
L0093  str      w10, [x0, #0x1c]
L0094  cbz      x8, L0111
L0095  ldrsw    x10, [x0, #0x18]
L0096  ldr      w11, [x8, #0x18]
L0097  cmp      w10, w11
L0098  b.hs     L0104
L0099  add      w9, w10, #1
L0100  add      x8, x8, x10, lsl #3
L0101  str      w9, [x0, #0x18]
L0102  str      x1, [x8, #0x20]
L0103  b        L0108
L0104  ldr      x8, [x9, #0x20]
L0105  ldr      x8, [x8, #0xc0]
L0106  ldr      x2, [x8, #0x70]
L0107  bl       ext_0008
L0108  ldr      x21, [x20, #0x10]
L0109  add      x28, x28, #1
L0110  cbnz     x21, L0077
L0111  bl       ext_0009
L0112  ldrb     w8, [x21, #0x10]
L0113  orr      w8, w8, #2
L0114  cmp      w8, #3
L0115  b.ne     L0129
L0116  ldr      x0, [x27]
L0117  ldr      x19, [x19, #0x10]
L0118  bl       ext_0005
L0119  ldr      x2, [x26]
L0120  mov      x1, x20
L0121  mov      x3, xzr
L0122  mov      x21, x0
L0123  bl       ext_0010
L0124  cbz      x19, L0111
L0125  ldr      x2, [x25]
L0126  mov      x0, x19
L0127  mov      x1, x21
L0128  bl       ext_0011
L0129  ldr      x0, [x24]
L0130  ldr      w8, [x0, #0xe0]
L0131  cbnz     w8, L0133
L0132  bl       ext_0012
L0133  ldr      x0, [x23]
L0134  bl       ext_0013
L0135  cbz      x0, L0111
L0136  ldr      x8, [x0]
L0137  ldr      x1, [x22]
L0138  mov      x19, x0
L0139  ldrh     w9, [x8, #0x12e]
L0140  cbz      x9, L0149
L0141  ldr      x10, [x8, #0xb0]
L0142  add      x10, x10, #8
L0143  ldur     x11, [x10, #-8]
L0144  cmp      x11, x1
L0145  b.eq     L0153
L0146  subs     x9, x9, #1
L0147  add      x10, x10, #0x10
L0148  b.ne     L0143
L0149  mov      w2, #1
L0150  mov      x0, x19
L0151  bl       ext_0014
L0152  b        L0157
L0153  ldr      w9, [x10]
L0154  add      w9, w9, #1
L0155  add      x8, x8, w9, sxtw #4
L0156  add      x0, x8, #0x138
L0157  ldp      x2, x1, [x0]
L0158  mov      x0, x19
L0159  ldp      x29, x30, [sp, #0x50]
L0160  ldp      x20, x19, [sp, #0x40]
L0161  ldp      x22, x21, [sp, #0x30]
L0162  ldp      x24, x23, [sp, #0x20]
L0163  ldp      x26, x25, [sp, #0x10]
L0164  ldp      x28, x27, [sp], #0x60
L0165  br       x2
L0166  bl       ext_0015

; 9855  C4Game.PVPDataMgr::CalcAddScore
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  ldrb     w8, [x21, #0xdc1]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x198]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0xf70]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0005
L0020  ldr      x0, [x0, #0xf28]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0006
L0023  ldr      x0, [x0, #0xa50]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0007
L0026  ldr      x0, [x0, #0x708]
L0027  bl       ext_0002
L0028  mov      w8, #1
L0029  strb     w8, [x21, #0xdc1]
L0030  adrp     x8, ext_0005
L0031  ldr      x8, [x8, #0xf28]
L0032  cmp      w20, #3
L0033  b.eq     L0149
L0034  cmp      w20, #2
L0035  b.eq     L0045
L0036  cmp      w20, #1
L0037  b.ne     L0161
L0038  ldr      x0, [x8]
L0039  bl       ext_0008
L0040  cbz      x0, L0238
L0041  ldr      x26, [x0, #0x38]
L0042  mov      w20, #0xd0
L0043  cbnz     x26, L0051
L0044  b        L0161
L0045  ldr      x0, [x8]
L0046  bl       ext_0008
L0047  cbz      x0, L0238
L0048  ldr      x26, [x0, #0x40]
L0049  mov      w20, #0xe2
L0050  cbz      x26, L0161
L0051  adrp     x8, ext_0001
L0052  ldr      x8, [x8, #0x198]
L0053  ldr      x0, [x8]
L0054  bl       ext_0009
L0055  cbz      x0, L0238
L0056  adrp     x25, ext_0006
L0057  ldr      x25, [x25, #0xa50]
L0058  mov      w1, w20
L0059  mov      x2, xzr
L0060  bl       PlayerRankDataMgr::GetCurTypeSelfInfo@M10051
L0061  ldr      x8, [x25]
L0062  mov      x20, x0
L0063  ldr      w9, [x8, #0xe0]
L0064  cbnz     w9, L0067
L0065  mov      x0, x8
L0066  bl       ext_0010
L0067  adrp     x27, ext_0007
L0068  ldr      x27, [x27, #0x708]
L0069  mov      w0, wzr
L0070  mov      x1, xzr
L0071  bl       Int128::op_Implicit@M100565
L0072  cbz      x20, L0087
L0073  ldr      x20, [x20, #0x18]
L0074  cbz      x20, L0087
L0075  ldr      w8, [x20, #0x28]
L0076  cmp      w8, #0
L0077  b.le     L0087
L0078  ldr      x0, [x27]
L0079  ldr      w8, [x0, #0xe0]
L0080  cbnz     w8, L0082
L0081  bl       ext_0010
L0082  mov      x0, x20
L0083  mov      w1, wzr
L0084  mov      x2, xzr
L0085  bl       UICommonCfg::GetSpecParam@M22398
L0086  b        L0094
L0087  ldr      x0, [x25]
L0088  ldr      w8, [x0, #0xe0]
L0089  cbnz     w8, L0091
L0090  bl       ext_0010
L0091  mov      w0, #0x3e8
L0092  mov      x1, xzr
L0093  bl       Int128::op_Implicit@M100565
L0094  mov      x20, x0
L0095  ldr      x0, [x27]
L0096  mov      x21, x1
L0097  ldr      w8, [x0, #0xe0]
L0098  cbnz     w8, L0100
L0099  bl       ext_0010
L0100  mov      x0, x19
L0101  mov      w1, wzr
L0102  mov      x2, xzr
L0103  bl       UICommonCfg::GetSpecParam@M22398
L0104  mov      x22, x0
L0105  ldr      x0, [x25]
L0106  mov      x23, x1
L0107  ldr      w8, [x0, #0xe0]
L0108  cbnz     w8, L0110
L0109  bl       ext_0010
L0110  adrp     x24, ext_0003
L0111  ldr      x24, [x24]
L0112  mov      x0, x22
L0113  mov      x1, x23
L0114  mov      x2, x20
L0115  mov      x3, x21
L0116  mov      x4, xzr
L0117  bl       Int128::op_LessThan@M100561
L0118  tbz      w0, #0, L0163
L0119  ldr      x0, [x24]
L0120  bl       ext_0011
L0121  ldr      x8, [x27]
L0122  ldr      w22, [x26, #0x1c]
L0123  mov      x23, x0
L0124  ldr      w9, [x8, #0xe0]
L0125  cbnz     w9, L0128
L0126  mov      x0, x8
L0127  bl       ext_0010
L0128  mov      x0, x19
L0129  mov      w1, wzr
L0130  mov      x2, xzr
L0131  bl       UICommonCfg::GetSpecParam@M22398
L0132  mov      x19, x0
L0133  ldr      x0, [x25]
L0134  mov      x24, x1
L0135  ldr      w8, [x0, #0xe0]
L0136  cbnz     w8, L0138
L0137  bl       ext_0010
L0138  mov      x0, x20
L0139  mov      x1, x21
L0140  mov      x2, x19
L0141  mov      x3, x24
L0142  mov      x4, xzr
L0143  bl       Int128::op_Subtraction@M100531
L0144  cbz      x23, L0238
L0145  mov      x3, x0
L0146  mov      x4, x1
L0147  mov      w1, #1
L0148  b        L0226
L0149  ldr      x0, [x8]
L0150  bl       ext_0008
L0151  cbz      x0, L0238
L0152  adrp     x8, ext_0004
L0153  ldr      x8, [x8, #0xf70]
L0154  ldr      x26, [x0, #0x48]
L0155  ldr      x0, [x8]
L0156  bl       ext_0008
L0157  cbz      x0, L0238
L0158  bl       MultiTeamPvpDataMgr::GetCurRankIDType@M9707
L0159  mov      w20, w0
L0160  cbnz     x26, L0051
L0161  mov      w0, wzr
L0162  b        L0232
L0163  ldr      x0, [x27]
L0164  ldr      w8, [x0, #0xe0]
L0165  cbnz     w8, L0167
L0166  bl       ext_0010
L0167  mov      x0, x19
L0168  mov      w1, wzr
L0169  mov      x2, xzr
L0170  bl       UICommonCfg::GetSpecParam@M22398
L0171  mov      x22, x0
L0172  ldr      x0, [x25]
L0173  mov      x23, x1
L0174  ldr      w8, [x0, #0xe0]
L0175  cbnz     w8, L0177
L0176  bl       ext_0010
L0177  mov      x0, x22
L0178  mov      x1, x23
L0179  mov      x2, x20
L0180  mov      x3, x21
L0181  mov      x4, xzr
L0182  bl       Int128::op_GreaterThan@M100560
L0183  ldr      x8, [x24]
L0184  mov      w24, w0
L0185  mov      x0, x8
L0186  bl       ext_0011
L0187  ldr      w22, [x26, #0x1c]
L0188  mov      x23, x0
L0189  tbz      w24, #0, L0215
L0190  ldr      x0, [x27]
L0191  ldr      w8, [x0, #0xe0]
L0192  cbnz     w8, L0194
L0193  bl       ext_0010
L0194  mov      x0, x19
L0195  mov      w1, wzr
L0196  mov      x2, xzr
L0197  bl       UICommonCfg::GetSpecParam@M22398
L0198  mov      x19, x0
L0199  ldr      x0, [x25]
L0200  mov      x24, x1
L0201  ldr      w8, [x0, #0xe0]
L0202  cbnz     w8, L0204
L0203  bl       ext_0010
L0204  mov      x0, x19
L0205  mov      x1, x24
L0206  mov      x2, x20
L0207  mov      x3, x21
L0208  mov      x4, xzr
L0209  bl       Int128::op_Subtraction@M100531
L0210  cbz      x23, L0238
L0211  mov      x3, x0
L0212  mov      x4, x1
L0213  mov      w1, #2
L0214  b        L0226
L0215  ldr      x0, [x25]
L0216  ldr      w8, [x0, #0xe0]
L0217  cbnz     w8, L0219
L0218  bl       ext_0010
L0219  mov      w0, wzr
L0220  mov      x1, xzr
L0221  bl       Int128::op_Implicit@M100565
L0222  cbz      x23, L0238
L0223  mov      x3, x0
L0224  mov      x4, x1
L0225  mov      w1, #3
L0226  mov      w5, #1
L0227  mov      x0, x23
L0228  mov      w2, w22
L0229  bl       PVPConfigMgr::GetPvpScoreConfig@M9820
L0230  cbz      x0, L0232
L0231  ldr      w0, [x0, #0x24]
L0232  ldp      x19, x30, [sp, #0x40]
L0233  ldp      x21, x20, [sp, #0x30]
L0234  ldp      x23, x22, [sp, #0x20]
L0235  ldp      x25, x24, [sp, #0x10]
L0236  ldp      x27, x26, [sp], #0x50
L0237  ret
L0238  bl       ext_0012

; 9856  C4Game.PVPDataMgr::UpdateRolePVPData
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xdc2]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xf10]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x5e0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xf18]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xdc2]
L0019  cbz      x20, L0080
L0020  ldrb     w21, [x20, #0x10]
L0021  adrp     x22, ext_0003
L0022  ldr      x22, [x22, #0x5e0]
L0023  cmp      w21, #3
L0024  b.eq     L0033
L0025  cmp      w21, #2
L0026  b.eq     L0031
L0027  cmp      w21, #1
L0028  b.ne     L0037
L0029  add      x1, x19, #0x38
L0030  b        L0034
L0031  add      x1, x19, #0x40
L0032  b        L0034
L0033  add      x1, x19, #0x48
L0034  mov      x0, x20
L0035  mov      x2, xzr
L0036  bl       ext_0004
L0037  adrp     x20, ext_0001
L0038  ldr      x20, [x20, #0xf10]
L0039  mov      x0, x19
L0040  mov      w1, w21
L0041  bl       PVPDataMgr::CheckPVPChallengeRedPoint@M9857
L0042  mov      x0, x19
L0043  bl       PVPDataMgr::CheckPVPLineUpRedPoint@M9859
L0044  ldr      x0, [x22]
L0045  ldr      w8, [x0, #0xe0]
L0046  cbnz     w8, L0048
L0047  bl       ext_0005
L0048  ldr      x0, [x20]
L0049  bl       ext_0006
L0050  cbz      x0, L0080
L0051  adrp     x10, ext_0001
L0052  ldr      x8, [x0]
L0053  ldr      x10, [x10, #0xf18]
L0054  mov      x19, x0
L0055  ldrh     w9, [x8, #0x12e]
L0056  ldr      x1, [x10]
L0057  cbz      x9, L0066
L0058  ldr      x10, [x8, #0xb0]
L0059  add      x10, x10, #8
L0060  ldur     x11, [x10, #-8]
L0061  cmp      x11, x1
L0062  b.eq     L0070
L0063  subs     x9, x9, #1
L0064  add      x10, x10, #0x10
L0065  b.ne     L0060
L0066  mov      w2, #4
L0067  mov      x0, x19
L0068  bl       ext_0007
L0069  b        L0074
L0070  ldr      w9, [x10]
L0071  add      w9, w9, #4
L0072  add      x8, x8, w9, sxtw #4
L0073  add      x0, x8, #0x138
L0074  ldp      x2, x1, [x0]
L0075  mov      x0, x19
L0076  ldp      x19, x30, [sp, #0x20]
L0077  ldp      x21, x20, [sp, #0x10]
L0078  ldr      x22, [sp], #0x30
L0079  br       x2
L0080  bl       ext_0008

; 9857  C4Game.PVPDataMgr::CheckPVPChallengeRedPoint
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  ldrb     w8, [x21, #0xdc3]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0xaf8]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0004
L0014  ldr      x0, [x0, #0x178]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0xdc3]
L0018  adrp     x8, ext_0003
L0019  ldr      x8, [x8, #0xaf8]
L0020  cmp      w19, #1
L0021  b.ne     L0027
L0022  ldr      x0, [x8]
L0023  bl       ext_0005
L0024  cbz      x0, L0118
L0025  mov      w1, #0xeb
L0026  b        L0040
L0027  cmp      w19, #3
L0028  b.eq     L0036
L0029  cmp      w19, #2
L0030  b.ne     L0063
L0031  ldr      x0, [x8]
L0032  bl       ext_0005
L0033  cbz      x0, L0118
L0034  mov      w1, #0xef
L0035  b        L0040
L0036  ldr      x0, [x8]
L0037  bl       ext_0005
L0038  cbz      x0, L0118
L0039  mov      w1, #0xf5
L0040  mov      x2, xzr
L0041  bl       RedNoteMgr::GetRedNoteItem@M19514
L0042  cbz      x0, L0063
L0043  adrp     x8, ext_0004
L0044  ldr      x8, [x8, #0x178]
L0045  mov      x21, x0
L0046  cmp      w19, #1
L0047  b.ne     L0066
L0048  ldr      x0, [x8]
L0049  bl       ext_0005
L0050  cbz      x0, L0118
L0051  mov      w1, #0x6b
L0052  mov      w2, wzr
L0053  mov      x3, xzr
L0054  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0055  tbz      w0, #0, L0112
L0056  ldr      x8, [x20, #0x58]
L0057  cbz      x8, L0061
L0058  ldrb     w8, [x8, #0x11]
L0059  cmp      w8, #2
L0060  b.eq     L0112
L0061  add      x8, x20, #0x38
L0062  b        L0095
L0063  ldp      x19, x30, [sp, #0x10]
L0064  ldp      x21, x20, [sp], #0x20
L0065  ret
L0066  ldr      x0, [x8]
L0067  bl       ext_0005
L0068  cmp      w19, #2
L0069  b.ne     L0083
L0070  cbz      x0, L0118
L0071  mov      w1, #0x319
L0072  mov      w2, wzr
L0073  mov      x3, xzr
L0074  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0075  tbz      w0, #0, L0112
L0076  ldr      x8, [x20, #0x60]
L0077  cbz      x8, L0081
L0078  ldrb     w8, [x8, #0x11]
L0079  cmp      w8, #2
L0080  b.eq     L0112
L0081  add      x8, x20, #0x40
L0082  b        L0095
L0083  cbz      x0, L0118
L0084  mov      w1, #0x324
L0085  mov      w2, wzr
L0086  mov      x3, xzr
L0087  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0088  tbz      w0, #0, L0112
L0089  ldr      x8, [x20, #0x50]
L0090  cbz      x8, L0094
L0091  ldrb     w8, [x8, #0x11]
L0092  cmp      w8, #2
L0093  b.eq     L0112
L0094  add      x8, x20, #0x48
L0095  ldr      x8, [x8]
L0096  cbz      x8, L0112
L0097  adrp     x9, ext_0001
L0098  ldr      x9, [x9]
L0099  ldr      w20, [x8, #0x18]
L0100  ldr      x0, [x9]
L0101  bl       ext_0006
L0102  cbz      x0, L0118
L0103  mov      w1, #0xf
L0104  mov      w2, w19
L0105  bl       PVPConfigMgr::GetPVPParam@M9812
L0106  ucvtf    d1, w20
L0107  fcvt     s1, d1
L0108  fcmp     s0, s1
L0109  cset     w1, gt
L0110  mov      x0, x21
L0111  b        L0114
L0112  mov      x0, x21
L0113  mov      w1, wzr
L0114  ldp      x19, x30, [sp, #0x10]
L0115  mov      x2, xzr
L0116  ldp      x21, x20, [sp], #0x20
L0117  b        RedNoteBaseItem::set_SelfNote@M19475
L0118  bl       ext_0007

; 9863  C4Game.PVPDataMgr::CheckCanStartPVP
L0000  str      d8, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  adrp     x23, ext_0001
L0007  ldrb     w8, [x21, #0xdc8]
L0008  ldr      x23, [x23, #0x170]
L0009  mov      w20, w2
L0010  mov      w19, w1
L0011  mov      x22, x0
L0012  tbnz     w8, #0, L0039
L0013  adrp     x0, ext_0002
L0014  ldr      x0, [x0, #0x190]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0xd8]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0005
L0020  ldr      x0, [x0]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0006
L0023  ldr      x0, [x0, #0x758]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0007
L0026  ldr      x0, [x0, #0x1f8]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0001
L0029  ldr      x0, [x0, #0x178]
L0030  bl       ext_0003
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0x170]
L0033  bl       ext_0003
L0034  adrp     x0, ext_0002
L0035  ldr      x0, [x0, #0x1a0]
L0036  bl       ext_0003
L0037  mov      w8, #1
L0038  strb     w8, [x21, #0xdc8]
L0039  ldr      x0, [x23]
L0040  bl       ext_0008
L0041  mov      x1, xzr
L0042  mov      x21, x0
L0043  bl       ext_0009
L0044  cmp      w20, #3
L0045  b.eq     L0056
L0046  cmp      w20, #2
L0047  b.eq     L0053
L0048  cmp      w20, #1
L0049  b.ne     L0184
L0050  add      x9, x22, #0x38
L0051  add      x8, x22, #0x58
L0052  b        L0058
L0053  add      x9, x22, #0x40
L0054  add      x8, x22, #0x60
L0055  b        L0058
L0056  add      x9, x22, #0x48
L0057  add      x8, x22, #0x50
L0058  ldr      x9, [x9]
L0059  cbz      x9, L0184
L0060  adrp     x25, ext_0005
L0061  ldr      x25, [x25]
L0062  ldr      x23, [x8]
L0063  ldr      w24, [x9, #0x18]
L0064  ldr      x0, [x25]
L0065  bl       ext_0010
L0066  cbz      x0, L0191
L0067  adrp     x22, ext_0004
L0068  ldr      x22, [x22, #0xd8]
L0069  mov      w1, #0xf
L0070  mov      w2, w20
L0071  bl       PVPConfigMgr::GetPVPParam@M9812
L0072  ldr      x0, [x22]
L0073  mov      v8.16b, v0.16b
L0074  bl       ext_0011
L0075  cbz      x0, L0191
L0076  ldr      x22, [x0, #0x48]
L0077  ldr      x0, [x25]
L0078  bl       ext_0010
L0079  cbz      x0, L0191
L0080  mov      w1, #0x10
L0081  mov      w2, w20
L0082  bl       PVPConfigMgr::GetPVPParam@M9812
L0083  cbz      x21, L0191
L0084  ucvtf    d1, w24
L0085  fcvt     s1, d1
L0086  fsub     s1, s8, s1
L0087  fcmp     s1, #0.0
L0088  str      s0, [x21, #0x10]
L0089  b.hi     L0100
L0090  cbz      x22, L0191
L0091  fcvtzs   w8, s0
L0092  fcvtzu   w9, s0
L0093  fcmp     s0, #0.0
L0094  csel     w1, w8, w9, mi
L0095  mov      x0, x22
L0096  mov      x2, xzr
L0097  bl       PlayerData::GetItemCountByItemId@M9472
L0098  cmp      w0, #0
L0099  b.le     L0135
L0100  cbz      x23, L0191
L0101  ldrb     w8, [x23, #0x11]
L0102  cmp      w8, #1
L0103  b.ne     L0118
L0104  adrp     x8, ext_0007
L0105  ldr      x8, [x8, #0x1f8]
L0106  ldr      x0, [x8]
L0107  ldr      w8, [x0, #0xe0]
L0108  cbnz     w8, L0110
L0109  bl       ext_0012
L0110  cmp      w20, #3
L0111  b.ne     L0128
L0112  ldp      x19, x30, [sp, #0x40]
L0113  ldp      x21, x20, [sp, #0x30]
L0114  ldp      x23, x22, [sp, #0x20]
L0115  ldp      x25, x24, [sp, #0x10]
L0116  ldr      d8, [sp], #0x50
L0117  b        PVPDataMgr::CheckMultiTeamPVPSet@M9864
L0118  tbz      w19, #0, L0184
L0119  mov      x0, xzr
L0120  bl       UISys::get_Mgr@M26000
L0121  cbz      x0, L0191
L0122  mov      w8, #0x1792
L0123  movk     w8, #0x141, lsl #16
L0124  add      w1, w8, #0x5b
L0125  mov      x2, xzr
L0126  bl       UIManager::ShowTipMsg@M307
L0127  b        L0184
L0128  and      w0, w19, #1
L0129  ldp      x19, x30, [sp, #0x40]
L0130  ldp      x21, x20, [sp, #0x30]
L0131  ldp      x23, x22, [sp, #0x20]
L0132  ldp      x25, x24, [sp, #0x10]
L0133  ldr      d8, [sp], #0x50
L0134  b        PVPDataMgr::CheckPVPSet@M9865
L0135  adrp     x8, ext_0006
L0136  ldr      x8, [x8, #0x758]
L0137  ldr      x0, [x8]
L0138  bl       ext_0013
L0139  cbz      x0, L0191
L0140  ldr      s0, [x21, #0x10]
L0141  mov      x2, xzr
L0142  fcvtzs   w8, s0
L0143  fcvtzu   w9, s0
L0144  fcmp     s0, #0.0
L0145  csel     w1, w8, w9, mi
L0146  bl       ShopDataMgr::GetQuickBuyItemData@M10758
L0147  cbz      x0, L0184
L0148  ldr      w8, [x0, #0x2c]
L0149  ldr      w9, [x0, #0x14]
L0150  cmp      w8, w9
L0151  b.hs     L0177
L0152  adrp     x19, ext_0002
L0153  adrp     x20, ext_0001
L0154  ldr      x19, [x19, #0x190]
L0155  ldr      x20, [x20, #0x178]
L0156  mov      x0, xzr
L0157  bl       UISys::get_Mgr@M26000
L0158  ldr      x8, [x19]
L0159  mov      x19, x0
L0160  mov      x0, x8
L0161  bl       ext_0008
L0162  ldr      x2, [x20]
L0163  mov      x1, x21
L0164  mov      x3, xzr
L0165  mov      x20, x0
L0166  bl       ext_0014
L0167  cbz      x19, L0191
L0168  adrp     x8, ext_0002
L0169  ldr      x8, [x8, #0x1a0]
L0170  mov      w3, #1
L0171  mov      x0, x19
L0172  mov      x1, x20
L0173  ldr      x4, [x8]
L0174  mov      w2, wzr
L0175  bl       ext_0015
L0176  b        L0184
L0177  tbz      w19, #0, L0184
L0178  mov      x0, xzr
L0179  bl       UISys::get_Mgr@M26000
L0180  cbz      x0, L0191
L0181  mov      w1, #0x1792
L0182  movk     w1, #0x141, lsl #16
L0183  b        L0125
L0184  ldp      x19, x30, [sp, #0x40]
L0185  ldp      x21, x20, [sp, #0x30]
L0186  ldp      x23, x22, [sp, #0x20]
L0187  ldp      x25, x24, [sp, #0x10]
L0188  mov      w0, wzr
L0189  ldr      d8, [sp], #0x50
L0190  ret
L0191  bl       ext_0016

; 9865  C4Game.PVPDataMgr::CheckPVPSet
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  adrp     x20, ext_0001
L0007  ldrb     w8, [x21, #0xdca]
L0008  ldr      x20, [x20, #0xf28]
L0009  mov      w19, w0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_0002
L0012  ldr      x0, [x0, #0xd8]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0004
L0015  ldr      x0, [x0]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0xf28]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #0x458]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0006
L0024  ldr      x0, [x0, #0xa80]
L0025  bl       ext_0003
L0026  adrp     x0, ext_0006
L0027  ldr      x0, [x0, #0xa88]
L0028  bl       ext_0003
L0029  mov      w8, #1
L0030  strb     w8, [x21, #0xdca]
L0031  ldr      x0, [x20]
L0032  bl       ext_0007
L0033  cbz      x0, L0152
L0034  ldr      x24, [x0, #0x20]
L0035  ldr      x0, [x20]
L0036  bl       ext_0007
L0037  cbz      x0, L0152
L0038  cbz      x24, L0152
L0039  ldr      w8, [x24, #0x18]
L0040  ldr      x20, [x0, #0x18]
L0041  cmp      w8, #0
L0042  b.gt     L0047
L0043  cbz      x20, L0152
L0044  ldr      w8, [x20, #0x18]
L0045  cmp      w8, #0
L0046  b.le     L0128
L0047  adrp     x21, ext_0004
L0048  ldr      x21, [x21]
L0049  ldr      x0, [x21]
L0050  bl       ext_0008
L0051  cbz      x0, L0152
L0052  bl       PVPConfigMgr::GetGongFaSlotUnlockCnt@M9814
L0053  ldr      x8, [x21]
L0054  mov      w21, w0
L0055  mov      x0, x8
L0056  bl       ext_0008
L0057  cbz      x0, L0152
L0058  bl       PVPConfigMgr::GetHeroSlotUnlockCnt@M9818
L0059  cbz      x20, L0152
L0060  ldr      w8, [x20, #0x18]
L0061  cmp      w8, w0
L0062  b.lt     L0070
L0063  adrp     x8, ext_0005
L0064  ldr      x8, [x8, #0x458]
L0065  mov      x0, x20
L0066  mov      w1, wzr
L0067  ldr      x2, [x8]
L0068  bl       ext_0009
L0069  tbz      w0, #0, L0086
L0070  tbz      w19, #0, L0079
L0071  mov      x0, xzr
L0072  bl       UISys::get_Mgr@M26000
L0073  cbz      x0, L0152
L0074  mov      w8, #0x1781
L0075  movk     w8, #0x141, lsl #16
L0076  add      w1, w8, #0xf
L0077  mov      x2, xzr
L0078  bl       UIManager::ShowTipMsg@M307
L0079  mov      w0, wzr
L0080  ldp      x19, x30, [sp, #0x40]
L0081  ldp      x21, x20, [sp, #0x30]
L0082  ldp      x23, x22, [sp, #0x20]
L0083  ldp      x25, x24, [sp, #0x10]
L0084  ldr      x26, [sp], #0x50
L0085  ret
L0086  ldr      w8, [x20, #0x18]
L0087  cmp      w8, #6
L0088  b.ge     L0136
L0089  adrp     x8, ext_0002
L0090  ldr      x8, [x8, #0xd8]
L0091  ldr      x0, [x8]
L0092  bl       ext_0010
L0093  cbz      x0, L0152
L0094  ldr      w8, [x20, #0x18]
L0095  cmp      w8, #1
L0096  b.lt     L0117
L0097  ldr      x25, [x0, #0x48]
L0098  cbz      x25, L0152
L0099  adrp     x26, ext_0006
L0100  ldr      x26, [x26, #0xa88]
L0101  mov      w22, wzr
L0102  ldr      x2, [x26]
L0103  ldr      x23, [x25, #0x200]
L0104  mov      x0, x20
L0105  mov      w1, w22
L0106  bl       ext_0011
L0107  cbz      x23, L0152
L0108  mov      w1, w0
L0109  mov      x0, x23
L0110  mov      x2, xzr
L0111  bl       HeroDataMgr::GetHeroEntryByHeroNo@M18904
L0112  cbz      x0, L0144
L0113  ldr      w8, [x20, #0x18]
L0114  add      w22, w22, #1
L0115  cmp      w22, w8
L0116  b.lt     L0102
L0117  ldr      w8, [x24, #0x18]
L0118  cmp      w21, w8
L0119  cset     w0, le
L0120  b.le     L0080
L0121  tbz      w19, #0, L0080
L0122  mov      x0, xzr
L0123  bl       UISys::get_Mgr@M26000
L0124  cbz      x0, L0152
L0125  mov      w1, #0x1781
L0126  movk     w1, #0x141, lsl #16
L0127  b        L0077
L0128  tbz      w19, #0, L0079
L0129  mov      x0, xzr
L0130  bl       UISys::get_Mgr@M26000
L0131  cbz      x0, L0152
L0132  mov      w8, #0x1781
L0133  movk     w8, #0x141, lsl #16
L0134  add      w1, w8, #0x6f
L0135  b        L0077
L0136  tbz      w19, #0, L0079
L0137  mov      x0, xzr
L0138  bl       UISys::get_Mgr@M26000
L0139  cbz      x0, L0152
L0140  mov      w8, #0x1781
L0141  movk     w8, #0x141, lsl #16
L0142  orr      w1, w8, #0x10
L0143  b        L0077
L0144  tbz      w19, #0, L0079
L0145  mov      x0, xzr
L0146  bl       UISys::get_Mgr@M26000
L0147  cbz      x0, L0152
L0148  mov      w8, #0x1781
L0149  movk     w8, #0x141, lsl #16
L0150  add      w1, w8, #0x89
L0151  b        L0077
L0152  bl       ext_0012
