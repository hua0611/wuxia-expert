; 35531  C4Game.FriendListItem::OnClickTiLiBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x2df]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xae8]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x2df]
L0011  ldr      x8, [x19, #0x118]
L0012  cbz      x8, L0026
L0013  adrp     x8, ext_0001
L0014  ldr      x8, [x8, #0xae8]
L0015  ldr      x0, [x8]
L0016  bl       ext_0003
L0017  ldr      x8, [x19, #0x118]
L0018  cbz      x8, L0029
L0019  cbz      x0, L0029
L0020  ldr      x1, [x8, #0x10]
L0021  ldp      x19, x30, [sp, #0x10]
L0022  mov      w2, wzr
L0023  mov      x3, xzr
L0024  ldr      x20, [sp], #0x20
L0025  b        FriendNetMsgMgr::FriendSendTiliReq@M7140
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldr      x20, [sp], #0x20
L0028  ret
L0029  bl       ext_0004

; 35542  C4Game.FriendListItem::RefreshTiLiBtnState
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_0000
L0007  ldrb     w8, [x20, #0x2ea]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x338]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0xb48]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0xf90]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0005
L0020  ldr      x0, [x0, #0x838]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0006
L0023  ldr      x0, [x0, #0x640]
L0024  bl       ext_0002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0x2ea]
L0027  ldr      x8, [x19, #0x118]
L0028  cbz      x8, L0173
L0029  adrp     x27, ext_0004
L0030  ldr      x27, [x27, #0xf90]
L0031  ldr      x20, [x19, #0x128]
L0032  ldr      x0, [x27]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0036
L0035  bl       ext_0007
L0036  adrp     x26, ext_0001
L0037  adrp     x25, ext_0003
L0038  adrp     x24, ext_0005
L0039  adrp     x23, ext_0006
L0040  ldr      x26, [x26, #0x338]
L0041  ldr      x25, [x25, #0xb48]
L0042  ldr      x24, [x24, #0x838]
L0043  ldr      x23, [x23, #0x640]
L0044  mov      x0, x20
L0045  mov      x1, xzr
L0046  mov      x2, xzr
L0047  bl       ext_0008
L0048  tbz      w0, #0, L0137
L0049  ldr      x0, [x25]
L0050  bl       ext_0009
L0051  cbz      x0, L0248
L0052  mov      x1, xzr
L0053  bl       FriendCfgMgr::GetSendMaxCnt@M7040
L0054  ldr      x8, [x26]
L0055  mov      w20, w0
L0056  mov      x0, x8
L0057  bl       ext_0010
L0058  cbz      x0, L0248
L0059  ldr      w8, [x0, #0x40]
L0060  cmp      w20, w8
L0061  b.ne     L0090
L0062  ldr      x0, [x24]
L0063  bl       ext_0011
L0064  cbz      x0, L0248
L0065  ldr      x2, [x19, #0x140]
L0066  ldr      x1, [x19, #0x128]
L0067  mov      w3, wzr
L0068  mov      x4, xzr
L0069  bl       UISpriteHelper::SetSprite@M222
L0070  ldr      x0, [x23]
L0071  ldr      x20, [x19, #0x1f0]
L0072  bl       ext_0011
L0073  cbz      x0, L0248
L0074  mov      w8, #0x169a
L0075  movk     w8, #0x141, lsl #16
L0076  add      w1, w8, #2
L0077  mov      x2, xzr
L0078  bl       TextConfigMgr::GetText@M19652
L0079  cbz      x20, L0248
L0080  ldr      x8, [x20]
L0081  mov      x1, x0
L0082  mov      x0, x20
L0083  ldr      x9, [x8, #0x5e8]
L0084  ldr      x2, [x8, #0x5f0]
L0085  blr      x9
L0086  ldr      x0, [x19, #0x1f8]
L0087  cbz      x0, L0248
L0088  mov      w1, wzr
L0089  b        L0135
L0090  ldr      x8, [x19, #0x118]
L0091  cbz      x8, L0248
L0092  ldr      x0, [x25]
L0093  ldrh     w28, [x8, #0x52]
L0094  bl       ext_0009
L0095  cbz      x0, L0248
L0096  mov      x1, xzr
L0097  bl       FriendCfgMgr::GetMaxSendTiLiCnt@M7043
L0098  cmp      w0, w28
L0099  mov      w8, #0x140
L0100  mov      w9, #0x138
L0101  mov      w20, w0
L0102  csel     x8, x9, x8, hi
L0103  ldr      x0, [x24]
L0104  mov      w10, #0x169a
L0105  ldr      x22, [x19, x8]
L0106  movk     w10, #0x141, lsl #16
L0107  add      w8, w10, #2
L0108  add      w9, w10, #3
L0109  csel     w21, w8, w9, hi
L0110  bl       ext_0011
L0111  cbz      x0, L0248
L0112  ldr      x1, [x19, #0x128]
L0113  mov      x2, x22
L0114  mov      w3, wzr
L0115  mov      x4, xzr
L0116  bl       UISpriteHelper::SetSprite@M222
L0117  ldr      x0, [x23]
L0118  ldr      x22, [x19, #0x1f0]
L0119  bl       ext_0011
L0120  cbz      x0, L0248
L0121  mov      w1, w21
L0122  mov      x2, xzr
L0123  bl       TextConfigMgr::GetText@M19652
L0124  cbz      x22, L0248
L0125  ldr      x8, [x22]
L0126  mov      x1, x0
L0127  mov      x0, x22
L0128  ldr      x9, [x8, #0x5e8]
L0129  ldr      x2, [x8, #0x5f0]
L0130  blr      x9
L0131  ldr      x0, [x19, #0x1f8]
L0132  cbz      x0, L0248
L0133  cmp      w20, w28
L0134  cset     w1, ls
L0135  mov      x2, xzr
L0136  bl       ext_0012
L0137  ldr      x0, [x27]
L0138  ldr      x20, [x19, #0x130]
L0139  ldr      w8, [x0, #0xe0]
L0140  cbnz     w8, L0142
L0141  bl       ext_0007
L0142  mov      x0, x20
L0143  mov      x1, xzr
L0144  mov      x2, xzr
L0145  bl       ext_0008
L0146  tbz      w0, #0, L0173
L0147  ldr      x0, [x26]
L0148  bl       ext_0010
L0149  ldr      x8, [x19, #0x118]
L0150  cbz      x8, L0248
L0151  cbz      x0, L0248
L0152  ldr      x1, [x8, #0x10]
L0153  mov      x2, xzr
L0154  bl       FriendMgr::GetFriendTiLiDataByRoleId@M7092
L0155  cbz      x0, L0185
L0156  mov      x21, x0
L0157  ldrh     w22, [x0, #0x56]
L0158  ldr      x0, [x25]
L0159  bl       ext_0009
L0160  cbz      x0, L0248
L0161  mov      w20, #0x169a
L0162  mov      x1, xzr
L0163  movk     w20, #0x141, lsl #16
L0164  bl       FriendCfgMgr::GetMaxGetTiLi@M7044
L0165  cmp      w0, w22
L0166  b.ls     L0180
L0167  ldrh     w8, [x21, #0x56]
L0168  cbz      w8, L0180
L0169  add      x8, x19, #0x150
L0170  add      w20, w20, #1
L0171  mov      w21, #1
L0172  b        L0214
L0173  ldp      x19, x30, [sp, #0x50]
L0174  ldp      x21, x20, [sp, #0x40]
L0175  ldp      x23, x22, [sp, #0x30]
L0176  ldp      x25, x24, [sp, #0x20]
L0177  ldp      x27, x26, [sp, #0x10]
L0178  ldr      x28, [sp], #0x60
L0179  ret
L0180  ldrh     w8, [x21, #0x54]
L0181  cbz      w8, L0212
L0182  mov      w21, wzr
L0183  add      x8, x19, #0x148
L0184  b        L0214
L0185  ldr      x0, [x24]
L0186  bl       ext_0011
L0187  cbz      x0, L0248
L0188  ldr      x2, [x19, #0x150]
L0189  ldr      x1, [x19, #0x130]
L0190  mov      w3, wzr
L0191  mov      x4, xzr
L0192  bl       UISpriteHelper::SetSprite@M222
L0193  ldr      x0, [x23]
L0194  ldr      x20, [x19, #0x1d8]
L0195  bl       ext_0011
L0196  cbz      x0, L0248
L0197  mov      w1, #0x169a
L0198  movk     w1, #0x141, lsl #16
L0199  mov      x2, xzr
L0200  bl       TextConfigMgr::GetText@M19652
L0201  cbz      x20, L0248
L0202  ldr      x8, [x20]
L0203  mov      x1, x0
L0204  mov      x0, x20
L0205  ldr      x9, [x8, #0x5e8]
L0206  ldr      x2, [x8, #0x5f0]
L0207  blr      x9
L0208  ldr      x0, [x19, #0x1e0]
L0209  cbz      x0, L0248
L0210  mov      w1, wzr
L0211  b        L0240
L0212  mov      w21, wzr
L0213  add      x8, x19, #0x150
L0214  ldr      x0, [x24]
L0215  ldr      x22, [x8]
L0216  bl       ext_0011
L0217  cbz      x0, L0248
L0218  ldr      x1, [x19, #0x130]
L0219  mov      x2, x22
L0220  mov      w3, wzr
L0221  mov      x4, xzr
L0222  bl       UISpriteHelper::SetSprite@M222
L0223  ldr      x0, [x23]
L0224  ldr      x22, [x19, #0x1d8]
L0225  bl       ext_0011
L0226  cbz      x0, L0248
L0227  mov      w1, w20
L0228  mov      x2, xzr
L0229  bl       TextConfigMgr::GetText@M19652
L0230  cbz      x22, L0248
L0231  ldr      x8, [x22]
L0232  mov      x1, x0
L0233  mov      x0, x22
L0234  ldr      x9, [x8, #0x5e8]
L0235  ldr      x2, [x8, #0x5f0]
L0236  blr      x9
L0237  ldr      x0, [x19, #0x1e0]
L0238  cbz      x0, L0248
L0239  mov      w1, w21
L0240  ldp      x19, x30, [sp, #0x50]
L0241  ldp      x21, x20, [sp, #0x40]
L0242  ldp      x23, x22, [sp, #0x30]
L0243  ldp      x25, x24, [sp, #0x20]
L0244  ldp      x27, x26, [sp, #0x10]
L0245  mov      x2, xzr
L0246  ldr      x28, [sp], #0x60
L0247  b        ext_0012
L0248  bl       ext_0013
