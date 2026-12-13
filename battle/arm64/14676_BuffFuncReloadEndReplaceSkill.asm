; 98885  BuffFuncReloadEndReplaceSkill::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x20, ext_00001
L0006  ldrb     w8, [x21, #0xd42]
L0007  ldr      x22, [x22, #0xa70]
L0008  ldr      x20, [x20, #0xa78]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0043
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x318]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0xb28]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0x320]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xc38]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0x18]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00241
L0027  ldr      x0, [x0, #0x20]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0x698]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0xa58]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00001
L0036  ldr      x0, [x0, #0xa78]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00001
L0039  ldr      x0, [x0, #0xa70]
L0040  bl       ext_00002
L0041  mov      w8, #1
L0042  strb     w8, [x21, #0xd42]
L0043  ldr      x0, [x22]
L0044  bl       ext_00004
L0045  ldr      x2, [x20]
L0046  mov      w1, #3
L0047  mov      x20, x0
L0048  bl       ext_00044
L0049  ldr      x8, [x19, #0x18]
L0050  str      x20, [x19, #0x38]
L0051  cbz      x8, L0237
L0052  ldr      x22, [x8, #0x18]
L0053  cbz      x22, L0237
L0054  adrp     x20, ext_00001
L0055  ldr      x20, [x20, #0x698]
L0056  ldr      x0, [x20]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0060
L0059  bl       ext_00016
L0060  ldr      w8, [x22, #0x18]
L0061  cbz      w8, L0238
L0062  adrp     x21, ext_00001
L0063  ldr      x21, [x21, #0xa58]
L0064  add      x0, x22, #0x20
L0065  mov      x1, xzr
L0066  bl       FP::AsInt
L0067  cmp      w0, #1
L0068  b.lt     L0091
L0069  mov      w1, w0
L0070  ldr      x0, [x19, #0x38]
L0071  cbz      x0, L0237
L0072  ldr      w10, [x0, #0x1c]
L0073  ldr      x8, [x0, #0x10]
L0074  ldr      x9, [x21]
L0075  add      w10, w10, #1
L0076  str      w10, [x0, #0x1c]
L0077  cbz      x8, L0237
L0078  ldrsw    x10, [x0, #0x18]
L0079  ldr      w11, [x8, #0x18]
L0080  cmp      w10, w11
L0081  b.hs     L0087
L0082  add      w9, w10, #1
L0083  add      x8, x8, x10, lsl #2
L0084  str      w9, [x0, #0x18]
L0085  str      w1, [x8, #0x20]
L0086  b        L0091
L0087  ldr      x8, [x9, #0x20]
L0088  ldr      x8, [x8, #0xc0]
L0089  ldr      x2, [x8, #0x70]
L0090  bl       ext_00037
L0091  ldr      x8, [x19, #0x18]
L0092  cbz      x8, L0237
L0093  ldr      x22, [x8, #0x18]
L0094  cbz      x22, L0237
L0095  ldr      x0, [x20]
L0096  ldr      w8, [x0, #0xe0]
L0097  cbnz     w8, L0099
L0098  bl       ext_00016
L0099  ldr      w8, [x22, #0x18]
L0100  cmp      w8, #1
L0101  b.ls     L0238
L0102  add      x0, x22, #0x28
L0103  mov      x1, xzr
L0104  bl       FP::AsInt
L0105  cmp      w0, #1
L0106  b.lt     L0129
L0107  mov      w1, w0
L0108  ldr      x0, [x19, #0x38]
L0109  cbz      x0, L0237
L0110  ldr      w10, [x0, #0x1c]
L0111  ldr      x8, [x0, #0x10]
L0112  ldr      x9, [x21]
L0113  add      w10, w10, #1
L0114  str      w10, [x0, #0x1c]
L0115  cbz      x8, L0237
L0116  ldrsw    x10, [x0, #0x18]
L0117  ldr      w11, [x8, #0x18]
L0118  cmp      w10, w11
L0119  b.hs     L0125
L0120  add      w9, w10, #1
L0121  add      x8, x8, x10, lsl #2
L0122  str      w9, [x0, #0x18]
L0123  str      w1, [x8, #0x20]
L0124  b        L0129
L0125  ldr      x8, [x9, #0x20]
L0126  ldr      x8, [x8, #0xc0]
L0127  ldr      x2, [x8, #0x70]
L0128  bl       ext_00037
L0129  ldr      x8, [x19, #0x18]
L0130  cbz      x8, L0237
L0131  ldr      x22, [x8, #0x18]
L0132  cbz      x22, L0237
L0133  ldr      x0, [x20]
L0134  ldr      w8, [x0, #0xe0]
L0135  cbnz     w8, L0137
L0136  bl       ext_00016
L0137  ldr      w8, [x22, #0x18]
L0138  cmp      w8, #2
L0139  b.ls     L0238
L0140  add      x0, x22, #0x30
L0141  mov      x1, xzr
L0142  bl       FP::AsInt
L0143  cmp      w0, #1
L0144  b.lt     L0167
L0145  mov      w1, w0
L0146  ldr      x0, [x19, #0x38]
L0147  cbz      x0, L0237
L0148  ldr      w10, [x0, #0x1c]
L0149  ldr      x8, [x0, #0x10]
L0150  ldr      x9, [x21]
L0151  add      w10, w10, #1
L0152  str      w10, [x0, #0x1c]
L0153  cbz      x8, L0237
L0154  ldrsw    x10, [x0, #0x18]
L0155  ldr      w11, [x8, #0x18]
L0156  cmp      w10, w11
L0157  b.hs     L0163
L0158  add      w9, w10, #1
L0159  add      x8, x8, x10, lsl #2
L0160  str      w9, [x0, #0x18]
L0161  str      w1, [x8, #0x20]
L0162  b        L0167
L0163  ldr      x8, [x9, #0x20]
L0164  ldr      x8, [x8, #0xc0]
L0165  ldr      x2, [x8, #0x70]
L0166  bl       ext_00037
L0167  ldr      x8, [x19, #0x18]
L0168  cbz      x8, L0237
L0169  ldr      x21, [x8, #0x18]
L0170  cbz      x21, L0237
L0171  ldr      x0, [x20]
L0172  ldr      w8, [x0, #0xe0]
L0173  cbnz     w8, L0175
L0174  bl       ext_00016
L0175  ldr      w8, [x21, #0x18]
L0176  cmp      w8, #3
L0177  b.ls     L0238
L0178  add      x0, x21, #0x38
L0179  mov      x1, xzr
L0180  bl       FP::AsInt
L0181  ldr      x8, [x19, #0x20]
L0182  str      w0, [x19, #0x40]
L0183  cbz      x8, L0237
L0184  adrp     x9, ext_00023
L0185  ldr      x9, [x9, #0xb28]
L0186  adrp     x21, ext_00241
L0187  ldr      x20, [x8, #0x200]
L0188  ldr      x0, [x9]
L0189  ldr      x21, [x21, #0x20]
L0190  bl       ext_00004
L0191  ldr      x2, [x21]
L0192  mov      x1, x19
L0193  mov      x3, xzr
L0194  mov      x21, x0
L0195  bl       ext_00024
L0196  cbz      x20, L0237
L0197  ldr      x3, [x19, #0x20]
L0198  mov      w1, #0x1f
L0199  mov      x0, x20
L0200  mov      x2, x21
L0201  mov      x4, xzr
L0202  bl       ActorEntityEventDispatcher::AddEventListener
L0203  ldr      x8, [x19, #0x20]
L0204  cbz      x8, L0237
L0205  adrp     x9, ext_00137
L0206  ldr      x9, [x9, #0x318]
L0207  adrp     x21, ext_00241
L0208  ldr      x20, [x8, #0x200]
L0209  ldr      x0, [x9]
L0210  ldr      x21, [x21, #0x18]
L0211  bl       ext_00004
L0212  ldr      x2, [x21]
L0213  mov      x1, x19
L0214  mov      x3, xzr
L0215  mov      x21, x0
L0216  bl       ext_00177
L0217  cbz      x20, L0237
L0218  adrp     x8, ext_00137
L0219  ldr      x8, [x8, #0x320]
L0220  ldr      x3, [x19, #0x20]
L0221  mov      w1, #0xe
L0222  mov      x0, x20
L0223  ldr      x4, [x8]
L0224  mov      x2, x21
L0225  bl       ext_00178
L0226  ldr      x0, [x19, #0x20]
L0227  cbz      x0, L0237
L0228  adrp     x8, ext_00001
L0229  ldr      x8, [x8, #0xc38]
L0230  ldr      x1, [x8]
L0231  bl       ext_00051
L0232  str      x0, [x19, #0x48]
L0233  ldp      x19, x30, [sp, #0x20]
L0234  ldp      x21, x20, [sp, #0x10]
L0235  ldr      x22, [sp], #0x30
L0236  ret
L0237  bl       ext_00011
L0238  bl       ext_00012

; 98886  BuffFuncReloadEndReplaceSkill::GetMainHeroSkill()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd43]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x9c8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xf08]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xd43]
L0014  ldr      x0, [x19, #0x20]
L0015  cbz      x0, L0093
L0016  ldr      x8, [x0]
L0017  ldp      x9, x1, [x8, #0x1e8]
L0018  blr      x9
L0019  ldr      x8, [x19, #0x20]
L0020  cmp      w0, #1
L0021  b.ne     L0033
L0022  cbz      x8, L0031
L0023  adrp     x9, ext_00001
L0024  ldr      x9, [x9, #0x9c8]
L0025  ldr      x10, [x8]
L0026  ldr      x9, [x9]
L0027  ldrb     w12, [x10, #0x130]
L0028  ldrb     w11, [x9, #0x130]
L0029  cmp      w12, w11
L0030  b.hs     L0052
L0031  mov      x20, xzr
L0032  b        L0057
L0033  cbz      x8, L0093
L0034  ldr      x9, [x8]
L0035  mov      x0, x8
L0036  ldp      x10, x1, [x9, #0x1e8]
L0037  blr      x10
L0038  cmp      w0, #5
L0039  b.ne     L0084
L0040  ldr      x8, [x19, #0x20]
L0041  cbz      x8, L0050
L0042  adrp     x9, ext_00001
L0043  ldr      x9, [x9, #0xf08]
L0044  ldr      x10, [x8]
L0045  ldr      x9, [x9]
L0046  ldrb     w12, [x10, #0x130]
L0047  ldrb     w11, [x9, #0x130]
L0048  cmp      w12, w11
L0049  b.hs     L0068
L0050  mov      x20, xzr
L0051  b        L0073
L0052  ldr      x10, [x10, #0xc8]
L0053  add      x10, x10, x11, lsl #3
L0054  ldur     x10, [x10, #-8]
L0055  cmp      x10, x9
L0056  csel     x20, x8, xzr, eq
L0057  mov      x0, x20
L0058  mov      x1, xzr
L0059  mov      x2, xzr
L0060  bl       ActorEntity::op_Inequality
L0061  tbz      w0, #0, L0084
L0062  cbz      x20, L0093
L0063  ldp      x19, x30, [sp, #0x10]
L0064  mov      x0, x20
L0065  mov      x1, xzr
L0066  ldr      x20, [sp], #0x20
L0067  b        HeroEntity::GetMainHeroSkill
L0068  ldr      x10, [x10, #0xc8]
L0069  add      x10, x10, x11, lsl #3
L0070  ldur     x10, [x10, #-8]
L0071  cmp      x10, x9
L0072  csel     x20, x8, xzr, eq
L0073  mov      x0, x20
L0074  mov      x1, xzr
L0075  mov      x2, xzr
L0076  bl       ActorEntity::op_Inequality
L0077  tbz      w0, #0, L0084
L0078  cbz      x20, L0093
L0079  ldp      x19, x30, [sp, #0x10]
L0080  mov      x0, x20
L0081  mov      x1, xzr
L0082  ldr      x20, [sp], #0x20
L0083  b        WarPartnerEntity::GetMainHeroSkill
L0084  ldr      x0, [x19, #0x48]
L0085  cbz      x0, L0090
L0086  ldp      x19, x30, [sp, #0x10]
L0087  mov      x1, xzr
L0088  ldr      x20, [sp], #0x20
L0089  b        HeroAttackCmpt::get_MainSkillID
L0090  ldp      x19, x30, [sp, #0x10]
L0091  ldr      x20, [sp], #0x20
L0092  ret
L0093  bl       ext_00011

; 98887  BuffFuncReloadEndReplaceSkill::GetRandomSkillId()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd44]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa80]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xa88]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xd44]
L0014  mov      x0, x19
L0015  mov      x1, xzr
L0016  bl       BuffBaseFunc::get_Context
L0017  cbz      x0, L0036
L0018  ldr      x8, [x19, #0x38]
L0019  cbz      x8, L0036
L0020  ldr      x0, [x0, #0x30]
L0021  cbz      x0, L0036
L0022  ldr      w2, [x8, #0x18]
L0023  mov      w1, wzr
L0024  mov      x3, xzr
L0025  bl       TSRandom::Next
L0026  ldr      x8, [x19, #0x38]
L0027  cbz      x8, L0036
L0028  adrp     x9, ext_00001
L0029  ldr      x9, [x9, #0xa88]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  mov      w1, w0
L0032  mov      x0, x8
L0033  ldr      x2, [x9]
L0034  ldr      x20, [sp], #0x20
L0035  b        ext_00038
L0036  bl       ext_00011

; 98888  BuffFuncReloadEndReplaceSkill::OnActorReloadEnd()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd45]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd45]
L0011  ldr      x8, [x19, #0x48]
L0012  cbz      x8, L0045
L0013  ldr      x8, [x19, #0x18]
L0014  cbz      x8, L0048
L0015  ldr      x20, [x8, #0x18]
L0016  cbz      x20, L0048
L0017  adrp     x8, ext_00001
L0018  ldr      x8, [x8, #0x698]
L0019  ldr      x0, [x8]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  ldr      w8, [x20, #0x18]
L0024  cmp      w8, #3
L0025  b.ls     L0049
L0026  add      x0, x20, #0x38
L0027  mov      x1, xzr
L0028  bl       FP::AsInt
L0029  cmp      w0, #1
L0030  str      w0, [x19, #0x40]
L0031  b.lt     L0045
L0032  ldr      x20, [x19, #0x48]
L0033  cbz      x20, L0048
L0034  ldr      x8, [x20, #0x20]
L0035  cbz      x8, L0048
L0036  mov      x0, x19
L0037  strb     wzr, [x8, #0xb0]
L0038  bl       BuffFuncReloadEndReplaceSkill::GetRandomSkillId
L0039  ldp      x19, x30, [sp, #0x10]
L0040  mov      w1, w0
L0041  mov      x0, x20
L0042  mov      x2, xzr
L0043  ldr      x20, [sp], #0x20
L0044  b        HeroAttackCmpt::set_MainSkillID
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldr      x20, [sp], #0x20
L0047  ret
L0048  bl       ext_00011
L0049  bl       ext_00012

; 98889  BuffFuncReloadEndReplaceSkill::OnActorPlaySkill(skillId)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x48]
L0003  cbz      x8, L0031
L0004  mov      x19, x0
L0005  ldr      x0, [x8, #0x20]
L0006  cbz      x0, L0031
L0007  mov      x1, xzr
L0008  bl       HeroSkill::get_HaveCopyDoubleHitSKill
L0009  tbnz     w0, #0, L0014
L0010  ldr      w8, [x19, #0x40]
L0011  subs     w8, w8, #1
L0012  str      w8, [x19, #0x40]
L0013  b.eq     L0017
L0014  ldp      x19, x30, [sp, #0x10]
L0015  ldr      x20, [sp], #0x20
L0016  ret
L0017  ldr      x20, [x19, #0x48]
L0018  cbz      x20, L0014
L0019  ldr      x8, [x20, #0x20]
L0020  cbz      x8, L0031
L0021  mov      w9, #1
L0022  mov      x0, x19
L0023  strb     w9, [x8, #0xb0]
L0024  bl       BuffFuncReloadEndReplaceSkill::GetMainHeroSkill
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      w1, w0
L0027  mov      x0, x20
L0028  mov      x2, xzr
L0029  ldr      x20, [sp], #0x20
L0030  b        HeroAttackCmpt::set_MainSkillID
L0031  bl       ext_00011

; 98890  BuffFuncReloadEndReplaceSkill::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd46]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0023
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x318]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0xb28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x338]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x18]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x20]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xd46]
L0023  ldr      x20, [x19, #0x48]
L0024  cbz      x20, L0035
L0025  ldr      x8, [x20, #0x20]
L0026  cbz      x8, L0079
L0027  mov      w9, #1
L0028  mov      x0, x19
L0029  strb     w9, [x8, #0xb0]
L0030  bl       BuffFuncReloadEndReplaceSkill::GetMainHeroSkill
L0031  mov      w1, w0
L0032  mov      x0, x20
L0033  mov      x2, xzr
L0034  bl       HeroAttackCmpt::set_MainSkillID
L0035  ldr      x8, [x19, #0x20]
L0036  cbz      x8, L0079
L0037  adrp     x9, ext_00023
L0038  ldr      x9, [x9, #0xb28]
L0039  adrp     x21, ext_00241
L0040  ldr      x20, [x8, #0x200]
L0041  ldr      x0, [x9]
L0042  ldr      x21, [x21, #0x20]
L0043  bl       ext_00004
L0044  ldr      x2, [x21]
L0045  mov      x1, x19
L0046  mov      x3, xzr
L0047  mov      x21, x0
L0048  bl       ext_00024
L0049  cbz      x20, L0079
L0050  mov      w1, #0x1f
L0051  mov      x0, x20
L0052  mov      x2, x21
L0053  mov      x3, xzr
L0054  bl       ActorEntityEventDispatcher::RemoveEventListener
L0055  ldr      x8, [x19, #0x20]
L0056  cbz      x8, L0079
L0057  adrp     x9, ext_00137
L0058  ldr      x9, [x9, #0x318]
L0059  adrp     x21, ext_00241
L0060  ldr      x20, [x8, #0x200]
L0061  ldr      x0, [x9]
L0062  ldr      x21, [x21, #0x18]
L0063  bl       ext_00004
L0064  ldr      x2, [x21]
L0065  mov      x1, x19
L0066  mov      x3, xzr
L0067  mov      x21, x0
L0068  bl       ext_00177
L0069  cbz      x20, L0079
L0070  adrp     x8, ext_00137
L0071  ldr      x8, [x8, #0x338]
L0072  ldp      x19, x30, [sp, #0x10]
L0073  mov      w1, #0xe
L0074  mov      x0, x20
L0075  ldr      x3, [x8]
L0076  mov      x2, x21
L0077  ldp      x21, x20, [sp], #0x20
L0078  b        ext_00179
L0079  bl       ext_00011

; 98891  BuffFuncReloadEndReplaceSkill::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
