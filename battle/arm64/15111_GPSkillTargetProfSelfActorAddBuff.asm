; 101737  GPSkillTargetProfSelfActorAddBuff::OnInit()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa02]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x558]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00017
L0014  ldr      x0, [x0, #0x508]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xa02]
L0018  ldr      x8, [x19, #0x18]
L0019  cbz      x8, L0132
L0020  ldr      x8, [x8, #0x18]
L0021  cbz      x8, L0132
L0022  ldr      w9, [x8, #0x18]
L0023  cbz      w9, L0133
L0024  adrp     x21, ext_00001
L0025  ldr      x21, [x21, #0x698]
L0026  ldr      x20, [x8, #0x20]
L0027  ldr      x0, [x21]
L0028  ldr      w9, [x0, #0xe0]
L0029  cbnz     w9, L0031
L0030  bl       ext_00016
L0031  mov      x0, x20
L0032  mov      x1, xzr
L0033  bl       FP::op_Explicit
L0034  ldr      x8, [x19, #0x18]
L0035  strb     w0, [x19, #0x20]
L0036  cbz      x8, L0132
L0037  ldr      x8, [x8, #0x18]
L0038  cbz      x8, L0132
L0039  ldr      w9, [x8, #0x18]
L0040  cmp      w9, #1
L0041  b.ls     L0133
L0042  ldr      x0, [x8, #0x28]
L0043  mov      x1, xzr
L0044  bl       FP::op_Explicit
L0045  ldr      x8, [x19, #0x28]
L0046  str      w0, [x19, #0x24]
L0047  cbz      x8, L0132
L0048  ldr      w9, [x8, #0x1c]
L0049  add      w9, w9, #1
L0050  stp      wzr, w9, [x8, #0x18]
L0051  ldr      x8, [x19, #0x18]
L0052  cbz      x8, L0132
L0053  ldr      x8, [x8, #0x18]
L0054  cbz      x8, L0132
L0055  ldr      w9, [x8, #0x18]
L0056  cmp      w9, #2
L0057  b.ls     L0133
L0058  ldr      x0, [x8, #0x30]
L0059  adrp     x22, ext_00023
L0060  ldr      x22, [x22, #0x558]
L0061  mov      x1, xzr
L0062  bl       FP::op_Explicit
L0063  mov      x1, x0
L0064  cmp      w1, #1
L0065  b.lt     L0087
L0066  ldr      x0, [x19, #0x28]
L0067  cbz      x0, L0132
L0068  ldr      w10, [x0, #0x1c]
L0069  ldr      x8, [x0, #0x10]
L0070  ldr      x9, [x22]
L0071  add      w10, w10, #1
L0072  str      w10, [x0, #0x1c]
L0073  cbz      x8, L0132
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
L0088  cbz      x8, L0132
L0089  ldr      x8, [x8, #0x18]
L0090  cbz      x8, L0132
L0091  ldr      w9, [x8, #0x18]
L0092  cmp      w9, #3
L0093  b.ls     L0133
L0094  ldr      x0, [x21]
L0095  ldr      x20, [x8, #0x38]
L0096  ldr      w9, [x0, #0xe0]
L0097  cbnz     w9, L0099
L0098  bl       ext_00016
L0099  mov      x0, x20
L0100  mov      x1, xzr
L0101  bl       FP::op_Explicit
L0102  mov      x1, x0
L0103  cmp      w1, #1
L0104  b.lt     L0121
L0105  ldr      x0, [x19, #0x28]
L0106  cbz      x0, L0132
L0107  ldr      w10, [x0, #0x1c]
L0108  ldr      x8, [x0, #0x10]
L0109  ldr      x9, [x22]
L0110  add      w10, w10, #1
L0111  str      w10, [x0, #0x1c]
L0112  cbz      x8, L0132
L0113  ldrsw    x10, [x0, #0x18]
L0114  ldr      w11, [x8, #0x18]
L0115  cmp      w10, w11
L0116  b.hs     L0125
L0117  add      w9, w10, #1
L0118  add      x8, x8, x10, lsl #2
L0119  str      w9, [x0, #0x18]
L0120  str      w1, [x8, #0x20]
L0121  ldp      x19, x30, [sp, #0x20]
L0122  ldp      x21, x20, [sp, #0x10]
L0123  ldr      x22, [sp], #0x30
L0124  ret
L0125  ldr      x8, [x9, #0x20]
L0126  ldp      x19, x30, [sp, #0x20]
L0127  ldp      x21, x20, [sp, #0x10]
L0128  ldr      x8, [x8, #0xc0]
L0129  ldr      x2, [x8, #0x70]
L0130  ldr      x22, [sp], #0x30
L0131  b        ext_00088
L0132  bl       ext_00011
L0133  bl       ext_00012

; 101738  GPSkillTargetProfSelfActorAddBuff::OnStart()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  mov      x19, x0
L0004  ldr      x0, [x0, #0x10]
L0005  cbz      x0, L0063
L0006  mov      x1, xzr
L0007  bl       BattlePlayer::get_Context
L0008  cbz      x0, L0063
L0009  mov      x1, xzr
L0010  mov      x20, x0
L0011  bl       BattleContext::GetLogicType
L0012  cmp      w0, #4
L0013  b.ne     L0038
L0014  ldr      x0, [x20, #0x38]
L0015  cbz      x0, L0067
L0016  mov      x1, xzr
L0017  bl       PlayerManager::GetPlayerCnt
L0018  cmp      w0, #1
L0019  b.lt     L0063
L0020  mov      w21, w0
L0021  mov      w22, wzr
L0022  ldr      x0, [x20, #0x38]
L0023  cbz      x0, L0067
L0024  mov      w1, w22
L0025  mov      x2, xzr
L0026  bl       PlayerManager::GetPlayerByIdx
L0027  cbz      x0, L0067
L0028  ldr      x8, [x19, #0x10]
L0029  cbz      x8, L0067
L0030  ldr      x9, [x0, #0x18]
L0031  ldr      x8, [x8, #0x18]
L0032  cmp      x9, x8
L0033  b.ne     L0050
L0034  add      w22, w22, #1
L0035  cmp      w21, w22
L0036  b.ne     L0022
L0037  b        L0063
L0038  ldr      x0, [x20, #0x78]
L0039  cbz      x0, L0067
L0040  ldr      x8, [x0]
L0041  ldr      x9, [x8, #0x378]
L0042  ldr      x1, [x8, #0x380]
L0043  blr      x9
L0044  cbz      x0, L0063
L0045  ldrb     w8, [x19, #0x20]
L0046  cbz      w8, L0056
L0047  ldrb     w9, [x0, #0xd8]
L0048  cbnz     w9, L0054
L0049  b        L0063
L0050  ldrb     w8, [x19, #0x20]
L0051  cbz      w8, L0056
L0052  ldrb     w9, [x0, #0x9c]
L0053  cbz      w9, L0063
L0054  cmp      w9, w8
L0055  b.ne     L0063
L0056  mov      x0, x19
L0057  bl       GPSkillTargetProfSelfActorAddBuff::AddToCache
L0058  mov      x0, x19
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  ldr      x22, [sp], #0x30
L0062  b        GPSkillTargetProfSelfActorAddBuff::CheckAddBuff
L0063  ldp      x19, x30, [sp, #0x20]
L0064  ldp      x21, x20, [sp, #0x10]
L0065  ldr      x22, [sp], #0x30
L0066  ret
L0067  bl       ext_00011

; 101739  GPSkillTargetProfSelfActorAddBuff::CheckAddBuff()
L0000  sub      sp, sp, #0x80
L0001  str      x24, [sp, #0x40]
L0002  stp      x23, x22, [sp, #0x50]
L0003  stp      x21, x20, [sp, #0x60]
L0004  stp      x19, x30, [sp, #0x70]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xa03]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0035
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x420]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x428]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x430]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x438]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0xd60]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xa08]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00191
L0028  ldr      x0, [x0, #0xe68]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xa10]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0xa03]
L0035  stp      xzr, xzr, [sp, #0x28]
L0036  str      xzr, [sp, #0x20]
L0037  ldr      x8, [x19, #0x10]
L0038  cbz      x8, L0175
L0039  ldr      x8, [x8, #0x28]
L0040  cbz      x8, L0175
L0041  ldr      w1, [x19, #0x24]
L0042  cmp      w1, #8
L0043  b.hi     L0055
L0044  ldr      x20, [x8, #0x80]
L0045  adrp     x8, ext_00114
L0046  add      x8, x8, #0x81c
L0047  adrp     x23, ext_00191
L0048  adr      x9, L0053
L0049  ldrb     w10, [x8, x1]
L0050  add      x9, x9, x10, lsl #2
L0051  ldr      x23, [x23, #0xe68]
L0052  br       x9
L0053  mov      x0, x19
L0054  bl       GPSkillTargetProfSelfActorAddBuff::AddByProfession
L0055  ldp      x19, x30, [sp, #0x70]
L0056  ldp      x21, x20, [sp, #0x60]
L0057  ldp      x23, x22, [sp, #0x50]
L0058  ldr      x24, [sp, #0x40]
L0059  add      sp, sp, #0x80
L0060  ret
L0061  cbz      x20, L0175
L0062  ldr      w8, [x20, #0x18]
L0063  cmp      w8, #1
L0064  b.lt     L0077
L0065  mov      w21, wzr
L0066  ldr      x2, [x23]
L0067  mov      x0, x20
L0068  mov      w1, w21
L0069  bl       ext_00039
L0070  mov      x1, x0
L0071  mov      x0, x19
L0072  bl       GPSkillTargetProfSelfActorAddBuff::Trigger
L0073  ldr      w8, [x20, #0x18]
L0074  add      w21, w21, #1
L0075  cmp      w21, w8
L0076  b.lt     L0066
L0077  ldr      x8, [x19, #0x10]
L0078  cbz      x8, L0175
L0079  ldr      x8, [x8, #0x30]
L0080  cbz      x8, L0175
L0081  ldr      x20, [x8, #0x30]
L0082  cbz      x20, L0175
L0083  ldr      w8, [x20, #0x18]
L0084  cmp      w8, #1
L0085  b.lt     L0055
L0086  adrp     x22, ext_00001
L0087  ldr      x22, [x22, #0xa10]
L0088  mov      w21, wzr
L0089  ldr      x2, [x22]
L0090  mov      x0, x20
L0091  mov      w1, w21
L0092  bl       ext_00039
L0093  mov      x1, x0
L0094  mov      x0, x19
L0095  bl       GPSkillTargetProfSelfActorAddBuff::Trigger
L0096  ldr      w8, [x20, #0x18]
L0097  add      w21, w21, #1
L0098  cmp      w21, w8
L0099  b.lt     L0089
L0100  b        L0055
L0101  mov      x0, x19
L0102  bl       GPSkillTargetProfSelfActorAddBuff::RandomAdd
L0103  b        L0055
L0104  cbz      x20, L0175
L0105  adrp     x8, ext_00137
L0106  ldr      x8, [x8, #0x438]
L0107  adrp     x24, ext_00137
L0108  adrp     x22, ext_00137
L0109  mov      x0, x20
L0110  ldr      x1, [x8]
L0111  ldr      x24, [x24, #0x428]
L0112  ldr      x22, [x22, #0x420]
L0113  add      x8, sp, #8
L0114  bl       ext_00126
L0115  ldur     q0, [sp, #8]
L0116  ldr      x8, [sp, #0x18]
L0117  str      q0, [sp, #0x20]
L0118  str      x8, [sp, #0x30]
L0119  ldr      x1, [x24]
L0120  add      x0, sp, #0x20
L0121  bl       ext_00127
L0122  tbz      w0, #0, L0137
L0123  ldr      x21, [sp, #0x30]
L0124  cbz      x21, L0141
L0125  ldr      x8, [x21]
L0126  ldr      x1, [x8, #0x2b0]
L0127  ldr      x9, [x8, #0x2a8]
L0128  mov      x0, x21
L0129  blr      x9
L0130  tbz      w0, #0, L0119
L0131  ldrb     w8, [x21, #0x89]
L0132  cbz      w8, L0119
L0133  mov      x0, x19
L0134  mov      x1, x21
L0135  bl       GPSkillTargetProfSelfActorAddBuff::Trigger
L0136  b        L0119
L0137  ldr      x1, [x22]
L0138  add      x0, sp, #0x20
L0139  bl       ext_00128
L0140  b        L0055
L0141  bl       ext_00011
L0142  b        L0145
L0143  b        L0145
L0144  b        L0145
L0145  mov      x21, x0
L0146  cmp      w1, #1
L0147  b.ne     L0176
L0148  mov      x0, x21
L0149  bl       ext_00129
L0150  ldr      x22, [x0]
L0151  bl       ext_00130
L0152  adrp     x8, ext_00137
L0153  ldr      x8, [x8, #0x420]
L0154  add      x0, sp, #0x20
L0155  ldr      x1, [x8]
L0156  bl       ext_00128
L0157  cbnz     x22, L0178
L0158  cbz      x20, L0175
L0159  ldr      w8, [x20, #0x18]
L0160  cmp      w8, #1
L0161  b.lt     L0055
L0162  mov      w21, wzr
L0163  ldr      x2, [x23]
L0164  mov      x0, x20
L0165  mov      w1, w21
L0166  bl       ext_00039
L0167  mov      x1, x0
L0168  mov      x0, x19
L0169  bl       GPSkillTargetProfSelfActorAddBuff::Trigger
L0170  ldr      w8, [x20, #0x18]
L0171  add      w21, w21, #1
L0172  cmp      w21, w8
L0173  b.lt     L0163
L0174  b        L0055
L0175  bl       ext_00011
L0176  mov      x22, xzr
L0177  b        L0181
L0178  mov      x0, x22
L0179  bl       ext_00131
L0180  mov      x21, x0
L0181  adrp     x8, ext_00137
L0182  ldr      x8, [x8, #0x420]
L0183  ldr      x1, [x8]
L0184  add      x0, sp, #0x20
L0185  bl       ext_00128
L0186  cbnz     x22, L0189
L0187  mov      x0, x21
L0188  bl       ext_00132
L0189  mov      x0, x22
L0190  bl       ext_00131
L0191  bl       ext_00133

; 101740  GPSkillTargetProfSelfActorAddBuff::Trigger(actorEntity)
L0000  sub      sp, sp, #0x60
L0001  stp      x21, x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa04]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x4c8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x4d0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x4d8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x4e0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xa04]
L0022  stp      xzr, xzr, [sp, #0x28]
L0023  str      xzr, [sp, #0x20]
L0024  ldr      x0, [x20, #0x28]
L0025  cbz      x0, L0064
L0026  adrp     x8, ext_00202
L0027  ldr      x8, [x8, #0x4e0]
L0028  adrp     x21, ext_00202
L0029  adrp     x20, ext_00202
L0030  ldr      x1, [x8]
L0031  ldr      x21, [x21, #0x4d0]
L0032  ldr      x20, [x20, #0x4c8]
L0033  add      x8, sp, #8
L0034  bl       ext_00203
L0035  ldur     q0, [sp, #8]
L0036  ldr      x8, [sp, #0x18]
L0037  str      q0, [sp, #0x20]
L0038  str      x8, [sp, #0x30]
L0039  ldr      x1, [x21]
L0040  add      x0, sp, #0x20
L0041  bl       ext_00204
L0042  tbz      w0, #0, L0055
L0043  cbz      x19, L0062
L0044  ldr      x0, [x19, #0xa0]
L0045  cbz      x0, L0063
L0046  ldr      w1, [sp, #0x30]
L0047  mov      w6, #1
L0048  mov      x2, x19
L0049  mov      w3, wzr
L0050  mov      w4, wzr
L0051  mov      w5, wzr
L0052  mov      x7, xzr
L0053  bl       BuffManger::AddBuff
L0054  b        L0039
L0055  ldr      x1, [x20]
L0056  add      x0, sp, #0x20
L0057  bl       ext_00205
L0058  ldp      x19, x30, [sp, #0x50]
L0059  ldp      x21, x20, [sp, #0x40]
L0060  add      sp, sp, #0x60
L0061  ret
L0062  bl       ext_00011
L0063  bl       ext_00011
L0064  bl       ext_00011
L0065  b        L0068
L0066  b        L0068
L0067  b        L0068
L0068  mov      x19, x0
L0069  cmp      w1, #1
L0070  b.ne     L0083
L0071  mov      x0, x19
L0072  bl       ext_00129
L0073  ldr      x20, [x0]
L0074  bl       ext_00130
L0075  adrp     x8, ext_00202
L0076  ldr      x8, [x8, #0x4c8]
L0077  add      x0, sp, #0x20
L0078  ldr      x1, [x8]
L0079  bl       ext_00205
L0080  cbz      x20, L0058
L0081  mov      x0, x20
L0082  bl       ext_00131
L0083  mov      x20, xzr
L0084  b        L0086
L0085  mov      x19, x0
L0086  adrp     x8, ext_00202
L0087  ldr      x8, [x8, #0x4c8]
L0088  ldr      x1, [x8]
L0089  add      x0, sp, #0x20
L0090  bl       ext_00205
L0091  cbnz     x20, L0094
L0092  mov      x0, x19
L0093  bl       ext_00132
L0094  mov      x0, x20
L0095  bl       ext_00131
L0096  bl       ext_00133

; 101741  GPSkillTargetProfSelfActorAddBuff::RandomAdd()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xa05]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0031
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x70]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xf18]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xd60]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa08]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xcb0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xcb8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xea8]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x20, #0xa05]
L0031  ldr      x8, [x19, #0x10]
L0032  cbz      x8, L0089
L0033  ldr      x9, [x8, #0x28]
L0034  cbz      x9, L0089
L0035  ldr      x8, [x8, #0x30]
L0036  cbz      x8, L0089
L0037  ldr      x22, [x9, #0x40]
L0038  cbz      x22, L0089
L0039  ldr      x21, [x8, #0x30]
L0040  cbz      x21, L0089
L0041  adrp     x8, ext_00001
L0042  ldr      x8, [x8, #0xea8]
L0043  adrp     x25, ext_00001
L0044  ldr      w23, [x22, #0x18]
L0045  ldr      w24, [x21, #0x18]
L0046  ldr      x0, [x8]
L0047  ldr      x25, [x25, #0xf18]
L0048  bl       ext_00004
L0049  ldr      x2, [x25]
L0050  add      w1, w24, w23
L0051  mov      x20, x0
L0052  bl       ext_00073
L0053  cbz      x20, L0089
L0054  adrp     x23, ext_00137
L0055  ldr      x23, [x23, #0x70]
L0056  mov      x0, x20
L0057  mov      x1, x22
L0058  ldr      x2, [x23]
L0059  bl       ext_00155
L0060  ldr      x2, [x23]
L0061  mov      x0, x20
L0062  mov      x1, x21
L0063  bl       ext_00155
L0064  ldr      x0, [x19, #0x10]
L0065  cbz      x0, L0089
L0066  mov      x1, xzr
L0067  bl       BattlePlayer::get_Context
L0068  cbz      x0, L0089
L0069  ldr      x0, [x0, #0x30]
L0070  cbz      x0, L0089
L0071  ldr      w8, [x20, #0x18]
L0072  adrp     x21, ext_00001
L0073  ldr      x21, [x21, #0xcb8]
L0074  mov      w1, wzr
L0075  sub      w2, w8, #1
L0076  mov      x3, xzr
L0077  bl       TSRandom::Next
L0078  ldr      x2, [x21]
L0079  mov      w1, w0
L0080  mov      x0, x20
L0081  bl       ext_00039
L0082  mov      x1, x0
L0083  mov      x0, x19
L0084  ldp      x19, x30, [sp, #0x30]
L0085  ldp      x21, x20, [sp, #0x20]
L0086  ldp      x23, x22, [sp, #0x10]
L0087  ldp      x25, x24, [sp], #0x40
L0088  b        GPSkillTargetProfSelfActorAddBuff::Trigger
L0089  bl       ext_00011

; 101742  GPSkillTargetProfSelfActorAddBuff::AddByProfession(professionId)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xa06]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xe70]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xd60]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xe68]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xa06]
L0020  ldr      x8, [x20, #0x10]
L0021  cbz      x8, L0070
L0022  ldr      x8, [x8, #0x28]
L0023  cbz      x8, L0070
L0024  ldr      x21, [x8, #0x80]
L0025  cbz      x21, L0070
L0026  ldr      w8, [x21, #0x18]
L0027  cmp      w8, #1
L0028  b.lt     L0065
L0029  adrp     x24, ext_00191
L0030  adrp     x25, ext_00191
L0031  ldr      x24, [x24, #0xe70]
L0032  ldr      x25, [x25, #0xe68]
L0033  mov      w22, wzr
L0034  ldr      x0, [x24]
L0035  bl       ext_00030
L0036  ldr      x2, [x25]
L0037  mov      x23, x0
L0038  mov      x0, x21
L0039  mov      w1, w22
L0040  bl       ext_00039
L0041  cbz      x0, L0070
L0042  ldr      x8, [x0]
L0043  ldp      x9, x1, [x8, #0x1a8]
L0044  blr      x9
L0045  cbz      x23, L0070
L0046  mov      w1, w0
L0047  mov      x0, x23
L0048  mov      x2, xzr
L0049  bl       HeroConfigMgr::GetHeroConfig
L0050  cbz      x0, L0061
L0051  ldr      w8, [x0, #0x20]
L0052  cmp      w8, w19
L0053  b.ne     L0061
L0054  ldr      x2, [x25]
L0055  mov      x0, x21
L0056  mov      w1, w22
L0057  bl       ext_00039
L0058  mov      x1, x0
L0059  mov      x0, x20
L0060  bl       GPSkillTargetProfSelfActorAddBuff::Trigger
L0061  ldr      w8, [x21, #0x18]
L0062  add      w22, w22, #1
L0063  cmp      w22, w8
L0064  b.lt     L0034
L0065  ldp      x19, x30, [sp, #0x30]
L0066  ldp      x21, x20, [sp, #0x20]
L0067  ldp      x23, x22, [sp, #0x10]
L0068  ldp      x25, x24, [sp], #0x40
L0069  ret
L0070  bl       ext_00011

; 101743  GPSkillTargetProfSelfActorAddBuff::AddToCache()
L0000  sub      sp, sp, #0x60
L0001  str      x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa07]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x500]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xa07]
L0012  str      wzr, [sp, #0x1c]
L0013  stur     wzr, [sp, #0x1f]
L0014  strh     wzr, [sp, #0x18]
L0015  strb     wzr, [sp, #0x1a]
L0016  ldr      w8, [x19, #0x24]
L0017  cmp      w8, #6
L0018  b.lo     L0022
L0019  sub      w9, w8, #7
L0020  cmp      w9, #1
L0021  b.hi     L0097
L0022  stur     wzr, [sp, #0x1f]
L0023  str      wzr, [sp, #0x1c]
L0024  strh     wzr, [sp, #0x18]
L0025  strb     wzr, [sp, #0x1a]
L0026  ldr      x9, [x19, #0x10]
L0027  cbz      x9, L0101
L0028  ldr      x10, [x9, #0x58]
L0029  cbz      x10, L0101
L0030  ldr      x9, [x19, #0x28]
L0031  ldr      x0, [x10, #0x58]
L0032  ldr      w10, [sp, #0x1c]
L0033  ldur     w11, [sp, #0x1f]
L0034  ldrh     w12, [sp, #0x18]
L0035  ldrb     w13, [sp, #0x1a]
L0036  str      w10, [sp, #0x10]
L0037  stur     w11, [sp, #0x13]
L0038  strh     w12, [sp, #0xc]
L0039  strb     w13, [sp, #0xe]
L0040  cbz      x0, L0101
L0041  adrp     x11, ext_00202
L0042  ldr      x11, [x11, #0x500]
L0043  ldr      w10, [sp, #0x10]
L0044  ldur     w12, [sp, #0x13]
L0045  ldrh     w13, [sp, #0xc]
L0046  ldrb     w14, [sp, #0xe]
L0047  str      w10, [sp, #0x48]
L0048  stur     w12, [sp, #0x4b]
L0049  strh     w13, [sp, #0x24]
L0050  strb     w14, [sp, #0x26]
L0051  ldr      w13, [x0, #0x1c]
L0052  ldr      x10, [x0, #0x10]
L0053  ldr      x12, [x11]
L0054  add      w11, w13, #1
L0055  str      w11, [x0, #0x1c]
L0056  cbz      x10, L0101
L0057  ldrsw    x11, [x0, #0x18]
L0058  ldr      w13, [x10, #0x18]
L0059  cmp      w11, w13
L0060  b.hs     L0079
L0061  add      w12, w11, #1
L0062  str      w12, [x0, #0x18]
L0063  mov      w12, #0x18
L0064  mov      w13, #1
L0065  madd     x10, x11, x12, x10
L0066  str      x9, [x10, #0x20]
L0067  str      w13, [x10, #0x28]
L0068  strb     w13, [x10, #0x2c]
L0069  ldur     w9, [sp, #0x4b]
L0070  ldr      w11, [sp, #0x48]
L0071  strb     w8, [x10, #0x34]
L0072  str      w9, [x10, #0x30]
L0073  stur     w11, [x10, #0x2d]
L0074  ldrb     w8, [sp, #0x26]
L0075  ldrh     w9, [sp, #0x24]
L0076  strb     w8, [x10, #0x37]
L0077  sturh    w9, [x10, #0x35]
L0078  b        L0097
L0079  ldr      x10, [x12, #0x20]
L0080  mov      w11, #1
L0081  ldr      w12, [sp, #0x48]
L0082  add      x1, sp, #0x28
L0083  ldr      x10, [x10, #0xc0]
L0084  ldr      x2, [x10, #0x70]
L0085  str      x9, [sp, #0x28]
L0086  ldur     w9, [sp, #0x4b]
L0087  str      w11, [sp, #0x30]
L0088  strb     w11, [sp, #0x34]
L0089  ldrh     w10, [sp, #0x24]
L0090  ldrb     w11, [sp, #0x26]
L0091  stur     w12, [sp, #0x35]
L0092  str      w9, [sp, #0x38]
L0093  strb     w8, [sp, #0x3c]
L0094  sturh    w10, [sp, #0x3d]
L0095  strb     w11, [sp, #0x3f]
L0096  bl       ext_00474
L0097  ldp      x19, x30, [sp, #0x50]
L0098  ldr      x20, [sp, #0x40]
L0099  add      sp, sp, #0x60
L0100  ret
L0101  bl       ext_00011

; 101744  GPSkillTargetProfSelfActorAddBuff::OnDestroy()
L0000  ret

; 101745  GPSkillTargetProfSelfActorAddBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0xa08]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x20, [x20, #0x588]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x588]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xa08]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00095
L0024  str      x20, [x19, #0x28]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        GamePlaySkillBase::.ctor
