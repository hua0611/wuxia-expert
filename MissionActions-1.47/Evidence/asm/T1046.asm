; 10800  C4Game.ShopNetMgr::BuyStmaReq
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0x69]
L0006  ldr      x21, [x21, #0xe28]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0xed0]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xe28]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0003
L0016  ldr      x0, [x0, #0xaf0]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0xe38]
L0020  bl       ext_0002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0x69]
L0023  ldr      x0, [x21]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_0004
L0027  mov      w0, #0x7f8
L0028  mov      x1, xzr
L0029  bl       ProtoUtil::BuildCSMsg@M19366
L0030  cbz      x0, L0066
L0031  ldr      x8, [x0, #0x18]
L0032  mov      x20, x0
L0033  cbz      x8, L0066
L0034  ldr      x8, [x8, #0xc28]
L0035  cbz      x8, L0066
L0036  adrp     x9, ext_0001
L0037  ldr      x9, [x9, #0xe38]
L0038  mov      w10, #1
L0039  str      w10, [x8, #0x14]
L0040  adrp     x21, ext_0001
L0041  ldr      x0, [x9]
L0042  adrp     x22, ext_0003
L0043  ldr      x21, [x21, #0xed0]
L0044  ldr      x22, [x22, #0xaf0]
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
L0060  mov      w2, #0x7f9
L0061  mov      w4, #1
L0062  mov      x3, x22
L0063  mov      x5, xzr
L0064  ldr      x22, [sp], #0x30
L0065  b        GameClient::SendCSMsg@M19309
L0066  bl       ext_0007

; 10801  C4Game.ShopNetMgr::BuyStmaReq
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x23, ext_0001
L0005  ldrb     w8, [x22, #0x6a]
L0006  ldr      x23, [x23, #0xe28]
L0007  mov      w20, w2
L0008  mov      w21, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xed0]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xe28]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0003
L0018  ldr      x0, [x0, #0xaf0]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0xe38]
L0022  bl       ext_0002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0x6a]
L0025  ldr      x0, [x23]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_0004
L0029  mov      w0, #0x7f8
L0030  mov      x1, xzr
L0031  bl       ProtoUtil::BuildCSMsg@M19366
L0032  cbz      x0, L0069
L0033  ldr      x8, [x0, #0x18]
L0034  mov      x22, x0
L0035  cbz      x8, L0069
L0036  ldr      x8, [x8, #0xc28]
L0037  cbz      x8, L0069
L0038  adrp     x9, ext_0001
L0039  ldr      x9, [x9, #0xe38]
L0040  and      w10, w20, #0xff
L0041  strb     w21, [x8, #0x10]
L0042  str      w10, [x8, #0x14]
L0043  ldr      x0, [x9]
L0044  adrp     x20, ext_0001
L0045  adrp     x21, ext_0003
L0046  ldr      x20, [x20, #0xed0]
L0047  ldr      x21, [x21, #0xaf0]
L0048  bl       ext_0005
L0049  ldr      x8, [x20]
L0050  mov      x20, x0
L0051  mov      x0, x8
L0052  bl       ext_0006
L0053  ldr      x2, [x21]
L0054  mov      x1, x19
L0055  mov      x3, xzr
L0056  mov      x21, x0
L0057  bl       CSMsgDelegate::.ctor@M19291
L0058  cbz      x20, L0069
L0059  mov      x0, x20
L0060  mov      x3, x21
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  mov      w2, #0x7f9
L0064  mov      w4, #1
L0065  mov      x1, x22
L0066  mov      x5, xzr
L0067  ldp      x23, x22, [sp], #0x30
L0068  b        GameClient::SendCSMsg@M19309
L0069  bl       ext_0007

; 10802  C4Game.ShopNetMgr::BuyStmaRes
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0x6b]
L0007  ldr      x21, [x21, #0xaf8]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0062
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0x318]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0005
L0016  ldr      x0, [x0, #0xa90]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0006
L0019  ldr      x0, [x0, #0x520]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0007
L0022  ldr      x0, [x0, #0x340]
L0023  bl       ext_0004
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0xaf8]
L0026  bl       ext_0004
L0027  adrp     x0, ext_0008
L0028  ldr      x0, [x0, #0xb80]
L0029  bl       ext_0004
L0030  adrp     x0, ext_0009
L0031  ldr      x0, [x0, #0x998]
L0032  bl       ext_0004
L0033  adrp     x0, ext_0009
L0034  ldr      x0, [x0, #0x9d0]
L0035  bl       ext_0004
L0036  adrp     x0, ext_0009
L0037  ldr      x0, [x0, #0x5e0]
L0038  bl       ext_0004
L0039  adrp     x0, ext_0009
L0040  ldr      x0, [x0, #0x9d8]
L0041  bl       ext_0004
L0042  adrp     x0, ext_0009
L0043  ldr      x0, [x0, #0xe28]
L0044  bl       ext_0004
L0045  adrp     x0, ext_0002
L0046  ldr      x0, [x0, #0xe08]
L0047  bl       ext_0004
L0048  adrp     x0, ext_0010
L0049  ldr      x0, [x0, #0x7f0]
L0050  bl       ext_0004
L0051  adrp     x0, ext_0001
L0052  ldr      x0, [x0, #0xb00]
L0053  bl       ext_0004
L0054  adrp     x0, ext_0010
L0055  ldr      x0, [x0, #0xaa8]
L0056  bl       ext_0004
L0057  adrp     x0, ext_0010
L0058  ldr      x0, [x0, #0xab0]
L0059  bl       ext_0004
L0060  mov      w8, #1
L0061  strb     w8, [x23, #0x6b]
L0062  ldr      x0, [x22]
L0063  adrp     x22, ext_0009
L0064  ldr      x21, [x21]
L0065  ldr      w8, [x0, #0xe0]
L0066  ldr      x22, [x22, #0x998]
L0067  cbnz     w8, L0069
L0068  bl       ext_0011
L0069  mov      x0, x21
L0070  mov      x1, xzr
L0071  bl       ext_0012
L0072  ldr      x8, [x22]
L0073  mov      x21, x0
L0074  ldr      w9, [x8, #0xe0]
L0075  cbnz     w9, L0078
L0076  mov      x0, x8
L0077  bl       ext_0011
L0078  mov      w0, w20
L0079  mov      x1, x19
L0080  mov      x2, x21
L0081  mov      x3, xzr
L0082  bl       DodUtil::CheckHaveError@M2462
L0083  tbz      w0, #0, L0088
L0084  ldp      x19, x30, [sp, #0x20]
L0085  ldp      x21, x20, [sp, #0x10]
L0086  ldp      x23, x22, [sp], #0x30
L0087  ret
L0088  cbz      x19, L0232
L0089  ldr      x8, [x19, #0x18]
L0090  cbz      x8, L0232
L0091  ldr      x21, [x8, #0xc30]
L0092  cbz      x21, L0232
L0093  ldr      x8, [x21, #0x10]
L0094  cbz      x8, L0232
L0095  ldr      w8, [x8, #0x10]
L0096  cbz      w8, L0106
L0097  mov      x0, xzr
L0098  bl       UISys::get_Mgr@M26000
L0099  cbz      x0, L0232
L0100  ldr      x1, [x21, #0x10]
L0101  ldp      x19, x30, [sp, #0x20]
L0102  ldp      x21, x20, [sp, #0x10]
L0103  mov      x2, xzr
L0104  ldp      x23, x22, [sp], #0x30
L0105  b        UIManager::ShowTipMsg@M305
L0106  adrp     x8, ext_0007
L0107  ldr      x8, [x8, #0x340]
L0108  adrp     x20, ext_0006
L0109  ldr      x0, [x8]
L0110  ldr      x20, [x20, #0x520]
L0111  bl       ext_0013
L0112  mov      x1, xzr
L0113  mov      x19, x0
L0114  bl       ext_0014
L0115  ldr      x0, [x20]
L0116  bl       ext_0013
L0117  mov      x1, xzr
L0118  mov      x20, x0
L0119  bl       ext_0015
L0120  cbz      x20, L0232
L0121  adrp     x8, ext_0016
L0122  ldr      d0, [x8, #0x280]
L0123  str      d0, [x20, #0x10]
L0124  ldr      w8, [x21, #0x18]
L0125  str      w8, [x20, #0x18]
L0126  cbz      x19, L0232
L0127  adrp     x8, ext_0009
L0128  ldr      x8, [x8, #0xe28]
L0129  mov      w9, #1
L0130  str      w9, [x19, #0x10]
L0131  adrp     x21, ext_0005
L0132  ldr      x0, [x8]
L0133  ldr      w8, [x0, #0xe0]
L0134  ldr      x21, [x21, #0xa90]
L0135  cbnz     w8, L0137
L0136  bl       ext_0011
L0137  mov      x0, x19
L0138  mov      w1, wzr
L0139  mov      x2, x20
L0140  mov      x3, xzr
L0141  bl       ProtoUtil::SetAwardItem@M19374
L0142  ldr      x0, [x21]
L0143  bl       ext_0017
L0144  cbz      x0, L0232
L0145  adrp     x21, ext_0009
L0146  adrp     x20, ext_0009
L0147  ldr      x21, [x21, #0x5e0]
L0148  ldr      x20, [x20, #0x9d0]
L0149  mov      w1, #3
L0150  mov      x2, xzr
L0151  bl       WXSubscribeDataMgr::TryShowDailyZfbSubscribe@M15025
L0152  ldr      x0, [x21]
L0153  ldr      w8, [x0, #0xe0]
L0154  cbnz     w8, L0156
L0155  bl       ext_0011
L0156  ldr      x0, [x20]
L0157  bl       ext_0018
L0158  cbz      x0, L0232
L0159  adrp     x10, ext_0009
L0160  ldr      x8, [x0]
L0161  ldr      x10, [x10, #0x9d8]
L0162  adrp     x21, ext_0003
L0163  mov      x20, x0
L0164  ldrh     w9, [x8, #0x12e]
L0165  ldr      x1, [x10]
L0166  ldr      x21, [x21, #0x318]
L0167  cbz      x9, L0176
L0168  ldr      x10, [x8, #0xb0]
L0169  add      x10, x10, #8
L0170  ldur     x11, [x10, #-8]
L0171  cmp      x11, x1
L0172  b.eq     L0180
L0173  subs     x9, x9, #1
L0174  add      x10, x10, #0x10
L0175  b.ne     L0170
L0176  mov      w2, #0xe
L0177  mov      x0, x20
L0178  bl       ext_0019
L0179  b        L0184
L0180  ldr      w9, [x10]
L0181  add      w9, w9, #0xe
L0182  add      x8, x8, w9, sxtw #4
L0183  add      x0, x8, #0x138
L0184  ldp      x8, x5, [x0]
L0185  mov      w3, #1
L0186  mov      w4, #1
L0187  mov      x0, x20
L0188  mov      x1, x19
L0189  mov      w2, wzr
L0190  blr      x8
L0191  ldr      x8, [x21]
L0192  ldr      x8, [x8, #0xb8]
L0193  ldr      w8, [x8, #0x2c]
L0194  cmp      w8, #7
L0195  b.ne     L0084
L0196  adrp     x8, ext_0008
L0197  ldr      x8, [x8, #0xb80]
L0198  ldr      x0, [x8]
L0199  bl       ext_0013
L0200  mov      x1, xzr
L0201  mov      x19, x0
L0202  bl       ext_0020
L0203  cbz      x19, L0232
L0204  adrp     x8, ext_0010
L0205  adrp     x9, ext_0010
L0206  ldr      x8, [x8, #0x7f0]
L0207  ldr      x9, [x9, #0xab0]
L0208  adrp     x20, ext_0010
L0209  adrp     x21, ext_0001
L0210  ldr      x1, [x8]
L0211  ldr      x2, [x9]
L0212  ldr      x20, [x20, #0xaa8]
L0213  ldr      x21, [x21, #0xb00]
L0214  mov      x0, x19
L0215  mov      x3, xzr
L0216  bl       ext_0021
L0217  ldr      x1, [x20]
L0218  ldr      x2, [x21]
L0219  mov      x0, x19
L0220  mov      x3, xzr
L0221  bl       ext_0021
L0222  mov      x0, x19
L0223  mov      x1, xzr
L0224  bl       ext_0022
L0225  ldp      x19, x30, [sp, #0x20]
L0226  ldp      x21, x20, [sp, #0x10]
L0227  mov      x1, x0
L0228  mov      w0, #0x3e8
L0229  mov      x2, xzr
L0230  ldp      x23, x22, [sp], #0x30
L0231  b        ext_0023
L0232  bl       ext_0024
