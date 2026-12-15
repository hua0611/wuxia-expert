; 7070  C4Game.FriendMgr::OnLoginData
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x21, #0x60a]
L0005  ldr      x20, [x20, #0xae8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0002
L0009  ldr      x0, [x0, #0x970]
L0010  bl       ext_0003
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xae8]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0002
L0015  ldr      x0, [x0, #0x978]
L0016  bl       ext_0003
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x60a]
L0019  ldr      x0, [x20]
L0020  bl       ext_0004
L0021  cbz      x0, L0050
L0022  bl       FriendNetMsgMgr::FriendDataReq@M7130
L0023  ldr      x0, [x20]
L0024  bl       ext_0004
L0025  cbz      x0, L0050
L0026  bl       FriendNetMsgMgr::FriendApplyListReq@M7122
L0027  ldr      x0, [x20]
L0028  bl       ext_0004
L0029  cbz      x0, L0050
L0030  bl       FriendNetMsgMgr::FriendBlackListReq@M7124
L0031  ldr      x0, [x20]
L0032  bl       ext_0004
L0033  cbz      x0, L0050
L0034  adrp     x20, ext_0002
L0035  ldr      x20, [x20, #0x978]
L0036  bl       FriendNetMsgMgr::FriendTiLiListReq@M7145
L0037  ldr      x0, [x20]
L0038  bl       ext_0004
L0039  cbz      x0, L0050
L0040  adrp     x8, ext_0002
L0041  ldr      x8, [x8, #0x970]
L0042  ldr      x1, [x8]
L0043  bl       ext_0005
L0044  cbz      x0, L0050
L0045  ldr      w8, [x0, #0x48]
L0046  str      w8, [x19, #0x48]
L0047  ldp      x19, x30, [sp, #0x10]
L0048  ldp      x21, x20, [sp], #0x20
L0049  ret
L0050  bl       ext_0006

; 7073  C4Game.FriendMgr::UpdateFriendData
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0x60d]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0041
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0xb48]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0x498]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0xab0]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0004
L0019  ldr      x0, [x0, #0xab8]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0005
L0022  ldr      x0, [x0, #0xf0]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0006
L0025  ldr      x0, [x0, #0x5e0]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0005
L0028  ldr      x0, [x0, #0xf8]
L0029  bl       ext_0002
L0030  adrp     x0, ext_0003
L0031  ldr      x0, [x0, #0x4a8]
L0032  bl       ext_0002
L0033  adrp     x0, ext_0003
L0034  ldr      x0, [x0, #0x4b0]
L0035  bl       ext_0002
L0036  adrp     x0, ext_0003
L0037  ldr      x0, [x0, #0x4b8]
L0038  bl       ext_0002
L0039  mov      w8, #1
L0040  strb     w8, [x21, #0x60d]
L0041  cbz      x20, L0208
L0042  ldrb     w8, [x20, #0x10]
L0043  cmp      w8, #1
L0044  b.ne     L0115
L0045  ldr      x8, [x19, #0x10]
L0046  cbz      x8, L0208
L0047  ldp      w2, w9, [x8, #0x18]
L0048  add      w9, w9, #1
L0049  cmp      w2, #1
L0050  stp      wzr, w9, [x8, #0x18]
L0051  b.lt     L0056
L0052  ldr      x0, [x8, #0x10]
L0053  mov      w1, wzr
L0054  mov      x3, xzr
L0055  bl       ext_0007
L0056  ldrh     w8, [x20, #0x16]
L0057  cbz      w8, L0101
L0058  adrp     x24, ext_0004
L0059  adrp     x25, ext_0003
L0060  ldr      x24, [x24, #0xab0]
L0061  ldr      x25, [x25, #0x4a8]
L0062  mov      x23, xzr
L0063  ldr      x8, [x20, #0x18]
L0064  cbz      x8, L0208
L0065  ldr      w9, [x8, #0x18]
L0066  cmp      x23, x9
L0067  b.hs     L0209
L0068  add      x8, x8, x23, lsl #3
L0069  ldr      x0, [x24]
L0070  ldr      x22, [x8, #0x20]
L0071  bl       ext_0008
L0072  mov      x1, x22
L0073  mov      x21, x0
L0074  bl       ContactsData::.ctor@M7111
L0075  ldr      x0, [x19, #0x10]
L0076  cbz      x0, L0208
L0077  ldr      w10, [x0, #0x1c]
L0078  ldr      x8, [x0, #0x10]
L0079  ldr      x9, [x25]
L0080  add      w10, w10, #1
L0081  str      w10, [x0, #0x1c]
L0082  cbz      x8, L0208
L0083  ldrsw    x10, [x0, #0x18]
L0084  ldr      w11, [x8, #0x18]
L0085  cmp      w10, w11
L0086  b.hs     L0092
L0087  add      w9, w10, #1
L0088  add      x8, x8, x10, lsl #3
L0089  str      w9, [x0, #0x18]
L0090  str      x21, [x8, #0x20]
L0091  b        L0097
L0092  ldr      x8, [x9, #0x20]
L0093  mov      x1, x21
L0094  ldr      x8, [x8, #0xc0]
L0095  ldr      x2, [x8, #0x70]
L0096  bl       ext_0009
L0097  ldrh     w8, [x20, #0x16]
L0098  add      x23, x23, #1
L0099  cmp      x23, x8
L0100  b.lo     L0063
L0101  adrp     x8, ext_0001
L0102  ldr      x8, [x8, #0xb48]
L0103  ldr      x0, [x8]
L0104  bl       ext_0010
L0105  cbz      x0, L0208
L0106  mov      w1, #8
L0107  bl       FriendCfgMgr::GetFriendConfig@M7039
L0108  cbz      x0, L0136
L0109  ldr      s0, [x0, #0x14]
L0110  fcvtzs   w8, s0
L0111  fcvtzu   w9, s0
L0112  fcmp     s0, #0.0
L0113  csel     w8, w8, w9, mi
L0114  b        L0137
L0115  ldrh     w8, [x20, #0x14]
L0116  ldr      w9, [x19, #0x48]
L0117  sub      w8, w8, w9
L0118  str      w8, [x19, #0x48]
L0119  ldrh     w8, [x20, #0x16]
L0120  cbz      w8, L0140
L0121  mov      x21, xzr
L0122  ldr      x8, [x20, #0x18]
L0123  cbz      x8, L0208
L0124  ldr      w9, [x8, #0x18]
L0125  cmp      x21, x9
L0126  b.hs     L0209
L0127  add      x8, x8, x21, lsl #3
L0128  ldr      x1, [x8, #0x20]
L0129  mov      x0, x19
L0130  bl       FriendMgr::UpdateFriendData@M7079
L0131  ldrh     w8, [x20, #0x16]
L0132  add      x21, x21, #1
L0133  cmp      x21, x8
L0134  b.lo     L0122
L0135  b        L0140
L0136  mov      w8, wzr
L0137  ldr      w9, [x19, #0x48]
L0138  sub      w8, w8, w9
L0139  str      w8, [x19, #0x48]
L0140  ldrh     w8, [x20, #0x12]
L0141  ldrh     w9, [x20, #0x14]
L0142  adrp     x10, ext_0003
L0143  ldr      x10, [x10, #0x498]
L0144  fmov     s0, w8
L0145  mov      v0.s[1], w9
L0146  str      d0, [x19, #0x40]
L0147  ldr      x0, [x10]
L0148  adrp     x21, ext_0004
L0149  ldr      x20, [x19, #0x10]
L0150  ldr      x21, [x21, #0xab8]
L0151  bl       ext_0008
L0152  ldr      x2, [x21]
L0153  mov      x1, x19
L0154  mov      x3, xzr
L0155  mov      x21, x0
L0156  bl       ext_0011
L0157  cbz      x20, L0208
L0158  adrp     x8, ext_0003
L0159  ldr      x8, [x8, #0x4b8]
L0160  adrp     x23, ext_0006
L0161  adrp     x22, ext_0005
L0162  mov      x0, x20
L0163  ldr      x2, [x8]
L0164  ldr      x23, [x23, #0x5e0]
L0165  ldr      x22, [x22, #0xf0]
L0166  mov      x1, x21
L0167  bl       ext_0012
L0168  mov      w1, #1
L0169  mov      x0, x19
L0170  bl       FriendMgr::CheckAllRedNote@M7085
L0171  ldr      x0, [x23]
L0172  ldr      w8, [x0, #0xe0]
L0173  cbnz     w8, L0175
L0174  bl       ext_0013
L0175  ldr      x0, [x22]
L0176  bl       ext_0014
L0177  cbz      x0, L0208
L0178  adrp     x10, ext_0005
L0179  ldr      x8, [x0]
L0180  ldr      x10, [x10, #0xf8]
L0181  mov      x19, x0
L0182  ldrh     w9, [x8, #0x12e]
L0183  ldr      x1, [x10]
L0184  cbz      x9, L0193
L0185  ldr      x10, [x8, #0xb0]
L0186  add      x10, x10, #8
L0187  ldur     x11, [x10, #-8]
L0188  cmp      x11, x1
L0189  b.eq     L0197
L0190  subs     x9, x9, #1
L0191  add      x10, x10, #0x10
L0192  b.ne     L0187
L0193  mov      w2, #1
L0194  mov      x0, x19
L0195  bl       ext_0015
L0196  b        L0201
L0197  ldr      w9, [x10]
L0198  add      w9, w9, #1
L0199  add      x8, x8, w9, sxtw #4
L0200  add      x0, x8, #0x138
L0201  ldp      x2, x1, [x0]
L0202  mov      x0, x19
L0203  ldp      x19, x30, [sp, #0x30]
L0204  ldp      x21, x20, [sp, #0x20]
L0205  ldp      x23, x22, [sp, #0x10]
L0206  ldp      x25, x24, [sp], #0x40
L0207  br       x2
L0208  bl       ext_0016
L0209  bl       ext_0017

; 7079  C4Game.FriendMgr::UpdateFriendData
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_0000
L0007  adrp     x22, ext_0001
L0008  ldrb     w8, [x20, #0x613]
L0009  ldr      x22, [x22, #0xab0]
L0010  mov      x21, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0039
L0013  adrp     x0, ext_0002
L0014  ldr      x0, [x0, #0x498]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0001
L0017  ldr      x0, [x0, #0xab0]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0001
L0020  ldr      x0, [x0, #0xab8]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0002
L0023  ldr      x0, [x0, #0x4a8]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0002
L0026  ldr      x0, [x0, #0x4b8]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0004
L0029  ldr      x0, [x0, #0x348]
L0030  bl       ext_0003
L0031  adrp     x0, ext_0004
L0032  ldr      x0, [x0, #0x350]
L0033  bl       ext_0003
L0034  adrp     x0, ext_0001
L0035  ldr      x0, [x0, #0xac0]
L0036  bl       ext_0003
L0037  mov      w8, #1
L0038  strb     w8, [x20, #0x613]
L0039  ldr      x0, [x22]
L0040  bl       ext_0005
L0041  mov      x1, x21
L0042  mov      x20, x0
L0043  bl       ContactsData::.ctor@M7111
L0044  ldr      x0, [x19, #0x10]
L0045  cbz      x0, L0131
L0046  adrp     x27, ext_0004
L0047  adrp     x25, ext_0002
L0048  adrp     x24, ext_0002
L0049  adrp     x23, ext_0001
L0050  adrp     x22, ext_0002
L0051  adrp     x26, ext_0001
L0052  ldr      x27, [x27, #0x350]
L0053  ldr      x25, [x25, #0x4a8]
L0054  ldr      x24, [x24, #0x498]
L0055  ldr      x23, [x23, #0xab8]
L0056  ldr      x22, [x22, #0x4b8]
L0057  ldr      x26, [x26, #0xac0]
L0058  mov      w21, wzr
L0059  ldr      w8, [x0, #0x18]
L0060  cmp      w21, w8
L0061  b.ge     L0075
L0062  cbz      x20, L0131
L0063  ldr      x2, [x27]
L0064  ldr      x28, [x20, #0x10]
L0065  mov      w1, w21
L0066  bl       ext_0006
L0067  cbz      x0, L0131
L0068  ldr      x8, [x0, #0x10]
L0069  cmp      x28, x8
L0070  b.eq     L0095
L0071  ldr      x0, [x19, #0x10]
L0072  add      w21, w21, #1
L0073  cbnz     x0, L0059
L0074  b        L0131
L0075  mov      w1, #1
L0076  mov      x0, x19
L0077  bl       FriendMgr::CheckAllRedNote@M7085
L0078  ldr      x0, [x19, #0x10]
L0079  cbz      x0, L0131
L0080  ldr      w10, [x0, #0x1c]
L0081  ldr      x8, [x0, #0x10]
L0082  ldr      x9, [x25]
L0083  add      w10, w10, #1
L0084  str      w10, [x0, #0x1c]
L0085  cbz      x8, L0131
L0086  ldrsw    x10, [x0, #0x18]
L0087  ldr      w11, [x8, #0x18]
L0088  cmp      w10, w11
L0089  b.hs     L0107
L0090  add      w9, w10, #1
L0091  add      x8, x8, x10, lsl #3
L0092  str      w9, [x0, #0x18]
L0093  str      x20, [x8, #0x20]
L0094  b        L0112
L0095  ldr      x0, [x19, #0x10]
L0096  cbz      x0, L0131
L0097  ldr      x3, [x26]
L0098  mov      w1, w21
L0099  mov      x2, x20
L0100  ldp      x19, x30, [sp, #0x50]
L0101  ldp      x21, x20, [sp, #0x40]
L0102  ldp      x23, x22, [sp, #0x30]
L0103  ldp      x25, x24, [sp, #0x20]
L0104  ldp      x27, x26, [sp, #0x10]
L0105  ldr      x28, [sp], #0x60
L0106  b        ext_0007
L0107  ldr      x8, [x9, #0x20]
L0108  mov      x1, x20
L0109  ldr      x8, [x8, #0xc0]
L0110  ldr      x2, [x8, #0x70]
L0111  bl       ext_0008
L0112  ldr      x0, [x24]
L0113  ldr      x20, [x19, #0x10]
L0114  bl       ext_0005
L0115  ldr      x2, [x23]
L0116  mov      x1, x19
L0117  mov      x3, xzr
L0118  mov      x21, x0
L0119  bl       ext_0009
L0120  cbz      x20, L0131
L0121  ldr      x2, [x22]
L0122  mov      x0, x20
L0123  mov      x1, x21
L0124  ldp      x19, x30, [sp, #0x50]
L0125  ldp      x21, x20, [sp, #0x40]
L0126  ldp      x23, x22, [sp, #0x30]
L0127  ldp      x25, x24, [sp, #0x20]
L0128  ldp      x27, x26, [sp, #0x10]
L0129  ldr      x28, [sp], #0x60
L0130  b        ext_0010
L0131  bl       ext_0011

; 7080  C4Game.FriendMgr::UpdateFriendTiLiList
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0x614]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0038
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x498]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0xab0]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0xf0]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x5e0]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0xf8]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0x4b0]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0001
L0028  ldr      x0, [x0, #0x4b8]
L0029  bl       ext_0002
L0030  adrp     x0, ext_0003
L0031  ldr      x0, [x0, #0xb08]
L0032  bl       ext_0002
L0033  adrp     x0, ext_0003
L0034  ldr      x0, [x0, #0xb10]
L0035  bl       ext_0002
L0036  mov      w8, #1
L0037  strb     w8, [x21, #0x614]
L0038  cbz      x20, L0187
L0039  ldrb     w8, [x20, #0x10]
L0040  cmp      w8, #1
L0041  b.ne     L0053
L0042  ldr      x8, [x19, #0x18]
L0043  cbz      x8, L0187
L0044  ldp      w2, w9, [x8, #0x18]
L0045  add      w9, w9, #1
L0046  cmp      w2, #1
L0047  stp      wzr, w9, [x8, #0x18]
L0048  b.lt     L0053
L0049  ldr      x0, [x8, #0x10]
L0050  mov      w1, wzr
L0051  mov      x3, xzr
L0052  bl       ext_0006
L0053  ldrb     w8, [x20, #0x11]
L0054  cbz      w8, L0078
L0055  adrp     x24, ext_0003
L0056  ldr      x24, [x24, #0xab0]
L0057  mov      x23, xzr
L0058  ldr      x8, [x20, #0x18]
L0059  cbz      x8, L0187
L0060  ldr      w9, [x8, #0x18]
L0061  cmp      x23, x9
L0062  b.hs     L0188
L0063  add      x8, x8, x23, lsl #3
L0064  ldr      x0, [x24]
L0065  ldr      x21, [x8, #0x20]
L0066  bl       ext_0007
L0067  mov      x1, x21
L0068  mov      x22, x0
L0069  bl       ContactsData::.ctor@M7113
L0070  ldr      x1, [x19, #0x18]
L0071  mov      x0, x19
L0072  mov      x2, x22
L0073  bl       FriendMgr::UpdateFriendData@M7081
L0074  ldrb     w8, [x20, #0x11]
L0075  add      x23, x23, #1
L0076  cmp      x23, x8
L0077  b.lo     L0058
L0078  adrp     x23, ext_0003
L0079  ldr      x23, [x23, #0xb10]
L0080  ldr      x20, [x19, #0x18]
L0081  ldr      x0, [x23]
L0082  ldr      w8, [x0, #0xe0]
L0083  cbnz     w8, L0086
L0084  bl       ext_0008
L0085  ldr      x0, [x23]
L0086  ldr      x8, [x0, #0xb8]
L0087  ldr      x21, [x8, #8]
L0088  cbnz     x21, L0109
L0089  adrp     x24, ext_0001
L0090  adrp     x21, ext_0003
L0091  ldr      w8, [x0, #0xe0]
L0092  ldr      x24, [x24, #0x498]
L0093  ldr      x21, [x21, #0xb08]
L0094  cbnz     w8, L0097
L0095  bl       ext_0008
L0096  ldr      x0, [x23]
L0097  ldr      x8, [x0, #0xb8]
L0098  ldr      x0, [x24]
L0099  ldr      x22, [x8]
L0100  bl       ext_0007
L0101  ldr      x2, [x21]
L0102  mov      x1, x22
L0103  mov      x3, xzr
L0104  mov      x21, x0
L0105  bl       ext_0009
L0106  ldr      x8, [x23]
L0107  ldr      x8, [x8, #0xb8]
L0108  str      x21, [x8, #8]
L0109  cbz      x20, L0187
L0110  adrp     x8, ext_0001
L0111  ldr      x8, [x8, #0x4b8]
L0112  adrp     x23, ext_0005
L0113  adrp     x22, ext_0004
L0114  mov      x0, x20
L0115  ldr      x2, [x8]
L0116  ldr      x23, [x23, #0x5e0]
L0117  ldr      x22, [x22, #0xf0]
L0118  mov      x1, x21
L0119  bl       ext_0010
L0120  mov      w1, #1
L0121  mov      x0, x19
L0122  bl       FriendMgr::CheckAllRedNote@M7085
L0123  ldr      x0, [x23]
L0124  ldr      w8, [x0, #0xe0]
L0125  cbnz     w8, L0127
L0126  bl       ext_0008
L0127  ldr      x0, [x22]
L0128  bl       ext_0011
L0129  cbz      x0, L0187
L0130  adrp     x20, ext_0004
L0131  ldr      x8, [x0]
L0132  ldr      x20, [x20, #0xf8]
L0133  mov      x19, x0
L0134  ldrh     w9, [x8, #0x12e]
L0135  ldr      x1, [x20]
L0136  cbz      x9, L0145
L0137  ldr      x10, [x8, #0xb0]
L0138  add      x10, x10, #8
L0139  ldur     x11, [x10, #-8]
L0140  cmp      x11, x1
L0141  b.eq     L0149
L0142  subs     x9, x9, #1
L0143  add      x10, x10, #0x10
L0144  b.ne     L0139
L0145  mov      w2, #1
L0146  mov      x0, x19
L0147  bl       ext_0012
L0148  b        L0153
L0149  ldr      w9, [x10]
L0150  add      w9, w9, #1
L0151  add      x8, x8, w9, sxtw #4
L0152  add      x0, x8, #0x138
L0153  ldp      x8, x1, [x0]
L0154  mov      x0, x19
L0155  blr      x8
L0156  ldr      x0, [x22]
L0157  bl       ext_0011
L0158  cbz      x0, L0187
L0159  ldr      x8, [x0]
L0160  ldr      x1, [x20]
L0161  mov      x19, x0
L0162  ldrh     w9, [x8, #0x12e]
L0163  cbz      x9, L0172
L0164  ldr      x10, [x8, #0xb0]
L0165  add      x10, x10, #8
L0166  ldur     x11, [x10, #-8]
L0167  cmp      x11, x1
L0168  b.eq     L0176
L0169  subs     x9, x9, #1
L0170  add      x10, x10, #0x10
L0171  b.ne     L0166
L0172  mov      w2, #5
L0173  mov      x0, x19
L0174  bl       ext_0012
L0175  b        L0180
L0176  ldr      w9, [x10]
L0177  add      w9, w9, #5
L0178  add      x8, x8, w9, sxtw #4
L0179  add      x0, x8, #0x138
L0180  ldp      x2, x1, [x0]
L0181  mov      x0, x19
L0182  ldp      x19, x30, [sp, #0x30]
L0183  ldp      x21, x20, [sp, #0x20]
L0184  ldp      x23, x22, [sp, #0x10]
L0185  ldr      x24, [sp], #0x40
L0186  br       x2
L0187  bl       ext_0013
L0188  bl       ext_0014

; 7081  C4Game.FriendMgr::UpdateFriendData
L0000  sub      sp, sp, #0x70
L0001  stp      x23, x22, [sp, #0x40]
L0002  stp      x21, x20, [sp, #0x50]
L0003  stp      x19, x30, [sp, #0x60]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0x615]
L0006  mov      x19, x2
L0007  mov      x20, x1
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0xf80]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xfa8]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xfb8]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0003
L0019  ldr      x0, [x0, #0x4a8]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0001
L0022  ldr      x0, [x0, #0xfe0]
L0023  bl       ext_0002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0x615]
L0026  stp      xzr, xzr, [sp, #0x28]
L0027  str      xzr, [sp, #0x20]
L0028  cbz      x20, L0094
L0029  adrp     x8, ext_0001
L0030  ldr      x8, [x8, #0xfe0]
L0031  adrp     x22, ext_0001
L0032  adrp     x23, ext_0003
L0033  adrp     x21, ext_0001
L0034  ldr      x1, [x8]
L0035  ldr      x22, [x22, #0xfa8]
L0036  ldr      x23, [x23, #0x4a8]
L0037  ldr      x21, [x21, #0xf80]
L0038  add      x8, sp, #8
L0039  mov      x0, x20
L0040  bl       ext_0004
L0041  ldur     q0, [sp, #8]
L0042  ldr      x8, [sp, #0x18]
L0043  str      q0, [sp, #0x20]
L0044  str      x8, [sp, #0x30]
L0045  ldr      x1, [x22]
L0046  add      x0, sp, #0x20
L0047  bl       ext_0005
L0048  tbz      w0, #0, L0063
L0049  ldr      x8, [sp, #0x30]
L0050  cbz      x8, L0092
L0051  cbz      x19, L0093
L0052  ldr      x9, [x8, #0x10]
L0053  ldr      x10, [x19, #0x10]
L0054  cmp      x9, x10
L0055  b.ne     L0045
L0056  mov      x1, x8
L0057  mov      x2, x19
L0058  bl       FriendMgr::CopyData@M7082
L0059  ldr      x1, [x21]
L0060  add      x0, sp, #0x20
L0061  bl       ext_0006
L0062  b        L0087
L0063  ldr      x1, [x21]
L0064  add      x0, sp, #0x20
L0065  bl       ext_0006
L0066  ldr      w10, [x20, #0x1c]
L0067  ldr      x8, [x20, #0x10]
L0068  ldr      x9, [x23]
L0069  add      w10, w10, #1
L0070  str      w10, [x20, #0x1c]
L0071  cbz      x8, L0094
L0072  ldrsw    x10, [x20, #0x18]
L0073  ldr      w11, [x8, #0x18]
L0074  cmp      w10, w11
L0075  b.hs     L0081
L0076  add      w9, w10, #1
L0077  add      x8, x8, x10, lsl #3
L0078  str      w9, [x20, #0x18]
L0079  str      x19, [x8, #0x20]
L0080  b        L0087
L0081  ldr      x8, [x9, #0x20]
L0082  mov      x0, x20
L0083  mov      x1, x19
L0084  ldr      x8, [x8, #0xc0]
L0085  ldr      x2, [x8, #0x70]
L0086  bl       ext_0007
L0087  ldp      x19, x30, [sp, #0x60]
L0088  ldp      x21, x20, [sp, #0x50]
L0089  ldp      x23, x22, [sp, #0x40]
L0090  add      sp, sp, #0x70
L0091  ret
L0092  bl       ext_0008
L0093  bl       ext_0008
L0094  bl       ext_0008
L0095  b        L0098
L0096  b        L0098
L0097  b        L0098
L0098  mov      x21, x0
L0099  cmp      w1, #1
L0100  b.ne     L0113
L0101  mov      x0, x21
L0102  bl       ext_0009
L0103  ldr      x22, [x0]
L0104  bl       ext_0010
L0105  adrp     x8, ext_0001
L0106  ldr      x8, [x8, #0xf80]
L0107  add      x0, sp, #0x20
L0108  ldr      x1, [x8]
L0109  bl       ext_0006
L0110  cbz      x22, L0066
L0111  mov      x0, x22
L0112  bl       ext_0011
L0113  mov      x22, xzr
L0114  b        L0116
L0115  mov      x21, x0
L0116  adrp     x8, ext_0001
L0117  ldr      x8, [x8, #0xf80]
L0118  ldr      x1, [x8]
L0119  add      x0, sp, #0x20
L0120  bl       ext_0006
L0121  cbnz     x22, L0124
L0122  mov      x0, x21
L0123  bl       ext_0012
L0124  mov      x0, x22
L0125  bl       ext_0011
L0126  bl       ext_0013

; 7082  C4Game.FriendMgr::CopyData
L0000  cbz      x1, L0028
L0001  cbz      x2, L0028
L0002  ldr      q0, [x2, #0x10]
L0003  str      q0, [x1, #0x10]
L0004  ldr      x8, [x2, #0x20]
L0005  str      x8, [x1, #0x20]
L0006  ldrh     w8, [x2, #0x28]
L0007  strh     w8, [x1, #0x28]
L0008  ldr      x8, [x2, #0x30]
L0009  str      x8, [x1, #0x30]
L0010  ldrb     w8, [x2, #0x38]
L0011  strb     w8, [x1, #0x38]
L0012  ldrb     w8, [x2, #0x39]
L0013  strb     w8, [x1, #0x39]
L0014  ldrb     w8, [x2, #0x3a]
L0015  strb     w8, [x1, #0x3a]
L0016  ldr      x8, [x2, #0x40]
L0017  str      x8, [x1, #0x40]
L0018  ldr      x8, [x2, #0x48]
L0019  str      x8, [x1, #0x48]
L0020  ldrb     w8, [x2, #0x50]
L0021  strb     w8, [x1, #0x50]
L0022  ldrh     w8, [x2, #0x52]
L0023  strh     w8, [x1, #0x52]
L0024  ldrh     w8, [x2, #0x54]
L0025  strh     w8, [x1, #0x54]
L0026  ldrh     w8, [x2, #0x56]
L0027  strh     w8, [x1, #0x56]
L0028  ret

; 7085  C4Game.FriendMgr::CheckAllRedNote
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x617]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xf0]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0x5e0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xf8]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x617]
L0019  mov      x0, x20
L0020  bl       FriendMgr::CheckApplyRedNote@M7084
L0021  mov      w21, w0
L0022  mov      x0, x20
L0023  bl       FriendMgr::CheckTiLiRedNode@M7090
L0024  mov      w22, w0
L0025  mov      x0, x20
L0026  bl       FriendMgr::CheckCanUpvoteOthers@M7091
L0027  orr      w8, w22, w0
L0028  orr      w20, w21, w8
L0029  tbz      w19, #0, L0068
L0030  adrp     x8, ext_0003
L0031  ldr      x8, [x8, #0x5e0]
L0032  adrp     x19, ext_0001
L0033  ldr      x0, [x8]
L0034  ldr      w8, [x0, #0xe0]
L0035  ldr      x19, [x19, #0xf0]
L0036  cbnz     w8, L0038
L0037  bl       ext_0004
L0038  ldr      x0, [x19]
L0039  bl       ext_0005
L0040  cbz      x0, L0073
L0041  adrp     x10, ext_0001
L0042  ldr      x8, [x0]
L0043  ldr      x10, [x10, #0xf8]
L0044  mov      x19, x0
L0045  ldrh     w9, [x8, #0x12e]
L0046  ldr      x1, [x10]
L0047  cbz      x9, L0056
L0048  ldr      x10, [x8, #0xb0]
L0049  add      x10, x10, #8
L0050  ldur     x11, [x10, #-8]
L0051  cmp      x11, x1
L0052  b.eq     L0060
L0053  subs     x9, x9, #1
L0054  add      x10, x10, #0x10
L0055  b.ne     L0050
L0056  mov      w2, #6
L0057  mov      x0, x19
L0058  bl       ext_0006
L0059  b        L0064
L0060  ldr      w9, [x10]
L0061  add      w9, w9, #6
L0062  add      x8, x8, w9, sxtw #4
L0063  add      x0, x8, #0x138
L0064  ldp      x8, x2, [x0]
L0065  and      w1, w20, #1
L0066  mov      x0, x19
L0067  blr      x8
L0068  and      w0, w20, #1
L0069  ldp      x19, x30, [sp, #0x20]
L0070  ldp      x21, x20, [sp, #0x10]
L0071  ldr      x22, [sp], #0x30
L0072  ret
L0073  bl       ext_0007

; 7090  C4Game.FriendMgr::CheckTiLiRedNode
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0x61b]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x348]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x350]
L0012  bl       ext_0002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0x61b]
L0015  mov      x0, x19
L0016  bl       FriendMgr::CanReceiveTiLiCnt@M7094
L0017  ldr      x8, [x19, #0x18]
L0018  cbz      x8, L0038
L0019  adrp     x22, ext_0001
L0020  ldr      x22, [x22, #0x350]
L0021  mov      w20, w0
L0022  mov      w21, wzr
L0023  ldr      w9, [x8, #0x18]
L0024  cmp      w21, w9
L0025  b.ge     L0039
L0026  ldr      x2, [x22]
L0027  mov      x0, x8
L0028  mov      w1, w21
L0029  bl       ext_0003
L0030  cbz      x0, L0038
L0031  ldrh     w8, [x0, #0x54]
L0032  cbz      w8, L0035
L0033  ldrh     w8, [x0, #0x56]
L0034  cbz      w8, L0041
L0035  ldr      x8, [x19, #0x18]
L0036  add      w21, w21, #1
L0037  cbnz     x8, L0023
L0038  bl       ext_0004
L0039  mov      w0, wzr
L0040  b        L0043
L0041  cmp      w20, #0
L0042  cset     w0, ne
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldr      x22, [sp], #0x30
L0046  ret

; 7092  C4Game.FriendMgr::GetFriendTiLiDataByRoleId
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x61d]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x348]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x350]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x61d]
L0016  ldr      x0, [x20, #0x18]
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_0001
L0019  ldr      x22, [x22, #0x350]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0035
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_0003
L0027  cbz      x0, L0034
L0028  ldr      x8, [x0, #0x10]
L0029  cmp      x8, x19
L0030  b.eq     L0036
L0031  ldr      x0, [x20, #0x18]
L0032  add      w21, w21, #1
L0033  cbnz     x0, L0021
L0034  bl       ext_0004
L0035  mov      x0, xzr
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldr      x22, [sp], #0x30
L0039  ret

; 7093  C4Game.FriendMgr::CanSendTiLiCnt
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0x61e]
L0006  ldr      x21, [x21, #0xb48]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0xb48]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0x348]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0x350]
L0017  bl       ext_0002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0x61e]
L0020  ldr      x0, [x21]
L0021  bl       ext_0004
L0022  cbz      x0, L0052
L0023  mov      w1, #7
L0024  bl       FriendCfgMgr::GetFriendConfig@M7039
L0025  cbz      x0, L0032
L0026  ldr      s0, [x0, #0x14]
L0027  fcvtzs   w8, s0
L0028  fcvtzu   w9, s0
L0029  fcmp     s0, #0.0
L0030  csel     w22, w8, w9, mi
L0031  b        L0033
L0032  mov      w22, wzr
L0033  ldr      x0, [x19, #0x10]
L0034  cbz      x0, L0052
L0035  adrp     x23, ext_0003
L0036  ldr      x23, [x23, #0x350]
L0037  mov      w20, wzr
L0038  mov      w21, wzr
L0039  ldr      w8, [x0, #0x18]
L0040  cmp      w21, w8
L0041  b.ge     L0053
L0042  ldr      x2, [x23]
L0043  mov      w1, w21
L0044  bl       ext_0005
L0045  cbz      x0, L0052
L0046  ldrh     w8, [x0, #0x52]
L0047  ldr      x0, [x19, #0x10]
L0048  add      w21, w21, #1
L0049  cmp      w22, w8
L0050  cinc     w20, w20, hi
L0051  cbnz     x0, L0039
L0052  bl       ext_0006
L0053  mov      w0, w20
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldp      x23, x22, [sp], #0x30
L0057  ret

; 7094  C4Game.FriendMgr::CanReceiveTiLiCnt
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x21, #0x61f]
L0005  ldr      x20, [x20, #0xb48]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xb48]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x61f]
L0013  ldr      x0, [x20]
L0014  bl       ext_0003
L0015  cbz      x0, L0046
L0016  mov      w1, #8
L0017  bl       FriendCfgMgr::GetFriendConfig@M7039
L0018  cbz      x0, L0025
L0019  ldr      s0, [x0, #0x14]
L0020  fcvtzs   w8, s0
L0021  fcvtzu   w9, s0
L0022  fcmp     s0, #0.0
L0023  csel     w21, w8, w9, mi
L0024  b        L0026
L0025  mov      w21, wzr
L0026  ldr      x0, [x20]
L0027  bl       ext_0003
L0028  cbz      x0, L0046
L0029  mov      w1, #9
L0030  bl       FriendCfgMgr::GetFriendConfig@M7039
L0031  cbz      x0, L0038
L0032  ldr      s0, [x0, #0x14]
L0033  fcvtzs   w8, s0
L0034  fcvtzu   w9, s0
L0035  fcmp     s0, #0.0
L0036  csel     w8, w8, w9, mi
L0037  b        L0039
L0038  mov      w8, wzr
L0039  ldr      w9, [x19, #0x44]
L0040  ldp      x19, x30, [sp, #0x10]
L0041  sub      w9, w21, w9
L0042  mul      w9, w9, w8
L0043  udiv     w0, w9, w8
L0044  ldp      x21, x20, [sp], #0x20
L0045  ret
L0046  bl       ext_0004
