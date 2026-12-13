; 102673  CSRelayPkgBody::create(select)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xbc2]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0042
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x760]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x768]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x770]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x778]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x780]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0x788]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0x790]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00184
L0029  ldr      x0, [x0, #0x798]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00184
L0032  ldr      x0, [x0, #0x7a0]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00184
L0035  ldr      x0, [x0, #0x7a8]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00184
L0038  ldr      x0, [x0, #0x7b0]
L0039  bl       ext_00002
L0040  mov      w8, #1
L0041  strb     w8, [x21, #0xbc2]
L0042  sub      w8, w20, #1
L0043  cmp      w8, #0xb
L0044  b.hi     L0181
L0045  adrp     x9, ext_00114
L0046  add      x9, x9, #0x8c0
L0047  adr      x10, L0051
L0048  ldrb     w11, [x9, x8]
L0049  add      x10, x10, x11, lsl #2
L0050  br       x10
L0051  ldr      x20, [x19, #0x10]
L0052  cbnz     x20, L0180
L0053  adrp     x8, ext_00184
L0054  ldr      x8, [x8, #0x788]
L0055  ldr      x0, [x8]
L0056  bl       ext_00004
L0057  mov      x20, x0
L0058  bl       CSRelayLoginRoomReq::.ctor
L0059  str      x20, [x19, #0x10]
L0060  cbnz     x20, L0181
L0061  b        L0184
L0062  ldr      x20, [x19, #0x60]
L0063  cbnz     x20, L0180
L0064  adrp     x8, ext_00184
L0065  ldr      x8, [x8, #0x780]
L0066  ldr      x0, [x8]
L0067  bl       ext_00004
L0068  mov      x1, xzr
L0069  mov      x20, x0
L0070  bl       ext_00015
L0071  str      x20, [x19, #0x60]
L0072  cbnz     x20, L0181
L0073  b        L0184
L0074  ldr      x20, [x19, #0x30]
L0075  cbnz     x20, L0180
L0076  adrp     x8, ext_00184
L0077  ldr      x8, [x8, #0x7a0]
L0078  ldr      x0, [x8]
L0079  bl       ext_00004
L0080  mov      x20, x0
L0081  bl       CSRelayReadyBattleReq::.ctor
L0082  str      x20, [x19, #0x30]
L0083  cbnz     x20, L0181
L0084  b        L0184
L0085  ldr      x20, [x19, #0x28]
L0086  cbnz     x20, L0095
L0087  adrp     x8, ext_00184
L0088  ldr      x8, [x8, #0x760]
L0089  ldr      x0, [x8]
L0090  bl       ext_00004
L0091  mov      x20, x0
L0092  bl       CSRelayBroadcastFrameData::.ctor
L0093  str      x20, [x19, #0x28]
L0094  cbz      x20, L0184
L0095  ldp      x19, x30, [sp, #0x10]
L0096  mov      x0, x20
L0097  ldp      x21, x20, [sp], #0x20
L0098  b        CSRelayBroadcastFrameData::create
L0099  ldr      x20, [x19, #0x38]
L0100  cbnz     x20, L0180
L0101  adrp     x8, ext_00184
L0102  ldr      x8, [x8, #0x7a8]
L0103  ldr      x0, [x8]
L0104  bl       ext_00004
L0105  mov      x20, x0
L0106  bl       CSRelayReadyBattleRes::.ctor
L0107  str      x20, [x19, #0x38]
L0108  cbnz     x20, L0181
L0109  b        L0184
L0110  ldr      x20, [x19, #0x18]
L0111  cbnz     x20, L0180
L0112  adrp     x8, ext_00184
L0113  ldr      x8, [x8, #0x790]
L0114  ldr      x0, [x8]
L0115  bl       ext_00004
L0116  mov      x20, x0
L0117  bl       CSRelayLoginRoomRes::.ctor
L0118  str      x20, [x19, #0x18]
L0119  cbnz     x20, L0181
L0120  b        L0184
L0121  ldr      x20, [x19, #0x20]
L0122  cbnz     x20, L0131
L0123  adrp     x8, ext_00184
L0124  ldr      x8, [x8, #0x7b0]
L0125  ldr      x0, [x8]
L0126  bl       ext_00004
L0127  mov      x20, x0
L0128  bl       CSRelaySyncFrameDataReq::.ctor
L0129  str      x20, [x19, #0x20]
L0130  cbz      x20, L0184
L0131  ldr      x0, [x20, #0x20]
L0132  cbz      x0, L0184
L0133  ldp      x19, x30, [sp, #0x10]
L0134  ldp      x21, x20, [sp], #0x20
L0135  b        CSRelayOnePlayerFrameCmd::create
L0136  ldr      x20, [x19, #0x40]
L0137  cbnz     x20, L0180
L0138  adrp     x8, ext_00184
L0139  ldr      x8, [x8, #0x770]
L0140  ldr      x0, [x8]
L0141  bl       ext_00004
L0142  mov      x1, xzr
L0143  mov      x20, x0
L0144  bl       ext_00015
L0145  str      x20, [x19, #0x40]
L0146  cbnz     x20, L0181
L0147  b        L0184
L0148  ldr      x20, [x19, #0x48]
L0149  cbnz     x20, L0180
L0150  adrp     x8, ext_00184
L0151  ldr      x8, [x8, #0x798]
L0152  ldr      x0, [x8]
L0153  bl       ext_00004
L0154  mov      x20, x0
L0155  bl       CSRelayNotifyNeedReReady::.ctor
L0156  str      x20, [x19, #0x48]
L0157  cbnz     x20, L0181
L0158  b        L0184
L0159  ldr      x20, [x19, #0x58]
L0160  cbnz     x20, L0180
L0161  adrp     x8, ext_00184
L0162  ldr      x8, [x8, #0x778]
L0163  ldr      x0, [x8]
L0164  bl       ext_00004
L0165  mov      x1, xzr
L0166  mov      x20, x0
L0167  bl       ext_00015
L0168  str      x20, [x19, #0x58]
L0169  cbnz     x20, L0181
L0170  b        L0184
L0171  ldr      x20, [x19, #0x50]
L0172  cbnz     x20, L0180
L0173  adrp     x8, ext_00184
L0174  ldr      x8, [x8, #0x768]
L0175  ldr      x0, [x8]
L0176  bl       ext_00004
L0177  mov      x20, x0
L0178  bl       CSRelayCloseReq::.ctor
L0179  str      x20, [x19, #0x50]
L0180  cbz      x20, L0184
L0181  ldp      x19, x30, [sp, #0x10]
L0182  ldp      x21, x20, [sp], #0x20
L0183  ret
L0184  bl       ext_00011

; 102674  CSRelayPkgBody::pack(select, destBuf, cutVer, stack)
L0000  str      x30, [sp, #-0x10]!
L0001  sub      w9, w1, #1
L0002  mov      x8, x0
L0003  cmp      w9, #0xb
L0004  mov      w0, wzr
L0005  b.hi     L0080
L0006  adrp     x10, ext_00114
L0007  add      x10, x10, #0x8cc
L0008  adr      x11, L0012
L0009  ldrb     w12, [x10, x9]
L0010  add      x11, x11, x12, lsl #2
L0011  br       x11
L0012  ldr      x0, [x8, #0x10]
L0013  cbz      x0, L0079
L0014  mov      x1, x2
L0015  mov      w2, w3
L0016  ldr      x30, [sp], #0x10
L0017  b        CSRelayLoginRoomReq::pack
L0018  ldr      x8, [x8, #0x60]
L0019  cbnz     x8, L0067
L0020  b        L0079
L0021  ldr      x0, [x8, #0x30]
L0022  cbz      x0, L0079
L0023  mov      x1, x2
L0024  mov      w2, w3
L0025  ldr      x30, [sp], #0x10
L0026  b        CSRelayReadyBattleReq::pack
L0027  ldr      x0, [x8, #0x38]
L0028  cbz      x0, L0079
L0029  mov      x1, x2
L0030  mov      w2, w3
L0031  ldr      x30, [sp], #0x10
L0032  b        CSRelayReadyBattleRes::pack
L0033  ldr      x0, [x8, #0x28]
L0034  cbz      x0, L0079
L0035  mov      x1, x2
L0036  mov      w2, w3
L0037  ldr      x30, [sp], #0x10
L0038  b        CSRelayBroadcastFrameData::pack
L0039  ldr      x0, [x8, #0x20]
L0040  cbz      x0, L0079
L0041  mov      x1, x2
L0042  mov      w2, w3
L0043  ldr      x30, [sp], #0x10
L0044  b        CSRelaySyncFrameDataReq::pack
L0045  ldr      x0, [x8, #0x18]
L0046  cbz      x0, L0079
L0047  mov      x1, x2
L0048  mov      w2, w3
L0049  ldr      x30, [sp], #0x10
L0050  b        CSRelayLoginRoomRes::pack
L0051  ldr      x8, [x8, #0x40]
L0052  cbz      x8, L0079
L0053  cbz      x2, L0082
L0054  ldr      x1, [x8, #0x10]
L0055  mov      x0, x2
L0056  mov      x2, xzr
L0057  ldr      x30, [sp], #0x10
L0058  b        ext_00567
L0059  ldr      x0, [x8, #0x48]
L0060  cbz      x0, L0079
L0061  mov      x1, x2
L0062  mov      w2, w3
L0063  ldr      x30, [sp], #0x10
L0064  b        CSRelayNotifyNeedReReady::pack
L0065  ldr      x8, [x8, #0x58]
L0066  cbz      x8, L0079
L0067  cbz      x2, L0082
L0068  ldr      w1, [x8, #0x10]
L0069  mov      x0, x2
L0070  mov      x2, xzr
L0071  ldr      x30, [sp], #0x10
L0072  b        ext_00558
L0073  ldr      x0, [x8, #0x50]
L0074  cbz      x0, L0079
L0075  mov      x1, x2
L0076  mov      w2, w3
L0077  ldr      x30, [sp], #0x10
L0078  b        CSRelayCloseReq::pack
L0079  mov      w0, #-0x16
L0080  ldr      x30, [sp], #0x10
L0081  ret
L0082  bl       ext_00011

; 102675  CSRelayPkgBody::unpack(select, srcBuf, cutVer, stack)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0xbc3]
L0005  mov      w20, w3
L0006  mov      x19, x2
L0007  mov      w22, w1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0045
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x760]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x768]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x770]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x778]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0x780]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0x788]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00184
L0029  ldr      x0, [x0, #0x790]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00184
L0032  ldr      x0, [x0, #0x798]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00184
L0035  ldr      x0, [x0, #0x7a0]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00184
L0038  ldr      x0, [x0, #0x7a8]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00184
L0041  ldr      x0, [x0, #0x7b0]
L0042  bl       ext_00002
L0043  mov      w8, #1
L0044  strb     w8, [x23, #0xbc3]
L0045  sub      w8, w22, #1
L0046  cmp      w8, #0xb
L0047  b.hi     L0240
L0048  adrp     x9, ext_00114
L0049  add      x9, x9, #0x8d8
L0050  adr      x10, L0054
L0051  ldrb     w11, [x9, x8]
L0052  add      x10, x10, x11, lsl #2
L0053  br       x10
L0054  ldr      x22, [x21, #0x10]
L0055  cbnz     x22, L0064
L0056  adrp     x8, ext_00184
L0057  ldr      x8, [x8, #0x788]
L0058  ldr      x0, [x8]
L0059  bl       ext_00004
L0060  mov      x22, x0
L0061  bl       CSRelayLoginRoomReq::.ctor
L0062  str      x22, [x21, #0x10]
L0063  cbz      x22, L0245
L0064  mov      x1, x19
L0065  mov      w2, w20
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  mov      x0, x22
L0069  ldp      x23, x22, [sp], #0x30
L0070  b        CSRelayLoginRoomReq::unpack
L0071  ldr      x20, [x21, #0x60]
L0072  cbnz     x20, L0215
L0073  adrp     x8, ext_00184
L0074  ldr      x8, [x8, #0x780]
L0075  ldr      x0, [x8]
L0076  bl       ext_00004
L0077  mov      x1, xzr
L0078  mov      x20, x0
L0079  bl       ext_00015
L0080  str      x20, [x21, #0x60]
L0081  cbnz     x20, L0215
L0082  b        L0245
L0083  ldr      x22, [x21, #0x30]
L0084  cbnz     x22, L0093
L0085  adrp     x8, ext_00184
L0086  ldr      x8, [x8, #0x7a0]
L0087  ldr      x0, [x8]
L0088  bl       ext_00004
L0089  mov      x22, x0
L0090  bl       CSRelayReadyBattleReq::.ctor
L0091  str      x22, [x21, #0x30]
L0092  cbz      x22, L0245
L0093  mov      x1, x19
L0094  mov      w2, w20
L0095  ldp      x19, x30, [sp, #0x20]
L0096  ldp      x21, x20, [sp, #0x10]
L0097  mov      x0, x22
L0098  ldp      x23, x22, [sp], #0x30
L0099  b        CSRelayReadyBattleReq::unpack
L0100  ldr      x22, [x21, #0x28]
L0101  cbnz     x22, L0110
L0102  adrp     x8, ext_00184
L0103  ldr      x8, [x8, #0x760]
L0104  ldr      x0, [x8]
L0105  bl       ext_00004
L0106  mov      x22, x0
L0107  bl       CSRelayBroadcastFrameData::.ctor
L0108  str      x22, [x21, #0x28]
L0109  cbz      x22, L0245
L0110  mov      x1, x19
L0111  mov      w2, w20
L0112  ldp      x19, x30, [sp, #0x20]
L0113  ldp      x21, x20, [sp, #0x10]
L0114  mov      x0, x22
L0115  ldp      x23, x22, [sp], #0x30
L0116  b        CSRelayBroadcastFrameData::unpack
L0117  ldr      x22, [x21, #0x38]
L0118  cbnz     x22, L0127
L0119  adrp     x8, ext_00184
L0120  ldr      x8, [x8, #0x7a8]
L0121  ldr      x0, [x8]
L0122  bl       ext_00004
L0123  mov      x22, x0
L0124  bl       CSRelayReadyBattleRes::.ctor
L0125  str      x22, [x21, #0x38]
L0126  cbz      x22, L0245
L0127  mov      x1, x19
L0128  mov      w2, w20
L0129  ldp      x19, x30, [sp, #0x20]
L0130  ldp      x21, x20, [sp, #0x10]
L0131  mov      x0, x22
L0132  ldp      x23, x22, [sp], #0x30
L0133  b        CSRelayReadyBattleRes::unpack
L0134  ldr      x22, [x21, #0x18]
L0135  cbnz     x22, L0144
L0136  adrp     x8, ext_00184
L0137  ldr      x8, [x8, #0x790]
L0138  ldr      x0, [x8]
L0139  bl       ext_00004
L0140  mov      x22, x0
L0141  bl       CSRelayLoginRoomRes::.ctor
L0142  str      x22, [x21, #0x18]
L0143  cbz      x22, L0245
L0144  mov      x1, x19
L0145  mov      w2, w20
L0146  ldp      x19, x30, [sp, #0x20]
L0147  ldp      x21, x20, [sp, #0x10]
L0148  mov      x0, x22
L0149  ldp      x23, x22, [sp], #0x30
L0150  b        CSRelayLoginRoomRes::unpack
L0151  ldr      x22, [x21, #0x20]
L0152  cbnz     x22, L0161
L0153  adrp     x8, ext_00184
L0154  ldr      x8, [x8, #0x7b0]
L0155  ldr      x0, [x8]
L0156  bl       ext_00004
L0157  mov      x22, x0
L0158  bl       CSRelaySyncFrameDataReq::.ctor
L0159  str      x22, [x21, #0x20]
L0160  cbz      x22, L0245
L0161  mov      x1, x19
L0162  mov      w2, w20
L0163  ldp      x19, x30, [sp, #0x20]
L0164  ldp      x21, x20, [sp, #0x10]
L0165  mov      x0, x22
L0166  ldp      x23, x22, [sp], #0x30
L0167  b        CSRelaySyncFrameDataReq::unpack
L0168  ldr      x20, [x21, #0x40]
L0169  cbnz     x20, L0179
L0170  adrp     x8, ext_00184
L0171  ldr      x8, [x8, #0x770]
L0172  ldr      x0, [x8]
L0173  bl       ext_00004
L0174  mov      x1, xzr
L0175  mov      x20, x0
L0176  bl       ext_00015
L0177  str      x20, [x21, #0x40]
L0178  cbz      x20, L0245
L0179  cbz      x19, L0245
L0180  add      x1, x20, #0x10
L0181  mov      x0, x19
L0182  ldp      x19, x30, [sp, #0x20]
L0183  ldp      x21, x20, [sp, #0x10]
L0184  mov      x2, xzr
L0185  ldp      x23, x22, [sp], #0x30
L0186  b        ext_00568
L0187  ldr      x22, [x21, #0x48]
L0188  cbnz     x22, L0197
L0189  adrp     x8, ext_00184
L0190  ldr      x8, [x8, #0x798]
L0191  ldr      x0, [x8]
L0192  bl       ext_00004
L0193  mov      x22, x0
L0194  bl       CSRelayNotifyNeedReReady::.ctor
L0195  str      x22, [x21, #0x48]
L0196  cbz      x22, L0245
L0197  mov      x1, x19
L0198  mov      w2, w20
L0199  ldp      x19, x30, [sp, #0x20]
L0200  ldp      x21, x20, [sp, #0x10]
L0201  mov      x0, x22
L0202  ldp      x23, x22, [sp], #0x30
L0203  b        CSRelayNotifyNeedReReady::unpack
L0204  ldr      x20, [x21, #0x58]
L0205  cbnz     x20, L0215
L0206  adrp     x8, ext_00184
L0207  ldr      x8, [x8, #0x778]
L0208  ldr      x0, [x8]
L0209  bl       ext_00004
L0210  mov      x1, xzr
L0211  mov      x20, x0
L0212  bl       ext_00015
L0213  str      x20, [x21, #0x58]
L0214  cbz      x20, L0245
L0215  cbz      x19, L0245
L0216  add      x1, x20, #0x10
L0217  mov      x0, x19
L0218  ldp      x19, x30, [sp, #0x20]
L0219  ldp      x21, x20, [sp, #0x10]
L0220  mov      x2, xzr
L0221  ldp      x23, x22, [sp], #0x30
L0222  b        ext_00373
L0223  ldr      x22, [x21, #0x50]
L0224  cbnz     x22, L0233
L0225  adrp     x8, ext_00184
L0226  ldr      x8, [x8, #0x768]
L0227  ldr      x0, [x8]
L0228  bl       ext_00004
L0229  mov      x22, x0
L0230  bl       CSRelayCloseReq::.ctor
L0231  str      x22, [x21, #0x50]
L0232  cbz      x22, L0245
L0233  mov      x1, x19
L0234  mov      w2, w20
L0235  ldp      x19, x30, [sp, #0x20]
L0236  ldp      x21, x20, [sp, #0x10]
L0237  mov      x0, x22
L0238  ldp      x23, x22, [sp], #0x30
L0239  b        CSRelayCloseReq::unpack
L0240  ldp      x19, x30, [sp, #0x20]
L0241  ldp      x21, x20, [sp, #0x10]
L0242  mov      w0, wzr
L0243  ldp      x23, x22, [sp], #0x30
L0244  ret
L0245  bl       ext_00011

; 102676  CSRelayPkgBody::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
