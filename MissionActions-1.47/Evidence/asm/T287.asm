; 2279  C4Game.ChatSys::OnInit
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  adrp     x20, ext_0001
L0006  ldrb     w8, [x21, #0x519]
L0007  ldr      x20, [x20, #0x88]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0042
L0010  adrp     x0, ext_0002
L0011  ldr      x0, [x0, #0xed0]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0004
L0014  ldr      x0, [x0, #0x68]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x70]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0x78]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0004
L0023  ldr      x0, [x0, #0x80]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0004
L0026  ldr      x0, [x0, #0x88]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0005
L0029  ldr      x0, [x0, #0xba8]
L0030  bl       ext_0003
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0x88]
L0033  bl       ext_0003
L0034  adrp     x0, ext_0002
L0035  ldr      x0, [x0, #0xe38]
L0036  bl       ext_0003
L0037  adrp     x0, ext_0006
L0038  ldr      x0, [x0, #0x938]
L0039  bl       ext_0003
L0040  mov      w8, #1
L0041  strb     w8, [x21, #0x519]
L0042  ldr      x0, [x20]
L0043  bl       ext_0007
L0044  cbz      x0, L0186
L0045  adrp     x21, ext_0006
L0046  ldr      x21, [x21, #0x938]
L0047  mov      w1, #0x14
L0048  bl       ChatConfigMgr::GetChatParam@M2230
L0049  str      w0, [x19, #0x7c]
L0050  ldr      x0, [x21]
L0051  bl       ext_0007
L0052  cbz      x0, L0186
L0053  mov      w1, #9
L0054  mov      x2, xzr
L0055  bl       AssociationConfigMgr::GetParams@M4658
L0056  mov      w8, #0x7f800000
L0057  fmov     s1, w8
L0058  fcvtzs   w9, s0
L0059  fcmp     s0, s1
L0060  mov      w8, #-0x80000000
L0061  csel     w8, w8, w9, eq
L0062  str      w8, [x19, #0x8c]
L0063  ldr      x0, [x20]
L0064  bl       ext_0007
L0065  cbz      x0, L0186
L0066  ldrb     w8, [x0, #0x48]
L0067  cbnz     w8, L0072
L0068  ldr      x0, [x20]
L0069  bl       ext_0007
L0070  cbz      x0, L0186
L0071  bl       ChatConfigMgr::LoadChatFaceConfig@M2228
L0072  adrp     x8, ext_0004
L0073  ldr      x8, [x8, #0x68]
L0074  adrp     x21, ext_0005
L0075  ldr      x0, [x8]
L0076  ldr      x21, [x21, #0xba8]
L0077  bl       ext_0008
L0078  mov      x1, xzr
L0079  mov      x20, x0
L0080  bl       ext_0009
L0081  ldr      x0, [x21]
L0082  ldr      w8, [x0, #0xe0]
L0083  cbnz     w8, L0085
L0084  bl       ext_0010
L0085  adrp     x22, ext_0000
L0086  ldrb     w8, [x22, #0x5a0]
L0087  cbnz     w8, L0093
L0088  adrp     x0, ext_0005
L0089  ldr      x0, [x0, #0xba8]
L0090  bl       ext_0003
L0091  mov      w8, #1
L0092  strb     w8, [x22, #0x5a0]
L0093  ldr      x0, [x21]
L0094  adrp     x23, ext_0002
L0095  adrp     x22, ext_0002
L0096  adrp     x24, ext_0004
L0097  ldr      w8, [x0, #0xe0]
L0098  ldr      x23, [x23, #0xe38]
L0099  ldr      x22, [x22, #0xed0]
L0100  ldr      x24, [x24, #0x80]
L0101  cbnz     w8, L0104
L0102  bl       ext_0010
L0103  ldr      x0, [x21]
L0104  ldr      x8, [x0, #0xb8]
L0105  str      x20, [x8]
L0106  ldr      x0, [x23]
L0107  bl       ext_0007
L0108  ldr      x8, [x22]
L0109  mov      x20, x0
L0110  mov      x0, x8
L0111  bl       ext_0008
L0112  ldr      x2, [x24]
L0113  mov      x1, x19
L0114  mov      x3, xzr
L0115  mov      x21, x0
L0116  bl       CSMsgDelegate::.ctor@M19291
L0117  cbz      x20, L0186
L0118  adrp     x24, ext_0004
L0119  ldr      x24, [x24, #0x88]
L0120  mov      w1, #0x4653
L0121  mov      x0, x20
L0122  mov      x2, x21
L0123  mov      x3, xzr
L0124  bl       GameClient::RegCmdHandle@M19311
L0125  ldr      x0, [x23]
L0126  bl       ext_0007
L0127  ldr      x8, [x22]
L0128  mov      x20, x0
L0129  mov      x0, x8
L0130  bl       ext_0008
L0131  ldr      x2, [x24]
L0132  mov      x1, x19
L0133  mov      x3, xzr
L0134  mov      x21, x0
L0135  bl       CSMsgDelegate::.ctor@M19291
L0136  cbz      x20, L0186
L0137  adrp     x24, ext_0004
L0138  ldr      x24, [x24, #0x78]
L0139  mov      w1, #0x4661
L0140  mov      x0, x20
L0141  mov      x2, x21
L0142  mov      x3, xzr
L0143  bl       GameClient::RegCmdHandle@M19311
L0144  ldr      x0, [x23]
L0145  bl       ext_0007
L0146  ldr      x8, [x22]
L0147  mov      x20, x0
L0148  mov      x0, x8
L0149  bl       ext_0008
L0150  ldr      x2, [x24]
L0151  mov      x1, x19
L0152  mov      x3, xzr
L0153  mov      x21, x0
L0154  bl       CSMsgDelegate::.ctor@M19291
L0155  cbz      x20, L0186
L0156  adrp     x24, ext_0004
L0157  ldr      x24, [x24, #0x70]
L0158  mov      w1, #0x4652
L0159  mov      x0, x20
L0160  mov      x2, x21
L0161  mov      x3, xzr
L0162  bl       GameClient::RegCmdHandle@M19311
L0163  ldr      x0, [x23]
L0164  bl       ext_0007
L0165  ldr      x8, [x22]
L0166  mov      x20, x0
L0167  mov      x0, x8
L0168  bl       ext_0008
L0169  ldr      x2, [x24]
L0170  mov      x1, x19
L0171  mov      x3, xzr
L0172  mov      x21, x0
L0173  bl       CSMsgDelegate::.ctor@M19291
L0174  cbz      x20, L0186
L0175  mov      w1, #0x4662
L0176  mov      x0, x20
L0177  mov      x2, x21
L0178  mov      x3, xzr
L0179  bl       GameClient::RegCmdHandle@M19311
L0180  ldp      x19, x30, [sp, #0x30]
L0181  ldp      x21, x20, [sp, #0x20]
L0182  ldp      x23, x22, [sp, #0x10]
L0183  mov      w0, #1
L0184  ldr      x24, [sp], #0x40
L0185  ret
L0186  bl       ext_0011

; 2282  C4Game.ChatSys::GetChatTypeList
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_0000
L0006  adrp     x22, ext_0001
L0007  adrp     x19, ext_0001
L0008  ldrb     w8, [x21, #0x51c]
L0009  ldr      x22, [x22, #0xb0]
L0010  ldr      x19, [x19, #0xb8]
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0039
L0013  adrp     x0, ext_0002
L0014  ldr      x0, [x0, #0xe8]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x1c8]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0x5f8]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0001
L0023  ldr      x0, [x0, #0xc0]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0xb8]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0001
L0029  ldr      x0, [x0, #0xc8]
L0030  bl       ext_0003
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0xd0]
L0033  bl       ext_0003
L0034  adrp     x0, ext_0001
L0035  ldr      x0, [x0, #0xb0]
L0036  bl       ext_0003
L0037  mov      w8, #1
L0038  strb     w8, [x21, #0x51c]
L0039  ldr      x0, [x22]
L0040  bl       ext_0005
L0041  ldr      x1, [x19]
L0042  mov      x19, x0
L0043  bl       ext_0006
L0044  ldr      x0, [x20, #0xc0]
L0045  cbz      x0, L0183
L0046  adrp     x25, ext_0001
L0047  adrp     x22, ext_0001
L0048  adrp     x26, ext_0004
L0049  adrp     x24, ext_0004
L0050  adrp     x23, ext_0002
L0051  ldr      x25, [x25, #0xd0]
L0052  ldr      x22, [x22, #0xc0]
L0053  ldr      x26, [x26, #0x1c8]
L0054  ldr      x24, [x24, #0x5f8]
L0055  ldr      x23, [x23, #0xe8]
L0056  mov      w21, wzr
L0057  ldr      w8, [x0, #0x18]
L0058  cmp      w21, w8
L0059  b.ge     L0089
L0060  ldr      x2, [x25]
L0061  mov      w1, w21
L0062  bl       ext_0007
L0063  cbz      x19, L0183
L0064  ldr      w10, [x19, #0x1c]
L0065  ldr      x8, [x19, #0x10]
L0066  ldr      x9, [x22]
L0067  add      w10, w10, #1
L0068  str      w10, [x19, #0x1c]
L0069  cbz      x8, L0183
L0070  ldrsw    x10, [x19, #0x18]
L0071  ldr      w11, [x8, #0x18]
L0072  mov      w1, w0
L0073  cmp      w10, w11
L0074  b.hs     L0080
L0075  add      w9, w10, #1
L0076  add      x8, x8, x10, lsl #2
L0077  str      w9, [x19, #0x18]
L0078  str      w1, [x8, #0x20]
L0079  b        L0085
L0080  ldr      x8, [x9, #0x20]
L0081  mov      x0, x19
L0082  ldr      x8, [x8, #0xc0]
L0083  ldr      x2, [x8, #0x70]
L0084  bl       ext_0008
L0085  ldr      x0, [x20, #0xc0]
L0086  add      w21, w21, #1
L0087  cbnz     x0, L0057
L0088  b        L0183
L0089  ldr      x0, [x26]
L0090  bl       ext_0009
L0091  cbz      x0, L0183
L0092  mov      x1, xzr
L0093  bl       AssociationDataMgr::IsJoinAssociation@M3105
L0094  tbz      w0, #0, L0118
L0095  cbz      x19, L0183
L0096  ldr      w10, [x19, #0x1c]
L0097  ldr      x8, [x19, #0x10]
L0098  ldr      x9, [x22]
L0099  add      w10, w10, #1
L0100  str      w10, [x19, #0x1c]
L0101  cbz      x8, L0183
L0102  ldrsw    x10, [x19, #0x18]
L0103  ldr      w11, [x8, #0x18]
L0104  cmp      w10, w11
L0105  b.hs     L0112
L0106  add      w9, w10, #1
L0107  add      x8, x8, x10, lsl #2
L0108  mov      w10, #5
L0109  str      w9, [x19, #0x18]
L0110  str      w10, [x8, #0x20]
L0111  b        L0118
L0112  ldr      x8, [x9, #0x20]
L0113  mov      w1, #5
L0114  mov      x0, x19
L0115  ldr      x8, [x8, #0xc0]
L0116  ldr      x2, [x8, #0x70]
L0117  bl       ext_0008
L0118  ldr      x0, [x24]
L0119  bl       ext_0009
L0120  cbz      x0, L0183
L0121  mov      x1, xzr
L0122  bl       AssociationSLGDataMgr::isCanRefreshRedNote@M3569
L0123  tbz      w0, #0, L0147
L0124  cbz      x19, L0183
L0125  ldr      w10, [x19, #0x1c]
L0126  ldr      x8, [x19, #0x10]
L0127  ldr      x9, [x22]
L0128  add      w10, w10, #1
L0129  str      w10, [x19, #0x1c]
L0130  cbz      x8, L0183
L0131  ldrsw    x10, [x19, #0x18]
L0132  ldr      w11, [x8, #0x18]
L0133  cmp      w10, w11
L0134  b.hs     L0141
L0135  add      w9, w10, #1
L0136  add      x8, x8, x10, lsl #2
L0137  mov      w10, #8
L0138  str      w9, [x19, #0x18]
L0139  str      w10, [x8, #0x20]
L0140  b        L0147
L0141  ldr      x8, [x9, #0x20]
L0142  mov      w1, #8
L0143  mov      x0, x19
L0144  ldr      x8, [x8, #0xc0]
L0145  ldr      x2, [x8, #0x70]
L0146  bl       ext_0008
L0147  ldr      x0, [x23]
L0148  bl       ext_0009
L0149  cbz      x0, L0183
L0150  mov      x1, xzr
L0151  bl       TeamChallengeDataMgr::IsInTeam@M11518
L0152  tbz      w0, #0, L0176
L0153  cbz      x19, L0183
L0154  ldr      w10, [x19, #0x1c]
L0155  ldr      x8, [x19, #0x10]
L0156  ldr      x9, [x22]
L0157  add      w10, w10, #1
L0158  str      w10, [x19, #0x1c]
L0159  cbz      x8, L0183
L0160  ldrsw    x10, [x19, #0x18]
L0161  ldr      w11, [x8, #0x18]
L0162  cmp      w10, w11
L0163  b.hs     L0170
L0164  add      w9, w10, #1
L0165  add      x8, x8, x10, lsl #2
L0166  mov      w10, #9
L0167  str      w9, [x19, #0x18]
L0168  str      w10, [x8, #0x20]
L0169  b        L0176
L0170  ldr      x8, [x9, #0x20]
L0171  mov      w1, #9
L0172  mov      x0, x19
L0173  ldr      x8, [x8, #0xc0]
L0174  ldr      x2, [x8, #0x70]
L0175  bl       ext_0008
L0176  mov      x0, x19
L0177  ldp      x19, x30, [sp, #0x40]
L0178  ldp      x21, x20, [sp, #0x30]
L0179  ldp      x23, x22, [sp, #0x20]
L0180  ldp      x25, x24, [sp, #0x10]
L0181  ldr      x26, [sp], #0x50
L0182  ret
L0183  bl       ext_0010

; 2286  C4Game.ChatSys::HandleChatNotifySpeak
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x6b0
L0007  adrp     x24, ext_0000
L0008  adrp     x22, ext_0001
L0009  adrp     x23, ext_0002
L0010  ldrb     w8, [x24, #0x520]
L0011  ldr      x22, [x22, #0xe0]
L0012  ldr      x23, [x23, #0xe08]
L0013  mov      x20, x2
L0014  mov      w21, w1
L0015  mov      x19, x0
L0016  tbnz     w8, #0, L0079
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0x338]
L0019  bl       ext_0004
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #0xd8]
L0022  bl       ext_0004
L0023  adrp     x0, ext_0006
L0024  ldr      x0, [x0, #0x560]
L0025  bl       ext_0004
L0026  adrp     x0, ext_0001
L0027  ldr      x0, [x0, #0xe8]
L0028  bl       ext_0004
L0029  adrp     x0, ext_0001
L0030  ldr      x0, [x0, #0xe0]
L0031  bl       ext_0004
L0032  adrp     x0, ext_0007
L0033  ldr      x0, [x0, #0x918]
L0034  bl       ext_0004
L0035  adrp     x0, ext_0001
L0036  ldr      x0, [x0]
L0037  bl       ext_0004
L0038  adrp     x0, ext_0001
L0039  ldr      x0, [x0, #8]
L0040  bl       ext_0004
L0041  adrp     x0, ext_0005
L0042  ldr      x0, [x0, #0x998]
L0043  bl       ext_0004
L0044  adrp     x0, ext_0008
L0045  ldr      x0, [x0, #0x2f0]
L0046  bl       ext_0004
L0047  adrp     x0, ext_0005
L0048  ldr      x0, [x0, #0x5e0]
L0049  bl       ext_0004
L0050  adrp     x0, ext_0008
L0051  ldr      x0, [x0, #0x2f8]
L0052  bl       ext_0004
L0053  adrp     x0, ext_0001
L0054  ldr      x0, [x0, #0xf0]
L0055  bl       ext_0004
L0056  adrp     x0, ext_0009
L0057  ldr      x0, [x0, #0xbe0]
L0058  bl       ext_0004
L0059  adrp     x0, ext_0009
L0060  ldr      x0, [x0, #0xbf0]
L0061  bl       ext_0004
L0062  adrp     x0, ext_0010
L0063  ldr      x0, [x0, #0xa80]
L0064  bl       ext_0004
L0065  adrp     x0, ext_0001
L0066  ldr      x0, [x0, #0xf8]
L0067  bl       ext_0004
L0068  adrp     x0, ext_0005
L0069  ldr      x0, [x0, #0xe28]
L0070  bl       ext_0004
L0071  adrp     x0, ext_0002
L0072  ldr      x0, [x0, #0xe08]
L0073  bl       ext_0004
L0074  adrp     x0, ext_0007
L0075  ldr      x0, [x0, #0xb38]
L0076  bl       ext_0004
L0077  mov      w8, #1
L0078  strb     w8, [x24, #0x520]
L0079  adrp     x24, ext_0005
L0080  ldr      x24, [x24, #0x998]
L0081  add      x0, sp, #0x3d0
L0082  mov      w2, #0xf0
L0083  mov      w1, wzr
L0084  str      xzr, [sp, #0x4c8]
L0085  str      xzr, [sp, #0x4c0]
L0086  bl       ext_0011
L0087  ldr      x0, [x23]
L0088  ldr      x22, [x22]
L0089  ldr      w8, [x0, #0xe0]
L0090  cbnz     w8, L0092
L0091  bl       ext_0012
L0092  mov      x0, x22
L0093  mov      x1, xzr
L0094  bl       ext_0013
L0095  ldr      x8, [x24]
L0096  mov      x22, x0
L0097  ldr      w9, [x8, #0xe0]
L0098  cbnz     w9, L0101
L0099  mov      x0, x8
L0100  bl       ext_0012
L0101  mov      w0, w21
L0102  mov      x1, x20
L0103  mov      x2, x22
L0104  bl       DodUtil::CheckHaveError@M2462
L0105  tbnz     w0, #0, L0489
L0106  adrp     x8, ext_0005
L0107  ldr      x8, [x8, #0xd8]
L0108  ldr      x0, [x8]
L0109  bl       ext_0014
L0110  cbz      x0, L0497
L0111  ldr      x8, [x0, #0x48]
L0112  cbz      x8, L0489
L0113  mov      x0, x19
L0114  bl       ChatSys::InitHasReadGuildWarChatID@M2283
L0115  cbz      x20, L0497
L0116  ldr      x8, [x20, #0x18]
L0117  cbz      x8, L0497
L0118  ldr      x24, [x8, #0x7e0]
L0119  cbz      x24, L0497
L0120  ldr      x8, [x24, #0x10]
L0121  cbz      x8, L0497
L0122  ldr      w8, [x8, #0x10]
L0123  cbz      w8, L0131
L0124  mov      x0, xzr
L0125  bl       UISys::get_Mgr@M26000
L0126  cbz      x0, L0497
L0127  ldr      x1, [x24, #0x10]
L0128  mov      x2, xzr
L0129  bl       UIManager::ShowTipMsg@M305
L0130  b        L0489
L0131  ldr      x8, [x19, #0x48]
L0132  cbz      x8, L0497
L0133  ldp      w2, w9, [x8, #0x18]
L0134  add      w9, w9, #1
L0135  cmp      w2, #1
L0136  stp      wzr, w9, [x8, #0x18]
L0137  b.lt     L0142
L0138  ldr      x0, [x8, #0x10]
L0139  mov      w1, wzr
L0140  mov      x3, xzr
L0141  bl       ext_0015
L0142  ldrb     w8, [x24, #0x19]
L0143  cbz      w8, L0309
L0144  str      wzr, [sp, #0xc]
L0145  adrp     x27, ext_0001
L0146  adrp     x28, ext_0005
L0147  adrp     x29, ext_0001
L0148  adrp     x22, ext_0003
L0149  ldr      x27, [x27, #0xe8]
L0150  ldr      x28, [x28, #0xe28]
L0151  ldr      x29, [x29, #0xf8]
L0152  ldr      x22, [x22, #0x338]
L0153  mov      x26, xzr
L0154  mov      w25, wzr
L0155  mov      w23, wzr
L0156  ldr      x8, [x24, #0x20]
L0157  cbz      x8, L0497
L0158  ldr      w9, [x8, #0x18]
L0159  cmp      x26, x9
L0160  b.hs     L0498
L0161  add      x8, x8, x26, lsl #3
L0162  ldr      x0, [x27]
L0163  ldr      x20, [x8, #0x20]
L0164  bl       ext_0016
L0165  mov      x1, xzr
L0166  mov      x21, x0
L0167  bl       ext_0017
L0168  ldr      x0, [x28]
L0169  str      x21, [sp, #0x4c0]
L0170  ldr      w8, [x0, #0xe0]
L0171  cbnz     w8, L0173
L0172  bl       ext_0012
L0173  ldr      x2, [x29]
L0174  add      x1, sp, #0x4c0
L0175  mov      x0, x20
L0176  bl       ext_0018
L0177  ldr      x8, [sp, #0x4c0]
L0178  cbz      x8, L0304
L0179  ldr      x0, [x22]
L0180  bl       ext_0014
L0181  ldr      x8, [sp, #0x4c0]
L0182  cbz      x8, L0497
L0183  ldr      x8, [x8, #0x20]
L0184  cbz      x8, L0497
L0185  cbz      x0, L0497
L0186  ldr      x1, [x8, #0x18]
L0187  mov      x2, xzr
L0188  bl       FriendMgr::IsInBlackList@M7058
L0189  tbnz     w0, #0, L0304
L0190  ldr      x20, [sp, #0x4c0]
L0191  cbz      x20, L0497
L0192  ldr      w1, [x20, #0x14]
L0193  mov      x0, x19
L0194  bl       ChatSys::GetChatId@M2297
L0195  mov      w2, w0
L0196  add      x0, sp, #0x3d0
L0197  mov      x1, x20
L0198  bl       ChatData::.ctor@M2242
L0199  ldr      x21, [sp, #0x490]
L0200  ldr      w20, [sp, #0x3d0]
L0201  add      x0, sp, #0x2e0
L0202  add      x1, sp, #0x3d0
L0203  mov      w2, #0xf0
L0204  bl       ext_0019
L0205  add      x1, sp, #0x2e0
L0206  mov      x0, x19
L0207  bl       ChatSys::IsDuplicateChatData@M2287
L0208  tbnz     w0, #0, L0304
L0209  cmp      w20, #5
L0210  csinc    x8, x21, xzr, ne
L0211  cmp      w20, #3
L0212  csel     x8, x8, xzr, eq
L0213  cmp      w20, #9
L0214  mov      w9, #9
L0215  add      x0, sp, #0x1f0
L0216  add      x1, sp, #0x3d0
L0217  mov      w2, #0xf0
L0218  csel     x20, x9, x8, eq
L0219  bl       ext_0019
L0220  add      x2, sp, #0x1f0
L0221  mov      x0, x19
L0222  mov      x1, x20
L0223  bl       ChatSys::AddUnRead@M2298
L0224  ldr      x20, [x19, #0x48]
L0225  add      x0, sp, #0x100
L0226  add      x1, sp, #0x3d0
L0227  mov      w2, #0xf0
L0228  bl       ext_0019
L0229  cbz      x20, L0497
L0230  adrp     x8, ext_0001
L0231  ldr      x8, [x8, #0xf0]
L0232  add      x0, sp, #0x4d0
L0233  add      x1, sp, #0x100
L0234  mov      w2, #0xf0
L0235  ldr      x21, [x8]
L0236  bl       ext_0019
L0237  ldr      w9, [x20, #0x1c]
L0238  ldr      x8, [x20, #0x10]
L0239  add      w9, w9, #1
L0240  str      w9, [x20, #0x1c]
L0241  cbz      x8, L0497
L0242  ldrsw    x9, [x20, #0x18]
L0243  ldr      w10, [x8, #0x18]
L0244  cmp      w9, w10
L0245  b.hs     L0255
L0246  mov      w11, #0xf0
L0247  madd     x8, x9, x11, x8
L0248  add      w10, w9, #1
L0249  add      x0, x8, #0x20
L0250  add      x1, sp, #0x4d0
L0251  mov      w2, #0xf0
L0252  str      w10, [x20, #0x18]
L0253  bl       ext_0019
L0254  b        L0266
L0255  ldr      x8, [x21, #0x20]
L0256  add      x0, sp, #0x5c0
L0257  add      x1, sp, #0x4d0
L0258  mov      w2, #0xf0
L0259  ldr      x8, [x8, #0xc0]
L0260  ldr      x21, [x8, #0x70]
L0261  bl       ext_0019
L0262  add      x1, sp, #0x5c0
L0263  mov      x0, x20
L0264  mov      x2, x21
L0265  bl       ext_0020
L0266  add      x0, sp, #0x10
L0267  add      x1, sp, #0x3d0
L0268  mov      w2, #0xf0
L0269  bl       ext_0019
L0270  add      x1, sp, #0x10
L0271  mov      x0, x19
L0272  bl       ChatSys::AddChatData@M2289
L0273  ldr      w8, [sp, #0x3d0]
L0274  cmp      w8, #3
L0275  b.eq     L0286
L0276  cmp      w8, #5
L0277  b.eq     L0288
L0278  cmp      w8, #7
L0279  b.ne     L0303
L0280  ldr      w1, [sp, #0x400]
L0281  mov      x0, x19
L0282  bl       ChatSys::CheckIsUnReadGuildWarChatID@M2284
L0283  mov      w8, #1
L0284  str      w8, [sp, #0xc]
L0285  b        L0304
L0286  mov      w25, #1
L0287  b        L0304
L0288  ldr      x8, [sp, #0x4b8]
L0289  cbz      x8, L0497
L0290  ldrb     w8, [x8, #0x58]
L0291  and      w8, w8, #0xfe
L0292  cmp      w8, #4
L0293  b.ne     L0303
L0294  adrp     x8, ext_0006
L0295  ldr      x8, [x8, #0x560]
L0296  ldr      x0, [x8]
L0297  bl       ext_0014
L0298  cbz      x0, L0497
L0299  mov      w1, #1
L0300  mov      x2, xzr
L0301  bl       ConvoyDataMgr::RefreshChatRed@M5365
L0302  b        L0304
L0303  mov      w23, #1
L0304  ldrb     w8, [x24, #0x19]
L0305  add      x26, x26, #1
L0306  cmp      x26, x8
L0307  b.lo     L0156
L0308  b        L0312
L0309  str      wzr, [sp, #0xc]
L0310  mov      w23, wzr
L0311  mov      w25, wzr
L0312  ldr      x0, [x19, #0x68]
L0313  cbz      x0, L0497
L0314  adrp     x8, ext_0001
L0315  ldr      x8, [x8, #8]
L0316  ldr      x1, [x8]
L0317  bl       ext_0021
L0318  cmp      w0, #1
L0319  b.lt     L0332
L0320  ldr      x0, [x19, #0x68]
L0321  cbz      x0, L0497
L0322  adrp     x8, ext_0001
L0323  ldr      x8, [x8]
L0324  add      x2, sp, #0x4c8
L0325  mov      w1, #5
L0326  ldr      x3, [x8]
L0327  bl       ext_0022
L0328  tbz      w0, #0, L0332
L0329  ldr      x1, [sp, #0x4c8]
L0330  mov      x0, x19
L0331  bl       ChatSys::AddGuildUnRead@M2299
L0332  adrp     x24, ext_0005
L0333  adrp     x22, ext_0008
L0334  adrp     x21, ext_0008
L0335  ldr      x24, [x24, #0x5e0]
L0336  ldr      x22, [x22, #0x2f0]
L0337  ldr      x21, [x21, #0x2f8]
L0338  tbz      w25, #0, L0370
L0339  ldr      x0, [x24]
L0340  ldr      w8, [x0, #0xe0]
L0341  cbnz     w8, L0343
L0342  bl       ext_0012
L0343  ldr      x0, [x22]
L0344  bl       ext_0023
L0345  cbz      x0, L0497
L0346  ldr      x8, [x0]
L0347  ldr      x1, [x21]
L0348  mov      x20, x0
L0349  ldrh     w9, [x8, #0x12e]
L0350  cbz      x9, L0359
L0351  ldr      x10, [x8, #0xb0]
L0352  add      x10, x10, #8
L0353  ldur     x11, [x10, #-8]
L0354  cmp      x11, x1
L0355  b.eq     L0363
L0356  subs     x9, x9, #1
L0357  add      x10, x10, #0x10
L0358  b.ne     L0353
L0359  mov      w2, #0x10
L0360  mov      x0, x20
L0361  bl       ext_0024
L0362  b        L0367
L0363  ldr      w9, [x10]
L0364  add      w9, w9, #0x10
L0365  add      x8, x8, w9, sxtw #4
L0366  add      x0, x8, #0x138
L0367  ldp      x8, x1, [x0]
L0368  mov      x0, x20
L0369  blr      x8
L0370  tbz      w23, #0, L0402
L0371  ldr      x0, [x24]
L0372  ldr      w8, [x0, #0xe0]
L0373  cbnz     w8, L0375
L0374  bl       ext_0012
L0375  ldr      x0, [x22]
L0376  bl       ext_0023
L0377  cbz      x0, L0497
L0378  ldr      x8, [x0]
L0379  ldr      x1, [x21]
L0380  mov      x20, x0
L0381  ldrh     w9, [x8, #0x12e]
L0382  cbz      x9, L0391
L0383  ldr      x10, [x8, #0xb0]
L0384  add      x10, x10, #8
L0385  ldur     x11, [x10, #-8]
L0386  cmp      x11, x1
L0387  b.eq     L0395
L0388  subs     x9, x9, #1
L0389  add      x10, x10, #0x10
L0390  b.ne     L0385
L0391  mov      w2, #0x11
L0392  mov      x0, x20
L0393  bl       ext_0024
L0394  b        L0399
L0395  ldr      w9, [x10]
L0396  add      w9, w9, #0x11
L0397  add      x8, x8, w9, sxtw #4
L0398  add      x0, x8, #0x138
L0399  ldp      x8, x1, [x0]
L0400  mov      x0, x20
L0401  blr      x8
L0402  ldr      w8, [sp, #0xc]
L0403  tbz      w8, #0, L0448
L0404  adrp     x8, ext_0007
L0405  ldr      x8, [x8, #0x918]
L0406  ldr      x0, [x8]
L0407  bl       ext_0025
L0408  cbz      x0, L0497
L0409  mov      x1, xzr
L0410  bl       AssociationWarDataMgr::GetBaseRedNote@M3779
L0411  cbz      x0, L0497
L0412  adrp     x8, ext_0007
L0413  ldr      x8, [x8, #0xb38]
L0414  mov      w1, #2
L0415  mov      x3, xzr
L0416  ldr      x2, [x8]
L0417  bl       RedNoteBaseItem::GetDynamicChild@M19481
L0418  ldr      x8, [x19, #0xc8]
L0419  cbz      x8, L0497
L0420  cbz      x0, L0497
L0421  ldr      w8, [x8, #0x18]
L0422  mov      x2, xzr
L0423  cmp      w8, #0
L0424  cset     w1, gt
L0425  bl       RedNoteBaseItem::set_SelfNote@M19475
L0426  ldr      x0, [x24]
L0427  ldr      w8, [x0, #0xe0]
L0428  cbnz     w8, L0430
L0429  bl       ext_0012
L0430  ldr      x0, [x22]
L0431  bl       ext_0023
L0432  cbz      x0, L0497
L0433  ldr      x8, [x0]
L0434  ldr      x1, [x21]
L0435  mov      x19, x0
L0436  ldrh     w9, [x8, #0x12e]
L0437  cbz      x9, L0446
L0438  ldr      x10, [x8, #0xb0]
L0439  add      x10, x10, #8
L0440  ldur     x11, [x10, #-8]
L0441  cmp      x11, x1
L0442  b.eq     L0479
L0443  subs     x9, x9, #1
L0444  add      x10, x10, #0x10
L0445  b.ne     L0440
L0446  mov      w2, #0x12
L0447  b        L0476
L0448  ldr      x8, [x19, #0x48]
L0449  cbz      x8, L0497
L0450  ldr      w8, [x8, #0x18]
L0451  cmp      w8, #1
L0452  b.lt     L0489
L0453  mov      w8, #1
L0454  strb     w8, [x19, #0x5c]
L0455  ldr      x0, [x24]
L0456  ldr      w8, [x0, #0xe0]
L0457  cbnz     w8, L0459
L0458  bl       ext_0012
L0459  ldr      x0, [x22]
L0460  bl       ext_0023
L0461  cbz      x0, L0497
L0462  ldr      x8, [x0]
L0463  ldr      x1, [x21]
L0464  mov      x19, x0
L0465  ldrh     w9, [x8, #0x12e]
L0466  cbz      x9, L0475
L0467  ldr      x10, [x8, #0xb0]
L0468  add      x10, x10, #8
L0469  ldur     x11, [x10, #-8]
L0470  cmp      x11, x1
L0471  b.eq     L0482
L0472  subs     x9, x9, #1
L0473  add      x10, x10, #0x10
L0474  b.ne     L0469
L0475  mov      w2, #5
L0476  mov      x0, x19
L0477  bl       ext_0024
L0478  b        L0486
L0479  ldr      w9, [x10]
L0480  add      w9, w9, #0x12
L0481  b        L0484
L0482  ldr      w9, [x10]
L0483  add      w9, w9, #5
L0484  add      x8, x8, w9, sxtw #4
L0485  add      x0, x8, #0x138
L0486  ldp      x8, x1, [x0]
L0487  mov      x0, x19
L0488  blr      x8
L0489  add      sp, sp, #0x6b0
L0490  ldp      x29, x30, [sp, #0x50]
L0491  ldp      x20, x19, [sp, #0x40]
L0492  ldp      x22, x21, [sp, #0x30]
L0493  ldp      x24, x23, [sp, #0x20]
L0494  ldp      x26, x25, [sp, #0x10]
L0495  ldp      x28, x27, [sp], #0x60
L0496  ret
L0497  bl       ext_0026
L0498  bl       ext_0027

; 2287  C4Game.ChatSys::IsDuplicateChatData
L0000  sub      sp, sp, #0x130
L0001  stp      x28, x22, [sp, #0x100]
L0002  stp      x21, x20, [sp, #0x110]
L0003  stp      x19, x30, [sp, #0x120]
L0004  adrp     x22, ext_0000
L0005  adrp     x19, ext_0001
L0006  ldrb     w8, [x22, #0x521]
L0007  ldr      x19, [x19, #0x100]
L0008  mov      x21, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0034
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x108]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x110]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x118]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0x120]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0001
L0024  ldr      x0, [x0, #0x128]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0001
L0027  ldr      x0, [x0, #0x130]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0001
L0030  ldr      x0, [x0, #0x100]
L0031  bl       ext_0002
L0032  mov      w8, #1
L0033  strb     w8, [x22, #0x521]
L0034  ldr      x0, [x19]
L0035  stp      xzr, xzr, [sp, #0xf0]
L0036  bl       ext_0003
L0037  mov      x1, xzr
L0038  mov      x19, x0
L0039  bl       ext_0004
L0040  mov      x0, sp
L0041  mov      w2, #0xf0
L0042  mov      x1, x21
L0043  bl       ext_0005
L0044  cbz      x19, L0112
L0045  adrp     x21, ext_0001
L0046  adrp     x22, ext_0001
L0047  ldr      x21, [x21, #0x120]
L0048  ldr      x22, [x22, #0x118]
L0049  add      x0, x19, #0x10
L0050  mov      x1, sp
L0051  mov      w2, #0xf0
L0052  bl       ext_0005
L0053  ldr      w1, [x19, #0x10]
L0054  cmp      w1, #3
L0055  b.ne     L0080
L0056  ldr      x0, [x20, #0x30]
L0057  cbz      x0, L0112
L0058  adrp     x8, ext_0001
L0059  ldr      x8, [x8, #0x108]
L0060  ldr      x1, [x19, #0xd0]
L0061  add      x2, sp, #0xf0
L0062  ldr      x3, [x8]
L0063  bl       ext_0006
L0064  tbz      w0, #0, L0105
L0065  ldr      x0, [x21]
L0066  adrp     x21, ext_0001
L0067  ldr      x20, [sp, #0xf0]
L0068  ldr      x21, [x21, #0x130]
L0069  bl       ext_0003
L0070  ldr      x2, [x21]
L0071  mov      x1, x19
L0072  mov      x3, xzr
L0073  mov      x21, x0
L0074  bl       ext_0007
L0075  ldr      x2, [x22]
L0076  mov      x0, x20
L0077  mov      x1, x21
L0078  bl       ext_0008
L0079  b        L0106
L0080  ldr      x0, [x20, #0x10]
L0081  cbz      x0, L0112
L0082  adrp     x8, ext_0001
L0083  ldr      x8, [x8, #0x110]
L0084  add      x2, sp, #0xf8
L0085  ldr      x3, [x8]
L0086  bl       ext_0009
L0087  tbz      w0, #0, L0105
L0088  ldr      x0, [x21]
L0089  adrp     x21, ext_0001
L0090  ldr      x20, [sp, #0xf8]
L0091  ldr      x21, [x21, #0x128]
L0092  bl       ext_0003
L0093  ldr      x2, [x21]
L0094  mov      x1, x19
L0095  mov      x3, xzr
L0096  mov      x21, x0
L0097  bl       ext_0007
L0098  ldr      x2, [x22]
L0099  mov      x0, x20
L0100  mov      x1, x21
L0101  bl       ext_0008
L0102  tbz      w0, #0, L0105
L0103  mov      w0, #1
L0104  b        L0106
L0105  mov      w0, wzr
L0106  ldp      x19, x30, [sp, #0x120]
L0107  ldp      x21, x20, [sp, #0x110]
L0108  ldp      x28, x22, [sp, #0x100]
L0109  and      w0, w0, #1
L0110  add      sp, sp, #0x130
L0111  ret
L0112  bl       ext_0010

; 2289  C4Game.ChatSys::AddChatData
L0000  str      x28, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  sub      sp, sp, #0x3c0
L0004  ldrb     w8, [x1, #0x2e]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  add      x0, sp, #0x2d0
L0009  mov      w2, #0xf0
L0010  mov      x1, x20
L0011  bl       ext_0000
L0012  add      x1, sp, #0x2d0
L0013  mov      x0, x19
L0014  bl       ChatSys::IsDuplicateChatData@M2287
L0015  tbnz     w0, #0, L0042
L0016  add      x0, sp, #0x1e0
L0017  mov      w2, #0xf0
L0018  mov      x1, x20
L0019  bl       ext_0000
L0020  add      x1, sp, #0x1e0
L0021  mov      x0, x19
L0022  bl       ChatSys::AddChatDataToCombineQueue@M2296
L0023  ldr      w21, [x20]
L0024  cmp      w21, #3
L0025  b.ne     L0034
L0026  add      x0, sp, #0xf0
L0027  mov      w2, #0xf0
L0028  mov      x1, x20
L0029  bl       ext_0000
L0030  add      x1, sp, #0xf0
L0031  mov      x0, x19
L0032  bl       ChatSys::AddPrivateChatData@M2293
L0033  b        L0042
L0034  mov      x0, sp
L0035  mov      w2, #0xf0
L0036  mov      x1, x20
L0037  bl       ext_0000
L0038  mov      x2, sp
L0039  mov      x0, x19
L0040  mov      w1, w21
L0041  bl       ChatSys::AddChatDataToQueue@M2295
L0042  add      sp, sp, #0x3c0
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldr      x28, [sp], #0x30
L0046  ret

; 2324  C4Game.ChatSys::HandleChatMsgRes
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_0000
L0005  adrp     x22, ext_0001
L0006  adrp     x23, ext_0002
L0007  ldrb     w8, [x24, #0x541]
L0008  ldr      x22, [x22, #0x258]
L0009  ldr      x23, [x23, #0xe08]
L0010  mov      x20, x2
L0011  mov      w21, w1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0043
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x258]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x998]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #0x9f0]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0006
L0024  ldr      x0, [x0, #0x2f0]
L0025  bl       ext_0003
L0026  adrp     x0, ext_0004
L0027  ldr      x0, [x0, #0x5e0]
L0028  bl       ext_0003
L0029  adrp     x0, ext_0005
L0030  ldr      x0, [x0, #0x9f8]
L0031  bl       ext_0003
L0032  adrp     x0, ext_0006
L0033  ldr      x0, [x0, #0x2f8]
L0034  bl       ext_0003
L0035  adrp     x0, ext_0004
L0036  ldr      x0, [x0, #0xff0]
L0037  bl       ext_0003
L0038  adrp     x0, ext_0002
L0039  ldr      x0, [x0, #0xe08]
L0040  bl       ext_0003
L0041  mov      w8, #1
L0042  strb     w8, [x24, #0x541]
L0043  ldr      x0, [x23]
L0044  adrp     x23, ext_0004
L0045  ldr      x22, [x22]
L0046  ldr      w8, [x0, #0xe0]
L0047  ldr      x23, [x23, #0x998]
L0048  cbnz     w8, L0050
L0049  bl       ext_0007
L0050  mov      x0, x22
L0051  mov      x1, xzr
L0052  bl       ext_0008
L0053  ldr      x8, [x23]
L0054  mov      x22, x0
L0055  ldr      w9, [x8, #0xe0]
L0056  cbnz     w9, L0059
L0057  mov      x0, x8
L0058  bl       ext_0007
L0059  mov      w0, w21
L0060  mov      x1, x20
L0061  mov      x2, x22
L0062  bl       DodUtil::CheckHaveError@M2462
L0063  tbz      w0, #0, L0069
L0064  ldp      x19, x30, [sp, #0x30]
L0065  ldp      x21, x20, [sp, #0x20]
L0066  ldp      x23, x22, [sp, #0x10]
L0067  ldr      x24, [sp], #0x40
L0068  ret
L0069  cbz      x20, L0191
L0070  ldr      x8, [x20, #0x18]
L0071  cbz      x8, L0191
L0072  ldr      x22, [x8, #0x7d8]
L0073  cbz      x22, L0191
L0074  ldr      x8, [x22, #0x18]
L0075  cbz      x8, L0191
L0076  ldr      w8, [x8, #0x10]
L0077  cbz      w8, L0088
L0078  mov      x0, xzr
L0079  bl       UISys::get_Mgr@M26000
L0080  cbz      x0, L0191
L0081  ldr      x1, [x22, #0x18]
L0082  ldp      x19, x30, [sp, #0x30]
L0083  ldp      x21, x20, [sp, #0x20]
L0084  ldp      x23, x22, [sp, #0x10]
L0085  mov      x2, xzr
L0086  ldr      x24, [sp], #0x40
L0087  b        UIManager::ShowTipMsg@M305
L0088  ldrb     w8, [x22, #0x11]
L0089  adrp     x21, ext_0004
L0090  ldr      x21, [x21, #0x5e0]
L0091  cmp      w8, #3
L0092  b.ne     L0128
L0093  ldr      x0, [x21]
L0094  adrp     x20, ext_0005
L0095  ldr      w8, [x0, #0xe0]
L0096  ldr      x20, [x20, #0x9f0]
L0097  cbnz     w8, L0099
L0098  bl       ext_0007
L0099  ldr      x0, [x20]
L0100  bl       ext_0009
L0101  cbz      x0, L0191
L0102  adrp     x10, ext_0005
L0103  ldr      x8, [x0]
L0104  ldr      x10, [x10, #0x9f8]
L0105  mov      x20, x0
L0106  ldrh     w9, [x8, #0x12e]
L0107  ldr      x1, [x10]
L0108  cbz      x9, L0117
L0109  ldr      x10, [x8, #0xb0]
L0110  add      x10, x10, #8
L0111  ldur     x11, [x10, #-8]
L0112  cmp      x11, x1
L0113  b.eq     L0121
L0114  subs     x9, x9, #1
L0115  add      x10, x10, #0x10
L0116  b.ne     L0111
L0117  mov      w2, #0x23
L0118  mov      x0, x20
L0119  bl       ext_0010
L0120  b        L0125
L0121  ldr      w9, [x10]
L0122  add      w9, w9, #0x23
L0123  add      x8, x8, w9, sxtw #4
L0124  add      x0, x8, #0x138
L0125  ldp      x8, x1, [x0]
L0126  mov      x0, x20
L0127  blr      x8
L0128  ldr      x8, [x19, #0x50]
L0129  cbz      x8, L0135
L0130  ldr      x9, [x8, #0x18]
L0131  ldr      x0, [x8, #0x40]
L0132  ldr      x1, [x8, #0x28]
L0133  blr      x9
L0134  str      xzr, [x19, #0x50]
L0135  ldrb     w8, [x22, #0x10]
L0136  cmp      w8, #7
L0137  b.ne     L0148
L0138  adrp     x8, ext_0004
L0139  ldr      x8, [x8, #0xff0]
L0140  ldr      x0, [x8]
L0141  ldr      w8, [x0, #0xe0]
L0142  cbnz     w8, L0144
L0143  bl       ext_0007
L0144  mov      x0, xzr
L0145  bl       TimeUtil::GetServerSeconds@M2622
L0146  sxtw     x8, w0
L0147  str      x8, [x19, #0x90]
L0148  ldr      x0, [x21]
L0149  adrp     x20, ext_0006
L0150  ldr      w8, [x0, #0xe0]
L0151  ldr      x20, [x20, #0x2f0]
L0152  cbnz     w8, L0154
L0153  bl       ext_0007
L0154  ldr      x0, [x20]
L0155  bl       ext_0009
L0156  cbz      x0, L0191
L0157  adrp     x10, ext_0006
L0158  ldr      x8, [x0]
L0159  ldr      x10, [x10, #0x2f8]
L0160  mov      x20, x0
L0161  ldrh     w9, [x8, #0x12e]
L0162  ldr      x1, [x10]
L0163  cbz      x9, L0172
L0164  ldr      x10, [x8, #0xb0]
L0165  add      x10, x10, #8
L0166  ldur     x11, [x10, #-8]
L0167  cmp      x11, x1
L0168  b.eq     L0176
L0169  subs     x9, x9, #1
L0170  add      x10, x10, #0x10
L0171  b.ne     L0166
L0172  mov      w2, #0xf
L0173  mov      x0, x20
L0174  bl       ext_0010
L0175  b        L0180
L0176  ldr      w9, [x10]
L0177  add      w9, w9, #0xf
L0178  add      x8, x8, w9, sxtw #4
L0179  add      x0, x8, #0x138
L0180  ldp      x8, x1, [x0]
L0181  mov      x0, x20
L0182  blr      x8
L0183  mov      x0, x19
L0184  bl       ChatSys::SetLocalWorldShowIntervalTime@M2335
L0185  mov      x0, x19
L0186  ldp      x19, x30, [sp, #0x30]
L0187  ldp      x21, x20, [sp, #0x20]
L0188  ldp      x23, x22, [sp, #0x10]
L0189  ldr      x24, [sp], #0x40
L0190  b        ChatSys::SetLocalGuildShowIntervalTime@M2334
L0191  bl       ext_0011

; 2333  C4Game.ChatSys::RefreshIntervalTime
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x54a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x968]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0x268]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x54a]
L0014  ldr      w8, [x19, #0x88]
L0015  adrp     x20, ext_0003
L0016  ldr      x20, [x20, #0x268]
L0017  subs     w8, w8, #1
L0018  b.lt     L0033
L0019  mov      x0, xzr
L0020  str      w8, [x19, #0x88]
L0021  bl       UISys::get_Mgr@M26000
L0022  cbz      x0, L0067
L0023  ldr      x1, [x20]
L0024  bl       ext_0004
L0025  cbz      x0, L0035
L0026  ldr      w8, [x19, #0x58]
L0027  cmp      w8, #5
L0028  b.ne     L0035
L0029  ldr      w1, [x19, #0x88]
L0030  mov      x2, xzr
L0031  bl       ChatUI::SetInputWidgetSendIntervalTime@M29606
L0032  b        L0035
L0033  mov      x0, x19
L0034  bl       ChatSys::DestroyGuildSendTimer@M2281
L0035  ldr      w8, [x19, #0x78]
L0036  subs     w8, w8, #1
L0037  b.lt     L0053
L0038  mov      x0, xzr
L0039  str      w8, [x19, #0x78]
L0040  bl       UISys::get_Mgr@M26000
L0041  cbz      x0, L0067
L0042  ldr      x1, [x20]
L0043  bl       ext_0004
L0044  cbz      x0, L0064
L0045  ldr      w8, [x19, #0x58]
L0046  cmp      w8, #4
L0047  b.ne     L0064
L0048  ldr      w1, [x19, #0x78]
L0049  ldp      x19, x30, [sp, #0x10]
L0050  mov      x2, xzr
L0051  ldr      x20, [sp], #0x20
L0052  b        ChatUI::SetInputWidgetSendIntervalTime@M29606
L0053  ldr      x8, [x19, #0x70]
L0054  cbz      x8, L0064
L0055  adrp     x8, ext_0001
L0056  ldr      x8, [x8, #0x968]
L0057  ldr      x0, [x8]
L0058  bl       ext_0005
L0059  cbz      x0, L0067
L0060  ldr      x1, [x19, #0x70]
L0061  mov      x2, xzr
L0062  bl       GameTimerMgr::DestroyTimer@M2521
L0063  str      xzr, [x19, #0x70]
L0064  ldp      x19, x30, [sp, #0x10]
L0065  ldr      x20, [sp], #0x20
L0066  ret
L0067  bl       ext_0006

; 2335  C4Game.ChatSys::SetLocalWorldShowIntervalTime
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0x54c]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0x968]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0004
L0014  ldr      x0, [x0, #0x260]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x268]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0004
L0020  ldr      x0, [x0, #0x270]
L0021  bl       ext_0002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0x54c]
L0024  ldr      w8, [x19, #0x7c]
L0025  cmp      w8, #1
L0026  b.lt     L0085
L0027  ldr      w9, [x19, #0x58]
L0028  cmp      w9, #4
L0029  b.ne     L0085
L0030  mov      x20, x19
L0031  adrp     x21, ext_0003
L0032  ldr      x9, [x20, #0x70]!
L0033  ldr      x21, [x21, #0x968]
L0034  str      w8, [x20, #8]
L0035  cbz      x9, L0043
L0036  ldr      x0, [x21]
L0037  bl       ext_0005
L0038  cbz      x0, L0089
L0039  ldr      x1, [x20]
L0040  mov      x2, xzr
L0041  bl       GameTimerMgr::DestroyTimer@M2521
L0042  str      xzr, [x20]
L0043  mov      x0, xzr
L0044  bl       UISys::get_Mgr@M26000
L0045  cbz      x0, L0089
L0046  adrp     x8, ext_0004
L0047  ldr      x8, [x8, #0x268]
L0048  adrp     x23, ext_0001
L0049  adrp     x22, ext_0004
L0050  ldr      x1, [x8]
L0051  ldr      x23, [x23, #0xb28]
L0052  ldr      x22, [x22, #0x260]
L0053  bl       ext_0006
L0054  cbz      x0, L0061
L0055  ldr      w8, [x19, #0x58]
L0056  cmp      w8, #4
L0057  b.ne     L0061
L0058  ldr      w1, [x19, #0x78]
L0059  mov      x2, xzr
L0060  bl       ChatUI::SetInputWidgetSendIntervalTime@M29606
L0061  ldr      x0, [x21]
L0062  bl       ext_0005
L0063  ldr      x8, [x23]
L0064  mov      x21, x0
L0065  mov      x0, x8
L0066  bl       ext_0007
L0067  ldr      x2, [x22]
L0068  mov      x1, x19
L0069  mov      x3, xzr
L0070  mov      x22, x0
L0071  bl       ext_0008
L0072  cbz      x21, L0089
L0073  adrp     x8, ext_0004
L0074  ldr      x8, [x8, #0x270]
L0075  mov      x0, x21
L0076  mov      x1, x20
L0077  ldp      x19, x30, [sp, #0x20]
L0078  ldr      x2, [x8]
L0079  ldp      x21, x20, [sp, #0x10]
L0080  fmov     s0, #1.00000000
L0081  mov      x3, x22
L0082  mov      x4, xzr
L0083  ldp      x23, x22, [sp], #0x30
L0084  b        GameTimerMgr::CreateLoopTimer@M2512
L0085  ldp      x19, x30, [sp, #0x20]
L0086  ldp      x21, x20, [sp, #0x10]
L0087  ldp      x23, x22, [sp], #0x30
L0088  ret
L0089  bl       ext_0009

; 2337  C4Game.ChatSys::.ctor
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x28, ext_0000
L0007  adrp     x22, ext_0001
L0008  adrp     x20, ext_0001
L0009  adrp     x23, ext_0002
L0010  adrp     x29, ext_0002
L0011  adrp     x27, ext_0003
L0012  adrp     x26, ext_0004
L0013  adrp     x25, ext_0004
L0014  adrp     x21, ext_0001
L0015  adrp     x24, ext_0001
L0016  ldr      x22, [x22, #0x2c8]
L0017  ldr      x20, [x20, #0x2d0]
L0018  ldr      x23, [x23, #0xc48]
L0019  ldr      x29, [x29, #0xc50]
L0020  ldr      x27, [x27, #0xa00]
L0021  ldr      x26, [x26, #0x6e0]
L0022  ldr      x25, [x25, #0x6d8]
L0023  ldr      x21, [x21, #0x2d8]
L0024  ldr      x24, [x24, #0x2e0]
L0025  ldrb     w8, [x28, #0x54e]
L0026  mov      x19, x0
L0027  tbnz     w8, #0, L0084
L0028  adrp     x0, ext_0001
L0029  ldr      x0, [x0, #0x2e8]
L0030  bl       ext_0005
L0031  adrp     x0, ext_0001
L0032  ldr      x0, [x0, #0x2f0]
L0033  bl       ext_0005
L0034  adrp     x0, ext_0001
L0035  ldr      x0, [x0, #0x2e0]
L0036  bl       ext_0005
L0037  adrp     x0, ext_0003
L0038  ldr      x0, [x0, #0xa08]
L0039  bl       ext_0005
L0040  adrp     x0, ext_0001
L0041  ldr      x0, [x0, #0x2d0]
L0042  bl       ext_0005
L0043  adrp     x0, ext_0003
L0044  ldr      x0, [x0, #0xa00]
L0045  bl       ext_0005
L0046  adrp     x0, ext_0001
L0047  ldr      x0, [x0, #0x2f8]
L0048  bl       ext_0005
L0049  adrp     x0, ext_0001
L0050  ldr      x0, [x0, #0x2d8]
L0051  bl       ext_0005
L0052  adrp     x0, ext_0001
L0053  ldr      x0, [x0, #0x2c8]
L0054  bl       ext_0005
L0055  adrp     x0, ext_0004
L0056  ldr      x0, [x0, #0x6d8]
L0057  bl       ext_0005
L0058  adrp     x0, ext_0004
L0059  ldr      x0, [x0, #0x6e0]
L0060  bl       ext_0005
L0061  adrp     x0, ext_0001
L0062  ldr      x0, [x0, #0xc0]
L0063  bl       ext_0005
L0064  adrp     x0, ext_0006
L0065  ldr      x0, [x0, #0xe28]
L0066  bl       ext_0005
L0067  adrp     x0, ext_0002
L0068  ldr      x0, [x0, #0xc50]
L0069  bl       ext_0005
L0070  adrp     x0, ext_0001
L0071  ldr      x0, [x0, #0xb8]
L0072  bl       ext_0005
L0073  adrp     x0, ext_0002
L0074  ldr      x0, [x0, #0xc48]
L0075  bl       ext_0005
L0076  adrp     x0, ext_0001
L0077  ldr      x0, [x0, #0xb0]
L0078  bl       ext_0005
L0079  adrp     x0, ext_0006
L0080  ldr      x0, [x0, #0xa70]
L0081  bl       ext_0005
L0082  mov      w8, #1
L0083  strb     w8, [x28, #0x54e]
L0084  ldr      x0, [x22]
L0085  bl       ext_0007
L0086  ldr      x1, [x20]
L0087  mov      x20, x0
L0088  bl       ext_0008
L0089  str      x20, [x19, #0x10]
L0090  ldr      x0, [x23]
L0091  bl       ext_0007
L0092  ldr      x1, [x29]
L0093  mov      x20, x0
L0094  bl       ext_0009
L0095  str      x20, [x19, #0x18]
L0096  ldr      x0, [x27]
L0097  bl       ext_0007
L0098  adrp     x8, ext_0003
L0099  ldr      x8, [x8, #0xa08]
L0100  mov      x20, x0
L0101  ldr      x1, [x8]
L0102  bl       ext_0008
L0103  str      x20, [x19, #0x20]
L0104  ldr      x0, [x26]
L0105  bl       ext_0007
L0106  ldr      x1, [x25]
L0107  mov      x20, x0
L0108  bl       ext_0010
L0109  str      x20, [x19, #0x28]
L0110  ldr      x0, [x21]
L0111  bl       ext_0007
L0112  ldr      x1, [x24]
L0113  mov      x20, x0
L0114  bl       ext_0011
L0115  mov      w8, #0x3c
L0116  str      x20, [x19, #0x30]
L0117  str      w8, [x19, #0x38]
L0118  ldr      x0, [x21]
L0119  bl       ext_0007
L0120  ldr      x1, [x24]
L0121  mov      x20, x0
L0122  bl       ext_0011
L0123  str      x20, [x19, #0x40]
L0124  ldr      x0, [x23]
L0125  bl       ext_0007
L0126  ldr      x1, [x29]
L0127  mov      x20, x0
L0128  bl       ext_0009
L0129  str      x20, [x19, #0x48]
L0130  ldr      x0, [x26]
L0131  bl       ext_0007
L0132  ldr      x1, [x25]
L0133  mov      x20, x0
L0134  bl       ext_0010
L0135  str      x20, [x19, #0x60]
L0136  adrp     x8, ext_0001
L0137  ldr      x8, [x8, #0x2f8]
L0138  ldr      x0, [x8]
L0139  bl       ext_0007
L0140  adrp     x8, ext_0001
L0141  ldr      x8, [x8, #0x2f0]
L0142  mov      x20, x0
L0143  ldr      x1, [x8]
L0144  bl       ext_0008
L0145  str      x20, [x19, #0x68]
L0146  ldr      x0, [x26]
L0147  bl       ext_0007
L0148  ldr      x1, [x25]
L0149  mov      x20, x0
L0150  bl       ext_0010
L0151  str      x20, [x19, #0x98]
L0152  adrp     x23, ext_0006
L0153  ldr      x23, [x23, #0xa70]
L0154  ldr      x0, [x23]
L0155  bl       ext_0007
L0156  adrp     x22, ext_0006
L0157  ldr      x22, [x22, #0xe28]
L0158  mov      x20, x0
L0159  ldr      x1, [x22]
L0160  bl       ext_0012
L0161  str      x20, [x19, #0xb0]
L0162  adrp     x8, ext_0001
L0163  ldr      x8, [x8, #0xb0]
L0164  ldr      x0, [x8]
L0165  bl       ext_0007
L0166  adrp     x8, ext_0001
L0167  ldr      x8, [x8, #0xb8]
L0168  mov      x20, x0
L0169  ldr      x1, [x8]
L0170  bl       ext_0013
L0171  cbz      x20, L0320
L0172  adrp     x21, ext_0001
L0173  ldr      x21, [x21, #0xc0]
L0174  ldr      w10, [x20, #0x1c]
L0175  ldr      x8, [x20, #0x10]
L0176  ldr      x9, [x21]
L0177  add      w10, w10, #1
L0178  str      w10, [x20, #0x1c]
L0179  cbz      x8, L0320
L0180  ldrsw    x10, [x20, #0x18]
L0181  ldr      w11, [x8, #0x18]
L0182  cmp      w10, w11
L0183  b.hs     L0193
L0184  add      w11, w10, #1
L0185  add      x10, x8, x10, lsl #2
L0186  mov      w12, #1
L0187  str      w11, [x20, #0x18]
L0188  str      w12, [x10, #0x20]
L0189  ldr      w10, [x20, #0x1c]
L0190  add      w10, w10, #1
L0191  str      w10, [x20, #0x1c]
L0192  b        L0205
L0193  ldr      x8, [x9, #0x20]
L0194  mov      w1, #1
L0195  mov      x0, x20
L0196  ldr      x8, [x8, #0xc0]
L0197  ldr      x2, [x8, #0x70]
L0198  bl       ext_0014
L0199  ldr      w10, [x20, #0x1c]
L0200  ldr      x8, [x20, #0x10]
L0201  ldr      x9, [x21]
L0202  add      w10, w10, #1
L0203  str      w10, [x20, #0x1c]
L0204  cbz      x8, L0320
L0205  ldrsw    x10, [x20, #0x18]
L0206  ldr      w11, [x8, #0x18]
L0207  cmp      w10, w11
L0208  b.hs     L0218
L0209  add      w11, w10, #1
L0210  add      x10, x8, x10, lsl #2
L0211  mov      w12, #4
L0212  str      w11, [x20, #0x18]
L0213  str      w12, [x10, #0x20]
L0214  ldr      w10, [x20, #0x1c]
L0215  add      w10, w10, #1
L0216  str      w10, [x20, #0x1c]
L0217  b        L0230
L0218  ldr      x8, [x9, #0x20]
L0219  mov      w1, #4
L0220  mov      x0, x20
L0221  ldr      x8, [x8, #0xc0]
L0222  ldr      x2, [x8, #0x70]
L0223  bl       ext_0014
L0224  ldr      w10, [x20, #0x1c]
L0225  ldr      x8, [x20, #0x10]
L0226  ldr      x9, [x21]
L0227  add      w10, w10, #1
L0228  str      w10, [x20, #0x1c]
L0229  cbz      x8, L0320
L0230  ldrsw    x10, [x20, #0x18]
L0231  ldr      w11, [x8, #0x18]
L0232  cmp      w10, w11
L0233  b.hs     L0243
L0234  add      w11, w10, #1
L0235  add      x10, x8, x10, lsl #2
L0236  mov      w12, #3
L0237  str      w11, [x20, #0x18]
L0238  str      w12, [x10, #0x20]
L0239  ldr      w10, [x20, #0x1c]
L0240  add      w10, w10, #1
L0241  str      w10, [x20, #0x1c]
L0242  b        L0255
L0243  ldr      x8, [x9, #0x20]
L0244  mov      w1, #3
L0245  mov      x0, x20
L0246  ldr      x8, [x8, #0xc0]
L0247  ldr      x2, [x8, #0x70]
L0248  bl       ext_0014
L0249  ldr      w10, [x20, #0x1c]
L0250  ldr      x8, [x20, #0x10]
L0251  ldr      x9, [x21]
L0252  add      w10, w10, #1
L0253  str      w10, [x20, #0x1c]
L0254  cbz      x8, L0320
L0255  ldrsw    x10, [x20, #0x18]
L0256  ldr      w11, [x8, #0x18]
L0257  cmp      w10, w11
L0258  b.hs     L0268
L0259  add      w11, w10, #1
L0260  add      x10, x8, x10, lsl #2
L0261  mov      w12, #6
L0262  str      w11, [x20, #0x18]
L0263  str      w12, [x10, #0x20]
L0264  ldr      w10, [x20, #0x1c]
L0265  add      w10, w10, #1
L0266  str      w10, [x20, #0x1c]
L0267  b        L0280
L0268  ldr      x8, [x9, #0x20]
L0269  mov      w1, #6
L0270  mov      x0, x20
L0271  ldr      x8, [x8, #0xc0]
L0272  ldr      x2, [x8, #0x70]
L0273  bl       ext_0014
L0274  ldr      w10, [x20, #0x1c]
L0275  ldr      x8, [x20, #0x10]
L0276  ldr      x9, [x21]
L0277  add      w10, w10, #1
L0278  str      w10, [x20, #0x1c]
L0279  cbz      x8, L0320
L0280  ldrsw    x10, [x20, #0x18]
L0281  ldr      w11, [x8, #0x18]
L0282  adrp     x21, ext_0001
L0283  ldr      x21, [x21, #0x2e8]
L0284  cmp      w10, w11
L0285  b.hs     L0292
L0286  add      w9, w10, #1
L0287  add      x8, x8, x10, lsl #2
L0288  mov      w10, #0xa
L0289  str      w9, [x20, #0x18]
L0290  str      w10, [x8, #0x20]
L0291  b        L0298
L0292  ldr      x8, [x9, #0x20]
L0293  mov      w1, #0xa
L0294  mov      x0, x20
L0295  ldr      x8, [x8, #0xc0]
L0296  ldr      x2, [x8, #0x70]
L0297  bl       ext_0014
L0298  str      x20, [x19, #0xc0]
L0299  ldr      x0, [x23]
L0300  bl       ext_0007
L0301  ldr      x1, [x22]
L0302  mov      x20, x0
L0303  bl       ext_0012
L0304  str      x20, [x19, #0xc8]
L0305  ldr      x0, [x23]
L0306  bl       ext_0007
L0307  ldr      x1, [x22]
L0308  mov      x20, x0
L0309  bl       ext_0012
L0310  str      x20, [x19, #0xd0]
L0311  ldr      x1, [x21]
L0312  mov      x0, x19
L0313  ldp      x29, x30, [sp, #0x50]
L0314  ldp      x20, x19, [sp, #0x40]
L0315  ldp      x22, x21, [sp, #0x30]
L0316  ldp      x24, x23, [sp, #0x20]
L0317  ldp      x26, x25, [sp, #0x10]
L0318  ldp      x28, x27, [sp], #0x60
L0319  b        ext_0015
L0320  bl       ext_0016
