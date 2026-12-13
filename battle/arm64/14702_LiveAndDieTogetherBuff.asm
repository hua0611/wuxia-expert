; 98965  LiveAndDieTogetherBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd7f]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0xb0]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xb8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0x558]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0xc0]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xd7f]
L0024  ldr      x8, [x19, #0x18]
L0025  cbz      x8, L0255
L0026  ldr      x21, [x8, #0x18]
L0027  cbz      x21, L0255
L0028  adrp     x20, ext_00001
L0029  ldr      x20, [x20, #0x698]
L0030  ldr      x0, [x20]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  ldr      w8, [x21, #0x18]
L0035  cbz      w8, L0256
L0036  add      x0, x21, #0x20
L0037  mov      x1, xzr
L0038  bl       FP::AsInt
L0039  ldr      x8, [x19, #0x18]
L0040  str      w0, [x19, #0x38]
L0041  cbz      x8, L0255
L0042  ldr      x8, [x8, #0x18]
L0043  cbz      x8, L0255
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w9, #1
L0046  b.ls     L0256
L0047  add      x0, x8, #0x28
L0048  mov      x1, xzr
L0049  bl       FP::AsInt
L0050  ldr      x8, [x19, #0x18]
L0051  str      w0, [x19, #0x3c]
L0052  cbz      x8, L0255
L0053  ldr      x8, [x8, #0x18]
L0054  cbz      x8, L0255
L0055  ldr      w9, [x8, #0x18]
L0056  cmp      w9, #2
L0057  b.ls     L0256
L0058  adrp     x21, ext_00023
L0059  ldr      x21, [x21, #0x558]
L0060  add      x0, x8, #0x30
L0061  mov      x1, xzr
L0062  bl       FP::AsInt
L0063  cmp      w0, #1
L0064  b.lt     L0087
L0065  mov      w1, w0
L0066  ldr      x0, [x19, #0x40]
L0067  cbz      x0, L0255
L0068  ldr      w10, [x0, #0x1c]
L0069  ldr      x8, [x0, #0x10]
L0070  ldr      x9, [x21]
L0071  add      w10, w10, #1
L0072  str      w10, [x0, #0x1c]
L0073  cbz      x8, L0255
L0074  ldrsw    x10, [x0, #0x18]
L0075  ldr      w11, [x8, #0x18]
L0076  cmp      w10, w11
L0077  b.hs     L0083
L0078  add      w9, w10, #1
L0079  add      x8, x8, x10, lsl #2
L0080  str      w9, [x0, #0x18]
L0081  str      w1, [x8, #0x20]
L0082  b        L0087
L0083  ldr      x8, [x9, #0x20]
L0084  ldr      x8, [x8, #0xc0]
L0085  ldr      x2, [x8, #0x70]
L0086  bl       ext_00088
L0087  ldr      x8, [x19, #0x18]
L0088  cbz      x8, L0255
L0089  ldr      x22, [x8, #0x18]
L0090  cbz      x22, L0255
L0091  ldr      x0, [x20]
L0092  ldr      w8, [x0, #0xe0]
L0093  cbnz     w8, L0095
L0094  bl       ext_00016
L0095  ldr      w8, [x22, #0x18]
L0096  cmp      w8, #3
L0097  b.ls     L0256
L0098  add      x0, x22, #0x38
L0099  mov      x1, xzr
L0100  bl       FP::AsInt
L0101  cmp      w0, #1
L0102  b.lt     L0125
L0103  mov      w1, w0
L0104  ldr      x0, [x19, #0x40]
L0105  cbz      x0, L0255
L0106  ldr      w10, [x0, #0x1c]
L0107  ldr      x8, [x0, #0x10]
L0108  ldr      x9, [x21]
L0109  add      w10, w10, #1
L0110  str      w10, [x0, #0x1c]
L0111  cbz      x8, L0255
L0112  ldrsw    x10, [x0, #0x18]
L0113  ldr      w11, [x8, #0x18]
L0114  cmp      w10, w11
L0115  b.hs     L0121
L0116  add      w9, w10, #1
L0117  add      x8, x8, x10, lsl #2
L0118  str      w9, [x0, #0x18]
L0119  str      w1, [x8, #0x20]
L0120  b        L0125
L0121  ldr      x8, [x9, #0x20]
L0122  ldr      x8, [x8, #0xc0]
L0123  ldr      x2, [x8, #0x70]
L0124  bl       ext_00088
L0125  ldr      x8, [x19, #0x18]
L0126  cbz      x8, L0255
L0127  ldr      x9, [x8, #0x18]
L0128  cbz      x9, L0255
L0129  ldr      w10, [x9, #0x18]
L0130  cmp      w10, #4
L0131  b.ls     L0256
L0132  ldr      x9, [x9, #0x40]
L0133  str      x9, [x19, #0x48]
L0134  ldr      x22, [x8, #0x18]
L0135  cbz      x22, L0255
L0136  ldr      x0, [x20]
L0137  ldr      w8, [x0, #0xe0]
L0138  cbnz     w8, L0140
L0139  bl       ext_00016
L0140  ldr      w8, [x22, #0x18]
L0141  cmp      w8, #5
L0142  b.ls     L0256
L0143  add      x0, x22, #0x48
L0144  mov      x1, xzr
L0145  bl       FP::AsInt
L0146  ldr      x8, [x19, #0x18]
L0147  str      w0, [x19, #0x50]
L0148  cbz      x8, L0255
L0149  ldr      x8, [x8, #0x18]
L0150  cbz      x8, L0255
L0151  ldr      w9, [x8, #0x18]
L0152  cmp      w9, #6
L0153  b.ls     L0256
L0154  add      x0, x8, #0x50
L0155  mov      x1, xzr
L0156  bl       FP::AsInt
L0157  cmp      w0, #1
L0158  b.lt     L0181
L0159  mov      w1, w0
L0160  ldr      x0, [x19, #0x58]
L0161  cbz      x0, L0255
L0162  ldr      w10, [x0, #0x1c]
L0163  ldr      x8, [x0, #0x10]
L0164  ldr      x9, [x21]
L0165  add      w10, w10, #1
L0166  str      w10, [x0, #0x1c]
L0167  cbz      x8, L0255
L0168  ldrsw    x10, [x0, #0x18]
L0169  ldr      w11, [x8, #0x18]
L0170  cmp      w10, w11
L0171  b.hs     L0177
L0172  add      w9, w10, #1
L0173  add      x8, x8, x10, lsl #2
L0174  str      w9, [x0, #0x18]
L0175  str      w1, [x8, #0x20]
L0176  b        L0181
L0177  ldr      x8, [x9, #0x20]
L0178  ldr      x8, [x8, #0xc0]
L0179  ldr      x2, [x8, #0x70]
L0180  bl       ext_00088
L0181  ldr      x8, [x19, #0x18]
L0182  cbz      x8, L0255
L0183  ldr      x22, [x8, #0x18]
L0184  cbz      x22, L0255
L0185  ldr      x0, [x20]
L0186  ldr      w8, [x0, #0xe0]
L0187  cbnz     w8, L0189
L0188  bl       ext_00016
L0189  ldr      w8, [x22, #0x18]
L0190  cmp      w8, #7
L0191  b.ls     L0256
L0192  add      x0, x22, #0x58
L0193  mov      x1, xzr
L0194  bl       FP::AsInt
L0195  cmp      w0, #1
L0196  b.lt     L0219
L0197  mov      w1, w0
L0198  ldr      x0, [x19, #0x58]
L0199  cbz      x0, L0255
L0200  ldr      w10, [x0, #0x1c]
L0201  ldr      x8, [x0, #0x10]
L0202  ldr      x9, [x21]
L0203  add      w10, w10, #1
L0204  str      w10, [x0, #0x1c]
L0205  cbz      x8, L0255
L0206  ldrsw    x10, [x0, #0x18]
L0207  ldr      w11, [x8, #0x18]
L0208  cmp      w10, w11
L0209  b.hs     L0215
L0210  add      w9, w10, #1
L0211  add      x8, x8, x10, lsl #2
L0212  str      w9, [x0, #0x18]
L0213  str      w1, [x8, #0x20]
L0214  b        L0219
L0215  ldr      x8, [x9, #0x20]
L0216  ldr      x8, [x8, #0xc0]
L0217  ldr      x2, [x8, #0x70]
L0218  bl       ext_00088
L0219  ldr      x8, [x19, #0x10]
L0220  cbz      x8, L0255
L0221  ldr      w9, [x8, #0x14]
L0222  ldr      x8, [x19, #0x20]
L0223  str      w9, [x19, #0x68]
L0224  cbz      x8, L0255
L0225  adrp     x9, ext_00241
L0226  ldr      x9, [x9, #0xb0]
L0227  adrp     x21, ext_00241
L0228  ldr      x20, [x8, #0x200]
L0229  ldr      x0, [x9]
L0230  ldr      x21, [x21, #0xc0]
L0231  bl       ext_00004
L0232  ldr      x2, [x21]
L0233  mov      x1, x19
L0234  mov      x3, xzr
L0235  mov      x21, x0
L0236  bl       ext_00249
L0237  cbz      x20, L0255
L0238  adrp     x8, ext_00241
L0239  ldr      x8, [x8, #0xb8]
L0240  ldr      x3, [x19, #0x20]
L0241  mov      w1, #0xd
L0242  mov      x0, x20
L0243  ldr      x4, [x8]
L0244  mov      x2, x21
L0245  bl       ext_00250
L0246  ldr      x0, [x19, #0x20]
L0247  cbz      x0, L0255
L0248  ldr      w1, [x19, #0x68]
L0249  ldp      x19, x30, [sp, #0x20]
L0250  ldp      x21, x20, [sp, #0x10]
L0251  mov      w2, #1
L0252  mov      x3, xzr
L0253  ldr      x22, [sp], #0x30
L0254  b        ActorEntity::SetLiveAndDieTogetherState
L0255  bl       ext_00011
L0256  bl       ext_00012

; 98966  LiveAndDieTogetherBuff::LiveAndDieTogetherStateChange(buffId, oldState, newState)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00000
L0006  ldrb     w8, [x23, #0xd80]
L0007  mov      w21, w3
L0008  mov      w22, w2
L0009  mov      w20, w1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0029
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0xb28]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xd60]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xe68]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0xc8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00241
L0025  ldr      x0, [x0, #0xd0]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x23, #0xd80]
L0029  ldr      w8, [x19, #0x68]
L0030  cmp      w8, w20
L0031  b.ne     L0135
L0032  ldr      x8, [x19, #0x20]
L0033  cbz      x8, L0141
L0034  ldr      x9, [x8, #0x90]
L0035  cbz      x9, L0135
L0036  cmp      w21, #1
L0037  b.eq     L0087
L0038  cmp      w21, #2
L0039  b.ne     L0135
L0040  ldr      x8, [x9, #0x28]
L0041  cbz      x8, L0141
L0042  ldr      x21, [x8, #0x40]
L0043  cbz      x21, L0141
L0044  ldr      w8, [x21, #0x18]
L0045  adrp     x24, ext_00191
L0046  ldr      x24, [x24, #0xe68]
L0047  cmp      w8, #1
L0048  b.lt     L0070
L0049  adrp     x26, ext_00023
L0050  adrp     x25, ext_00241
L0051  adrp     x23, ext_00241
L0052  ldr      x26, [x26, #0xb28]
L0053  ldr      x25, [x25, #0xc8]
L0054  ldr      x23, [x23, #0xd0]
L0055  mov      w22, wzr
L0056  ldr      x2, [x24]
L0057  mov      x0, x21
L0058  mov      w1, w22
L0059  bl       ext_00039
L0060  cbz      x0, L0141
L0061  ldr      w1, [x19, #0x68]
L0062  mov      x2, xzr
L0063  bl       ActorEntity::getLiveAndDieTogetherState
L0064  cmp      w0, #1
L0065  b.eq     L0101
L0066  ldr      w8, [x21, #0x18]
L0067  add      w22, w22, #1
L0068  cmp      w22, w8
L0069  b.lt     L0056
L0070  cmp      w8, #1
L0071  b.lt     L0135
L0072  mov      w19, wzr
L0073  ldr      x2, [x24]
L0074  mov      x0, x21
L0075  mov      w1, w19
L0076  bl       ext_00039
L0077  cbz      x0, L0141
L0078  ldr      x0, [x0, #0xa0]
L0079  cbz      x0, L0141
L0080  mov      w1, w20
L0081  bl       BuffManger::TriggerDieTogetherToDie
L0082  ldr      w8, [x21, #0x18]
L0083  add      w19, w19, #1
L0084  cmp      w19, w8
L0085  b.lt     L0073
L0086  b        L0135
L0087  cmp      w22, #2
L0088  b.ne     L0135
L0089  ldr      x0, [x8, #0xa0]
L0090  cbz      x0, L0141
L0091  ldr      w1, [x19, #0x38]
L0092  bl       BuffManger::RmvBuff
L0093  mov      x0, x19
L0094  ldp      x19, x30, [sp, #0x40]
L0095  ldp      x21, x20, [sp, #0x30]
L0096  ldp      x23, x22, [sp, #0x20]
L0097  ldp      x25, x24, [sp, #0x10]
L0098  mov      w1, #1
L0099  ldr      x26, [sp], #0x50
L0100  b        LiveAndDieTogetherBuff::DieTogetherToLiveSelectTargetAddBuff
L0101  ldr      x2, [x19, #0x20]
L0102  cbz      x2, L0141
L0103  ldr      x0, [x2, #0xa0]
L0104  cbz      x0, L0141
L0105  ldr      w1, [x19, #0x38]
L0106  mov      w3, wzr
L0107  mov      w4, wzr
L0108  mov      w5, wzr
L0109  mov      w6, wzr
L0110  bl       BuffManger::AddBuff
L0111  mov      w1, #1
L0112  mov      x0, x19
L0113  bl       LiveAndDieTogetherBuff::DieTogetherSelectTargetAddBuff
L0114  mov      x0, x19
L0115  mov      x1, xzr
L0116  bl       BuffBaseFunc::get_Context
L0117  cbz      x0, L0141
L0118  ldr      x21, [x0, #0x58]
L0119  ldr      x0, [x26]
L0120  ldr      x20, [x19, #0x48]
L0121  bl       ext_00004
L0122  ldr      x2, [x25]
L0123  mov      x1, x19
L0124  mov      x3, xzr
L0125  mov      x22, x0
L0126  bl       ext_00024
L0127  cbz      x21, L0141
L0128  ldr      x1, [x23]
L0129  mov      x0, x21
L0130  mov      x2, x20
L0131  mov      x3, x22
L0132  mov      x4, xzr
L0133  bl       FTimerMgr::CreateOnceTimer
L0134  str      x0, [x19, #0x60]
L0135  ldp      x19, x30, [sp, #0x40]
L0136  ldp      x21, x20, [sp, #0x30]
L0137  ldp      x23, x22, [sp, #0x20]
L0138  ldp      x25, x24, [sp, #0x10]
L0139  ldr      x26, [sp], #0x50
L0140  ret
L0141  bl       ext_00011

; 98967  LiveAndDieTogetherBuff::ChangeToLive()
L0000  str      x30, [sp, #-0x10]!
L0001  mov      x8, x0
L0002  ldr      x0, [x0, #0x20]
L0003  cbz      x0, L0009
L0004  ldr      w1, [x8, #0x68]
L0005  mov      w2, #1
L0006  mov      x3, xzr
L0007  ldr      x30, [sp], #0x10
L0008  b        ActorEntity::SetLiveAndDieTogetherState
L0009  bl       ext_00011

; 98968  LiveAndDieTogetherBuff::DieTogetherSelectTargetAddBuff(isAdd)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xd81]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xd60]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa08]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xe68]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xa10]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xd81]
L0023  ldr      w8, [x20, #0x3c]
L0024  sub      w8, w8, #1
L0025  cmp      w8, #3
L0026  b.hi     L0185
L0027  adrp     x9, ext_00114
L0028  add      x9, x9, #0xce8
L0029  adrp     x25, ext_00191
L0030  adr      x10, L0035
L0031  ldrb     w11, [x9, x8]
L0032  add      x10, x10, x11, lsl #2
L0033  ldr      x25, [x25, #0xe68]
L0034  br       x10
L0035  ldr      x1, [x20, #0x20]
L0036  ldr      x2, [x20, #0x40]
L0037  and      w3, w19, #1
L0038  mov      x0, x20
L0039  ldp      x19, x30, [sp, #0x30]
L0040  ldp      x21, x20, [sp, #0x20]
L0041  ldp      x23, x22, [sp, #0x10]
L0042  ldp      x25, x24, [sp], #0x40
L0043  b        LiveAndDieTogetherBuff::AddBuff
L0044  ldr      x8, [x20, #0x20]
L0045  cbz      x8, L0190
L0046  ldr      x8, [x8, #0x90]
L0047  cbz      x8, L0185
L0048  ldr      x8, [x8, #0x28]
L0049  cbz      x8, L0190
L0050  ldr      x21, [x8, #0x40]
L0051  cbz      x21, L0190
L0052  ldr      w8, [x21, #0x18]
L0053  cmp      w8, #1
L0054  b.lt     L0069
L0055  mov      w22, wzr
L0056  ldr      x2, [x25]
L0057  mov      x0, x21
L0058  mov      w1, w22
L0059  bl       ext_00039
L0060  ldr      x2, [x20, #0x40]
L0061  mov      x1, x0
L0062  and      w3, w19, #1
L0063  mov      x0, x20
L0064  bl       LiveAndDieTogetherBuff::AddBuff
L0065  ldr      w8, [x21, #0x18]
L0066  add      w22, w22, #1
L0067  cmp      w22, w8
L0068  b.lt     L0056
L0069  ldr      x8, [x20, #0x20]
L0070  cbz      x8, L0190
L0071  ldr      x8, [x8, #0x90]
L0072  cbz      x8, L0190
L0073  ldr      x8, [x8, #0x30]
L0074  cbz      x8, L0190
L0075  ldr      x21, [x8, #0x30]
L0076  cbz      x21, L0190
L0077  ldr      w8, [x21, #0x18]
L0078  cmp      w8, #1
L0079  b.lt     L0185
L0080  adrp     x23, ext_00001
L0081  ldr      x23, [x23, #0xa10]
L0082  mov      w22, wzr
L0083  ldr      x2, [x23]
L0084  mov      x0, x21
L0085  mov      w1, w22
L0086  bl       ext_00039
L0087  ldr      x2, [x20, #0x40]
L0088  mov      x1, x0
L0089  and      w3, w19, #1
L0090  mov      x0, x20
L0091  bl       LiveAndDieTogetherBuff::AddBuff
L0092  ldr      w8, [x21, #0x18]
L0093  add      w22, w22, #1
L0094  cmp      w22, w8
L0095  b.lt     L0083
L0096  b        L0185
L0097  ldr      x8, [x20, #0x20]
L0098  cbz      x8, L0190
L0099  ldr      x8, [x8, #0x90]
L0100  cbz      x8, L0190
L0101  ldr      x8, [x8, #0x28]
L0102  cbz      x8, L0190
L0103  ldr      x21, [x8, #0x40]
L0104  cbz      x21, L0190
L0105  ldr      w8, [x21, #0x18]
L0106  cmp      w8, #1
L0107  b.lt     L0185
L0108  mov      w22, wzr
L0109  ldr      x2, [x25]
L0110  mov      x0, x21
L0111  mov      w1, w22
L0112  bl       ext_00039
L0113  mov      x23, x0
L0114  tbz      w19, #0, L0126
L0115  cbz      x23, L0190
L0116  ldr      x0, [x23, #0xa0]
L0117  cbz      x0, L0190
L0118  ldr      w1, [x20, #0x68]
L0119  bl       BuffManger::GetBuffItem
L0120  cbz      x0, L0131
L0121  ldr      x2, [x20, #0x40]
L0122  mov      w3, #1
L0123  mov      x0, x20
L0124  mov      x1, x23
L0125  b        L0130
L0126  ldr      x2, [x20, #0x40]
L0127  mov      x0, x20
L0128  mov      x1, x23
L0129  mov      w3, wzr
L0130  bl       LiveAndDieTogetherBuff::AddBuff
L0131  ldr      w8, [x21, #0x18]
L0132  add      w22, w22, #1
L0133  cmp      w22, w8
L0134  b.lt     L0109
L0135  b        L0185
L0136  ldr      x8, [x20, #0x20]
L0137  cbz      x8, L0190
L0138  ldr      x8, [x8, #0x90]
L0139  cbz      x8, L0190
L0140  ldr      x8, [x8, #0x28]
L0141  cbz      x8, L0190
L0142  ldr      x21, [x8, #0x40]
L0143  cbz      x21, L0190
L0144  ldr      w8, [x21, #0x18]
L0145  cmp      w8, #1
L0146  b.lt     L0185
L0147  mov      w22, wzr
L0148  ldr      x2, [x25]
L0149  mov      x0, x21
L0150  mov      w1, w22
L0151  bl       ext_00039
L0152  mov      x23, x0
L0153  tbz      w19, #0, L0176
L0154  cbz      x23, L0190
L0155  mov      x0, x23
L0156  mov      x1, xzr
L0157  bl       ActorEntity::get_ActorID
L0158  ldr      x8, [x20, #0x20]
L0159  cbz      x8, L0190
L0160  mov      w24, w0
L0161  mov      x0, x8
L0162  mov      x1, xzr
L0163  bl       ActorEntity::get_ActorID
L0164  cmp      w24, w0
L0165  b.eq     L0181
L0166  ldr      x0, [x23, #0xa0]
L0167  cbz      x0, L0190
L0168  ldr      w1, [x20, #0x68]
L0169  bl       BuffManger::GetBuffItem
L0170  cbz      x0, L0181
L0171  ldr      x2, [x20, #0x40]
L0172  mov      w3, #1
L0173  mov      x0, x20
L0174  mov      x1, x23
L0175  b        L0180
L0176  ldr      x2, [x20, #0x40]
L0177  mov      x0, x20
L0178  mov      x1, x23
L0179  mov      w3, wzr
L0180  bl       LiveAndDieTogetherBuff::AddBuff
L0181  ldr      w8, [x21, #0x18]
L0182  add      w22, w22, #1
L0183  cmp      w22, w8
L0184  b.lt     L0148
L0185  ldp      x19, x30, [sp, #0x30]
L0186  ldp      x21, x20, [sp, #0x20]
L0187  ldp      x23, x22, [sp, #0x10]
L0188  ldp      x25, x24, [sp], #0x40
L0189  ret
L0190  bl       ext_00011

; 98969  LiveAndDieTogetherBuff::DieTogetherToLiveSelectTargetAddBuff(isAdd)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xd82]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xd60]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa08]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xe68]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xa10]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xd82]
L0023  ldr      w8, [x20, #0x50]
L0024  sub      w8, w8, #1
L0025  cmp      w8, #3
L0026  b.hi     L0172
L0027  adrp     x9, ext_00114
L0028  add      x9, x9, #0xcec
L0029  adrp     x25, ext_00191
L0030  adr      x10, L0035
L0031  ldrb     w11, [x9, x8]
L0032  add      x10, x10, x11, lsl #2
L0033  ldr      x25, [x25, #0xe68]
L0034  br       x10
L0035  ldr      x1, [x20, #0x20]
L0036  ldr      x2, [x20, #0x58]
L0037  and      w3, w19, #1
L0038  mov      x0, x20
L0039  ldp      x19, x30, [sp, #0x30]
L0040  ldp      x21, x20, [sp, #0x20]
L0041  ldp      x23, x22, [sp, #0x10]
L0042  ldp      x25, x24, [sp], #0x40
L0043  b        LiveAndDieTogetherBuff::AddBuff
L0044  ldr      x8, [x20, #0x20]
L0045  cbz      x8, L0177
L0046  ldr      x8, [x8, #0x90]
L0047  cbz      x8, L0172
L0048  ldr      x8, [x8, #0x28]
L0049  cbz      x8, L0177
L0050  ldr      x21, [x8, #0x40]
L0051  cbz      x21, L0177
L0052  ldr      w8, [x21, #0x18]
L0053  cmp      w8, #1
L0054  b.lt     L0069
L0055  mov      w22, wzr
L0056  ldr      x2, [x25]
L0057  mov      x0, x21
L0058  mov      w1, w22
L0059  bl       ext_00039
L0060  ldr      x2, [x20, #0x58]
L0061  mov      x1, x0
L0062  and      w3, w19, #1
L0063  mov      x0, x20
L0064  bl       LiveAndDieTogetherBuff::AddBuff
L0065  ldr      w8, [x21, #0x18]
L0066  add      w22, w22, #1
L0067  cmp      w22, w8
L0068  b.lt     L0056
L0069  ldr      x8, [x20, #0x20]
L0070  cbz      x8, L0177
L0071  ldr      x8, [x8, #0x90]
L0072  cbz      x8, L0177
L0073  ldr      x8, [x8, #0x30]
L0074  cbz      x8, L0177
L0075  ldr      x21, [x8, #0x30]
L0076  cbz      x21, L0177
L0077  ldr      w8, [x21, #0x18]
L0078  cmp      w8, #1
L0079  b.lt     L0172
L0080  adrp     x23, ext_00001
L0081  ldr      x23, [x23, #0xa10]
L0082  mov      w22, wzr
L0083  ldr      x2, [x23]
L0084  mov      x0, x21
L0085  mov      w1, w22
L0086  bl       ext_00039
L0087  ldr      x2, [x20, #0x58]
L0088  mov      x1, x0
L0089  and      w3, w19, #1
L0090  mov      x0, x20
L0091  bl       LiveAndDieTogetherBuff::AddBuff
L0092  ldr      w8, [x21, #0x18]
L0093  add      w22, w22, #1
L0094  cmp      w22, w8
L0095  b.lt     L0083
L0096  b        L0172
L0097  ldr      x8, [x20, #0x20]
L0098  cbz      x8, L0177
L0099  ldr      x8, [x8, #0x90]
L0100  cbz      x8, L0177
L0101  ldr      x8, [x8, #0x28]
L0102  cbz      x8, L0177
L0103  ldr      x21, [x8, #0x40]
L0104  cbz      x21, L0177
L0105  ldr      w8, [x21, #0x18]
L0106  cmp      w8, #1
L0107  b.lt     L0172
L0108  mov      w22, wzr
L0109  ldr      x2, [x25]
L0110  mov      x0, x21
L0111  mov      w1, w22
L0112  bl       ext_00039
L0113  cbz      x0, L0177
L0114  mov      x23, x0
L0115  ldr      x0, [x0, #0xa0]
L0116  cbz      x0, L0177
L0117  ldr      w1, [x20, #0x68]
L0118  bl       BuffManger::GetBuffItem
L0119  cbz      x0, L0125
L0120  ldr      x2, [x20, #0x58]
L0121  and      w3, w19, #1
L0122  mov      x0, x20
L0123  mov      x1, x23
L0124  bl       LiveAndDieTogetherBuff::AddBuff
L0125  ldr      w8, [x21, #0x18]
L0126  add      w22, w22, #1
L0127  cmp      w22, w8
L0128  b.lt     L0109
L0129  b        L0172
L0130  ldr      x8, [x20, #0x20]
L0131  cbz      x8, L0177
L0132  ldr      x8, [x8, #0x90]
L0133  cbz      x8, L0177
L0134  ldr      x8, [x8, #0x28]
L0135  cbz      x8, L0177
L0136  ldr      x21, [x8, #0x40]
L0137  cbz      x21, L0177
L0138  ldr      w8, [x21, #0x18]
L0139  cmp      w8, #1
L0140  b.lt     L0172
L0141  mov      w22, wzr
L0142  ldr      x2, [x25]
L0143  mov      x0, x21
L0144  mov      w1, w22
L0145  bl       ext_00039
L0146  cbz      x0, L0177
L0147  mov      x1, xzr
L0148  mov      x23, x0
L0149  bl       ActorEntity::get_ActorID
L0150  ldr      x8, [x20, #0x20]
L0151  cbz      x8, L0177
L0152  mov      w24, w0
L0153  mov      x0, x8
L0154  mov      x1, xzr
L0155  bl       ActorEntity::get_ActorID
L0156  cmp      w24, w0
L0157  b.eq     L0168
L0158  ldr      x0, [x23, #0xa0]
L0159  cbz      x0, L0177
L0160  ldr      w1, [x20, #0x68]
L0161  bl       BuffManger::GetBuffItem
L0162  cbz      x0, L0168
L0163  ldr      x2, [x20, #0x58]
L0164  and      w3, w19, #1
L0165  mov      x0, x20
L0166  mov      x1, x23
L0167  bl       LiveAndDieTogetherBuff::AddBuff
L0168  ldr      w8, [x21, #0x18]
L0169  add      w22, w22, #1
L0170  cmp      w22, w8
L0171  b.lt     L0142
L0172  ldp      x19, x30, [sp, #0x30]
L0173  ldp      x21, x20, [sp, #0x20]
L0174  ldp      x23, x22, [sp, #0x10]
L0175  ldp      x25, x24, [sp], #0x40
L0176  ret
L0177  bl       ext_00011

; 98970  LiveAndDieTogetherBuff::AddBuff(actorEntity, buffIdList, isAdd)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xd83]
L0006  mov      w19, w3
L0007  mov      x20, x2
L0008  mov      x21, x1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x538]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x548]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0xd83]
L0019  cbz      x20, L0053
L0020  ldr      w8, [x20, #0x18]
L0021  cmp      w8, #1
L0022  b.lt     L0048
L0023  adrp     x24, ext_00023
L0024  ldr      x24, [x24, #0x548]
L0025  mov      w23, wzr
L0026  ldr      x2, [x24]
L0027  mov      x0, x20
L0028  mov      w1, w23
L0029  bl       ext_00193
L0030  cbz      x21, L0053
L0031  mov      w1, w0
L0032  ldr      x0, [x21, #0xa0]
L0033  tbz      w19, #0, L0042
L0034  cbz      x0, L0053
L0035  ldr      x2, [x22, #0x20]
L0036  mov      w3, wzr
L0037  mov      w4, wzr
L0038  mov      w5, wzr
L0039  mov      w6, wzr
L0040  bl       BuffManger::AddBuff
L0041  b        L0044
L0042  cbz      x0, L0053
L0043  bl       BuffManger::RmvBuff
L0044  ldr      w8, [x20, #0x18]
L0045  add      w23, w23, #1
L0046  cmp      w23, w8
L0047  b.lt     L0026
L0048  ldp      x19, x30, [sp, #0x30]
L0049  ldp      x21, x20, [sp, #0x20]
L0050  ldp      x23, x22, [sp, #0x10]
L0051  ldr      x24, [sp], #0x40
L0052  ret
L0053  bl       ext_00011

; 98971  LiveAndDieTogetherBuff::IsDieTogetherState()
L0000  str      x30, [sp, #-0x10]!
L0001  mov      x8, x0
L0002  ldr      x0, [x0, #0x20]
L0003  cbz      x0, L0011
L0004  ldr      w1, [x8, #0x68]
L0005  mov      x2, xzr
L0006  bl       ActorEntity::getLiveAndDieTogetherState
L0007  cmp      w0, #2
L0008  cset     w0, eq
L0009  ldr      x30, [sp], #0x10
L0010  ret
L0011  bl       ext_00011

; 98972  LiveAndDieTogetherBuff::TriggerDieTogetherToDie(buffId)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      w8, [x0, #0x68]
L0002  cmp      w8, w1
L0003  b.ne     L0017
L0004  mov      x19, x0
L0005  ldr      x0, [x0, #0x20]
L0006  cbz      x0, L0019
L0007  mov      w1, wzr
L0008  mov      x2, xzr
L0009  bl       ActorEntity::TriggerDie
L0010  ldr      x8, [x19, #0x20]
L0011  cbz      x8, L0019
L0012  ldr      x0, [x8, #0xa0]
L0013  cbz      x0, L0019
L0014  ldr      w1, [x19, #0x68]
L0015  ldp      x19, x30, [sp], #0x10
L0016  b        BuffManger::RmvBuff
L0017  ldp      x19, x30, [sp], #0x10
L0018  ret
L0019  bl       ext_00011

; 98973  LiveAndDieTogetherBuff::LiveAndDieTogetherCanLockHp(isDieTogetherState)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xd84]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xd60]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xe68]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0xd84]
L0017  ldr      x8, [x20, #0x20]
L0018  cbz      x8, L0081
L0019  ldr      x8, [x8, #0x90]
L0020  cbz      x8, L0067
L0021  ldr      x8, [x8, #0x28]
L0022  cbz      x8, L0081
L0023  ldr      x21, [x8, #0x40]
L0024  cbz      x21, L0081
L0025  ldr      w8, [x21, #0x18]
L0026  cmp      w8, #1
L0027  b.lt     L0057
L0028  adrp     x25, ext_00191
L0029  ldr      x25, [x25, #0xe68]
L0030  mov      w22, wzr
L0031  ldr      x2, [x25]
L0032  mov      x0, x21
L0033  mov      w1, w22
L0034  bl       ext_00039
L0035  cbz      x0, L0081
L0036  mov      x1, xzr
L0037  mov      x23, x0
L0038  bl       ActorEntity::get_ActorID
L0039  ldr      x8, [x20, #0x20]
L0040  cbz      x8, L0081
L0041  mov      w24, w0
L0042  mov      x0, x8
L0043  mov      x1, xzr
L0044  bl       ActorEntity::get_ActorID
L0045  cmp      w24, w0
L0046  b.eq     L0053
L0047  ldr      w1, [x20, #0x68]
L0048  mov      x0, x23
L0049  mov      x2, xzr
L0050  bl       ActorEntity::getLiveAndDieTogetherState
L0051  cmp      w0, #1
L0052  b.eq     L0069
L0053  ldr      w8, [x21, #0x18]
L0054  add      w22, w22, #1
L0055  cmp      w22, w8
L0056  b.lt     L0031
L0057  ldr      x0, [x20, #0x20]
L0058  cbz      x0, L0081
L0059  ldr      w1, [x20, #0x68]
L0060  mov      w2, #2
L0061  mov      x3, xzr
L0062  bl       ActorEntity::SetLiveAndDieTogetherState
L0063  mov      w0, wzr
L0064  mov      w8, #1
L0065  strb     w8, [x19]
L0066  b        L0076
L0067  mov      w0, wzr
L0068  b        L0076
L0069  ldr      x0, [x20, #0x20]
L0070  cbz      x0, L0081
L0071  ldr      w1, [x20, #0x68]
L0072  mov      w2, #2
L0073  mov      x3, xzr
L0074  bl       ActorEntity::SetLiveAndDieTogetherState
L0075  mov      w0, #1
L0076  ldp      x19, x30, [sp, #0x30]
L0077  ldp      x21, x20, [sp, #0x20]
L0078  ldp      x23, x22, [sp, #0x10]
L0079  ldp      x25, x24, [sp], #0x40
L0080  ret
L0081  bl       ext_00011

; 98974  LiveAndDieTogetherBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd85]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xb0]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0xd8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0xc0]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xd85]
L0017  mov      x0, x19
L0018  mov      x1, xzr
L0019  bl       BuffBaseFunc::OnDestroy
L0020  ldr      x0, [x19, #0x20]
L0021  cbz      x0, L0067
L0022  ldr      w1, [x19, #0x68]
L0023  mov      x2, xzr
L0024  bl       ActorEntity::RemoveLiveAndDieTogetherState
L0025  ldr      x8, [x19, #0x20]
L0026  cbz      x8, L0067
L0027  ldr      x0, [x8, #0xa0]
L0028  cbz      x0, L0067
L0029  ldr      w1, [x19, #0x38]
L0030  bl       BuffManger::RmvBuff
L0031  ldr      x8, [x19, #0x20]
L0032  cbz      x8, L0067
L0033  adrp     x9, ext_00241
L0034  ldr      x9, [x9, #0xb0]
L0035  adrp     x21, ext_00241
L0036  ldr      x20, [x8, #0x200]
L0037  ldr      x0, [x9]
L0038  ldr      x21, [x21, #0xc0]
L0039  bl       ext_00004
L0040  ldr      x2, [x21]
L0041  mov      x1, x19
L0042  mov      x3, xzr
L0043  mov      x21, x0
L0044  bl       ext_00249
L0045  cbz      x20, L0067
L0046  adrp     x8, ext_00241
L0047  ldr      x8, [x8, #0xd8]
L0048  mov      w1, #0xd
L0049  mov      x0, x20
L0050  mov      x2, x21
L0051  ldr      x3, [x8]
L0052  bl       ext_00251
L0053  mov      x0, x19
L0054  mov      w1, wzr
L0055  bl       LiveAndDieTogetherBuff::DieTogetherSelectTargetAddBuff
L0056  mov      x0, x19
L0057  mov      x1, xzr
L0058  bl       BuffBaseFunc::get_Context
L0059  cbz      x0, L0067
L0060  ldr      x0, [x0, #0x58]
L0061  cbz      x0, L0067
L0062  add      x1, x19, #0x60
L0063  ldp      x19, x30, [sp, #0x10]
L0064  mov      x2, xzr
L0065  ldp      x21, x20, [sp], #0x20
L0066  b        FTimerMgr::DestroyTimer
L0067  bl       ext_00011

; 98975  LiveAndDieTogetherBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x21, ext_00194
L0006  ldrb     w8, [x20, #0xd86]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x21, [x21, #0x1a0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00194
L0012  ldr      x0, [x0, #0x1a0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xd86]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x21]
L0022  mov      w1, #2
L0023  mov      x20, x0
L0024  bl       ext_00195
L0025  str      x20, [x19, #0x40]
L0026  ldr      x0, [x22]
L0027  bl       ext_00004
L0028  ldr      x2, [x21]
L0029  mov      w1, #2
L0030  mov      x20, x0
L0031  bl       ext_00195
L0032  str      x20, [x19, #0x58]
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  mov      x1, xzr
L0037  ldr      x22, [sp], #0x30
L0038  b        BuffBaseFunc::.ctor
