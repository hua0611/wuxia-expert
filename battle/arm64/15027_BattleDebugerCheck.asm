; 101092  BattleDebugerCheck::CheckBattleSync(battle1, battle2)
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0x8b3]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0037
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xbb0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xbb8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00018
L0021  ldr      x0, [x0, #0xbf0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00018
L0024  ldr      x0, [x0, #0xb58]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00137
L0027  ldr      x0, [x0, #0x148]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00191
L0030  ldr      x0, [x0, #0xbc0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00191
L0033  ldr      x0, [x0, #0xbc8]
L0034  bl       ext_00002
L0035  mov      w8, #1
L0036  strb     w8, [x21, #0x8b3]
L0037  cbz      x19, L0272
L0038  ldr      x8, [x19, #0x10]
L0039  cbz      x8, L0272
L0040  cbz      x20, L0272
L0041  ldr      x9, [x20, #0x10]
L0042  cbz      x9, L0272
L0043  adrp     x26, ext_00191
L0044  ldr      x26, [x26, #0xbb8]
L0045  ldr      x21, [x8, #0x70]
L0046  ldr      x22, [x9, #0x70]
L0047  ldr      x0, [x26]
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0051
L0050  bl       ext_00016
L0051  adrp     x27, ext_00018
L0052  adrp     x25, ext_00137
L0053  adrp     x24, ext_00023
L0054  ldr      x27, [x27, #0xb58]
L0055  ldr      x25, [x25, #0x148]
L0056  ldr      x24, [x24, #0x498]
L0057  mov      x0, x21
L0058  mov      x1, x22
L0059  bl       BattleDebugerCheck::CheckBulletMgr
L0060  cbz      w0, L0116
L0061  mov      w21, w0
L0062  ldr      x0, [x27]
L0063  adrp     x22, ext_00191
L0064  ldr      x22, [x22, #0xbb0]
L0065  mov      w1, #2
L0066  bl       ext_00007
L0067  mov      x20, x0
L0068  ldr      x0, [x22]
L0069  add      x1, sp, #0xc
L0070  str      w21, [sp, #0xc]
L0071  bl       ext_00040
L0072  cbz      x20, L0272
L0073  mov      x22, x0
L0074  cbz      x0, L0080
L0075  ldr      x8, [x20]
L0076  mov      x0, x22
L0077  ldr      x1, [x8, #0x40]
L0078  bl       ext_00019
L0079  cbz      x0, L0274
L0080  ldr      w8, [x20, #0x18]
L0081  cbz      w8, L0273
L0082  str      x22, [x20, #0x20]
L0083  ldr      x8, [x19, #0x10]
L0084  cbz      x8, L0272
L0085  ldr      x8, [x8, #0x28]
L0086  cbz      x8, L0272
L0087  ldr      x8, [x8, #0x18]
L0088  cbz      x8, L0272
L0089  ldr      w8, [x8, #0x1c]
L0090  ldr      x0, [x25]
L0091  add      x1, sp, #8
L0092  str      w8, [sp, #8]
L0093  bl       ext_00040
L0094  mov      x19, x0
L0095  cbz      x0, L0101
L0096  ldr      x8, [x20]
L0097  mov      x0, x19
L0098  ldr      x1, [x8, #0x40]
L0099  bl       ext_00019
L0100  cbz      x0, L0274
L0101  ldr      w8, [x20, #0x18]
L0102  cmp      w8, #1
L0103  b.ls     L0273
L0104  str      x19, [x20, #0x28]
L0105  ldr      x0, [x24]
L0106  adrp     x19, ext_00191
L0107  ldr      w8, [x0, #0xe0]
L0108  ldr      x19, [x19, #0xbc8]
L0109  cbnz     w8, L0111
L0110  bl       ext_00016
L0111  ldr      x0, [x19]
L0112  mov      x1, x20
L0113  mov      x2, xzr
L0114  bl       ext_00262
L0115  b        L0264
L0116  ldr      x9, [x19, #0x10]
L0117  cbz      x9, L0272
L0118  ldr      x8, [x20, #0x10]
L0119  cbz      x8, L0272
L0120  ldr      x22, [x9, #0x38]
L0121  cbz      x22, L0272
L0122  ldr      x21, [x8, #0x38]
L0123  mov      x0, x22
L0124  mov      x1, xzr
L0125  bl       PlayerManager::GetPlayerCnt
L0126  cbz      x21, L0272
L0127  mov      w23, w0
L0128  mov      x0, x21
L0129  mov      x1, xzr
L0130  bl       PlayerManager::GetPlayerCnt
L0131  cmp      w23, w0
L0132  b.ne     L0187
L0133  mov      x0, x22
L0134  mov      x1, xzr
L0135  bl       PlayerManager::GetPlayerCnt
L0136  cmp      w0, #1
L0137  b.lt     L0168
L0138  mov      w23, wzr
L0139  mov      x0, x22
L0140  mov      w1, w23
L0141  mov      x2, xzr
L0142  bl       PlayerManager::GetPlayerByIdx
L0143  mov      x24, x0
L0144  mov      x0, x21
L0145  mov      w1, w23
L0146  mov      x2, xzr
L0147  bl       PlayerManager::GetPlayerByIdx
L0148  ldr      x8, [x26]
L0149  mov      x25, x0
L0150  ldr      w9, [x8, #0xe0]
L0151  cbnz     w9, L0154
L0152  mov      x0, x8
L0153  bl       ext_00016
L0154  mov      x0, x24
L0155  mov      x1, x25
L0156  bl       BattleDebugerCheck::CheckPlayerMatch
L0157  cbz      x24, L0272
L0158  cbz      x25, L0272
L0159  ldr      x0, [x24, #0xc8]
L0160  ldr      x1, [x25, #0xc8]
L0161  bl       BattleDebugerCheck::CheckPlayerTaskData
L0162  mov      x0, x22
L0163  mov      x1, xzr
L0164  add      w23, w23, #1
L0165  bl       PlayerManager::GetPlayerCnt
L0166  cmp      w23, w0
L0167  b.lt     L0139
L0168  ldr      x8, [x19, #0x10]
L0169  cbz      x8, L0272
L0170  ldr      x9, [x20, #0x10]
L0171  cbz      x9, L0272
L0172  ldr      x0, [x26]
L0173  ldr      x19, [x8, #0x40]
L0174  ldr      x20, [x9, #0x40]
L0175  ldr      w8, [x0, #0xe0]
L0176  cbnz     w8, L0178
L0177  bl       ext_00016
L0178  mov      x0, x19
L0179  mov      x1, x20
L0180  ldp      x19, x30, [sp, #0x50]
L0181  ldp      x21, x20, [sp, #0x40]
L0182  ldp      x23, x22, [sp, #0x30]
L0183  ldp      x25, x24, [sp, #0x20]
L0184  ldp      x27, x26, [sp, #0x10]
L0185  add      sp, sp, #0x60
L0186  b        BattleDebugerCheck::CheckActorMgr
L0187  ldr      x0, [x27]
L0188  adrp     x23, ext_00018
L0189  ldr      x23, [x23, #0xbf0]
L0190  mov      w1, #3
L0191  bl       ext_00007
L0192  mov      x20, x0
L0193  mov      x0, x22
L0194  mov      x1, xzr
L0195  bl       PlayerManager::GetPlayerCnt
L0196  ldr      x8, [x23]
L0197  str      w0, [sp, #0xc]
L0198  add      x1, sp, #0xc
L0199  mov      x0, x8
L0200  bl       ext_00040
L0201  cbz      x20, L0272
L0202  mov      x22, x0
L0203  cbz      x0, L0209
L0204  ldr      x8, [x20]
L0205  mov      x0, x22
L0206  ldr      x1, [x8, #0x40]
L0207  bl       ext_00019
L0208  cbz      x0, L0274
L0209  ldr      w8, [x20, #0x18]
L0210  cbz      w8, L0273
L0211  mov      x0, x21
L0212  mov      x1, xzr
L0213  str      x22, [x20, #0x20]
L0214  bl       PlayerManager::GetPlayerCnt
L0215  ldr      x8, [x23]
L0216  str      w0, [sp, #8]
L0217  add      x1, sp, #8
L0218  mov      x0, x8
L0219  bl       ext_00040
L0220  mov      x21, x0
L0221  cbz      x0, L0227
L0222  ldr      x8, [x20]
L0223  mov      x0, x21
L0224  ldr      x1, [x8, #0x40]
L0225  bl       ext_00019
L0226  cbz      x0, L0274
L0227  ldr      w8, [x20, #0x18]
L0228  cmp      w8, #1
L0229  b.ls     L0273
L0230  str      x21, [x20, #0x28]
L0231  ldr      x8, [x19, #0x10]
L0232  cbz      x8, L0272
L0233  ldr      x8, [x8, #0x28]
L0234  cbz      x8, L0272
L0235  ldr      x8, [x8, #0x18]
L0236  cbz      x8, L0272
L0237  ldr      w8, [x8, #0x1c]
L0238  ldr      x0, [x25]
L0239  add      x1, sp, #4
L0240  str      w8, [sp, #4]
L0241  bl       ext_00040
L0242  mov      x19, x0
L0243  cbz      x0, L0249
L0244  ldr      x8, [x20]
L0245  mov      x0, x19
L0246  ldr      x1, [x8, #0x40]
L0247  bl       ext_00019
L0248  cbz      x0, L0274
L0249  ldr      w8, [x20, #0x18]
L0250  cmp      w8, #2
L0251  b.ls     L0273
L0252  str      x19, [x20, #0x30]
L0253  ldr      x0, [x24]
L0254  adrp     x19, ext_00191
L0255  ldr      w8, [x0, #0xe0]
L0256  ldr      x19, [x19, #0xbc0]
L0257  cbnz     w8, L0259
L0258  bl       ext_00016
L0259  ldr      x0, [x19]
L0260  mov      x1, x20
L0261  mov      x2, xzr
L0262  bl       ext_00315
L0263  mov      w21, #0xc
L0264  mov      w0, w21
L0265  ldp      x19, x30, [sp, #0x50]
L0266  ldp      x21, x20, [sp, #0x40]
L0267  ldp      x23, x22, [sp, #0x30]
L0268  ldp      x25, x24, [sp, #0x20]
L0269  ldp      x27, x26, [sp, #0x10]
L0270  add      sp, sp, #0x60
L0271  ret
L0272  bl       ext_00011
L0273  bl       ext_00012
L0274  bl       ext_00020
L0275  mov      x1, xzr
L0276  bl       ext_00021

; 101093  BattleDebugerCheck::CheckPlayerMatch(player1, player2)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x0, L0062
L0003  mov      x19, x1
L0004  cbz      x1, L0062
L0005  ldr      x8, [x0, #0x18]
L0006  ldr      x9, [x19, #0x18]
L0007  mov      x20, x0
L0008  cmp      x8, x9
L0009  b.ne     L0056
L0010  ldr      w8, [x20, #0x24]
L0011  ldr      w9, [x19, #0x24]
L0012  cmp      w8, w9
L0013  b.ne     L0056
L0014  mov      x0, x20
L0015  mov      x1, xzr
L0016  bl       BattlePlayer::get_Context
L0017  cbz      x0, L0062
L0018  ldr      x8, [x0, #0x78]
L0019  cbz      x8, L0062
L0020  ldr      x8, [x8, #0x88]
L0021  cbz      x8, L0062
L0022  ldr      w21, [x8, #0x14]
L0023  mov      x0, x19
L0024  mov      x1, xzr
L0025  bl       BattlePlayer::get_Context
L0026  cbz      x0, L0062
L0027  ldr      x8, [x0, #0x78]
L0028  cbz      x8, L0062
L0029  ldr      x8, [x8, #0x88]
L0030  cbz      x8, L0062
L0031  ldr      w8, [x8, #0x14]
L0032  cmp      w21, w8
L0033  b.ne     L0060
L0034  mov      x0, x20
L0035  mov      x1, xzr
L0036  bl       BattlePlayer::get_Context
L0037  cbz      x0, L0062
L0038  ldr      x8, [x0, #0x78]
L0039  cbz      x8, L0062
L0040  ldr      x8, [x8, #0x88]
L0041  cbz      x8, L0062
L0042  ldr      w20, [x8, #0x10]
L0043  mov      x0, x19
L0044  mov      x1, xzr
L0045  bl       BattlePlayer::get_Context
L0046  cbz      x0, L0062
L0047  ldr      x8, [x0, #0x78]
L0048  cbz      x8, L0062
L0049  ldr      x8, [x8, #0x88]
L0050  cbz      x8, L0062
L0051  ldr      w8, [x8, #0x10]
L0052  cmp      w20, w8
L0053  mov      w8, #0x29
L0054  csel     w0, wzr, w8, eq
L0055  b        L0057
L0056  mov      w0, #0xe
L0057  ldp      x19, x30, [sp, #0x10]
L0058  ldp      x21, x20, [sp], #0x20
L0059  ret
L0060  mov      w0, #0x2a
L0061  b        L0057
L0062  bl       ext_00011

; 101094  BattleDebugerCheck::CheckPlayerTaskData(taskData1, taskData2)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0016
L0002  cbz      x1, L0016
L0003  ldr      w8, [x0, #0x10]
L0004  ldr      w9, [x1, #0x10]
L0005  cmp      w8, w9
L0006  b.ne     L0013
L0007  ldr      w8, [x0, #0x14]
L0008  ldr      w9, [x1, #0x14]
L0009  cmp      w8, w9
L0010  mov      w8, #0x16
L0011  csel     w0, wzr, w8, eq
L0012  b        L0014
L0013  mov      w0, #0x15
L0014  ldr      x30, [sp], #0x10
L0015  ret
L0016  bl       ext_00011

; 101095  BattleDebugerCheck::CheckBulletMgr(mgr1, mgr2)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0x8b4]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0059
L0012  adrp     x0, ext_00018
L0013  ldr      x0, [x0, #0xb50]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0x498]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xbb0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0xbb8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00018
L0025  ldr      x0, [x0, #0xbf0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00191
L0028  ldr      x0, [x0, #0xb70]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00191
L0031  ldr      x0, [x0, #0xb78]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00018
L0034  ldr      x0, [x0, #0xb58]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00137
L0037  ldr      x0, [x0, #0x148]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00191
L0040  ldr      x0, [x0, #0xbd0]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00191
L0043  ldr      x0, [x0, #0xbd8]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00191
L0046  ldr      x0, [x0, #0xbe0]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00191
L0049  ldr      x0, [x0, #0xbe8]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00191
L0052  ldr      x0, [x0, #0xbf0]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00003
L0055  ldr      x0, [x0, #0x6d0]
L0056  bl       ext_00002
L0057  mov      w8, #1
L0058  strb     w8, [x21, #0x8b4]
L0059  cbz      x20, L0444
L0060  cbz      x19, L0444
L0061  ldr      x20, [x20, #0x18]
L0062  cbz      x20, L0444
L0063  ldr      x19, [x19, #0x18]
L0064  cbz      x19, L0444
L0065  adrp     x29, ext_00018
L0066  ldr      x29, [x29, #0xb58]
L0067  ldr      w8, [x20, #0x18]
L0068  ldr      w9, [x19, #0x18]
L0069  adrp     x28, ext_00191
L0070  adrp     x25, ext_00023
L0071  adrp     x26, ext_00191
L0072  adrp     x27, ext_00191
L0073  ldr      x28, [x28, #0xbb0]
L0074  ldr      x25, [x25, #0x498]
L0075  ldr      x26, [x26, #0xbb8]
L0076  ldr      x27, [x27, #0xb78]
L0077  cmp      w8, w9
L0078  b.ne     L0107
L0079  cmp      w8, #1
L0080  b.lt     L0105
L0081  mov      w23, wzr
L0082  ldr      x2, [x27]
L0083  mov      x0, x20
L0084  mov      w1, w23
L0085  bl       ext_00039
L0086  ldr      x2, [x27]
L0087  mov      x24, x0
L0088  mov      x0, x19
L0089  mov      w1, w23
L0090  bl       ext_00039
L0091  ldr      x8, [x26]
L0092  mov      x22, x0
L0093  ldr      w9, [x8, #0xe0]
L0094  cbnz     w9, L0097
L0095  mov      x0, x8
L0096  bl       ext_00016
L0097  mov      x0, x24
L0098  mov      x1, x22
L0099  bl       BattleDebugerCheck::CheckBullet
L0100  cbnz     w0, L0373
L0101  ldr      w8, [x20, #0x18]
L0102  add      w23, w23, #1
L0103  cmp      w23, w8
L0104  b.lt     L0082
L0105  mov      w21, wzr
L0106  b        L0435
L0107  ldr      x0, [x29]
L0108  adrp     x23, ext_00018
L0109  ldr      x23, [x23, #0xbf0]
L0110  mov      w1, #3
L0111  bl       ext_00007
L0112  mov      x21, x0
L0113  ldr      w8, [x20, #0x18]
L0114  ldr      x0, [x23]
L0115  add      x1, sp, #0xc
L0116  str      w8, [sp, #0xc]
L0117  bl       ext_00040
L0118  cbz      x21, L0444
L0119  mov      x22, x0
L0120  cbz      x0, L0126
L0121  ldr      x8, [x21]
L0122  mov      x0, x22
L0123  ldr      x1, [x8, #0x40]
L0124  bl       ext_00019
L0125  cbz      x0, L0446
L0126  ldr      w8, [x21, #0x18]
L0127  cbz      w8, L0445
L0128  str      x22, [x21, #0x20]
L0129  ldr      w8, [x19, #0x18]
L0130  ldr      x0, [x23]
L0131  add      x1, sp, #8
L0132  str      w8, [sp, #8]
L0133  bl       ext_00040
L0134  mov      x22, x0
L0135  cbz      x0, L0141
L0136  ldr      x8, [x21]
L0137  mov      x0, x22
L0138  ldr      x1, [x8, #0x40]
L0139  bl       ext_00019
L0140  cbz      x0, L0446
L0141  ldr      w8, [x21, #0x18]
L0142  cmp      w8, #1
L0143  b.ls     L0445
L0144  str      x22, [x21, #0x28]
L0145  ldr      x0, [x28]
L0146  mov      w8, #0x10
L0147  add      x1, sp, #4
L0148  str      w8, [sp, #4]
L0149  bl       ext_00040
L0150  mov      x22, x0
L0151  cbz      x0, L0157
L0152  ldr      x8, [x21]
L0153  mov      x0, x22
L0154  ldr      x1, [x8, #0x40]
L0155  bl       ext_00019
L0156  cbz      x0, L0446
L0157  ldr      w8, [x21, #0x18]
L0158  cmp      w8, #2
L0159  b.ls     L0445
L0160  str      x22, [x21, #0x30]
L0161  ldr      x0, [x25]
L0162  adrp     x22, ext_00191
L0163  ldr      w8, [x0, #0xe0]
L0164  ldr      x22, [x22, #0xbf0]
L0165  cbnz     w8, L0167
L0166  bl       ext_00016
L0167  ldr      x0, [x22]
L0168  mov      x1, x21
L0169  mov      x2, xzr
L0170  bl       ext_00262
L0171  ldr      x0, [x26]
L0172  ldr      w8, [x0, #0xe0]
L0173  cbnz     w8, L0176
L0174  bl       ext_00016
L0175  ldr      x0, [x26]
L0176  ldr      x8, [x0, #0xb8]
L0177  ldr      x21, [x8]
L0178  cbz      x21, L0444
L0179  mov      x0, x21
L0180  mov      x1, xzr
L0181  bl       ext_00439
L0182  mov      w2, w0
L0183  mov      x0, x21
L0184  mov      w1, wzr
L0185  mov      x3, xzr
L0186  bl       ext_00440
L0187  ldr      x8, [x26]
L0188  ldr      x8, [x8, #0xb8]
L0189  ldr      x0, [x8]
L0190  cbz      x0, L0444
L0191  adrp     x8, ext_00191
L0192  ldr      x8, [x8, #0xbe8]
L0193  adrp     x24, ext_00137
L0194  adrp     x28, ext_00191
L0195  ldr      x24, [x24, #0x148]
L0196  ldr      x28, [x28, #0xbd0]
L0197  ldr      x1, [x8]
L0198  adrp     x29, ext_00003
L0199  adrp     x23, ext_00018
L0200  ldr      x29, [x29, #0x6d0]
L0201  ldr      x23, [x23, #0xb50]
L0202  mov      x2, xzr
L0203  bl       ext_00441
L0204  mov      w21, wzr
L0205  ldr      x0, [x26]
L0206  ldr      w25, [x20, #0x18]
L0207  ldr      w8, [x0, #0xe0]
L0208  cbnz     w8, L0211
L0209  bl       ext_00016
L0210  ldr      x0, [x26]
L0211  ldr      x8, [x0, #0xb8]
L0212  cmp      w21, w25
L0213  ldr      x22, [x8]
L0214  b.ge     L0233
L0215  ldr      x2, [x27]
L0216  mov      x0, x20
L0217  mov      w1, w21
L0218  bl       ext_00039
L0219  cbz      x0, L0444
L0220  ldr      w8, [x0, #0x4c]
L0221  ldr      x0, [x24]
L0222  add      x1, sp, #0xc
L0223  str      w8, [sp, #0xc]
L0224  bl       ext_00040
L0225  cbz      x22, L0444
L0226  ldr      x1, [x28]
L0227  mov      x2, x0
L0228  mov      x0, x22
L0229  mov      x3, xzr
L0230  bl       ext_00442
L0231  add      w21, w21, #1
L0232  b        L0205
L0233  cbz      x22, L0444
L0234  ldr      x1, [x29]
L0235  mov      x0, x22
L0236  mov      x2, xzr
L0237  bl       ext_00441
L0238  ldr      x8, [x26]
L0239  ldr      x8, [x8, #0xb8]
L0240  ldr      x0, [x8]
L0241  cbz      x0, L0444
L0242  ldr      x8, [x0]
L0243  ldp      x9, x1, [x8, #0x168]
L0244  blr      x9
L0245  ldr      x21, [x23]
L0246  mov      x20, x0
L0247  ldr      x8, [x21, #0x38]
L0248  cbnz     x8, L0252
L0249  mov      x0, x21
L0250  bl       ext_00068
L0251  ldr      x8, [x21, #0x38]
L0252  ldr      x0, [x8, #0x10]
L0253  ldrb     w8, [x0, #0x135]
L0254  tbnz     w8, #0, L0256
L0255  bl       ext_00069
L0256  ldr      w8, [x0, #0xe0]
L0257  cbnz     w8, L0259
L0258  bl       ext_00016
L0259  ldr      x8, [x21, #0x38]
L0260  ldr      x0, [x8, #0x10]
L0261  ldrb     w8, [x0, #0x135]
L0262  tbnz     w8, #0, L0264
L0263  bl       ext_00069
L0264  adrp     x8, ext_00023
L0265  ldr      x8, [x8, #0x498]
L0266  ldr      x9, [x0, #0xb8]
L0267  ldr      x8, [x8]
L0268  ldr      x21, [x9]
L0269  ldr      w10, [x8, #0xe0]
L0270  cbnz     w10, L0273
L0271  mov      x0, x8
L0272  bl       ext_00016
L0273  mov      x0, x20
L0274  mov      x1, x21
L0275  mov      x2, xzr
L0276  bl       ext_00262
L0277  ldr      x8, [x26]
L0278  ldr      x8, [x8, #0xb8]
L0279  ldr      x20, [x8]
L0280  cbz      x20, L0444
L0281  mov      x0, x20
L0282  mov      x1, xzr
L0283  bl       ext_00439
L0284  mov      w2, w0
L0285  mov      x0, x20
L0286  mov      w1, wzr
L0287  mov      x3, xzr
L0288  bl       ext_00440
L0289  ldr      x8, [x26]
L0290  ldr      x8, [x8, #0xb8]
L0291  ldr      x0, [x8]
L0292  cbz      x0, L0444
L0293  adrp     x8, ext_00191
L0294  ldr      x8, [x8, #0xbd8]
L0295  mov      x2, xzr
L0296  ldr      x1, [x8]
L0297  bl       ext_00441
L0298  mov      w20, wzr
L0299  ldr      x0, [x26]
L0300  ldr      w22, [x19, #0x18]
L0301  ldr      w8, [x0, #0xe0]
L0302  cbnz     w8, L0305
L0303  bl       ext_00016
L0304  ldr      x0, [x26]
L0305  ldr      x8, [x0, #0xb8]
L0306  cmp      w20, w22
L0307  ldr      x21, [x8]
L0308  b.ge     L0327
L0309  ldr      x2, [x27]
L0310  mov      x0, x19
L0311  mov      w1, w20
L0312  bl       ext_00039
L0313  cbz      x0, L0444
L0314  ldr      w8, [x0, #0x4c]
L0315  ldr      x0, [x24]
L0316  add      x1, sp, #0xc
L0317  str      w8, [sp, #0xc]
L0318  bl       ext_00040
L0319  cbz      x21, L0444
L0320  ldr      x1, [x28]
L0321  mov      x2, x0
L0322  mov      x0, x21
L0323  mov      x3, xzr
L0324  bl       ext_00442
L0325  add      w20, w20, #1
L0326  b        L0299
L0327  cbz      x21, L0444
L0328  ldr      x1, [x29]
L0329  mov      x0, x21
L0330  mov      x2, xzr
L0331  bl       ext_00441
L0332  ldr      x8, [x26]
L0333  adrp     x21, ext_00023
L0334  ldr      x8, [x8, #0xb8]
L0335  ldr      x0, [x8]
L0336  ldr      x21, [x21, #0x498]
L0337  cbz      x0, L0444
L0338  ldr      x8, [x0]
L0339  ldp      x9, x1, [x8, #0x168]
L0340  blr      x9
L0341  ldr      x20, [x23]
L0342  mov      x19, x0
L0343  ldr      x8, [x20, #0x38]
L0344  cbnz     x8, L0348
L0345  mov      x0, x20
L0346  bl       ext_00068
L0347  ldr      x8, [x20, #0x38]
L0348  ldr      x0, [x8, #0x10]
L0349  ldrb     w8, [x0, #0x135]
L0350  tbnz     w8, #0, L0352
L0351  bl       ext_00069
L0352  ldr      w8, [x0, #0xe0]
L0353  cbnz     w8, L0355
L0354  bl       ext_00016
L0355  ldr      x8, [x20, #0x38]
L0356  ldr      x0, [x8, #0x10]
L0357  ldrb     w8, [x0, #0x135]
L0358  tbnz     w8, #0, L0360
L0359  bl       ext_00069
L0360  ldr      x8, [x21]
L0361  ldr      x9, [x0, #0xb8]
L0362  ldr      w10, [x8, #0xe0]
L0363  ldr      x20, [x9]
L0364  cbnz     w10, L0367
L0365  mov      x0, x8
L0366  bl       ext_00016
L0367  mov      x0, x19
L0368  mov      x1, x20
L0369  mov      x2, xzr
L0370  bl       ext_00262
L0371  mov      w21, #0x10
L0372  b        L0435
L0373  mov      w21, w0
L0374  ldr      x0, [x29]
L0375  mov      w1, #3
L0376  bl       ext_00007
L0377  cbz      x24, L0444
L0378  ldr      x8, [x24]
L0379  mov      x19, x0
L0380  mov      x0, x24
L0381  ldp      x9, x1, [x8, #0x188]
L0382  blr      x9
L0383  cbz      x19, L0444
L0384  mov      x20, x0
L0385  cbz      x0, L0391
L0386  ldr      x8, [x19]
L0387  mov      x0, x20
L0388  ldr      x1, [x8, #0x40]
L0389  bl       ext_00019
L0390  cbz      x0, L0446
L0391  ldr      w8, [x19, #0x18]
L0392  cbz      w8, L0445
L0393  str      x20, [x19, #0x20]
L0394  cbz      x22, L0444
L0395  ldr      x8, [x22]
L0396  mov      x0, x22
L0397  ldp      x9, x1, [x8, #0x188]
L0398  blr      x9
L0399  mov      x20, x0
L0400  cbz      x0, L0406
L0401  ldr      x8, [x19]
L0402  mov      x0, x20
L0403  ldr      x1, [x8, #0x40]
L0404  bl       ext_00019
L0405  cbz      x0, L0446
L0406  ldr      w8, [x19, #0x18]
L0407  cmp      w8, #1
L0408  b.ls     L0445
L0409  str      x20, [x19, #0x28]
L0410  ldr      x0, [x28]
L0411  add      x1, sp, #0xc
L0412  str      w21, [sp, #0xc]
L0413  bl       ext_00040
L0414  mov      x20, x0
L0415  cbz      x0, L0421
L0416  ldr      x8, [x19]
L0417  mov      x0, x20
L0418  ldr      x1, [x8, #0x40]
L0419  bl       ext_00019
L0420  cbz      x0, L0446
L0421  ldr      w8, [x19, #0x18]
L0422  cmp      w8, #2
L0423  b.ls     L0445
L0424  str      x20, [x19, #0x30]
L0425  ldr      x0, [x25]
L0426  ldr      w8, [x0, #0xe0]
L0427  cbnz     w8, L0429
L0428  bl       ext_00016
L0429  adrp     x8, ext_00191
L0430  ldr      x8, [x8, #0xbe0]
L0431  mov      x1, x19
L0432  mov      x2, xzr
L0433  ldr      x0, [x8]
L0434  bl       ext_00262
L0435  mov      w0, w21
L0436  ldp      x29, x30, [sp, #0x60]
L0437  ldp      x20, x19, [sp, #0x50]
L0438  ldp      x22, x21, [sp, #0x40]
L0439  ldp      x24, x23, [sp, #0x30]
L0440  ldp      x26, x25, [sp, #0x20]
L0441  ldp      x28, x27, [sp, #0x10]
L0442  add      sp, sp, #0x70
L0443  ret
L0444  bl       ext_00011
L0445  bl       ext_00012
L0446  bl       ext_00020
L0447  mov      x1, xzr
L0448  bl       ext_00021

; 101096  BattleDebugerCheck::CheckActorMgr(mgr1, mgr2)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x8b5]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xbb8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xcb0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xcb8]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0x8b5]
L0020  cbz      x19, L0078
L0021  cbz      x20, L0078
L0022  ldr      x19, [x19, #0x20]
L0023  cbz      x19, L0078
L0024  ldr      x20, [x20, #0x20]
L0025  cbz      x20, L0078
L0026  ldr      w8, [x19, #0x18]
L0027  ldr      w9, [x20, #0x18]
L0028  cmp      w8, w9
L0029  b.ne     L0072
L0030  cmp      w8, #1
L0031  b.lt     L0070
L0032  adrp     x24, ext_00001
L0033  adrp     x25, ext_00191
L0034  ldr      x24, [x24, #0xcb8]
L0035  ldr      x25, [x25, #0xbb8]
L0036  mov      w21, wzr
L0037  ldr      x2, [x24]
L0038  mov      x0, x19
L0039  mov      w1, w21
L0040  bl       ext_00039
L0041  ldr      x2, [x24]
L0042  mov      x22, x0
L0043  mov      x0, x20
L0044  mov      w1, w21
L0045  bl       ext_00039
L0046  ldr      x8, [x25]
L0047  mov      x23, x0
L0048  ldr      w9, [x8, #0xe0]
L0049  cbnz     w9, L0052
L0050  mov      x0, x8
L0051  bl       ext_00016
L0052  mov      x0, x22
L0053  mov      x1, x23
L0054  bl       BattleDebugerCheck::CheckActor
L0055  cbnz     w0, L0073
L0056  ldr      x0, [x25]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0060
L0059  bl       ext_00016
L0060  mov      x0, x22
L0061  mov      x1, x23
L0062  bl       BattleDebugerCheck::CheckActorAttrData
L0063  mov      x0, x22
L0064  mov      x1, x23
L0065  bl       BattleDebugerCheck::CheckActorBuffInfluenceAttr
L0066  ldr      w8, [x19, #0x18]
L0067  add      w21, w21, #1
L0068  cmp      w21, w8
L0069  b.lt     L0037
L0070  mov      w0, wzr
L0071  b        L0073
L0072  mov      w0, #0xa
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x21, x20, [sp, #0x20]
L0075  ldp      x23, x22, [sp, #0x10]
L0076  ldp      x25, x24, [sp], #0x40
L0077  ret
L0078  bl       ext_00011

; 101097  BattleDebugerCheck::CheckActor(actor1, actor2)
L0000  sub      sp, sp, #0x120
L0001  str      x28, [sp, #0xd0]
L0002  stp      x25, x24, [sp, #0xe0]
L0003  stp      x23, x22, [sp, #0xf0]
L0004  stp      x21, x20, [sp, #0x100]
L0005  stp      x19, x30, [sp, #0x110]
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0x8b6]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00018
L0018  ldr      x0, [x0, #0xb58]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x688]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00137
L0024  ldr      x0, [x0, #0x148]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xc10]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x21, #0x8b6]
L0031  mov      x0, x20
L0032  mov      x1, xzr
L0033  mov      x2, xzr
L0034  bl       ActorEntity::op_Equality
L0035  tbz      w0, #0, L0041
L0036  mov      x0, x19
L0037  mov      x1, xzr
L0038  mov      x2, xzr
L0039  bl       ActorEntity::op_Inequality
L0040  tbnz     w0, #0, L0051
L0041  mov      x0, x20
L0042  mov      x1, xzr
L0043  mov      x2, xzr
L0044  bl       ActorEntity::op_Inequality
L0045  tbz      w0, #0, L0053
L0046  mov      x0, x19
L0047  mov      x1, xzr
L0048  mov      x2, xzr
L0049  bl       ActorEntity::op_Equality
L0050  tbz      w0, #0, L0053
L0051  mov      w0, #1
L0052  b        L0179
L0053  mov      x0, x20
L0054  mov      x1, xzr
L0055  mov      x2, xzr
L0056  bl       ActorEntity::op_Equality
L0057  tbz      w0, #0, L0060
L0058  mov      w0, wzr
L0059  b        L0179
L0060  cbz      x20, L0336
L0061  mov      x0, x20
L0062  mov      x1, xzr
L0063  bl       ActorEntity::get_ActorID
L0064  cbz      x19, L0336
L0065  mov      w21, w0
L0066  mov      x0, x19
L0067  mov      x1, xzr
L0068  bl       ActorEntity::get_ActorID
L0069  cmp      w21, w0
L0070  b.ne     L0178
L0071  adrp     x25, ext_00001
L0072  ldr      x25, [x25, #0xa50]
L0073  mov      x0, x20
L0074  mov      x1, xzr
L0075  bl       ActorEntity::get_IsDied
L0076  mov      w21, w0
L0077  mov      x0, x19
L0078  mov      x1, xzr
L0079  bl       ActorEntity::get_IsDied
L0080  eor      w8, w21, w0
L0081  tbz      w8, #0, L0186
L0082  adrp     x8, ext_00018
L0083  ldr      x8, [x8, #0xb58]
L0084  adrp     x23, ext_00137
L0085  mov      w1, #4
L0086  ldr      x0, [x8]
L0087  ldr      x23, [x23, #0x148]
L0088  bl       ext_00007
L0089  mov      x21, x0
L0090  mov      x0, x20
L0091  mov      x1, xzr
L0092  bl       ActorEntity::get_ActorID
L0093  ldr      x8, [x23]
L0094  str      w0, [sp, #0x78]
L0095  add      x1, sp, #0x78
L0096  mov      x0, x8
L0097  bl       ext_00040
L0098  cbz      x21, L0336
L0099  mov      x22, x0
L0100  cbz      x0, L0106
L0101  ldr      x8, [x21]
L0102  mov      x0, x22
L0103  ldr      x1, [x8, #0x40]
L0104  bl       ext_00019
L0105  cbz      x0, L0338
L0106  ldr      w8, [x21, #0x18]
L0107  cbz      w8, L0337
L0108  str      x22, [x21, #0x20]
L0109  ldr      x8, [x20, #0x188]
L0110  cbz      x8, L0336
L0111  ldp      x8, x9, [x8, #0x78]
L0112  ldr      x0, [x25]
L0113  add      x1, sp, #0xb0
L0114  stp      x8, x9, [sp, #0xb0]
L0115  bl       ext_00040
L0116  mov      x20, x0
L0117  cbz      x0, L0123
L0118  ldr      x8, [x21]
L0119  mov      x0, x20
L0120  ldr      x1, [x8, #0x40]
L0121  bl       ext_00019
L0122  cbz      x0, L0338
L0123  ldr      w8, [x21, #0x18]
L0124  cmp      w8, #1
L0125  b.ls     L0337
L0126  mov      x0, x19
L0127  mov      x1, xzr
L0128  str      x20, [x21, #0x28]
L0129  bl       ActorEntity::get_ActorID
L0130  ldr      x8, [x23]
L0131  str      w0, [sp, #0xdc]
L0132  add      x1, sp, #0xdc
L0133  mov      x0, x8
L0134  bl       ext_00040
L0135  mov      x20, x0
L0136  cbz      x0, L0142
L0137  ldr      x8, [x21]
L0138  mov      x0, x20
L0139  ldr      x1, [x8, #0x40]
L0140  bl       ext_00019
L0141  cbz      x0, L0338
L0142  ldr      w8, [x21, #0x18]
L0143  cmp      w8, #2
L0144  b.ls     L0337
L0145  str      x20, [x21, #0x30]
L0146  ldr      x8, [x19, #0x188]
L0147  cbz      x8, L0336
L0148  ldp      x8, x9, [x8, #0x78]
L0149  ldr      x0, [x25]
L0150  add      x1, sp, #0x90
L0151  stp      x8, x9, [sp, #0x90]
L0152  bl       ext_00040
L0153  mov      x19, x0
L0154  cbz      x0, L0160
L0155  ldr      x8, [x21]
L0156  mov      x0, x19
L0157  ldr      x1, [x8, #0x40]
L0158  bl       ext_00019
L0159  cbz      x0, L0338
L0160  ldr      w8, [x21, #0x18]
L0161  cmp      w8, #3
L0162  b.ls     L0337
L0163  adrp     x8, ext_00023
L0164  ldr      x8, [x8, #0x498]
L0165  str      x19, [x21, #0x38]
L0166  adrp     x19, ext_00191
L0167  ldr      x0, [x8]
L0168  ldr      w8, [x0, #0xe0]
L0169  ldr      x19, [x19, #0xc10]
L0170  cbnz     w8, L0172
L0171  bl       ext_00016
L0172  ldr      x0, [x19]
L0173  mov      x1, x21
L0174  mov      x2, xzr
L0175  bl       ext_00262
L0176  mov      w0, #2
L0177  b        L0179
L0178  mov      w0, #0xb
L0179  ldp      x19, x30, [sp, #0x110]
L0180  ldp      x21, x20, [sp, #0x100]
L0181  ldp      x23, x22, [sp, #0xf0]
L0182  ldp      x25, x24, [sp, #0xe0]
L0183  ldr      x28, [sp, #0xd0]
L0184  add      sp, sp, #0x120
L0185  ret
L0186  ldrb     w8, [x20, #0x1a0]
L0187  ldrb     w9, [x19, #0x1a0]
L0188  cmp      w8, w9
L0189  b.ne     L0217
L0190  ldr      w8, [x20, #0x58]
L0191  ldr      w9, [x19, #0x58]
L0192  cmp      w8, w9
L0193  b.ne     L0219
L0194  mov      x0, x20
L0195  mov      x1, xzr
L0196  bl       ActorEntity::get_IsDied
L0197  tbnz     w0, #0, L0058
L0198  ldr      x8, [x20, #0x188]
L0199  cbz      x8, L0336
L0200  ldr      x9, [x19, #0x188]
L0201  cbz      x9, L0336
L0202  ldr      x0, [x25]
L0203  ldp      x24, x23, [x8, #0x78]
L0204  ldp      x22, x21, [x9, #0x78]
L0205  ldr      w8, [x0, #0xe0]
L0206  cbnz     w8, L0208
L0207  bl       ext_00016
L0208  mov      x0, x24
L0209  mov      x1, x23
L0210  mov      x2, x22
L0211  mov      x3, x21
L0212  mov      x4, xzr
L0213  bl       Int128::op_Inequality
L0214  tbz      w0, #0, L0221
L0215  mov      w0, #6
L0216  b        L0179
L0217  mov      w0, #3
L0218  b        L0179
L0219  mov      w0, #4
L0220  b        L0179
L0221  ldr      x8, [x20, #0x188]
L0222  cbz      x8, L0336
L0223  ldr      x9, [x19, #0x188]
L0224  cbz      x9, L0336
L0225  ldr      x0, [x25]
L0226  ldp      x24, x23, [x8, #0x88]
L0227  ldp      x22, x21, [x9, #0x88]
L0228  ldr      w8, [x0, #0xe0]
L0229  cbnz     w8, L0231
L0230  bl       ext_00016
L0231  mov      x0, x24
L0232  mov      x1, x23
L0233  mov      x2, x22
L0234  mov      x3, x21
L0235  mov      x4, xzr
L0236  bl       Int128::op_Inequality
L0237  tbz      w0, #0, L0240
L0238  mov      w0, #5
L0239  b        L0179
L0240  ldr      x8, [x20, #0x188]
L0241  cbz      x8, L0336
L0242  ldr      x8, [x8, #0x28]
L0243  cbz      x8, L0336
L0244  ldr      x9, [x19, #0x188]
L0245  cbz      x9, L0336
L0246  ldr      x9, [x9, #0x28]
L0247  cbz      x9, L0336
L0248  ldr      x0, [x25]
L0249  ldp      x24, x23, [x8, #0x20]
L0250  ldp      x22, x21, [x9, #0x20]
L0251  ldr      w8, [x0, #0xe0]
L0252  cbnz     w8, L0254
L0253  bl       ext_00016
L0254  mov      x0, x24
L0255  mov      x1, x23
L0256  mov      x2, x22
L0257  mov      x3, x21
L0258  mov      x4, xzr
L0259  bl       Int128::op_Inequality
L0260  tbz      w0, #0, L0263
L0261  mov      w0, #7
L0262  b        L0179
L0263  adrp     x21, ext_00001
L0264  ldr      x21, [x21, #0x688]
L0265  add      x8, sp, #0x90
L0266  mov      x0, x20
L0267  mov      x1, xzr
L0268  bl       ActorEntity::get_Position
L0269  ldr      x8, [sp, #0xa0]
L0270  ldr      q0, [sp, #0x90]
L0271  mov      x0, x19
L0272  mov      x1, xzr
L0273  str      x8, [sp, #0xc0]
L0274  add      x8, sp, #0x78
L0275  str      q0, [sp, #0xb0]
L0276  bl       ActorEntity::get_Position
L0277  ldur     q0, [sp, #0x78]
L0278  ldr      x8, [sp, #0x88]
L0279  ldr      x0, [x21]
L0280  str      q0, [sp, #0x90]
L0281  str      x8, [sp, #0xa0]
L0282  ldr      w8, [x0, #0xe0]
L0283  cbnz     w8, L0285
L0284  bl       ext_00016
L0285  ldr      q0, [sp, #0xb0]
L0286  ldr      x8, [sp, #0xc0]
L0287  ldr      q1, [sp, #0x90]
L0288  ldr      x9, [sp, #0xa0]
L0289  add      x0, sp, #0x60
L0290  add      x1, sp, #0x40
L0291  mov      x2, xzr
L0292  str      q0, [sp, #0x60]
L0293  str      x8, [sp, #0x70]
L0294  str      q1, [sp, #0x40]
L0295  str      x9, [sp, #0x50]
L0296  bl       TSVector::op_Inequality
L0297  tbz      w0, #0, L0300
L0298  mov      w0, #8
L0299  b        L0179
L0300  add      x8, sp, #0x90
L0301  mov      x0, x20
L0302  mov      x1, xzr
L0303  bl       ActorEntity::get_Forward
L0304  ldr      x8, [sp, #0xa0]
L0305  ldr      q0, [sp, #0x90]
L0306  mov      x0, x19
L0307  mov      x1, xzr
L0308  str      x8, [sp, #0xc0]
L0309  add      x8, sp, #0x78
L0310  str      q0, [sp, #0xb0]
L0311  bl       ActorEntity::get_Forward
L0312  ldur     q0, [sp, #0x78]
L0313  ldr      x8, [sp, #0x88]
L0314  ldr      x0, [x21]
L0315  str      q0, [sp, #0x90]
L0316  str      x8, [sp, #0xa0]
L0317  ldr      w8, [x0, #0xe0]
L0318  cbnz     w8, L0320
L0319  bl       ext_00016
L0320  ldr      q0, [sp, #0xb0]
L0321  ldr      x8, [sp, #0xc0]
L0322  ldr      q1, [sp, #0x90]
L0323  ldr      x9, [sp, #0xa0]
L0324  add      x0, sp, #0x20
L0325  mov      x1, sp
L0326  mov      x2, xzr
L0327  str      q0, [sp, #0x20]
L0328  str      x8, [sp, #0x30]
L0329  str      q1, [sp]
L0330  str      x9, [sp, #0x10]
L0331  bl       TSVector::op_Inequality
L0332  tst      w0, #1
L0333  mov      w8, #9
L0334  csel     w0, w8, wzr, ne
L0335  b        L0179
L0336  bl       ext_00011
L0337  bl       ext_00012
L0338  bl       ext_00020
L0339  mov      x1, xzr
L0340  bl       ext_00021

; 101098  BattleDebugerCheck::CheckBullet(bullet1, bullet2)
L0000  sub      sp, sp, #0x110
L0001  str      x28, [sp, #0xc0]
L0002  stp      x25, x24, [sp, #0xd0]
L0003  stp      x23, x22, [sp, #0xe0]
L0004  stp      x21, x20, [sp, #0xf0]
L0005  stp      x19, x30, [sp, #0x100]
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0x8b7]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0034
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00018
L0015  ldr      x0, [x0, #0xb58]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x688]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00137
L0021  ldr      x0, [x0, #0x148]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00191
L0024  ldr      x0, [x0, #0xbf8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xc00]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00191
L0030  ldr      x0, [x0, #0xc08]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x21, #0x8b7]
L0034  orr      x8, x20, x19
L0035  cmp      x8, #0
L0036  mov      w8, #0x11
L0037  csel     w0, wzr, w8, eq
L0038  cbz      x20, L0200
L0039  cbz      x19, L0200
L0040  ldr      w8, [x19, #0x4c]
L0041  ldr      w9, [x20, #0x4c]
L0042  adrp     x21, ext_00018
L0043  adrp     x24, ext_00137
L0044  adrp     x23, ext_00023
L0045  ldr      x21, [x21, #0xb58]
L0046  ldr      x24, [x24, #0x148]
L0047  ldr      x23, [x23, #0x498]
L0048  cmp      w8, w9
L0049  b.ne     L0153
L0050  ldr      x8, [x19, #0x30]
L0051  cbz      x8, L0310
L0052  ldr      x9, [x8, #0x48]
L0053  ldur     q0, [x8, #0x38]
L0054  str      x9, [sp, #0xb0]
L0055  str      q0, [sp, #0xa0]
L0056  ldr      x8, [x20, #0x30]
L0057  cbz      x8, L0310
L0058  adrp     x25, ext_00001
L0059  ldr      x25, [x25, #0x688]
L0060  ldr      x9, [x8, #0x48]
L0061  ldur     q0, [x8, #0x38]
L0062  ldr      x0, [x25]
L0063  str      x9, [sp, #0x90]
L0064  str      q0, [sp, #0x80]
L0065  ldr      w8, [x0, #0xe0]
L0066  cbnz     w8, L0068
L0067  bl       ext_00016
L0068  ldr      q0, [sp, #0xa0]
L0069  ldr      x8, [sp, #0xb0]
L0070  ldr      q1, [sp, #0x80]
L0071  ldr      x9, [sp, #0x90]
L0072  add      x0, sp, #0x60
L0073  add      x1, sp, #0x40
L0074  mov      x2, xzr
L0075  str      q0, [sp, #0x60]
L0076  str      x8, [sp, #0x70]
L0077  str      q1, [sp, #0x40]
L0078  str      x9, [sp, #0x50]
L0079  bl       TSVector::op_Inequality
L0080  tbz      w0, #0, L0207
L0081  ldr      x0, [x21]
L0082  mov      w1, #3
L0083  bl       ext_00007
L0084  ldr      x8, [x19, #0x30]
L0085  cbz      x8, L0310
L0086  mov      x21, x0
L0087  ldr      x9, [x8, #0x48]
L0088  ldur     q0, [x8, #0x38]
L0089  ldr      x0, [x25]
L0090  add      x1, sp, #0xa0
L0091  str      x9, [sp, #0xb0]
L0092  str      q0, [sp, #0xa0]
L0093  bl       ext_00040
L0094  cbz      x21, L0310
L0095  mov      x22, x0
L0096  cbz      x0, L0102
L0097  ldr      x8, [x21]
L0098  mov      x0, x22
L0099  ldr      x1, [x8, #0x40]
L0100  bl       ext_00019
L0101  cbz      x0, L0312
L0102  ldr      w8, [x21, #0x18]
L0103  cbz      w8, L0311
L0104  str      x22, [x21, #0x20]
L0105  ldr      x8, [x20, #0x30]
L0106  cbz      x8, L0310
L0107  ldr      x9, [x8, #0x48]
L0108  ldur     q0, [x8, #0x38]
L0109  ldr      x0, [x25]
L0110  add      x1, sp, #0x80
L0111  str      x9, [sp, #0x90]
L0112  str      q0, [sp, #0x80]
L0113  bl       ext_00040
L0114  mov      x20, x0
L0115  cbz      x0, L0121
L0116  ldr      x8, [x21]
L0117  mov      x0, x20
L0118  ldr      x1, [x8, #0x40]
L0119  bl       ext_00019
L0120  cbz      x0, L0312
L0121  ldr      w8, [x21, #0x18]
L0122  cmp      w8, #1
L0123  b.ls     L0311
L0124  str      x20, [x21, #0x28]
L0125  ldr      w8, [x19, #0x4c]
L0126  ldr      x0, [x24]
L0127  add      x1, sp, #0xcc
L0128  str      w8, [sp, #0xcc]
L0129  bl       ext_00040
L0130  mov      x19, x0
L0131  cbz      x0, L0137
L0132  ldr      x8, [x21]
L0133  mov      x0, x19
L0134  ldr      x1, [x8, #0x40]
L0135  bl       ext_00019
L0136  cbz      x0, L0312
L0137  ldr      w8, [x21, #0x18]
L0138  cmp      w8, #2
L0139  b.ls     L0311
L0140  str      x19, [x21, #0x30]
L0141  ldr      x0, [x23]
L0142  adrp     x19, ext_00191
L0143  ldr      w8, [x0, #0xe0]
L0144  ldr      x19, [x19, #0xc00]
L0145  cbnz     w8, L0147
L0146  bl       ext_00016
L0147  ldr      x0, [x19]
L0148  mov      x1, x21
L0149  mov      x2, xzr
L0150  bl       ext_00262
L0151  mov      w0, #0x12
L0152  b        L0200
L0153  ldr      x0, [x21]
L0154  mov      w1, #2
L0155  bl       ext_00007
L0156  mov      x21, x0
L0157  ldr      w8, [x19, #0x4c]
L0158  ldr      x0, [x24]
L0159  add      x1, sp, #0xa0
L0160  str      w8, [sp, #0xa0]
L0161  bl       ext_00040
L0162  cbz      x21, L0310
L0163  mov      x19, x0
L0164  cbz      x0, L0170
L0165  ldr      x8, [x21]
L0166  mov      x0, x19
L0167  ldr      x1, [x8, #0x40]
L0168  bl       ext_00019
L0169  cbz      x0, L0312
L0170  ldr      w8, [x21, #0x18]
L0171  cbz      w8, L0311
L0172  str      x19, [x21, #0x20]
L0173  ldr      w8, [x20, #0x4c]
L0174  ldr      x0, [x24]
L0175  add      x1, sp, #0x80
L0176  str      w8, [sp, #0x80]
L0177  bl       ext_00040
L0178  mov      x19, x0
L0179  cbz      x0, L0185
L0180  ldr      x8, [x21]
L0181  mov      x0, x19
L0182  ldr      x1, [x8, #0x40]
L0183  bl       ext_00019
L0184  cbz      x0, L0312
L0185  ldr      w8, [x21, #0x18]
L0186  cmp      w8, #1
L0187  b.ls     L0311
L0188  str      x19, [x21, #0x28]
L0189  ldr      x0, [x23]
L0190  adrp     x19, ext_00191
L0191  ldr      w8, [x0, #0xe0]
L0192  ldr      x19, [x19, #0xc08]
L0193  cbnz     w8, L0195
L0194  bl       ext_00016
L0195  ldr      x0, [x19]
L0196  mov      x1, x21
L0197  mov      x2, xzr
L0198  bl       ext_00262
L0199  mov      w0, #0x14
L0200  ldp      x19, x30, [sp, #0x100]
L0201  ldp      x21, x20, [sp, #0xf0]
L0202  ldp      x23, x22, [sp, #0xe0]
L0203  ldp      x25, x24, [sp, #0xd0]
L0204  ldr      x28, [sp, #0xc0]
L0205  add      sp, sp, #0x110
L0206  ret
L0207  ldr      x8, [x19, #0x30]
L0208  cbz      x8, L0310
L0209  ldr      x9, [x8, #0x88]
L0210  ldur     q0, [x8, #0x78]
L0211  str      x9, [sp, #0xb0]
L0212  str      q0, [sp, #0xa0]
L0213  ldr      x8, [x20, #0x30]
L0214  cbz      x8, L0310
L0215  ldr      x9, [x8, #0x88]
L0216  ldur     q0, [x8, #0x78]
L0217  ldr      x0, [x25]
L0218  str      x9, [sp, #0x90]
L0219  str      q0, [sp, #0x80]
L0220  ldr      w8, [x0, #0xe0]
L0221  cbnz     w8, L0223
L0222  bl       ext_00016
L0223  ldr      q0, [sp, #0xa0]
L0224  ldr      x8, [sp, #0xb0]
L0225  ldr      q1, [sp, #0x80]
L0226  ldr      x9, [sp, #0x90]
L0227  add      x0, sp, #0x20
L0228  mov      x1, sp
L0229  mov      x2, xzr
L0230  str      q0, [sp, #0x20]
L0231  str      x8, [sp, #0x30]
L0232  str      q1, [sp]
L0233  str      x9, [sp, #0x10]
L0234  bl       TSVector::op_Inequality
L0235  tbz      w0, #0, L0308
L0236  ldr      x0, [x21]
L0237  mov      w1, #3
L0238  bl       ext_00007
L0239  ldr      x8, [x19, #0x30]
L0240  cbz      x8, L0310
L0241  mov      x21, x0
L0242  ldr      x9, [x8, #0x88]
L0243  ldur     q0, [x8, #0x78]
L0244  ldr      x0, [x25]
L0245  add      x1, sp, #0xa0
L0246  str      x9, [sp, #0xb0]
L0247  str      q0, [sp, #0xa0]
L0248  bl       ext_00040
L0249  cbz      x21, L0310
L0250  mov      x22, x0
L0251  cbz      x0, L0257
L0252  ldr      x8, [x21]
L0253  mov      x0, x22
L0254  ldr      x1, [x8, #0x40]
L0255  bl       ext_00019
L0256  cbz      x0, L0312
L0257  ldr      w8, [x21, #0x18]
L0258  cbz      w8, L0311
L0259  str      x22, [x21, #0x20]
L0260  ldr      x8, [x20, #0x30]
L0261  cbz      x8, L0310
L0262  ldr      x9, [x8, #0x88]
L0263  ldur     q0, [x8, #0x78]
L0264  ldr      x0, [x25]
L0265  add      x1, sp, #0x80
L0266  str      x9, [sp, #0x90]
L0267  str      q0, [sp, #0x80]
L0268  bl       ext_00040
L0269  mov      x20, x0
L0270  cbz      x0, L0276
L0271  ldr      x8, [x21]
L0272  mov      x0, x20
L0273  ldr      x1, [x8, #0x40]
L0274  bl       ext_00019
L0275  cbz      x0, L0312
L0276  ldr      w8, [x21, #0x18]
L0277  cmp      w8, #1
L0278  b.ls     L0311
L0279  str      x20, [x21, #0x28]
L0280  ldr      w8, [x19, #0x4c]
L0281  ldr      x0, [x24]
L0282  add      x1, sp, #0xcc
L0283  str      w8, [sp, #0xcc]
L0284  bl       ext_00040
L0285  mov      x19, x0
L0286  cbz      x0, L0292
L0287  ldr      x8, [x21]
L0288  mov      x0, x19
L0289  ldr      x1, [x8, #0x40]
L0290  bl       ext_00019
L0291  cbz      x0, L0312
L0292  ldr      w8, [x21, #0x18]
L0293  cmp      w8, #2
L0294  b.ls     L0311
L0295  str      x19, [x21, #0x30]
L0296  ldr      x0, [x23]
L0297  adrp     x19, ext_00191
L0298  ldr      w8, [x0, #0xe0]
L0299  ldr      x19, [x19, #0xbf8]
L0300  cbnz     w8, L0302
L0301  bl       ext_00016
L0302  ldr      x0, [x19]
L0303  mov      x1, x21
L0304  mov      x2, xzr
L0305  bl       ext_00262
L0306  mov      w0, #0x13
L0307  b        L0200
L0308  mov      w0, wzr
L0309  b        L0200
L0310  bl       ext_00011
L0311  bl       ext_00012
L0312  bl       ext_00020
L0313  mov      x1, xzr
L0314  bl       ext_00021

; 101099  BattleDebugerCheck::CheckActorAttrData(actor1, actor2)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x8b8]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa50]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0x8b8]
L0017  cbz      x20, L0145
L0018  ldr      x8, [x20, #0x188]
L0019  cbz      x8, L0145
L0020  cbz      x19, L0145
L0021  ldr      x9, [x19, #0x188]
L0022  cbz      x9, L0145
L0023  ldr      x20, [x8, #0x28]
L0024  cbz      x20, L0145
L0025  ldr      x19, [x9, #0x28]
L0026  cbz      x19, L0145
L0027  adrp     x25, ext_00001
L0028  ldr      x25, [x25, #0xa50]
L0029  ldp      x24, x23, [x20, #0x10]
L0030  ldp      x22, x21, [x19, #0x10]
L0031  ldr      x0, [x25]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  mov      x0, x24
L0036  mov      x1, x23
L0037  mov      x2, x22
L0038  mov      x3, x21
L0039  mov      x4, xzr
L0040  bl       Int128::op_Inequality
L0041  tbz      w0, #0, L0044
L0042  mov      w0, #0x1b
L0043  b        L0140
L0044  ldr      x0, [x25]
L0045  ldp      x24, x23, [x20, #0x38]
L0046  ldp      x22, x21, [x19, #0x38]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0050
L0049  bl       ext_00016
L0050  mov      x0, x24
L0051  mov      x1, x23
L0052  mov      x2, x22
L0053  mov      x3, x21
L0054  mov      x4, xzr
L0055  bl       Int128::op_Inequality
L0056  tbz      w0, #0, L0059
L0057  mov      w0, #0x1c
L0058  b        L0140
L0059  adrp     x23, ext_00001
L0060  ldr      x23, [x23, #0x698]
L0061  ldr      x21, [x20, #0x50]
L0062  ldr      x22, [x19, #0x50]
L0063  ldr      x0, [x23]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0067
L0066  bl       ext_00016
L0067  mov      x0, x21
L0068  mov      x1, x22
L0069  mov      x2, xzr
L0070  bl       FP::op_Inequality
L0071  tbz      w0, #0, L0074
L0072  mov      w0, #0x1f
L0073  b        L0140
L0074  mov      x0, x20
L0075  mov      x1, xzr
L0076  bl       ActorAttrData::get_AtkSpeed
L0077  mov      x21, x0
L0078  mov      x0, x19
L0079  mov      x1, xzr
L0080  bl       ActorAttrData::get_AtkSpeed
L0081  ldr      x8, [x23]
L0082  mov      x22, x0
L0083  ldr      w9, [x8, #0xe0]
L0084  cbnz     w9, L0087
L0085  mov      x0, x8
L0086  bl       ext_00016
L0087  mov      x0, x21
L0088  mov      x1, x22
L0089  mov      x2, xzr
L0090  bl       FP::op_Inequality
L0091  tbz      w0, #0, L0094
L0092  mov      w0, #0x1d
L0093  b        L0140
L0094  ldr      x0, [x23]
L0095  ldr      x21, [x20, #0x58]
L0096  ldr      x22, [x19, #0x58]
L0097  ldr      w8, [x0, #0xe0]
L0098  cbnz     w8, L0100
L0099  bl       ext_00016
L0100  mov      x0, x21
L0101  mov      x1, x22
L0102  mov      x2, xzr
L0103  bl       FP::op_Inequality
L0104  tbz      w0, #0, L0107
L0105  mov      w0, #0x1e
L0106  b        L0140
L0107  ldr      x0, [x23]
L0108  ldr      x21, [x20, #0x80]
L0109  ldr      x22, [x19, #0x80]
L0110  ldr      w8, [x0, #0xe0]
L0111  cbnz     w8, L0113
L0112  bl       ext_00016
L0113  mov      x0, x21
L0114  mov      x1, x22
L0115  mov      x2, xzr
L0116  bl       FP::op_Inequality
L0117  tbz      w0, #0, L0120
L0118  mov      w0, #0x20
L0119  b        L0140
L0120  mov      x0, x20
L0121  mov      x1, xzr
L0122  bl       ActorAttrData::get_MoveSpeedAdditiveRate
L0123  mov      x20, x0
L0124  mov      x0, x19
L0125  mov      x1, xzr
L0126  bl       ActorAttrData::get_MoveSpeedAdditiveRate
L0127  ldr      x8, [x23]
L0128  mov      x19, x0
L0129  ldr      w9, [x8, #0xe0]
L0130  cbnz     w9, L0133
L0131  mov      x0, x8
L0132  bl       ext_00016
L0133  mov      x0, x20
L0134  mov      x1, x19
L0135  mov      x2, xzr
L0136  bl       FP::op_Inequality
L0137  tst      w0, #1
L0138  mov      w8, #0x21
L0139  csel     w0, w8, wzr, ne
L0140  ldp      x19, x30, [sp, #0x30]
L0141  ldp      x21, x20, [sp, #0x20]
L0142  ldp      x23, x22, [sp, #0x10]
L0143  ldp      x25, x24, [sp], #0x40
L0144  ret
L0145  bl       ext_00011

; 101100  BattleDebugerCheck::CheckActorBuffInfluenceAttr(actor1, actor2)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  ldrb     w8, [x19, #0x8b9]
L0005  mov      x21, x1
L0006  mov      x22, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x19, #0x8b9]
L0013  cbz      x22, L0149
L0014  ldr      x8, [x22, #0x188]
L0015  cbz      x8, L0149
L0016  cbz      x21, L0149
L0017  ldr      x9, [x21, #0x188]
L0018  cbz      x9, L0149
L0019  ldr      x20, [x8, #0x40]
L0020  cbz      x20, L0149
L0021  ldr      x19, [x9, #0x40]
L0022  mov      x0, x20
L0023  mov      x1, x22
L0024  bl       BattleGlobalAttrData::GetRatioByTarget
L0025  cbz      x19, L0149
L0026  adrp     x23, ext_00001
L0027  ldr      x23, [x23, #0x698]
L0028  mov      x22, x0
L0029  mov      x0, x19
L0030  mov      x1, x21
L0031  bl       BattleGlobalAttrData::GetRatioByTarget
L0032  ldr      x8, [x23]
L0033  mov      x21, x0
L0034  ldr      w9, [x8, #0xe0]
L0035  cbnz     w9, L0038
L0036  mov      x0, x8
L0037  bl       ext_00016
L0038  mov      x0, x22
L0039  mov      x1, x21
L0040  mov      x2, xzr
L0041  bl       FP::op_Inequality
L0042  tbz      w0, #0, L0045
L0043  mov      w0, #0x22
L0044  b        L0145
L0045  mov      w1, #0x66
L0046  mov      x0, x20
L0047  bl       BattleGlobalAttrData::GetAttrValue
L0048  mov      x21, x0
L0049  mov      w1, #0x66
L0050  mov      x0, x19
L0051  bl       BattleGlobalAttrData::GetAttrValue
L0052  ldr      x8, [x23]
L0053  mov      x22, x0
L0054  ldr      w9, [x8, #0xe0]
L0055  cbnz     w9, L0058
L0056  mov      x0, x8
L0057  bl       ext_00016
L0058  mov      x0, x21
L0059  mov      x1, x22
L0060  mov      x2, xzr
L0061  bl       FP::op_Inequality
L0062  tbz      w0, #0, L0065
L0063  mov      w0, #0x23
L0064  b        L0145
L0065  mov      w1, #0x68
L0066  mov      x0, x20
L0067  bl       BattleGlobalAttrData::GetAttrValue
L0068  mov      x21, x0
L0069  mov      w1, #0x68
L0070  mov      x0, x19
L0071  bl       BattleGlobalAttrData::GetAttrValue
L0072  ldr      x8, [x23]
L0073  mov      x22, x0
L0074  ldr      w9, [x8, #0xe0]
L0075  cbnz     w9, L0078
L0076  mov      x0, x8
L0077  bl       ext_00016
L0078  mov      x0, x21
L0079  mov      x1, x22
L0080  mov      x2, xzr
L0081  bl       FP::op_Inequality
L0082  tbz      w0, #0, L0085
L0083  mov      w0, #0x24
L0084  b        L0145
L0085  mov      w1, #0x69
L0086  mov      x0, x20
L0087  bl       BattleGlobalAttrData::GetAttrValue
L0088  mov      x21, x0
L0089  mov      w1, #0x69
L0090  mov      x0, x19
L0091  bl       BattleGlobalAttrData::GetAttrValue
L0092  ldr      x8, [x23]
L0093  mov      x22, x0
L0094  ldr      w9, [x8, #0xe0]
L0095  cbnz     w9, L0098
L0096  mov      x0, x8
L0097  bl       ext_00016
L0098  mov      x0, x21
L0099  mov      x1, x22
L0100  mov      x2, xzr
L0101  bl       FP::op_Inequality
L0102  tbz      w0, #0, L0105
L0103  mov      w0, #0x25
L0104  b        L0145
L0105  mov      w1, #0x74
L0106  mov      x0, x20
L0107  bl       BattleGlobalAttrData::GetAttrValue
L0108  mov      x21, x0
L0109  mov      w1, #0x74
L0110  mov      x0, x19
L0111  bl       BattleGlobalAttrData::GetAttrValue
L0112  ldr      x8, [x23]
L0113  mov      x22, x0
L0114  ldr      w9, [x8, #0xe0]
L0115  cbnz     w9, L0118
L0116  mov      x0, x8
L0117  bl       ext_00016
L0118  mov      x0, x21
L0119  mov      x1, x22
L0120  mov      x2, xzr
L0121  bl       FP::op_Inequality
L0122  tbz      w0, #0, L0125
L0123  mov      w0, #0x26
L0124  b        L0145
L0125  mov      w1, #0x75
L0126  mov      x0, x20
L0127  bl       BattleGlobalAttrData::GetAttrValue
L0128  mov      x20, x0
L0129  mov      w1, #0x75
L0130  mov      x0, x19
L0131  bl       BattleGlobalAttrData::GetAttrValue
L0132  ldr      x8, [x23]
L0133  mov      x19, x0
L0134  ldr      w9, [x8, #0xe0]
L0135  cbnz     w9, L0138
L0136  mov      x0, x8
L0137  bl       ext_00016
L0138  mov      x0, x20
L0139  mov      x1, x19
L0140  mov      x2, xzr
L0141  bl       FP::op_Inequality
L0142  tst      w0, #1
L0143  mov      w8, #0x27
L0144  csel     w0, w8, wzr, ne
L0145  ldp      x19, x30, [sp, #0x20]
L0146  ldp      x21, x20, [sp, #0x10]
L0147  ldp      x23, x22, [sp], #0x30
L0148  ret
L0149  bl       ext_00011

; 101101  BattleDebugerCheck::.cctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x21, ext_00018
L0004  adrp     x20, ext_00191
L0005  ldrb     w8, [x19, #0x8ba]
L0006  ldr      x21, [x21, #0xc00]
L0007  ldr      x20, [x20, #0xbb8]
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xbb8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00018
L0013  ldr      x0, [x0, #0xc00]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x19, #0x8ba]
L0017  ldr      x0, [x21]
L0018  bl       ext_00004
L0019  mov      x1, xzr
L0020  mov      x19, x0
L0021  bl       ext_00443
L0022  ldr      x8, [x20]
L0023  ldr      x8, [x8, #0xb8]
L0024  str      x19, [x8]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  ret
