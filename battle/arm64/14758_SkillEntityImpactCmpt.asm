; 99505  SkillEntityImpactCmpt::Awake()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00184
L0006  adrp     x20, ext_00241
L0007  adrp     x22, ext_00241
L0008  adrp     x21, ext_00241
L0009  ldrb     w8, [x23, #0xebb]
L0010  ldr      x24, [x24, #0xb08]
L0011  ldr      x20, [x20, #0x838]
L0012  ldr      x22, [x22, #0x840]
L0013  ldr      x21, [x21, #0x848]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xb08]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x840]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0x838]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00241
L0026  ldr      x0, [x0, #0x848]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0xebb]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x2, [x20]
L0033  mov      x1, x19
L0034  mov      x3, xzr
L0035  mov      x20, x0
L0036  bl       ext_00214
L0037  ldr      x3, [x22]
L0038  mov      w1, #0x12
L0039  mov      x0, x19
L0040  mov      x2, x20
L0041  bl       ext_00295
L0042  ldr      x0, [x21]
L0043  ldr      x20, [x19, #0x10]
L0044  bl       ext_00004
L0045  mov      x1, x20
L0046  mov      x21, x0
L0047  bl       SkillImpactEffectHandle::.ctor
L0048  str      x21, [x19, #0x28]
L0049  ldp      x19, x30, [sp, #0x30]
L0050  ldp      x21, x20, [sp, #0x20]
L0051  ldp      x23, x22, [sp, #0x10]
L0052  ldr      x24, [sp], #0x40
L0053  ret

; 99506  SkillEntityImpactCmpt::OnVisualReady()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00191
L0004  ldrb     w8, [x21, #0xebc]
L0005  ldr      x20, [x20, #0x9b8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x850]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0x9b8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xebc]
L0016  ldr      x0, [x20]
L0017  adrp     x20, ext_00241
L0018  ldr      w8, [x0, #0xe0]
L0019  ldr      x20, [x20, #0x850]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  ldr      x1, [x20]
L0023  mov      w0, #0x6c
L0024  bl       ext_00258
L0025  cbz      x0, L0038
L0026  ldr      x8, [x19, #0x20]
L0027  mov      x2, x0
L0028  str      x8, [x0, #0x10]
L0029  ldr      x0, [x19, #0x10]
L0030  cbz      x0, L0038
L0031  ldp      x19, x30, [sp, #0x10]
L0032  mov      w1, #0x6c
L0033  mov      w4, #1
L0034  mov      w3, wzr
L0035  mov      x5, xzr
L0036  ldp      x21, x20, [sp], #0x20
L0037  b        Entity::SendVisualEvent
L0038  bl       ext_00011

; 99507  SkillEntityImpactCmpt::OnSkillImpact(caster, damage, impactData, source)
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x24, ext_00000
L0007  ldrb     w8, [x24, #0xebd]
L0008  mov      x23, x4
L0009  mov      x22, x3
L0010  mov      x21, x2
L0011  mov      x20, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0034
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x858]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0xca8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00184
L0024  ldr      x0, [x0, #0x9a8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00184
L0027  ldr      x0, [x0, #0x9b0]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00184
L0030  ldr      x0, [x0, #0x9b8]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x24, #0xebd]
L0034  adrp     x27, ext_00001
L0035  ldr      x27, [x27, #0xa50]
L0036  mov      x0, x20
L0037  mov      x1, xzr
L0038  bl       ActorEntityHelper::IsDied
L0039  tbnz     w0, #0, L0080
L0040  cbz      x21, L0465
L0041  ldr      w8, [x21, #0x8c]
L0042  cmp      w8, #4
L0043  b.eq     L0080
L0044  ldr      x0, [x27]
L0045  ldp      x25, x24, [x21, #0x10]
L0046  ldr      w8, [x0, #0xe0]
L0047  cbnz     w8, L0049
L0048  bl       ext_00016
L0049  mov      w0, wzr
L0050  mov      x1, xzr
L0051  bl       Int128::op_Implicit
L0052  mov      x2, x0
L0053  mov      x3, x1
L0054  mov      x0, x25
L0055  mov      x1, x24
L0056  mov      x4, xzr
L0057  bl       Int128::op_GreaterThan
L0058  tbz      w0, #0, L0080
L0059  cbz      x20, L0465
L0060  ldr      x1, [x19, #0x10]
L0061  mov      x0, x20
L0062  mov      x2, xzr
L0063  bl       ActorEntity::RecordAttackedTarget
L0064  ldr      x0, [x20, #0x200]
L0065  cbz      x0, L0465
L0066  adrp     x24, ext_00241
L0067  ldr      x24, [x24, #0x858]
L0068  ldr      x2, [x19, #0x10]
L0069  mov      w1, #0x16
L0070  mov      x3, x21
L0071  ldr      x4, [x24]
L0072  bl       ext_00296
L0073  ldr      x0, [x20, #0x200]
L0074  cbz      x0, L0465
L0075  ldr      x2, [x19, #0x10]
L0076  ldr      x4, [x24]
L0077  mov      w1, #0x17
L0078  mov      x3, x21
L0079  bl       ext_00296
L0080  ldr      x24, [x19, #0x10]
L0081  mov      x1, xzr
L0082  mov      x0, x24
L0083  bl       ActorEntityHelper::IsDied
L0084  tbz      w0, #0, L0092
L0085  ldp      x19, x30, [sp, #0x50]
L0086  ldp      x21, x20, [sp, #0x40]
L0087  ldp      x23, x22, [sp, #0x30]
L0088  ldp      x25, x24, [sp, #0x20]
L0089  ldp      x27, x26, [sp, #0x10]
L0090  add      sp, sp, #0x60
L0091  ret
L0092  mov      x0, x24
L0093  mov      x1, xzr
L0094  mov      x2, xzr
L0095  bl       ActorEntity::op_Inequality
L0096  tbz      w0, #0, L0118
L0097  cbz      x24, L0465
L0098  ldr      x0, [x24, #0x188]
L0099  cbz      x0, L0465
L0100  mov      x1, xzr
L0101  bl       ActorData::get_RealHp
L0102  mov      x25, x0
L0103  ldr      x0, [x27]
L0104  mov      x26, x1
L0105  ldr      w8, [x0, #0xe0]
L0106  cbnz     w8, L0108
L0107  bl       ext_00016
L0108  mov      w0, wzr
L0109  mov      x1, xzr
L0110  bl       Int128::op_Implicit
L0111  mov      x2, x0
L0112  mov      x3, x1
L0113  mov      x0, x25
L0114  mov      x1, x26
L0115  mov      x4, xzr
L0116  bl       Int128::op_LessThanOrEqual
L0117  tbnz     w0, #0, L0085
L0118  mov      x0, x19
L0119  mov      x1, xzr
L0120  bl       ActorEntityCmpt::get_Context
L0121  cbz      x0, L0465
L0122  ldrb     w8, [x0, #0xa8]
L0123  cbz      w8, L0140
L0124  cbz      x21, L0465
L0125  ldr      x0, [x27]
L0126  ldp      x26, x25, [x21, #0x10]
L0127  ldr      w8, [x0, #0xe0]
L0128  cbnz     w8, L0130
L0129  bl       ext_00016
L0130  mov      w0, wzr
L0131  mov      x1, xzr
L0132  bl       Int128::op_Implicit
L0133  mov      x2, x0
L0134  mov      x3, x1
L0135  mov      x0, x26
L0136  mov      x1, x25
L0137  mov      x4, xzr
L0138  bl       Int128::op_GreaterThan
L0139  tbnz     w0, #0, L0085
L0140  ldr      x0, [x19, #0x10]
L0141  cbz      x0, L0465
L0142  mov      x1, xzr
L0143  bl       ActorEntity::get_IsInvincible
L0144  tbz      w0, #0, L0172
L0145  cbz      x21, L0465
L0146  ldr      x0, [x27]
L0147  ldp      x26, x25, [x21, #0x10]
L0148  ldr      w8, [x0, #0xe0]
L0149  cbnz     w8, L0151
L0150  bl       ext_00016
L0151  mov      w0, wzr
L0152  mov      x1, xzr
L0153  bl       Int128::op_Implicit
L0154  mov      x2, x0
L0155  mov      x3, x1
L0156  mov      x0, x26
L0157  mov      x1, x25
L0158  mov      x4, xzr
L0159  bl       Int128::op_GreaterThan
L0160  tbz      w0, #0, L0173
L0161  ldr      x0, [x27]
L0162  ldr      w8, [x0, #0xe0]
L0163  cbnz     w8, L0165
L0164  bl       ext_00016
L0165  mov      w0, wzr
L0166  mov      x1, xzr
L0167  bl       Int128::op_Implicit
L0168  mov      w8, #1
L0169  stp      x0, x1, [x21, #0x10]
L0170  str      w8, [x21, #0xa8]
L0171  b        L0173
L0172  cbz      x21, L0465
L0173  ldr      x0, [x27]
L0174  ldp      x26, x25, [x21, #0x68]
L0175  ldr      w8, [x0, #0xe0]
L0176  cbnz     w8, L0178
L0177  bl       ext_00016
L0178  mov      w0, wzr
L0179  mov      x1, xzr
L0180  bl       Int128::op_Implicit
L0181  mov      x2, x0
L0182  mov      x3, x1
L0183  mov      x0, x26
L0184  mov      x1, x25
L0185  mov      x4, xzr
L0186  bl       Int128::op_Inequality
L0187  tbz      w0, #0, L0193
L0188  mov      x0, x19
L0189  mov      x1, x20
L0190  mov      x2, x21
L0191  bl       SkillEntityImpactCmpt::ProcessShield
L0192  b        L0199
L0193  mov      x0, x19
L0194  mov      x1, x20
L0195  mov      x2, x21
L0196  mov      x3, x22
L0197  mov      x4, x23
L0198  bl       SkillEntityImpactCmpt::ProcessDamage
L0199  ldr      x0, [x19, #0x28]
L0200  cbz      x0, L0465
L0201  mov      x1, x20
L0202  mov      x2, x21
L0203  mov      x3, x22
L0204  mov      x4, x23
L0205  bl       SkillImpactEffectHandle::ProcessImpactEffect
L0206  ldr      x8, [x19, #0x10]
L0207  cbz      x8, L0465
L0208  ldrb     w8, [x8, #0x82]
L0209  cbz      w8, L0085
L0210  ldr      x8, [x19, #0x20]
L0211  cbz      x8, L0465
L0212  ldr      x25, [x8, #0x10]
L0213  cbz      x25, L0233
L0214  mov      x0, x20
L0215  mov      x1, xzr
L0216  mov      x2, xzr
L0217  bl       ActorEntity::op_Inequality
L0218  tbz      w0, #0, L0225
L0219  cbz      x20, L0343
L0220  mov      x0, x20
L0221  mov      x1, xzr
L0222  bl       ActorEntity::get_ActorID
L0223  mov      w1, w0
L0224  b        L0226
L0225  mov      w1, wzr
L0226  ldr      x0, [x25, #0x40]
L0227  ldr      x8, [x25, #0x18]
L0228  ldr      x5, [x25, #0x28]
L0229  mov      x2, x21
L0230  mov      x3, x22
L0231  mov      x4, x23
L0232  blr      x8
L0233  adrp     x25, ext_00184
L0234  ldrb     w8, [x21, #0x27]
L0235  ldr      x25, [x25, #0xca8]
L0236  cbz      w8, L0295
L0237  mov      x0, x20
L0238  mov      x1, xzr
L0239  mov      x2, xzr
L0240  bl       ActorEntity::op_Inequality
L0241  tbz      w0, #0, L0284
L0242  mov      x0, x24
L0243  mov      x1, xzr
L0244  bl       ActorEntityHelper::IsMonsterActor
L0245  tbz      w0, #0, L0258
L0246  cbz      x24, L0465
L0247  ldrb     w8, [x24, #0x161]
L0248  cbnz     w8, L0258
L0249  ldrb     w8, [x24, #0x81]
L0250  cbnz     w8, L0258
L0251  cbz      x20, L0465
L0252  ldr      x8, [x20, #0x90]
L0253  cbz      x8, L0258
L0254  ldr      x0, [x8, #0xc8]
L0255  cbz      x0, L0465
L0256  mov      x1, xzr
L0257  bl       TaskEventData::AddKillEntityNum
L0258  mov      x0, x24
L0259  mov      x1, xzr
L0260  bl       ActorEntityHelper::IsBossMonsterActor
L0261  tbz      w0, #0, L0270
L0262  cbz      x20, L0465
L0263  ldr      x8, [x20, #0x90]
L0264  cbz      x8, L0271
L0265  ldr      x0, [x8, #0xc8]
L0266  cbz      x0, L0465
L0267  mov      x1, xzr
L0268  bl       TaskEventData::AddKillBossNum
L0269  b        L0271
L0270  cbz      x20, L0465
L0271  ldr      x0, [x20, #0x200]
L0272  cbz      x0, L0465
L0273  ldr      x3, [x25]
L0274  mov      w1, #0x1a
L0275  mov      x2, x24
L0276  bl       ext_00097
L0277  cbz      x24, L0465
L0278  ldr      x0, [x24, #0x200]
L0279  cbz      x0, L0465
L0280  ldr      x3, [x25]
L0281  mov      w1, #0x1b
L0282  mov      x2, x20
L0283  bl       ext_00097
L0284  cbz      x23, L0292
L0285  ldr      w3, [x23, #0x10]
L0286  cbz      w3, L0292
L0287  cbz      x22, L0465
L0288  ldr      w4, [x22, #0x34]
L0289  mov      x1, x20
L0290  mov      x2, x24
L0291  bl       SkillEntityImpactCmpt::SendKillEventToCaster
L0292  mov      x0, x19
L0293  mov      x1, x24
L0294  bl       SkillEntityImpactCmpt::SendEnemyDieEventToAttackers
L0295  ldr      w8, [x21, #0x8c]
L0296  cmp      w8, #4
L0297  b.eq     L0085
L0298  cbz      x20, L0308
L0299  adrp     x8, ext_00184
L0300  ldr      x8, [x8, #0x9b0]
L0301  ldr      w1, [x20, #0x58]
L0302  mov      x0, sp
L0303  str      xzr, [sp]
L0304  ldr      x2, [x8]
L0305  bl       ext_00192
L0306  ldr      x8, [sp]
L0307  b        L0309
L0308  mov      x8, xzr
L0309  ldr      x9, [x19, #0x10]
L0310  cbz      x9, L0465
L0311  tst      w8, #0xff
L0312  b.eq     L0317
L0313  ldr      w10, [x9, #0x58]
L0314  lsr      x8, x8, #0x20
L0315  cmp      w10, w8
L0316  b.eq     L0085
L0317  ldr      x0, [x9, #0x200]
L0318  cbz      x0, L0465
L0319  ldr      x3, [x25]
L0320  mov      w1, #0x18
L0321  mov      x2, x20
L0322  bl       ext_00097
L0323  ldr      x8, [x19, #0x10]
L0324  cbz      x8, L0465
L0325  ldr      x0, [x8, #0x200]
L0326  cbz      x0, L0465
L0327  ldr      x3, [x25]
L0328  mov      w1, #0x19
L0329  mov      x2, x20
L0330  bl       ext_00097
L0331  mov      x0, x19
L0332  mov      x1, xzr
L0333  bl       ActorEntityCmpt::get_Context
L0334  cbz      x0, L0465
L0335  ldr      x8, [x0, #0x78]
L0336  cbz      x8, L0465
L0337  ldr      x0, [x8, #0x58]
L0338  cbz      x0, L0465
L0339  ldr      x1, [x19, #0x10]
L0340  mov      x2, xzr
L0341  bl       BattleGlobalEvent::TriggerBeAttackEvent
L0342  b        L0085
L0343  bl       ext_00011
L0344  b        L0347
L0345  b        L0347
L0346  b        L0347
L0347  mov      x25, x0
L0348  cmp      w1, #1
L0349  b.ne     L0480
L0350  mov      x0, x25
L0351  bl       ext_00129
L0352  mov      x25, x0
L0353  adrp     x0, ext_00018
L0354  ldr      x0, [x0, #0xe00]
L0355  bl       ext_00025
L0356  ldr      x8, [x25]
L0357  ldr      x1, [x8]
L0358  bl       ext_00261
L0359  tbz      w0, #0, L0470
L0360  ldr      x25, [x25]
L0361  bl       ext_00130
L0362  cbz      x23, L0465
L0363  ldr      w8, [x23, #0x10]
L0364  adrp     x0, ext_00137
L0365  str      w8, [sp, #0xc]
L0366  ldr      x0, [x0, #0x148]
L0367  bl       ext_00025
L0368  add      x1, sp, #0xc
L0369  bl       ext_00040
L0370  mov      x26, x0
L0371  adrp     x0, ext_00241
L0372  ldr      x0, [x0, #0x860]
L0373  bl       ext_00025
L0374  mov      x1, x26
L0375  mov      x2, xzr
L0376  bl       ext_00041
L0377  cbz      x25, L0465
L0378  ldr      x8, [x25]
L0379  mov      x26, x0
L0380  mov      x0, x25
L0381  ldp      x9, x1, [x8, #0x168]
L0382  blr      x9
L0383  adrp     x27, ext_00000
L0384  ldrb     w8, [x27, #0x6ec]
L0385  mov      x25, x0
L0386  cbnz     w8, L0392
L0387  adrp     x0, ext_00001
L0388  ldr      x0, [x0, #0xa00]
L0389  bl       ext_00002
L0390  mov      w8, #1
L0391  strb     w8, [x27, #0x6ec]
L0392  adrp     x8, ext_00001
L0393  ldr      x8, [x8, #0xa00]
L0394  ldr      x8, [x8]
L0395  ldr      x8, [x8, #0xb8]
L0396  ldr      x27, [x8]
L0397  cbz      x27, L0465
L0398  adrp     x0, ext_00001
L0399  ldr      x0, [x0, #0x9d0]
L0400  bl       ext_00025
L0401  ldr      x8, [x27]
L0402  mov      x1, x0
L0403  ldrh     w9, [x8, #0x12e]
L0404  cbz      x9, L0413
L0405  ldr      x10, [x8, #0xb0]
L0406  add      x10, x10, #8
L0407  ldur     x11, [x10, #-8]
L0408  cmp      x11, x1
L0409  b.eq     L0417
L0410  subs     x9, x9, #1
L0411  add      x10, x10, #0x10
L0412  b.ne     L0407
L0413  mov      w2, #5
L0414  mov      x0, x27
L0415  bl       ext_00042
L0416  b        L0421
L0417  ldr      w9, [x10]
L0418  add      w9, w9, #5
L0419  add      x8, x8, w9, sxtw #4
L0420  add      x0, x8, #0x138
L0421  ldp      x8, x3, [x0]
L0422  mov      x0, x27
L0423  mov      x1, x26
L0424  mov      x2, x25
L0425  blr      x8
L0426  adrp     x0, ext_00018
L0427  ldr      x0, [x0, #0xb58]
L0428  bl       ext_00025
L0429  mov      w1, #2
L0430  bl       ext_00007
L0431  cbz      x0, L0465
L0432  mov      x27, x0
L0433  cbz      x26, L0439
L0434  ldr      x8, [x27]
L0435  mov      x0, x26
L0436  ldr      x1, [x8, #0x40]
L0437  bl       ext_00019
L0438  cbz      x0, L0467
L0439  ldr      w8, [x27, #0x18]
L0440  cbz      w8, L0466
L0441  str      x26, [x27, #0x20]
L0442  cbz      x25, L0449
L0443  ldr      x8, [x27]
L0444  mov      x0, x25
L0445  ldr      x1, [x8, #0x40]
L0446  bl       ext_00019
L0447  cbz      x0, L0467
L0448  ldr      w8, [x27, #0x18]
L0449  cmp      w8, #1
L0450  b.ls     L0466
L0451  str      x25, [x27, #0x28]
L0452  adrp     x0, ext_00023
L0453  ldr      x0, [x0, #0x498]
L0454  bl       ext_00025
L0455  ldr      w8, [x0, #0xe0]
L0456  cbnz     w8, L0458
L0457  bl       ext_00016
L0458  adrp     x0, ext_00191
L0459  ldr      x0, [x0, #0xa30]
L0460  bl       ext_00025
L0461  mov      x1, x27
L0462  mov      x2, xzr
L0463  bl       ext_00262
L0464  b        L0233
L0465  bl       ext_00011
L0466  bl       ext_00012
L0467  bl       ext_00020
L0468  mov      x1, xzr
L0469  bl       ext_00021
L0470  mov      w0, #8
L0471  bl       ext_00263
L0472  ldr      x8, [x25]
L0473  str      x8, [x0]
L0474  adrp     x1, ext_00174
L0475  add      x1, x1, #8
L0476  mov      x2, xzr
L0477  bl       ext_00264
L0478  mov      x25, x0
L0479  bl       ext_00130
L0480  mov      x0, x25
L0481  bl       ext_00132
L0482  bl       ext_00133

; 99508  SkillEntityImpactCmpt::SendKillEventToCaster(caster, target, skillId, shootId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  mov      x22, x1
L0004  mov      x0, x1
L0005  mov      x1, xzr
L0006  mov      w19, w4
L0007  mov      w21, w3
L0008  mov      x20, x2
L0009  bl       ActorEntityHelper::IsDied
L0010  tbnz     w0, #0, L0025
L0011  cbz      x22, L0029
L0012  ldr      x8, [x22, #0x228]
L0013  cbz      x8, L0025
L0014  ldr      x0, [x8, #0x38]
L0015  cbz      x0, L0029
L0016  mov      w1, w21
L0017  mov      w2, w19
L0018  mov      x3, x20
L0019  ldp      x19, x30, [sp, #0x20]
L0020  ldp      x21, x20, [sp, #0x10]
L0021  mov      w4, wzr
L0022  mov      x5, xzr
L0023  ldr      x22, [sp], #0x30
L0024  b        SkillRepeatMgr::TriggerKillTargetEvent
L0025  ldp      x19, x30, [sp, #0x20]
L0026  ldp      x21, x20, [sp, #0x10]
L0027  ldr      x22, [sp], #0x30
L0028  ret
L0029  bl       ext_00011

; 99509  SkillEntityImpactCmpt::SendEnemyDieEventToAttackers(target)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xebe]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xcb0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xcb8]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0xebe]
L0017  mov      x0, x19
L0018  mov      x1, xzr
L0019  mov      x2, xzr
L0020  bl       ActorEntity::op_Equality
L0021  tbnz     w0, #0, L0068
L0022  mov      x0, x20
L0023  mov      x1, xzr
L0024  bl       ActorEntityCmpt::get_Context
L0025  cbz      x0, L0073
L0026  ldr      x8, [x0, #0x40]
L0027  cbz      x8, L0073
L0028  ldr      x20, [x8, #0x20]
L0029  cbz      x20, L0073
L0030  ldr      w23, [x20, #0x18]
L0031  cmp      w23, #1
L0032  b.lt     L0068
L0033  adrp     x24, ext_00001
L0034  ldr      x24, [x24, #0xcb8]
L0035  mov      w21, wzr
L0036  ldr      x2, [x24]
L0037  mov      x0, x20
L0038  mov      w1, w21
L0039  bl       ext_00039
L0040  mov      x1, xzr
L0041  mov      x22, x0
L0042  bl       ActorEntityHelper::IsDied
L0043  tbnz     w0, #0, L0065
L0044  cbz      x22, L0073
L0045  ldr      x8, [x22, #0x228]
L0046  cbz      x8, L0065
L0047  cbz      x19, L0073
L0048  ldr      w8, [x22, #0x58]
L0049  ldr      w9, [x19, #0x58]
L0050  cmp      w8, w9
L0051  b.eq     L0065
L0052  mov      x0, x22
L0053  mov      x1, x19
L0054  mov      x2, xzr
L0055  bl       ActorEntity::HasAttackedTarget
L0056  tbz      w0, #0, L0065
L0057  ldr      x8, [x22, #0x228]
L0058  cbz      x8, L0073
L0059  ldr      x0, [x8, #0x38]
L0060  cbz      x0, L0073
L0061  mov      x1, x19
L0062  mov      w2, wzr
L0063  mov      x3, xzr
L0064  bl       SkillRepeatMgr::TriggerEnemyDieEvent
L0065  add      w21, w21, #1
L0066  cmp      w23, w21
L0067  b.ne     L0036
L0068  ldp      x19, x30, [sp, #0x30]
L0069  ldp      x21, x20, [sp, #0x20]
L0070  ldp      x23, x22, [sp, #0x10]
L0071  ldr      x24, [sp], #0x40
L0072  ret
L0073  bl       ext_00011

; 99510  SkillEntityImpactCmpt::ProcessShield(caster, damageInfo)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xebf]
L0007  mov      x21, x2
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0xca8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xebf]
L0019  ldr      x8, [x20, #0x10]
L0020  cbz      x8, L0079
L0021  ldr      x22, [x8, #0x188]
L0022  cbz      x22, L0079
L0023  cbz      x21, L0079
L0024  adrp     x8, ext_00001
L0025  ldr      x8, [x8, #0xa50]
L0026  ldp      x26, x25, [x22, #0x88]
L0027  ldp      x24, x23, [x21, #0x68]
L0028  ldr      x0, [x8]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  mov      x0, x26
L0033  mov      x1, x25
L0034  mov      x2, x24
L0035  mov      x3, x23
L0036  mov      x4, xzr
L0037  bl       Int128::op_Subtraction
L0038  mov      x2, x0
L0039  mov      x3, x1
L0040  mov      x0, x22
L0041  mov      x1, x2
L0042  mov      x2, x3
L0043  mov      x3, xzr
L0044  bl       ActorData::set_Shield
L0045  ldur     q0, [x21, #0x68]
L0046  ldp      x22, x23, [x21, #0x68]
L0047  mov      w0, wzr
L0048  mov      x1, xzr
L0049  stur     q0, [x21, #0x58]
L0050  bl       Int128::op_Implicit
L0051  mov      x2, x0
L0052  mov      x3, x1
L0053  mov      x0, x22
L0054  mov      x1, x23
L0055  mov      x4, xzr
L0056  bl       Int128::op_LessThan
L0057  tbz      w0, #0, L0073
L0058  ldr      x8, [x20, #0x10]
L0059  cbz      x8, L0079
L0060  ldr      x0, [x8, #0x200]
L0061  cbz      x0, L0079
L0062  adrp     x8, ext_00184
L0063  ldr      x8, [x8, #0xca8]
L0064  mov      x2, x19
L0065  ldp      x19, x30, [sp, #0x40]
L0066  ldp      x21, x20, [sp, #0x30]
L0067  ldr      x3, [x8]
L0068  ldp      x23, x22, [sp, #0x20]
L0069  ldp      x25, x24, [sp, #0x10]
L0070  mov      w1, #0x23
L0071  ldr      x26, [sp], #0x50
L0072  b        ext_00097
L0073  ldp      x19, x30, [sp, #0x40]
L0074  ldp      x21, x20, [sp, #0x30]
L0075  ldp      x23, x22, [sp, #0x20]
L0076  ldp      x25, x24, [sp, #0x10]
L0077  ldr      x26, [sp], #0x50
L0078  ret
L0079  bl       ext_00011

; 99511  SkillEntityImpactCmpt::ProcessDamage(caster, damage, impactData, source)
L0000  sub      sp, sp, #0x90
L0001  stp      x28, x27, [sp, #0x30]
L0002  stp      x26, x25, [sp, #0x40]
L0003  stp      x24, x23, [sp, #0x50]
L0004  stp      x22, x21, [sp, #0x60]
L0005  stp      x20, x19, [sp, #0x70]
L0006  stp      x29, x30, [sp, #0x80]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xec0]
L0009  mov      x29, x4
L0010  mov      x19, x3
L0011  mov      x25, x2
L0012  mov      x23, x1
L0013  mov      x21, x0
L0014  tbnz     w8, #0, L0038
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x868]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0xca8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xc58]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00191
L0025  ldr      x0, [x0, #0xb40]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00184
L0028  ldr      x0, [x0, #0x9a0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xa50]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00191
L0034  ldr      x0, [x0, #0xb60]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x20, #0xec0]
L0038  ldr      x20, [x21, #0x10]
L0039  cbz      x20, L0741
L0040  cbz      x25, L0741
L0041  str      x21, [sp, #8]
L0042  adrp     x21, ext_00001
L0043  ldr      x21, [x21, #0xa50]
L0044  ldr      x26, [x20, #0x188]
L0045  ldp      x27, x28, [x25, #0x10]
L0046  ldr      x0, [x21]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0050
L0049  bl       ext_00016
L0050  mov      w0, wzr
L0051  mov      x1, xzr
L0052  bl       Int128::op_Implicit
L0053  mov      x2, x0
L0054  mov      x3, x1
L0055  mov      x0, x27
L0056  mov      x1, x28
L0057  mov      x4, xzr
L0058  bl       Int128::op_GreaterThan
L0059  mov      x24, x28
L0060  stp      x27, x20, [sp, #0x20]
L0061  tbz      w0, #0, L0196
L0062  mov      x0, x20
L0063  mov      x1, x23
L0064  mov      x2, x25
L0065  mov      x3, x19
L0066  mov      x4, x29
L0067  mov      x5, xzr
L0068  bl       ActorEntityEventHelper::SendProcessDamage
L0069  ldr      w8, [x25, #0x8c]
L0070  ldp      x9, x24, [x25, #0x10]
L0071  cmp      w8, #4
L0072  str      x9, [sp, #0x20]
L0073  b.eq     L0195
L0074  ldr      x8, [x20, #0x188]
L0075  cbz      x8, L0741
L0076  ldr      x0, [x21]
L0077  ldp      x22, x19, [x8, #0x88]
L0078  ldr      w9, [x0, #0xe0]
L0079  cbnz     w9, L0081
L0080  bl       ext_00016
L0081  mov      w0, wzr
L0082  mov      x1, xzr
L0083  bl       Int128::op_Implicit
L0084  mov      x2, x0
L0085  mov      x3, x1
L0086  mov      x0, x22
L0087  mov      x1, x19
L0088  mov      x4, xzr
L0089  bl       Int128::op_GreaterThan
L0090  ldr      x8, [sp, #0x28]
L0091  tbz      w0, #0, L0195
L0092  ldr      x8, [x8, #0x188]
L0093  cbz      x8, L0741
L0094  ldr      x0, [x21]
L0095  mov      x28, x24
L0096  mov      x20, x23
L0097  ldp      x24, x23, [x25, #0x10]
L0098  ldr      w9, [x0, #0xe0]
L0099  ldp      x22, x19, [x8, #0x88]
L0100  cbnz     w9, L0102
L0101  bl       ext_00016
L0102  mov      x0, x24
L0103  mov      x1, x23
L0104  mov      x2, x22
L0105  mov      x3, x19
L0106  mov      x4, xzr
L0107  bl       Int128::op_GreaterThanOrEqual
L0108  tbz      w0, #0, L0165
L0109  ldr      x8, [sp, #0x28]
L0110  ldr      x8, [x8, #0x188]
L0111  cbz      x8, L0741
L0112  ldr      x0, [x21]
L0113  ldp      x24, x23, [x25, #0x10]
L0114  ldp      x22, x19, [x8, #0x88]
L0115  ldr      w9, [x0, #0xe0]
L0116  cbnz     w9, L0118
L0117  bl       ext_00016
L0118  mov      x0, x24
L0119  mov      x1, x23
L0120  mov      x2, x22
L0121  mov      x3, x19
L0122  mov      x4, xzr
L0123  bl       Int128::op_Subtraction
L0124  stp      x0, x1, [x25, #0x10]
L0125  ldr      x9, [sp, #0x28]
L0126  ldr      x8, [x9, #0x188]
L0127  cbz      x8, L0741
L0128  ldur     q0, [x8, #0x88]
L0129  mov      w0, wzr
L0130  mov      x1, xzr
L0131  stur     q0, [x25, #0x58]
L0132  ldr      x19, [x9, #0x188]
L0133  bl       Int128::op_Implicit
L0134  cbz      x19, L0741
L0135  mov      x2, x0
L0136  mov      x3, x1
L0137  mov      x0, x19
L0138  mov      x1, x2
L0139  mov      x2, x3
L0140  mov      x3, xzr
L0141  mov      x23, x20
L0142  mov      x24, x28
L0143  bl       ActorData::set_Shield
L0144  ldr      x8, [sp, #8]
L0145  ldr      x8, [x8, #0x10]
L0146  cbz      x8, L0741
L0147  ldr      x0, [x8, #0x200]
L0148  cbz      x0, L0741
L0149  adrp     x19, ext_00184
L0150  ldr      x19, [x19, #0xca8]
L0151  mov      w1, #0x24
L0152  mov      x2, x23
L0153  ldr      x3, [x19]
L0154  bl       ext_00097
L0155  ldr      x8, [sp, #8]
L0156  ldr      x8, [x8, #0x10]
L0157  cbz      x8, L0741
L0158  ldr      x0, [x8, #0x200]
L0159  cbz      x0, L0741
L0160  ldr      x3, [x19]
L0161  mov      w1, #0x25
L0162  mov      x2, x23
L0163  bl       ext_00097
L0164  b        L0195
L0165  ldr      q0, [x25, #0x10]
L0166  ldr      x8, [sp, #0x28]
L0167  stur     q0, [x25, #0x58]
L0168  ldr      x19, [x8, #0x188]
L0169  cbz      x19, L0741
L0170  ldr      x0, [x21]
L0171  ldp      x27, x24, [x19, #0x88]
L0172  ldp      x23, x22, [x25, #0x10]
L0173  ldr      w8, [x0, #0xe0]
L0174  cbnz     w8, L0176
L0175  bl       ext_00016
L0176  mov      x0, x27
L0177  mov      x1, x24
L0178  mov      x2, x23
L0179  mov      x3, x22
L0180  mov      x4, xzr
L0181  bl       Int128::op_Subtraction
L0182  mov      x2, x0
L0183  mov      x3, x1
L0184  mov      x0, x19
L0185  mov      x1, x2
L0186  mov      x2, x3
L0187  mov      x3, xzr
L0188  bl       ActorData::set_Shield
L0189  mov      w0, wzr
L0190  mov      x1, xzr
L0191  bl       Int128::op_Implicit
L0192  mov      x23, x20
L0193  mov      x24, x28
L0194  stp      x0, x1, [x25, #0x10]
L0195  ldp      x27, x28, [x25, #0x10]
L0196  str      x29, [sp, #0x18]
L0197  cbz      x26, L0741
L0198  ldr      x0, [x21]
L0199  mov      x20, x23
L0200  ldp      x19, x29, [x26, #0x78]
L0201  ldp      x23, x22, [x26, #0x68]
L0202  ldr      w8, [x0, #0xe0]
L0203  cbnz     w8, L0205
L0204  bl       ext_00016
L0205  mov      w0, wzr
L0206  mov      x1, xzr
L0207  bl       Int128::op_Implicit
L0208  mov      x2, x0
L0209  mov      x3, x1
L0210  mov      x0, x23
L0211  mov      x1, x22
L0212  mov      x4, xzr
L0213  bl       Int128::op_GreaterThan
L0214  str      x24, [sp, #0x10]
L0215  tbz      w0, #0, L0276
L0216  ldr      x0, [x21]
L0217  ldp      x23, x22, [x26, #0x58]
L0218  ldr      w8, [x0, #0xe0]
L0219  cbnz     w8, L0221
L0220  bl       ext_00016
L0221  mov      w0, wzr
L0222  mov      x1, xzr
L0223  bl       Int128::op_Implicit
L0224  mov      x2, x0
L0225  mov      x3, x1
L0226  mov      x0, x23
L0227  mov      x1, x22
L0228  mov      x4, xzr
L0229  bl       Int128::op_GreaterThan
L0230  tbz      w0, #0, L0276
L0231  ldr      x0, [x21]
L0232  ldr      w8, [x0, #0xe0]
L0233  cbnz     w8, L0235
L0234  bl       ext_00016
L0235  mov      w0, wzr
L0236  mov      x1, xzr
L0237  bl       Int128::op_Implicit
L0238  mov      x2, x0
L0239  mov      x3, x1
L0240  mov      x0, x27
L0241  mov      x1, x28
L0242  mov      x4, xzr
L0243  bl       Int128::op_GreaterThan
L0244  tbz      w0, #0, L0276
L0245  ldr      x0, [x21]
L0246  ldp      x23, x22, [x26, #0x58]
L0247  ldr      w8, [x0, #0xe0]
L0248  cbnz     w8, L0250
L0249  bl       ext_00016
L0250  mov      x0, x23
L0251  mov      x1, x22
L0252  mov      x2, x27
L0253  mov      x3, x28
L0254  mov      x4, xzr
L0255  bl       Int128::op_GreaterThanOrEqual
L0256  ldr      x8, [x21]
L0257  ldp      x23, x22, [x26, #0x58]
L0258  mov      w24, w0
L0259  ldr      w9, [x8, #0xe0]
L0260  cbz      w9, L0542
L0261  tbz      w24, #0, L0545
L0262  mov      x0, x23
L0263  mov      x1, x22
L0264  mov      x2, x27
L0265  mov      x3, x28
L0266  mov      x4, xzr
L0267  bl       Int128::op_Subtraction
L0268  mov      x2, x0
L0269  mov      x3, x1
L0270  mov      x0, x26
L0271  mov      x1, x2
L0272  mov      x2, x3
L0273  mov      x3, xzr
L0274  bl       ActorData::set_TempHp
L0275  b        L0288
L0276  ldr      x0, [x21]
L0277  ldr      w8, [x0, #0xe0]
L0278  cbnz     w8, L0280
L0279  bl       ext_00016
L0280  mov      x0, x19
L0281  mov      x1, x29
L0282  mov      x2, x27
L0283  mov      x3, x28
L0284  mov      x4, xzr
L0285  bl       Int128::op_Subtraction
L0286  mov      x19, x0
L0287  mov      x29, x1
L0288  ldr      x22, [sp, #0x28]
L0289  ldrb     w8, [x25, #0x88]
L0290  mov      x23, x20
L0291  cbz      w8, L0315
L0292  ldr      x0, [x21]
L0293  ldr      w8, [x0, #0xe0]
L0294  cbnz     w8, L0296
L0295  bl       ext_00016
L0296  mov      w0, wzr
L0297  mov      x1, xzr
L0298  bl       Int128::op_Implicit
L0299  mov      x2, x0
L0300  mov      x3, x1
L0301  mov      x0, x19
L0302  mov      x1, x29
L0303  mov      x4, xzr
L0304  bl       Int128::op_LessThanOrEqual
L0305  tbz      w0, #0, L0315
L0306  ldr      x0, [x21]
L0307  ldr      w8, [x0, #0xe0]
L0308  cbnz     w8, L0310
L0309  bl       ext_00016
L0310  mov      w0, #1
L0311  mov      x1, xzr
L0312  bl       Int128::op_Implicit
L0313  mov      x19, x0
L0314  mov      x29, x1
L0315  ldr      x0, [x21]
L0316  ldr      w24, [x26, #0xa0]
L0317  ldr      w8, [x0, #0xe0]
L0318  cbnz     w8, L0320
L0319  bl       ext_00016
L0320  mov      w0, wzr
L0321  mov      x1, xzr
L0322  bl       Int128::op_Implicit
L0323  mov      x2, x0
L0324  mov      x3, x1
L0325  mov      x0, x19
L0326  mov      x1, x29
L0327  mov      x4, xzr
L0328  bl       Int128::op_LessThanOrEqual
L0329  tbz      w0, #0, L0370
L0330  ldr      x8, [x26, #0x28]
L0331  cbz      x8, L0741
L0332  ldr      x0, [x21]
L0333  ldp      x28, x27, [x8, #0x20]
L0334  ldr      w9, [x0, #0xe0]
L0335  cbnz     w9, L0337
L0336  bl       ext_00016
L0337  mov      w0, wzr
L0338  mov      x1, xzr
L0339  bl       Int128::op_Implicit
L0340  mov      x2, x0
L0341  mov      x3, x1
L0342  mov      x0, x28
L0343  mov      x1, x27
L0344  mov      x4, xzr
L0345  bl       Int128::op_GreaterThan
L0346  mov      w8, wzr
L0347  tbz      w0, #0, L0583
L0348  ldr      x0, [x21]
L0349  ldr      w8, [x0, #0xe0]
L0350  cbnz     w8, L0352
L0351  bl       ext_00016
L0352  mov      w0, wzr
L0353  mov      x1, xzr
L0354  bl       Int128::op_Implicit
L0355  mov      x2, x0
L0356  mov      x3, x1
L0357  mov      x0, x28
L0358  mov      x1, x27
L0359  mov      x4, xzr
L0360  bl       Int128::op_Equality
L0361  ldr      x8, [x21]
L0362  mov      w22, w0
L0363  ldr      w9, [x8, #0xe0]
L0364  cbz      w9, L0410
L0365  tbz      w22, #0, L0413
L0366  mov      w0, wzr
L0367  mov      x1, xzr
L0368  bl       Int128::op_Implicit
L0369  b        L0421
L0370  mov      x0, x26
L0371  mov      x1, x19
L0372  mov      x2, x29
L0373  mov      x3, xzr
L0374  bl       ActorData::set_HP
L0375  ldr      x0, [x21]
L0376  ldr      w8, [x0, #0xe0]
L0377  cbnz     w8, L0379
L0378  bl       ext_00016
L0379  mov      w0, wzr
L0380  mov      x1, xzr
L0381  bl       Int128::op_Implicit
L0382  mov      x2, x0
L0383  mov      x3, x1
L0384  mov      x0, x27
L0385  mov      x1, x28
L0386  mov      x4, xzr
L0387  bl       Int128::op_LessThan
L0388  mov      w8, wzr
L0389  tbz      w0, #0, L0583
L0390  ldr      x0, [x22, #0x200]
L0391  cbz      x0, L0741
L0392  adrp     x19, ext_00241
L0393  ldr      x19, [x19, #0x868]
L0394  mov      w1, #0x21
L0395  mov      x2, x23
L0396  mov      x3, x27
L0397  ldr      x5, [x19]
L0398  mov      x4, x28
L0399  bl       ext_00297
L0400  cbz      x23, L0741
L0401  ldr      x0, [x23, #0x200]
L0402  cbz      x0, L0741
L0403  ldr      x5, [x19]
L0404  mov      w1, #0x22
L0405  mov      x2, x22
L0406  mov      x3, x27
L0407  mov      x4, x28
L0408  bl       ext_00297
L0409  b        L0582
L0410  mov      x0, x8
L0411  bl       ext_00016
L0412  tbnz     w22, #0, L0366
L0413  mov      x0, x19
L0414  mov      x1, x29
L0415  mov      x2, xzr
L0416  bl       Int128::Abs
L0417  mov      x2, x28
L0418  mov      x3, x27
L0419  mov      x4, xzr
L0420  bl       Int128::op_Modulus
L0421  mov      x22, x0
L0422  ldr      x0, [x21]
L0423  mov      x23, x1
L0424  ldr      w8, [x0, #0xe0]
L0425  cbnz     w8, L0427
L0426  bl       ext_00016
L0427  mov      x0, x19
L0428  mov      x1, x29
L0429  mov      x2, xzr
L0430  bl       Int128::Abs
L0431  mov      x2, x28
L0432  mov      x3, x27
L0433  mov      x4, xzr
L0434  bl       Int128::op_Division
L0435  mov      x19, x0
L0436  mov      x29, x1
L0437  mov      w0, #1
L0438  mov      x1, xzr
L0439  bl       Int128::op_Implicit
L0440  mov      x2, x0
L0441  mov      x3, x1
L0442  mov      x0, x19
L0443  mov      x1, x29
L0444  mov      x4, xzr
L0445  bl       Int128::op_Addition
L0446  mov      x19, x0
L0447  mov      x29, x1
L0448  mov      w0, w24
L0449  mov      x1, xzr
L0450  bl       Int128::op_Implicit
L0451  mov      x2, x19
L0452  mov      x3, x29
L0453  mov      x4, xzr
L0454  bl       Int128::op_Subtraction
L0455  mov      x24, x0
L0456  mov      x29, x1
L0457  mov      x0, x28
L0458  mov      x1, x27
L0459  mov      x2, x22
L0460  mov      x3, x23
L0461  mov      x4, xzr
L0462  bl       Int128::op_Subtraction
L0463  mov      x19, x0
L0464  mov      x22, x1
L0465  mov      w0, #1
L0466  mov      x1, xzr
L0467  bl       Int128::op_Implicit
L0468  mov      x2, x0
L0469  mov      x3, x1
L0470  mov      x0, x24
L0471  mov      x1, x29
L0472  mov      x4, xzr
L0473  bl       Int128::op_LessThan
L0474  tbz      w0, #0, L0522
L0475  adrp     x8, ext_00001
L0476  ldr      x8, [x8, #0xc58]
L0477  ldr      x22, [sp, #0x28]
L0478  ldr      x1, [x8]
L0479  mov      x0, x22
L0480  bl       ext_00051
L0481  mov      x23, x20
L0482  cbz      x0, L0497
L0483  mov      x1, x23
L0484  mov      x2, xzr
L0485  mov      x19, x0
L0486  bl       BuffManger::CanDied
L0487  tbz      w0, #0, L0564
L0488  mov      x0, x19
L0489  mov      x1, xzr
L0490  bl       BuffManger::CanBeHelp
L0491  tbnz     w0, #0, L0719
L0492  mov      x0, x19
L0493  mov      x1, x23
L0494  mov      x2, xzr
L0495  bl       BuffManger::CanDiedInTempHpBuff
L0496  tbz      w0, #0, L0582
L0497  ldr      x0, [x21]
L0498  ldr      w8, [x0, #0xe0]
L0499  cbnz     w8, L0501
L0500  bl       ext_00016
L0501  mov      w0, wzr
L0502  mov      x1, xzr
L0503  bl       Int128::op_Implicit
L0504  mov      w1, #1
L0505  mov      x0, x22
L0506  mov      x2, xzr
L0507  bl       ActorEntity::TriggerDie
L0508  mov      w8, wzr
L0509  tbz      w0, #0, L0583
L0510  ldr      x0, [sp, #8]
L0511  mov      x1, xzr
L0512  bl       ActorEntityCmpt::get_Context
L0513  cbz      x0, L0741
L0514  ldr      x0, [x0, #0x40]
L0515  cbz      x0, L0741
L0516  mov      x1, x23
L0517  mov      x2, x22
L0518  mov      x3, xzr
L0519  bl       ActorEntityMgr::OnActorKill
L0520  mov      w8, #1
L0521  b        L0583
L0522  ldr      x0, [x21]
L0523  mov      x23, x20
L0524  ldr      w8, [x0, #0xe0]
L0525  cbnz     w8, L0527
L0526  bl       ext_00016
L0527  mov      x0, x24
L0528  mov      x1, x29
L0529  mov      x2, xzr
L0530  bl       Int128::op_Explicit
L0531  mov      w1, w0
L0532  mov      x0, x26
L0533  mov      x2, xzr
L0534  bl       ActorData::set_HpCount
L0535  mov      x0, x26
L0536  mov      x1, x19
L0537  mov      x2, x22
L0538  mov      x3, xzr
L0539  bl       ActorData::set_HP
L0540  ldr      x22, [sp, #0x28]
L0541  b        L0582
L0542  mov      x0, x8
L0543  bl       ext_00016
L0544  tbnz     w24, #0, L0262
L0545  mov      x0, x27
L0546  mov      x1, x28
L0547  mov      x2, x23
L0548  mov      x3, x22
L0549  mov      x4, xzr
L0550  bl       Int128::op_Subtraction
L0551  mov      x27, x0
L0552  mov      x28, x1
L0553  mov      w0, wzr
L0554  mov      x1, xzr
L0555  bl       Int128::op_Implicit
L0556  mov      x2, x0
L0557  mov      x3, x1
L0558  mov      x0, x26
L0559  mov      x1, x2
L0560  mov      x2, x3
L0561  mov      x3, xzr
L0562  bl       ActorData::set_TempHp
L0563  b        L0280
L0564  ldr      x0, [x21]
L0565  ldr      w8, [x0, #0xe0]
L0566  cbnz     w8, L0568
L0567  bl       ext_00016
L0568  mov      w0, #1
L0569  mov      x1, xzr
L0570  bl       Int128::op_Implicit
L0571  mov      x2, x0
L0572  mov      x3, x1
L0573  mov      x0, x26
L0574  mov      x1, x2
L0575  mov      x2, x3
L0576  mov      x3, xzr
L0577  bl       ActorData::set_HP
L0578  mov      w1, #1
L0579  mov      x0, x26
L0580  mov      x2, xzr
L0581  bl       ActorData::set_HpCount
L0582  mov      w8, wzr
L0583  strb     w8, [x25, #0x27]
L0584  ldr      x0, [x21]
L0585  ldr      w8, [x0, #0xe0]
L0586  cbnz     w8, L0588
L0587  bl       ext_00016
L0588  mov      w0, wzr
L0589  mov      x1, xzr
L0590  bl       Int128::op_Implicit
L0591  ldr      x24, [sp, #0x20]
L0592  ldr      x20, [sp, #0x10]
L0593  mov      x2, x0
L0594  mov      x3, x1
L0595  mov      x0, x24
L0596  mov      x1, x20
L0597  mov      x4, xzr
L0598  bl       Int128::op_GreaterThan
L0599  ldr      x21, [sp, #0x18]
L0600  tbz      w0, #0, L0719
L0601  mov      x0, x23
L0602  mov      x1, xzr
L0603  mov      x2, xzr
L0604  bl       ActorEntity::op_Inequality
L0605  tbz      w0, #0, L0719
L0606  ldr      x0, [sp, #8]
L0607  mov      x1, xzr
L0608  bl       ActorEntityCmpt::get_Context
L0609  cbz      x0, L0741
L0610  ldr      x19, [x0, #0x78]
L0611  cbz      x19, L0643
L0612  adrp     x8, ext_00191
L0613  ldr      x8, [x8, #0xb60]
L0614  ldr      x9, [x19]
L0615  ldr      x8, [x8]
L0616  ldrb     w11, [x9, #0x130]
L0617  ldrb     w10, [x8, #0x130]
L0618  cmp      w11, w10
L0619  b.lo     L0643
L0620  ldr      x9, [x9, #0xc8]
L0621  add      x9, x9, x10, lsl #3
L0622  ldur     x9, [x9, #-8]
L0623  cmp      x9, x8
L0624  b.ne     L0643
L0625  mov      x0, x22
L0626  mov      x1, x23
L0627  mov      x2, xzr
L0628  bl       ActorEntity::op_Equality
L0629  cbz      x21, L0636
L0630  tbz      w0, #0, L0636
L0631  ldr      w0, [x21, #0x14]
L0632  cmp      w0, #1
L0633  b.lt     L0636
L0634  bl       SkillEntityImpactCmpt::IsDotBuff
L0635  tbnz     w0, #0, L0643
L0636  mov      x0, x19
L0637  mov      x1, x22
L0638  mov      x2, x23
L0639  mov      x3, x24
L0640  mov      x4, x20
L0641  mov      x5, xzr
L0642  bl       PVPLevelLogic::RecordHeroDamage
L0643  ldr      x0, [sp, #8]
L0644  mov      x1, xzr
L0645  bl       ActorEntityCmpt::get_Context
L0646  cbz      x0, L0741
L0647  adrp     x19, ext_00184
L0648  ldr      x8, [x0, #0x78]
L0649  ldr      x19, [x19, #0x9a0]
L0650  cbz      x8, L0664
L0651  adrp     x10, ext_00191
L0652  ldr      x10, [x10, #0xb40]
L0653  ldr      x9, [x8]
L0654  ldr      x8, [x10]
L0655  ldrb     w11, [x9, #0x130]
L0656  ldrb     w10, [x8, #0x130]
L0657  cmp      w11, w10
L0658  b.lo     L0664
L0659  ldr      x9, [x9, #0xc8]
L0660  add      x9, x9, x10, lsl #3
L0661  ldur     x9, [x9, #-8]
L0662  cmp      x9, x8
L0663  b.eq     L0689
L0664  cbz      x21, L0695
L0665  ldr      w8, [x21, #0x14]
L0666  cmp      w8, #1
L0667  b.lt     L0695
L0668  ldr      x0, [x19]
L0669  bl       ext_00030
L0670  cbz      x0, L0741
L0671  ldr      w1, [x21, #0x14]
L0672  mov      x2, xzr
L0673  bl       BuffConfigMgr::GetBuffConfig
L0674  cbz      x0, L0704
L0675  ldr      x8, [x0, #0x10]
L0676  cbz      x8, L0704
L0677  ldrb     w8, [x8, #0x16]
L0678  cmp      w8, #3
L0679  b.eq     L0704
L0680  cbz      x23, L0741
L0681  ldr      x8, [x23]
L0682  mov      x0, x23
L0683  mov      x1, x24
L0684  mov      x2, x20
L0685  ldr      x9, [x8, #0x378]
L0686  ldr      x3, [x8, #0x380]
L0687  blr      x9
L0688  b        L0704
L0689  ldr      x8, [x22]
L0690  mov      x0, x22
L0691  ldr      x9, [x8, #0x248]
L0692  ldr      x1, [x8, #0x250]
L0693  blr      x9
L0694  tbz      w0, #0, L0703
L0695  cbz      x23, L0741
L0696  ldr      x8, [x23]
L0697  mov      x0, x23
L0698  mov      x1, x24
L0699  mov      x2, x20
L0700  ldr      x9, [x8, #0x378]
L0701  ldr      x3, [x8, #0x380]
L0702  blr      x9
L0703  cbz      x21, L0727
L0704  ldr      w8, [x21, #0x14]
L0705  cmp      w8, #1
L0706  b.lt     L0727
L0707  ldr      x0, [x19]
L0708  bl       ext_00030
L0709  cbz      x0, L0741
L0710  ldr      w1, [x21, #0x14]
L0711  mov      x2, xzr
L0712  bl       BuffConfigMgr::GetBuffConfig
L0713  cbz      x0, L0719
L0714  ldr      x8, [x0, #0x10]
L0715  cbz      x8, L0719
L0716  ldrb     w8, [x8, #0x16]
L0717  cmp      w8, #3
L0718  b.ne     L0727
L0719  ldp      x29, x30, [sp, #0x80]
L0720  ldp      x20, x19, [sp, #0x70]
L0721  ldp      x22, x21, [sp, #0x60]
L0722  ldp      x24, x23, [sp, #0x50]
L0723  ldp      x26, x25, [sp, #0x40]
L0724  ldp      x28, x27, [sp, #0x30]
L0725  add      sp, sp, #0x90
L0726  ret
L0727  ldr      x8, [x22]
L0728  mov      x0, x22
L0729  mov      x1, x24
L0730  mov      x2, x20
L0731  ldr      x4, [x8, #0x3a8]
L0732  ldr      x3, [x8, #0x3b0]
L0733  ldp      x29, x30, [sp, #0x80]
L0734  ldp      x20, x19, [sp, #0x70]
L0735  ldp      x22, x21, [sp, #0x60]
L0736  ldp      x24, x23, [sp, #0x50]
L0737  ldp      x26, x25, [sp, #0x40]
L0738  ldp      x28, x27, [sp, #0x30]
L0739  add      sp, sp, #0x90
L0740  br       x4
L0741  bl       ext_00011

; 99512  SkillEntityImpactCmpt::IsDotBuff(buffId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xec1]
L0005  ldr      x21, [x21, #0x9a0]
L0006  mov      w19, w0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x9a0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xec1]
L0013  ldr      x0, [x21]
L0014  bl       ext_00030
L0015  cbz      x0, L0030
L0016  mov      w1, w19
L0017  mov      x2, xzr
L0018  bl       BuffConfigMgr::GetBuffConfig
L0019  cbz      x0, L0027
L0020  ldr      x8, [x0, #0x10]
L0021  cbz      x8, L0026
L0022  ldrb     w8, [x8, #0x16]
L0023  cmp      w8, #3
L0024  cset     w0, eq
L0025  b        L0027
L0026  mov      w0, wzr
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldp      x21, x20, [sp], #0x20
L0029  ret
L0030  bl       ext_00011

; 99513  SkillEntityImpactCmpt::OnDestroy()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x28]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        SkillImpactEffectHandle::DestoryBackOffTimer
L0005  bl       ext_00011

; 99514  SkillEntityImpactCmpt::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00241
L0004  ldrb     w8, [x20, #0xec2]
L0005  ldr      x21, [x21, #0x870]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x870]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xec2]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, xzr
L0016  mov      x20, x0
L0017  bl       ext_00015
L0018  str      x20, [x19, #0x20]
L0019  mov      x0, x19
L0020  ldp      x19, x30, [sp, #0x10]
L0021  mov      x1, xzr
L0022  ldp      x21, x20, [sp], #0x20
L0023  b        ActorEntityCmpt::.ctor
