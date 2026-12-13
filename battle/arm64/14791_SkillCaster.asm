; 99769  SkillCaster::get_CurrSkillId()
L0000  ldr      x8, [x0, #0x28]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x14]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 99770  SkillCaster::get_RepeatTriggerMgr()
L0000  ldr      x0, [x0, #0x38]
L0001  ret

; 99771  SkillCaster::Awake()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x21, ext_00191
L0006  adrp     x24, ext_00137
L0007  adrp     x23, ext_00241
L0008  adrp     x22, ext_00137
L0009  ldrb     w8, [x20, #0xf5e]
L0010  ldr      x21, [x21, #0xba8]
L0011  ldr      x24, [x24, #0x130]
L0012  ldr      x23, [x23, #0xc38]
L0013  ldr      x22, [x22, #0x138]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x130]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x138]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0xc38]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00191
L0026  ldr      x0, [x0, #0xba8]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xf5e]
L0030  ldr      x0, [x21]
L0031  ldr      x20, [x19, #0x10]
L0032  bl       ext_00004
L0033  mov      x1, x20
L0034  mov      x2, xzr
L0035  mov      x21, x0
L0036  bl       SkillRepeatMgr::.ctor
L0037  str      x21, [x19, #0x38]
L0038  ldr      x0, [x24]
L0039  bl       ext_00004
L0040  ldr      x2, [x23]
L0041  mov      x1, x19
L0042  mov      x3, xzr
L0043  mov      x20, x0
L0044  bl       ext_00170
L0045  ldr      x3, [x22]
L0046  mov      x0, x19
L0047  mov      x2, x20
L0048  ldp      x19, x30, [sp, #0x30]
L0049  ldp      x21, x20, [sp, #0x20]
L0050  ldp      x23, x22, [sp, #0x10]
L0051  mov      w1, #0xa
L0052  ldr      x24, [sp], #0x40
L0053  b        ext_00171

; 99772  SkillCaster::OnVisualReady()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00191
L0004  ldrb     w8, [x21, #0xf5f]
L0005  ldr      x20, [x20, #0x9b8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0xc40]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0x9b8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xf5f]
L0016  ldr      x0, [x20]
L0017  adrp     x20, ext_00241
L0018  ldr      w8, [x0, #0xe0]
L0019  ldr      x20, [x20, #0xc40]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  ldr      x1, [x20]
L0023  mov      w0, #0x70
L0024  bl       ext_00258
L0025  ldr      x8, [x19, #0x38]
L0026  cbz      x8, L0040
L0027  mov      x2, x0
L0028  cbz      x0, L0040
L0029  ldr      x8, [x8, #0x20]
L0030  str      x8, [x2, #0x10]
L0031  ldr      x0, [x19, #0x10]
L0032  cbz      x0, L0040
L0033  ldp      x19, x30, [sp, #0x10]
L0034  mov      w1, #0x70
L0035  mov      w3, #1
L0036  mov      w4, wzr
L0037  mov      x5, xzr
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        Entity::SendVisualEvent
L0040  bl       ext_00011

; 99773  SkillCaster::OnActorStateChange(oldVal, newVal)
L0000  str      x30, [sp, #-0x10]!
L0001  cmp      w2, #4
L0002  b.ne     L0008
L0003  ldr      x0, [x0, #0x38]
L0004  cbz      x0, L0010
L0005  mov      x1, xzr
L0006  ldr      x30, [sp], #0x10
L0007  b        SkillRepeatMgr::TriggleKilledByOtherEvent
L0008  ldr      x30, [sp], #0x10
L0009  ret
L0010  bl       ext_00011

; 99774  SkillCaster::CheckCurPlayData(playData)
L0000  ldr      x8, [x0, #0x28]
L0001  cbz      x8, L0005
L0002  cmp      x8, x1
L0003  b.ne     L0005
L0004  str      xzr, [x0, #0x28]
L0005  ret

; 99775  SkillCaster::PlaySkill(skillId, targetActor, needSkillState, forceCaster, extraDamageRatio)
L0000  sub      sp, sp, #0xb0
L0001  stp      x28, x27, [sp, #0x50]
L0002  stp      x26, x25, [sp, #0x60]
L0003  stp      x24, x23, [sp, #0x70]
L0004  stp      x22, x21, [sp, #0x80]
L0005  stp      x20, x19, [sp, #0x90]
L0006  stp      x29, x30, [sp, #0xa0]
L0007  adrp     x23, ext_00000
L0008  adrp     x25, ext_00018
L0009  ldrb     w8, [x23, #0xf60]
L0010  ldr      x25, [x25, #0xb58]
L0011  mov      x24, x5
L0012  mov      w22, w3
L0013  mov      x21, x2
L0014  mov      w20, w1
L0015  mov      x19, x0
L0016  tbnz     w8, #0, L0061
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xc38]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00023
L0021  ldr      x0, [x0, #0x498]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00184
L0024  ldr      x0, [x0, #0x860]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0x698]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xc40]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00241
L0033  ldr      x0, [x0, #0xc48]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00241
L0036  ldr      x0, [x0, #0xc50]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00018
L0039  ldr      x0, [x0, #0xb58]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00241
L0042  ldr      x0, [x0, #0xc58]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00137
L0045  ldr      x0, [x0, #0x148]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00241
L0048  ldr      x0, [x0, #0xc60]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00241
L0051  ldr      x0, [x0, #0xc68]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00241
L0054  ldr      x0, [x0, #0xc70]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00241
L0057  ldr      x0, [x0, #0xc78]
L0058  bl       ext_00002
L0059  mov      w8, #1
L0060  strb     w8, [x23, #0xf60]
L0061  ldr      x0, [x25]
L0062  mov      w1, #1
L0063  strb     wzr, [sp, #0x4c]
L0064  strb     wzr, [sp, #0x48]
L0065  bl       ext_00007
L0066  ldr      x8, [x19, #0x10]
L0067  cbz      x8, L0414
L0068  ldr      x9, [x8]
L0069  mov      x23, x0
L0070  mov      x0, x8
L0071  ldp      x10, x1, [x9, #0x188]
L0072  blr      x10
L0073  cbz      x23, L0414
L0074  mov      x25, x0
L0075  cbz      x0, L0081
L0076  ldr      x8, [x23]
L0077  mov      x0, x25
L0078  ldr      x1, [x8, #0x40]
L0079  bl       ext_00019
L0080  cbz      x0, L0416
L0081  ldr      w8, [x23, #0x18]
L0082  cbz      w8, L0415
L0083  adrp     x28, ext_00023
L0084  ldr      x28, [x28, #0x498]
L0085  str      x25, [x23, #0x20]
L0086  adrp     x25, ext_00241
L0087  ldr      x0, [x28]
L0088  ldr      w8, [x0, #0xe0]
L0089  ldr      x25, [x25, #0xc60]
L0090  cbnz     w8, L0092
L0091  bl       ext_00016
L0092  ldr      x1, [x25]
L0093  adrp     x27, ext_00241
L0094  ldr      x27, [x27, #0xc48]
L0095  cmp      w20, #0
L0096  cset     w0, ne
L0097  mov      x2, x23
L0098  mov      x3, xzr
L0099  bl       ext_00168
L0100  mov      x0, x21
L0101  mov      x1, xzr
L0102  mov      x2, xzr
L0103  bl       ActorEntity::op_Equality
L0104  tbz      w0, #0, L0119
L0105  adrp     x8, ext_00184
L0106  ldr      x8, [x8, #0x860]
L0107  ldr      x21, [x19, #0x10]
L0108  ldr      x0, [x8]
L0109  ldr      w8, [x0, #0xe0]
L0110  cbnz     w8, L0112
L0111  bl       ext_00016
L0112  add      x2, sp, #0x4c
L0113  add      x3, sp, #0x48
L0114  mov      x0, x21
L0115  mov      w1, w20
L0116  mov      x4, xzr
L0117  bl       EntitySelectTargetHelper::FindTarget
L0118  mov      x21, x0
L0119  ldr      x0, [x27]
L0120  bl       ext_00030
L0121  cbz      x0, L0414
L0122  adrp     x26, ext_00137
L0123  ldr      x26, [x26, #0x148]
L0124  mov      w3, #1
L0125  mov      w1, wzr
L0126  mov      w2, w20
L0127  mov      x4, xzr
L0128  bl       SkillLogCtrl::SkillNeedLog
L0129  tbz      w0, #0, L0149
L0130  ldr      x0, [x27]
L0131  adrp     x25, ext_00241
L0132  ldr      x25, [x25, #0xc70]
L0133  bl       ext_00030
L0134  mov      x23, x0
L0135  ldr      x0, [x26]
L0136  add      x1, sp, #0x30
L0137  str      w20, [sp, #0x30]
L0138  bl       ext_00040
L0139  ldr      x8, [x25]
L0140  mov      x1, x0
L0141  mov      x2, xzr
L0142  mov      x0, x8
L0143  bl       ext_00041
L0144  cbz      x23, L0414
L0145  mov      x1, x0
L0146  mov      x0, x23
L0147  mov      x2, xzr
L0148  bl       SkillLogCtrl::Log
L0149  adrp     x8, ext_00001
L0150  ldr      x8, [x8, #0xc40]
L0151  ldr      x0, [x8]
L0152  bl       ext_00030
L0153  cbz      x0, L0414
L0154  mov      w1, w20
L0155  mov      x2, xzr
L0156  bl       SkillConfigMgr::GetSkillBaseConfig
L0157  cbz      x0, L0406
L0158  adrp     x29, ext_00001
L0159  ldr      x29, [x29, #0x698]
L0160  mov      x23, x0
L0161  ldr      x0, [x29]
L0162  ldr      w8, [x0, #0xe0]
L0163  cbnz     w8, L0166
L0164  bl       ext_00016
L0165  ldr      x0, [x29]
L0166  ldr      x9, [x19, #0x10]
L0167  cbz      x9, L0414
L0168  ldr      x8, [x0, #0xb8]
L0169  ldr      w10, [x9, #0xf8]
L0170  add      x9, x9, #0x100
L0171  add      x11, x8, #0x18
L0172  cmp      w10, w20
L0173  csel     x9, x9, x11, eq
L0174  ldr      w10, [x0, #0xe0]
L0175  ldr      x25, [x9]
L0176  cbnz     w10, L0180
L0177  bl       ext_00016
L0178  ldr      x8, [x29]
L0179  ldr      x8, [x8, #0xb8]
L0180  ldr      x0, [x8, #0x18]
L0181  adrp     x29, ext_00241
L0182  ldr      x29, [x29, #0xc68]
L0183  mov      x1, x24
L0184  mov      x2, xzr
L0185  bl       FP::op_Addition
L0186  mov      x1, x0
L0187  mov      x0, x25
L0188  mov      x2, xzr
L0189  bl       FP::op_Multiply
L0190  ldrb     w8, [x23, #0x24]
L0191  mov      x24, x0
L0192  cbz      w8, L0235
L0193  mov      x0, x19
L0194  mov      w1, w20
L0195  bl       SkillCaster::FindAttachPlayData
L0196  cbnz     x0, L0406
L0197  mov      x0, x19
L0198  mov      w1, w20
L0199  mov      x2, x23
L0200  bl       SkillCaster::AllocPlayData
L0201  cbz      x0, L0375
L0202  mov      x21, x0
L0203  ldr      x0, [x27]
L0204  bl       ext_00030
L0205  cbz      x0, L0414
L0206  mov      w3, #1
L0207  mov      w1, wzr
L0208  mov      w2, w20
L0209  mov      x4, xzr
L0210  bl       SkillLogCtrl::SkillNeedLog
L0211  tbz      w0, #0, L0229
L0212  ldr      x0, [x27]
L0213  bl       ext_00030
L0214  mov      x22, x0
L0215  ldr      x0, [x26]
L0216  add      x1, sp, #0x30
L0217  str      w20, [sp, #0x30]
L0218  bl       ext_00040
L0219  ldr      x8, [x29]
L0220  mov      x1, x0
L0221  mov      x2, xzr
L0222  mov      x0, x8
L0223  bl       ext_00041
L0224  cbz      x22, L0414
L0225  mov      x1, x0
L0226  mov      x0, x22
L0227  mov      x2, xzr
L0228  bl       SkillLogCtrl::Log
L0229  mov      x0, x19
L0230  mov      x1, x21
L0231  mov      x2, x23
L0232  mov      x3, x24
L0233  bl       SkillCaster::DoPlaySkill
L0234  b        L0406
L0235  ldr      x8, [x19, #0x28]
L0236  cbz      x8, L0279
L0237  adrp     x8, ext_00241
L0238  ldr      x8, [x8, #0xc58]
L0239  ldr      x0, [x8]
L0240  bl       ext_00004
L0241  mov      x1, xzr
L0242  mov      x23, x0
L0243  bl       ext_00015
L0244  cbz      x23, L0414
L0245  and      w8, w22, #1
L0246  str      w20, [x23, #0x10]
L0247  str      x21, [x23, #0x18]
L0248  strb     w8, [x23, #0x38]
L0249  ldr      x0, [x19, #0x10]
L0250  cbz      x0, L0414
L0251  add      x8, sp, #0x18
L0252  mov      x1, xzr
L0253  bl       ActorEntity::get_Forward
L0254  ldr      x8, [sp, #0x28]
L0255  ldur     q0, [sp, #0x18]
L0256  str      x8, [sp, #0x40]
L0257  str      q0, [sp, #0x30]
L0258  str      x8, [x23, #0x30]
L0259  str      q0, [x23, #0x20]
L0260  ldr      x0, [x19, #0x30]
L0261  cbz      x0, L0414
L0262  adrp     x9, ext_00241
L0263  ldr      x9, [x9, #0xc50]
L0264  ldr      w10, [x0, #0x1c]
L0265  ldr      x8, [x0, #0x10]
L0266  ldr      x9, [x9]
L0267  add      w10, w10, #1
L0268  str      w10, [x0, #0x1c]
L0269  cbz      x8, L0414
L0270  ldrsw    x10, [x0, #0x18]
L0271  ldr      w11, [x8, #0x18]
L0272  cmp      w10, w11
L0273  b.hs     L0297
L0274  add      w9, w10, #1
L0275  add      x8, x8, x10, lsl #3
L0276  str      w9, [x0, #0x18]
L0277  str      x23, [x8, #0x20]
L0278  b        L0406
L0279  ldr      x0, [x19, #0x10]
L0280  mov      w1, #4
L0281  mov      x2, xzr
L0282  mov      x3, xzr
L0283  bl       ActorEntityEventHelper::SendStateEvent
L0284  ldr      x0, [x19, #0x10]
L0285  cbz      x0, L0414
L0286  adrp     x8, ext_00001
L0287  ldr      x8, [x8, #0xc38]
L0288  ldr      x1, [x8]
L0289  bl       ext_00051
L0290  cbz      x0, L0303
L0291  mov      x1, xzr
L0292  bl       HeroAttackCmpt::get_SecondSkillID
L0293  cmp      w0, w20
L0294  b.ne     L0303
L0295  mov      w8, wzr
L0296  b        L0308
L0297  ldr      x8, [x9, #0x20]
L0298  mov      x1, x23
L0299  ldr      x8, [x8, #0xc0]
L0300  ldr      x2, [x8, #0x70]
L0301  bl       ext_00075
L0302  b        L0406
L0303  ldr      x8, [x19, #0x10]
L0304  cbz      x8, L0414
L0305  ldr      w8, [x8, #0x84]
L0306  cmp      w8, #3
L0307  cset     w8, ne
L0308  tst      w22, w8
L0309  b.ne     L0406
L0310  mov      x0, x19
L0311  mov      w1, w20
L0312  mov      x2, x23
L0313  bl       SkillCaster::AllocPlayData
L0314  cbz      x0, L0375
L0315  mov      x22, x0
L0316  mov      x0, x21
L0317  mov      x1, xzr
L0318  mov      x2, xzr
L0319  bl       ActorEntity::op_Inequality
L0320  tbz      w0, #0, L0343
L0321  mov      x0, x22
L0322  mov      x1, x21
L0323  bl       SkillPlayData::SetLockTarget
L0324  cbz      x21, L0414
L0325  add      x8, sp, #0x30
L0326  mov      x0, x21
L0327  mov      x1, xzr
L0328  bl       ActorEntity::get_Position
L0329  ldr      q0, [sp, #0x30]
L0330  ldr      x8, [sp, #0x40]
L0331  mov      w9, #1
L0332  str      q0, [sp]
L0333  str      x8, [sp, #0x10]
L0334  strb     w9, [x22, #0xa0]
L0335  ldr      q0, [sp]
L0336  str      x8, [x22, #0xb8]
L0337  stur     q0, [x22, #0xa8]
L0338  ldr      x0, [x19, #0x10]
L0339  cbz      x0, L0414
L0340  mov      x1, x21
L0341  mov      x2, xzr
L0342  bl       ActorEntity::set_Target
L0343  ldr      x0, [x27]
L0344  bl       ext_00030
L0345  cbz      x0, L0414
L0346  mov      w3, #1
L0347  mov      w1, wzr
L0348  mov      w2, w20
L0349  mov      x4, xzr
L0350  bl       SkillLogCtrl::SkillNeedLog
L0351  tbz      w0, #0, L0369
L0352  ldr      x0, [x27]
L0353  bl       ext_00030
L0354  mov      x21, x0
L0355  ldr      x0, [x26]
L0356  add      x1, sp, #0x30
L0357  str      w20, [sp, #0x30]
L0358  bl       ext_00040
L0359  ldr      x8, [x29]
L0360  mov      x1, x0
L0361  mov      x2, xzr
L0362  mov      x0, x8
L0363  bl       ext_00041
L0364  cbz      x21, L0414
L0365  mov      x1, x0
L0366  mov      x0, x21
L0367  mov      x2, xzr
L0368  bl       SkillLogCtrl::Log
L0369  mov      x0, x19
L0370  mov      x1, x23
L0371  bl       SkillCaster::SetSkillCDInfo
L0372  mov      x0, x19
L0373  mov      x1, x22
L0374  b        L0231
L0375  adrp     x8, ext_00018
L0376  ldr      x8, [x8, #0xb58]
L0377  mov      w1, #1
L0378  ldr      x0, [x8]
L0379  bl       ext_00007
L0380  mov      x19, x0
L0381  ldr      x0, [x26]
L0382  add      x1, sp, #0x30
L0383  str      w20, [sp, #0x30]
L0384  bl       ext_00040
L0385  cbz      x19, L0414
L0386  mov      x20, x0
L0387  cbz      x0, L0393
L0388  ldr      x8, [x19]
L0389  mov      x0, x20
L0390  ldr      x1, [x8, #0x40]
L0391  bl       ext_00019
L0392  cbz      x0, L0416
L0393  ldr      w8, [x19, #0x18]
L0394  cbz      w8, L0415
L0395  str      x20, [x19, #0x20]
L0396  ldr      x0, [x28]
L0397  ldr      w8, [x0, #0xe0]
L0398  cbnz     w8, L0400
L0399  bl       ext_00016
L0400  adrp     x8, ext_00241
L0401  ldr      x8, [x8, #0xc78]
L0402  mov      x1, x19
L0403  mov      x2, xzr
L0404  ldr      x0, [x8]
L0405  bl       ext_00262
L0406  ldp      x29, x30, [sp, #0xa0]
L0407  ldp      x20, x19, [sp, #0x90]
L0408  ldp      x22, x21, [sp, #0x80]
L0409  ldp      x24, x23, [sp, #0x70]
L0410  ldp      x26, x25, [sp, #0x60]
L0411  ldp      x28, x27, [sp, #0x50]
L0412  add      sp, sp, #0xb0
L0413  ret
L0414  bl       ext_00011
L0415  bl       ext_00012
L0416  bl       ext_00020
L0417  mov      x1, xzr
L0418  bl       ext_00021

; 99776  SkillCaster::FindAttachPlayData(skillId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xf61]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0xb78]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0xb80]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xf61]
L0016  ldr      x20, [x20, #0x20]
L0017  cbz      x20, L0043
L0018  ldr      w22, [x20, #0x18]
L0019  cmp      w22, #1
L0020  b.lt     L0038
L0021  adrp     x23, ext_00241
L0022  ldr      x23, [x23, #0xb80]
L0023  mov      w21, wzr
L0024  ldr      x2, [x23]
L0025  mov      x0, x20
L0026  mov      w1, w21
L0027  bl       ext_00039
L0028  cbz      x0, L0043
L0029  ldr      w8, [x0, #0x14]
L0030  cmp      w8, w19
L0031  b.ne     L0035
L0032  ldr      w8, [x0, #0x2c]
L0033  cmp      w8, #3
L0034  b.ne     L0039
L0035  add      w21, w21, #1
L0036  cmp      w22, w21
L0037  b.ne     L0024
L0038  mov      x0, xzr
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  ldp      x23, x22, [sp], #0x30
L0042  ret
L0043  bl       ext_00011

; 99777  SkillCaster::SetSkillCDInfo(skillBaseCfg)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xf62]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0xc90]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0xc98]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0xca0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xf62]
L0022  mov      x0, x20
L0023  mov      x1, xzr
L0024  str      xzr, [sp, #8]
L0025  bl       ActorEntityCmpt::get_Context
L0026  cbz      x0, L0098
L0027  cbz      x19, L0102
L0028  adrp     x8, ext_00001
L0029  ldr      x8, [x8, #0x698]
L0030  ldr      x21, [x19, #0x68]
L0031  ldr      x0, [x8]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  mov      w0, wzr
L0036  mov      x1, xzr
L0037  bl       FP::op_Implicit
L0038  mov      x1, x0
L0039  mov      x0, x21
L0040  mov      x2, xzr
L0041  bl       FP::op_GreaterThan
L0042  tbz      w0, #0, L0045
L0043  ldr      x21, [x19, #0x68]
L0044  b        L0054
L0045  ldr      x8, [x20, #0x10]
L0046  cbz      x8, L0102
L0047  ldr      x8, [x8, #0x188]
L0048  cbz      x8, L0102
L0049  ldr      x0, [x8, #0x28]
L0050  cbz      x0, L0102
L0051  mov      x1, xzr
L0052  bl       ActorAttrData::get_AtkSpeed
L0053  mov      x21, x0
L0054  ldr      x0, [x20, #0x40]
L0055  cbz      x0, L0102
L0056  adrp     x8, ext_00241
L0057  ldr      x8, [x8, #0xc98]
L0058  ldr      w1, [x19, #0x10]
L0059  add      x2, sp, #8
L0060  ldr      x3, [x8]
L0061  bl       ext_00032
L0062  tbz      w0, #0, L0075
L0063  ldr      x19, [sp, #8]
L0064  mov      x0, x20
L0065  mov      x1, xzr
L0066  bl       ActorEntityCmpt::get_Context
L0067  cbz      x0, L0102
L0068  cbz      x19, L0102
L0069  ldr      x8, [x0, #0x20]
L0070  str      x8, [x19, #0x10]
L0071  ldr      x8, [sp, #8]
L0072  cbz      x8, L0102
L0073  str      x21, [x8, #0x18]
L0074  b        L0098
L0075  adrp     x8, ext_00241
L0076  ldr      x8, [x8, #0xca0]
L0077  ldr      x0, [x8]
L0078  bl       ext_00004
L0079  mov      x1, xzr
L0080  mov      x22, x0
L0081  bl       ext_00015
L0082  mov      x0, x20
L0083  mov      x1, xzr
L0084  bl       ActorEntityCmpt::get_Context
L0085  cbz      x0, L0102
L0086  cbz      x22, L0102
L0087  ldr      x8, [x0, #0x20]
L0088  stp      x8, x21, [x22, #0x10]
L0089  str      x22, [sp, #8]
L0090  ldr      x0, [x20, #0x40]
L0091  cbz      x0, L0102
L0092  adrp     x8, ext_00241
L0093  ldr      x8, [x8, #0xc90]
L0094  ldr      w1, [x19, #0x10]
L0095  mov      x2, x22
L0096  ldr      x3, [x8]
L0097  bl       ext_00033
L0098  ldp      x19, x30, [sp, #0x20]
L0099  ldp      x21, x20, [sp, #0x10]
L0100  ldr      x22, [sp], #0x30
L0101  ret
L0102  bl       ext_00011

; 99778  SkillCaster::CancelSkill()
L0000  ldr      x1, [x0, #0x28]
L0001  cbz      x1, L0003
L0002  b        SkillCaster::ForceStopSkill
L0003  ret

; 99779  SkillCaster::ForceStopSkill(playData)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xf63]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x4b0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x4b8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xf63]
L0016  cbz      x20, L0052
L0017  ldr      w8, [x20, #0x2c]
L0018  sub      w9, w8, #1
L0019  cmp      w9, #1
L0020  b.hi     L0041
L0021  ldr      x21, [x20, #0x60]
L0022  cbz      x21, L0052
L0023  ldr      w8, [x21, #0x18]
L0024  cmp      w8, #1
L0025  b.lt     L0040
L0026  adrp     x23, ext_00241
L0027  ldr      x23, [x23, #0x4b8]
L0028  mov      w22, wzr
L0029  ldr      x2, [x23]
L0030  mov      x0, x21
L0031  mov      w1, w22
L0032  bl       ext_00039
L0033  cbz      x0, L0052
L0034  mov      x1, xzr
L0035  bl       SkillElementHandle::Stop
L0036  ldr      w8, [x21, #0x18]
L0037  add      w22, w22, #1
L0038  cmp      w22, w8
L0039  b.lt     L0029
L0040  ldr      w8, [x20, #0x2c]
L0041  cmp      w8, #3
L0042  b.eq     L0045
L0043  mov      w8, #3
L0044  str      w8, [x20, #0x2c]
L0045  ldr      x0, [x19, #0x38]
L0046  cbz      x0, L0052
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  mov      x1, xzr
L0050  ldp      x23, x22, [sp], #0x30
L0051  b        SkillRepeatMgr::OnFinishSkill
L0052  bl       ext_00011

; 99780  SkillCaster::StopSkill()
L0000  ldr      x1, [x0, #0x28]
L0001  cbz      x1, L0003
L0002  b        SkillCaster::ForceStopSkill
L0003  ret

; 99781  SkillCaster::StopAttachSkill(skillId)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       SkillCaster::FindAttachPlayData
L0003  cbz      x0, L0008
L0004  mov      x1, x0
L0005  mov      x0, x19
L0006  ldp      x19, x30, [sp], #0x10
L0007  b        SkillCaster::ForceStopSkill
L0008  ldp      x19, x30, [sp], #0x10
L0009  ret

; 99782  SkillCaster::StopAllSkill()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xf64]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0xcb0]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xb78]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xb80]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xf64]
L0018  ldr      x1, [x19, #0x28]
L0019  cbz      x1, L0022
L0020  mov      x0, x19
L0021  bl       SkillCaster::ForceStopSkill
L0022  ldr      x20, [x19, #0x20]
L0023  cbz      x20, L0060
L0024  ldr      w2, [x20, #0x18]
L0025  cmp      w2, #1
L0026  b.lt     L0044
L0027  adrp     x23, ext_00241
L0028  ldr      x23, [x23, #0xb80]
L0029  mov      w21, wzr
L0030  ldr      x2, [x23]
L0031  mov      x0, x20
L0032  mov      w1, w21
L0033  bl       ext_00039
L0034  mov      x22, x0
L0035  mov      x0, x19
L0036  mov      x1, x22
L0037  bl       SkillCaster::ForceStopSkill
L0038  mov      x1, x22
L0039  bl       SkillCaster::DoFreeSkillPlayData
L0040  ldr      w2, [x20, #0x18]
L0041  add      w21, w21, #1
L0042  cmp      w21, w2
L0043  b.lt     L0030
L0044  ldr      w8, [x20, #0x1c]
L0045  cmp      w2, #1
L0046  add      w8, w8, #1
L0047  stp      wzr, w8, [x20, #0x18]
L0048  b.lt     L0056
L0049  ldr      x0, [x20, #0x10]
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  mov      w1, wzr
L0053  mov      x3, xzr
L0054  ldp      x23, x22, [sp], #0x30
L0055  b        ext_00059
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  ldp      x23, x22, [sp], #0x30
L0059  ret
L0060  bl       ext_00011

; 99783  SkillCaster::OnDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf65]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xcc0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xf65]
L0011  mov      x0, x19
L0012  bl       SkillCaster::StopAllSkill
L0013  ldr      x0, [x19, #0x38]
L0014  cbz      x0, L0025
L0015  mov      x1, xzr
L0016  bl       SkillRepeatMgr::DestoryFromActor
L0017  ldr      x0, [x19, #0x40]
L0018  cbz      x0, L0025
L0019  adrp     x8, ext_00241
L0020  ldr      x8, [x8, #0xcc0]
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldr      x1, [x8]
L0023  ldr      x20, [sp], #0x20
L0024  b        ext_00031
L0025  bl       ext_00011

; 99784  SkillCaster::CheckWaitRunSkill()
L0000  sub      sp, sp, #0xc0
L0001  str      x24, [sp, #0x80]
L0002  stp      x23, x22, [sp, #0x90]
L0003  stp      x21, x20, [sp, #0xa0]
L0004  stp      x19, x30, [sp, #0xb0]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xf66]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0xcc8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0xcd0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0xcd8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x688]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xf66]
L0023  ldr      x8, [x19, #0x28]
L0024  cbnz     x8, L0135
L0025  ldr      x0, [x19, #0x30]
L0026  cbz      x0, L0141
L0027  ldr      w8, [x0, #0x18]
L0028  cmp      w8, #1
L0029  b.lt     L0135
L0030  adrp     x23, ext_00241
L0031  ldr      x23, [x23, #0xcd8]
L0032  mov      w1, wzr
L0033  ldr      x2, [x23]
L0034  bl       ext_00039
L0035  cbz      x0, L0141
L0036  mov      x8, x0
L0037  ldr      x0, [x19, #0x30]
L0038  cbz      x0, L0141
L0039  ldr      x2, [x23]
L0040  ldr      w20, [x8, #0x10]
L0041  mov      w1, wzr
L0042  bl       ext_00039
L0043  cbz      x0, L0141
L0044  mov      x8, x0
L0045  ldr      x0, [x19, #0x30]
L0046  cbz      x0, L0141
L0047  ldr      x2, [x23]
L0048  ldr      x21, [x8, #0x18]
L0049  mov      w1, wzr
L0050  bl       ext_00039
L0051  cbz      x0, L0141
L0052  mov      x8, x0
L0053  ldr      x0, [x19, #0x30]
L0054  cbz      x0, L0141
L0055  ldr      x2, [x23]
L0056  ldrb     w24, [x8, #0x38]
L0057  mov      w1, wzr
L0058  bl       ext_00039
L0059  cbz      x0, L0141
L0060  adrp     x22, ext_00001
L0061  ldr      x22, [x22, #0x688]
L0062  ldr      x8, [x0, #0x30]
L0063  ldr      q0, [x0, #0x20]
L0064  ldr      x0, [x22]
L0065  str      x8, [sp, #0x70]
L0066  str      q0, [sp, #0x60]
L0067  ldr      w8, [x0, #0xe0]
L0068  cbnz     w8, L0071
L0069  bl       ext_00016
L0070  ldr      x0, [x22]
L0071  ldr      x8, [x0, #0xb8]
L0072  ldr      q0, [sp, #0x60]
L0073  add      x0, sp, #0x40
L0074  add      x1, sp, #0x20
L0075  ldr      x9, [x8, #0x48]
L0076  ldur     q1, [x8, #0x38]
L0077  ldr      x8, [sp, #0x70]
L0078  mov      x2, xzr
L0079  str      q0, [sp, #0x40]
L0080  str      x9, [sp, #0x30]
L0081  str      q1, [sp, #0x20]
L0082  str      x8, [sp, #0x50]
L0083  bl       TSVector::op_Inequality
L0084  tbz      w0, #0, L0112
L0085  ldr      x0, [x19, #0x10]
L0086  cbz      x0, L0141
L0087  ldr      x8, [x0]
L0088  ldp      x9, x1, [x8, #0x1e8]
L0089  blr      x9
L0090  cmp      w0, #1
L0091  b.ne     L0112
L0092  ldr      x0, [x19, #0x30]
L0093  cbz      x0, L0141
L0094  ldr      x2, [x23]
L0095  ldr      x22, [x19, #0x10]
L0096  mov      w1, wzr
L0097  bl       ext_00039
L0098  cbz      x0, L0141
L0099  ldr      x8, [x0, #0x30]
L0100  ldr      q0, [x0, #0x20]
L0101  str      x8, [sp, #0x70]
L0102  str      q0, [sp, #0x60]
L0103  cbz      x22, L0141
L0104  ldr      q0, [sp, #0x60]
L0105  ldr      x8, [sp, #0x70]
L0106  mov      x1, sp
L0107  mov      x0, x22
L0108  mov      x2, xzr
L0109  str      q0, [sp]
L0110  str      x8, [sp, #0x10]
L0111  bl       ActorEntity::set_Forward
L0112  ldr      x0, [x19, #0x30]
L0113  cbz      x0, L0141
L0114  ldr      x2, [x23]
L0115  mov      w1, wzr
L0116  bl       ext_00039
L0117  cbz      x0, L0141
L0118  bl       SkillPlayCmdData::Clear
L0119  ldr      x0, [x19, #0x30]
L0120  cbz      x0, L0141
L0121  adrp     x8, ext_00241
L0122  ldr      x8, [x8, #0xcc8]
L0123  cmp      w24, #0
L0124  mov      w1, wzr
L0125  cset     w22, ne
L0126  ldr      x2, [x8]
L0127  bl       ext_00086
L0128  mov      x0, x19
L0129  mov      w1, w20
L0130  mov      x2, x21
L0131  mov      w3, w22
L0132  mov      w4, wzr
L0133  mov      x5, xzr
L0134  bl       SkillCaster::PlaySkill
L0135  ldp      x19, x30, [sp, #0xb0]
L0136  ldp      x21, x20, [sp, #0xa0]
L0137  ldp      x23, x22, [sp, #0x90]
L0138  ldr      x24, [sp, #0x80]
L0139  add      sp, sp, #0xc0
L0140  ret
L0141  bl       ext_00011

; 99785  SkillCaster::HaveWaitingSkillPlay()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf67]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xcd0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xf67]
L0011  ldr      x8, [x19, #0x30]
L0012  cbz      x8, L0019
L0013  ldr      w8, [x8, #0x18]
L0014  ldp      x19, x30, [sp, #0x10]
L0015  cmp      w8, #0
L0016  cset     w0, gt
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011

; 99786  SkillCaster::FixedUpdate(deltaTime)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       SkillCaster::CheckRunningSkill
L0003  mov      x0, x19
L0004  ldp      x19, x30, [sp], #0x10
L0005  b        SkillCaster::CheckWaitRunSkill

; 99787  SkillCaster::CheckRunningSkill()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xf68]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0xce0]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xb78]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xb80]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xf68]
L0018  ldr      x8, [x19, #0x28]
L0019  cbz      x8, L0025
L0020  ldr      w8, [x8, #0x2c]
L0021  cmp      w8, #1
L0022  b.eq     L0025
L0023  mov      x0, x19
L0024  bl       SkillCaster::FinishCurrSkill
L0025  ldr      x0, [x19, #0x20]
L0026  cbz      x0, L0060
L0027  ldr      w8, [x0, #0x18]
L0028  subs     w20, w8, #1
L0029  b.mi     L0061
L0030  adrp     x22, ext_00241
L0031  adrp     x23, ext_00241
L0032  ldr      x22, [x22, #0xb80]
L0033  ldr      x23, [x23, #0xce0]
L0034  ldr      x2, [x22]
L0035  mov      w1, w20
L0036  bl       ext_00039
L0037  cbz      x0, L0060
L0038  ldr      w8, [x0, #0x2c]
L0039  mov      x21, x0
L0040  cmp      w8, #3
L0041  b.ne     L0050
L0042  ldr      x0, [x19, #0x20]
L0043  cbz      x0, L0060
L0044  ldr      x2, [x23]
L0045  mov      w1, w20
L0046  bl       ext_00086
L0047  mov      x1, x21
L0048  bl       SkillCaster::DoFreeSkillPlayData
L0049  b        L0056
L0050  ldr      w8, [x21, #0x28]
L0051  cbnz     w8, L0056
L0052  mov      w2, #1
L0053  mov      x0, x19
L0054  mov      x1, x21
L0055  bl       SkillCaster::DoTriggleEvent
L0056  subs     w20, w20, #1
L0057  b.mi     L0061
L0058  ldr      x0, [x19, #0x20]
L0059  cbnz     x0, L0034
L0060  bl       ext_00011
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  ldp      x23, x22, [sp], #0x30
L0064  ret

; 99788  SkillCaster::DoFreeSkillPlayData(playData)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00241
L0004  ldrb     w8, [x20, #0xf69]
L0005  ldr      x21, [x21, #0xc88]
L0006  mov      x19, x1
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0xcb8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0xc88]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xf69]
L0016  ldr      x0, [x21]
L0017  bl       ext_00030
L0018  cbz      x0, L0026
L0019  adrp     x8, ext_00241
L0020  ldr      x8, [x8, #0xcb8]
L0021  mov      x1, x19
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldr      x2, [x8]
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        ext_00065
L0026  bl       ext_00011

; 99789  SkillCaster::GetSkillDispData(skillDispID)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00191
L0004  ldrb     w8, [x20, #0xf6a]
L0005  ldr      x21, [x21, #0x420]
L0006  mov      w19, w1
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0x420]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xf6a]
L0013  ldr      x0, [x21]
L0014  bl       ext_00030
L0015  cbz      x0, L0021
L0016  mov      w1, w19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      x2, xzr
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        SkillDispConfigMgr::GetSkillDispData
L0021  bl       ext_00011

; 99790  SkillCaster::AllocPlayData(skillId, baseCfg, skillType)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xf6b]
L0005  mov      x19, x2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0xc80]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0xc88]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xf6b]
L0017  cbz      x19, L0063
L0018  ldr      w1, [x19, #0x30]
L0019  bl       SkillCaster::GetSkillDispData
L0020  cbz      x0, L0057
L0021  adrp     x8, ext_00241
L0022  ldr      x8, [x8, #0xc88]
L0023  mov      x22, x0
L0024  ldr      x0, [x8]
L0025  bl       ext_00030
L0026  cbz      x0, L0063
L0027  adrp     x8, ext_00241
L0028  ldr      x8, [x8, #0xc80]
L0029  ldr      x1, [x8]
L0030  bl       ext_00058
L0031  mov      x23, x0
L0032  mov      x0, x21
L0033  mov      x1, xzr
L0034  bl       ActorEntityCmpt::get_Context
L0035  cbz      x0, L0063
L0036  mov      x1, xzr
L0037  bl       BattleContext::AllocNextSkillGID
L0038  cbz      x23, L0063
L0039  str      w0, [x23, #0x10]
L0040  ldr      x8, [x21, #0x10]
L0041  str      x8, [x23, #0x70]
L0042  cbz      x8, L0063
L0043  ldr      x8, [x8, #0x228]
L0044  str      w20, [x23, #0x14]
L0045  ldr      w9, [x23, #0x2c]
L0046  str      x8, [x23, #0x78]
L0047  ldr      w8, [x19, #0x30]
L0048  str      w8, [x23, #0x18]
L0049  cbz      w9, L0051
L0050  str      wzr, [x23, #0x2c]
L0051  stp      x22, x19, [x23, #0x38]
L0052  ldrb     w8, [x19, #0x24]
L0053  mov      x0, x23
L0054  str      w8, [x23, #0x28]
L0055  bl       SkillPlayData::CreateVisualObject
L0056  b        L0058
L0057  mov      x23, xzr
L0058  ldp      x19, x30, [sp, #0x20]
L0059  ldp      x21, x20, [sp, #0x10]
L0060  mov      x0, x23
L0061  ldp      x23, x22, [sp], #0x30
L0062  ret
L0063  bl       ext_00011

; 99791  SkillCaster::SetCurrPlayData(playData)
L0000  ldr      x8, [x0, #0x28]
L0001  cmp      x8, x1
L0002  b.eq     L0004
L0003  str      x1, [x0, #0x28]
L0004  ret

; 99792  SkillCaster::DoPlaySkill(playData, skillBaseConfig, damageRate)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0xf6c]
L0005  mov      x22, x3
L0006  mov      x19, x2
L0007  mov      x21, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xca8]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0xf6c]
L0015  mov      x0, x20
L0016  mov      x1, x21
L0017  mov      x2, x19
L0018  mov      x3, x22
L0019  bl       SkillCaster::InitSkillPlayData
L0020  mov      x0, x20
L0021  mov      x1, xzr
L0022  bl       ActorEntityCmpt::get_Context
L0023  cbz      x0, L0117
L0024  cbz      x21, L0117
L0025  ldr      x8, [x0, #0x20]
L0026  ldr      w9, [x21, #0x28]
L0027  str      x8, [x21, #0x48]
L0028  cbz      w9, L0033
L0029  mov      w1, #2
L0030  mov      x0, x21
L0031  bl       SkillPlayData::set_Status
L0032  b        L0054
L0033  ldr      x8, [x20, #0x28]
L0034  cmp      x8, x21
L0035  b.eq     L0037
L0036  str      x21, [x20, #0x28]
L0037  ldr      w8, [x21, #0x2c]
L0038  cmp      w8, #1
L0039  b.eq     L0042
L0040  mov      w8, #1
L0041  str      w8, [x21, #0x2c]
L0042  ldr      x0, [x20, #0x38]
L0043  cbz      x0, L0117
L0044  mov      x1, x21
L0045  mov      x2, xzr
L0046  bl       SkillRepeatMgr::TriggerPlaySkillEvent
L0047  ldr      x8, [x20, #0x10]
L0048  cbz      x8, L0117
L0049  ldr      x0, [x8, #0xa0]
L0050  cbz      x0, L0117
L0051  ldr      w1, [x21, #0x14]
L0052  mov      x2, xzr
L0053  bl       BuffManger::OnSkillCast
L0054  ldr      x0, [x20, #0x20]
L0055  cbz      x0, L0117
L0056  adrp     x9, ext_00241
L0057  ldr      x9, [x9, #0xca8]
L0058  ldr      w10, [x0, #0x1c]
L0059  ldr      x8, [x0, #0x10]
L0060  ldr      x9, [x9]
L0061  add      w10, w10, #1
L0062  str      w10, [x0, #0x1c]
L0063  cbz      x8, L0117
L0064  ldrsw    x10, [x0, #0x18]
L0065  ldr      w11, [x8, #0x18]
L0066  cmp      w10, w11
L0067  b.hs     L0073
L0068  add      w9, w10, #1
L0069  add      x8, x8, x10, lsl #3
L0070  str      w9, [x0, #0x18]
L0071  str      x21, [x8, #0x20]
L0072  b        L0078
L0073  ldr      x8, [x9, #0x20]
L0074  mov      x1, x21
L0075  ldr      x8, [x8, #0xc0]
L0076  ldr      x2, [x8, #0x70]
L0077  bl       ext_00075
L0078  ldr      w8, [x21, #0x28]
L0079  cbz      w8, L0083
L0080  mov      x1, x21
L0081  bl       SkillCaster::StartAllAttachSkillElemHandle
L0082  b        L0087
L0083  mov      w2, #1
L0084  mov      x0, x20
L0085  mov      x1, x21
L0086  bl       SkillCaster::DoTriggleEvent
L0087  ldr      x0, [x20, #0x38]
L0088  cbz      x0, L0117
L0089  ldr      x1, [x20, #0x10]
L0090  mov      x2, x21
L0091  mov      x3, xzr
L0092  bl       SkillRepeatMgr::TriggerSkillStartEvent
L0093  cbz      x19, L0113
L0094  mov      x0, x20
L0095  mov      x1, xzr
L0096  bl       ActorEntityCmpt::get_Context
L0097  cbz      x0, L0117
L0098  ldr      x0, [x0, #0x78]
L0099  cbz      x0, L0117
L0100  ldr      x8, [x0]
L0101  ldr      x1, [x20, #0x10]
L0102  ldr      w2, [x19, #0x10]
L0103  ldr      x9, [x8, #0x2c8]
L0104  ldr      x3, [x8, #0x2d0]
L0105  blr      x9
L0106  ldr      x0, [x20, #0x10]
L0107  ldr      w1, [x19, #0x10]
L0108  ldp      x19, x30, [sp, #0x20]
L0109  ldp      x21, x20, [sp, #0x10]
L0110  mov      x2, xzr
L0111  ldp      x23, x22, [sp], #0x30
L0112  b        ActorEntityEventHelper::SendPlaySkillEvent
L0113  ldp      x19, x30, [sp, #0x20]
L0114  ldp      x21, x20, [sp, #0x10]
L0115  ldp      x23, x22, [sp], #0x30
L0116  ret
L0117  bl       ext_00011

; 99793  SkillCaster::StartAllAttachSkillElemHandle(playData)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xf6d]
L0005  mov      x19, x1
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x4b0]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x4b8]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xf6d]
L0015  cbz      x19, L0040
L0016  ldr      x20, [x19, #0x60]
L0017  cbz      x20, L0040
L0018  ldr      w22, [x20, #0x18]
L0019  cmp      w22, #1
L0020  b.lt     L0036
L0021  adrp     x23, ext_00241
L0022  ldr      x23, [x23, #0x4b8]
L0023  mov      w21, wzr
L0024  ldr      x2, [x23]
L0025  mov      x0, x20
L0026  mov      w1, w21
L0027  bl       ext_00039
L0028  cbz      x0, L0040
L0029  mov      w2, #1
L0030  mov      x1, x19
L0031  mov      x3, xzr
L0032  bl       SkillElementHandle::Start
L0033  add      w21, w21, #1
L0034  cmp      w22, w21
L0035  b.ne     L0024
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldp      x23, x22, [sp], #0x30
L0039  ret
L0040  bl       ext_00011

; 99794  SkillCaster::CheckTriggleEvent(playData, triggleParam, evnetType, runTime)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xf6e]
L0006  mov      x20, x4
L0007  mov      w21, w3
L0008  mov      x22, x2
L0009  mov      x19, x1
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00018
L0018  ldr      x0, [x0, #0xb58]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0xcf0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00137
L0024  ldr      x0, [x0, #0x148]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00241
L0027  ldr      x0, [x0, #0xcf8]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x23, #0xf6e]
L0031  cbz      x22, L0113
L0032  ldr      w8, [x22, #0x10]
L0033  cmp      w8, w21
L0034  b.ne     L0107
L0035  cmp      w21, #2
L0036  b.eq     L0051
L0037  cmp      w21, #1
L0038  b.ne     L0053
L0039  adrp     x8, ext_00001
L0040  ldr      x8, [x8, #0x698]
L0041  ldr      x19, [x22, #0x18]
L0042  ldr      x0, [x8]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0046
L0045  bl       ext_00016
L0046  mov      x0, x20
L0047  mov      x1, x19
L0048  mov      x2, xzr
L0049  bl       FP::op_GreaterThanOrEqual
L0050  tbz      w0, #0, L0107
L0051  mov      w0, #1
L0052  b        L0108
L0053  adrp     x8, ext_00018
L0054  ldr      x8, [x8, #0xb58]
L0055  adrp     x22, ext_00241
L0056  mov      w1, #2
L0057  ldr      x0, [x8]
L0058  ldr      x22, [x22, #0xcf0]
L0059  bl       ext_00007
L0060  mov      x20, x0
L0061  ldr      x0, [x22]
L0062  add      x1, sp, #0xc
L0063  str      w21, [sp, #0xc]
L0064  bl       ext_00040
L0065  cbz      x20, L0113
L0066  mov      x21, x0
L0067  cbz      x0, L0073
L0068  ldr      x8, [x20]
L0069  mov      x0, x21
L0070  ldr      x1, [x8, #0x40]
L0071  bl       ext_00019
L0072  cbz      x0, L0115
L0073  ldr      w8, [x20, #0x18]
L0074  cbz      w8, L0114
L0075  str      x21, [x20, #0x20]
L0076  cbz      x19, L0113
L0077  adrp     x8, ext_00137
L0078  ldr      x8, [x8, #0x148]
L0079  ldr      w9, [x19, #0x14]
L0080  add      x1, sp, #8
L0081  ldr      x0, [x8]
L0082  str      w9, [sp, #8]
L0083  bl       ext_00040
L0084  mov      x19, x0
L0085  cbz      x0, L0091
L0086  ldr      x8, [x20]
L0087  mov      x0, x19
L0088  ldr      x1, [x8, #0x40]
L0089  bl       ext_00019
L0090  cbz      x0, L0115
L0091  ldr      w8, [x20, #0x18]
L0092  cmp      w8, #1
L0093  b.ls     L0114
L0094  adrp     x8, ext_00023
L0095  ldr      x8, [x8, #0x498]
L0096  str      x19, [x20, #0x28]
L0097  adrp     x19, ext_00241
L0098  ldr      x0, [x8]
L0099  ldr      w8, [x0, #0xe0]
L0100  ldr      x19, [x19, #0xcf8]
L0101  cbnz     w8, L0103
L0102  bl       ext_00016
L0103  ldr      x0, [x19]
L0104  mov      x1, x20
L0105  mov      x2, xzr
L0106  bl       ext_00262
L0107  mov      w0, wzr
L0108  ldp      x19, x30, [sp, #0x30]
L0109  ldp      x21, x20, [sp, #0x20]
L0110  ldp      x23, x22, [sp, #0x10]
L0111  add      sp, sp, #0x40
L0112  ret
L0113  bl       ext_00011
L0114  bl       ext_00012
L0115  bl       ext_00020
L0116  mov      x1, xzr
L0117  bl       ext_00021

; 99795  SkillCaster::TriggleEvent(playData, eventType)
L0000  b        SkillCaster::DoTriggleEvent

; 99796  SkillCaster::DoTriggleEvent(playData, eventType)
L0000  sub      sp, sp, #0x90
L0001  stp      x28, x27, [sp, #0x30]
L0002  stp      x26, x25, [sp, #0x40]
L0003  stp      x24, x23, [sp, #0x50]
L0004  stp      x22, x21, [sp, #0x60]
L0005  stp      x20, x19, [sp, #0x70]
L0006  stp      x29, x30, [sp, #0x80]
L0007  adrp     x20, ext_00000
L0008  adrp     x28, ext_00241
L0009  ldrb     w8, [x20, #0xf6f]
L0010  ldr      x28, [x28, #0xc48]
L0011  mov      w21, w2
L0012  mov      x19, x1
L0013  mov      x25, x0
L0014  tbnz     w8, #0, L0062
L0015  adrp     x0, ext_00018
L0016  ldr      x0, [x0, #0xb50]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0xc28]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0xc30]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x698]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00241
L0028  ldr      x0, [x0, #0xc48]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00241
L0031  ldr      x0, [x0, #0x4b0]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00241
L0034  ldr      x0, [x0, #0x4b8]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00137
L0037  ldr      x0, [x0, #0x480]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00241
L0040  ldr      x0, [x0, #0xd00]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00241
L0043  ldr      x0, [x0, #0xcf0]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00241
L0046  ldr      x0, [x0, #0xd08]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00241
L0049  ldr      x0, [x0, #0xd10]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00241
L0052  ldr      x0, [x0, #0xd18]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00241
L0055  ldr      x0, [x0, #0xd20]
L0056  bl       ext_00002
L0057  adrp     x0, ext_00241
L0058  ldr      x0, [x0, #0xd28]
L0059  bl       ext_00002
L0060  mov      w8, #1
L0061  strb     w8, [x20, #0xf6f]
L0062  ldr      x0, [x28]
L0063  str      xzr, [sp, #0x28]
L0064  bl       ext_00030
L0065  cbz      x19, L0429
L0066  cbz      x0, L0429
L0067  ldr      w2, [x19, #0x14]
L0068  mov      w3, #1
L0069  mov      w1, wzr
L0070  mov      x4, xzr
L0071  bl       SkillLogCtrl::SkillNeedLog
L0072  mov      w22, w0
L0073  tbz      w0, #0, L0095
L0074  ldr      x0, [x28]
L0075  adrp     x20, ext_00241
L0076  adrp     x24, ext_00241
L0077  ldr      x20, [x20, #0xcf0]
L0078  ldr      x24, [x24, #0xd20]
L0079  bl       ext_00030
L0080  mov      x23, x0
L0081  ldr      x0, [x20]
L0082  add      x1, sp, #0x24
L0083  str      w21, [sp, #0x24]
L0084  bl       ext_00040
L0085  ldr      x8, [x24]
L0086  mov      x1, x0
L0087  mov      x2, xzr
L0088  mov      x0, x8
L0089  bl       ext_00041
L0090  cbz      x23, L0429
L0091  mov      x1, x0
L0092  mov      x0, x23
L0093  mov      x2, xzr
L0094  bl       SkillLogCtrl::Log
L0095  ldr      w8, [x19, #0x2c]
L0096  sub      w8, w8, #1
L0097  cmp      w8, #1
L0098  b.hi     L0421
L0099  adrp     x20, ext_00001
L0100  ldr      x20, [x20, #0x698]
L0101  ldr      x0, [x20]
L0102  ldr      w8, [x0, #0xe0]
L0103  cbnz     w8, L0105
L0104  bl       ext_00016
L0105  mov      w0, wzr
L0106  mov      x1, xzr
L0107  bl       FP::op_Implicit
L0108  cmp      w21, #1
L0109  str      x0, [sp, #0x18]
L0110  b.ne     L0127
L0111  mov      x0, x25
L0112  mov      x1, xzr
L0113  bl       ActorEntityCmpt::get_Context
L0114  cbz      x0, L0429
L0115  ldr      x8, [x20]
L0116  ldr      x20, [x0, #0x20]
L0117  ldr      x23, [x19, #0x48]
L0118  ldr      w9, [x8, #0xe0]
L0119  cbnz     w9, L0122
L0120  mov      x0, x8
L0121  bl       ext_00016
L0122  mov      x0, x20
L0123  mov      x1, x23
L0124  mov      x2, xzr
L0125  bl       FP::op_Subtraction
L0126  str      x0, [sp, #0x18]
L0127  ldr      x24, [x19, #0x60]
L0128  str      x25, [sp, #0x10]
L0129  cbz      x24, L0429
L0130  ldr      w29, [x24, #0x18]
L0131  cmp      w29, #1
L0132  b.lt     L0380
L0133  mov      w23, wzr
L0134  mov      w25, wzr
L0135  adrp     x8, ext_00241
L0136  ldr      x8, [x8, #0x4b8]
L0137  mov      x0, x24
L0138  mov      w1, w25
L0139  ldr      x2, [x8]
L0140  bl       ext_00039
L0141  mov      x26, x0
L0142  tbz      w22, #0, L0172
L0143  ldr      x0, [x28]
L0144  bl       ext_00030
L0145  cbz      x26, L0429
L0146  mov      x27, x0
L0147  mov      x0, x26
L0148  mov      x1, xzr
L0149  bl       ext_00303
L0150  adrp     x9, ext_00241
L0151  ldr      w8, [x26, #0x14]
L0152  ldr      x9, [x9, #0xd00]
L0153  mov      x20, x0
L0154  add      x1, sp, #0x24
L0155  str      w8, [sp, #0x24]
L0156  ldr      x0, [x9]
L0157  bl       ext_00040
L0158  adrp     x8, ext_00241
L0159  ldr      x8, [x8, #0xd18]
L0160  mov      x2, x0
L0161  mov      x1, x20
L0162  mov      x3, xzr
L0163  ldr      x8, [x8]
L0164  mov      x0, x8
L0165  bl       ext_00324
L0166  cbz      x27, L0429
L0167  mov      x1, x0
L0168  mov      x0, x27
L0169  mov      x2, xzr
L0170  bl       SkillLogCtrl::Log
L0171  b        L0173
L0172  cbz      x26, L0429
L0173  ldr      w8, [x26, #0x14]
L0174  cmp      w8, #1
L0175  b.eq     L0282
L0176  cbnz     w8, L0356
L0177  ldr      x8, [x26]
L0178  mov      x0, x26
L0179  ldp      x9, x1, [x8, #0x198]
L0180  blr      x9
L0181  ldr      x4, [sp, #0x18]
L0182  mov      x1, x19
L0183  mov      x2, x0
L0184  mov      w3, w21
L0185  bl       SkillCaster::CheckTriggleEvent
L0186  tbz      w0, #0, L0355
L0187  ldr      x8, [x26]
L0188  mov      x0, x26
L0189  ldp      x9, x1, [x8, #0x1b8]
L0190  blr      x9
L0191  cbz      x0, L0329
L0192  ldr      x8, [x0, #0x30]
L0193  mov      x28, x0
L0194  cbz      x8, L0329
L0195  mov      w27, w21
L0196  adrp     x21, ext_00001
L0197  ldr      x21, [x21, #0x698]
L0198  ldr      x20, [x8, #0x10]
L0199  ldr      x0, [x21]
L0200  ldr      w9, [x0, #0xe0]
L0201  cbnz     w9, L0204
L0202  bl       ext_00016
L0203  ldr      x0, [x21]
L0204  ldr      x8, [x0, #0xb8]
L0205  mov      x0, x20
L0206  mov      x2, xzr
L0207  ldr      x1, [x8, #0x30]
L0208  bl       FP::op_GreaterThan
L0209  mov      w21, w27
L0210  tbz      w0, #0, L0329
L0211  ldr      x8, [x28, #0x30]
L0212  cbz      x8, L0429
L0213  ldr      w9, [x8, #0x18]
L0214  cbz      w9, L0329
L0215  ldr      x9, [sp, #0x10]
L0216  ldr      x0, [x9, #0x10]
L0217  cbz      x0, L0429
L0218  ldr      x27, [x8, #0x10]
L0219  mov      x1, xzr
L0220  bl       ActorEntity::get_ActorID
L0221  ldr      x8, [x28, #0x30]
L0222  cbz      x8, L0429
L0223  adrp     x9, ext_00137
L0224  ldr      x9, [x9, #0x480]
L0225  mov      w28, w0
L0226  ldr      w20, [x19, #0x14]
L0227  ldr      w2, [x8, #0x18]
L0228  ldr      x0, [x9]
L0229  ldr      w9, [x0, #0xe0]
L0230  cbnz     w9, L0234
L0231  str      w2, [sp, #8]
L0232  bl       ext_00016
L0233  ldr      w2, [sp, #8]
L0234  mov      w0, w28
L0235  mov      w1, w20
L0236  mov      x3, xzr
L0237  bl       ResBinUtil::MakeStringKey
L0238  ldr      x8, [sp, #0x10]
L0239  ldr      x8, [x8, #0x10]
L0240  cbz      x8, L0429
L0241  ldr      x20, [x8, #0x110]
L0242  cbz      x20, L0429
L0243  adrp     x8, ext_00241
L0244  ldr      x8, [x8, #0xc28]
L0245  mov      x28, x0
L0246  add      x2, sp, #0x28
L0247  mov      x0, x20
L0248  ldr      x3, [x8]
L0249  mov      x1, x28
L0250  bl       ext_00322
L0251  tbz      w0, #0, L0318
L0252  ldr      x0, [sp, #0x10]
L0253  mov      x1, xzr
L0254  bl       ActorEntityCmpt::get_Context
L0255  cbz      x0, L0429
L0256  adrp     x8, ext_00001
L0257  ldr      x8, [x8, #0x698]
L0258  ldr      x9, [x0, #0x20]
L0259  ldr      x0, [sp, #0x28]
L0260  ldr      x8, [x8]
L0261  str      x9, [sp, #8]
L0262  ldr      w9, [x8, #0xe0]
L0263  cbnz     w9, L0268
L0264  str      x0, [sp]
L0265  mov      x0, x8
L0266  bl       ext_00016
L0267  ldr      x0, [sp]
L0268  mov      x1, x27
L0269  mov      x2, xzr
L0270  bl       FP::op_Addition
L0271  mov      x1, x0
L0272  ldr      x0, [sp, #8]
L0273  mov      x2, xzr
L0274  bl       FP::op_LessThan
L0275  tbz      w0, #0, L0318
L0276  mov      x0, x26
L0277  mov      x1, xzr
L0278  bl       SkillElementHandle::Stop
L0279  adrp     x28, ext_00241
L0280  ldr      x28, [x28, #0xc48]
L0281  b        L0356
L0282  ldr      x8, [x26]
L0283  mov      x0, x26
L0284  ldp      x9, x1, [x8, #0x1a8]
L0285  blr      x9
L0286  cbz      x0, L0429
L0287  ldr      w8, [x0, #0x10]
L0288  cbz      w8, L0295
L0289  ldr      x4, [sp, #0x18]
L0290  mov      x1, x19
L0291  mov      x2, x0
L0292  mov      w3, w21
L0293  bl       SkillCaster::CheckTriggleEvent
L0294  tbz      w0, #0, L0355
L0295  tbz      w22, #0, L0314
L0296  ldr      x0, [x28]
L0297  bl       ext_00030
L0298  mov      x27, x0
L0299  mov      x0, x26
L0300  mov      x1, xzr
L0301  bl       ext_00303
L0302  adrp     x8, ext_00241
L0303  ldr      x8, [x8, #0xd10]
L0304  mov      x1, x0
L0305  mov      x2, xzr
L0306  ldr      x8, [x8]
L0307  mov      x0, x8
L0308  bl       ext_00041
L0309  cbz      x27, L0429
L0310  mov      x1, x0
L0311  mov      x0, x27
L0312  mov      x2, xzr
L0313  bl       SkillLogCtrl::Log
L0314  mov      x0, x26
L0315  mov      x1, xzr
L0316  bl       SkillElementHandle::Stop
L0317  b        L0356
L0318  ldr      x0, [sp, #0x10]
L0319  mov      x1, xzr
L0320  bl       ActorEntityCmpt::get_Context
L0321  cbz      x0, L0429
L0322  adrp     x8, ext_00241
L0323  ldr      x2, [x0, #0x20]
L0324  ldr      x8, [x8, #0xc30]
L0325  mov      x0, x20
L0326  mov      x1, x28
L0327  ldr      x3, [x8]
L0328  bl       ext_00323
L0329  adrp     x28, ext_00241
L0330  ldr      x28, [x28, #0xc48]
L0331  tbz      w22, #0, L0350
L0332  ldr      x0, [x28]
L0333  bl       ext_00030
L0334  mov      x27, x0
L0335  mov      x0, x26
L0336  mov      x1, xzr
L0337  bl       ext_00303
L0338  adrp     x8, ext_00241
L0339  ldr      x8, [x8, #0xd08]
L0340  mov      x1, x0
L0341  mov      x2, xzr
L0342  ldr      x8, [x8]
L0343  mov      x0, x8
L0344  bl       ext_00041
L0345  cbz      x27, L0429
L0346  mov      x1, x0
L0347  mov      x0, x27
L0348  mov      x2, xzr
L0349  bl       SkillLogCtrl::Log
L0350  mov      x0, x26
L0351  mov      x1, x19
L0352  mov      w2, w21
L0353  mov      x3, xzr
L0354  bl       SkillElementHandle::Start
L0355  add      w23, w23, #1
L0356  add      w25, w25, #1
L0357  cmp      w29, w25
L0358  b.ne     L0135
L0359  cmp      w23, #0
L0360  b.le     L0380
L0361  cmp      w21, #1
L0362  b.ne     L0385
L0363  ldr      w8, [x19, #0x2c]
L0364  cmp      w8, #1
L0365  b.ne     L0385
L0366  ldr      x8, [x19, #0x58]
L0367  cbz      x8, L0429
L0368  ldr      w8, [x8, #0x14]
L0369  cmp      w8, #2
L0370  b.ne     L0385
L0371  mov      w1, #2
L0372  mov      x0, x19
L0373  bl       SkillPlayData::set_Status
L0374  ldr      x0, [sp, #0x10]
L0375  mov      w2, #2
L0376  mov      x1, x19
L0377  bl       L0000
L0378  tbnz     w22, #0, L0386
L0379  b        L0421
L0380  ldr      w8, [x19, #0x2c]
L0381  cmp      w8, #3
L0382  b.eq     L0385
L0383  mov      w8, #3
L0384  str      w8, [x19, #0x2c]
L0385  tbz      w22, #0, L0421
L0386  ldr      x0, [x28]
L0387  adrp     x19, ext_00018
L0388  ldr      x19, [x19, #0xb50]
L0389  bl       ext_00030
L0390  ldr      x20, [x19]
L0391  mov      x19, x0
L0392  ldr      x8, [x20, #0x38]
L0393  cbnz     x8, L0397
L0394  mov      x0, x20
L0395  bl       ext_00068
L0396  ldr      x8, [x20, #0x38]
L0397  ldr      x0, [x8, #0x10]
L0398  ldrb     w8, [x0, #0x135]
L0399  tbnz     w8, #0, L0401
L0400  bl       ext_00069
L0401  ldr      w8, [x0, #0xe0]
L0402  cbnz     w8, L0404
L0403  bl       ext_00016
L0404  ldr      x8, [x20, #0x38]
L0405  adrp     x20, ext_00241
L0406  ldr      x0, [x8, #0x10]
L0407  ldrb     w8, [x0, #0x135]
L0408  ldr      x20, [x20, #0xd28]
L0409  tbnz     w8, #0, L0411
L0410  bl       ext_00069
L0411  ldr      x8, [x0, #0xb8]
L0412  ldr      x0, [x20]
L0413  mov      x2, xzr
L0414  ldr      x1, [x8]
L0415  bl       ext_00310
L0416  cbz      x19, L0429
L0417  mov      x1, x0
L0418  mov      x0, x19
L0419  mov      x2, xzr
L0420  bl       SkillLogCtrl::Log
L0421  ldp      x29, x30, [sp, #0x80]
L0422  ldp      x20, x19, [sp, #0x70]
L0423  ldp      x22, x21, [sp, #0x60]
L0424  ldp      x24, x23, [sp, #0x50]
L0425  ldp      x26, x25, [sp, #0x40]
L0426  ldp      x28, x27, [sp, #0x30]
L0427  add      sp, sp, #0x90
L0428  ret
L0429  bl       ext_00011

; 99797  SkillCaster::FinishCurrSkill()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x28]
L0002  mov      x19, x0
L0003  cbz      x8, L0009
L0004  ldr      x0, [x19, #0x10]
L0005  ldr      w1, [x8, #0x14]
L0006  mov      x2, xzr
L0007  bl       ActorEntityEventHelper::SendPlaySkillEndEvent
L0008  ldr      x8, [x19, #0x28]
L0009  cbz      x8, L0011
L0010  str      xzr, [x19, #0x28]
L0011  ldr      x0, [x19, #0x10]
L0012  mov      w1, #5
L0013  mov      x2, xzr
L0014  mov      x3, xzr
L0015  ldp      x19, x30, [sp], #0x10
L0016  b        ActorEntityEventHelper::SendStateEvent

; 99798  SkillCaster::InitSkillPlayData(playData, skillBaseConfig, damageRate)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0xf70]
L0005  mov      x19, x3
L0006  mov      x20, x2
L0007  mov      x21, x1
L0008  mov      x22, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xb60]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0xf70]
L0015  mov      x0, x22
L0016  mov      x1, xzr
L0017  bl       ActorEntityCmpt::get_Context
L0018  cbz      x0, L0060
L0019  ldr      x8, [x0, #0x78]
L0020  cbz      x8, L0037
L0021  adrp     x10, ext_00191
L0022  ldr      x10, [x10, #0xb60]
L0023  ldr      x9, [x8]
L0024  ldr      x8, [x10]
L0025  ldrb     w11, [x9, #0x130]
L0026  ldrb     w10, [x8, #0x130]
L0027  cmp      w11, w10
L0028  b.hs     L0032
L0029  mov      w8, wzr
L0030  cbnz     x20, L0038
L0031  b        L0060
L0032  ldr      x9, [x9, #0xc8]
L0033  add      x9, x9, x10, lsl #3
L0034  ldur     x9, [x9, #-8]
L0035  cmp      x9, x8
L0036  cset     w8, eq
L0037  cbz      x20, L0060
L0038  cmp      w8, #0
L0039  mov      w8, #0x50
L0040  mov      w9, #0x58
L0041  csel     x8, x9, x8, ne
L0042  ldr      x2, [x20, x8]
L0043  mov      x0, x22
L0044  mov      x1, x21
L0045  mov      x3, x19
L0046  bl       SkillCaster::BuildSkillElemHandle
L0047  cbz      x21, L0060
L0048  ldr      x0, [x22, #0x38]
L0049  cbz      x0, L0060
L0050  ldr      x3, [x21, #0x38]
L0051  ldp      w1, w2, [x21, #0x14]
L0052  ldr      w6, [x21, #0x10]
L0053  mov      x4, x20
L0054  mov      x5, x19
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  mov      x7, xzr
L0058  ldp      x23, x22, [sp], #0x30
L0059  b        SkillRepeatMgr::CreateRepeatSkill
L0060  bl       ext_00011

; 99799  SkillCaster::CreateSkillElemHandle(playData, dispData)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xf71]
L0007  mov      x19, x2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0064
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0xd30]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0xd38]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0xd40]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0xd48]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0xd50]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00241
L0027  ldr      x0, [x0, #0xd58]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0x4c0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00241
L0033  ldr      x0, [x0, #0xd60]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00241
L0036  ldr      x0, [x0, #0xd68]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00241
L0039  ldr      x0, [x0, #0xd70]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00241
L0042  ldr      x0, [x0, #0xd78]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00241
L0045  ldr      x0, [x0, #0xd80]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00241
L0048  ldr      x0, [x0, #0xd88]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00241
L0051  ldr      x0, [x0, #0xd90]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00241
L0054  ldr      x0, [x0, #0xd98]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00241
L0057  ldr      x0, [x0, #0xda0]
L0058  bl       ext_00002
L0059  adrp     x0, ext_00241
L0060  ldr      x0, [x0, #0xda8]
L0061  bl       ext_00002
L0062  mov      w8, #1
L0063  strb     w8, [x22, #0xf71]
L0064  cbz      x19, L0581
L0065  ldr      x8, [x19, #0x10]
L0066  cbz      x8, L0104
L0067  cbz      x20, L0581
L0068  ldr      w9, [x20, #0x28]
L0069  cbnz     w9, L0104
L0070  ldr      x9, [x8, #0x18]
L0071  cmp      w9, #1
L0072  b.lt     L0104
L0073  adrp     x25, ext_00241
L0074  ldr      x25, [x25, #0xd30]
L0075  mov      x24, xzr
L0076  and      x26, x9, #0xffffffff
L0077  ldr      w9, [x8, #0x18]
L0078  cmp      x24, x9
L0079  b.hs     L0588
L0080  add      x8, x8, x24, lsl #3
L0081  ldr      x22, [x8, #0x20]
L0082  mov      x0, x21
L0083  mov      x1, x22
L0084  bl       SkillCaster::CheckElementCondition
L0085  tbz      w0, #0, L0098
L0086  ldr      x0, [x25]
L0087  bl       ext_00004
L0088  mov      x1, x22
L0089  mov      x23, x0
L0090  bl       SkillAnimationHandle::.ctor
L0091  mov      x0, x20
L0092  mov      x1, x23
L0093  bl       SkillPlayData::AddElementHandle
L0094  cbz      x22, L0581
L0095  ldrb     w8, [x22, #0x5c]
L0096  cbnz     w8, L0098
L0097  str      x23, [x20, #0x58]
L0098  add      x24, x24, #1
L0099  cmp      x26, x24
L0100  b.eq     L0104
L0101  ldr      x8, [x19, #0x10]
L0102  cbnz     x8, L0077
L0103  b        L0581
L0104  ldr      x8, [x19, #0x18]
L0105  cbz      x8, L0134
L0106  adrp     x25, ext_00241
L0107  ldr      x25, [x25, #0xd80]
L0108  mov      x24, xzr
L0109  ldr      w9, [x8, #0x18]
L0110  cmp      x24, w9, sxtw
L0111  b.ge     L0134
L0112  cmp      x24, x9
L0113  b.hs     L0588
L0114  add      x8, x8, x24, lsl #3
L0115  ldr      x22, [x8, #0x20]
L0116  mov      x0, x21
L0117  mov      x1, x22
L0118  bl       SkillCaster::CheckElementCondition
L0119  tbz      w0, #0, L0130
L0120  ldr      x0, [x25]
L0121  bl       ext_00004
L0122  mov      x1, x22
L0123  mov      x2, xzr
L0124  mov      x23, x0
L0125  bl       SkillRuleEventHandle::.ctor
L0126  cbz      x20, L0581
L0127  mov      x0, x20
L0128  mov      x1, x23
L0129  bl       SkillPlayData::AddElementHandle
L0130  ldr      x8, [x19, #0x18]
L0131  add      x24, x24, #1
L0132  cbnz     x8, L0109
L0133  b        L0581
L0134  ldr      x8, [x19, #0x20]
L0135  cbz      x8, L0164
L0136  adrp     x25, ext_00241
L0137  ldr      x25, [x25, #0xd48]
L0138  mov      x24, xzr
L0139  ldr      w9, [x8, #0x18]
L0140  cmp      x24, w9, sxtw
L0141  b.ge     L0164
L0142  cmp      x24, x9
L0143  b.hs     L0588
L0144  add      x8, x8, x24, lsl #3
L0145  ldr      x22, [x8, #0x20]
L0146  mov      x0, x21
L0147  mov      x1, x22
L0148  bl       SkillCaster::CheckElementCondition
L0149  tbz      w0, #0, L0160
L0150  ldr      x0, [x25]
L0151  bl       ext_00004
L0152  mov      x1, x22
L0153  mov      x2, xzr
L0154  mov      x23, x0
L0155  bl       SkillChooseTargetHandle::.ctor
L0156  cbz      x20, L0581
L0157  mov      x0, x20
L0158  mov      x1, x23
L0159  bl       SkillPlayData::AddElementHandle
L0160  ldr      x8, [x19, #0x20]
L0161  add      x24, x24, #1
L0162  cbnz     x8, L0139
L0163  b        L0581
L0164  ldr      x8, [x19, #0x30]
L0165  cbz      x8, L0194
L0166  adrp     x25, ext_00241
L0167  ldr      x25, [x25, #0xd90]
L0168  mov      x24, xzr
L0169  ldr      w9, [x8, #0x18]
L0170  cmp      x24, w9, sxtw
L0171  b.ge     L0194
L0172  cmp      x24, x9
L0173  b.hs     L0588
L0174  add      x8, x8, x24, lsl #3
L0175  ldr      x22, [x8, #0x20]
L0176  mov      x0, x21
L0177  mov      x1, x22
L0178  bl       SkillCaster::CheckElementCondition
L0179  tbz      w0, #0, L0190
L0180  ldr      x0, [x25]
L0181  bl       ext_00004
L0182  mov      x1, x22
L0183  mov      x2, xzr
L0184  mov      x23, x0
L0185  bl       SkillShootPointHandle::.ctor
L0186  cbz      x20, L0581
L0187  mov      x0, x20
L0188  mov      x1, x23
L0189  bl       SkillPlayData::AddElementHandle
L0190  ldr      x8, [x19, #0x30]
L0191  add      x24, x24, #1
L0192  cbnz     x8, L0169
L0193  b        L0581
L0194  ldr      x8, [x19, #0x38]
L0195  cbz      x8, L0223
L0196  adrp     x25, ext_00241
L0197  ldr      x25, [x25, #0xd40]
L0198  mov      x24, xzr
L0199  ldr      w9, [x8, #0x18]
L0200  cmp      x24, w9, sxtw
L0201  b.ge     L0223
L0202  cmp      x24, x9
L0203  b.hs     L0588
L0204  add      x8, x8, x24, lsl #3
L0205  ldr      x22, [x8, #0x20]
L0206  mov      x0, x21
L0207  mov      x1, x22
L0208  bl       SkillCaster::CheckElementCondition
L0209  tbz      w0, #0, L0219
L0210  ldr      x0, [x25]
L0211  bl       ext_00004
L0212  mov      x1, x22
L0213  mov      x23, x0
L0214  bl       SkillBulletHandle::.ctor
L0215  cbz      x20, L0581
L0216  mov      x0, x20
L0217  mov      x1, x23
L0218  bl       SkillPlayData::AddElementHandle
L0219  ldr      x8, [x19, #0x38]
L0220  add      x24, x24, #1
L0221  cbnz     x8, L0199
L0222  b        L0581
L0223  ldr      x8, [x19, #0x40]
L0224  cbz      x8, L0253
L0225  adrp     x25, ext_00241
L0226  ldr      x25, [x25, #0xda8]
L0227  mov      x24, xzr
L0228  ldr      w9, [x8, #0x18]
L0229  cmp      x24, w9, sxtw
L0230  b.ge     L0253
L0231  cmp      x24, x9
L0232  b.hs     L0588
L0233  add      x8, x8, x24, lsl #3
L0234  ldr      x22, [x8, #0x20]
L0235  mov      x0, x21
L0236  mov      x1, x22
L0237  bl       SkillCaster::CheckElementCondition
L0238  tbz      w0, #0, L0249
L0239  ldr      x0, [x25]
L0240  bl       ext_00004
L0241  mov      x1, x22
L0242  mov      x2, xzr
L0243  mov      x23, x0
L0244  bl       SkillTranslateHandle::.ctor
L0245  cbz      x20, L0581
L0246  mov      x0, x20
L0247  mov      x1, x23
L0248  bl       SkillPlayData::AddElementHandle
L0249  ldr      x8, [x19, #0x40]
L0250  add      x24, x24, #1
L0251  cbnz     x8, L0228
L0252  b        L0581
L0253  ldr      x8, [x19, #0x48]
L0254  cbz      x8, L0282
L0255  adrp     x25, ext_00241
L0256  ldr      x25, [x25, #0xd38]
L0257  mov      x24, xzr
L0258  ldr      w9, [x8, #0x18]
L0259  cmp      x24, w9, sxtw
L0260  b.ge     L0282
L0261  cmp      x24, x9
L0262  b.hs     L0588
L0263  add      x8, x8, x24, lsl #3
L0264  ldr      x22, [x8, #0x20]
L0265  mov      x0, x21
L0266  mov      x1, x22
L0267  bl       SkillCaster::CheckElementCondition
L0268  tbz      w0, #0, L0278
L0269  ldr      x0, [x25]
L0270  bl       ext_00004
L0271  mov      x1, x22
L0272  mov      x23, x0
L0273  bl       SkillBuffHandle::.ctor
L0274  cbz      x20, L0581
L0275  mov      x0, x20
L0276  mov      x1, x23
L0277  bl       SkillPlayData::AddElementHandle
L0278  ldr      x8, [x19, #0x48]
L0279  add      x24, x24, #1
L0280  cbnz     x8, L0258
L0281  b        L0581
L0282  ldr      x8, [x19, #0x60]
L0283  cbz      x8, L0312
L0284  adrp     x25, ext_00241
L0285  ldr      x25, [x25, #0xd78]
L0286  mov      x24, xzr
L0287  ldr      w9, [x8, #0x18]
L0288  cmp      x24, w9, sxtw
L0289  b.ge     L0312
L0290  cmp      x24, x9
L0291  b.hs     L0588
L0292  add      x8, x8, x24, lsl #3
L0293  ldr      x22, [x8, #0x20]
L0294  mov      x0, x21
L0295  mov      x1, x22
L0296  bl       SkillCaster::CheckElementCondition
L0297  tbz      w0, #0, L0308
L0298  ldr      x0, [x25]
L0299  bl       ext_00004
L0300  mov      x1, x22
L0301  mov      x2, xzr
L0302  mov      x23, x0
L0303  bl       SkillRotateHandle::.ctor
L0304  cbz      x20, L0581
L0305  mov      x0, x20
L0306  mov      x1, x23
L0307  bl       SkillPlayData::AddElementHandle
L0308  ldr      x8, [x19, #0x60]
L0309  add      x24, x24, #1
L0310  cbnz     x8, L0287
L0311  b        L0581
L0312  ldr      x8, [x19, #0x68]
L0313  cbz      x8, L0342
L0314  adrp     x25, ext_00241
L0315  ldr      x25, [x25, #0xda0]
L0316  mov      x24, xzr
L0317  ldr      w9, [x8, #0x18]
L0318  cmp      x24, w9, sxtw
L0319  b.ge     L0342
L0320  cmp      x24, x9
L0321  b.hs     L0588
L0322  add      x8, x8, x24, lsl #3
L0323  ldr      x22, [x8, #0x20]
L0324  mov      x0, x21
L0325  mov      x1, x22
L0326  bl       SkillCaster::CheckElementCondition
L0327  tbz      w0, #0, L0338
L0328  ldr      x0, [x25]
L0329  bl       ext_00004
L0330  mov      x1, x22
L0331  mov      x2, xzr
L0332  mov      x23, x0
L0333  bl       SkillSummonNpcHandle::.ctor
L0334  cbz      x20, L0581
L0335  mov      x0, x20
L0336  mov      x1, x23
L0337  bl       SkillPlayData::AddElementHandle
L0338  ldr      x8, [x19, #0x68]
L0339  add      x24, x24, #1
L0340  cbnz     x8, L0317
L0341  b        L0581
L0342  ldr      x8, [x19, #0x78]
L0343  cbz      x8, L0372
L0344  adrp     x25, ext_00241
L0345  ldr      x25, [x25, #0xd68]
L0346  mov      x24, xzr
L0347  ldr      w9, [x8, #0x18]
L0348  cmp      x24, w9, sxtw
L0349  b.ge     L0372
L0350  cmp      x24, x9
L0351  b.hs     L0588
L0352  add      x8, x8, x24, lsl #3
L0353  ldr      x22, [x8, #0x20]
L0354  mov      x0, x21
L0355  mov      x1, x22
L0356  bl       SkillCaster::CheckElementCondition
L0357  tbz      w0, #0, L0368
L0358  ldr      x0, [x25]
L0359  bl       ext_00004
L0360  mov      x1, x22
L0361  mov      x2, xzr
L0362  mov      x23, x0
L0363  bl       SkillLightChainHandle::.ctor
L0364  cbz      x20, L0581
L0365  mov      x0, x20
L0366  mov      x1, x23
L0367  bl       SkillPlayData::AddElementHandle
L0368  ldr      x8, [x19, #0x78]
L0369  add      x24, x24, #1
L0370  cbnz     x8, L0347
L0371  b        L0581
L0372  ldr      x8, [x19, #0x28]
L0373  cbz      x8, L0402
L0374  adrp     x25, ext_00241
L0375  ldr      x25, [x25, #0xd58]
L0376  mov      x24, xzr
L0377  ldr      w9, [x8, #0x18]
L0378  cmp      x24, w9, sxtw
L0379  b.ge     L0402
L0380  cmp      x24, x9
L0381  b.hs     L0588
L0382  add      x8, x8, x24, lsl #3
L0383  ldr      x22, [x8, #0x20]
L0384  mov      x0, x21
L0385  mov      x1, x22
L0386  bl       SkillCaster::CheckElementCondition
L0387  tbz      w0, #0, L0398
L0388  ldr      x0, [x25]
L0389  bl       ext_00004
L0390  mov      x1, x22
L0391  mov      x2, xzr
L0392  mov      x23, x0
L0393  bl       SkillEffectHandle::.ctor
L0394  cbz      x20, L0581
L0395  mov      x0, x20
L0396  mov      x1, x23
L0397  bl       SkillPlayData::AddElementHandle
L0398  ldr      x8, [x19, #0x28]
L0399  add      x24, x24, #1
L0400  cbnz     x8, L0377
L0401  b        L0581
L0402  ldr      x8, [x19, #0x70]
L0403  cbz      x8, L0432
L0404  adrp     x25, ext_00241
L0405  ldr      x25, [x25, #0xd70]
L0406  mov      x24, xzr
L0407  ldr      w9, [x8, #0x18]
L0408  cmp      x24, w9, sxtw
L0409  b.ge     L0432
L0410  cmp      x24, x9
L0411  b.hs     L0588
L0412  add      x8, x8, x24, lsl #3
L0413  ldr      x22, [x8, #0x20]
L0414  mov      x0, x21
L0415  mov      x1, x22
L0416  bl       SkillCaster::CheckElementCondition
L0417  tbz      w0, #0, L0428
L0418  ldr      x0, [x25]
L0419  bl       ext_00004
L0420  mov      x1, x22
L0421  mov      x2, xzr
L0422  mov      x23, x0
L0423  bl       SkillLineEffectHandle::.ctor
L0424  cbz      x20, L0581
L0425  mov      x0, x20
L0426  mov      x1, x23
L0427  bl       SkillPlayData::AddElementHandle
L0428  ldr      x8, [x19, #0x70]
L0429  add      x24, x24, #1
L0430  cbnz     x8, L0407
L0431  b        L0581
L0432  ldr      x8, [x19, #0x58]
L0433  cbz      x8, L0462
L0434  adrp     x25, ext_00241
L0435  ldr      x25, [x25, #0xd98]
L0436  mov      x24, xzr
L0437  ldr      w9, [x8, #0x18]
L0438  cmp      x24, w9, sxtw
L0439  b.ge     L0462
L0440  cmp      x24, x9
L0441  b.hs     L0588
L0442  add      x8, x8, x24, lsl #3
L0443  ldr      x22, [x8, #0x20]
L0444  mov      x0, x21
L0445  mov      x1, x22
L0446  bl       SkillCaster::CheckElementCondition
L0447  tbz      w0, #0, L0458
L0448  ldr      x0, [x25]
L0449  bl       ext_00004
L0450  mov      x1, x22
L0451  mov      x2, xzr
L0452  mov      x23, x0
L0453  bl       SkillSoundHandle::.ctor
L0454  cbz      x20, L0581
L0455  mov      x0, x20
L0456  mov      x1, x23
L0457  bl       SkillPlayData::AddElementHandle
L0458  ldr      x8, [x19, #0x58]
L0459  add      x24, x24, #1
L0460  cbnz     x8, L0437
L0461  b        L0581
L0462  ldr      x8, [x19, #0xa8]
L0463  cbz      x8, L0492
L0464  adrp     x25, ext_00241
L0465  ldr      x25, [x25, #0x4c0]
L0466  mov      x24, xzr
L0467  ldr      w9, [x8, #0x18]
L0468  cmp      x24, w9, sxtw
L0469  b.ge     L0492
L0470  cmp      x24, x9
L0471  b.hs     L0588
L0472  add      x8, x8, x24, lsl #3
L0473  ldr      x22, [x8, #0x20]
L0474  mov      x0, x21
L0475  mov      x1, x22
L0476  bl       SkillCaster::CheckElementCondition
L0477  tbz      w0, #0, L0488
L0478  ldr      x0, [x25]
L0479  bl       ext_00004
L0480  mov      x1, x22
L0481  mov      x2, xzr
L0482  mov      x23, x0
L0483  bl       SkillEnergyStorageHandle::.ctor
L0484  cbz      x20, L0581
L0485  mov      x0, x20
L0486  mov      x1, x23
L0487  bl       SkillPlayData::AddElementHandle
L0488  ldr      x8, [x19, #0xa8]
L0489  add      x24, x24, #1
L0490  cbnz     x8, L0467
L0491  b        L0581
L0492  ldr      x8, [x19, #0x80]
L0493  cbz      x8, L0522
L0494  adrp     x25, ext_00241
L0495  ldr      x25, [x25, #0xd50]
L0496  mov      x24, xzr
L0497  ldr      w9, [x8, #0x18]
L0498  cmp      x24, w9, sxtw
L0499  b.ge     L0522
L0500  cmp      x24, x9
L0501  b.hs     L0588
L0502  add      x8, x8, x24, lsl #3
L0503  ldr      x22, [x8, #0x20]
L0504  mov      x0, x21
L0505  mov      x1, x22
L0506  bl       SkillCaster::CheckElementCondition
L0507  tbz      w0, #0, L0518
L0508  ldr      x0, [x25]
L0509  bl       ext_00004
L0510  mov      x1, x22
L0511  mov      x2, xzr
L0512  mov      x23, x0
L0513  bl       SkillClearHandle::.ctor
L0514  cbz      x20, L0581
L0515  mov      x0, x20
L0516  mov      x1, x23
L0517  bl       SkillPlayData::AddElementHandle
L0518  ldr      x8, [x19, #0x80]
L0519  add      x24, x24, #1
L0520  cbnz     x8, L0497
L0521  b        L0581
L0522  ldr      x8, [x19, #0x50]
L0523  cbz      x8, L0552
L0524  adrp     x25, ext_00241
L0525  ldr      x25, [x25, #0xd88]
L0526  mov      x24, xzr
L0527  ldr      w9, [x8, #0x18]
L0528  cmp      x24, w9, sxtw
L0529  b.ge     L0552
L0530  cmp      x24, x9
L0531  b.hs     L0588
L0532  add      x8, x8, x24, lsl #3
L0533  ldr      x22, [x8, #0x20]
L0534  mov      x0, x21
L0535  mov      x1, x22
L0536  bl       SkillCaster::CheckElementCondition
L0537  tbz      w0, #0, L0548
L0538  ldr      x0, [x25]
L0539  bl       ext_00004
L0540  mov      x1, x22
L0541  mov      x2, xzr
L0542  mov      x23, x0
L0543  bl       SkillShakeCameraHandle::.ctor
L0544  cbz      x20, L0581
L0545  mov      x0, x20
L0546  mov      x1, x23
L0547  bl       SkillPlayData::AddElementHandle
L0548  ldr      x8, [x19, #0x50]
L0549  add      x24, x24, #1
L0550  cbnz     x8, L0527
L0551  b        L0581
L0552  ldr      x8, [x19, #0xb0]
L0553  cbz      x8, L0582
L0554  adrp     x25, ext_00241
L0555  ldr      x25, [x25, #0xd60]
L0556  mov      x24, xzr
L0557  ldr      w9, [x8, #0x18]
L0558  cmp      x24, w9, sxtw
L0559  b.ge     L0582
L0560  cmp      x24, x9
L0561  b.hs     L0588
L0562  add      x8, x8, x24, lsl #3
L0563  ldr      x22, [x8, #0x20]
L0564  mov      x0, x21
L0565  mov      x1, x22
L0566  bl       SkillCaster::CheckElementCondition
L0567  tbz      w0, #0, L0578
L0568  ldr      x0, [x25]
L0569  bl       ext_00004
L0570  mov      x1, x22
L0571  mov      x2, xzr
L0572  mov      x23, x0
L0573  bl       SkillFocusLaserHandle::.ctor
L0574  cbz      x20, L0581
L0575  mov      x0, x20
L0576  mov      x1, x23
L0577  bl       SkillPlayData::AddElementHandle
L0578  ldr      x8, [x19, #0xb0]
L0579  add      x24, x24, #1
L0580  cbnz     x8, L0557
L0581  bl       ext_00011
L0582  ldp      x19, x30, [sp, #0x40]
L0583  ldp      x21, x20, [sp, #0x30]
L0584  ldp      x23, x22, [sp, #0x20]
L0585  ldp      x25, x24, [sp, #0x10]
L0586  ldr      x26, [sp], #0x50
L0587  ret
L0588  bl       ext_00012

; 99800  SkillCaster::BuildSkillElemHandle(playData, damageAttr, damageRate)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xf72]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      x21, x1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x4b0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x4b8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0xf72]
L0019  cbz      x21, L0052
L0020  ldr      x2, [x21, #0x38]
L0021  cbz      x2, L0047
L0022  mov      x0, x22
L0023  mov      x1, x21
L0024  bl       SkillCaster::CreateSkillElemHandle
L0025  ldr      x22, [x21, #0x60]
L0026  cbz      x22, L0052
L0027  ldr      w8, [x22, #0x18]
L0028  cmp      w8, #1
L0029  b.lt     L0047
L0030  adrp     x24, ext_00241
L0031  ldr      x24, [x24, #0x4b8]
L0032  mov      w23, wzr
L0033  ldr      x2, [x24]
L0034  mov      x0, x22
L0035  mov      w1, w23
L0036  bl       ext_00039
L0037  cbz      x0, L0052
L0038  mov      x1, x21
L0039  mov      x2, x20
L0040  mov      x3, x19
L0041  mov      x4, xzr
L0042  bl       SkillElementHandle::Init
L0043  ldr      w8, [x22, #0x18]
L0044  add      w23, w23, #1
L0045  cmp      w23, w8
L0046  b.lt     L0033
L0047  ldp      x19, x30, [sp, #0x30]
L0048  ldp      x21, x20, [sp, #0x20]
L0049  ldp      x23, x22, [sp, #0x10]
L0050  ldr      x24, [sp], #0x40
L0051  ret
L0052  bl       ext_00011

; 99801  SkillCaster::CheckElementCondition(skillElemData)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0039
L0003  ldrb     w8, [x1, #0x10]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  cbz      w8, L0015
L0007  ldr      x8, [x20, #0x10]
L0008  cbz      x8, L0039
L0009  ldr      x0, [x19, #0x18]
L0010  cbz      x0, L0039
L0011  ldr      w1, [x8, #0x1f8]
L0012  mov      x2, xzr
L0013  bl       SkillDispSwitchParam::CheckSwitchEnough
L0014  tbz      w0, #0, L0031
L0015  ldr      x21, [x19, #0x30]
L0016  cbz      x21, L0039
L0017  ldrb     w8, [x21, #0x1c]
L0018  cbz      w8, L0033
L0019  ldr      w1, [x21, #0x20]
L0020  cmp      w1, #1
L0021  b.lt     L0033
L0022  ldr      x8, [x20, #0x10]
L0023  cbz      x8, L0039
L0024  ldr      x0, [x8, #0xa0]
L0025  cbz      x0, L0039
L0026  mov      x2, xzr
L0027  bl       BuffManger::GetBuffStackCount
L0028  ldr      w8, [x21, #0x24]
L0029  cmp      w0, w8
L0030  b.ge     L0033
L0031  mov      w0, wzr
L0032  b        L0036
L0033  ldr      w8, [x19, #0x28]
L0034  cmp      w8, #0
L0035  cset     w0, eq
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  ret
L0039  bl       ext_00011

; 99802  SkillCaster::.ctor()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_00000
L0006  adrp     x26, ext_00241
L0007  adrp     x20, ext_00241
L0008  adrp     x24, ext_00241
L0009  adrp     x23, ext_00241
L0010  adrp     x22, ext_00241
L0011  adrp     x21, ext_00241
L0012  ldr      x26, [x26, #0xdd8]
L0013  ldrb     w8, [x25, #0xf73]
L0014  ldr      x20, [x20, #0xde0]
L0015  ldr      x24, [x24, #0xde8]
L0016  ldr      x23, [x23, #0xdf0]
L0017  ldr      x22, [x22, #0xdf8]
L0018  ldr      x21, [x21, #0xe00]
L0019  mov      x19, x0
L0020  tbnz     w8, #0, L0041
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0xe00]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00241
L0025  ldr      x0, [x0, #0xdf8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00241
L0028  ldr      x0, [x0, #0xdf0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00241
L0031  ldr      x0, [x0, #0xde0]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00241
L0034  ldr      x0, [x0, #0xdd8]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00241
L0037  ldr      x0, [x0, #0xde8]
L0038  bl       ext_00002
L0039  mov      w8, #1
L0040  strb     w8, [x25, #0xf73]
L0041  ldr      x0, [x26]
L0042  bl       ext_00004
L0043  ldr      x1, [x20]
L0044  mov      x20, x0
L0045  bl       ext_00055
L0046  str      x20, [x19, #0x20]
L0047  ldr      x0, [x24]
L0048  bl       ext_00004
L0049  ldr      x1, [x23]
L0050  mov      x20, x0
L0051  bl       ext_00055
L0052  str      x20, [x19, #0x30]
L0053  ldr      x0, [x22]
L0054  bl       ext_00004
L0055  ldr      x1, [x21]
L0056  mov      x20, x0
L0057  bl       ext_00027
L0058  str      x20, [x19, #0x40]
L0059  mov      x0, x19
L0060  ldp      x19, x30, [sp, #0x40]
L0061  ldp      x21, x20, [sp, #0x30]
L0062  ldp      x23, x22, [sp, #0x20]
L0063  ldp      x25, x24, [sp, #0x10]
L0064  mov      x1, xzr
L0065  ldr      x26, [sp], #0x50
L0066  b        ActorEntityCmpt::.ctor
