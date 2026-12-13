; 98871  BuffFuncRandomReplaceAtkSkillAfterRemove::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x20, ext_00001
L0006  ldrb     w8, [x21, #0xd3b]
L0007  ldr      x22, [x22, #0xa70]
L0008  ldr      x20, [x20, #0xa78]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0046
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
L0023  adrp     x0, ext_00184
L0024  ldr      x0, [x0, #0xff0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00184
L0027  ldr      x0, [x0, #0xff8]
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
L0041  adrp     x0, ext_00241
L0042  ldr      x0, [x0]
L0043  bl       ext_00002
L0044  mov      w8, #1
L0045  strb     w8, [x21, #0xd3b]
L0046  ldr      x0, [x22]
L0047  bl       ext_00004
L0048  ldr      x2, [x20]
L0049  mov      w1, #3
L0050  mov      x20, x0
L0051  bl       ext_00044
L0052  ldr      x8, [x19, #0x18]
L0053  str      x20, [x19, #0x38]
L0054  cbz      x8, L0287
L0055  ldr      x22, [x8, #0x18]
L0056  cbz      x22, L0287
L0057  adrp     x20, ext_00001
L0058  ldr      x20, [x20, #0x698]
L0059  ldr      x0, [x20]
L0060  ldr      w8, [x0, #0xe0]
L0061  cbnz     w8, L0063
L0062  bl       ext_00016
L0063  ldr      w8, [x22, #0x18]
L0064  cmp      w8, #2
L0065  b.ls     L0288
L0066  adrp     x21, ext_00001
L0067  ldr      x21, [x21, #0xa58]
L0068  add      x0, x22, #0x30
L0069  mov      x1, xzr
L0070  bl       FP::AsInt
L0071  cmp      w0, #1
L0072  b.lt     L0095
L0073  mov      w1, w0
L0074  ldr      x0, [x19, #0x38]
L0075  cbz      x0, L0287
L0076  ldr      w10, [x0, #0x1c]
L0077  ldr      x8, [x0, #0x10]
L0078  ldr      x9, [x21]
L0079  add      w10, w10, #1
L0080  str      w10, [x0, #0x1c]
L0081  cbz      x8, L0287
L0082  ldrsw    x10, [x0, #0x18]
L0083  ldr      w11, [x8, #0x18]
L0084  cmp      w10, w11
L0085  b.hs     L0091
L0086  add      w9, w10, #1
L0087  add      x8, x8, x10, lsl #2
L0088  str      w9, [x0, #0x18]
L0089  str      w1, [x8, #0x20]
L0090  b        L0095
L0091  ldr      x8, [x9, #0x20]
L0092  ldr      x8, [x8, #0xc0]
L0093  ldr      x2, [x8, #0x70]
L0094  bl       ext_00037
L0095  ldr      x8, [x19, #0x18]
L0096  cbz      x8, L0287
L0097  ldr      x22, [x8, #0x18]
L0098  cbz      x22, L0287
L0099  ldr      x0, [x20]
L0100  ldr      w8, [x0, #0xe0]
L0101  cbnz     w8, L0103
L0102  bl       ext_00016
L0103  ldr      w8, [x22, #0x18]
L0104  cmp      w8, #3
L0105  b.ls     L0288
L0106  add      x0, x22, #0x38
L0107  mov      x1, xzr
L0108  bl       FP::AsInt
L0109  cmp      w0, #1
L0110  b.lt     L0133
L0111  mov      w1, w0
L0112  ldr      x0, [x19, #0x38]
L0113  cbz      x0, L0287
L0114  ldr      w10, [x0, #0x1c]
L0115  ldr      x8, [x0, #0x10]
L0116  ldr      x9, [x21]
L0117  add      w10, w10, #1
L0118  str      w10, [x0, #0x1c]
L0119  cbz      x8, L0287
L0120  ldrsw    x10, [x0, #0x18]
L0121  ldr      w11, [x8, #0x18]
L0122  cmp      w10, w11
L0123  b.hs     L0129
L0124  add      w9, w10, #1
L0125  add      x8, x8, x10, lsl #2
L0126  str      w9, [x0, #0x18]
L0127  str      w1, [x8, #0x20]
L0128  b        L0133
L0129  ldr      x8, [x9, #0x20]
L0130  ldr      x8, [x8, #0xc0]
L0131  ldr      x2, [x8, #0x70]
L0132  bl       ext_00037
L0133  ldr      x8, [x19, #0x18]
L0134  cbz      x8, L0287
L0135  ldr      x22, [x8, #0x18]
L0136  cbz      x22, L0287
L0137  ldr      x0, [x20]
L0138  ldr      w8, [x0, #0xe0]
L0139  cbnz     w8, L0141
L0140  bl       ext_00016
L0141  ldr      w8, [x22, #0x18]
L0142  cmp      w8, #4
L0143  b.ls     L0288
L0144  add      x0, x22, #0x40
L0145  mov      x1, xzr
L0146  bl       FP::AsInt
L0147  cmp      w0, #1
L0148  b.lt     L0171
L0149  mov      w1, w0
L0150  ldr      x0, [x19, #0x38]
L0151  cbz      x0, L0287
L0152  ldr      w10, [x0, #0x1c]
L0153  ldr      x8, [x0, #0x10]
L0154  ldr      x9, [x21]
L0155  add      w10, w10, #1
L0156  str      w10, [x0, #0x1c]
L0157  cbz      x8, L0287
L0158  ldrsw    x10, [x0, #0x18]
L0159  ldr      w11, [x8, #0x18]
L0160  cmp      w10, w11
L0161  b.hs     L0167
L0162  add      w9, w10, #1
L0163  add      x8, x8, x10, lsl #2
L0164  str      w9, [x0, #0x18]
L0165  str      w1, [x8, #0x20]
L0166  b        L0171
L0167  ldr      x8, [x9, #0x20]
L0168  ldr      x8, [x8, #0xc0]
L0169  ldr      x2, [x8, #0x70]
L0170  bl       ext_00037
L0171  ldr      x8, [x19, #0x18]
L0172  cbz      x8, L0287
L0173  ldr      x21, [x8, #0x18]
L0174  cbz      x21, L0287
L0175  ldr      x0, [x20]
L0176  ldr      w8, [x0, #0xe0]
L0177  cbnz     w8, L0179
L0178  bl       ext_00016
L0179  ldr      w8, [x21, #0x18]
L0180  cmp      w8, #5
L0181  b.ls     L0288
L0182  add      x0, x21, #0x48
L0183  mov      x1, xzr
L0184  bl       FP::AsInt
L0185  ldr      x9, [x19, #0x20]
L0186  cmp      w0, #0
L0187  cset     w8, gt
L0188  strb     w8, [x19, #0x58]
L0189  cbz      x9, L0287
L0190  ldr      x8, [x19, #0x10]
L0191  cbz      x8, L0287
L0192  ldr      x0, [x9, #0xa0]
L0193  cbz      x0, L0287
L0194  ldr      w1, [x8, #0x14]
L0195  mov      w2, #0x33
L0196  bl       BuffManger::RemoveOtherBuffFunc
L0197  ldr      x8, [x19, #0x18]
L0198  cbz      x8, L0287
L0199  ldr      x8, [x8, #0x18]
L0200  cbz      x8, L0287
L0201  ldr      w9, [x8, #0x18]
L0202  cbz      w9, L0288
L0203  add      x0, x8, #0x20
L0204  mov      x1, xzr
L0205  bl       FP::AsInt
L0206  ldr      x8, [x19, #0x18]
L0207  str      w0, [x19, #0x40]
L0208  cbz      x8, L0287
L0209  ldr      x8, [x8, #0x18]
L0210  cbz      x8, L0287
L0211  ldr      w9, [x8, #0x18]
L0212  cmp      w9, #1
L0213  b.ls     L0288
L0214  add      x0, x8, #0x28
L0215  mov      x1, xzr
L0216  bl       FP::AsInt
L0217  ldr      x8, [x19, #0x20]
L0218  str      w0, [x19, #0x50]
L0219  cbz      x8, L0287
L0220  adrp     x9, ext_00137
L0221  ldr      x9, [x9, #0x318]
L0222  adrp     x21, ext_00184
L0223  ldr      x20, [x8, #0x200]
L0224  ldr      x0, [x9]
L0225  ldr      x21, [x21, #0xff0]
L0226  bl       ext_00004
L0227  ldr      x2, [x21]
L0228  mov      x1, x19
L0229  mov      x3, xzr
L0230  mov      x21, x0
L0231  bl       ext_00177
L0232  cbz      x20, L0287
L0233  adrp     x8, ext_00137
L0234  ldr      x8, [x8, #0x320]
L0235  ldr      x3, [x19, #0x20]
L0236  mov      w1, #0xe
L0237  mov      x0, x20
L0238  ldr      x4, [x8]
L0239  mov      x2, x21
L0240  bl       ext_00178
L0241  ldr      x0, [x19, #0x20]
L0242  cbz      x0, L0287
L0243  adrp     x8, ext_00001
L0244  ldr      x8, [x8, #0xc38]
L0245  ldr      x1, [x8]
L0246  bl       ext_00051
L0247  str      x0, [x19, #0x48]
L0248  cbz      x0, L0282
L0249  strb     wzr, [x0, #0x31]
L0250  cbz      x0, L0282
L0251  ldrb     w8, [x19, #0x58]
L0252  cbz      w8, L0282
L0253  mov      x0, x19
L0254  mov      x1, xzr
L0255  bl       BuffBaseFunc::get_Context
L0256  cbz      x0, L0287
L0257  adrp     x8, ext_00023
L0258  ldr      x8, [x8, #0xb28]
L0259  ldr      x20, [x0, #0x58]
L0260  adrp     x21, ext_00184
L0261  ldr      x0, [x8]
L0262  ldr      x21, [x21, #0xff8]
L0263  bl       ext_00004
L0264  ldr      x2, [x21]
L0265  mov      x1, x19
L0266  mov      x3, xzr
L0267  mov      x21, x0
L0268  bl       ext_00024
L0269  cbz      x20, L0287
L0270  adrp     x8, ext_00241
L0271  ldr      x8, [x8]
L0272  mov      x0, x20
L0273  mov      x2, x21
L0274  mov      x3, xzr
L0275  ldr      x1, [x8]
L0276  bl       FTimerMgr::CreateOnceFrameTimer
L0277  str      x0, [x19, #0x60]
L0278  ldp      x19, x30, [sp, #0x20]
L0279  ldp      x21, x20, [sp, #0x10]
L0280  ldr      x22, [sp], #0x30
L0281  ret
L0282  mov      x0, x19
L0283  ldp      x19, x30, [sp, #0x20]
L0284  ldp      x21, x20, [sp, #0x10]
L0285  ldr      x22, [sp], #0x30
L0286  b        BuffFuncRandomReplaceAtkSkillAfterRemove::TryTrigger
L0287  bl       ext_00011
L0288  bl       ext_00012

; 98872  BuffFuncRandomReplaceAtkSkillAfterRemove::PlaySkill()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0035
L0003  mov      x19, x0
L0004  ldr      x0, [x8, #0x228]
L0005  cbz      x0, L0035
L0006  mov      x1, xzr
L0007  bl       SkillCaster::StopSkill
L0008  ldr      x0, [x19, #0x48]
L0009  cbz      x0, L0035
L0010  mov      x1, xzr
L0011  bl       HeroAttackCmpt::MainSkillResetAttack
L0012  mov      x0, x19
L0013  bl       BuffFuncRandomReplaceAtkSkillAfterRemove::GetRandomSkillId
L0014  ldr      x8, [x19, #0x48]
L0015  str      w0, [x19, #0x54]
L0016  cbz      x8, L0035
L0017  ldr      x9, [x8, #0x20]
L0018  cbz      x9, L0035
L0019  mov      w1, w0
L0020  mov      x0, x8
L0021  mov      x2, xzr
L0022  strb     wzr, [x9, #0xb0]
L0023  bl       HeroAttackCmpt::set_MainSkillID
L0024  ldr      x8, [x19, #0x48]
L0025  cbz      x8, L0035
L0026  ldr      w9, [x19, #0x54]
L0027  ldr      x0, [x8, #0x20]
L0028  strb     wzr, [x8, #0x30]
L0029  str      w9, [x8, #0x34]
L0030  cbz      x0, L0035
L0031  mov      w1, #1
L0032  mov      x2, xzr
L0033  ldp      x19, x30, [sp], #0x10
L0034  b        HeroSkill::SkillAttack
L0035  bl       ext_00011

; 98873  BuffFuncRandomReplaceAtkSkillAfterRemove::GetRandomSkillId()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd3c]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa80]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xa88]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xd3c]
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

; 98874  BuffFuncRandomReplaceAtkSkillAfterRemove::OnReplaceAdd(replaceType)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xd3d]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xd3d]
L0012  cbnz     w20, L0032
L0013  ldr      w8, [x19, #0x50]
L0014  cmp      w8, #1
L0015  b.ne     L0032
L0016  ldr      x8, [x19, #0x18]
L0017  cbz      x8, L0035
L0018  ldr      x20, [x8, #0x18]
L0019  cbz      x20, L0035
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0x698]
L0022  ldr      x0, [x8]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  ldr      w8, [x20, #0x18]
L0027  cbz      w8, L0036
L0028  add      x0, x20, #0x20
L0029  mov      x1, xzr
L0030  bl       FP::AsInt
L0031  str      w0, [x19, #0x40]
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldp      x21, x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011
L0036  bl       ext_00012

; 98875  BuffFuncRandomReplaceAtkSkillAfterRemove::TryTrigger()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x48]
L0002  cbz      x8, L0014
L0003  ldr      w8, [x0, #0x40]
L0004  mov      x19, x0
L0005  cmp      w8, #1
L0006  b.lt     L0014
L0007  mov      x0, x19
L0008  bl       BuffFuncRandomReplaceAtkSkillAfterRemove::GetRandomSkillId
L0009  ldr      x8, [x19, #0x48]
L0010  str      w0, [x19, #0x54]
L0011  cbz      x8, L0016
L0012  str      w0, [x8, #0x34]
L0013  strb     wzr, [x8, #0x30]
L0014  ldp      x19, x30, [sp], #0x10
L0015  ret
L0016  bl       ext_00011

; 98876  BuffFuncRandomReplaceAtkSkillAfterRemove::OnActorPlaySkill(skillId)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      w8, [x0, #0x54]
L0002  cmp      w8, w1
L0003  b.ne     L0016
L0004  ldr      x8, [x0, #0x48]
L0005  mov      x19, x0
L0006  cbz      x8, L0031
L0007  ldr      x0, [x8, #0x20]
L0008  cbz      x0, L0031
L0009  mov      x1, xzr
L0010  bl       HeroSkill::get_HaveCopyDoubleHitSKill
L0011  tbnz     w0, #0, L0016
L0012  ldr      w8, [x19, #0x40]
L0013  subs     w8, w8, #1
L0014  str      w8, [x19, #0x40]
L0015  b.eq     L0018
L0016  ldp      x19, x30, [sp], #0x10
L0017  ret
L0018  ldr      x8, [x19, #0x48]
L0019  cbz      x8, L0016
L0020  mov      w9, #1
L0021  strb     w9, [x8, #0x30]
L0022  ldr      x8, [x19, #0x10]
L0023  cbz      x8, L0016
L0024  ldr      x9, [x19, #0x20]
L0025  cbz      x9, L0031
L0026  ldr      x0, [x9, #0xa0]
L0027  cbz      x0, L0031
L0028  ldr      w1, [x8, #0x14]
L0029  ldp      x19, x30, [sp], #0x10
L0030  b        BuffManger::RmvBuff
L0031  bl       ext_00011

; 98877  BuffFuncRandomReplaceAtkSkillAfterRemove::RevertToMainSkill()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x48]
L0002  cbz      x8, L0007
L0003  mov      w9, #1
L0004  strb     w9, [x8, #0x30]
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  bl       ext_00011

; 98878  BuffFuncRandomReplaceAtkSkillAfterRemove::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd3e]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x318]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x338]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xff0]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xd3e]
L0017  ldr      x8, [x19, #0x48]
L0018  cbz      x8, L0021
L0019  mov      w9, #1
L0020  strb     w9, [x8, #0x30]
L0021  ldr      x8, [x19, #0x20]
L0022  cbz      x8, L0054
L0023  adrp     x9, ext_00137
L0024  ldr      x9, [x9, #0x318]
L0025  adrp     x21, ext_00184
L0026  ldr      x20, [x8, #0x200]
L0027  ldr      x0, [x9]
L0028  ldr      x21, [x21, #0xff0]
L0029  bl       ext_00004
L0030  ldr      x2, [x21]
L0031  mov      x1, x19
L0032  mov      x3, xzr
L0033  mov      x21, x0
L0034  bl       ext_00177
L0035  cbz      x20, L0054
L0036  adrp     x8, ext_00137
L0037  ldr      x8, [x8, #0x338]
L0038  mov      w1, #0xe
L0039  mov      x0, x20
L0040  mov      x2, x21
L0041  ldr      x3, [x8]
L0042  bl       ext_00179
L0043  mov      x0, x19
L0044  mov      x1, xzr
L0045  bl       BuffBaseFunc::get_Context
L0046  cbz      x0, L0054
L0047  ldr      x0, [x0, #0x58]
L0048  cbz      x0, L0054
L0049  add      x1, x19, #0x60
L0050  ldp      x19, x30, [sp, #0x10]
L0051  mov      x2, xzr
L0052  ldp      x21, x20, [sp], #0x20
L0053  b        FTimerMgr::DestroyTimer
L0054  bl       ext_00011

; 98879  BuffFuncRandomReplaceAtkSkillAfterRemove::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
