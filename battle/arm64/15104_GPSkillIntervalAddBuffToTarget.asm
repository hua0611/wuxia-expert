; 101699  GPSkillIntervalAddBuffToTarget::OnInit()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x9e2]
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
L0017  strb     w8, [x20, #0x9e2]
L0018  ldr      x8, [x19, #0x18]
L0019  cbz      x8, L0193
L0020  ldr      x9, [x8, #0x18]
L0021  cbz      x9, L0193
L0022  ldr      w10, [x9, #0x18]
L0023  cbz      w10, L0194
L0024  ldr      x9, [x9, #0x20]
L0025  str      x9, [x19, #0x20]
L0026  ldr      x8, [x8, #0x18]
L0027  cbz      x8, L0193
L0028  ldr      w9, [x8, #0x18]
L0029  cmp      w9, #1
L0030  b.ls     L0194
L0031  adrp     x21, ext_00001
L0032  ldr      x21, [x21, #0x698]
L0033  ldr      x20, [x8, #0x28]
L0034  ldr      x0, [x21]
L0035  ldr      w9, [x0, #0xe0]
L0036  cbnz     w9, L0038
L0037  bl       ext_00016
L0038  mov      w0, #0x2710
L0039  mov      x1, xzr
L0040  bl       FP::op_Implicit
L0041  mov      x1, x0
L0042  mov      x0, x20
L0043  mov      x2, xzr
L0044  bl       FP::op_Division
L0045  ldr      x8, [x19, #0x18]
L0046  str      x0, [x19, #0x30]
L0047  cbz      x8, L0193
L0048  ldr      x8, [x8, #0x18]
L0049  cbz      x8, L0193
L0050  ldr      w9, [x8, #0x18]
L0051  cmp      w9, #2
L0052  b.ls     L0194
L0053  ldr      x0, [x8, #0x30]
L0054  mov      x1, xzr
L0055  bl       FP::op_Explicit
L0056  ldr      x8, [x19, #0x18]
L0057  str      w0, [x19, #0x38]
L0058  cbz      x8, L0193
L0059  ldr      x8, [x8, #0x18]
L0060  cbz      x8, L0193
L0061  ldr      w9, [x8, #0x18]
L0062  cmp      w9, #3
L0063  b.ls     L0194
L0064  ldr      x0, [x8, #0x38]
L0065  mov      x1, xzr
L0066  bl       FP::op_Explicit
L0067  ldr      x8, [x19, #0x40]
L0068  str      w0, [x19, #0x3c]
L0069  cbz      x8, L0193
L0070  ldr      w9, [x8, #0x1c]
L0071  add      w9, w9, #1
L0072  stp      wzr, w9, [x8, #0x18]
L0073  ldr      x8, [x19, #0x18]
L0074  cbz      x8, L0193
L0075  ldr      x8, [x8, #0x18]
L0076  cbz      x8, L0193
L0077  ldr      w9, [x8, #0x18]
L0078  cmp      w9, #4
L0079  b.ls     L0194
L0080  ldr      x0, [x8, #0x40]
L0081  adrp     x22, ext_00023
L0082  ldr      x22, [x22, #0x558]
L0083  mov      x1, xzr
L0084  bl       FP::op_Explicit
L0085  mov      x1, x0
L0086  cmp      w1, #1
L0087  b.lt     L0109
L0088  ldr      x0, [x19, #0x40]
L0089  cbz      x0, L0193
L0090  ldr      w10, [x0, #0x1c]
L0091  ldr      x8, [x0, #0x10]
L0092  ldr      x9, [x22]
L0093  add      w10, w10, #1
L0094  str      w10, [x0, #0x1c]
L0095  cbz      x8, L0193
L0096  ldrsw    x10, [x0, #0x18]
L0097  ldr      w11, [x8, #0x18]
L0098  cmp      w10, w11
L0099  b.hs     L0105
L0100  add      w9, w10, #1
L0101  add      x8, x8, x10, lsl #2
L0102  str      w9, [x0, #0x18]
L0103  str      w1, [x8, #0x20]
L0104  b        L0109
L0105  ldr      x8, [x9, #0x20]
L0106  ldr      x8, [x8, #0xc0]
L0107  ldr      x2, [x8, #0x70]
L0108  bl       ext_00088
L0109  ldr      x8, [x19, #0x18]
L0110  cbz      x8, L0193
L0111  ldr      x8, [x8, #0x18]
L0112  cbz      x8, L0193
L0113  ldr      w9, [x8, #0x18]
L0114  cmp      w9, #5
L0115  b.ls     L0194
L0116  ldr      x0, [x21]
L0117  ldr      x20, [x8, #0x48]
L0118  ldr      w9, [x0, #0xe0]
L0119  cbnz     w9, L0121
L0120  bl       ext_00016
L0121  mov      x0, x20
L0122  mov      x1, xzr
L0123  bl       FP::op_Explicit
L0124  mov      x1, x0
L0125  cmp      w1, #1
L0126  b.lt     L0148
L0127  ldr      x0, [x19, #0x40]
L0128  cbz      x0, L0193
L0129  ldr      w10, [x0, #0x1c]
L0130  ldr      x8, [x0, #0x10]
L0131  ldr      x9, [x22]
L0132  add      w10, w10, #1
L0133  str      w10, [x0, #0x1c]
L0134  cbz      x8, L0193
L0135  ldrsw    x10, [x0, #0x18]
L0136  ldr      w11, [x8, #0x18]
L0137  cmp      w10, w11
L0138  b.hs     L0144
L0139  add      w9, w10, #1
L0140  add      x8, x8, x10, lsl #2
L0141  str      w9, [x0, #0x18]
L0142  str      w1, [x8, #0x20]
L0143  b        L0148
L0144  ldr      x8, [x9, #0x20]
L0145  ldr      x8, [x8, #0xc0]
L0146  ldr      x2, [x8, #0x70]
L0147  bl       ext_00088
L0148  ldr      x8, [x19, #0x18]
L0149  cbz      x8, L0193
L0150  ldr      x8, [x8, #0x18]
L0151  cbz      x8, L0193
L0152  ldr      w9, [x8, #0x18]
L0153  cmp      w9, #6
L0154  b.ls     L0194
L0155  ldr      x0, [x21]
L0156  ldr      x20, [x8, #0x50]
L0157  ldr      w9, [x0, #0xe0]
L0158  cbnz     w9, L0160
L0159  bl       ext_00016
L0160  mov      x0, x20
L0161  mov      x1, xzr
L0162  bl       FP::op_Explicit
L0163  mov      x1, x0
L0164  cmp      w1, #1
L0165  b.lt     L0182
L0166  ldr      x0, [x19, #0x40]
L0167  cbz      x0, L0193
L0168  ldr      w10, [x0, #0x1c]
L0169  ldr      x8, [x0, #0x10]
L0170  ldr      x9, [x22]
L0171  add      w10, w10, #1
L0172  str      w10, [x0, #0x1c]
L0173  cbz      x8, L0193
L0174  ldrsw    x10, [x0, #0x18]
L0175  ldr      w11, [x8, #0x18]
L0176  cmp      w10, w11
L0177  b.hs     L0186
L0178  add      w9, w10, #1
L0179  add      x8, x8, x10, lsl #2
L0180  str      w9, [x0, #0x18]
L0181  str      w1, [x8, #0x20]
L0182  ldp      x19, x30, [sp, #0x20]
L0183  ldp      x21, x20, [sp, #0x10]
L0184  ldr      x22, [sp], #0x30
L0185  ret
L0186  ldr      x8, [x9, #0x20]
L0187  ldp      x19, x30, [sp, #0x20]
L0188  ldp      x21, x20, [sp, #0x10]
L0189  ldr      x8, [x8, #0xc0]
L0190  ldr      x2, [x8, #0x70]
L0191  ldr      x22, [sp], #0x30
L0192  b        ext_00088
L0193  bl       ext_00011
L0194  bl       ext_00012

; 101700  GPSkillIntervalAddBuffToTarget::OnActorEntityBorn(actorEntity)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x9e3]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x5b0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x538]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x5b8]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x9e3]
L0021  mov      x20, x19
L0022  ldr      x8, [x20, #0x28]!
L0023  cbz      x8, L0028
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  ldp      x23, x22, [sp], #0x30
L0027  ret
L0028  ldr      x8, [x19, #0x40]
L0029  cbz      x8, L0024
L0030  ldr      w8, [x8, #0x18]
L0031  cmp      w8, #1
L0032  b.lt     L0024
L0033  ldr      x0, [x19, #0x10]
L0034  cbz      x0, L0064
L0035  mov      x1, xzr
L0036  bl       BattlePlayer::get_Context
L0037  cbz      x0, L0064
L0038  adrp     x8, ext_00023
L0039  ldr      x8, [x8, #0xb28]
L0040  ldr      x22, [x0, #0x58]
L0041  adrp     x23, ext_00202
L0042  ldr      x21, [x19, #0x20]
L0043  ldr      x0, [x8]
L0044  ldr      x23, [x23, #0x5b0]
L0045  bl       ext_00004
L0046  ldr      x2, [x23]
L0047  mov      x1, x19
L0048  mov      x3, xzr
L0049  mov      x23, x0
L0050  bl       ext_00024
L0051  cbz      x22, L0064
L0052  adrp     x8, ext_00202
L0053  ldr      x8, [x8, #0x5b8]
L0054  mov      x1, x20
L0055  mov      x3, x21
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldr      x2, [x8]
L0058  ldp      x21, x20, [sp, #0x10]
L0059  mov      x0, x22
L0060  mov      x4, x23
L0061  mov      x5, xzr
L0062  ldp      x23, x22, [sp], #0x30
L0063  b        FTimerMgr::CreateLoopTimer
L0064  bl       ext_00011

; 101701  GPSkillIntervalAddBuffToTarget::TriggerAdd()
L0000  sub      sp, sp, #0x80
L0001  str      x24, [sp, #0x40]
L0002  stp      x23, x22, [sp, #0x50]
L0003  stp      x21, x20, [sp, #0x60]
L0004  stp      x19, x30, [sp, #0x70]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0x9e4]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0038
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x420]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x428]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x430]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x438]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00191
L0025  ldr      x0, [x0, #0xd60]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xa08]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00191
L0031  ldr      x0, [x0, #0xe68]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0xa10]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x20, #0x9e4]
L0038  stp      xzr, xzr, [sp, #0x28]
L0039  str      xzr, [sp, #0x20]
L0040  ldr      x0, [x19, #0x10]
L0041  cbz      x0, L0213
L0042  ldr      x20, [x19, #0x30]
L0043  mov      x1, xzr
L0044  bl       BattlePlayer::get_Context
L0045  cbz      x0, L0213
L0046  ldr      x0, [x0, #0x30]
L0047  cbz      x0, L0213
L0048  adrp     x21, ext_00001
L0049  ldr      x21, [x21, #0x698]
L0050  mov      x1, xzr
L0051  bl       TSRandom::Next01
L0052  ldr      x8, [x21]
L0053  mov      x21, x0
L0054  ldr      w9, [x8, #0xe0]
L0055  cbnz     w9, L0058
L0056  mov      x0, x8
L0057  bl       ext_00016
L0058  mov      x0, x20
L0059  mov      x1, x21
L0060  mov      x2, xzr
L0061  bl       FP::op_LessThan
L0062  tbnz     w0, #0, L0081
L0063  ldr      x8, [x19, #0x10]
L0064  cbz      x8, L0213
L0065  ldr      x9, [x8, #0x28]
L0066  cbz      x9, L0213
L0067  ldr      w1, [x19, #0x38]
L0068  cmp      w1, #9
L0069  b.hi     L0081
L0070  ldr      x20, [x9, #0x80]
L0071  adrp     x9, ext_00114
L0072  add      x9, x9, #0x7f8
L0073  adrp     x23, ext_00191
L0074  adr      x10, L0079
L0075  ldrb     w11, [x9, x1]
L0076  add      x10, x10, x11, lsl #2
L0077  ldr      x23, [x23, #0xe68]
L0078  br       x10
L0079  mov      x0, x19
L0080  bl       GPSkillIntervalAddBuffToTarget::AddByProfession
L0081  ldp      x19, x30, [sp, #0x70]
L0082  ldp      x21, x20, [sp, #0x60]
L0083  ldp      x23, x22, [sp, #0x50]
L0084  ldr      x24, [sp, #0x40]
L0085  add      sp, sp, #0x80
L0086  ret
L0087  cbz      x20, L0213
L0088  ldr      w8, [x20, #0x18]
L0089  cmp      w8, #1
L0090  b.lt     L0103
L0091  mov      w21, wzr
L0092  ldr      x2, [x23]
L0093  mov      x0, x20
L0094  mov      w1, w21
L0095  bl       ext_00039
L0096  mov      x1, x0
L0097  mov      x0, x19
L0098  bl       GPSkillIntervalAddBuffToTarget::Trigger
L0099  ldr      w8, [x20, #0x18]
L0100  add      w21, w21, #1
L0101  cmp      w21, w8
L0102  b.lt     L0092
L0103  ldr      x8, [x19, #0x10]
L0104  cbz      x8, L0213
L0105  ldr      x8, [x8, #0x30]
L0106  cbz      x8, L0213
L0107  ldr      x20, [x8, #0x30]
L0108  cbz      x20, L0213
L0109  ldr      w8, [x20, #0x18]
L0110  cmp      w8, #1
L0111  b.lt     L0081
L0112  adrp     x22, ext_00001
L0113  ldr      x22, [x22, #0xa10]
L0114  mov      w21, wzr
L0115  ldr      x2, [x22]
L0116  mov      x0, x20
L0117  mov      w1, w21
L0118  bl       ext_00039
L0119  mov      x1, x0
L0120  mov      x0, x19
L0121  bl       GPSkillIntervalAddBuffToTarget::Trigger
L0122  ldr      w8, [x20, #0x18]
L0123  add      w21, w21, #1
L0124  cmp      w21, w8
L0125  b.lt     L0115
L0126  b        L0081
L0127  ldr      x8, [x8, #0x40]
L0128  cbz      x8, L0213
L0129  ldr      x20, [x8, #0x20]
L0130  mov      x1, xzr
L0131  mov      x2, xzr
L0132  mov      x0, x20
L0133  bl       ActorEntity::op_Inequality
L0134  tbz      w0, #0, L0081
L0135  mov      x0, x19
L0136  mov      x1, x20
L0137  bl       GPSkillIntervalAddBuffToTarget::Trigger
L0138  b        L0081
L0139  mov      x0, x19
L0140  bl       GPSkillIntervalAddBuffToTarget::RandomAdd
L0141  b        L0081
L0142  cbz      x20, L0213
L0143  adrp     x8, ext_00137
L0144  ldr      x8, [x8, #0x438]
L0145  adrp     x24, ext_00137
L0146  adrp     x22, ext_00137
L0147  mov      x0, x20
L0148  ldr      x1, [x8]
L0149  ldr      x24, [x24, #0x428]
L0150  ldr      x22, [x22, #0x420]
L0151  add      x8, sp, #8
L0152  bl       ext_00126
L0153  ldur     q0, [sp, #8]
L0154  ldr      x8, [sp, #0x18]
L0155  str      q0, [sp, #0x20]
L0156  str      x8, [sp, #0x30]
L0157  ldr      x1, [x24]
L0158  add      x0, sp, #0x20
L0159  bl       ext_00127
L0160  tbz      w0, #0, L0175
L0161  ldr      x21, [sp, #0x30]
L0162  cbz      x21, L0179
L0163  ldr      x8, [x21]
L0164  ldr      x1, [x8, #0x2b0]
L0165  ldr      x9, [x8, #0x2a8]
L0166  mov      x0, x21
L0167  blr      x9
L0168  tbz      w0, #0, L0157
L0169  ldrb     w8, [x21, #0x89]
L0170  cbz      w8, L0157
L0171  mov      x0, x19
L0172  mov      x1, x21
L0173  bl       GPSkillIntervalAddBuffToTarget::Trigger
L0174  b        L0157
L0175  ldr      x1, [x22]
L0176  add      x0, sp, #0x20
L0177  bl       ext_00128
L0178  b        L0081
L0179  bl       ext_00011
L0180  b        L0183
L0181  b        L0183
L0182  b        L0183
L0183  mov      x21, x0
L0184  cmp      w1, #1
L0185  b.ne     L0214
L0186  mov      x0, x21
L0187  bl       ext_00129
L0188  ldr      x22, [x0]
L0189  bl       ext_00130
L0190  adrp     x8, ext_00137
L0191  ldr      x8, [x8, #0x420]
L0192  add      x0, sp, #0x20
L0193  ldr      x1, [x8]
L0194  bl       ext_00128
L0195  cbnz     x22, L0216
L0196  cbz      x20, L0213
L0197  ldr      w8, [x20, #0x18]
L0198  cmp      w8, #1
L0199  b.lt     L0081
L0200  mov      w21, wzr
L0201  ldr      x2, [x23]
L0202  mov      x0, x20
L0203  mov      w1, w21
L0204  bl       ext_00039
L0205  mov      x1, x0
L0206  mov      x0, x19
L0207  bl       GPSkillIntervalAddBuffToTarget::Trigger
L0208  ldr      w8, [x20, #0x18]
L0209  add      w21, w21, #1
L0210  cmp      w21, w8
L0211  b.lt     L0201
L0212  b        L0081
L0213  bl       ext_00011
L0214  mov      x22, xzr
L0215  b        L0219
L0216  mov      x0, x22
L0217  bl       ext_00131
L0218  mov      x21, x0
L0219  adrp     x8, ext_00137
L0220  ldr      x8, [x8, #0x420]
L0221  ldr      x1, [x8]
L0222  add      x0, sp, #0x20
L0223  bl       ext_00128
L0224  cbnz     x22, L0227
L0225  mov      x0, x21
L0226  bl       ext_00132
L0227  mov      x0, x22
L0228  bl       ext_00131
L0229  bl       ext_00133

; 101702  GPSkillIntervalAddBuffToTarget::Trigger(actorEntity)
L0000  sub      sp, sp, #0xa0
L0001  str      x24, [sp, #0x60]
L0002  stp      x23, x22, [sp, #0x70]
L0003  stp      x21, x20, [sp, #0x80]
L0004  stp      x19, x30, [sp, #0x90]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0x9e5]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x4c8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x4d0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x4d8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xc40]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x4e0]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x21, #0x9e5]
L0027  mov      x0, x19
L0028  mov      x1, xzr
L0029  mov      x2, xzr
L0030  stp      xzr, xzr, [sp, #0x48]
L0031  str      xzr, [sp, #0x40]
L0032  stp      xzr, xzr, [sp, #0x28]
L0033  str      xzr, [sp, #0x20]
L0034  bl       ActorEntity::op_Equality
L0035  tbnz     w0, #0, L0141
L0036  ldr      w8, [x20, #0x3c]
L0037  adrp     x23, ext_00202
L0038  adrp     x22, ext_00202
L0039  adrp     x21, ext_00202
L0040  ldr      x23, [x23, #0x4e0]
L0041  ldr      x22, [x22, #0x4d0]
L0042  ldr      x21, [x21, #0x4c8]
L0043  cmp      w8, #1
L0044  b.ne     L0092
L0045  ldr      x0, [x20, #0x40]
L0046  cbz      x0, L0152
L0047  ldr      x1, [x23]
L0048  add      x8, sp, #8
L0049  bl       ext_00203
L0050  ldur     q0, [sp, #8]
L0051  ldr      x8, [sp, #0x18]
L0052  str      q0, [sp, #0x40]
L0053  str      x8, [sp, #0x50]
L0054  ldr      x1, [x22]
L0055  add      x0, sp, #0x40
L0056  bl       ext_00204
L0057  tbz      w0, #0, L0070
L0058  cbz      x19, L0073
L0059  ldr      x0, [x19, #0xa0]
L0060  cbz      x0, L0074
L0061  ldr      w1, [sp, #0x50]
L0062  mov      w6, #1
L0063  mov      x2, x19
L0064  mov      w3, wzr
L0065  mov      w4, wzr
L0066  mov      w5, wzr
L0067  mov      x7, xzr
L0068  bl       BuffManger::AddBuff
L0069  b        L0054
L0070  ldr      x1, [x21]
L0071  add      x0, sp, #0x40
L0072  b        L0140
L0073  bl       ext_00011
L0074  bl       ext_00011
L0075  b        L0078
L0076  b        L0078
L0077  b        L0078
L0078  mov      x24, x0
L0079  cmp      w1, #1
L0080  b.ne     L0153
L0081  mov      x0, x24
L0082  bl       ext_00129
L0083  ldr      x22, [x0]
L0084  bl       ext_00130
L0085  ldr      x1, [x21]
L0086  add      x0, sp, #0x40
L0087  bl       ext_00205
L0088  cbnz     x22, L0155
L0089  adrp     x22, ext_00202
L0090  ldr      w8, [x20, #0x3c]
L0091  ldr      x22, [x22, #0x4d0]
L0092  cmp      w8, #2
L0093  b.ne     L0141
L0094  ldr      x0, [x20, #0x40]
L0095  cbz      x0, L0152
L0096  ldr      x1, [x23]
L0097  adrp     x23, ext_00001
L0098  ldr      x23, [x23, #0xc40]
L0099  add      x8, sp, #8
L0100  bl       ext_00203
L0101  ldur     q0, [sp, #8]
L0102  ldr      x8, [sp, #0x18]
L0103  str      q0, [sp, #0x20]
L0104  str      x8, [sp, #0x30]
L0105  ldr      x1, [x22]
L0106  add      x0, sp, #0x20
L0107  bl       ext_00204
L0108  tbz      w0, #0, L0138
L0109  ldr      w20, [sp, #0x30]
L0110  ldr      x0, [x23]
L0111  bl       ext_00030
L0112  cbz      x0, L0147
L0113  mov      w1, w20
L0114  mov      x2, xzr
L0115  bl       SkillConfigMgr::GetSkillBaseConfig
L0116  cbz      x0, L0105
L0117  ldrb     w8, [x0, #0x24]
L0118  cmp      w8, #1
L0119  b.ne     L0127
L0120  cbz      x19, L0150
L0121  ldr      x0, [x19, #0x228]
L0122  cbz      x0, L0151
L0123  mov      w1, w20
L0124  mov      x2, xzr
L0125  bl       SkillCaster::StopAttachSkill
L0126  b        L0128
L0127  cbz      x19, L0149
L0128  ldr      x0, [x19, #0x228]
L0129  cbz      x0, L0148
L0130  mov      w3, #1
L0131  mov      w1, w20
L0132  mov      x2, xzr
L0133  mov      w4, wzr
L0134  mov      x5, xzr
L0135  mov      x6, xzr
L0136  bl       SkillCaster::PlaySkill
L0137  b        L0105
L0138  ldr      x1, [x21]
L0139  add      x0, sp, #0x20
L0140  bl       ext_00205
L0141  ldp      x19, x30, [sp, #0x90]
L0142  ldp      x21, x20, [sp, #0x80]
L0143  ldp      x23, x22, [sp, #0x70]
L0144  ldr      x24, [sp, #0x60]
L0145  add      sp, sp, #0xa0
L0146  ret
L0147  bl       ext_00011
L0148  bl       ext_00011
L0149  bl       ext_00011
L0150  bl       ext_00011
L0151  bl       ext_00011
L0152  bl       ext_00011
L0153  mov      x22, xzr
L0154  b        L0163
L0155  mov      x0, x22
L0156  bl       ext_00131
L0157  b        L0173
L0158  b        L0173
L0159  b        L0173
L0160  b        L0173
L0161  b        L0173
L0162  mov      x24, x0
L0163  ldr      x1, [x21]
L0164  add      x0, sp, #0x40
L0165  bl       ext_00205
L0166  cbz      x22, L0193
L0167  mov      x0, x22
L0168  bl       ext_00131
L0169  b        L0173
L0170  b        L0173
L0171  b        L0173
L0172  b        L0173
L0173  mov      x24, x0
L0174  cmp      w1, #1
L0175  b.ne     L0186
L0176  mov      x0, x24
L0177  bl       ext_00129
L0178  ldr      x19, [x0]
L0179  bl       ext_00130
L0180  ldr      x1, [x21]
L0181  add      x0, sp, #0x20
L0182  bl       ext_00205
L0183  cbz      x19, L0141
L0184  mov      x0, x19
L0185  bl       ext_00131
L0186  mov      x19, xzr
L0187  b        L0189
L0188  mov      x24, x0
L0189  ldr      x1, [x21]
L0190  add      x0, sp, #0x20
L0191  bl       ext_00205
L0192  cbnz     x19, L0195
L0193  mov      x0, x24
L0194  bl       ext_00132
L0195  mov      x0, x19
L0196  bl       ext_00131
L0197  bl       ext_00133

; 101703  GPSkillIntervalAddBuffToTarget::RandomAdd()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x20, ext_00001
L0006  ldrb     w8, [x21, #0x9e6]
L0007  ldr      x22, [x22, #0xea8]
L0008  ldr      x20, [x20, #0xea0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x70]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xea0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xcb0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xcb8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xea8]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0x9e6]
L0028  ldr      x0, [x22]
L0029  bl       ext_00004
L0030  ldr      x1, [x20]
L0031  mov      x20, x0
L0032  bl       ext_00055
L0033  ldr      x9, [x19, #0x10]
L0034  cbz      x9, L0076
L0035  ldr      x8, [x9, #0x28]
L0036  cbz      x8, L0076
L0037  ldr      x9, [x9, #0x30]
L0038  cbz      x9, L0076
L0039  cbz      x20, L0076
L0040  adrp     x22, ext_00137
L0041  ldr      x22, [x22, #0x70]
L0042  ldr      x1, [x8, #0x40]
L0043  ldr      x21, [x9, #0x30]
L0044  mov      x0, x20
L0045  ldr      x2, [x22]
L0046  bl       ext_00155
L0047  ldr      x2, [x22]
L0048  mov      x0, x20
L0049  mov      x1, x21
L0050  bl       ext_00155
L0051  ldr      x0, [x19, #0x10]
L0052  cbz      x0, L0076
L0053  mov      x1, xzr
L0054  bl       BattlePlayer::get_Context
L0055  cbz      x0, L0076
L0056  ldr      x0, [x0, #0x30]
L0057  cbz      x0, L0076
L0058  ldr      w8, [x20, #0x18]
L0059  adrp     x21, ext_00001
L0060  ldr      x21, [x21, #0xcb8]
L0061  mov      w1, wzr
L0062  sub      w2, w8, #1
L0063  mov      x3, xzr
L0064  bl       TSRandom::Next
L0065  ldr      x2, [x21]
L0066  mov      w1, w0
L0067  mov      x0, x20
L0068  bl       ext_00039
L0069  str      x0, [x19, #0x48]
L0070  mov      x1, x0
L0071  mov      x0, x19
L0072  ldp      x19, x30, [sp, #0x20]
L0073  ldp      x21, x20, [sp, #0x10]
L0074  ldr      x22, [sp], #0x30
L0075  b        GPSkillIntervalAddBuffToTarget::Trigger
L0076  bl       ext_00011

; 101704  GPSkillIntervalAddBuffToTarget::AddByProfession(professionID)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x9e7]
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
L0019  strb     w8, [x21, #0x9e7]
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
L0060  bl       GPSkillIntervalAddBuffToTarget::Trigger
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

; 101705  GPSkillIntervalAddBuffToTarget::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x10]
L0003  cbz      x0, L0013
L0004  mov      x1, xzr
L0005  bl       BattlePlayer::get_Context
L0006  cbz      x0, L0013
L0007  ldr      x0, [x0, #0x58]
L0008  cbz      x0, L0013
L0009  add      x1, x19, #0x28
L0010  mov      x2, xzr
L0011  ldp      x19, x30, [sp], #0x10
L0012  b        FTimerMgr::DestroyTimer
L0013  bl       ext_00011

; 101706  GPSkillIntervalAddBuffToTarget::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0x9e8]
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
L0018  strb     w8, [x21, #0x9e8]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00095
L0024  str      x20, [x19, #0x40]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        GamePlaySkillBase::.ctor
