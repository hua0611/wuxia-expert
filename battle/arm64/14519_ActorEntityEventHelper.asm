; 98008  ActorEntityEventHelper::SendCtrlMoveToPos(actor, Param)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x6c9]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xdd8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6c9]
L0012  cbz      x20, L0023
L0013  ldr      x0, [x20, #0x200]
L0014  cbz      x0, L0023
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0xdd8]
L0017  mov      x2, x19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      w1, wzr
L0020  ldr      x3, [x8]
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        ext_00097
L0023  bl       ext_00011

; 98009  ActorEntityEventHelper::SendStateEvent(actor, eventId, data)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0x6ca]
L0006  mov      x19, x2
L0007  mov      w20, w1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xc50]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xc58]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0x6ca]
L0018  cmp      w20, #0xa
L0019  strb     wzr, [sp, #0xc]
L0020  b.ne     L0051
L0021  cbz      x21, L0068
L0022  adrp     x8, ext_00001
L0023  ldr      x8, [x8, #0xc58]
L0024  mov      x0, x21
L0025  ldr      x1, [x8]
L0026  bl       ext_00051
L0027  cbz      x0, L0052
L0028  add      x1, sp, #0xc
L0029  mov      x2, xzr
L0030  mov      x22, x0
L0031  strb     wzr, [sp, #0xc]
L0032  bl       BuffManger::LiveAndDieTogetherCanLockHp
L0033  mov      w23, wzr
L0034  tbnz     w0, #0, L0062
L0035  mov      x0, x22
L0036  mov      x1, xzr
L0037  mov      x2, xzr
L0038  bl       BuffManger::CanDied
L0039  tbz      w0, #0, L0049
L0040  mov      x0, x22
L0041  mov      x1, xzr
L0042  bl       BuffManger::CanBeHelp
L0043  tbnz     w0, #0, L0049
L0044  mov      x0, x22
L0045  mov      x1, xzr
L0046  mov      x2, xzr
L0047  bl       BuffManger::CanDiedInTempHpBuff
L0048  tbnz     w0, #0, L0052
L0049  mov      w23, wzr
L0050  b        L0062
L0051  cbz      x21, L0068
L0052  ldr      x0, [x21, #0x200]
L0053  cbz      x0, L0068
L0054  adrp     x8, ext_00001
L0055  ldr      x8, [x8, #0xc50]
L0056  mov      w1, #1
L0057  mov      w2, w20
L0058  mov      x3, x19
L0059  ldr      x4, [x8]
L0060  mov      w23, #1
L0061  bl       ext_00098
L0062  mov      w0, w23
L0063  ldp      x19, x30, [sp, #0x30]
L0064  ldp      x21, x20, [sp, #0x20]
L0065  ldp      x23, x22, [sp, #0x10]
L0066  add      sp, sp, #0x40
L0067  ret
L0068  bl       ext_00011

; 98010  ActorEntityEventHelper::SendStateChanged(actor, old, newVal)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x6cb]
L0005  mov      w19, w2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xaa8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0x6cb]
L0014  cbz      x21, L0027
L0015  ldr      x0, [x21, #0x200]
L0016  cbz      x0, L0027
L0017  adrp     x8, ext_00001
L0018  ldr      x8, [x8, #0xaa8]
L0019  mov      w2, w20
L0020  mov      w3, w19
L0021  ldp      x19, x30, [sp, #0x20]
L0022  ldr      x4, [x8]
L0023  ldp      x21, x20, [sp, #0x10]
L0024  mov      w1, #0xa
L0025  ldr      x22, [sp], #0x30
L0026  b        ext_00099
L0027  bl       ext_00011

; 98011  ActorEntityEventHelper::SendStateChanged2(actor, old, newVal)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x6cc]
L0005  mov      w19, w2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xaa8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0x6cc]
L0014  cbz      x21, L0027
L0015  ldr      x0, [x21, #0x200]
L0016  cbz      x0, L0027
L0017  adrp     x8, ext_00001
L0018  ldr      x8, [x8, #0xaa8]
L0019  mov      w2, w20
L0020  mov      w3, w19
L0021  ldp      x19, x30, [sp, #0x20]
L0022  ldr      x4, [x8]
L0023  ldp      x21, x20, [sp, #0x10]
L0024  mov      w1, #0xb
L0025  ldr      x22, [sp], #0x30
L0026  b        ext_00099
L0027  bl       ext_00011

; 98012  ActorEntityEventHelper::SendSkillImpacted(actor, caster, damageInfo, impactData, source)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x24, ext_00000
L0008  ldrb     w8, [x24, #0x6cd]
L0009  mov      x19, x4
L0010  mov      x20, x3
L0011  mov      x21, x2
L0012  mov      x22, x1
L0013  mov      x23, x0
L0014  tbnz     w8, #0, L0035
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xde0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x9b8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xa50]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xcb0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xcb8]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x24, #0x6cd]
L0035  str      xzr, [sp, #8]
L0036  cbz      x21, L0302
L0037  ldr      x0, [x21, #0x98]
L0038  cbz      x0, L0302
L0039  mov      x1, xzr
L0040  bl       DamageRuntimeOption::Reset
L0041  cbz      x23, L0302
L0042  ldr      x8, [x23]
L0043  mov      x0, x23
L0044  ldp      x9, x1, [x8, #0x1e8]
L0045  blr      x9
L0046  cmp      w0, #1
L0047  b.eq     L0054
L0048  ldr      x8, [x23]
L0049  mov      x0, x23
L0050  ldp      x9, x1, [x8, #0x1e8]
L0051  blr      x9
L0052  cmp      w0, #5
L0053  b.ne     L0102
L0054  ldr      x8, [x23, #0x10]
L0055  cbz      x8, L0302
L0056  ldr      x0, [x8, #0x40]
L0057  cbz      x0, L0302
L0058  ldr      w1, [x23, #0x58]
L0059  mov      w5, #1
L0060  mov      w2, wzr
L0061  mov      w3, wzr
L0062  mov      w4, wzr
L0063  mov      x6, xzr
L0064  bl       ActorEntityMgr::GetAllActorsBySide
L0065  cbz      x0, L0102
L0066  ldr      w8, [x0, #0x18]
L0067  mov      x24, x0
L0068  cmp      w8, #1
L0069  b.lt     L0102
L0070  adrp     x26, ext_00001
L0071  ldr      x26, [x26, #0xcb8]
L0072  mov      w25, wzr
L0073  ldr      x2, [x26]
L0074  mov      x0, x24
L0075  mov      w1, w25
L0076  bl       ext_00039
L0077  cbz      x0, L0302
L0078  ldr      x8, [x0, #0x90]
L0079  cbz      x8, L0302
L0080  ldr      x9, [x23, #0x90]
L0081  cbz      x9, L0302
L0082  ldr      x8, [x8, #0x18]
L0083  ldr      x9, [x9, #0x18]
L0084  cmp      x8, x9
L0085  b.ne     L0098
L0086  ldr      x2, [x26]
L0087  mov      x0, x24
L0088  mov      w1, w25
L0089  bl       ext_00039
L0090  cbz      x0, L0302
L0091  ldr      x0, [x0, #0xa0]
L0092  cbz      x0, L0302
L0093  mov      x1, x21
L0094  mov      x2, x23
L0095  mov      x3, x22
L0096  mov      x4, xzr
L0097  bl       BuffManger::ProcessShareSpecialEffect
L0098  ldr      w8, [x24, #0x18]
L0099  add      w25, w25, #1
L0100  cmp      w25, w8
L0101  b.lt     L0073
L0102  adrp     x29, ext_00001
L0103  ldr      x29, [x29, #0xde0]
L0104  mov      x0, x23
L0105  mov      x1, x22
L0106  mov      x2, x21
L0107  mov      x3, x20
L0108  mov      x4, x19
L0109  bl       ActorEntityEventHelper::CanDamage
L0110  tbz      w0, #0, L0120
L0111  ldr      x0, [x23, #0x200]
L0112  cbz      x0, L0302
L0113  ldr      x6, [x29]
L0114  mov      w1, #0x12
L0115  mov      x2, x22
L0116  mov      x3, x21
L0117  mov      x4, x20
L0118  mov      x5, x19
L0119  bl       ext_00100
L0120  cbz      x22, L0294
L0121  ldrb     w8, [x22, #0x1a0]
L0122  cbnz     w8, L0294
L0123  ldr      x8, [x22, #0x188]
L0124  cbz      x8, L0302
L0125  ldr      x8, [x8, #0x28]
L0126  cbz      x8, L0302
L0127  ldr      x8, [x8, #0xd0]
L0128  str      x8, [sp, #8]
L0129  ldr      x0, [x22, #0xa0]
L0130  cbz      x0, L0302
L0131  adrp     x28, ext_00001
L0132  ldr      x28, [x28, #0x698]
L0133  add      x2, sp, #8
L0134  mov      x1, x23
L0135  mov      x3, xzr
L0136  bl       BuffManger::ProcessCollateralDamage
L0137  ldr      x0, [x28]
L0138  ldr      x24, [sp, #8]
L0139  ldr      w8, [x0, #0xe0]
L0140  cbnz     w8, L0143
L0141  bl       ext_00016
L0142  ldr      x0, [x28]
L0143  ldr      x8, [x0, #0xb8]
L0144  adrp     x27, ext_00001
L0145  mov      x0, x24
L0146  mov      x2, xzr
L0147  ldr      x1, [x8, #0x30]
L0148  ldr      x27, [x27, #0xa50]
L0149  bl       FP::op_GreaterThan
L0150  tbz      w0, #0, L0208
L0151  ldr      x0, [x27]
L0152  ldp      x25, x24, [x21, #0x10]
L0153  ldr      w8, [x0, #0xe0]
L0154  cbnz     w8, L0156
L0155  bl       ext_00016
L0156  mov      w0, wzr
L0157  mov      x1, xzr
L0158  bl       Int128::op_Implicit
L0159  mov      x2, x0
L0160  mov      x3, x1
L0161  mov      x0, x25
L0162  mov      x1, x24
L0163  mov      x4, xzr
L0164  bl       Int128::op_GreaterThan
L0165  tbz      w0, #0, L0208
L0166  ldr      w8, [x23, #0x18]
L0167  ldr      w9, [x22, #0x18]
L0168  cmp      w8, w9
L0169  b.eq     L0208
L0170  ldr      x8, [x22, #0x10]
L0171  cbz      x8, L0302
L0172  ldr      x8, [x8, #0x60]
L0173  cbz      x8, L0302
L0174  ldr      x24, [x8, #0x18]
L0175  cbz      x24, L0302
L0176  mov      x0, x24
L0177  mov      x1, xzr
L0178  bl       DamageInfo::ResetAll
L0179  ldr      x0, [x27]
L0180  ldp      x27, x25, [x21, #0x10]
L0181  ldr      x26, [sp, #8]
L0182  ldr      w8, [x0, #0xe0]
L0183  cbnz     w8, L0185
L0184  bl       ext_00016
L0185  mov      x0, x27
L0186  mov      x1, x25
L0187  mov      x2, x26
L0188  mov      x3, xzr
L0189  bl       Int128::op_Multiply
L0190  mov      w8, #1
L0191  stp      x0, x1, [x24, #0x10]
L0192  strb     w8, [x24, #0x25]
L0193  ldr      w8, [x21, #0x8c]
L0194  str      w8, [x24, #0x8c]
L0195  ldr      w8, [x21, #0xa4]
L0196  str      w8, [x24, #0xa4]
L0197  ldr      x0, [x23, #0x200]
L0198  cbz      x0, L0302
L0199  ldr      x6, [x29]
L0200  mov      w1, #0x12
L0201  mov      x2, x22
L0202  mov      x3, x24
L0203  mov      x4, x20
L0204  mov      x5, x19
L0205  bl       ext_00100
L0206  adrp     x27, ext_00001
L0207  ldr      x27, [x27, #0xa50]
L0208  ldr      x8, [x22, #0x188]
L0209  cbz      x8, L0302
L0210  ldr      x8, [x8, #0x28]
L0211  cbz      x8, L0302
L0212  ldr      x0, [x28]
L0213  ldr      x24, [x8, #0x308]
L0214  ldr      w9, [x0, #0xe0]
L0215  cbnz     w9, L0218
L0216  bl       ext_00016
L0217  ldr      x0, [x28]
L0218  ldr      x8, [x0, #0xb8]
L0219  mov      x0, x24
L0220  mov      x2, xzr
L0221  ldr      x1, [x8, #0x30]
L0222  bl       FP::op_GreaterThan
L0223  tbz      w0, #0, L0288
L0224  ldr      x0, [x27]
L0225  ldp      x26, x25, [x21, #0x10]
L0226  ldr      w8, [x0, #0xe0]
L0227  cbnz     w8, L0229
L0228  bl       ext_00016
L0229  mov      w0, wzr
L0230  mov      x1, xzr
L0231  bl       Int128::op_Implicit
L0232  mov      x2, x0
L0233  mov      x3, x1
L0234  mov      x0, x26
L0235  mov      x1, x25
L0236  mov      x4, xzr
L0237  bl       Int128::op_GreaterThan
L0238  tbz      w0, #0, L0288
L0239  ldr      w8, [x23, #0x18]
L0240  ldr      w9, [x22, #0x18]
L0241  cmp      w8, w9
L0242  b.eq     L0288
L0243  ldrb     w8, [x21, #0x21]
L0244  cbz      w8, L0288
L0245  adrp     x8, ext_00001
L0246  ldr      x8, [x8, #0x9b8]
L0247  ldr      x0, [x8]
L0248  bl       ext_00030
L0249  cbz      x0, L0302
L0250  mov      w1, #0x232
L0251  mov      x2, xzr
L0252  bl       ParamConfigMgr::GetIntParam
L0253  ldr      x8, [x22, #0x10]
L0254  cbz      x8, L0302
L0255  ldr      x8, [x8, #0x60]
L0256  cbz      x8, L0302
L0257  ldr      x25, [x8, #0x18]
L0258  cbz      x25, L0302
L0259  mov      w26, w0
L0260  mov      x0, x25
L0261  mov      x1, xzr
L0262  bl       DamageInfo::ResetAll
L0263  ldr      x0, [x27]
L0264  ldp      x28, x27, [x21, #0x10]
L0265  ldr      w8, [x0, #0xe0]
L0266  cbnz     w8, L0268
L0267  bl       ext_00016
L0268  mov      x0, x28
L0269  mov      x1, x27
L0270  mov      x2, x24
L0271  mov      x3, xzr
L0272  bl       Int128::op_Multiply
L0273  stp      x0, x1, [x25, #0x10]
L0274  ldr      w8, [x21, #0x8c]
L0275  str      w8, [x25, #0x8c]
L0276  ldr      w8, [x21, #0xa4]
L0277  str      w26, [x25, #0x90]
L0278  str      w8, [x25, #0xa4]
L0279  ldr      x0, [x23, #0x200]
L0280  cbz      x0, L0302
L0281  ldr      x6, [x29]
L0282  mov      w1, #0x12
L0283  mov      x2, x22
L0284  mov      x3, x25
L0285  mov      x4, x20
L0286  mov      x5, x19
L0287  bl       ext_00100
L0288  mov      x0, x23
L0289  mov      x1, x22
L0290  mov      x2, x21
L0291  mov      x3, x20
L0292  mov      x4, x19
L0293  bl       ActorEntityEventHelper::TriggerSeasonExtraDamage
L0294  ldp      x29, x30, [sp, #0x60]
L0295  ldp      x20, x19, [sp, #0x50]
L0296  ldp      x22, x21, [sp, #0x40]
L0297  ldp      x24, x23, [sp, #0x30]
L0298  ldp      x26, x25, [sp, #0x20]
L0299  ldp      x28, x27, [sp, #0x10]
L0300  add      sp, sp, #0x70
L0301  ret
L0302  bl       ext_00011

; 98013  ActorEntityEventHelper::CanDamage(target, caster, damageInfo, impactData, source)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x24, ext_00000
L0008  ldrb     w8, [x24, #0x6ce]
L0009  mov      x19, x4
L0010  mov      x20, x3
L0011  mov      x23, x2
L0012  mov      x21, x1
L0013  mov      x22, x0
L0014  tbnz     w8, #0, L0035
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xde0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xde8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xa50]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xdf0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xaa0]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x24, #0x6ce]
L0035  cbz      x23, L0181
L0036  ldrb     w8, [x23, #0x89]
L0037  cbnz     w8, L0172
L0038  adrp     x8, ext_00001
L0039  ldr      x8, [x8, #0xa50]
L0040  ldp      x25, x24, [x23, #0x10]
L0041  ldr      x0, [x8]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_00016
L0045  mov      w0, wzr
L0046  mov      x1, xzr
L0047  bl       Int128::op_Implicit
L0048  mov      x2, x0
L0049  mov      x3, x1
L0050  mov      x0, x25
L0051  mov      x1, x24
L0052  mov      x4, xzr
L0053  bl       Int128::op_LessThanOrEqual
L0054  tbnz     w0, #0, L0172
L0055  cbz      x22, L0181
L0056  cbz      x21, L0181
L0057  ldr      w8, [x22, #0x18]
L0058  ldr      w9, [x21, #0x18]
L0059  cmp      w8, w9
L0060  b.eq     L0172
L0061  ldr      x8, [x21, #0x188]
L0062  cbz      x8, L0181
L0063  ldr      x9, [x22, #0x188]
L0064  cbz      x9, L0181
L0065  adrp     x10, ext_00001
L0066  ldr      x10, [x10, #0xde8]
L0067  ldr      x26, [x8, #0x28]
L0068  ldr      x29, [x9, #0x28]
L0069  ldr      x24, [x21, #0x10]
L0070  ldr      x0, [x10]
L0071  bl       ext_00030
L0072  cbz      x0, L0181
L0073  mov      w1, #4
L0074  mov      x2, xzr
L0075  bl       AttrConfigMgr::GetAttrEffectConfig
L0076  cbz      x0, L0172
L0077  str      x26, [sp, #8]
L0078  cbz      x24, L0181
L0079  adrp     x8, ext_00001
L0080  ldr      x8, [x8, #0x698]
L0081  mov      x25, x0
L0082  ldr      x26, [x24, #0x20]
L0083  ldr      x27, [x22, #0xd8]
L0084  ldr      x0, [x8]
L0085  ldr      x28, [x25, #0x20]
L0086  ldr      w8, [x0, #0xe0]
L0087  cbnz     w8, L0089
L0088  bl       ext_00016
L0089  mov      x0, x27
L0090  mov      x1, x28
L0091  mov      x2, xzr
L0092  bl       FP::op_Addition
L0093  mov      x1, x0
L0094  mov      x0, x26
L0095  mov      x2, xzr
L0096  bl       FP::op_GreaterThanOrEqual
L0097  tbz      w0, #0, L0172
L0098  cbz      x29, L0181
L0099  adrp     x28, ext_00001
L0100  ldr      x9, [sp, #8]
L0101  ldr      x28, [x28, #0x698]
L0102  cbz      x9, L0181
L0103  ldr      x0, [x28]
L0104  ldr      x27, [x29, #0x238]
L0105  adrp     x29, ext_00001
L0106  ldr      x26, [x9, #0x258]
L0107  ldr      w8, [x0, #0xe0]
L0108  ldr      x29, [x29, #0xaa0]
L0109  cbnz     w8, L0111
L0110  bl       ext_00016
L0111  mov      x0, x27
L0112  mov      x1, x26
L0113  mov      x2, xzr
L0114  bl       FP::op_Subtraction
L0115  ldr      x9, [x28]
L0116  ldr      x8, [x29]
L0117  mov      x27, x0
L0118  ldr      x9, [x9, #0xb8]
L0119  ldr      w10, [x8, #0xe0]
L0120  ldr      x26, [x9, #0x30]
L0121  cbnz     w10, L0124
L0122  mov      x0, x8
L0123  bl       ext_00016
L0124  mov      x0, x27
L0125  mov      x1, x26
L0126  mov      x2, xzr
L0127  bl       TSMath::Max
L0128  ldr      x1, [x25, #0x18]
L0129  mov      x2, xzr
L0130  bl       TSMath::Min
L0131  adrp     x8, ext_00001
L0132  ldr      x8, [x8, #0xdf0]
L0133  mov      x26, x0
L0134  ldr      x8, [x8]
L0135  ldr      w9, [x8, #0xe0]
L0136  cbnz     w9, L0139
L0137  mov      x0, x8
L0138  bl       ext_00016
L0139  mov      x0, x26
L0140  mov      x1, x24
L0141  mov      x2, xzr
L0142  bl       SkillDamageHelper::TestRate
L0143  tbz      w0, #0, L0172
L0144  ldr      x8, [x24, #0x20]
L0145  str      x8, [x22, #0xd8]
L0146  ldr      x8, [x24, #0x60]
L0147  cbz      x8, L0181
L0148  ldr      x24, [x8, #0x18]
L0149  cbz      x24, L0181
L0150  mov      x0, x24
L0151  mov      x1, xzr
L0152  bl       DamageInfo::ResetAll
L0153  ldr      w8, [x23, #0x8c]
L0154  mov      w9, #7
L0155  str      w8, [x24, #0x8c]
L0156  ldr      w8, [x25, #0x38]
L0157  str      w9, [x24, #0xa8]
L0158  str      w8, [x24, #0x90]
L0159  ldr      x0, [x22, #0x200]
L0160  cbz      x0, L0181
L0161  adrp     x8, ext_00001
L0162  ldr      x8, [x8, #0xde0]
L0163  mov      w1, #0x12
L0164  mov      x2, x21
L0165  mov      x3, x24
L0166  ldr      x6, [x8]
L0167  mov      x4, x20
L0168  mov      x5, x19
L0169  bl       ext_00100
L0170  mov      w0, wzr
L0171  b        L0173
L0172  mov      w0, #1
L0173  ldp      x29, x30, [sp, #0x60]
L0174  ldp      x20, x19, [sp, #0x50]
L0175  ldp      x22, x21, [sp, #0x40]
L0176  ldp      x24, x23, [sp, #0x30]
L0177  ldp      x26, x25, [sp, #0x20]
L0178  ldp      x28, x27, [sp, #0x10]
L0179  add      sp, sp, #0x70
L0180  ret
L0181  bl       ext_00011

; 98014  ActorEntityEventHelper::TriggerSeasonExtraDamage(target, caster, damageInfo, impactData, source)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x24, ext_00000
L0008  ldrb     w8, [x24, #0x6cf]
L0009  mov      x19, x4
L0010  mov      x20, x3
L0011  mov      x23, x2
L0012  mov      x22, x1
L0013  mov      x21, x0
L0014  tbnz     w8, #0, L0035
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xde0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xde8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xa50]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xdf0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xaa0]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x24, #0x6cf]
L0035  cbz      x23, L0483
L0036  ldrb     w8, [x23, #0x89]
L0037  cbnz     w8, L0475
L0038  adrp     x29, ext_00001
L0039  ldr      x29, [x29, #0xa50]
L0040  ldp      x25, x24, [x23, #0x10]
L0041  ldr      x0, [x29]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_00016
L0045  mov      w0, wzr
L0046  mov      x1, xzr
L0047  bl       Int128::op_Implicit
L0048  mov      x2, x0
L0049  mov      x3, x1
L0050  mov      x0, x25
L0051  mov      x1, x24
L0052  mov      x4, xzr
L0053  bl       Int128::op_LessThanOrEqual
L0054  tbnz     w0, #0, L0475
L0055  cbz      x21, L0483
L0056  cbz      x22, L0483
L0057  ldr      w8, [x21, #0x18]
L0058  ldr      w9, [x22, #0x18]
L0059  cmp      w8, w9
L0060  b.eq     L0475
L0061  ldr      x8, [x22, #0x188]
L0062  cbz      x8, L0483
L0063  ldr      x9, [x21, #0x188]
L0064  cbz      x9, L0483
L0065  adrp     x10, ext_00001
L0066  ldr      x10, [x10, #0xde8]
L0067  ldr      x8, [x8, #0x28]
L0068  ldr      x24, [x22, #0x10]
L0069  ldr      x0, [x10]
L0070  str      x8, [sp]
L0071  ldr      x8, [x9, #0x28]
L0072  str      x8, [sp, #8]
L0073  bl       ext_00030
L0074  cbz      x0, L0483
L0075  adrp     x28, ext_00001
L0076  ldr      x28, [x28, #0x698]
L0077  mov      w1, #1
L0078  mov      x2, xzr
L0079  bl       AttrConfigMgr::GetAttrEffectConfig
L0080  cbz      x0, L0209
L0081  cbz      x24, L0483
L0082  mov      x25, x0
L0083  ldr      x0, [x28]
L0084  ldr      x26, [x24, #0x20]
L0085  ldr      x27, [x22, #0xc0]
L0086  ldr      x28, [x25, #0x20]
L0087  ldr      w8, [x0, #0xe0]
L0088  cbnz     w8, L0090
L0089  bl       ext_00016
L0090  mov      x0, x27
L0091  mov      x1, x28
L0092  mov      x2, xzr
L0093  bl       FP::op_Addition
L0094  mov      x1, x0
L0095  mov      x0, x26
L0096  mov      x2, xzr
L0097  bl       FP::op_GreaterThanOrEqual
L0098  adrp     x28, ext_00001
L0099  ldr      x28, [x28, #0x698]
L0100  tbz      w0, #0, L0209
L0101  ldr      x8, [sp]
L0102  cbz      x8, L0483
L0103  ldr      x9, [sp, #8]
L0104  cbz      x9, L0483
L0105  ldr      x0, [x28]
L0106  ldr      x26, [x8, #0x220]
L0107  ldr      x27, [x9, #0x240]
L0108  ldr      w8, [x0, #0xe0]
L0109  cbnz     w8, L0111
L0110  bl       ext_00016
L0111  mov      x0, x26
L0112  mov      x1, x27
L0113  mov      x2, xzr
L0114  bl       FP::op_Subtraction
L0115  adrp     x8, ext_00001
L0116  ldr      x9, [x28]
L0117  ldr      x8, [x8, #0xaa0]
L0118  mov      x27, x0
L0119  ldr      x9, [x9, #0xb8]
L0120  ldr      x8, [x8]
L0121  ldr      x26, [x9, #0x30]
L0122  ldr      w10, [x8, #0xe0]
L0123  cbnz     w10, L0126
L0124  mov      x0, x8
L0125  bl       ext_00016
L0126  mov      x0, x27
L0127  mov      x1, x26
L0128  mov      x2, xzr
L0129  bl       TSMath::Max
L0130  ldr      x1, [x25, #0x18]
L0131  mov      x2, xzr
L0132  bl       TSMath::Min
L0133  adrp     x8, ext_00001
L0134  ldr      x8, [x8, #0xdf0]
L0135  mov      x26, x0
L0136  ldr      x8, [x8]
L0137  ldr      w9, [x8, #0xe0]
L0138  cbnz     w9, L0141
L0139  mov      x0, x8
L0140  bl       ext_00016
L0141  mov      x0, x26
L0142  mov      x1, x24
L0143  mov      x2, xzr
L0144  bl       SkillDamageHelper::TestRate
L0145  tbz      w0, #0, L0209
L0146  ldr      x8, [x24, #0x20]
L0147  str      x8, [x22, #0xc0]
L0148  ldr      x0, [x29]
L0149  ldr      x8, [sp]
L0150  ldr      x27, [x25, #0x30]
L0151  ldp      x28, x26, [x8, #0x10]
L0152  ldr      w8, [x0, #0xe0]
L0153  cbnz     w8, L0155
L0154  bl       ext_00016
L0155  mov      x0, x28
L0156  mov      x1, x26
L0157  mov      x2, x27
L0158  mov      x3, xzr
L0159  bl       Int128::op_Multiply
L0160  adrp     x28, ext_00001
L0161  ldr      x28, [x28, #0x698]
L0162  mov      x26, x0
L0163  mov      x27, x1
L0164  ldr      x0, [x28]
L0165  ldr      w8, [x0, #0xe0]
L0166  cbnz     w8, L0169
L0167  bl       ext_00016
L0168  ldr      x0, [x28]
L0169  ldr      x8, [x0, #0xb8]
L0170  mov      x2, xzr
L0171  ldr      x0, [x8, #0x18]
L0172  ldr      x8, [sp]
L0173  ldr      x1, [x8, #0x260]
L0174  bl       FP::op_Addition
L0175  mov      x2, x0
L0176  mov      x0, x26
L0177  mov      x1, x27
L0178  mov      x3, xzr
L0179  bl       Int128::op_Multiply
L0180  ldr      x8, [x24, #0x60]
L0181  cbz      x8, L0483
L0182  ldr      x26, [x8, #0x18]
L0183  cbz      x26, L0483
L0184  mov      x27, x0
L0185  mov      x28, x1
L0186  mov      x0, x26
L0187  mov      x1, xzr
L0188  bl       DamageInfo::ResetAll
L0189  stp      x27, x28, [x26, #0x10]
L0190  ldr      w8, [x23, #0x8c]
L0191  mov      w9, #4
L0192  str      w8, [x26, #0x8c]
L0193  ldr      w8, [x25, #0x38]
L0194  str      w9, [x26, #0xa8]
L0195  str      w8, [x26, #0x90]
L0196  ldr      x0, [x21, #0x200]
L0197  cbz      x0, L0483
L0198  adrp     x8, ext_00001
L0199  ldr      x8, [x8, #0xde0]
L0200  mov      w1, #0x12
L0201  mov      x2, x22
L0202  mov      x3, x26
L0203  ldr      x6, [x8]
L0204  mov      x4, x20
L0205  mov      x5, x19
L0206  bl       ext_00100
L0207  adrp     x28, ext_00001
L0208  ldr      x28, [x28, #0x698]
L0209  adrp     x8, ext_00001
L0210  ldr      x8, [x8, #0xde8]
L0211  ldr      x0, [x8]
L0212  bl       ext_00030
L0213  cbz      x0, L0483
L0214  mov      w1, #2
L0215  mov      x2, xzr
L0216  bl       AttrConfigMgr::GetAttrEffectConfig
L0217  cbz      x0, L0333
L0218  cbz      x24, L0483
L0219  mov      x25, x0
L0220  ldr      x0, [x28]
L0221  ldr      x26, [x24, #0x20]
L0222  ldr      x27, [x22, #0xc8]
L0223  ldr      x28, [x25, #0x20]
L0224  ldr      w8, [x0, #0xe0]
L0225  cbnz     w8, L0227
L0226  bl       ext_00016
L0227  mov      x0, x27
L0228  mov      x1, x28
L0229  mov      x2, xzr
L0230  bl       FP::op_Addition
L0231  mov      x1, x0
L0232  mov      x0, x26
L0233  mov      x2, xzr
L0234  bl       FP::op_GreaterThanOrEqual
L0235  ldr      x8, [x21, #0xe0]
L0236  ldr      x1, [x25, #0x28]
L0237  ldr      x26, [x24, #0x20]
L0238  mov      w27, w0
L0239  mov      x0, x8
L0240  mov      x2, xzr
L0241  bl       FP::op_Addition
L0242  mov      x1, x0
L0243  mov      x0, x26
L0244  mov      x2, xzr
L0245  bl       FP::op_GreaterThanOrEqual
L0246  adrp     x28, ext_00001
L0247  ldr      x28, [x28, #0x698]
L0248  tbz      w27, #0, L0333
L0249  tbz      w0, #0, L0333
L0250  ldr      x8, [sp]
L0251  cbz      x8, L0483
L0252  ldr      x9, [sp, #8]
L0253  cbz      x9, L0483
L0254  ldr      x0, [x28]
L0255  ldr      x26, [x8, #0x228]
L0256  ldr      x27, [x9, #0x248]
L0257  ldr      w8, [x0, #0xe0]
L0258  cbnz     w8, L0260
L0259  bl       ext_00016
L0260  mov      x0, x26
L0261  mov      x1, x27
L0262  mov      x2, xzr
L0263  bl       FP::op_Subtraction
L0264  adrp     x8, ext_00001
L0265  ldr      x9, [x28]
L0266  ldr      x8, [x8, #0xaa0]
L0267  mov      x27, x0
L0268  ldr      x9, [x9, #0xb8]
L0269  ldr      x8, [x8]
L0270  ldr      x26, [x9, #0x30]
L0271  ldr      w10, [x8, #0xe0]
L0272  cbnz     w10, L0275
L0273  mov      x0, x8
L0274  bl       ext_00016
L0275  mov      x0, x27
L0276  mov      x1, x26
L0277  mov      x2, xzr
L0278  bl       TSMath::Max
L0279  ldr      x1, [x25, #0x18]
L0280  mov      x2, xzr
L0281  bl       TSMath::Min
L0282  adrp     x8, ext_00001
L0283  ldr      x8, [x8, #0xdf0]
L0284  mov      x26, x0
L0285  ldr      x8, [x8]
L0286  ldr      w9, [x8, #0xe0]
L0287  cbnz     w9, L0290
L0288  mov      x0, x8
L0289  bl       ext_00016
L0290  mov      x0, x26
L0291  mov      x1, x24
L0292  mov      x2, xzr
L0293  bl       SkillDamageHelper::TestRate
L0294  tbz      w0, #0, L0333
L0295  ldr      x8, [x24, #0x20]
L0296  str      x8, [x22, #0xc8]
L0297  ldr      x8, [x24, #0x20]
L0298  ldr      x0, [x21, #0xa0]
L0299  str      x8, [x21, #0xe0]
L0300  cbz      x0, L0483
L0301  ldr      w1, [x25, #0x3c]
L0302  mov      x2, x22
L0303  mov      w3, wzr
L0304  mov      w4, wzr
L0305  mov      w5, wzr
L0306  mov      w6, wzr
L0307  mov      x7, xzr
L0308  bl       BuffManger::AddBuff
L0309  ldr      x8, [x24, #0x60]
L0310  cbz      x8, L0483
L0311  ldr      x26, [x8, #0x18]
L0312  cbz      x26, L0483
L0313  mov      x0, x26
L0314  mov      x1, xzr
L0315  bl       DamageInfo::ResetAll
L0316  ldr      w8, [x23, #0x8c]
L0317  mov      w9, #5
L0318  str      w8, [x26, #0x8c]
L0319  ldr      w8, [x25, #0x38]
L0320  str      w9, [x26, #0xa8]
L0321  str      w8, [x26, #0x90]
L0322  ldr      x0, [x21, #0x200]
L0323  cbz      x0, L0483
L0324  adrp     x8, ext_00001
L0325  ldr      x8, [x8, #0xde0]
L0326  mov      w1, #0x12
L0327  mov      x2, x22
L0328  mov      x3, x26
L0329  ldr      x6, [x8]
L0330  mov      x4, x20
L0331  mov      x5, x19
L0332  bl       ext_00100
L0333  adrp     x8, ext_00001
L0334  ldr      x8, [x8, #0xde8]
L0335  ldr      x0, [x8]
L0336  bl       ext_00030
L0337  cbz      x0, L0483
L0338  mov      w1, #3
L0339  mov      x2, xzr
L0340  bl       AttrConfigMgr::GetAttrEffectConfig
L0341  cbz      x0, L0475
L0342  cbz      x24, L0483
L0343  mov      x25, x0
L0344  ldr      x0, [x28]
L0345  ldr      x26, [x24, #0x20]
L0346  ldr      x27, [x21, #0xd0]
L0347  ldr      x28, [x25, #0x20]
L0348  ldr      w8, [x0, #0xe0]
L0349  cbnz     w8, L0351
L0350  bl       ext_00016
L0351  mov      x0, x27
L0352  mov      x1, x28
L0353  mov      x2, xzr
L0354  bl       FP::op_Addition
L0355  mov      x1, x0
L0356  mov      x0, x26
L0357  mov      x2, xzr
L0358  bl       FP::op_GreaterThanOrEqual
L0359  adrp     x28, ext_00001
L0360  ldr      x28, [x28, #0x698]
L0361  tbz      w0, #0, L0475
L0362  ldr      x8, [sp, #8]
L0363  cbz      x8, L0483
L0364  ldr      x9, [sp]
L0365  cbz      x9, L0483
L0366  ldr      x0, [x28]
L0367  ldr      x26, [x8, #0x230]
L0368  ldr      x27, [x9, #0x250]
L0369  ldr      w8, [x0, #0xe0]
L0370  cbnz     w8, L0372
L0371  bl       ext_00016
L0372  mov      x0, x26
L0373  mov      x1, x27
L0374  mov      x2, xzr
L0375  bl       FP::op_Subtraction
L0376  adrp     x8, ext_00001
L0377  ldr      x9, [x28]
L0378  ldr      x8, [x8, #0xaa0]
L0379  mov      x27, x0
L0380  ldr      x9, [x9, #0xb8]
L0381  ldr      x8, [x8]
L0382  ldr      x26, [x9, #0x30]
L0383  ldr      w10, [x8, #0xe0]
L0384  cbnz     w10, L0387
L0385  mov      x0, x8
L0386  bl       ext_00016
L0387  mov      x0, x27
L0388  mov      x1, x26
L0389  mov      x2, xzr
L0390  bl       TSMath::Max
L0391  ldr      x1, [x25, #0x18]
L0392  mov      x2, xzr
L0393  bl       TSMath::Min
L0394  adrp     x8, ext_00001
L0395  ldr      x8, [x8, #0xdf0]
L0396  mov      x26, x0
L0397  ldr      x8, [x8]
L0398  ldr      w9, [x8, #0xe0]
L0399  cbnz     w9, L0402
L0400  mov      x0, x8
L0401  bl       ext_00016
L0402  mov      x0, x26
L0403  mov      x1, x24
L0404  mov      x2, xzr
L0405  bl       SkillDamageHelper::TestRate
L0406  tbz      w0, #0, L0475
L0407  ldr      x8, [x24, #0x20]
L0408  str      x8, [x21, #0xd0]
L0409  ldr      x0, [x29]
L0410  ldr      x8, [sp, #8]
L0411  ldr      x27, [x25, #0x30]
L0412  ldp      x28, x26, [x8, #0x10]
L0413  ldr      w8, [x0, #0xe0]
L0414  cbnz     w8, L0416
L0415  bl       ext_00016
L0416  mov      x0, x28
L0417  mov      x1, x26
L0418  mov      x2, x27
L0419  mov      x3, xzr
L0420  bl       Int128::op_Multiply
L0421  adrp     x28, ext_00001
L0422  ldr      x28, [x28, #0x698]
L0423  mov      x26, x0
L0424  mov      x27, x1
L0425  ldr      x0, [x28]
L0426  ldr      w8, [x0, #0xe0]
L0427  cbnz     w8, L0430
L0428  bl       ext_00016
L0429  ldr      x0, [x28]
L0430  ldr      x8, [x0, #0xb8]
L0431  mov      x2, xzr
L0432  ldr      x0, [x8, #0x18]
L0433  ldr      x8, [sp, #8]
L0434  ldr      x1, [x8, #0x268]
L0435  bl       FP::op_Addition
L0436  mov      x2, x0
L0437  mov      x0, x26
L0438  mov      x1, x27
L0439  mov      x3, xzr
L0440  bl       Int128::op_Multiply
L0441  ldr      x8, [x24, #0x60]
L0442  cbz      x8, L0483
L0443  ldr      x24, [x8, #0x18]
L0444  cbz      x24, L0483
L0445  mov      x26, x0
L0446  mov      x27, x1
L0447  mov      x0, x24
L0448  mov      x1, xzr
L0449  bl       DamageInfo::ResetAll
L0450  stp      x26, x27, [x24, #0x10]
L0451  ldr      w8, [x23, #0x8c]
L0452  mov      w9, #6
L0453  str      w8, [x24, #0x8c]
L0454  ldr      w8, [x25, #0x38]
L0455  str      w9, [x24, #0xa8]
L0456  str      w8, [x24, #0x90]
L0457  ldr      x0, [x22, #0x200]
L0458  cbz      x0, L0483
L0459  adrp     x8, ext_00001
L0460  ldr      x8, [x8, #0xde0]
L0461  mov      x2, x21
L0462  mov      x3, x24
L0463  mov      x4, x20
L0464  ldr      x6, [x8]
L0465  mov      x5, x19
L0466  ldp      x29, x30, [sp, #0x60]
L0467  ldp      x20, x19, [sp, #0x50]
L0468  ldp      x22, x21, [sp, #0x40]
L0469  ldp      x24, x23, [sp, #0x30]
L0470  ldp      x26, x25, [sp, #0x20]
L0471  ldp      x28, x27, [sp, #0x10]
L0472  mov      w1, #0x12
L0473  add      sp, sp, #0x70
L0474  b        ext_00100
L0475  ldp      x29, x30, [sp, #0x60]
L0476  ldp      x20, x19, [sp, #0x50]
L0477  ldp      x22, x21, [sp, #0x40]
L0478  ldp      x24, x23, [sp, #0x30]
L0479  ldp      x26, x25, [sp, #0x20]
L0480  ldp      x28, x27, [sp, #0x10]
L0481  add      sp, sp, #0x70
L0482  ret
L0483  bl       ext_00011

; 98015  ActorEntityEventHelper::SendProcessDamage(actor, caster, damageInfo, impactData, source)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  ldrb     w8, [x24, #0x6d0]
L0006  mov      x20, x4
L0007  mov      x21, x3
L0008  mov      x19, x2
L0009  mov      x23, x1
L0010  mov      x22, x0
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xde0]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x24, #0x6d0]
L0017  cbz      x19, L0050
L0018  ldr      x0, [x19, #0x98]
L0019  cbz      x0, L0050
L0020  mov      x1, xzr
L0021  bl       DamageRuntimeOption::Reset
L0022  cbz      x22, L0050
L0023  ldr      x0, [x22, #0x200]
L0024  cbz      x0, L0050
L0025  adrp     x8, ext_00001
L0026  ldr      x8, [x8, #0xde0]
L0027  mov      w1, #0x13
L0028  mov      x2, x23
L0029  mov      x3, x19
L0030  ldr      x6, [x8]
L0031  mov      x4, x21
L0032  mov      x5, x20
L0033  bl       ext_00100
L0034  ldr      x8, [x22, #0x228]
L0035  cbz      x8, L0045
L0036  ldr      x0, [x8, #0x38]
L0037  cbz      x0, L0050
L0038  mov      x1, x19
L0039  ldp      x19, x30, [sp, #0x30]
L0040  ldp      x21, x20, [sp, #0x20]
L0041  ldp      x23, x22, [sp, #0x10]
L0042  mov      x2, xzr
L0043  ldr      x24, [sp], #0x40
L0044  b        SkillRepeatMgr::TriggerOnHittedEvent
L0045  ldp      x19, x30, [sp, #0x30]
L0046  ldp      x21, x20, [sp, #0x20]
L0047  ldp      x23, x22, [sp, #0x10]
L0048  ldr      x24, [sp], #0x40
L0049  ret
L0050  bl       ext_00011

; 98016  ActorEntityEventHelper::SendCanMoveChanged(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0007
L0002  ldr      x0, [x0, #0x200]
L0003  cbz      x0, L0007
L0004  mov      w1, #3
L0005  ldr      x30, [sp], #0x10
L0006  b        ActorEntityEventDispatcher::SendEvent
L0007  bl       ext_00011

; 98017  ActorEntityEventHelper::SendActorMuteAttack(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0007
L0002  ldr      x0, [x0, #0x200]
L0003  cbz      x0, L0007
L0004  mov      w1, #4
L0005  ldr      x30, [sp], #0x10
L0006  b        ActorEntityEventDispatcher::SendEvent
L0007  bl       ext_00011

; 98018  ActorEntityEventHelper::SendActorBuffAdd(actor, buffItem)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x6d1]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xdf8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6d1]
L0012  cbz      x20, L0023
L0013  ldr      x0, [x20, #0x200]
L0014  cbz      x0, L0023
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0xdf8]
L0017  mov      x2, x19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      w1, #0x14
L0020  ldr      x3, [x8]
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        ext_00097
L0023  bl       ext_00011

; 98019  ActorEntityEventHelper::SendHeroUpgrade(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0007
L0002  ldr      x0, [x0, #0x200]
L0003  cbz      x0, L0007
L0004  mov      w1, #8
L0005  ldr      x30, [sp], #0x10
L0006  b        ActorEntityEventDispatcher::SendEvent
L0007  bl       ext_00011

; 98020  ActorEntityEventHelper::SendActorBuffRmv(actor, buffId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x6d2]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xe00]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6d2]
L0012  cbz      x20, L0023
L0013  ldr      x0, [x20, #0x200]
L0014  cbz      x0, L0023
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0xe00]
L0017  mov      w2, w19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      w1, #0x15
L0020  ldr      x3, [x8]
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        ext_00101
L0023  bl       ext_00011

; 98021  ActorEntityEventHelper::SendBuffStateChanged(actor, stateId, set)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x6d3]
L0005  mov      w20, w2
L0006  mov      w19, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xe08]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0x6d3]
L0014  cbz      x21, L0027
L0015  ldr      x0, [x21, #0x200]
L0016  cbz      x0, L0027
L0017  adrp     x8, ext_00001
L0018  ldr      x8, [x8, #0xe08]
L0019  and      w3, w20, #1
L0020  mov      w2, w19
L0021  ldp      x19, x30, [sp, #0x20]
L0022  ldr      x4, [x8]
L0023  ldp      x21, x20, [sp, #0x10]
L0024  mov      w1, #2
L0025  ldr      x22, [sp], #0x30
L0026  b        ext_00102
L0027  bl       ext_00011

; 98022  ActorEntityEventHelper::SendActorAITaskChange(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0007
L0002  ldr      x0, [x0, #0x200]
L0003  cbz      x0, L0007
L0004  mov      w1, #0x2a
L0005  ldr      x30, [sp], #0x10
L0006  b        ActorEntityEventDispatcher::SendEvent
L0007  bl       ext_00011

; 98023  ActorEntityEventHelper::SendActorAITaskExit(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0007
L0002  ldr      x0, [x0, #0x200]
L0003  cbz      x0, L0007
L0004  mov      w1, #0x2b
L0005  ldr      x30, [sp], #0x10
L0006  b        ActorEntityEventDispatcher::SendEvent
L0007  bl       ext_00011

; 98024  ActorEntityEventHelper::SendShieldChg(actor, oldVal, newVal)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  ldrb     w8, [x24, #0x6d4]
L0006  mov      x19, x4
L0007  mov      x20, x3
L0008  mov      x21, x2
L0009  mov      x22, x1
L0010  mov      x23, x0
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xe10]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x24, #0x6d4]
L0017  cbz      x23, L0033
L0018  ldr      x0, [x23, #0x200]
L0019  cbz      x0, L0033
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0xe10]
L0022  mov      x2, x22
L0023  mov      x3, x21
L0024  mov      x4, x20
L0025  ldr      x6, [x8]
L0026  mov      x5, x19
L0027  ldp      x19, x30, [sp, #0x30]
L0028  ldp      x21, x20, [sp, #0x20]
L0029  ldp      x23, x22, [sp, #0x10]
L0030  mov      w1, #5
L0031  ldr      x24, [sp], #0x40
L0032  b        ext_00103
L0033  bl       ext_00011

; 98025  ActorEntityEventHelper::SendReloadEvent(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0007
L0002  ldr      x0, [x0, #0x200]
L0003  cbz      x0, L0007
L0004  mov      w1, #0x1d
L0005  ldr      x30, [sp], #0x10
L0006  b        ActorEntityEventDispatcher::SendEvent
L0007  bl       ext_00011

; 98026  ActorEntityEventHelper::SendReload2Event(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0007
L0002  ldr      x0, [x0, #0x200]
L0003  cbz      x0, L0007
L0004  mov      w1, #0x1e
L0005  ldr      x30, [sp], #0x10
L0006  b        ActorEntityEventDispatcher::SendEvent
L0007  bl       ext_00011

; 98027  ActorEntityEventHelper::SendReloadEndEvent(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0007
L0002  ldr      x0, [x0, #0x200]
L0003  cbz      x0, L0007
L0004  mov      w1, #0x1f
L0005  ldr      x30, [sp], #0x10
L0006  b        ActorEntityEventDispatcher::SendEvent
L0007  bl       ext_00011

; 98028  ActorEntityEventHelper::SendReloadEnd2Event(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0007
L0002  ldr      x0, [x0, #0x200]
L0003  cbz      x0, L0007
L0004  mov      w1, #0x20
L0005  ldr      x30, [sp], #0x10
L0006  b        ActorEntityEventDispatcher::SendEvent
L0007  bl       ext_00011

; 98029  ActorEntityEventHelper::SendPlaySkillEvent(actor, skillId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x6d5]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x938]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6d5]
L0012  cbz      x20, L0023
L0013  ldr      x0, [x20, #0x200]
L0014  cbz      x0, L0023
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x938]
L0017  mov      w2, w19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      w1, #0xe
L0020  ldr      x3, [x8]
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        ext_00104
L0023  bl       ext_00011

; 98030  ActorEntityEventHelper::SendPlaySkillEndEvent(actor, skillId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x6d6]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x938]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6d6]
L0012  cbz      x20, L0023
L0013  ldr      x0, [x20, #0x200]
L0014  cbz      x0, L0023
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x938]
L0017  mov      w2, w19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      w1, #0xf
L0020  ldr      x3, [x8]
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        ext_00104
L0023  bl       ext_00011

; 98031  ActorEntityEventHelper::SendHeroAttackSuccessEvent(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0007
L0002  ldr      x0, [x0, #0x200]
L0003  cbz      x0, L0007
L0004  mov      w1, #0x10
L0005  ldr      x30, [sp], #0x10
L0006  b        ActorEntityEventDispatcher::SendEvent
L0007  bl       ext_00011

; 98032  ActorEntityEventHelper::SendHeroAttackSuccess2Event(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0007
L0002  ldr      x0, [x0, #0x200]
L0003  cbz      x0, L0007
L0004  mov      w1, #0x11
L0005  ldr      x30, [sp], #0x10
L0006  b        ActorEntityEventDispatcher::SendEvent
L0007  bl       ext_00011

; 98033  ActorEntityEventHelper::SendActorHpAddEvent(actor, HpAddValue)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x6d7]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xe18]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0x6d7]
L0014  cbz      x21, L0027
L0015  ldr      x0, [x21, #0x200]
L0016  cbz      x0, L0027
L0017  adrp     x8, ext_00001
L0018  ldr      x8, [x8, #0xe18]
L0019  mov      x2, x20
L0020  mov      x3, x19
L0021  ldp      x19, x30, [sp, #0x20]
L0022  ldr      x4, [x8]
L0023  ldp      x21, x20, [sp, #0x10]
L0024  mov      w1, #7
L0025  ldr      x22, [sp], #0x30
L0026  b        ext_00105
L0027  bl       ext_00011

; 98034  ActorEntityEventHelper::SendActorHpChangedEvent(actor, changeHpValue)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x6d8]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xe18]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0x6d8]
L0014  cbz      x21, L0027
L0015  ldr      x0, [x21, #0x200]
L0016  cbz      x0, L0027
L0017  adrp     x8, ext_00001
L0018  ldr      x8, [x8, #0xe18]
L0019  mov      x2, x20
L0020  mov      x3, x19
L0021  ldp      x19, x30, [sp, #0x20]
L0022  ldr      x4, [x8]
L0023  ldp      x21, x20, [sp, #0x10]
L0024  mov      w1, #6
L0025  ldr      x22, [sp], #0x30
L0026  b        ext_00105
L0027  bl       ext_00011

; 98035  ActorEntityEventHelper::SendHeroLevelChangeEvent(actor, heroLevel)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x6d9]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xe00]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6d9]
L0012  cbz      x20, L0023
L0013  ldr      x0, [x20, #0x200]
L0014  cbz      x0, L0023
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0xe00]
L0017  mov      w2, w19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      w1, #9
L0020  ldr      x3, [x8]
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        ext_00101
L0023  bl       ext_00011

; 98036  ActorEntityEventHelper::SendActorBuffStackNumChangeEvent(actor, buffId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x6da]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xe00]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6da]
L0012  cbz      x19, L0030
L0013  ldr      x0, [x19, #0x200]
L0014  cbz      x0, L0030
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0xe00]
L0017  mov      w1, #0x2c
L0018  mov      w2, w20
L0019  ldr      x3, [x8]
L0020  bl       ext_00101
L0021  mov      x0, x19
L0022  ldp      x19, x30, [sp, #0x10]
L0023  mov      w1, #0x77
L0024  mov      w3, #1
L0025  mov      x2, xzr
L0026  mov      w4, wzr
L0027  mov      x5, xzr
L0028  ldp      x21, x20, [sp], #0x20
L0029  b        Entity::SendVisualEvent
L0030  bl       ext_00011

; 98037  ActorEntityEventHelper::SendPlayChargedEnergySkill(actor, skillId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x6db]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x938]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6db]
L0012  cbz      x20, L0023
L0013  ldr      x0, [x20, #0x200]
L0014  cbz      x0, L0023
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x938]
L0017  mov      w2, w19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      w1, #0x28
L0020  ldr      x3, [x8]
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        ext_00104
L0023  bl       ext_00011

; 98038  ActorEntityEventHelper::LiveAndDieTogetherStateChange(actor, buffId, oldState, newState)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0x6dc]
L0005  mov      w19, w3
L0006  mov      w20, w2
L0007  mov      w21, w1
L0008  mov      x22, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xaf8]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0x6dc]
L0015  cbz      x22, L0029
L0016  ldr      x0, [x22, #0x200]
L0017  cbz      x0, L0029
L0018  adrp     x8, ext_00001
L0019  ldr      x8, [x8, #0xaf8]
L0020  mov      w2, w21
L0021  mov      w3, w20
L0022  mov      w4, w19
L0023  ldr      x5, [x8]
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  mov      w1, #0xd
L0027  ldp      x23, x22, [sp], #0x30
L0028  b        ext_00106
L0029  bl       ext_00011
