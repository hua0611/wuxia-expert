; 99900  SkillChooseTargetHandle::.ctor(elemData)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00001
L0006  adrp     x21, ext_00001
L0007  adrp     x22, ext_00241
L0008  ldrb     w8, [x23, #0xfb1]
L0009  ldr      x24, [x24, #0xea8]
L0010  ldr      x21, [x21, #0xea0]
L0011  ldr      x22, [x22, #0xf30]
L0012  mov      x19, x1
L0013  mov      x20, x0
L0014  tbnz     w8, #0, L0026
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xea0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xea8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0xf30]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xfb1]
L0026  ldr      x0, [x24]
L0027  bl       ext_00004
L0028  ldr      x1, [x21]
L0029  mov      x21, x0
L0030  bl       ext_00055
L0031  str      x21, [x20, #0x50]
L0032  ldr      x2, [x22]
L0033  mov      x0, x20
L0034  mov      x1, x19
L0035  ldp      x19, x30, [sp, #0x30]
L0036  ldp      x21, x20, [sp, #0x20]
L0037  ldp      x23, x22, [sp, #0x10]
L0038  ldr      x24, [sp], #0x40
L0039  b        ext_00022

; 99901  SkillChooseTargetHandle::OnStart(playData, eventType)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xfb2]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0030
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xec8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xcb0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0xf38]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0xf40]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00241
L0026  ldr      x0, [x0, #0xf48]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xfb2]
L0030  ldr      x8, [x19, #0x50]
L0031  str      wzr, [x19, #0x58]
L0032  cbz      x8, L0106
L0033  ldp      w2, w9, [x8, #0x18]
L0034  add      w9, w9, #1
L0035  cmp      w2, #1
L0036  stp      wzr, w9, [x8, #0x18]
L0037  b.lt     L0042
L0038  ldr      x0, [x8, #0x10]
L0039  mov      w1, wzr
L0040  mov      x3, xzr
L0041  bl       ext_00059
L0042  mov      x0, x19
L0043  bl       SkillChooseTargetHandle::ChooseTarget
L0044  ldr      x8, [x19, #0x50]
L0045  cbz      x8, L0106
L0046  ldr      w8, [x8, #0x18]
L0047  cbz      w8, L0097
L0048  ldr      x8, [x19, #0x40]
L0049  cbz      x8, L0106
L0050  adrp     x9, ext_00001
L0051  ldr      x9, [x9, #0x698]
L0052  ldr      x20, [x8, #0x80]
L0053  ldr      x0, [x9]
L0054  ldr      w9, [x0, #0xe0]
L0055  cbnz     w9, L0057
L0056  bl       ext_00016
L0057  mov      w0, wzr
L0058  mov      x1, xzr
L0059  bl       FP::op_Implicit
L0060  mov      x1, x0
L0061  mov      x0, x20
L0062  mov      x2, xzr
L0063  bl       FP::op_GreaterThan
L0064  tbz      w0, #0, L0101
L0065  ldr      x8, [x19, #0x18]
L0066  cbz      x8, L0106
L0067  ldr      x8, [x8, #0x10]
L0068  cbz      x8, L0106
L0069  ldr      x9, [x19, #0x40]
L0070  cbz      x9, L0106
L0071  adrp     x10, ext_00023
L0072  ldr      x10, [x10, #0xb28]
L0073  adrp     x22, ext_00241
L0074  ldr      x21, [x8, #0x58]
L0075  ldr      x20, [x9, #0x80]
L0076  ldr      x0, [x10]
L0077  ldr      x22, [x22, #0xf38]
L0078  bl       ext_00004
L0079  ldr      x2, [x22]
L0080  mov      x1, x19
L0081  mov      x3, xzr
L0082  mov      x22, x0
L0083  bl       ext_00024
L0084  cbz      x21, L0106
L0085  adrp     x8, ext_00241
L0086  ldr      x8, [x8, #0xf48]
L0087  add      x1, x19, #0x48
L0088  mov      x0, x21
L0089  mov      x3, x20
L0090  ldr      x2, [x8]
L0091  ldp      x19, x30, [sp, #0x20]
L0092  ldp      x21, x20, [sp, #0x10]
L0093  mov      x4, x22
L0094  mov      x5, xzr
L0095  ldr      x22, [sp], #0x30
L0096  b        FTimerMgr::CreateLoopTimer
L0097  ldp      x19, x30, [sp, #0x20]
L0098  ldp      x21, x20, [sp, #0x10]
L0099  ldr      x22, [sp], #0x30
L0100  ret
L0101  mov      x0, x19
L0102  ldp      x19, x30, [sp, #0x20]
L0103  ldp      x21, x20, [sp, #0x10]
L0104  ldr      x22, [sp], #0x30
L0105  b        SkillChooseTargetHandle::TriggerAllActor
L0106  bl       ext_00011

; 99902  SkillChooseTargetHandle::UpdateTriggerTimer()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xfb3]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xcb0]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xcb8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xfb3]
L0014  ldr      x0, [x19, #0x50]
L0015  cbz      x0, L0039
L0016  ldr      w8, [x0, #0x18]
L0017  ldr      w1, [x19, #0x58]
L0018  sub      w8, w8, #1
L0019  cmp      w1, w8
L0020  b.le     L0025
L0021  mov      x0, x19
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldr      x20, [sp], #0x20
L0024  b        SkillChooseTargetHandle::DestroyTimer
L0025  adrp     x8, ext_00001
L0026  ldr      x8, [x8, #0xcb8]
L0027  ldr      x2, [x8]
L0028  bl       ext_00039
L0029  ldr      x1, [x19, #0x18]
L0030  mov      x2, x0
L0031  mov      x0, x19
L0032  bl       SkillChooseTargetHandle::TriggerShootEvent
L0033  ldr      w8, [x19, #0x58]
L0034  add      w8, w8, #1
L0035  str      w8, [x19, #0x58]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldr      x20, [sp], #0x20
L0038  ret
L0039  bl       ext_00011

; 99903  SkillChooseTargetHandle::TriggerAllActor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xfb4]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xcb0]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xcb8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xfb4]
L0014  ldr      x0, [x19, #0x50]
L0015  cbz      x0, L0032
L0016  adrp     x21, ext_00001
L0017  ldr      x21, [x21, #0xcb8]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0033
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  ldr      x1, [x19, #0x18]
L0026  mov      x2, x0
L0027  mov      x0, x19
L0028  bl       SkillChooseTargetHandle::TriggerShootEvent
L0029  ldr      x0, [x19, #0x50]
L0030  add      w20, w20, #1
L0031  cbnz     x0, L0019
L0032  bl       ext_00011
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldp      x21, x20, [sp], #0x20
L0035  ret

; 99904  SkillChooseTargetHandle::OnStop()
L0000  b        SkillChooseTargetHandle::DestroyTimer

; 99905  SkillChooseTargetHandle::OnDestroy()
L0000  b        SkillChooseTargetHandle::DestroyTimer

; 99906  SkillChooseTargetHandle::DestroyTimer()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  cbz      x8, L0012
L0003  ldr      x8, [x8, #0x10]
L0004  cbz      x8, L0012
L0005  ldr      x8, [x8, #0x58]
L0006  cbz      x8, L0012
L0007  add      x1, x0, #0x48
L0008  mov      x0, x8
L0009  mov      x2, xzr
L0010  ldr      x30, [sp], #0x10
L0011  b        FTimerMgr::DestroyTimer
L0012  bl       ext_00011

; 99907  SkillChooseTargetHandle::ChooseTarget()
L0000  sub      sp, sp, #0xe0
L0001  stp      x25, x24, [sp, #0xa0]
L0002  stp      x23, x22, [sp, #0xb0]
L0003  stp      x21, x20, [sp, #0xc0]
L0004  stp      x19, x30, [sp, #0xd0]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xfb5]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0035
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xf00]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xec0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xea0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xcb0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xcb8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xea8]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00241
L0031  ldr      x0, [x0, #0xf40]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0xfb5]
L0035  ldr      x8, [x19, #0x18]
L0036  cbz      x8, L0267
L0037  ldr      x10, [x8, #0x10]
L0038  cbz      x10, L0267
L0039  ldr      x9, [x19, #0x40]
L0040  cbz      x9, L0267
L0041  ldr      x0, [x10, #0x68]
L0042  cbz      x0, L0267
L0043  ldr      w1, [x8, #0x58]
L0044  ldr      w2, [x9, #0x58]
L0045  adrp     x20, ext_00001
L0046  adrp     x22, ext_00001
L0047  ldr      x20, [x20, #0xea8]
L0048  ldr      x22, [x22, #0xea0]
L0049  mov      x3, xzr
L0050  mov      x4, xzr
L0051  bl       SkillShootUtil::GetShootPointTargetList
L0052  ldr      x8, [x20]
L0053  mov      x21, x0
L0054  mov      x0, x8
L0055  bl       ext_00004
L0056  ldr      x1, [x22]
L0057  mov      x20, x0
L0058  bl       ext_00055
L0059  ldr      x0, [x19, #0x18]
L0060  cbz      x0, L0267
L0061  ldr      x8, [x0, #0x10]
L0062  cbz      x8, L0267
L0063  ldr      x22, [x8, #0x68]
L0064  add      x8, sp, #0x60
L0065  mov      x1, xzr
L0066  bl       ActorEntity::get_Position
L0067  ldr      q0, [sp, #0x60]
L0068  ldr      x8, [sp, #0x70]
L0069  str      q0, [sp, #0x80]
L0070  str      x8, [sp, #0x90]
L0071  ldr      x0, [x19, #0x18]
L0072  cbz      x0, L0267
L0073  add      x8, sp, #0x48
L0074  mov      x1, xzr
L0075  bl       ActorEntity::get_Forward
L0076  ldur     q0, [sp, #0x48]
L0077  ldr      x8, [sp, #0x58]
L0078  str      q0, [sp, #0x60]
L0079  str      x8, [sp, #0x70]
L0080  ldr      x8, [x19, #0x40]
L0081  cbz      x8, L0267
L0082  adrp     x9, ext_00001
L0083  ldr      x9, [x9, #0x698]
L0084  ldr      x23, [x8, #0x60]
L0085  ldr      x0, [x9]
L0086  ldr      w9, [x0, #0xe0]
L0087  cbnz     w9, L0089
L0088  bl       ext_00016
L0089  mov      w0, wzr
L0090  mov      x1, xzr
L0091  bl       FP::op_Implicit
L0092  mov      x24, x0
L0093  mov      w0, #1
L0094  mov      x1, xzr
L0095  bl       FP::op_Implicit
L0096  cbz      x22, L0267
L0097  ldr      q0, [sp, #0x80]
L0098  ldr      x8, [sp, #0x90]
L0099  ldr      q1, [sp, #0x60]
L0100  ldr      x9, [sp, #0x70]
L0101  mov      x7, x0
L0102  add      x1, sp, #0x30
L0103  add      x2, sp, #0x10
L0104  mov      x0, x22
L0105  mov      x3, x23
L0106  mov      x4, x21
L0107  mov      x5, x20
L0108  mov      x6, x24
L0109  str      q0, [sp, #0x30]
L0110  str      x8, [sp, #0x40]
L0111  str      q1, [sp, #0x10]
L0112  str      x9, [sp, #0x20]
L0113  str      xzr, [sp]
L0114  bl       SkillShootUtil::CheckShootPointTarget
L0115  ldr      x8, [x19, #0x40]
L0116  cbz      x8, L0267
L0117  ldr      w10, [x8, #0x68]
L0118  cbz      w10, L0261
L0119  cbz      x20, L0267
L0120  ldr      w9, [x20, #0x18]
L0121  cbz      w9, L0261
L0122  adrp     x22, ext_00001
L0123  adrp     x23, ext_00001
L0124  ldr      x22, [x22, #0xcb8]
L0125  ldr      x23, [x23, #0xf00]
L0126  cmp      w10, w9
L0127  b.ge     L0182
L0128  cmp      w10, #1
L0129  b.lt     L0261
L0130  adrp     x25, ext_00001
L0131  ldr      x25, [x25, #0xec0]
L0132  mov      w24, wzr
L0133  ldr      x8, [x19, #0x18]
L0134  cbz      x8, L0267
L0135  ldr      x8, [x8, #0x10]
L0136  cbz      x8, L0267
L0137  ldr      x0, [x8, #0x30]
L0138  cbz      x0, L0267
L0139  ldr      w2, [x20, #0x18]
L0140  mov      w1, wzr
L0141  mov      x3, xzr
L0142  bl       TSRandom::Next
L0143  ldr      x2, [x22]
L0144  mov      w21, w0
L0145  mov      x0, x20
L0146  mov      w1, w21
L0147  bl       ext_00039
L0148  ldr      x8, [x19, #0x50]
L0149  cbz      x8, L0267
L0150  ldr      w11, [x8, #0x1c]
L0151  ldr      x9, [x8, #0x10]
L0152  ldr      x10, [x23]
L0153  add      w11, w11, #1
L0154  str      w11, [x8, #0x1c]
L0155  cbz      x9, L0267
L0156  ldrsw    x11, [x8, #0x18]
L0157  ldr      w12, [x9, #0x18]
L0158  mov      x1, x0
L0159  cmp      w11, w12
L0160  b.hs     L0166
L0161  add      w10, w11, #1
L0162  add      x9, x9, x11, lsl #3
L0163  str      w10, [x8, #0x18]
L0164  str      x1, [x9, #0x20]
L0165  b        L0171
L0166  ldr      x9, [x10, #0x20]
L0167  mov      x0, x8
L0168  ldr      x9, [x9, #0xc0]
L0169  ldr      x2, [x9, #0x70]
L0170  bl       ext_00075
L0171  ldr      x2, [x25]
L0172  mov      x0, x20
L0173  mov      w1, w21
L0174  bl       ext_00086
L0175  ldr      x8, [x19, #0x40]
L0176  cbz      x8, L0267
L0177  ldr      w8, [x8, #0x68]
L0178  add      w24, w24, #1
L0179  cmp      w24, w8
L0180  b.lt     L0133
L0181  b        L0261
L0182  cmp      w9, #1
L0183  b.lt     L0218
L0184  mov      w21, wzr
L0185  ldr      x2, [x22]
L0186  mov      x0, x20
L0187  mov      w1, w21
L0188  bl       ext_00039
L0189  ldr      x8, [x19, #0x50]
L0190  cbz      x8, L0267
L0191  ldr      w11, [x8, #0x1c]
L0192  ldr      x9, [x8, #0x10]
L0193  ldr      x10, [x23]
L0194  add      w11, w11, #1
L0195  str      w11, [x8, #0x1c]
L0196  cbz      x9, L0267
L0197  ldrsw    x11, [x8, #0x18]
L0198  ldr      w12, [x9, #0x18]
L0199  mov      x1, x0
L0200  cmp      w11, w12
L0201  b.hs     L0207
L0202  add      w10, w11, #1
L0203  add      x9, x9, x11, lsl #3
L0204  str      w10, [x8, #0x18]
L0205  str      x1, [x9, #0x20]
L0206  b        L0212
L0207  ldr      x9, [x10, #0x20]
L0208  mov      x0, x8
L0209  ldr      x9, [x9, #0xc0]
L0210  ldr      x2, [x9, #0x70]
L0211  bl       ext_00075
L0212  ldr      w9, [x20, #0x18]
L0213  add      w21, w21, #1
L0214  cmp      w21, w9
L0215  b.lt     L0185
L0216  ldr      x8, [x19, #0x40]
L0217  cbz      x8, L0267
L0218  ldr      w8, [x8, #0x68]
L0219  sub      w21, w8, w9
L0220  cmp      w21, #1
L0221  b.lt     L0261
L0222  ldr      x8, [x19, #0x18]
L0223  cbz      x8, L0267
L0224  ldr      x8, [x8, #0x10]
L0225  cbz      x8, L0267
L0226  ldr      x0, [x8, #0x30]
L0227  cbz      x0, L0267
L0228  ldr      w2, [x20, #0x18]
L0229  mov      w1, wzr
L0230  mov      x3, xzr
L0231  bl       TSRandom::Next
L0232  ldr      x2, [x22]
L0233  mov      w1, w0
L0234  mov      x0, x20
L0235  bl       ext_00039
L0236  ldr      x8, [x19, #0x50]
L0237  cbz      x8, L0267
L0238  ldr      w11, [x8, #0x1c]
L0239  ldr      x9, [x8, #0x10]
L0240  ldr      x10, [x23]
L0241  add      w11, w11, #1
L0242  str      w11, [x8, #0x1c]
L0243  cbz      x9, L0267
L0244  ldrsw    x11, [x8, #0x18]
L0245  ldr      w12, [x9, #0x18]
L0246  mov      x1, x0
L0247  cmp      w11, w12
L0248  b.hs     L0254
L0249  add      w10, w11, #1
L0250  add      x9, x9, x11, lsl #3
L0251  str      w10, [x8, #0x18]
L0252  str      x1, [x9, #0x20]
L0253  b        L0259
L0254  ldr      x9, [x10, #0x20]
L0255  mov      x0, x8
L0256  ldr      x9, [x9, #0xc0]
L0257  ldr      x2, [x9, #0x70]
L0258  bl       ext_00075
L0259  subs     w21, w21, #1
L0260  b.ne     L0222
L0261  ldp      x19, x30, [sp, #0xd0]
L0262  ldp      x21, x20, [sp, #0xc0]
L0263  ldp      x23, x22, [sp, #0xb0]
L0264  ldp      x25, x24, [sp, #0xa0]
L0265  add      sp, sp, #0xe0
L0266  ret
L0267  bl       ext_00011

; 99908  SkillChooseTargetHandle::TriggerShootEvent(actor, target)
L0000  sub      sp, sp, #0x120
L0001  str      x28, [sp, #0xd0]
L0002  stp      x25, x24, [sp, #0xe0]
L0003  stp      x23, x22, [sp, #0xf0]
L0004  stp      x21, x20, [sp, #0x100]
L0005  stp      x19, x30, [sp, #0x110]
L0006  adrp     x22, ext_00000
L0007  adrp     x24, ext_00241
L0008  ldrb     w8, [x22, #0xfb6]
L0009  ldr      x24, [x24, #0x50]
L0010  mov      x21, x2
L0011  mov      x20, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0031
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x40]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0x48]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0x50]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0xf40]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0x688]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x22, #0xfb6]
L0031  ldr      x0, [x24]
L0032  bl       ext_00030
L0033  cbz      x0, L0121
L0034  adrp     x8, ext_00241
L0035  ldr      x8, [x8, #0x40]
L0036  ldr      x1, [x8]
L0037  bl       ext_00058
L0038  ldr      x8, [x19, #0x40]
L0039  cbz      x8, L0121
L0040  cbz      x21, L0121
L0041  ldrb     w23, [x8, #0x78]
L0042  mov      x22, x0
L0043  add      x8, sp, #0x90
L0044  mov      x0, x21
L0045  mov      x1, xzr
L0046  bl       ActorEntity::get_Position
L0047  ldr      q0, [sp, #0x90]
L0048  ldr      x8, [sp, #0xa0]
L0049  str      q0, [sp, #0xb0]
L0050  str      x8, [sp, #0xc0]
L0051  cbz      x20, L0121
L0052  adrp     x25, ext_00001
L0053  ldr      x25, [x25, #0x688]
L0054  add      x8, sp, #0x70
L0055  mov      x0, x20
L0056  mov      x1, xzr
L0057  bl       ActorEntity::get_Position
L0058  ldr      q0, [sp, #0x70]
L0059  ldr      x8, [sp, #0x80]
L0060  ldr      x0, [x25]
L0061  str      q0, [sp, #0x90]
L0062  str      x8, [sp, #0xa0]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0066
L0065  bl       ext_00016
L0066  ldr      x8, [sp, #0xc0]
L0067  ldr      q0, [sp, #0xb0]
L0068  ldr      q1, [sp, #0x90]
L0069  ldr      x9, [sp, #0xa0]
L0070  str      x8, [sp, #0x50]
L0071  add      x8, sp, #0x58
L0072  add      x0, sp, #0x40
L0073  add      x1, sp, #0x20
L0074  mov      x2, xzr
L0075  str      q0, [sp, #0x40]
L0076  str      q1, [sp, #0x20]
L0077  str      x9, [sp, #0x30]
L0078  bl       TSVector::op_Subtraction
L0079  ldur     q0, [sp, #0x58]
L0080  ldr      x8, [sp, #0x68]
L0081  str      q0, [sp, #0x70]
L0082  str      x8, [sp, #0x80]
L0083  cbz      x22, L0121
L0084  ldr      q0, [sp, #0x70]
L0085  ldr      x8, [sp, #0x80]
L0086  mov      x3, sp
L0087  mov      x0, x22
L0088  mov      x1, x21
L0089  mov      w2, w23
L0090  mov      x4, xzr
L0091  mov      x5, xzr
L0092  str      q0, [sp]
L0093  str      x8, [sp, #0x10]
L0094  bl       SkillTriggleShootData::Set
L0095  ldr      x9, [x20, #0x228]
L0096  cbz      x9, L0121
L0097  ldr      x8, [x19, #0x38]
L0098  cbz      x8, L0121
L0099  ldr      x0, [x9, #0x38]
L0100  cbz      x0, L0121
L0101  ldr      w1, [x19, #0x20]
L0102  ldr      w3, [x8, #0x10]
L0103  mov      x2, x22
L0104  mov      x4, xzr
L0105  bl       SkillRepeatMgr::TriggerShootEvent
L0106  ldr      x0, [x24]
L0107  bl       ext_00030
L0108  cbz      x0, L0121
L0109  adrp     x8, ext_00241
L0110  ldr      x8, [x8, #0x48]
L0111  mov      x1, x22
L0112  ldr      x2, [x8]
L0113  bl       ext_00065
L0114  ldp      x19, x30, [sp, #0x110]
L0115  ldp      x21, x20, [sp, #0x100]
L0116  ldp      x23, x22, [sp, #0xf0]
L0117  ldp      x25, x24, [sp, #0xe0]
L0118  ldr      x28, [sp, #0xd0]
L0119  add      sp, sp, #0x120
L0120  ret
L0121  bl       ext_00011
