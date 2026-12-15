; 11878  C4Game.TourNetMgr::CSNotifyTourData
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x35a]
L0007  ldr      x21, [x21, #0xcc8]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xcc8]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0xcc8]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x35a]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0005
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0006
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0007
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0006
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbnz     w0, #0, L0063
L0048  cbz      x19, L0067
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0067
L0051  ldr      x19, [x8, #0x1390]
L0052  cbz      x19, L0063
L0053  adrp     x8, ext_0004
L0054  ldr      x8, [x8, #0xcc8]
L0055  ldr      x0, [x8]
L0056  bl       ext_0008
L0057  cbz      x0, L0067
L0058  mov      x1, x19
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  ldp      x23, x22, [sp], #0x30
L0062  b        TourDataMgr::RefreshTourData@M11867
L0063  ldp      x19, x30, [sp, #0x20]
L0064  ldp      x21, x20, [sp, #0x10]
L0065  ldp      x23, x22, [sp], #0x30
L0066  ret
L0067  bl       ext_0009

; 11879  C4Game.TourNetMgr::DrawQuickTourBootyReq
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0x35b]
L0006  ldr      x21, [x21, #0xe28]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0xed0]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xe28]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xe38]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0003
L0019  ldr      x0, [x0, #0xcd0]
L0020  bl       ext_0002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0x35b]
L0023  ldr      x0, [x21]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_0004
L0027  mov      w0, #0x3023
L0028  mov      x1, xzr
L0029  bl       ProtoUtil::BuildCSMsg@M19366
L0030  cbz      x0, L0066
L0031  ldr      x8, [x0, #0x18]
L0032  mov      x20, x0
L0033  cbz      x8, L0066
L0034  ldr      x8, [x8, #0x13a8]
L0035  cbz      x8, L0066
L0036  adrp     x9, ext_0001
L0037  ldr      x9, [x9, #0xe38]
L0038  mov      w10, #1
L0039  str      w10, [x8, #0x10]
L0040  adrp     x21, ext_0001
L0041  ldr      x0, [x9]
L0042  adrp     x22, ext_0003
L0043  ldr      x21, [x21, #0xed0]
L0044  ldr      x22, [x22, #0xcd0]
L0045  bl       ext_0005
L0046  ldr      x8, [x21]
L0047  mov      x21, x0
L0048  mov      x0, x8
L0049  bl       ext_0006
L0050  ldr      x2, [x22]
L0051  mov      x1, x19
L0052  mov      x3, xzr
L0053  mov      x22, x0
L0054  bl       CSMsgDelegate::.ctor@M19291
L0055  cbz      x21, L0066
L0056  mov      x0, x21
L0057  mov      x1, x20
L0058  ldp      x19, x30, [sp, #0x20]
L0059  ldp      x21, x20, [sp, #0x10]
L0060  mov      w2, #0x3024
L0061  mov      w4, #1
L0062  mov      x3, x22
L0063  mov      x5, xzr
L0064  ldr      x22, [sp], #0x30
L0065  b        GameClient::SendCSMsg@M19309
L0066  bl       ext_0007

; 11880  C4Game.TourNetMgr::DrawQuickTourBootyRes
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_0000
L0005  adrp     x21, ext_0001
L0006  adrp     x22, ext_0002
L0007  ldrb     w8, [x23, #0x35c]
L0008  ldr      x21, [x21, #0xcd8]
L0009  ldr      x22, [x22, #0xe08]
L0010  mov      x19, x2
L0011  mov      w20, w1
L0012  tbnz     w8, #0, L0060
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0xd8]
L0015  bl       ext_0004
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xcd8]
L0018  bl       ext_0004
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0xcb0]
L0021  bl       ext_0004
L0022  adrp     x0, ext_0003
L0023  ldr      x0, [x0, #0x998]
L0024  bl       ext_0004
L0025  adrp     x0, ext_0003
L0026  ldr      x0, [x0, #0x9d0]
L0027  bl       ext_0004
L0028  adrp     x0, ext_0005
L0029  ldr      x0, [x0, #0x528]
L0030  bl       ext_0004
L0031  adrp     x0, ext_0003
L0032  ldr      x0, [x0, #0x5e0]
L0033  bl       ext_0004
L0034  adrp     x0, ext_0003
L0035  ldr      x0, [x0, #0x9d8]
L0036  bl       ext_0004
L0037  adrp     x0, ext_0005
L0038  ldr      x0, [x0, #0x530]
L0039  bl       ext_0004
L0040  adrp     x0, ext_0002
L0041  ldr      x0, [x0, #0xbf0]
L0042  bl       ext_0004
L0043  adrp     x0, ext_0006
L0044  ldr      x0, [x0, #0x978]
L0045  bl       ext_0004
L0046  adrp     x0, ext_0003
L0047  ldr      x0, [x0, #0xff0]
L0048  bl       ext_0004
L0049  adrp     x0, ext_0002
L0050  ldr      x0, [x0, #0xe08]
L0051  bl       ext_0004
L0052  adrp     x0, ext_0007
L0053  ldr      x0, [x0, #0x9e8]
L0054  bl       ext_0004
L0055  adrp     x0, ext_0008
L0056  ldr      x0, [x0, #0xd60]
L0057  bl       ext_0004
L0058  mov      w8, #1
L0059  strb     w8, [x23, #0x35c]
L0060  ldr      x0, [x22]
L0061  adrp     x22, ext_0003
L0062  ldr      x21, [x21]
L0063  ldr      w8, [x0, #0xe0]
L0064  ldr      x22, [x22, #0x998]
L0065  cbnz     w8, L0067
L0066  bl       ext_0009
L0067  mov      x0, x21
L0068  mov      x1, xzr
L0069  bl       ext_0010
L0070  ldr      x8, [x22]
L0071  mov      x21, x0
L0072  ldr      w9, [x8, #0xe0]
L0073  cbnz     w9, L0076
L0074  mov      x0, x8
L0075  bl       ext_0009
L0076  mov      w0, w20
L0077  mov      x1, x19
L0078  mov      x2, x21
L0079  mov      x3, xzr
L0080  bl       DodUtil::CheckHaveError@M2462
L0081  tbnz     w0, #0, L0233
L0082  cbz      x19, L0238
L0083  ldr      x8, [x19, #0x18]
L0084  cbz      x8, L0238
L0085  ldr      x21, [x8, #0x13b0]
L0086  cbz      x21, L0238
L0087  ldr      x8, [x21, #0x10]
L0088  cbz      x8, L0238
L0089  ldr      w8, [x8, #0x10]
L0090  cbz      w8, L0101
L0091  mov      x0, xzr
L0092  bl       UISys::get_Mgr@M26000
L0093  cbz      x0, L0238
L0094  ldr      x1, [x21, #0x10]
L0095  ldp      x19, x30, [sp, #0x30]
L0096  ldp      x21, x20, [sp, #0x20]
L0097  ldp      x23, x22, [sp, #0x10]
L0098  mov      x2, xzr
L0099  add      sp, sp, #0x40
L0100  b        UIManager::ShowTipMsg@M305
L0101  adrp     x19, ext_0003
L0102  ldr      x19, [x19, #0xd8]
L0103  ldr      x0, [x19]
L0104  bl       ext_0011
L0105  cbz      x0, L0238
L0106  ldr      x8, [x0, #0x48]
L0107  cbz      x8, L0161
L0108  adrp     x8, ext_0006
L0109  ldr      x8, [x8, #0x978]
L0110  ldr      x0, [x8]
L0111  bl       ext_0012
L0112  cbz      x0, L0238
L0113  adrp     x8, ext_0001
L0114  ldr      x8, [x8, #0xcb0]
L0115  ldr      x1, [x8]
L0116  bl       ext_0013
L0117  ldr      x8, [x19]
L0118  mov      x19, x0
L0119  mov      x0, x8
L0120  bl       ext_0011
L0121  cbz      x0, L0238
L0122  ldr      x8, [x0, #0x48]
L0123  cbz      x8, L0238
L0124  adrp     x9, ext_0007
L0125  ldr      x9, [x9, #0x9e8]
L0126  adrp     x20, ext_0003
L0127  ldr      x20, [x20, #0xff0]
L0128  ldr      x8, [x8, #0x18]
L0129  ldr      x0, [x9]
L0130  adrp     x23, ext_0002
L0131  adrp     x22, ext_0008
L0132  ldr      x23, [x23, #0xbf0]
L0133  ldr      x22, [x22, #0xd60]
L0134  add      x1, sp, #8
L0135  str      x8, [sp, #8]
L0136  bl       ext_0014
L0137  ldr      x8, [x20]
L0138  mov      x20, x0
L0139  ldr      w9, [x8, #0xe0]
L0140  cbnz     w9, L0143
L0141  mov      x0, x8
L0142  bl       ext_0009
L0143  mov      x0, xzr
L0144  bl       TimeUtil::GetServerSeconds@M2622
L0145  ldr      x8, [x23]
L0146  str      w0, [sp, #4]
L0147  add      x1, sp, #4
L0148  mov      x0, x8
L0149  bl       ext_0014
L0150  ldr      x8, [x22]
L0151  mov      x2, x0
L0152  mov      x1, x20
L0153  mov      x3, xzr
L0154  mov      x0, x8
L0155  bl       ext_0015
L0156  cbz      x19, L0238
L0157  str      x0, [x19, #0x18]
L0158  mov      x0, x19
L0159  mov      x1, xzr
L0160  bl       BaseClientData::Save@M4070
L0161  adrp     x8, ext_0003
L0162  ldr      x8, [x8, #0x5e0]
L0163  adrp     x19, ext_0005
L0164  ldr      x0, [x8]
L0165  ldr      w8, [x0, #0xe0]
L0166  ldr      x19, [x19, #0x528]
L0167  cbnz     w8, L0169
L0168  bl       ext_0009
L0169  ldr      x0, [x19]
L0170  bl       ext_0016
L0171  cbz      x0, L0238
L0172  adrp     x10, ext_0005
L0173  ldr      x8, [x0]
L0174  ldr      x10, [x10, #0x530]
L0175  adrp     x20, ext_0003
L0176  mov      x19, x0
L0177  ldrh     w9, [x8, #0x12e]
L0178  ldr      x1, [x10]
L0179  ldr      x20, [x20, #0x9d0]
L0180  cbz      x9, L0189
L0181  ldr      x10, [x8, #0xb0]
L0182  add      x10, x10, #8
L0183  ldur     x11, [x10, #-8]
L0184  cmp      x11, x1
L0185  b.eq     L0193
L0186  subs     x9, x9, #1
L0187  add      x10, x10, #0x10
L0188  b.ne     L0183
L0189  mov      x0, x19
L0190  mov      w2, wzr
L0191  bl       ext_0017
L0192  b        L0196
L0193  ldrsw    x9, [x10]
L0194  add      x8, x8, x9, lsl #4
L0195  add      x0, x8, #0x138
L0196  ldp      x8, x1, [x0]
L0197  mov      x0, x19
L0198  blr      x8
L0199  ldr      x0, [x20]
L0200  bl       ext_0016
L0201  cbz      x0, L0238
L0202  adrp     x10, ext_0003
L0203  ldr      x8, [x0]
L0204  ldr      x10, [x10, #0x9d8]
L0205  ldr      x20, [x21, #0x18]
L0206  mov      x19, x0
L0207  ldrh     w9, [x8, #0x12e]
L0208  ldr      x1, [x10]
L0209  cbz      x9, L0218
L0210  ldr      x10, [x8, #0xb0]
L0211  add      x10, x10, #8
L0212  ldur     x11, [x10, #-8]
L0213  cmp      x11, x1
L0214  b.eq     L0222
L0215  subs     x9, x9, #1
L0216  add      x10, x10, #0x10
L0217  b.ne     L0212
L0218  mov      w2, #0xe
L0219  mov      x0, x19
L0220  bl       ext_0017
L0221  b        L0226
L0222  ldr      w9, [x10]
L0223  add      w9, w9, #0xe
L0224  add      x8, x8, w9, sxtw #4
L0225  add      x0, x8, #0x138
L0226  ldp      x8, x5, [x0]
L0227  mov      w2, #1
L0228  mov      w3, #1
L0229  mov      w4, #1
L0230  mov      x0, x19
L0231  mov      x1, x20
L0232  blr      x8
L0233  ldp      x19, x30, [sp, #0x30]
L0234  ldp      x21, x20, [sp, #0x20]
L0235  ldp      x23, x22, [sp, #0x10]
L0236  add      sp, sp, #0x40
L0237  ret
L0238  bl       ext_0018

; 11881  C4Game.TourNetMgr::DrawHangTourBootyReq
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0x35d]
L0006  ldr      x21, [x21, #0xe28]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0xed0]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xe28]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xe38]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0003
L0019  ldr      x0, [x0, #0xce0]
L0020  bl       ext_0002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0x35d]
L0023  ldr      x0, [x21]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_0004
L0027  mov      w0, #0x3021
L0028  mov      x1, xzr
L0029  bl       ProtoUtil::BuildCSMsg@M19366
L0030  cbz      x0, L0062
L0031  ldr      x8, [x0, #0x18]
L0032  mov      x20, x0
L0033  cbz      x8, L0062
L0034  adrp     x8, ext_0001
L0035  ldr      x8, [x8, #0xe38]
L0036  adrp     x21, ext_0001
L0037  adrp     x22, ext_0003
L0038  ldr      x0, [x8]
L0039  ldr      x21, [x21, #0xed0]
L0040  ldr      x22, [x22, #0xce0]
L0041  bl       ext_0005
L0042  ldr      x8, [x21]
L0043  mov      x21, x0
L0044  mov      x0, x8
L0045  bl       ext_0006
L0046  ldr      x2, [x22]
L0047  mov      x1, x19
L0048  mov      x3, xzr
L0049  mov      x22, x0
L0050  bl       CSMsgDelegate::.ctor@M19291
L0051  cbz      x21, L0062
L0052  mov      x0, x21
L0053  mov      x1, x20
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  mov      w2, #0x3022
L0057  mov      w4, #1
L0058  mov      x3, x22
L0059  mov      x5, xzr
L0060  ldr      x22, [sp], #0x30
L0061  b        GameClient::SendCSMsg@M19309
L0062  bl       ext_0007
