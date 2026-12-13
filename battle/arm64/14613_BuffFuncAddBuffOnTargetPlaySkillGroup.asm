; 98636  BuffFuncAddBuffOnTargetPlaySkillGroup::OnCreate()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xc98]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x368]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xac0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00023
L0019  ldr      x0, [x0, #0x558]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00017
L0022  ldr      x0, [x0, #0x508]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xc98]
L0026  ldr      x8, [x19, #0x18]
L0027  cbz      x8, L0214
L0028  ldr      x20, [x8, #0x18]
L0029  cbz      x20, L0214
L0030  adrp     x22, ext_00001
L0031  ldr      x22, [x22, #0x698]
L0032  ldr      x0, [x22]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0036
L0035  bl       ext_00016
L0036  ldr      w8, [x20, #0x18]
L0037  cbz      w8, L0215
L0038  add      x0, x20, #0x20
L0039  mov      x1, xzr
L0040  bl       FP::AsInt
L0041  ldr      x8, [x19, #0x18]
L0042  str      w0, [x19, #0x38]
L0043  cbz      x8, L0214
L0044  ldr      x8, [x8, #0x18]
L0045  cbz      x8, L0214
L0046  ldr      w9, [x8, #0x18]
L0047  cmp      w9, #4
L0048  b.ls     L0215
L0049  add      x0, x8, #0x40
L0050  mov      x1, xzr
L0051  bl       FP::AsInt
L0052  ldr      x8, [x19, #0x18]
L0053  str      w0, [x19, #0x3c]
L0054  cbz      x8, L0214
L0055  ldr      x8, [x8, #0x18]
L0056  cbz      x8, L0214
L0057  ldr      w9, [x8, #0x18]
L0058  cmp      w9, #2
L0059  b.ls     L0215
L0060  add      x0, x8, #0x30
L0061  mov      x1, xzr
L0062  bl       FP::AsInt
L0063  ldr      x8, [x19, #0x18]
L0064  str      w0, [x19, #0x40]
L0065  cbz      x8, L0214
L0066  ldr      x8, [x8, #0x18]
L0067  cbz      x8, L0214
L0068  ldr      w9, [x8, #0x18]
L0069  cmp      w9, #1
L0070  b.ls     L0215
L0071  add      x0, x8, #0x28
L0072  mov      x1, xzr
L0073  bl       FP::AsInt
L0074  ldr      x8, [x19, #0x18]
L0075  str      w0, [x19, #0x44]
L0076  cbz      x8, L0214
L0077  ldr      x8, [x8, #0x18]
L0078  cbz      x8, L0214
L0079  ldr      w9, [x8, #0x18]
L0080  cmp      w9, #3
L0081  b.ls     L0215
L0082  ldr      x20, [x8, #0x38]
L0083  mov      w0, #0x2710
L0084  mov      x1, xzr
L0085  bl       FP::op_Implicit
L0086  mov      x1, x0
L0087  mov      x0, x20
L0088  mov      x2, xzr
L0089  bl       FP::op_Division
L0090  ldr      x8, [x19, #0x50]
L0091  str      x0, [x19, #0x48]
L0092  cbz      x8, L0214
L0093  ldr      w9, [x8, #0x1c]
L0094  add      w9, w9, #1
L0095  stp      wzr, w9, [x8, #0x18]
L0096  ldr      x8, [x19, #0x58]
L0097  cbz      x8, L0214
L0098  adrp     x25, ext_00023
L0099  adrp     x24, ext_00137
L0100  ldr      x25, [x25, #0x558]
L0101  ldr      x24, [x24, #0x368]
L0102  ldr      w9, [x8, #0x1c]
L0103  adrp     x23, ext_00184
L0104  ldr      x23, [x23, #0xac0]
L0105  mov      w26, #6
L0106  add      w9, w9, #1
L0107  mov      w27, #0x48
L0108  stp      wzr, w9, [x8, #0x18]
L0109  ldr      x8, [x19, #0x18]
L0110  cbz      x8, L0214
L0111  ldr      x20, [x8, #0x18]
L0112  cbz      x20, L0214
L0113  ldr      x0, [x22]
L0114  ldr      w8, [x0, #0xe0]
L0115  cbnz     w8, L0117
L0116  bl       ext_00016
L0117  ldr      w8, [x20, #0x18]
L0118  sub      x9, x26, #1
L0119  cmp      x9, x8
L0120  b.hs     L0215
L0121  add      x0, x20, x27
L0122  mov      x1, xzr
L0123  bl       FP::AsInt
L0124  cmp      w0, #1
L0125  b.lt     L0188
L0126  ldr      x8, [x19, #0x18]
L0127  cbz      x8, L0214
L0128  ldr      x21, [x8, #0x18]
L0129  cbz      x21, L0214
L0130  mov      w20, w0
L0131  ldr      x0, [x22]
L0132  ldr      w8, [x0, #0xe0]
L0133  cbnz     w8, L0135
L0134  bl       ext_00016
L0135  ldr      w8, [x21, #0x18]
L0136  cmp      x26, x8
L0137  b.hs     L0215
L0138  add      x8, x21, x27
L0139  add      x0, x8, #8
L0140  mov      x1, xzr
L0141  bl       FP::AsInt
L0142  ldr      x8, [x19, #0x50]
L0143  cbz      x8, L0214
L0144  ldr      w11, [x8, #0x1c]
L0145  ldr      x9, [x8, #0x10]
L0146  ldr      x10, [x25]
L0147  add      w11, w11, #1
L0148  str      w11, [x8, #0x1c]
L0149  cbz      x9, L0214
L0150  ldrsw    x11, [x8, #0x18]
L0151  ldr      w12, [x9, #0x18]
L0152  mov      w21, w0
L0153  cmp      w11, w12
L0154  b.hs     L0160
L0155  add      w10, w11, #1
L0156  add      x9, x9, x11, lsl #2
L0157  str      w10, [x8, #0x18]
L0158  str      w20, [x9, #0x20]
L0159  b        L0166
L0160  ldr      x9, [x10, #0x20]
L0161  mov      x0, x8
L0162  mov      w1, w20
L0163  ldr      x9, [x9, #0xc0]
L0164  ldr      x2, [x9, #0x70]
L0165  bl       ext_00088
L0166  ldr      x0, [x19, #0x58]
L0167  cbz      x0, L0214
L0168  ldr      w10, [x0, #0x1c]
L0169  ldr      x8, [x0, #0x10]
L0170  ldr      x9, [x25]
L0171  add      w10, w10, #1
L0172  str      w10, [x0, #0x1c]
L0173  cbz      x8, L0214
L0174  ldrsw    x10, [x0, #0x18]
L0175  ldr      w11, [x8, #0x18]
L0176  cmp      w10, w11
L0177  b.hs     L0183
L0178  add      w9, w10, #1
L0179  add      x8, x8, x10, lsl #2
L0180  str      w9, [x0, #0x18]
L0181  str      w21, [x8, #0x20]
L0182  b        L0188
L0183  ldr      x8, [x9, #0x20]
L0184  mov      w1, w21
L0185  ldr      x8, [x8, #0xc0]
L0186  ldr      x2, [x8, #0x70]
L0187  bl       ext_00088
L0188  add      x26, x26, #2
L0189  cmp      x26, #0xc
L0190  add      x27, x27, #0x10
L0191  b.ne     L0109
L0192  ldr      x8, [x19, #0x20]
L0193  cbz      x8, L0214
L0194  ldr      x8, [x8, #0x10]
L0195  cbz      x8, L0214
L0196  ldr      x0, [x24]
L0197  ldr      x20, [x8, #0x78]
L0198  bl       ext_00004
L0199  ldr      x2, [x23]
L0200  mov      x1, x19
L0201  mov      x3, xzr
L0202  mov      x21, x0
L0203  bl       ext_00180
L0204  cbz      x20, L0214
L0205  mov      x0, x20
L0206  mov      x1, x21
L0207  ldp      x19, x30, [sp, #0x40]
L0208  ldp      x21, x20, [sp, #0x30]
L0209  ldp      x23, x22, [sp, #0x20]
L0210  ldp      x25, x24, [sp, #0x10]
L0211  mov      x2, xzr
L0212  ldp      x27, x26, [sp], #0x50
L0213  b        BattleLevelLogic::AddPlaySkillAction
L0214  bl       ext_00011
L0215  bl       ext_00012

; 98637  BuffFuncAddBuffOnTargetPlaySkillGroup::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc99]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x368]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xac0]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xc99]
L0014  ldr      x8, [x19, #0x20]
L0015  cbz      x8, L0040
L0016  ldr      x8, [x8, #0x10]
L0017  cbz      x8, L0040
L0018  ldr      x20, [x8, #0x78]
L0019  cbz      x20, L0037
L0020  adrp     x8, ext_00137
L0021  ldr      x8, [x8, #0x368]
L0022  adrp     x21, ext_00184
L0023  ldr      x0, [x8]
L0024  ldr      x21, [x21, #0xac0]
L0025  bl       ext_00004
L0026  ldr      x2, [x21]
L0027  mov      x1, x19
L0028  mov      x3, xzr
L0029  mov      x21, x0
L0030  bl       ext_00180
L0031  ldp      x19, x30, [sp, #0x10]
L0032  mov      x0, x20
L0033  mov      x1, x21
L0034  mov      x2, xzr
L0035  ldp      x21, x20, [sp], #0x20
L0036  b        BattleLevelLogic::RemovePlaySkillAction
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldp      x21, x20, [sp], #0x20
L0039  ret
L0040  bl       ext_00011

; 98638  BuffFuncAddBuffOnTargetPlaySkillGroup::OnPlaySkill(playSkillActor, skillId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xc9a]
L0005  mov      w21, w2
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x538]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xc9a]
L0014  cbz      w21, L0039
L0015  ldr      x8, [x20, #0x50]
L0016  cbz      x8, L0043
L0017  ldr      w8, [x8, #0x18]
L0018  cmp      w8, #1
L0019  b.lt     L0039
L0020  mov      x0, x20
L0021  mov      x1, x19
L0022  bl       BuffFuncAddBuffOnTargetPlaySkillGroup::IsMatchTriggerTarget
L0023  tbz      w0, #0, L0039
L0024  mov      x0, x20
L0025  mov      w1, w21
L0026  bl       BuffFuncAddBuffOnTargetPlaySkillGroup::IsMatchSkillGroup
L0027  tbz      w0, #0, L0039
L0028  ldr      x0, [x20, #0x20]
L0029  ldr      x1, [x20, #0x48]
L0030  mov      x2, xzr
L0031  bl       BuffFuncHelper::CanTrigger
L0032  tbz      w0, #0, L0039
L0033  mov      x0, x20
L0034  mov      x1, x19
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  b        BuffFuncAddBuffOnTargetPlaySkillGroup::AddBuffToTarget
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  ldr      x22, [sp], #0x30
L0042  ret
L0043  bl       ext_00011

; 98639  BuffFuncAddBuffOnTargetPlaySkillGroup::IsMatchSkillGroup(skillId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xc9b]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xc40]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xc9b]
L0012  ldr      w8, [x19, #0x40]
L0013  cbz      w8, L0028
L0014  adrp     x8, ext_00001
L0015  ldr      x8, [x8, #0xc40]
L0016  ldr      x0, [x8]
L0017  bl       ext_00030
L0018  cbz      x0, L0032
L0019  mov      w1, w20
L0020  mov      x2, xzr
L0021  bl       SkillConfigMgr::GetSkillBaseConfig
L0022  cbz      x0, L0029
L0023  ldr      w8, [x0, #0x20]
L0024  ldr      w9, [x19, #0x40]
L0025  cmp      w8, w9
L0026  cset     w0, eq
L0027  b        L0029
L0028  mov      w0, wzr
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldp      x21, x20, [sp], #0x20
L0031  ret
L0032  bl       ext_00011

; 98640  BuffFuncAddBuffOnTargetPlaySkillGroup::IsMatchTriggerTarget(playSkillActor)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x1
L0003  mov      x20, x0
L0004  mov      x0, x1
L0005  mov      x1, xzr
L0006  mov      x2, xzr
L0007  bl       ActorEntity::op_Equality
L0008  tbnz     w0, #0, L0019
L0009  cbz      x19, L0112
L0010  mov      x0, x19
L0011  mov      x1, xzr
L0012  bl       ActorEntity::get_IsDied
L0013  tbnz     w0, #0, L0019
L0014  ldr      x0, [x20, #0x20]
L0015  cbz      x0, L0112
L0016  mov      x1, xzr
L0017  bl       ActorEntity::get_IsDied
L0018  tbz      w0, #0, L0023
L0019  mov      w0, wzr
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldr      x20, [sp], #0x20
L0022  ret
L0023  mov      x0, x19
L0024  mov      x1, xzr
L0025  bl       ActorEntity::get_IsDoor
L0026  ldr      w8, [x20, #0x38]
L0027  tbz      w0, #0, L0031
L0028  cmp      w8, #1
L0029  b.ne     L0019
L0030  b        L0040
L0031  sub      w8, w8, #1
L0032  cmp      w8, #6
L0033  b.hi     L0046
L0034  adrp     x9, ext_00114
L0035  add      x9, x9, #0xb7a
L0036  adr      x10, L0040
L0037  ldrb     w11, [x9, x8]
L0038  add      x10, x10, x11, lsl #2
L0039  br       x10
L0040  ldr      x8, [x19]
L0041  ldr      x1, [x20, #0x20]
L0042  mov      x0, x19
L0043  ldp      x9, x2, [x8, #0x138]
L0044  blr      x9
L0045  tbz      w0, #0, L0019
L0046  mov      w0, #1
L0047  b        L0020
L0048  ldr      x8, [x20, #0x20]
L0049  cbz      x8, L0112
L0050  ldr      w9, [x19, #0x58]
L0051  ldr      w8, [x8, #0x58]
L0052  cmp      w9, w8
L0053  b.eq     L0019
L0054  b        L0046
L0055  mov      x0, x19
L0056  mov      x1, xzr
L0057  bl       ActorEntity::get_IsHero
L0058  tbz      w0, #0, L0019
L0059  ldr      x8, [x20, #0x20]
L0060  cbz      x8, L0112
L0061  ldr      x9, [x19, #0x90]
L0062  ldr      x8, [x8, #0x90]
L0063  cmp      x9, x8
L0064  b.ne     L0019
L0065  ldr      x8, [x19]
L0066  mov      x0, x19
L0067  ldp      x9, x1, [x8, #0x1a8]
L0068  blr      x9
L0069  ldrsw    x8, [x20, #0x44]
L0070  mov      w9, w0
L0071  b        L0109
L0072  ldr      x8, [x20, #0x20]
L0073  cbz      x8, L0112
L0074  ldr      w9, [x19, #0x58]
L0075  ldr      w10, [x8, #0x58]
L0076  cmp      w9, w10
L0077  b.ne     L0019
L0078  ldr      x9, [x19, #0x90]
L0079  cbz      x9, L0046
L0080  ldr      x8, [x8, #0x90]
L0081  cbnz     x8, L0109
L0082  b        L0046
L0083  ldr      x1, [x20, #0x20]
L0084  cbz      x1, L0112
L0085  ldr      w8, [x19, #0x58]
L0086  ldr      w9, [x1, #0x58]
L0087  cmp      w8, w9
L0088  b.ne     L0019
L0089  ldr      x8, [x19, #0x90]
L0090  cbz      x8, L0095
L0091  ldr      x9, [x1, #0x90]
L0092  cbz      x9, L0095
L0093  cmp      x8, x9
L0094  b.ne     L0019
L0095  ldr      x8, [x19]
L0096  mov      x0, x19
L0097  ldp      x9, x2, [x8, #0x138]
L0098  blr      x9
L0099  tbnz     w0, #0, L0019
L0100  b        L0046
L0101  mov      x0, x19
L0102  mov      x1, xzr
L0103  bl       ActorEntity::get_IsHero
L0104  tbz      w0, #0, L0019
L0105  ldr      x8, [x20, #0x20]
L0106  cbz      x8, L0112
L0107  ldr      x9, [x19, #0x90]
L0108  ldr      x8, [x8, #0x90]
L0109  cmp      x9, x8
L0110  b.ne     L0019
L0111  b        L0046
L0112  bl       ext_00011

; 98641  BuffFuncAddBuffOnTargetPlaySkillGroup::AddBuffToTarget(playSkillActor, skillId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xc9c]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0x538]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x548]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xc9c]
L0016  ldr      w8, [x20, #0x3c]
L0017  cmp      w8, #2
L0018  b.eq     L0020
L0019  ldr      x19, [x20, #0x20]
L0020  mov      x0, x19
L0021  mov      x1, xzr
L0022  mov      x2, xzr
L0023  bl       ActorEntity::op_Equality
L0024  tbnz     w0, #0, L0069
L0025  cbz      x19, L0068
L0026  mov      x0, x19
L0027  mov      x1, xzr
L0028  bl       ActorEntity::get_IsDied
L0029  tbnz     w0, #0, L0069
L0030  ldr      x0, [x20, #0x50]
L0031  cbz      x0, L0068
L0032  adrp     x23, ext_00023
L0033  ldr      x23, [x23, #0x548]
L0034  mov      w21, wzr
L0035  ldr      w8, [x0, #0x18]
L0036  cmp      w21, w8
L0037  b.ge     L0069
L0038  ldr      x2, [x23]
L0039  mov      w1, w21
L0040  bl       ext_00193
L0041  ldr      x8, [x20, #0x58]
L0042  cbz      x8, L0068
L0043  ldr      w9, [x8, #0x18]
L0044  mov      w22, w0
L0045  cmp      w21, w9
L0046  b.ge     L0053
L0047  ldr      x2, [x23]
L0048  mov      x0, x8
L0049  mov      w1, w21
L0050  bl       ext_00193
L0051  mov      w4, w0
L0052  b        L0054
L0053  mov      w4, wzr
L0054  cmp      w22, #1
L0055  b.lt     L0065
L0056  ldr      x0, [x19, #0xa0]
L0057  cbz      x0, L0068
L0058  ldr      x2, [x20, #0x20]
L0059  mov      w6, #1
L0060  mov      w1, w22
L0061  mov      w3, wzr
L0062  mov      w5, wzr
L0063  mov      x7, xzr
L0064  bl       BuffManger::AddBuff
L0065  ldr      x0, [x20, #0x50]
L0066  add      w21, w21, #1
L0067  cbnz     x0, L0035
L0068  bl       ext_00011
L0069  ldp      x19, x30, [sp, #0x20]
L0070  ldp      x21, x20, [sp, #0x10]
L0071  ldp      x23, x22, [sp], #0x30
L0072  ret

; 98642  BuffFuncAddBuffOnTargetPlaySkillGroup::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x21, ext_00194
L0006  ldrb     w8, [x20, #0xc9d]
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
L0018  strb     w8, [x20, #0xc9d]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x21]
L0022  mov      w1, #3
L0023  mov      x20, x0
L0024  bl       ext_00195
L0025  str      x20, [x19, #0x50]
L0026  ldr      x0, [x22]
L0027  bl       ext_00004
L0028  ldr      x2, [x21]
L0029  mov      w1, #3
L0030  mov      x20, x0
L0031  bl       ext_00195
L0032  str      x20, [x19, #0x58]
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  mov      x1, xzr
L0037  ldr      x22, [sp], #0x30
L0038  b        ext_00015
