; 99277  HeroEntity::get_AttackCmtp()
L0000  ldr      x0, [x0, #0x248]
L0001  ret

; 99278  HeroEntity::get_ActorConfigId()
L0000  ldr      w0, [x0, #0x258]
L0001  ret

; 99279  HeroEntity::get_ActorAttrID()
L0000  ldr      w0, [x0, #0x25c]
L0001  ret

; 99280  HeroEntity::GetActorName()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00241
L0005  ldrb     w8, [x21, #0xe3f]
L0006  ldr      x20, [x20, #0x4e0]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x4e0]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xe3f]
L0014  ldr      x8, [x19]
L0015  mov      x0, x19
L0016  ldp      x9, x1, [x8, #0x1a8]
L0017  blr      x9
L0018  str      w0, [sp, #0xc]
L0019  add      x0, sp, #0xc
L0020  mov      x1, xzr
L0021  bl       ext_00066
L0022  ldr      x8, [x20]
L0023  mov      x1, x0
L0024  mov      x2, xzr
L0025  mov      x0, x8
L0026  bl       ext_00067
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  add      sp, sp, #0x30
L0030  ret

; 99281  HeroEntity::get_HeroComposeCfg()
L0000  ldr      x0, [x0, #0x268]
L0001  ret

; 99282  HeroEntity::set_OutsideLv(value)
L0000  str      w1, [x0, #0x288]
L0001  ret

; 99283  HeroEntity::get_HeroStar()
L0000  ldr      w0, [x0, #0x28c]
L0001  ret

; 99284  HeroEntity::set_HeroStar(value)
L0000  str      w1, [x0, #0x28c]
L0001  ret

; 99285  HeroEntity::get_HeroNO()
L0000  ldr      w0, [x0, #0x290]
L0001  ret

; 99286  HeroEntity::set_HeroNO(value)
L0000  str      w1, [x0, #0x290]
L0001  ret

; 99287  HeroEntity::get_HeroSpJieJi()
L0000  ldr      w0, [x0, #0x294]
L0001  ret

; 99288  HeroEntity::set_HeroSpJieJi(value)
L0000  str      w1, [x0, #0x294]
L0001  ret

; 99289  HeroEntity::get_IsSmallGame()
L0000  ldrb     w0, [x0, #0x298]
L0001  ret

; 99290  HeroEntity::set_IsSmallGame(value)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x298]
L0002  ret

; 99291  HeroEntity::get_HeroLv()
L0000  ldr      w0, [x0, #0x29c]
L0001  ret

; 99292  HeroEntity::set_HeroLv(value)
L0000  str      w1, [x0, #0x29c]
L0001  ret

; 99293  HeroEntity::get_HeroSpLevel()
L0000  ldr      w0, [x0, #0x2a0]
L0001  ret

; 99294  HeroEntity::set_HeroSpLevel(value)
L0000  str      w1, [x0, #0x2a0]
L0001  ret

; 99295  HeroEntity::get_HeroSkinId()
L0000  ldr      w0, [x0, #0x2a4]
L0001  ret

; 99296  HeroEntity::set_HeroSkinId(value)
L0000  str      w1, [x0, #0x2a4]
L0001  ret

; 99297  HeroEntity::get_HeroSkinStar()
L0000  ldr      w0, [x0, #0x2a8]
L0001  ret

; 99298  HeroEntity::set_HeroSkinStar(value)
L0000  str      w1, [x0, #0x2a8]
L0001  ret

; 99299  HeroEntity::get_HeroModelId()
L0000  ldr      w0, [x0, #0x2ac]
L0001  ret

; 99300  HeroEntity::set_HeroModelId(value)
L0000  str      w1, [x0, #0x2ac]
L0001  ret

; 99301  HeroEntity::get_IsCaptain()
L0000  ldrb     w0, [x0, #0x2b0]
L0001  ret

; 99302  HeroEntity::set_IsCaptain(value)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x2b0]
L0002  ret

; 99303  HeroEntity::get_LastClickPos()
L0000  add      x9, x0, #0x2b8
L0001  ldr      x10, [x9, #0x10]
L0002  ldr      q0, [x9]
L0003  str      x10, [x8, #0x10]
L0004  str      q0, [x8]
L0005  ret

; 99304  HeroEntity::set_LastClickPos(value)
L0000  ldr      x8, [x1, #0x10]
L0001  ldr      q0, [x1]
L0002  add      x9, x0, #0x2b8
L0003  str      x8, [x9, #0x10]
L0004  str      q0, [x9]
L0005  ret

; 99305  HeroEntity::get_AtkDir()
L0000  ldr      x9, [x0, #0x2e0]
L0001  ldr      q0, [x0, #0x2d0]
L0002  str      x9, [x8, #0x10]
L0003  str      q0, [x8]
L0004  ret

; 99306  HeroEntity::set_AtkDir(value)
L0000  ldr      x8, [x1, #0x10]
L0001  ldr      q0, [x1]
L0002  str      x8, [x0, #0x2e0]
L0003  str      q0, [x0, #0x2d0]
L0004  ret

; 99307  HeroEntity::get_CanTrigger()
L0000  ldr      x0, [x0, #0x248]
L0001  cbz      x0, L0003
L0002  b        HeroAttackCmpt::CanAttack
L0003  ret

; 99308  HeroEntity::get_IsDieDestroy()
L0000  mov      w0, wzr
L0001  ret

; 99309  HeroEntity::get_SuperSkillCmpt()
L0000  ldr      x0, [x0, #0x2f0]
L0001  ret

; 99310  HeroEntity::GetShowSkillItem()
L0000  ldr      x0, [x0, #0x2f0]
L0001  cbz      x0, L0003
L0002  b        HeroSuperSkillCmpt::GetShowSkillItem
L0003  ret

; 99311  HeroEntity::get_IsPlayingSuperSkill()
L0000  ldr      x8, [x0, #0x2f0]
L0001  cbz      x8, L0006
L0002  ldr      w8, [x8, #0x48]
L0003  cmp      w8, #0
L0004  cset     w0, ne
L0005  ret
L0006  mov      w0, wzr
L0007  ret

; 99312  HeroEntity::TriggerPlaySuperSkill()
L0000  ldr      x0, [x0, #0x2f0]
L0001  cbz      x0, L0003
L0002  b        HeroSuperSkillCmpt::TriggerPlaySuperSkill
L0003  ret

; 99313  HeroEntity::CheckCanPlaySuperSkill()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      w8, [x0, #0x84]
L0002  and      w8, w8, #0xfffffffe
L0003  cmp      w8, #8
L0004  b.ne     L0008
L0005  mov      w0, wzr
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  ldr      x0, [x0, #0x248]
L0009  cbz      x0, L0012
L0010  ldr      x30, [sp], #0x10
L0011  b        HeroAttackCmpt::CheckCanPlaySuperSkill
L0012  bl       ext_00011

; 99314  HeroEntity::IsSuperSkillFullProgress()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x2f0]
L0002  cbz      x0, L0007
L0003  bl       HeroSuperSkillCmpt::GetShowSkillItem
L0004  cbz      x0, L0007
L0005  ldr      x30, [sp], #0x10
L0006  b        BattleSuperSkillItem::get_IsFullProgress
L0007  mov      w0, wzr
L0008  ldr      x30, [sp], #0x10
L0009  ret

; 99315  HeroEntity::GetSoulFormationList()
L0000  ldr      x8, [x0, #0x2f8]
L0001  cbz      x8, L0004
L0002  ldr      x0, [x8, #0x30]
L0003  ret
L0004  mov      x0, xzr
L0005  ret

; 99316  HeroEntity::.ctor(context)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00001
L0005  adrp     x21, ext_00241
L0006  ldrb     w8, [x22, #0xe40]
L0007  ldr      x23, [x23, #0xcc8]
L0008  ldr      x21, [x21, #0x4f8]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xcc8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x4f8]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0xe40]
L0020  ldr      x0, [x23]
L0021  bl       ext_00004
L0022  ldr      x1, [x21]
L0023  mov      x2, xzr
L0024  mov      x21, x0
L0025  bl       ActorAttrImpactMgr::.ctor
L0026  str      x21, [x20, #0x2e8]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  mov      x2, xzr
L0032  ldp      x23, x22, [sp], #0x30
L0033  b        ActorEntity::.ctor

; 99317  HeroEntity::OnCreate(createData)
L0000  sub      sp, sp, #0xa0
L0001  str      x28, [sp, #0x40]
L0002  stp      x27, x26, [sp, #0x50]
L0003  stp      x25, x24, [sp, #0x60]
L0004  stp      x23, x22, [sp, #0x70]
L0005  stp      x21, x20, [sp, #0x80]
L0006  stp      x19, x30, [sp, #0x90]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xe41]
L0009  mov      x20, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0059
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x498]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xe70]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xdd0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00017
L0022  ldr      x0, [x0, #0x958]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00017
L0025  ldr      x0, [x0, #0x980]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00017
L0028  ldr      x0, [x0, #0x960]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00018
L0031  ldr      x0, [x0, #0xb58]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00191
L0034  ldr      x0, [x0, #0xb60]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00202
L0037  ldr      x0, [x0, #0x60]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00001
L0040  ldr      x0, [x0, #0x688]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00137
L0043  ldr      x0, [x0, #0x148]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00241
L0046  ldr      x0, [x0, #0x500]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00241
L0049  ldr      x0, [x0, #0x508]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00241
L0052  ldr      x0, [x0, #0x510]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00241
L0055  ldr      x0, [x0, #0x518]
L0056  bl       ext_00002
L0057  mov      w8, #1
L0058  strb     w8, [x21, #0xe41]
L0059  ldr      x8, [x19, #0x90]
L0060  cbz      x8, L0448
L0061  adrp     x21, ext_00001
L0062  ldr      x21, [x21, #0x688]
L0063  ldr      w22, [x8, #0x24]
L0064  ldr      x0, [x21]
L0065  ldr      w9, [x0, #0xe0]
L0066  cbnz     w9, L0068
L0067  bl       ext_00016
L0068  ldr      x8, [x21]
L0069  cmp      w22, #2
L0070  mov      w9, #0x68
L0071  mov      w10, #0x50
L0072  ldr      x8, [x8, #0xb8]
L0073  csel     x9, x10, x9, eq
L0074  add      x11, sp, #0x10
L0075  mov      x0, x19
L0076  add      x8, x8, x9
L0077  ldr      x9, [x8, #0x10]
L0078  ldr      q0, [x8]
L0079  add      x8, sp, #0x28
L0080  csel     x1, x8, x11, eq
L0081  mov      x2, xzr
L0082  str      x9, [x1, #0x10]
L0083  str      q0, [x1]
L0084  bl       ActorEntity::set_Forward
L0085  cbz      x20, L0448
L0086  ldr      x22, [x20, #0x70]
L0087  cbz      x22, L0448
L0088  ldr      w8, [x22, #0x30]
L0089  add      x9, x19, #0x14c
L0090  adrp     x25, ext_00191
L0091  mov      x0, x19
L0092  str      w8, [x19, #0x28c]
L0093  ldr      w8, [x22, #0x10]
L0094  mov      x2, xzr
L0095  str      w8, [x19, #0x258]
L0096  ldr      w8, [x22, #0x14]
L0097  str      w8, [x19, #0x290]
L0098  ldr      w8, [x22, #0x18]
L0099  str      w8, [x19, #0x288]
L0100  str      w8, [x19, #0x29c]
L0101  ldr      w8, [x22, #0x38]
L0102  str      w8, [x19, #0x2a0]
L0103  ldr      x8, [x22, #0x20]
L0104  str      x8, [x9, #0x158]
L0105  ldr      x8, [x22, #0x28]
L0106  str      x8, [x9]
L0107  ldrb     w1, [x22, #0x34]
L0108  ldr      x25, [x25, #0xe70]
L0109  bl       ActorEntity::set_IsFrozen
L0110  ldr      w8, [x22, #0x38]
L0111  str      w8, [x19, #0x294]
L0112  ldrb     w8, [x22, #0x50]
L0113  strb     w8, [x19, #0x298]
L0114  ldrb     w8, [x22, #0x70]
L0115  strb     w8, [x19, #0x88]
L0116  eor      w8, w8, #1
L0117  strb     w8, [x19, #0x89]
L0118  ldr      x0, [x25]
L0119  bl       ext_00030
L0120  cbz      x0, L0448
L0121  ldr      w1, [x22, #0x10]
L0122  adrp     x26, ext_00018
L0123  adrp     x24, ext_00137
L0124  adrp     x23, ext_00023
L0125  ldr      x26, [x26, #0xb58]
L0126  ldr      x24, [x24, #0x148]
L0127  ldr      x23, [x23, #0x498]
L0128  mov      x2, xzr
L0129  bl       HeroConfigMgr::GetHeroConfig
L0130  str      x0, [x19, #0x260]
L0131  cbz      x0, L0149
L0132  ldr      x0, [x25]
L0133  bl       ext_00030
L0134  cbz      x0, L0448
L0135  ldr      w3, [x19, #0x2a8]
L0136  ldr      w2, [x19, #0x2a4]
L0137  ldr      w1, [x19, #0x258]
L0138  mov      x4, xzr
L0139  bl       HeroConfigMgr::GetHeroModelId
L0140  ldr      x8, [x19, #0x260]
L0141  str      w0, [x19, #0x2ac]
L0142  cbz      x8, L0448
L0143  ldr      w8, [x8, #0x20]
L0144  str      w8, [x19, #0x25c]
L0145  ldrb     w8, [x22, #0x50]
L0146  cbz      w8, L0189
L0147  mov      w20, #1
L0148  b        L0180
L0149  ldr      x0, [x26]
L0150  mov      w1, #1
L0151  bl       ext_00007
L0152  mov      x19, x0
L0153  ldr      w8, [x22, #0x10]
L0154  ldr      x0, [x24]
L0155  add      x1, sp, #8
L0156  str      w8, [sp, #8]
L0157  bl       ext_00040
L0158  cbz      x19, L0448
L0159  mov      x20, x0
L0160  cbz      x0, L0166
L0161  ldr      x8, [x19]
L0162  mov      x0, x20
L0163  ldr      x1, [x8, #0x40]
L0164  bl       ext_00019
L0165  cbz      x0, L0450
L0166  ldr      w8, [x19, #0x18]
L0167  cbz      w8, L0449
L0168  str      x20, [x19, #0x20]
L0169  ldr      x0, [x23]
L0170  adrp     x20, ext_00241
L0171  ldr      w8, [x0, #0xe0]
L0172  ldr      x20, [x20, #0x510]
L0173  cbnz     w8, L0175
L0174  bl       ext_00016
L0175  ldr      x0, [x20]
L0176  mov      x1, x19
L0177  mov      x2, xzr
L0178  bl       ext_00262
L0179  mov      w20, wzr
L0180  mov      w0, w20
L0181  ldp      x19, x30, [sp, #0x90]
L0182  ldp      x21, x20, [sp, #0x80]
L0183  ldp      x23, x22, [sp, #0x70]
L0184  ldp      x25, x24, [sp, #0x60]
L0185  ldp      x27, x26, [sp, #0x50]
L0186  ldr      x28, [sp, #0x40]
L0187  add      sp, sp, #0xa0
L0188  ret
L0189  ldr      x0, [x25]
L0190  bl       ext_00030
L0191  cbz      x0, L0448
L0192  ldr      w2, [x22, #0x30]
L0193  ldr      w1, [x22, #0x10]
L0194  mov      x3, xzr
L0195  bl       HeroConfigMgr::GetHeroStarGrowUpConfig
L0196  str      x0, [x19, #0x280]
L0197  cbnz     x0, L0244
L0198  ldr      x0, [x26]
L0199  mov      w1, #2
L0200  bl       ext_00007
L0201  mov      x20, x0
L0202  ldr      w8, [x22, #0x10]
L0203  ldr      x0, [x24]
L0204  add      x1, sp, #8
L0205  str      w8, [sp, #8]
L0206  bl       ext_00040
L0207  cbz      x20, L0448
L0208  mov      x21, x0
L0209  cbz      x0, L0215
L0210  ldr      x8, [x20]
L0211  mov      x0, x21
L0212  ldr      x1, [x8, #0x40]
L0213  bl       ext_00019
L0214  cbz      x0, L0450
L0215  ldr      w8, [x20, #0x18]
L0216  cbz      w8, L0449
L0217  str      x21, [x20, #0x20]
L0218  ldr      w8, [x22, #0x30]
L0219  ldr      x0, [x24]
L0220  add      x1, sp, #0x4c
L0221  str      w8, [sp, #0x4c]
L0222  bl       ext_00040
L0223  mov      x21, x0
L0224  cbz      x0, L0230
L0225  ldr      x8, [x20]
L0226  mov      x0, x21
L0227  ldr      x1, [x8, #0x40]
L0228  bl       ext_00019
L0229  cbz      x0, L0450
L0230  ldr      w8, [x20, #0x18]
L0231  cmp      w8, #1
L0232  b.ls     L0449
L0233  str      x21, [x20, #0x28]
L0234  ldr      x0, [x23]
L0235  adrp     x21, ext_00241
L0236  ldr      w8, [x0, #0xe0]
L0237  ldr      x21, [x21, #0x500]
L0238  cbnz     w8, L0240
L0239  bl       ext_00016
L0240  ldr      x0, [x21]
L0241  mov      x1, x20
L0242  mov      x2, xzr
L0243  bl       ext_00262
L0244  ldr      x0, [x25]
L0245  bl       ext_00030
L0246  cbz      x0, L0448
L0247  ldr      w4, [x19, #0x2ac]
L0248  ldr      w3, [x22, #0x1c]
L0249  ldr      w2, [x19, #0x28c]
L0250  ldr      w1, [x22, #0x10]
L0251  mov      x5, xzr
L0252  bl       HeroConfigMgr::GetHeroCompositeCfg
L0253  str      x0, [x19, #0x268]
L0254  cbz      x0, L0369
L0255  ldr      x0, [x19, #0x2e8]
L0256  cbz      x0, L0448
L0257  mov      x1, xzr
L0258  bl       ActorAttrImpactMgr::ClearImpact
L0259  ldr      x8, [x19, #0x90]
L0260  cbz      x8, L0448
L0261  ldr      x0, [x8, #0x28]
L0262  cbz      x0, L0448
L0263  ldr      w1, [x22, #0x10]
L0264  mov      x2, xzr
L0265  bl       BattleHeroMgr::GetAllHeroBaseData
L0266  cbz      x0, L0320
L0267  ldr      w8, [x0, #0x28]
L0268  mov      x20, x0
L0269  cmp      w8, #1
L0270  b.lt     L0320
L0271  ldr      x21, [x20, #0x30]
L0272  cbz      x21, L0448
L0273  adrp     x26, ext_00191
L0274  adrp     x27, ext_00202
L0275  adrp     x28, ext_00241
L0276  ldr      x26, [x26, #0xdd0]
L0277  ldr      x27, [x27, #0x60]
L0278  ldr      x28, [x28, #0x518]
L0279  mov      w22, wzr
L0280  ldr      x2, [x26]
L0281  mov      x0, x21
L0282  mov      w1, w22
L0283  bl       ext_00039
L0284  ldr      x8, [x27]
L0285  mov      x24, x0
L0286  mov      x0, x8
L0287  bl       ext_00004
L0288  mov      x1, xzr
L0289  mov      x23, x0
L0290  bl       ResAttrImpactData::.ctor
L0291  cbz      x24, L0448
L0292  cbz      x23, L0448
L0293  ldrh     w8, [x24, #0x10]
L0294  strh     w8, [x23, #0x10]
L0295  ldrb     w8, [x24, #0x12]
L0296  strb     w8, [x23, #0x12]
L0297  ldr      x8, [x24, #0x18]
L0298  str      x8, [x23, #0x18]
L0299  ldr      x0, [x19, #0x2e8]
L0300  cbz      x0, L0448
L0301  mov      x1, x23
L0302  mov      x2, xzr
L0303  bl       ActorAttrImpactMgr::AddAttrImpact
L0304  ldr      x8, [x19]
L0305  mov      x0, x19
L0306  ldp      x9, x1, [x8, #0x1a8]
L0307  blr      x9
L0308  ldrsh    w3, [x23, #0x10]
L0309  ldrb     w4, [x23, #0x12]
L0310  ldr      x5, [x23, #0x18]
L0311  ldr      x1, [x28]
L0312  mov      w2, w0
L0313  mov      x0, x19
L0314  mov      x6, xzr
L0315  bl       ActorEntity::DebugAttrData
L0316  ldr      w8, [x20, #0x28]
L0317  add      w22, w22, #1
L0318  cmp      w22, w8
L0319  b.lt     L0280
L0320  ldr      x0, [x25]
L0321  bl       ext_00030
L0322  ldr      x8, [x19, #0x90]
L0323  cbz      x8, L0448
L0324  ldr      x8, [x8, #0xd8]
L0325  cbz      x8, L0448
L0326  ldr      x8, [x8, #0xb8]
L0327  cbz      x8, L0448
L0328  cbz      x0, L0448
L0329  ldr      w1, [x8, #0x10]
L0330  mov      x2, xzr
L0331  bl       HeroConfigMgr::GetNormalTalentConfigListByIndex
L0332  str      x0, [x19, #0x270]
L0333  ldr      x0, [x25]
L0334  bl       ext_00030
L0335  ldr      x8, [x19, #0x90]
L0336  cbz      x8, L0448
L0337  ldr      x8, [x8, #0xd8]
L0338  cbz      x8, L0448
L0339  cbz      x0, L0448
L0340  ldr      x1, [x8, #0xb8]
L0341  mov      x2, xzr
L0342  bl       HeroConfigMgr::GetSpecialTalentConfigs
L0343  ldr      x8, [x19, #0x90]
L0344  str      x0, [x19, #0x278]
L0345  cbz      x8, L0448
L0346  ldr      x0, [x8, #0x28]
L0347  cbz      x0, L0448
L0348  mov      x1, xzr
L0349  bl       BattleHeroMgr::get_HeroCount
L0350  cbz      w0, L0411
L0351  ldr      x8, [x19, #0x90]
L0352  cbz      x8, L0448
L0353  ldr      x8, [x8, #0x28]
L0354  cbz      x8, L0448
L0355  ldr      x0, [x8, #0x98]
L0356  cbz      x0, L0429
L0357  ldr      x8, [x0]
L0358  adrp     x20, ext_00017
L0359  ldp      x9, x1, [x8, #0x1b8]
L0360  ldr      x20, [x20, #0x980]
L0361  blr      x9
L0362  ldr      x2, [x20]
L0363  mov      w1, w0
L0364  add      x0, sp, #8
L0365  str      xzr, [sp, #8]
L0366  bl       ext_00227
L0367  ldr      x21, [sp, #8]
L0368  b        L0430
L0369  ldr      x0, [x26]
L0370  mov      w1, #2
L0371  bl       ext_00007
L0372  mov      x19, x0
L0373  ldr      w8, [x22, #0x10]
L0374  ldr      x0, [x24]
L0375  add      x1, sp, #8
L0376  str      w8, [sp, #8]
L0377  bl       ext_00040
L0378  cbz      x19, L0448
L0379  mov      x20, x0
L0380  cbz      x0, L0386
L0381  ldr      x8, [x19]
L0382  mov      x0, x20
L0383  ldr      x1, [x8, #0x40]
L0384  bl       ext_00019
L0385  cbz      x0, L0450
L0386  ldr      w8, [x19, #0x18]
L0387  cbz      w8, L0449
L0388  str      x20, [x19, #0x20]
L0389  ldr      w8, [x22, #0x1c]
L0390  ldr      x0, [x24]
L0391  add      x1, sp, #0x4c
L0392  str      w8, [sp, #0x4c]
L0393  bl       ext_00040
L0394  mov      x20, x0
L0395  cbz      x0, L0401
L0396  ldr      x8, [x19]
L0397  mov      x0, x20
L0398  ldr      x1, [x8, #0x40]
L0399  bl       ext_00019
L0400  cbz      x0, L0450
L0401  ldr      w8, [x19, #0x18]
L0402  cmp      w8, #1
L0403  b.ls     L0449
L0404  str      x20, [x19, #0x28]
L0405  ldr      x0, [x23]
L0406  adrp     x20, ext_00241
L0407  ldr      w8, [x0, #0xe0]
L0408  ldr      x20, [x20, #0x508]
L0409  cbnz     w8, L0175
L0410  b        L0174
L0411  ldr      x8, [x19, #0x10]
L0412  cbz      x8, L0448
L0413  ldr      x8, [x8, #0x78]
L0414  cbz      x8, L0440
L0415  adrp     x10, ext_00191
L0416  ldr      x10, [x10, #0xb60]
L0417  ldr      x9, [x8]
L0418  ldr      x8, [x10]
L0419  ldrb     w11, [x9, #0x130]
L0420  ldrb     w10, [x8, #0x130]
L0421  cmp      w11, w10
L0422  b.lo     L0440
L0423  ldr      x9, [x9, #0xc8]
L0424  add      x9, x9, x10, lsl #3
L0425  ldur     x9, [x9, #-8]
L0426  cmp      x9, x8
L0427  b.ne     L0440
L0428  b        L0351
L0429  mov      x21, xzr
L0430  ldr      x8, [x19]
L0431  mov      x0, x19
L0432  and      w22, w21, #0xff
L0433  ldp      x9, x1, [x8, #0x1b8]
L0434  blr      x9
L0435  mov      w20, #1
L0436  cbz      w22, L0180
L0437  lsr      x8, x21, #0x20
L0438  cmp      w0, w8
L0439  b.ne     L0180
L0440  ldr      x8, [x19]
L0441  mov      w1, #1
L0442  mov      x0, x19
L0443  mov      w20, #1
L0444  ldr      x9, [x8, #0x2b8]
L0445  ldr      x2, [x8, #0x2c0]
L0446  blr      x9
L0447  b        L0180
L0448  bl       ext_00011
L0449  bl       ext_00012
L0450  bl       ext_00020
L0451  mov      x1, xzr
L0452  bl       ext_00021

; 99318  HeroEntity::AddSpBuff()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00191
L0004  ldrb     w8, [x20, #0xe42]
L0005  ldr      x21, [x21, #0xe70]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xe70]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xe42]
L0013  ldr      x0, [x21]
L0014  bl       ext_00030
L0015  cbz      x0, L0076
L0016  ldr      w3, [x19, #0x294]
L0017  ldr      w2, [x19, #0x2ac]
L0018  ldr      w1, [x19, #0x258]
L0019  mov      x4, xzr
L0020  bl       HeroConfigMgr::GetHeroSpSkillCfgByStage
L0021  cbz      x0, L0077
L0022  ldr      x8, [x0, #0x28]
L0023  mov      x20, x0
L0024  cbz      x8, L0076
L0025  mov      x21, xzr
L0026  ldr      w9, [x8, #0x18]
L0027  cmp      x21, w9, sxtw
L0028  b.ge     L0047
L0029  cmp      x21, x9
L0030  b.hs     L0080
L0031  add      x9, x8, x21, lsl #2
L0032  ldr      w1, [x9, #0x20]
L0033  cbz      w1, L0044
L0034  ldr      x0, [x19, #0xa0]
L0035  cbz      x0, L0076
L0036  mov      x2, x19
L0037  mov      w3, wzr
L0038  mov      w4, wzr
L0039  mov      w5, wzr
L0040  mov      w6, wzr
L0041  mov      x7, xzr
L0042  bl       BuffManger::AddBuff
L0043  ldr      x8, [x20, #0x28]
L0044  add      x21, x21, #1
L0045  cbnz     x8, L0026
L0046  b        L0076
L0047  ldr      x0, [x19, #0x10]
L0048  cbz      x0, L0076
L0049  mov      x1, xzr
L0050  bl       BattleContext::GetLogicType
L0051  cmp      w0, #4
L0052  b.ne     L0077
L0053  ldr      x8, [x20, #0x30]
L0054  cbz      x8, L0076
L0055  mov      x21, xzr
L0056  ldr      w9, [x8, #0x18]
L0057  cmp      x21, w9, sxtw
L0058  b.ge     L0077
L0059  cmp      x21, x9
L0060  b.hs     L0080
L0061  add      x9, x8, x21, lsl #2
L0062  ldr      w1, [x9, #0x20]
L0063  cbz      w1, L0074
L0064  ldr      x0, [x19, #0xa0]
L0065  cbz      x0, L0076
L0066  mov      x2, x19
L0067  mov      w3, wzr
L0068  mov      w4, wzr
L0069  mov      w5, wzr
L0070  mov      w6, wzr
L0071  mov      x7, xzr
L0072  bl       BuffManger::AddBuff
L0073  ldr      x8, [x20, #0x30]
L0074  add      x21, x21, #1
L0075  cbnz     x8, L0056
L0076  bl       ext_00011
L0077  ldp      x19, x30, [sp, #0x10]
L0078  ldp      x21, x20, [sp], #0x20
L0079  ret
L0080  bl       ext_00012

; 99319  HeroEntity::AddNormalBuff()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe43]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x538]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x548]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xe43]
L0015  ldr      x0, [x19, #0x10]
L0016  cbz      x0, L0058
L0017  mov      x1, xzr
L0018  bl       BattleContext::GetLogicType
L0019  ldr      x8, [x19, #0x50]
L0020  cbz      x8, L0058
L0021  ldr      x8, [x8, #0x70]
L0022  cbz      x8, L0058
L0023  cmp      w0, #4
L0024  mov      w9, #0x80
L0025  mov      w10, #0x78
L0026  csel     x9, x10, x9, eq
L0027  ldr      x20, [x8, x9]
L0028  cbz      x20, L0054
L0029  ldr      w8, [x20, #0x18]
L0030  cmp      w8, #1
L0031  b.lt     L0054
L0032  adrp     x22, ext_00023
L0033  ldr      x22, [x22, #0x548]
L0034  mov      w21, wzr
L0035  ldr      x2, [x22]
L0036  mov      x0, x20
L0037  mov      w1, w21
L0038  bl       ext_00193
L0039  ldr      x8, [x19, #0xa0]
L0040  cbz      x8, L0058
L0041  mov      w1, w0
L0042  mov      x0, x8
L0043  mov      x2, x19
L0044  mov      w3, wzr
L0045  mov      w4, wzr
L0046  mov      w5, wzr
L0047  mov      w6, wzr
L0048  mov      x7, xzr
L0049  bl       BuffManger::AddBuff
L0050  ldr      w8, [x20, #0x18]
L0051  add      w21, w21, #1
L0052  cmp      w21, w8
L0053  b.lt     L0035
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldr      x22, [sp], #0x30
L0057  ret
L0058  bl       ext_00011

; 99320  HeroEntity::AddGlobalBuff()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe44]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x538]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x548]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xe44]
L0015  ldr      x8, [x19, #0x90]
L0016  cbz      x8, L0056
L0017  ldr      x0, [x19, #0x10]
L0018  cbz      x0, L0060
L0019  mov      x1, xzr
L0020  bl       BattleContext::GetLogicType
L0021  ldr      x8, [x19, #0x90]
L0022  cbz      x8, L0060
L0023  ldr      x8, [x8, #0xd8]
L0024  cbz      x8, L0060
L0025  cmp      w0, #4
L0026  mov      w9, #0xf8
L0027  mov      w10, #0xf0
L0028  csel     x9, x10, x9, eq
L0029  ldr      x20, [x8, x9]
L0030  cbz      x20, L0056
L0031  ldr      w8, [x20, #0x18]
L0032  cmp      w8, #1
L0033  b.lt     L0056
L0034  adrp     x22, ext_00023
L0035  ldr      x22, [x22, #0x548]
L0036  mov      w21, wzr
L0037  ldr      x2, [x22]
L0038  mov      x0, x20
L0039  mov      w1, w21
L0040  bl       ext_00193
L0041  ldr      x8, [x19, #0xa0]
L0042  cbz      x8, L0060
L0043  mov      w1, w0
L0044  mov      x0, x8
L0045  mov      x2, x19
L0046  mov      w3, wzr
L0047  mov      w4, wzr
L0048  mov      w5, wzr
L0049  mov      w6, wzr
L0050  mov      x7, xzr
L0051  bl       BuffManger::AddBuff
L0052  ldr      w8, [x20, #0x18]
L0053  add      w21, w21, #1
L0054  cmp      w21, w8
L0055  b.lt     L0037
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  ldr      x22, [sp], #0x30
L0059  ret
L0060  bl       ext_00011

; 99321  HeroEntity::AddSkillBuff(skillIDLst)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xe45]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xf18]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x538]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0x548]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xe45]
L0020  cbz      x19, L0077
L0021  ldr      w8, [x19, #0x18]
L0022  cmp      w8, #1
L0023  b.lt     L0072
L0024  adrp     x23, ext_00191
L0025  adrp     x24, ext_00023
L0026  ldr      x23, [x23, #0xf18]
L0027  ldr      x24, [x24, #0x548]
L0028  mov      w21, wzr
L0029  ldr      x0, [x23]
L0030  bl       ext_00030
L0031  ldr      x2, [x24]
L0032  mov      x22, x0
L0033  mov      x0, x19
L0034  mov      w1, w21
L0035  bl       ext_00193
L0036  cbz      x22, L0077
L0037  mov      w1, w0
L0038  mov      x0, x22
L0039  mov      x2, xzr
L0040  bl       BattleConfigMgr::GetHuiZhangSkillConfig
L0041  cbz      x0, L0068
L0042  ldr      x8, [x0, #0x18]
L0043  mov      x22, x0
L0044  cbz      x8, L0077
L0045  mov      x25, xzr
L0046  ldr      w9, [x8, #0x18]
L0047  cmp      x25, w9, sxtw
L0048  b.ge     L0068
L0049  cmp      x25, x9
L0050  b.hs     L0078
L0051  add      x9, x8, x25, lsl #2
L0052  ldr      w1, [x9, #0x20]
L0053  cmp      w1, #1
L0054  b.lt     L0065
L0055  ldr      x0, [x20, #0xa0]
L0056  cbz      x0, L0077
L0057  mov      x2, x20
L0058  mov      w3, wzr
L0059  mov      w4, wzr
L0060  mov      w5, wzr
L0061  mov      w6, wzr
L0062  mov      x7, xzr
L0063  bl       BuffManger::AddBuff
L0064  ldr      x8, [x22, #0x18]
L0065  add      x25, x25, #1
L0066  cbnz     x8, L0046
L0067  b        L0077
L0068  ldr      w8, [x19, #0x18]
L0069  add      w21, w21, #1
L0070  cmp      w21, w8
L0071  b.lt     L0029
L0072  ldp      x19, x30, [sp, #0x30]
L0073  ldp      x21, x20, [sp, #0x20]
L0074  ldp      x23, x22, [sp, #0x10]
L0075  ldp      x25, x24, [sp], #0x40
L0076  ret
L0077  bl       ext_00011
L0078  bl       ext_00012

; 99322  HeroEntity::AddWeaponSkillBuff()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xe46]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xf18]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa80]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa88]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xe46]
L0019  ldr      x8, [x19, #0x50]
L0020  cbz      x8, L0082
L0021  adrp     x22, ext_00001
L0022  adrp     x23, ext_00191
L0023  ldr      x22, [x22, #0xa88]
L0024  ldr      x23, [x23, #0xf18]
L0025  mov      w20, wzr
L0026  ldr      x8, [x8, #0x70]
L0027  cbz      x8, L0082
L0028  ldr      x0, [x8, #0x40]
L0029  cbz      x0, L0082
L0030  ldr      w8, [x0, #0x18]
L0031  cmp      w20, w8
L0032  b.ge     L0083
L0033  ldr      x2, [x22]
L0034  mov      w1, w20
L0035  bl       ext_00038
L0036  cbz      w0, L0079
L0037  mov      w21, w0
L0038  ldr      x0, [x23]
L0039  bl       ext_00030
L0040  cbz      x0, L0082
L0041  mov      w1, w21
L0042  mov      x2, xzr
L0043  bl       BattleConfigMgr::GetWeaponSkillConfig
L0044  cbz      x0, L0083
L0045  ldr      x8, [x19, #0x260]
L0046  cbz      x8, L0082
L0047  ldrsw    x9, [x0, #0x14]
L0048  mov      x21, x0
L0049  cmp      w9, #6
L0050  b.eq     L0054
L0051  ldr      w8, [x8, #0x20]
L0052  cmp      x8, x9
L0053  b.ne     L0079
L0054  ldr      x8, [x21, #0x18]
L0055  cbz      x8, L0082
L0056  mov      x24, xzr
L0057  ldr      w9, [x8, #0x18]
L0058  cmp      x24, w9, sxtw
L0059  b.ge     L0079
L0060  cmp      x24, x9
L0061  b.hs     L0088
L0062  add      x9, x8, x24, lsl #2
L0063  ldr      w1, [x9, #0x20]
L0064  cmp      w1, #1
L0065  b.lt     L0076
L0066  ldr      x0, [x19, #0xa0]
L0067  cbz      x0, L0082
L0068  mov      x2, x19
L0069  mov      w3, wzr
L0070  mov      w4, wzr
L0071  mov      w5, wzr
L0072  mov      w6, wzr
L0073  mov      x7, xzr
L0074  bl       BuffManger::AddBuff
L0075  ldr      x8, [x21, #0x18]
L0076  add      x24, x24, #1
L0077  cbnz     x8, L0057
L0078  b        L0082
L0079  ldr      x8, [x19, #0x50]
L0080  add      w20, w20, #1
L0081  cbnz     x8, L0026
L0082  bl       ext_00011
L0083  ldp      x19, x30, [sp, #0x30]
L0084  ldp      x21, x20, [sp, #0x20]
L0085  ldp      x23, x22, [sp, #0x10]
L0086  ldr      x24, [sp], #0x40
L0087  ret
L0088  bl       ext_00012

; 99323  HeroEntity::AddXiaYinBuff()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe47]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x538]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x548]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xe47]
L0015  ldr      x8, [x19, #0x50]
L0016  cbz      x8, L0050
L0017  ldr      x8, [x8, #0x70]
L0018  cbz      x8, L0050
L0019  ldr      x20, [x8, #0x58]
L0020  cbz      x20, L0050
L0021  ldr      w8, [x20, #0x18]
L0022  cmp      w8, #1
L0023  b.lt     L0046
L0024  adrp     x22, ext_00023
L0025  ldr      x22, [x22, #0x548]
L0026  mov      w21, wzr
L0027  ldr      x2, [x22]
L0028  mov      x0, x20
L0029  mov      w1, w21
L0030  bl       ext_00193
L0031  ldr      x8, [x19, #0xa0]
L0032  cbz      x8, L0050
L0033  mov      w1, w0
L0034  mov      x0, x8
L0035  mov      x2, x19
L0036  mov      w3, wzr
L0037  mov      w4, wzr
L0038  mov      w5, wzr
L0039  mov      w6, wzr
L0040  mov      x7, xzr
L0041  bl       BuffManger::AddBuff
L0042  ldr      w8, [x20, #0x18]
L0043  add      w21, w21, #1
L0044  cmp      w21, w8
L0045  b.lt     L0027
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  ldr      x22, [sp], #0x30
L0049  ret
L0050  bl       ext_00011

; 99324  HeroEntity::OnDestroy()
L0000  str      x30, [sp, #-0x10]!
L0001  mov      x1, x0
L0002  ldr      x0, [x0, #0x200]
L0003  cbz      x0, L0007
L0004  mov      x2, xzr
L0005  ldr      x30, [sp], #0x10
L0006  b        ActorEntityEventDispatcher::RemoveAllListenerByOwner
L0007  bl       ext_00011

; 99325  HeroEntity::OnEnterMap()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe48]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0026
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0x70]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x520]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x528]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x530]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xdb8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0xdc0]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xe48]
L0026  mov      x0, x19
L0027  mov      x1, xzr
L0028  bl       ActorEntity::AddSkillCaster
L0029  mov      x0, x19
L0030  bl       HeroEntity::AddSpBuff
L0031  mov      x0, x19
L0032  bl       HeroEntity::AddGlobalBuff
L0033  mov      x0, x19
L0034  bl       HeroEntity::AddNormalBuff
L0035  ldr      x8, [x19, #0x50]
L0036  cbz      x8, L0094
L0037  ldr      x8, [x8, #0x70]
L0038  cbz      x8, L0094
L0039  ldr      x1, [x8, #0x48]
L0040  adrp     x20, ext_00241
L0041  adrp     x21, ext_00241
L0042  ldr      x20, [x20, #0x520]
L0043  ldr      x21, [x21, #0x70]
L0044  mov      x0, x19
L0045  bl       HeroEntity::AddSkillBuff
L0046  mov      x0, x19
L0047  bl       HeroEntity::AddWeaponSkillBuff
L0048  mov      x0, x19
L0049  bl       HeroEntity::AddXiaYinBuff
L0050  ldr      x1, [x20]
L0051  mov      x0, x19
L0052  bl       ext_00064
L0053  str      x0, [x19, #0x248]
L0054  ldr      x1, [x21]
L0055  mov      x0, x19
L0056  bl       ext_00064
L0057  str      x0, [x19, #0x250]
L0058  mov      x0, x19
L0059  bl       HeroEntity::CheckAddMoreAnimCmpt
L0060  ldr      x8, [x19, #0x50]
L0061  cbz      x8, L0094
L0062  ldr      x9, [x8, #0x70]
L0063  cbz      x9, L0094
L0064  ldr      x9, [x9, #0x60]
L0065  cbz      x9, L0094
L0066  ldr      w9, [x9, #0x18]
L0067  cmp      w9, #1
L0068  b.lt     L0077
L0069  adrp     x8, ext_00241
L0070  ldr      x8, [x8, #0x530]
L0071  mov      x0, x19
L0072  ldr      x1, [x8]
L0073  bl       ext_00064
L0074  ldr      x8, [x19, #0x50]
L0075  str      x0, [x19, #0x2f0]
L0076  cbz      x8, L0094
L0077  ldr      x8, [x8, #0x70]
L0078  cbz      x8, L0094
L0079  ldr      x8, [x8, #0x68]
L0080  cbz      x8, L0094
L0081  ldr      w8, [x8, #0x18]
L0082  cmp      w8, #1
L0083  b.lt     L0090
L0084  adrp     x8, ext_00241
L0085  ldr      x8, [x8, #0x528]
L0086  mov      x0, x19
L0087  ldr      x1, [x8]
L0088  bl       ext_00064
L0089  str      x0, [x19, #0x2f8]
L0090  ldp      x19, x30, [sp, #0x10]
L0091  mov      w0, #1
L0092  ldp      x21, x20, [sp], #0x20
L0093  ret
L0094  bl       ext_00011

; 99326  HeroEntity::CheckAddMoreAnimCmpt()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe49]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0x390]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x538]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe49]
L0014  mov      x0, x19
L0015  bl       HeroEntity::IsMoreAnimHero
L0016  tbz      w0, #0, L0023
L0017  adrp     x8, ext_00241
L0018  ldr      x8, [x8, #0x538]
L0019  mov      x0, x19
L0020  ldr      x1, [x8]
L0021  bl       ext_00051
L0022  cbz      x0, L0026
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldr      x20, [sp], #0x20
L0025  ret
L0026  adrp     x8, ext_00241
L0027  ldr      x8, [x8, #0x390]
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x1, [x8]
L0031  ldr      x20, [sp], #0x20
L0032  b        ext_00064

; 99327  HeroEntity::get_CurStageEnum()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe4a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0x538]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe4a]
L0011  mov      x0, x19
L0012  bl       HeroEntity::IsMoreAnimHero
L0013  tbz      w0, #0, L0022
L0014  adrp     x8, ext_00241
L0015  ldr      x8, [x8, #0x538]
L0016  mov      x0, x19
L0017  ldr      x1, [x8]
L0018  bl       ext_00051
L0019  cbz      x0, L0023
L0020  ldr      w0, [x0, #0x1c]
L0021  b        L0023
L0022  mov      w0, wzr
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldr      x20, [sp], #0x20
L0025  ret

; 99328  HeroEntity::IsMoreAnimHero()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe4b]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00017
L0008  ldr      x0, [x0, #0x958]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xed0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00017
L0014  ldr      x0, [x0, #0x980]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xed8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xee0]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xe4b]
L0024  ldr      x8, [x19, #0x268]
L0025  cbz      x8, L0067
L0026  adrp     x21, ext_00191
L0027  ldr      x21, [x21, #0xed8]
L0028  ldrb     w1, [x8, #0x48]
L0029  adrp     x20, ext_00017
L0030  add      x0, sp, #8
L0031  ldr      x2, [x21]
L0032  ldr      x20, [x20, #0x980]
L0033  strh     wzr, [sp, #8]
L0034  bl       ext_00256
L0035  ldrh     w8, [sp, #8]
L0036  tst      w8, #0xff
L0037  b.eq     L0048
L0038  ldr      x2, [x20]
L0039  lsr      w1, w8, #8
L0040  add      x0, sp, #8
L0041  str      xzr, [sp, #8]
L0042  bl       ext_00227
L0043  ldr      w8, [sp, #0xc]
L0044  cmp      x8, #1
L0045  b.ne     L0048
L0046  mov      w0, #1
L0047  b        L0068
L0048  ldr      x8, [x19, #0x268]
L0049  cbz      x8, L0067
L0050  ldrb     w1, [x8, #0x48]
L0051  ldr      x2, [x21]
L0052  add      x0, sp, #8
L0053  strh     wzr, [sp, #8]
L0054  bl       ext_00256
L0055  ldrh     w8, [sp, #8]
L0056  tst      w8, #0xff
L0057  b.eq     L0067
L0058  ldr      x2, [x20]
L0059  lsr      w1, w8, #8
L0060  add      x0, sp, #8
L0061  str      xzr, [sp, #8]
L0062  bl       ext_00227
L0063  ldr      w8, [sp, #0xc]
L0064  cmp      x8, #2
L0065  cset     w0, eq
L0066  b        L0068
L0067  mov      w0, wzr
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldp      x21, x20, [sp, #0x10]
L0070  add      sp, sp, #0x30
L0071  ret

; 99329  HeroEntity::OnSetInitHP()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe4c]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xe4c]
L0012  ldr      x8, [x19, #0x10]
L0013  cbz      x8, L0081
L0014  ldr      x0, [x8, #0x78]
L0015  cbz      x0, L0081
L0016  mov      x1, xzr
L0017  bl       BattleLevelLogic::CurBattleType
L0018  cmp      w0, #0xc
L0019  b.eq     L0036
L0020  ldr      x8, [x19, #0x10]
L0021  cbz      x8, L0081
L0022  ldr      x0, [x8, #0x78]
L0023  cbz      x0, L0081
L0024  mov      x1, xzr
L0025  bl       BattleLevelLogic::CurBattleType
L0026  cmp      w0, #0xe
L0027  b.eq     L0036
L0028  ldr      x8, [x19, #0x10]
L0029  cbz      x8, L0081
L0030  ldr      x0, [x8, #0x78]
L0031  cbz      x0, L0081
L0032  mov      x1, xzr
L0033  bl       BattleLevelLogic::CurBattleType
L0034  cmp      w0, #0x13
L0035  b.ne     L0075
L0036  ldr      x8, [x19, #0x90]
L0037  cbz      x8, L0081
L0038  ldr      x9, [x19]
L0039  ldr      x20, [x8, #0x28]
L0040  mov      x0, x19
L0041  ldp      x8, x1, [x9, #0x1a8]
L0042  blr      x8
L0043  cbz      x20, L0081
L0044  mov      w1, w0
L0045  mov      x0, x20
L0046  mov      x2, xzr
L0047  bl       BattleHeroMgr::GetHeroRunData
L0048  cbz      x0, L0075
L0049  adrp     x8, ext_00001
L0050  ldr      x8, [x8, #0xa50]
L0051  mov      x20, x0
L0052  ldp      x22, x21, [x20, #0x30]
L0053  ldr      x0, [x8]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0057
L0056  bl       ext_00016
L0057  mov      w0, wzr
L0058  mov      x1, xzr
L0059  bl       Int128::op_Implicit
L0060  mov      x2, x0
L0061  mov      x3, x1
L0062  mov      x0, x22
L0063  mov      x1, x21
L0064  mov      x4, xzr
L0065  bl       Int128::op_GreaterThan
L0066  tbz      w0, #0, L0075
L0067  ldr      x0, [x19, #0x188]
L0068  cbz      x0, L0081
L0069  ldp      x1, x2, [x20, #0x30]
L0070  ldp      x19, x30, [sp, #0x20]
L0071  ldp      x21, x20, [sp, #0x10]
L0072  mov      x3, xzr
L0073  ldr      x22, [sp], #0x30
L0074  b        ActorData::set_HP
L0075  mov      x0, x19
L0076  ldp      x19, x30, [sp, #0x20]
L0077  ldp      x21, x20, [sp, #0x10]
L0078  mov      x1, xzr
L0079  ldr      x22, [sp], #0x30
L0080  b        ActorEntity::OnSetInitHP
L0081  bl       ext_00011

; 99330  HeroEntity::InitModelAttr()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00241
L0004  ldrb     w8, [x20, #0xe4d]
L0005  ldr      x21, [x21, #0x3a0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x3a0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xe4d]
L0013  ldr      x0, [x21]
L0014  bl       ext_00030
L0015  cbz      x0, L0044
L0016  ldr      w1, [x19, #0x2ac]
L0017  mov      x2, xzr
L0018  bl       ModelConfigMgr::GetModelConfig
L0019  cbz      x0, L0041
L0020  ldr      x8, [x19, #0x190]
L0021  cbz      x8, L0044
L0022  ldr      x9, [x0, #0x28]
L0023  mov      x20, x0
L0024  str      x9, [x8, #0x58]
L0025  ldr      x8, [x19, #0x190]
L0026  cbz      x8, L0044
L0027  ldr      x9, [x20, #0x30]
L0028  str      x9, [x8, #0x60]
L0029  ldr      x0, [x19, #0x190]
L0030  cbz      x0, L0044
L0031  ldr      x1, [x20, #0x18]
L0032  mov      x2, xzr
L0033  bl       ActorConfigData::set_CapusRadius
L0034  ldr      x0, [x19, #0x190]
L0035  cbz      x0, L0044
L0036  ldr      x1, [x20, #0x20]
L0037  ldp      x19, x30, [sp, #0x10]
L0038  mov      x2, xzr
L0039  ldp      x21, x20, [sp], #0x20
L0040  b        ActorConfigData::set_CapusHeight
L0041  ldp      x19, x30, [sp, #0x10]
L0042  ldp      x21, x20, [sp], #0x20
L0043  ret
L0044  bl       ext_00011

; 99331  HeroEntity::AfterCreated()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe4e]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x540]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa80]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa88]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xe4e]
L0018  str      xzr, [sp, #8]
L0019  ldrb     w8, [x19, #0x298]
L0020  cbnz     w8, L0099
L0021  mov      x0, x19
L0022  bl       HeroEntity::ProcessHeroBornDataChange
L0023  mov      x0, x19
L0024  bl       HeroEntity::LearnBornSkillOrBuff
L0025  ldr      x8, [x19, #0x90]
L0026  cbz      x8, L0083
L0027  ldr      x8, [x8, #0x28]
L0028  cbz      x8, L0083
L0029  ldr      x20, [x8, #0xa8]
L0030  cbz      x20, L0083
L0031  ldr      w8, [x20, #0x18]
L0032  adrp     x22, ext_00001
L0033  ldr      x22, [x22, #0xa88]
L0034  cmp      w8, #1
L0035  b.lt     L0049
L0036  mov      w21, wzr
L0037  ldr      x2, [x22]
L0038  mov      x0, x20
L0039  mov      w1, w21
L0040  bl       ext_00038
L0041  mov      w1, w0
L0042  mov      x0, x19
L0043  mov      x2, xzr
L0044  bl       ActorEntity::ProcessLibrarySkill
L0045  ldr      w8, [x20, #0x18]
L0046  add      w21, w21, #1
L0047  cmp      w21, w8
L0048  b.lt     L0037
L0049  ldr      x8, [x19, #0x90]
L0050  cbz      x8, L0083
L0051  ldr      x8, [x8, #0x28]
L0052  cbz      x8, L0083
L0053  ldr      x9, [x19]
L0054  ldr      x20, [x8, #0xb0]
L0055  mov      x0, x19
L0056  ldp      x8, x1, [x9, #0x1a8]
L0057  blr      x8
L0058  cbz      x20, L0083
L0059  adrp     x8, ext_00241
L0060  ldr      x8, [x8, #0x540]
L0061  mov      w1, w0
L0062  add      x2, sp, #8
L0063  mov      x0, x20
L0064  ldr      x3, [x8]
L0065  bl       ext_00032
L0066  tbz      w0, #0, L0084
L0067  ldr      x0, [sp, #8]
L0068  cbz      x0, L0083
L0069  mov      w20, wzr
L0070  ldr      w8, [x0, #0x18]
L0071  cmp      w20, w8
L0072  b.ge     L0084
L0073  ldr      x2, [x22]
L0074  mov      w1, w20
L0075  bl       ext_00038
L0076  mov      w1, w0
L0077  mov      x0, x19
L0078  mov      x2, xzr
L0079  bl       ActorEntity::ProcessLibrarySkill
L0080  ldr      x0, [sp, #8]
L0081  add      w20, w20, #1
L0082  cbnz     x0, L0070
L0083  bl       ext_00011
L0084  ldr      x8, [x19, #0x268]
L0085  cbz      x8, L0083
L0086  ldr      w1, [x8, #0x28]
L0087  mov      x0, x19
L0088  mov      x2, xzr
L0089  bl       ActorEntity::ProcessLibrarySkill
L0090  mov      x0, x19
L0091  bl       HeroEntity::ProcessHeroTriggerAddBuffOrSkill
L0092  ldr      x0, [x19, #0xa0]
L0093  cbz      x0, L0083
L0094  ldrb     w8, [x19, #0x89]
L0095  mov      x2, xzr
L0096  cmp      w8, #0
L0097  cset     w1, eq
L0098  bl       BuffManger::PauseBuffTime
L0099  ldp      x19, x30, [sp, #0x20]
L0100  ldp      x21, x20, [sp, #0x10]
L0101  ldr      x22, [sp], #0x30
L0102  ret

; 99332  HeroEntity::OnInitActorAttr()
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xe4f]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0112
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xcc8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x990]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x148]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00191
L0024  ldr      x0, [x0, #0xe70]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0x3d8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xce0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00191
L0033  ldr      x0, [x0, #0xea8]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00137
L0036  ldr      x0, [x0, #0xe50]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00191
L0039  ldr      x0, [x0, #0xdd0]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00001
L0042  ldr      x0, [x0, #0xce8]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00202
L0045  ldr      x0, [x0, #0x3e0]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00137
L0048  ldr      x0, [x0, #0xe58]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00191
L0051  ldr      x0, [x0, #0xb60]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00202
L0054  ldr      x0, [x0, #0x60]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00241
L0057  ldr      x0, [x0, #0x558]
L0058  bl       ext_00002
L0059  adrp     x0, ext_00241
L0060  ldr      x0, [x0, #0x560]
L0061  bl       ext_00002
L0062  adrp     x0, ext_00241
L0063  ldr      x0, [x0, #0x568]
L0064  bl       ext_00002
L0065  adrp     x0, ext_00241
L0066  ldr      x0, [x0, #0x570]
L0067  bl       ext_00002
L0068  adrp     x0, ext_00241
L0069  ldr      x0, [x0, #0x578]
L0070  bl       ext_00002
L0071  adrp     x0, ext_00241
L0072  ldr      x0, [x0, #0x580]
L0073  bl       ext_00002
L0074  adrp     x0, ext_00241
L0075  ldr      x0, [x0, #0x588]
L0076  bl       ext_00002
L0077  adrp     x0, ext_00241
L0078  ldr      x0, [x0, #0x590]
L0079  bl       ext_00002
L0080  adrp     x0, ext_00241
L0081  ldr      x0, [x0, #0x598]
L0082  bl       ext_00002
L0083  adrp     x0, ext_00241
L0084  ldr      x0, [x0, #0x5a0]
L0085  bl       ext_00002
L0086  adrp     x0, ext_00241
L0087  ldr      x0, [x0, #0x5a8]
L0088  bl       ext_00002
L0089  adrp     x0, ext_00241
L0090  ldr      x0, [x0, #0x5b0]
L0091  bl       ext_00002
L0092  adrp     x0, ext_00241
L0093  ldr      x0, [x0, #0x5b8]
L0094  bl       ext_00002
L0095  adrp     x0, ext_00241
L0096  ldr      x0, [x0, #0x5c0]
L0097  bl       ext_00002
L0098  adrp     x0, ext_00241
L0099  ldr      x0, [x0, #0x5c8]
L0100  bl       ext_00002
L0101  adrp     x0, ext_00241
L0102  ldr      x0, [x0, #0x5d0]
L0103  bl       ext_00002
L0104  adrp     x0, ext_00241
L0105  ldr      x0, [x0, #0x5d8]
L0106  bl       ext_00002
L0107  adrp     x0, ext_00241
L0108  ldr      x0, [x0, #0x5e0]
L0109  bl       ext_00002
L0110  mov      w8, #1
L0111  strb     w8, [x20, #0xe4f]
L0112  str      xzr, [sp, #8]
L0113  adrp     x25, ext_00001
L0114  ldrb     w8, [x19, #0x298]
L0115  ldr      x25, [x25, #0xcc8]
L0116  cbz      w8, L0168
L0117  ldr      x0, [x25]
L0118  adrp     x20, ext_00241
L0119  adrp     x21, ext_00202
L0120  ldr      x20, [x20, #0x5c0]
L0121  ldr      x21, [x21, #0x148]
L0122  bl       ext_00004
L0123  ldr      x1, [x20]
L0124  mov      x2, xzr
L0125  mov      x20, x0
L0126  bl       ActorAttrImpactMgr::.ctor
L0127  ldr      x0, [x21]
L0128  bl       ext_00030
L0129  cbz      x0, L0737
L0130  ldr      w1, [x19, #0x258]
L0131  mov      x2, xzr
L0132  bl       SmallGameConfigMgr::GetSmallGameHeroConfig
L0133  cbz      x0, L0737
L0134  ldr      x8, [x0, #0x18]
L0135  mov      x21, x0
L0136  cbz      x8, L0737
L0137  adrp     x24, ext_00241
L0138  ldr      x24, [x24, #0x590]
L0139  mov      w23, wzr
L0140  ldr      w9, [x8, #0x18]
L0141  cmp      w23, w9
L0142  b.ge     L0723
L0143  b.hs     L0738
L0144  cbz      x20, L0737
L0145  add      x8, x8, w23, sxtw #3
L0146  ldr      x22, [x8, #0x20]
L0147  mov      x0, x20
L0148  mov      x2, xzr
L0149  mov      x1, x22
L0150  bl       ActorAttrImpactMgr::AddAttrImpact
L0151  ldr      x8, [x19]
L0152  mov      x0, x19
L0153  ldp      x9, x1, [x8, #0x1a8]
L0154  blr      x9
L0155  cbz      x22, L0737
L0156  ldrsh    w3, [x22, #0x10]
L0157  ldrb     w4, [x22, #0x12]
L0158  ldr      x5, [x22, #0x18]
L0159  ldr      x1, [x24]
L0160  mov      w2, w0
L0161  mov      x0, x19
L0162  mov      x6, xzr
L0163  bl       ActorEntity::DebugAttrData
L0164  ldr      x8, [x21, #0x18]
L0165  add      w23, w23, #1
L0166  cbnz     x8, L0140
L0167  b        L0737
L0168  ldr      x8, [x19, #0x10]
L0169  cbz      x8, L0737
L0170  ldrb     w8, [x8, #0x50]
L0171  cbz      w8, L0221
L0172  ldr      x0, [x25]
L0173  adrp     x20, ext_00241
L0174  ldr      x20, [x20, #0x5b0]
L0175  bl       ext_00004
L0176  ldr      x1, [x20]
L0177  mov      x2, xzr
L0178  mov      x20, x0
L0179  bl       ActorAttrImpactMgr::.ctor
L0180  ldr      x8, [x19, #0x260]
L0181  cbz      x8, L0216
L0182  adrp     x23, ext_00241
L0183  ldr      x23, [x23, #0x5e0]
L0184  mov      x22, xzr
L0185  ldr      x8, [x8, #0x18]
L0186  cbz      x8, L0737
L0187  ldr      w9, [x8, #0x18]
L0188  cmp      w22, w9
L0189  b.ge     L0216
L0190  cmp      w22, w9
L0191  b.hs     L0738
L0192  cbz      x20, L0737
L0193  add      x8, x8, x22, lsl #3
L0194  ldr      x21, [x8, #0x20]
L0195  mov      x0, x20
L0196  mov      x2, xzr
L0197  mov      x1, x21
L0198  bl       ActorAttrImpactMgr::AddAttrImpact
L0199  ldr      x8, [x19]
L0200  mov      x0, x19
L0201  ldp      x9, x1, [x8, #0x1a8]
L0202  blr      x9
L0203  cbz      x21, L0737
L0204  ldrsh    w3, [x21, #0x10]
L0205  ldrb     w4, [x21, #0x12]
L0206  ldr      x5, [x21, #0x18]
L0207  ldr      x1, [x23]
L0208  mov      w2, w0
L0209  mov      x0, x19
L0210  mov      x6, xzr
L0211  bl       ActorEntity::DebugAttrData
L0212  ldr      x8, [x19, #0x260]
L0213  add      x22, x22, #1
L0214  cbnz     x8, L0185
L0215  b        L0737
L0216  ldr      x0, [x19, #0x188]
L0217  cbz      x0, L0737
L0218  mov      x1, x20
L0219  mov      x2, xzr
L0220  bl       ActorData::RegAttrImpact
L0221  ldr      x0, [x19, #0x188]
L0222  cbz      x0, L0737
L0223  ldr      x1, [x19, #0x2e8]
L0224  adrp     x20, ext_00241
L0225  ldr      x20, [x20, #0x5c8]
L0226  mov      x2, xzr
L0227  bl       ActorData::RegAttrImpact
L0228  ldr      x0, [x25]
L0229  bl       ext_00004
L0230  ldr      x1, [x20]
L0231  mov      x2, xzr
L0232  mov      x20, x0
L0233  bl       ActorAttrImpactMgr::.ctor
L0234  ldr      x8, [x19, #0x268]
L0235  str      x20, [x19, #0x300]
L0236  cbz      x8, L0274
L0237  ldr      x21, [x8, #0x20]
L0238  cbz      x21, L0737
L0239  ldr      w8, [x21, #0x18]
L0240  cmp      w8, #1
L0241  b.lt     L0274
L0242  adrp     x23, ext_00241
L0243  ldr      x23, [x23, #0x568]
L0244  mov      w22, wzr
L0245  cmp      w22, w8
L0246  b.hs     L0738
L0247  add      x8, x21, w22, sxtw #3
L0248  ldr      x20, [x8, #0x20]
L0249  cbz      x20, L0737
L0250  ldrsh    w8, [x20, #0x10]
L0251  cmp      w8, #1
L0252  b.lt     L0270
L0253  ldr      x0, [x19, #0x300]
L0254  cbz      x0, L0737
L0255  mov      x1, x20
L0256  mov      x2, xzr
L0257  bl       ActorAttrImpactMgr::AddAttrImpact
L0258  ldr      x8, [x19]
L0259  mov      x0, x19
L0260  ldp      x9, x1, [x8, #0x1a8]
L0261  blr      x9
L0262  ldrsh    w3, [x20, #0x10]
L0263  ldrb     w4, [x20, #0x12]
L0264  ldr      x5, [x20, #0x18]
L0265  ldr      x1, [x23]
L0266  mov      w2, w0
L0267  mov      x0, x19
L0268  mov      x6, xzr
L0269  bl       ActorEntity::DebugAttrData
L0270  ldr      w8, [x21, #0x18]
L0271  add      w22, w22, #1
L0272  cmp      w22, w8
L0273  b.lt     L0245
L0274  ldr      x0, [x19, #0x188]
L0275  cbz      x0, L0737
L0276  ldr      x1, [x19, #0x300]
L0277  adrp     x20, ext_00241
L0278  ldr      x20, [x20, #0x578]
L0279  mov      x2, xzr
L0280  bl       ActorData::RegAttrImpact
L0281  ldr      x0, [x25]
L0282  bl       ext_00004
L0283  ldr      x1, [x20]
L0284  mov      x2, xzr
L0285  mov      x20, x0
L0286  bl       ActorAttrImpactMgr::.ctor
L0287  ldr      x8, [x19, #0x90]
L0288  cbz      x8, L0737
L0289  ldr      x8, [x8, #0xd8]
L0290  cbz      x8, L0737
L0291  ldr      w9, [x8, #0xc0]
L0292  cmp      w9, #1
L0293  b.lt     L0346
L0294  ldr      x21, [x8, #0xc8]
L0295  cbz      x21, L0737
L0296  ldr      w8, [x21, #0x18]
L0297  cmp      w8, #1
L0298  b.lt     L0346
L0299  adrp     x26, ext_00191
L0300  adrp     x27, ext_00202
L0301  adrp     x28, ext_00241
L0302  ldr      x26, [x26, #0xdd0]
L0303  ldr      x27, [x27, #0x60]
L0304  ldr      x28, [x28, #0x5a0]
L0305  mov      w22, wzr
L0306  ldr      x2, [x26]
L0307  mov      x0, x21
L0308  mov      w1, w22
L0309  bl       ext_00039
L0310  ldr      x8, [x27]
L0311  mov      x24, x0
L0312  mov      x0, x8
L0313  bl       ext_00004
L0314  mov      x1, xzr
L0315  mov      x23, x0
L0316  bl       ResAttrImpactData::.ctor
L0317  cbz      x24, L0737
L0318  cbz      x23, L0737
L0319  ldrh     w8, [x24, #0x10]
L0320  strh     w8, [x23, #0x10]
L0321  ldrb     w8, [x24, #0x12]
L0322  strb     w8, [x23, #0x12]
L0323  ldr      x8, [x24, #0x18]
L0324  str      x8, [x23, #0x18]
L0325  cbz      x20, L0737
L0326  mov      x0, x20
L0327  mov      x1, x23
L0328  mov      x2, xzr
L0329  bl       ActorAttrImpactMgr::AddAttrImpact
L0330  ldr      x8, [x19]
L0331  mov      x0, x19
L0332  ldp      x9, x1, [x8, #0x1a8]
L0333  blr      x9
L0334  ldrsh    w3, [x23, #0x10]
L0335  ldrb     w4, [x23, #0x12]
L0336  ldr      x5, [x23, #0x18]
L0337  ldr      x1, [x28]
L0338  mov      w2, w0
L0339  mov      x0, x19
L0340  mov      x6, xzr
L0341  bl       ActorEntity::DebugAttrData
L0342  ldr      w8, [x21, #0x18]
L0343  add      w22, w22, #1
L0344  cmp      w22, w8
L0345  b.lt     L0306
L0346  ldr      x0, [x19, #0x188]
L0347  cbz      x0, L0737
L0348  mov      x1, x20
L0349  mov      x2, xzr
L0350  bl       ActorData::RegAttrImpact
L0351  ldr      x0, [x19, #0x10]
L0352  cbz      x0, L0737
L0353  mov      x1, xzr
L0354  bl       BattleContext::IsSeasonChapterType
L0355  tbnz     w0, #0, L0423
L0356  ldr      x0, [x25]
L0357  adrp     x20, ext_00241
L0358  ldr      x20, [x20, #0x570]
L0359  bl       ext_00004
L0360  ldr      x1, [x20]
L0361  mov      x2, xzr
L0362  mov      x20, x0
L0363  bl       ActorAttrImpactMgr::.ctor
L0364  ldr      x0, [x19, #0x270]
L0365  cbz      x0, L0737
L0366  adrp     x22, ext_00137
L0367  adrp     x23, ext_00241
L0368  ldr      x22, [x22, #0xe58]
L0369  ldr      x23, [x23, #0x598]
L0370  mov      w21, wzr
L0371  ldr      w8, [x0, #0x18]
L0372  cmp      w21, w8
L0373  b.ge     L0418
L0374  ldr      x2, [x22]
L0375  mov      w1, w21
L0376  bl       ext_00039
L0377  cbz      x0, L0737
L0378  ldr      x24, [x0, #0x18]
L0379  cbz      x24, L0737
L0380  ldr      w8, [x24, #0x18]
L0381  cmp      w8, #1
L0382  b.lt     L0414
L0383  mov      w26, wzr
L0384  cmp      w26, w8
L0385  b.hs     L0738
L0386  cbz      x20, L0737
L0387  add      x8, x24, w26, sxtw #3
L0388  add      x27, x8, #0x20
L0389  ldr      x1, [x27]
L0390  mov      x0, x20
L0391  mov      x2, xzr
L0392  bl       ActorAttrImpactMgr::AddAttrImpact
L0393  ldr      x8, [x19]
L0394  mov      x0, x19
L0395  ldp      x9, x1, [x8, #0x1a8]
L0396  blr      x9
L0397  ldr      w8, [x24, #0x18]
L0398  cmp      w26, w8
L0399  b.hs     L0738
L0400  ldr      x8, [x27]
L0401  cbz      x8, L0737
L0402  ldrsh    w3, [x8, #0x10]
L0403  ldrb     w4, [x8, #0x12]
L0404  ldr      x5, [x8, #0x18]
L0405  ldr      x1, [x23]
L0406  mov      w2, w0
L0407  mov      x0, x19
L0408  mov      x6, xzr
L0409  bl       ActorEntity::DebugAttrData
L0410  ldr      w8, [x24, #0x18]
L0411  add      w26, w26, #1
L0412  cmp      w26, w8
L0413  b.lt     L0384
L0414  ldr      x0, [x19, #0x270]
L0415  add      w21, w21, #1
L0416  cbnz     x0, L0371
L0417  b        L0737
L0418  ldr      x0, [x19, #0x188]
L0419  cbz      x0, L0737
L0420  mov      x1, x20
L0421  mov      x2, xzr
L0422  bl       ActorData::RegAttrImpact
L0423  ldr      x0, [x25]
L0424  adrp     x20, ext_00241
L0425  ldr      x20, [x20, #0x5d8]
L0426  bl       ext_00004
L0427  ldr      x1, [x20]
L0428  mov      x2, xzr
L0429  mov      x20, x0
L0430  bl       ActorAttrImpactMgr::.ctor
L0431  ldr      x0, [x19, #0x278]
L0432  cbz      x0, L0498
L0433  adrp     x23, ext_00202
L0434  adrp     x24, ext_00241
L0435  ldr      x23, [x23, #0x3e0]
L0436  ldr      x24, [x24, #0x558]
L0437  mov      w21, wzr
L0438  ldr      w8, [x0, #0x18]
L0439  cmp      w21, w8
L0440  b.ge     L0498
L0441  ldr      x2, [x23]
L0442  mov      w1, w21
L0443  bl       ext_00039
L0444  cbz      x0, L0737
L0445  ldr      x8, [x0, #0x18]
L0446  cbz      x8, L0494
L0447  ldr      x0, [x19, #0x278]
L0448  cbz      x0, L0737
L0449  mov      x26, xzr
L0450  ldr      x2, [x23]
L0451  mov      w1, w21
L0452  bl       ext_00039
L0453  cbz      x0, L0737
L0454  ldr      x8, [x0, #0x18]
L0455  cbz      x8, L0737
L0456  ldr      w8, [x8, #0x18]
L0457  cmp      w26, w8
L0458  b.ge     L0494
L0459  ldr      x0, [x19, #0x278]
L0460  cbz      x0, L0737
L0461  ldr      x2, [x23]
L0462  mov      w1, w21
L0463  bl       ext_00039
L0464  cbz      x0, L0737
L0465  ldr      x8, [x0, #0x18]
L0466  cbz      x8, L0737
L0467  ldr      w9, [x8, #0x18]
L0468  cmp      w26, w9
L0469  b.hs     L0738
L0470  cbz      x20, L0737
L0471  add      x8, x8, x26, lsl #3
L0472  ldr      x22, [x8, #0x20]
L0473  mov      x0, x20
L0474  mov      x2, xzr
L0475  mov      x1, x22
L0476  bl       ActorAttrImpactMgr::AddAttrImpact
L0477  ldr      x8, [x19]
L0478  mov      x0, x19
L0479  ldp      x9, x1, [x8, #0x1a8]
L0480  blr      x9
L0481  cbz      x22, L0737
L0482  ldrsh    w3, [x22, #0x10]
L0483  ldrb     w4, [x22, #0x12]
L0484  ldr      x5, [x22, #0x18]
L0485  ldr      x1, [x24]
L0486  mov      w2, w0
L0487  mov      x0, x19
L0488  mov      x6, xzr
L0489  bl       ActorEntity::DebugAttrData
L0490  ldr      x0, [x19, #0x278]
L0491  add      x26, x26, #1
L0492  cbnz     x0, L0450
L0493  b        L0737
L0494  ldr      x0, [x19, #0x278]
L0495  add      w21, w21, #1
L0496  cbnz     x0, L0438
L0497  b        L0737
L0498  ldr      x0, [x19, #0x188]
L0499  cbz      x0, L0737
L0500  adrp     x21, ext_00241
L0501  ldr      x21, [x21, #0x588]
L0502  mov      x1, x20
L0503  mov      x2, xzr
L0504  bl       ActorData::RegAttrImpact
L0505  ldr      x0, [x25]
L0506  bl       ext_00004
L0507  ldr      x1, [x21]
L0508  mov      x2, xzr
L0509  mov      x20, x0
L0510  bl       ActorAttrImpactMgr::.ctor
L0511  ldr      x8, [x19, #0x260]
L0512  cbz      x8, L0558
L0513  adrp     x9, ext_00191
L0514  ldr      x9, [x9, #0xe70]
L0515  ldr      w21, [x8, #0x20]
L0516  ldr      x0, [x9]
L0517  bl       ext_00030
L0518  cbz      x0, L0737
L0519  mov      w1, w21
L0520  mov      x2, xzr
L0521  bl       HeroConfigMgr::GetHeroProfessionConfig
L0522  cbz      x0, L0558
L0523  ldr      x8, [x0, #0x18]
L0524  mov      x21, x0
L0525  cbz      x8, L0737
L0526  adrp     x24, ext_00241
L0527  ldr      x24, [x24, #0x580]
L0528  mov      x23, xzr
L0529  ldr      w9, [x8, #0x18]
L0530  cmp      w23, w9
L0531  b.ge     L0558
L0532  cmp      w23, w9
L0533  b.hs     L0738
L0534  cbz      x20, L0737
L0535  add      x8, x8, x23, lsl #3
L0536  ldr      x22, [x8, #0x20]
L0537  mov      x0, x20
L0538  mov      x2, xzr
L0539  mov      x1, x22
L0540  bl       ActorAttrImpactMgr::AddAttrImpact
L0541  ldr      x8, [x19]
L0542  mov      x0, x19
L0543  ldp      x9, x1, [x8, #0x1a8]
L0544  blr      x9
L0545  cbz      x22, L0737
L0546  ldrsh    w3, [x22, #0x10]
L0547  ldrb     w4, [x22, #0x12]
L0548  ldr      x5, [x22, #0x18]
L0549  ldr      x1, [x24]
L0550  mov      w2, w0
L0551  mov      x0, x19
L0552  mov      x6, xzr
L0553  bl       ActorEntity::DebugAttrData
L0554  ldr      x8, [x21, #0x18]
L0555  add      x23, x23, #1
L0556  cbnz     x8, L0529
L0557  b        L0737
L0558  ldr      x0, [x19, #0x188]
L0559  cbz      x0, L0737
L0560  adrp     x21, ext_00241
L0561  ldr      x21, [x21, #0x5d0]
L0562  mov      x1, x20
L0563  mov      x2, xzr
L0564  bl       ActorData::RegAttrImpact
L0565  ldr      x0, [x25]
L0566  bl       ext_00004
L0567  ldr      x1, [x21]
L0568  mov      x2, xzr
L0569  mov      x20, x0
L0570  bl       ActorAttrImpactMgr::.ctor
L0571  ldr      x8, [x19, #0x90]
L0572  cbz      x8, L0737
L0573  adrp     x29, ext_00001
L0574  adrp     x23, ext_00241
L0575  adrp     x28, ext_00191
L0576  adrp     x27, ext_00001
L0577  adrp     x26, ext_00241
L0578  adrp     x24, ext_00001
L0579  ldr      x29, [x29, #0xce8]
L0580  ldr      x23, [x23, #0x560]
L0581  ldr      x28, [x28, #0xb60]
L0582  ldr      x27, [x27, #0x990]
L0583  ldr      x26, [x26, #0x5a8]
L0584  ldr      x24, [x24, #0x698]
L0585  mov      w21, wzr
L0586  ldr      x0, [x8, #0xa0]
L0587  cbz      x0, L0737
L0588  ldr      w8, [x0, #0x18]
L0589  cmp      w21, w8
L0590  b.ge     L0617
L0591  ldr      x2, [x29]
L0592  mov      w1, w21
L0593  bl       ext_00039
L0594  cbz      x20, L0737
L0595  mov      x22, x0
L0596  mov      x0, x20
L0597  mov      x1, x22
L0598  mov      x2, xzr
L0599  bl       ActorAttrImpactMgr::AddAttrImpact
L0600  ldr      x8, [x19]
L0601  mov      x0, x19
L0602  ldp      x9, x1, [x8, #0x1a8]
L0603  blr      x9
L0604  cbz      x22, L0737
L0605  ldrsh    w3, [x22, #0x10]
L0606  ldrb     w4, [x22, #0x12]
L0607  ldr      x5, [x22, #0x18]
L0608  ldr      x1, [x23]
L0609  mov      w2, w0
L0610  mov      x0, x19
L0611  mov      x6, xzr
L0612  bl       ActorEntity::DebugAttrData
L0613  ldr      x8, [x19, #0x90]
L0614  add      w21, w21, #1
L0615  cbnz     x8, L0586
L0616  b        L0737
L0617  ldr      x0, [x19, #0x188]
L0618  cbz      x0, L0737
L0619  mov      x1, x20
L0620  mov      x2, xzr
L0621  bl       ActorData::RegAttrImpact
L0622  ldr      x0, [x19, #0x188]
L0623  cbz      x0, L0737
L0624  ldr      x8, [x0, #0x28]
L0625  cbz      x8, L0737
L0626  ldr      w1, [x8, #0x1c0]
L0627  mov      x2, xzr
L0628  bl       ActorData::set_CurMagazinesNum
L0629  ldr      x8, [x19, #0x10]
L0630  cbz      x8, L0737
L0631  ldr      x8, [x8, #0x78]
L0632  cbz      x8, L0728
L0633  ldr      x10, [x8]
L0634  ldr      x9, [x28]
L0635  ldrb     w12, [x10, #0x130]
L0636  ldrb     w11, [x9, #0x130]
L0637  cmp      w12, w11
L0638  b.lo     L0728
L0639  ldr      x10, [x10, #0xc8]
L0640  add      x10, x10, x11, lsl #3
L0641  ldur     x10, [x10, #-8]
L0642  cmp      x10, x9
L0643  csel     x22, x8, xzr, eq
L0644  b.ne     L0728
L0645  ldr      x0, [x27]
L0646  bl       ext_00030
L0647  cbz      x22, L0737
L0648  cbz      x0, L0737
L0649  ldr      w1, [x19, #0x28c]
L0650  ldrb     w2, [x22, #0xd8]
L0651  mov      x3, xzr
L0652  bl       PVPConfigMgr::GetPvpHpRatioConfig
L0653  cbz      x0, L0728
L0654  mov      x21, x0
L0655  ldr      x0, [x25]
L0656  bl       ext_00004
L0657  ldr      x1, [x26]
L0658  mov      x2, xzr
L0659  mov      x20, x0
L0660  bl       ActorAttrImpactMgr::.ctor
L0661  ldr      x8, [x22, #0xa0]
L0662  cbz      x8, L0737
L0663  ldr      w8, [x8, #0x44]
L0664  sub      w22, w8, #1
L0665  cmp      w22, #4
L0666  b.hi     L0728
L0667  ldr      x8, [x19, #0x10]
L0668  cbz      x8, L0737
L0669  ldr      x0, [x8, #0x78]
L0670  cbz      x0, L0737
L0671  mov      x1, xzr
L0672  bl       BattleLevelLogic::GetChapterType
L0673  cmp      w0, #0xc
L0674  b.eq     L0683
L0675  ldr      x8, [x19, #0x10]
L0676  cbz      x8, L0737
L0677  ldr      x0, [x8, #0x78]
L0678  cbz      x0, L0737
L0679  mov      x1, xzr
L0680  bl       BattleLevelLogic::CurBattleType
L0681  cmp      w0, #0xe
L0682  b.ne     L0684
L0683  mov      w22, #4
L0684  ldr      x8, [x21, #0x18]
L0685  cbz      x8, L0737
L0686  ldr      w9, [x8, #0x18]
L0687  cmp      w22, w9
L0688  b.hs     L0738
L0689  cbz      x20, L0737
L0690  add      x8, x8, w22, sxtw #3
L0691  ldr      x21, [x8, #0x20]
L0692  mov      w1, #2
L0693  mov      w2, #3
L0694  mov      x0, x20
L0695  mov      x3, x21
L0696  mov      x4, xzr
L0697  bl       ActorAttrImpactMgr::AddAttrImpact
L0698  ldr      x0, [x24]
L0699  str      x21, [sp, #8]
L0700  ldr      w8, [x0, #0xe0]
L0701  cbnz     w8, L0703
L0702  bl       ext_00016
L0703  add      x0, sp, #8
L0704  mov      x1, xzr
L0705  bl       FP::ToString
L0706  adrp     x8, ext_00241
L0707  ldr      x8, [x8, #0x5b8]
L0708  mov      x1, x0
L0709  mov      x2, xzr
L0710  ldr      x8, [x8]
L0711  mov      x0, x8
L0712  bl       ext_00067
L0713  ldr      x8, [x19]
L0714  mov      x21, x0
L0715  mov      x0, x19
L0716  ldp      x9, x1, [x8, #0x1a8]
L0717  blr      x9
L0718  mov      w2, w0
L0719  mov      x0, x19
L0720  mov      x1, x21
L0721  mov      x3, xzr
L0722  bl       ActorEntity::DebugAttrData
L0723  ldr      x0, [x19, #0x188]
L0724  cbz      x0, L0737
L0725  mov      x1, x20
L0726  mov      x2, xzr
L0727  bl       ActorData::RegAttrImpact
L0728  ldp      x29, x30, [sp, #0x60]
L0729  ldp      x20, x19, [sp, #0x50]
L0730  ldp      x22, x21, [sp, #0x40]
L0731  ldp      x24, x23, [sp, #0x30]
L0732  ldp      x26, x25, [sp, #0x20]
L0733  ldp      x28, x27, [sp, #0x10]
L0734  mov      w0, #1
L0735  add      sp, sp, #0x70
L0736  ret
L0737  bl       ext_00011
L0738  bl       ext_00012

; 99333  HeroEntity::GetTypeId()
L0000  mov      w0, #1
L0001  ret

; 99334  HeroEntity::get_ActorType()
L0000  mov      w0, #1
L0001  ret

; 99335  HeroEntity::GetMainHeroSkill()
L0000  str      x30, [sp, #-0x10]!
L0001  ldrb     w8, [x0, #0x298]
L0002  cbz      w8, L0005
L0003  mov      w0, wzr
L0004  b        L0008
L0005  ldr      x8, [x0, #0x268]
L0006  cbz      x8, L0010
L0007  ldr      w0, [x8, #0x28]
L0008  ldr      x30, [sp], #0x10
L0009  ret
L0010  bl       ext_00011

; 99336  HeroEntity::GetSecondHeroSkill()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x248]
L0002  cbz      x8, L0010
L0003  ldr      x8, [x8, #0x28]
L0004  cbz      x8, L0007
L0005  ldr      w0, [x8, #0x20]
L0006  b        L0008
L0007  mov      w0, wzr
L0008  ldr      x30, [sp], #0x10
L0009  ret
L0010  bl       ext_00011

; 99337  HeroEntity::get_IsReload()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x248]
L0002  cbz      x8, L0009
L0003  ldr      x8, [x8, #0x20]
L0004  cbz      x8, L0012
L0005  ldrb     w8, [x8, #0x90]
L0006  cmp      w8, #0
L0007  cset     w0, ne
L0008  b        L0010
L0009  mov      w0, wzr
L0010  ldr      x30, [sp], #0x10
L0011  ret
L0012  bl       ext_00011

; 99338  HeroEntity::get_ReloadTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe50]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe50]
L0011  ldr      x8, [x19, #0x248]
L0012  cbz      x8, L0018
L0013  ldr      x0, [x8, #0x20]
L0014  cbz      x0, L0029
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x20, [sp], #0x20
L0017  b        HeroSkill::get_ReloadTime
L0018  adrp     x8, ext_00001
L0019  ldr      x8, [x8, #0x698]
L0020  ldr      x0, [x8]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  ldp      x19, x30, [sp, #0x10]
L0025  mov      w0, wzr
L0026  mov      x1, xzr
L0027  ldr      x20, [sp], #0x20
L0028  b        FP::op_Implicit
L0029  bl       ext_00011

; 99339  HeroEntity::get_StartReloadTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe51]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe51]
L0011  ldr      x8, [x19, #0x248]
L0012  cbz      x8, L0019
L0013  ldr      x8, [x8, #0x20]
L0014  cbz      x8, L0030
L0015  ldr      x0, [x8, #0x98]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  adrp     x8, ext_00001
L0020  ldr      x8, [x8, #0x698]
L0021  ldr      x0, [x8]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  ldr      x20, [sp], #0x20
L0029  b        FP::op_Implicit
L0030  bl       ext_00011

; 99340  HeroEntity::get_SecondIsReload()
L0000  ldr      x8, [x0, #0x248]
L0001  cbz      x8, L0008
L0002  ldr      x8, [x8, #0x28]
L0003  cbz      x8, L0008
L0004  ldrb     w8, [x8, #0x90]
L0005  cmp      w8, #0
L0006  cset     w0, ne
L0007  ret
L0008  mov      w0, wzr
L0009  ret

; 99341  HeroEntity::get_SecondReloadTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe52]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe52]
L0011  ldr      x8, [x19, #0x248]
L0012  cbz      x8, L0018
L0013  ldr      x0, [x8, #0x28]
L0014  cbz      x0, L0018
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x20, [sp], #0x20
L0017  b        HeroSkill::get_ReloadTime
L0018  adrp     x8, ext_00001
L0019  ldr      x8, [x8, #0x698]
L0020  ldr      x0, [x8]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  ldp      x19, x30, [sp, #0x10]
L0025  mov      w0, wzr
L0026  mov      x1, xzr
L0027  ldr      x20, [sp], #0x20
L0028  b        FP::op_Implicit

; 99342  HeroEntity::get_SecondStartReloadTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe53]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe53]
L0011  ldr      x8, [x19, #0x248]
L0012  cbz      x8, L0019
L0013  ldr      x8, [x8, #0x28]
L0014  cbz      x8, L0019
L0015  ldr      x0, [x8, #0x98]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  adrp     x8, ext_00001
L0020  ldr      x8, [x8, #0x698]
L0021  ldr      x0, [x8]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  ldr      x20, [sp], #0x20
L0029  b        FP::op_Implicit

; 99343  HeroEntity::get_MagazinesNum()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x248]
L0002  cbz      x8, L0007
L0003  ldr      x8, [x8, #0x20]
L0004  cbz      x8, L0010
L0005  ldr      w0, [x8, #0xac]
L0006  b        L0008
L0007  mov      w0, wzr
L0008  ldr      x30, [sp], #0x10
L0009  ret
L0010  bl       ext_00011

; 99344  HeroEntity::get_SecondMagazinesNum()
L0000  ldr      x8, [x0, #0x248]
L0001  cbz      x8, L0006
L0002  ldr      x8, [x8, #0x28]
L0003  cbz      x8, L0006
L0004  ldr      w0, [x8, #0xac]
L0005  ret
L0006  mov      w0, wzr
L0007  ret

; 99345  HeroEntity::GetSpecSkill(index)
L0000  mov      w0, wzr
L0001  ret

; 99346  HeroEntity::GetSkillByIdx(idx)
L0000  str      x30, [sp, #-0x10]!
L0001  cbnz     w1, L0004
L0002  ldrb     w8, [x0, #0x298]
L0003  cbz      w8, L0007
L0004  mov      w0, wzr
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  ldr      x8, [x0, #0x268]
L0008  cbz      x8, L0011
L0009  ldr      w0, [x8, #0x28]
L0010  b        L0005
L0011  bl       ext_00011

; 99347  HeroEntity::RecordDamage(damage)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0]
L0003  mov      x20, x1
L0004  mov      x19, x2
L0005  mov      x21, x0
L0006  ldp      x9, x8, [x8, #0x1e8]
L0007  mov      x1, x8
L0008  blr      x9
L0009  cmp      w0, #1
L0010  b.ne     L0022
L0011  ldr      x8, [x21, #0x90]
L0012  cbz      x8, L0025
L0013  ldr      x0, [x8, #0x28]
L0014  cbz      x0, L0022
L0015  ldr      w1, [x21, #0x258]
L0016  mov      x3, x19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      x2, x20
L0019  mov      x4, xzr
L0020  ldp      x21, x20, [sp], #0x20
L0021  b        BattleHeroMgr::RecordHeroDamage
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldp      x21, x20, [sp], #0x20
L0024  ret
L0025  bl       ext_00011

; 99348  HeroEntity::RecordHealing(value)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0]
L0003  mov      x20, x1
L0004  mov      x19, x2
L0005  mov      x21, x0
L0006  ldp      x9, x8, [x8, #0x1e8]
L0007  mov      x1, x8
L0008  blr      x9
L0009  cmp      w0, #1
L0010  b.ne     L0022
L0011  ldr      x8, [x21, #0x90]
L0012  cbz      x8, L0025
L0013  ldr      x0, [x8, #0x28]
L0014  cbz      x0, L0022
L0015  ldr      w1, [x21, #0x258]
L0016  mov      x3, x19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      x2, x20
L0019  mov      x4, xzr
L0020  ldp      x21, x20, [sp], #0x20
L0021  b        BattleHeroMgr::RecordHeroHealingValue
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldp      x21, x20, [sp], #0x20
L0024  ret
L0025  bl       ext_00011

; 99349  HeroEntity::RecordShield(value)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0]
L0003  mov      x20, x1
L0004  mov      x19, x2
L0005  mov      x21, x0
L0006  ldp      x9, x8, [x8, #0x1e8]
L0007  mov      x1, x8
L0008  blr      x9
L0009  cmp      w0, #1
L0010  b.ne     L0022
L0011  ldr      x8, [x21, #0x90]
L0012  cbz      x8, L0025
L0013  ldr      x0, [x8, #0x28]
L0014  cbz      x0, L0022
L0015  ldr      w1, [x21, #0x258]
L0016  mov      x3, x19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      x2, x20
L0019  mov      x4, xzr
L0020  ldp      x21, x20, [sp], #0x20
L0021  b        BattleHeroMgr::RecordHeroShieldValue
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldp      x21, x20, [sp], #0x20
L0024  ret
L0025  bl       ext_00011

; 99350  HeroEntity::RecordDamageTaken(value)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0]
L0003  mov      x20, x1
L0004  mov      x19, x2
L0005  mov      x21, x0
L0006  ldp      x9, x8, [x8, #0x1e8]
L0007  mov      x1, x8
L0008  blr      x9
L0009  cmp      w0, #1
L0010  b.ne     L0022
L0011  ldr      x8, [x21, #0x90]
L0012  cbz      x8, L0025
L0013  ldr      x0, [x8, #0x28]
L0014  cbz      x0, L0022
L0015  ldr      w1, [x21, #0x258]
L0016  mov      x3, x19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      x2, x20
L0019  mov      x4, xzr
L0020  ldp      x21, x20, [sp], #0x20
L0021  b        BattleHeroMgr::RecordHeroDamageTaken
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldp      x21, x20, [sp], #0x20
L0024  ret
L0025  bl       ext_00011

; 99351  HeroEntity::IsMaxComposeLv()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00191
L0004  ldrb     w8, [x20, #0xe54]
L0005  ldr      x21, [x21, #0xe70]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xe70]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xe54]
L0013  ldr      x0, [x21]
L0014  bl       ext_00030
L0015  ldr      x8, [x19]
L0016  mov      x20, x0
L0017  mov      x0, x19
L0018  ldp      x9, x1, [x8, #0x1a8]
L0019  blr      x9
L0020  cbz      x20, L0030
L0021  ldr      w4, [x19, #0x2ac]
L0022  ldr      w3, [x19, #0x28c]
L0023  ldr      w2, [x19, #0x29c]
L0024  ldp      x19, x30, [sp, #0x10]
L0025  mov      w1, w0
L0026  mov      x0, x20
L0027  mov      x5, xzr
L0028  ldp      x21, x20, [sp], #0x20
L0029  b        HeroConfigMgr::IsMaxComposeLv
L0030  bl       ext_00011

; 99352  HeroEntity::Upgrade(needVisual)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xe55]
L0006  mov      w20, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0038
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x498]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xe70]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00018
L0016  ldr      x0, [x0, #0xbf0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x368]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0x370]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00018
L0025  ldr      x0, [x0, #0xb58]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00137
L0028  ldr      x0, [x0, #0x148]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00241
L0031  ldr      x0, [x0, #0x5e8]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00241
L0034  ldr      x0, [x0, #0x508]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x21, #0xe55]
L0038  ldrb     w8, [x19, #0x298]
L0039  cbz      w8, L0042
L0040  mov      w1, wzr
L0041  b        L0045
L0042  ldr      x8, [x19, #0x268]
L0043  cbz      x8, L0243
L0044  ldr      w1, [x8, #0x28]
L0045  mov      x0, x19
L0046  mov      x2, xzr
L0047  bl       ActorEntity::RemoversLibrarySkill
L0048  ldr      w8, [x19, #0x29c]
L0049  ldr      x9, [x19, #0x50]
L0050  add      w8, w8, #1
L0051  str      w8, [x19, #0x29c]
L0052  cbz      x9, L0243
L0053  ldr      x9, [x9, #0x70]
L0054  cbz      x9, L0243
L0055  adrp     x10, ext_00191
L0056  ldr      x10, [x10, #0xe70]
L0057  str      w8, [x9, #0x1c]
L0058  ldr      x0, [x10]
L0059  bl       ext_00030
L0060  ldr      x8, [x19]
L0061  mov      x21, x0
L0062  mov      x0, x19
L0063  ldp      x9, x1, [x8, #0x1a8]
L0064  blr      x9
L0065  cbz      x21, L0243
L0066  ldr      w4, [x19, #0x2ac]
L0067  ldr      w3, [x19, #0x29c]
L0068  ldr      w2, [x19, #0x28c]
L0069  mov      w1, w0
L0070  mov      x0, x21
L0071  mov      x5, xzr
L0072  bl       HeroConfigMgr::GetHeroCompositeCfg
L0073  str      x0, [x19, #0x268]
L0074  cbz      x0, L0152
L0075  mov      x0, x19
L0076  bl       HeroEntity::CheckAddMoreAnimCmpt
L0077  ldr      x8, [x19, #0x90]
L0078  cbz      x8, L0243
L0079  adrp     x23, ext_00202
L0080  adrp     x22, ext_00241
L0081  ldr      x23, [x23, #0x370]
L0082  ldr      x22, [x22, #0x5e8]
L0083  mov      w21, wzr
L0084  ldr      x8, [x8, #0x58]
L0085  cbz      x8, L0243
L0086  ldr      x0, [x8, #0x40]
L0087  cbz      x0, L0243
L0088  ldr      w8, [x0, #0x18]
L0089  cmp      w21, w8
L0090  b.ge     L0104
L0091  ldr      x2, [x23]
L0092  mov      w1, w21
L0093  bl       ext_00039
L0094  cbz      x0, L0243
L0095  ldr      x8, [x0]
L0096  mov      x1, x19
L0097  mov      w2, wzr
L0098  ldp      x9, x3, [x8, #0x1a8]
L0099  blr      x9
L0100  ldr      x8, [x19, #0x90]
L0101  add      w21, w21, #1
L0102  cbnz     x8, L0084
L0103  b        L0243
L0104  ldr      x8, [x19, #0x268]
L0105  cbz      x8, L0243
L0106  ldr      x21, [x8, #0x20]
L0107  cbz      x21, L0243
L0108  ldr      w8, [x21, #0x18]
L0109  cmp      w8, #1
L0110  b.lt     L0142
L0111  mov      w23, wzr
L0112  cmp      w23, w8
L0113  b.hs     L0244
L0114  ldr      x0, [x19, #0x300]
L0115  cbz      x0, L0243
L0116  add      x8, x21, w23, sxtw #3
L0117  add      x24, x8, #0x20
L0118  ldr      x1, [x24]
L0119  mov      x2, xzr
L0120  bl       ActorAttrImpactMgr::AddAttrImpact
L0121  ldr      x8, [x19]
L0122  mov      x0, x19
L0123  ldp      x9, x1, [x8, #0x1a8]
L0124  blr      x9
L0125  ldr      w8, [x21, #0x18]
L0126  cmp      w23, w8
L0127  b.hs     L0244
L0128  ldr      x8, [x24]
L0129  cbz      x8, L0243
L0130  ldrsh    w3, [x8, #0x10]
L0131  ldrb     w4, [x8, #0x12]
L0132  ldr      x5, [x8, #0x18]
L0133  ldr      x1, [x22]
L0134  mov      w2, w0
L0135  mov      x0, x19
L0136  mov      x6, xzr
L0137  bl       ActorEntity::DebugAttrData
L0138  ldr      w8, [x21, #0x18]
L0139  add      w23, w23, #1
L0140  cmp      w23, w8
L0141  b.lt     L0112
L0142  mov      x0, x19
L0143  bl       HeroEntity::ProcessHeroLvBuff
L0144  ldr      x0, [x19, #0x188]
L0145  cbz      x0, L0243
L0146  mov      x1, xzr
L0147  bl       ActorData::RefreshAttr
L0148  ldrb     w8, [x19, #0x298]
L0149  cbz      w8, L0215
L0150  mov      w1, wzr
L0151  b        L0218
L0152  adrp     x8, ext_00018
L0153  ldr      x8, [x8, #0xb58]
L0154  adrp     x21, ext_00137
L0155  mov      w1, #2
L0156  ldr      x0, [x8]
L0157  ldr      x21, [x21, #0x148]
L0158  bl       ext_00007
L0159  ldr      x8, [x19]
L0160  mov      x20, x0
L0161  mov      x0, x19
L0162  ldp      x9, x1, [x8, #0x1a8]
L0163  blr      x9
L0164  ldr      x8, [x21]
L0165  str      w0, [sp, #0xc]
L0166  add      x1, sp, #0xc
L0167  mov      x0, x8
L0168  bl       ext_00040
L0169  cbz      x20, L0243
L0170  mov      x21, x0
L0171  cbz      x0, L0177
L0172  ldr      x8, [x20]
L0173  mov      x0, x21
L0174  ldr      x1, [x8, #0x40]
L0175  bl       ext_00019
L0176  cbz      x0, L0245
L0177  ldr      w8, [x20, #0x18]
L0178  cbz      w8, L0244
L0179  adrp     x8, ext_00018
L0180  ldr      x8, [x8, #0xbf0]
L0181  str      x21, [x20, #0x20]
L0182  ldr      w9, [x19, #0x29c]
L0183  add      x1, sp, #8
L0184  ldr      x0, [x8]
L0185  str      w9, [sp, #8]
L0186  bl       ext_00040
L0187  mov      x19, x0
L0188  cbz      x0, L0194
L0189  ldr      x8, [x20]
L0190  mov      x0, x19
L0191  ldr      x1, [x8, #0x40]
L0192  bl       ext_00019
L0193  cbz      x0, L0245
L0194  ldr      w8, [x20, #0x18]
L0195  cmp      w8, #1
L0196  b.ls     L0244
L0197  adrp     x8, ext_00023
L0198  ldr      x8, [x8, #0x498]
L0199  str      x19, [x20, #0x28]
L0200  adrp     x19, ext_00241
L0201  ldr      x0, [x8]
L0202  ldr      w8, [x0, #0xe0]
L0203  ldr      x19, [x19, #0x508]
L0204  cbnz     w8, L0206
L0205  bl       ext_00016
L0206  ldr      x0, [x19]
L0207  mov      x1, x20
L0208  mov      x2, xzr
L0209  bl       ext_00262
L0210  ldp      x19, x30, [sp, #0x30]
L0211  ldp      x21, x20, [sp, #0x20]
L0212  ldp      x23, x22, [sp, #0x10]
L0213  ldr      x24, [sp], #0x40
L0214  ret
L0215  ldr      x8, [x19, #0x268]
L0216  cbz      x8, L0243
L0217  ldr      w1, [x8, #0x28]
L0218  mov      x0, x19
L0219  mov      x2, xzr
L0220  bl       ActorEntity::ProcessLibrarySkill
L0221  tbz      w20, #0, L0229
L0222  mov      w1, #0x7e
L0223  mov      w3, #1
L0224  mov      x0, x19
L0225  mov      x2, xzr
L0226  mov      w4, wzr
L0227  mov      x5, xzr
L0228  bl       Entity::SendVisualEvent
L0229  mov      x0, x19
L0230  mov      x1, xzr
L0231  bl       ActorEntityEventHelper::SendHeroUpgrade
L0232  ldr      x8, [x19, #0x90]
L0233  cbz      x8, L0243
L0234  ldr      x0, [x8, #0x90]
L0235  cbz      x0, L0243
L0236  mov      x1, x19
L0237  ldp      x19, x30, [sp, #0x30]
L0238  ldp      x21, x20, [sp, #0x20]
L0239  ldp      x23, x22, [sp, #0x10]
L0240  mov      x2, xzr
L0241  ldr      x24, [sp], #0x40
L0242  b        BattleGlobalEvent::TriggerUpLevelEvent
L0243  bl       ext_00011
L0244  bl       ext_00012
L0245  bl       ext_00020
L0246  mov      x1, xzr
L0247  bl       ext_00021

; 99353  HeroEntity::Relive()
L0000  sub      sp, sp, #0x60
L0001  stp      x21, x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0xe56]
L0006  ldr      x20, [x20, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xe56]
L0014  ldr      x0, [x20]
L0015  stp      xzr, xzr, [sp, #0x30]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      w0, #0x2710
L0020  mov      x1, xzr
L0021  bl       FP::op_Implicit
L0022  mov      x8, x0
L0023  ldr      x0, [x19, #0x250]
L0024  ldr      q0, [sp, #0x30]
L0025  str      q0, [sp, #0x20]
L0026  cbz      x0, L0037
L0027  ldr      q0, [sp, #0x20]
L0028  mov      x1, sp
L0029  mov      x2, xzr
L0030  stp      xzr, x8, [sp]
L0031  str      q0, [sp, #0x10]
L0032  bl       ActorReliveCmpt::CreateRelive
L0033  ldp      x19, x30, [sp, #0x50]
L0034  ldp      x21, x20, [sp, #0x40]
L0035  add      sp, sp, #0x60
L0036  ret
L0037  bl       ext_00011

; 99354  HeroEntity::HeroBornLearnOrDataChange()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       HeroEntity::ProcessHeroBornDataChange
L0003  mov      x0, x19
L0004  ldp      x19, x30, [sp], #0x10
L0005  b        HeroEntity::LearnBornSkillOrBuff

; 99355  HeroEntity::LearnBornSkillOrBuff()
L0000  sub      sp, sp, #0xc0
L0001  stp      x28, x27, [sp, #0x60]
L0002  stp      x26, x25, [sp, #0x70]
L0003  stp      x24, x23, [sp, #0x80]
L0004  stp      x22, x21, [sp, #0x90]
L0005  stp      x20, x19, [sp, #0xa0]
L0006  stp      x29, x30, [sp, #0xb0]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xe57]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0040
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x4c8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x4d0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x4d8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xe70]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0x4e0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0x4a8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00202
L0030  ldr      x0, [x0, #0x368]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00202
L0033  ldr      x0, [x0, #0x370]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00202
L0036  ldr      x0, [x0, #0x4b0]
L0037  bl       ext_00002
L0038  mov      w8, #1
L0039  strb     w8, [x20, #0xe57]
L0040  stp      xzr, xzr, [sp, #0x48]
L0041  str      xzr, [sp, #0x40]
L0042  stp      xzr, xzr, [sp, #0x28]
L0043  str      xzr, [sp, #0x20]
L0044  ldr      x8, [x19, #0x90]
L0045  cbz      x8, L0267
L0046  ldr      x8, [x8, #0x58]
L0047  cbz      x8, L0267
L0048  adrp     x9, ext_00191
L0049  ldr      x9, [x9, #0xe70]
L0050  ldr      x20, [x8, #0x58]
L0051  ldr      x0, [x9]
L0052  bl       ext_00030
L0053  ldr      x8, [x19]
L0054  mov      x21, x0
L0055  mov      x0, x19
L0056  ldp      x9, x1, [x8, #0x1a8]
L0057  blr      x9
L0058  cbz      x21, L0267
L0059  mov      w1, w0
L0060  mov      x0, x21
L0061  mov      x2, xzr
L0062  bl       HeroConfigMgr::GetHeroConfig
L0063  cbz      x20, L0267
L0064  ldr      w8, [x20, #0x18]
L0065  cmp      w8, #1
L0066  b.lt     L0235
L0067  adrp     x27, ext_00202
L0068  adrp     x28, ext_00202
L0069  adrp     x29, ext_00202
L0070  adrp     x26, ext_00202
L0071  ldr      x27, [x27, #0x4b0]
L0072  ldr      x28, [x28, #0x4e0]
L0073  ldr      x29, [x29, #0x4d0]
L0074  ldr      x26, [x26, #0x4c8]
L0075  mov      x21, x0
L0076  mov      w22, wzr
L0077  ldr      x2, [x27]
L0078  add      x8, sp, #8
L0079  mov      x0, x20
L0080  mov      w1, w22
L0081  bl       ext_00279
L0082  cbz      x21, L0267
L0083  ldrb     w8, [sp, #0x1c]
L0084  cmp      w8, #8
L0085  b.eq     L0108
L0086  cbz      w8, L0108
L0087  ldr      w9, [x21, #0x20]
L0088  cmp      w8, w9
L0089  b.eq     L0108
L0090  cmp      w8, #0xa
L0091  b.eq     L0101
L0092  cmp      w8, #7
L0093  b.ne     L0215
L0094  ldr      x8, [x19]
L0095  mov      x0, x19
L0096  ldr      x9, [x8, #0x2a8]
L0097  ldr      x1, [x8, #0x2b0]
L0098  blr      x9
L0099  tbnz     w0, #0, L0108
L0100  b        L0215
L0101  ldr      x8, [x19]
L0102  ldr      w23, [sp, #0x18]
L0103  mov      x0, x19
L0104  ldp      x9, x1, [x8, #0x1a8]
L0105  blr      x9
L0106  cmp      w23, w0
L0107  b.ne     L0215
L0108  ldr      x2, [x27]
L0109  add      x8, sp, #8
L0110  mov      x0, x20
L0111  mov      w1, w22
L0112  bl       ext_00279
L0113  ldrb     w8, [sp, #0x14]
L0114  cmp      w8, #1
L0115  b.ne     L0176
L0116  ldr      x2, [x27]
L0117  add      x8, sp, #8
L0118  mov      x0, x20
L0119  mov      w1, w22
L0120  bl       ext_00279
L0121  ldr      x0, [sp, #8]
L0122  cbz      x0, L0267
L0123  ldr      x1, [x28]
L0124  add      x8, sp, #8
L0125  bl       ext_00203
L0126  ldur     q0, [sp, #8]
L0127  ldr      x8, [sp, #0x18]
L0128  str      q0, [sp, #0x40]
L0129  str      x8, [sp, #0x50]
L0130  ldr      x1, [x29]
L0131  add      x0, sp, #0x40
L0132  bl       ext_00204
L0133  tbz      w0, #0, L0158
L0134  ldr      w23, [sp, #0x50]
L0135  ldr      x24, [x19, #0xa0]
L0136  ldr      x2, [x27]
L0137  add      x8, sp, #8
L0138  mov      x0, x20
L0139  mov      w1, w22
L0140  bl       ext_00279
L0141  ldr      w25, [sp, #0x10]
L0142  ldr      x2, [x27]
L0143  add      x8, sp, #8
L0144  mov      x0, x20
L0145  mov      w1, w22
L0146  bl       ext_00279
L0147  cbz      x24, L0161
L0148  ldr      w5, [sp, #0x10]
L0149  mov      x0, x24
L0150  mov      w1, w23
L0151  mov      x2, x19
L0152  mov      w3, wzr
L0153  mov      w4, w25
L0154  mov      w6, wzr
L0155  mov      x7, xzr
L0156  bl       BuffManger::AddBuff
L0157  b        L0130
L0158  ldr      x1, [x26]
L0159  add      x0, sp, #0x40
L0160  b        L0214
L0161  bl       ext_00011
L0162  b        L0276
L0163  b        L0167
L0164  b        L0167
L0165  b        L0167
L0166  b        L0167
L0167  cmp      w1, #1
L0168  b.ne     L0276
L0169  bl       ext_00129
L0170  ldr      x23, [x0]
L0171  bl       ext_00130
L0172  ldr      x1, [x26]
L0173  add      x0, sp, #0x40
L0174  bl       ext_00205
L0175  cbnz     x23, L0233
L0176  ldr      x2, [x27]
L0177  add      x8, sp, #8
L0178  mov      x0, x20
L0179  mov      w1, w22
L0180  bl       ext_00279
L0181  ldrb     w8, [sp, #0x14]
L0182  cmp      w8, #2
L0183  b.ne     L0215
L0184  ldr      x2, [x27]
L0185  add      x8, sp, #8
L0186  mov      x0, x20
L0187  mov      w1, w22
L0188  bl       ext_00279
L0189  ldr      x0, [sp, #8]
L0190  cbz      x0, L0267
L0191  ldr      x1, [x28]
L0192  add      x8, sp, #8
L0193  bl       ext_00203
L0194  ldur     q0, [sp, #8]
L0195  ldr      x8, [sp, #0x18]
L0196  str      q0, [sp, #0x20]
L0197  str      x8, [sp, #0x30]
L0198  ldr      x1, [x29]
L0199  add      x0, sp, #0x20
L0200  bl       ext_00204
L0201  tbz      w0, #0, L0212
L0202  ldr      x0, [x19, #0x228]
L0203  cbz      x0, L0220
L0204  ldr      w1, [sp, #0x30]
L0205  mov      w3, #1
L0206  mov      x2, xzr
L0207  mov      w4, wzr
L0208  mov      x5, xzr
L0209  mov      x6, xzr
L0210  bl       SkillCaster::PlaySkill
L0211  b        L0198
L0212  ldr      x1, [x26]
L0213  add      x0, sp, #0x20
L0214  bl       ext_00205
L0215  ldr      w8, [x20, #0x18]
L0216  add      w22, w22, #1
L0217  cmp      w22, w8
L0218  b.lt     L0077
L0219  b        L0235
L0220  bl       ext_00011
L0221  b        L0276
L0222  b        L0224
L0223  b        L0224
L0224  cmp      w1, #1
L0225  b.ne     L0279
L0226  bl       ext_00129
L0227  ldr      x23, [x0]
L0228  bl       ext_00130
L0229  ldr      x1, [x26]
L0230  add      x0, sp, #0x20
L0231  bl       ext_00205
L0232  cbz      x23, L0215
L0233  mov      x0, x23
L0234  bl       ext_00131
L0235  mov      x0, x19
L0236  bl       HeroEntity::ProcessHeroLvBuff
L0237  ldr      x8, [x19, #0x90]
L0238  cbz      x8, L0267
L0239  adrp     x22, ext_00202
L0240  ldr      x22, [x22, #0x370]
L0241  mov      w20, wzr
L0242  ldr      x8, [x8, #0x58]
L0243  cbz      x8, L0267
L0244  ldr      x0, [x8, #0x40]
L0245  cbz      x0, L0267
L0246  ldr      w8, [x0, #0x18]
L0247  cmp      w20, w8
L0248  b.ge     L0268
L0249  ldr      x2, [x22]
L0250  mov      w1, w20
L0251  bl       ext_00039
L0252  cbz      x0, L0267
L0253  ldr      x8, [x0]
L0254  mov      x1, x19
L0255  mov      x21, x0
L0256  ldp      x9, x2, [x8, #0x198]
L0257  blr      x9
L0258  ldr      x8, [x21]
L0259  mov      w2, #1
L0260  mov      x0, x21
L0261  mov      x1, x19
L0262  ldp      x9, x3, [x8, #0x1a8]
L0263  blr      x9
L0264  ldr      x8, [x19, #0x90]
L0265  add      w20, w20, #1
L0266  cbnz     x8, L0242
L0267  bl       ext_00011
L0268  ldp      x29, x30, [sp, #0xb0]
L0269  ldp      x20, x19, [sp, #0xa0]
L0270  ldp      x22, x21, [sp, #0x90]
L0271  ldp      x24, x23, [sp, #0x80]
L0272  ldp      x26, x25, [sp, #0x70]
L0273  ldp      x28, x27, [sp, #0x60]
L0274  add      sp, sp, #0xc0
L0275  ret
L0276  mov      x19, x0
L0277  mov      x23, xzr
L0278  b        L0290
L0279  mov      x19, x0
L0280  mov      x23, xzr
L0281  b        L0283
L0282  mov      x19, x0
L0283  ldr      x1, [x26]
L0284  add      x0, sp, #0x20
L0285  bl       ext_00205
L0286  cbz      x23, L0294
L0287  mov      x0, x23
L0288  bl       ext_00131
L0289  mov      x19, x0
L0290  ldr      x1, [x26]
L0291  add      x0, sp, #0x40
L0292  bl       ext_00205
L0293  cbnz     x23, L0296
L0294  mov      x0, x19
L0295  bl       ext_00132
L0296  mov      x0, x23
L0297  bl       ext_00131
L0298  bl       ext_00133

; 99356  HeroEntity::ProcessHeroTriggerAddBuffOrSkill()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xe58]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x548]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x550]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xe58]
L0016  ldr      x8, [x19, #0x90]
L0017  cbz      x8, L0060
L0018  ldr      x8, [x8, #0x58]
L0019  cbz      x8, L0060
L0020  ldr      x20, [x8, #0x68]
L0021  cbz      x20, L0060
L0022  ldr      w8, [x20, #0x18]
L0023  cmp      w8, #1
L0024  b.lt     L0055
L0025  adrp     x24, ext_00241
L0026  ldr      x24, [x24, #0x550]
L0027  mov      w21, wzr
L0028  ldr      x2, [x24]
L0029  mov      x0, x20
L0030  mov      w1, w21
L0031  bl       ext_00283
L0032  ldr      x8, [x19]
L0033  mov      x22, x0
L0034  mov      x23, x1
L0035  mov      x0, x19
L0036  ldp      x9, x8, [x8, #0x1a8]
L0037  mov      x1, x8
L0038  blr      x9
L0039  mov      w8, w0
L0040  cmp      x8, x23, asr #32
L0041  b.ne     L0051
L0042  ldr      x8, [x19, #0x90]
L0043  cbz      x8, L0060
L0044  ldr      x0, [x8, #0x58]
L0045  cbz      x0, L0060
L0046  mov      x1, x19
L0047  mov      w2, w23
L0048  mov      x3, x22
L0049  mov      x4, xzr
L0050  bl       GamePlaySkillCtrl::TriggerAddBuffOrSkill
L0051  ldr      w8, [x20, #0x18]
L0052  add      w21, w21, #1
L0053  cmp      w21, w8
L0054  b.lt     L0028
L0055  ldp      x19, x30, [sp, #0x30]
L0056  ldp      x21, x20, [sp, #0x20]
L0057  ldp      x23, x22, [sp, #0x10]
L0058  ldr      x24, [sp], #0x40
L0059  ret
L0060  bl       ext_00011

; 99357  HeroEntity::ProcessHeroBornDataChange()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xe59]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xe70]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x5f0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x5f8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xe59]
L0019  ldr      x8, [x19, #0x90]
L0020  cbz      x8, L0117
L0021  ldr      x8, [x8, #0x58]
L0022  cbz      x8, L0117
L0023  adrp     x9, ext_00191
L0024  ldr      x9, [x9, #0xe70]
L0025  ldr      x20, [x8, #0x70]
L0026  ldr      x0, [x9]
L0027  bl       ext_00030
L0028  ldr      x8, [x19]
L0029  mov      x21, x0
L0030  mov      x0, x19
L0031  ldp      x9, x1, [x8, #0x1a8]
L0032  blr      x9
L0033  cbz      x21, L0117
L0034  mov      w1, w0
L0035  mov      x0, x21
L0036  mov      x2, xzr
L0037  bl       HeroConfigMgr::GetHeroConfig
L0038  cbz      x20, L0117
L0039  ldr      w8, [x20, #0x18]
L0040  cmp      w8, #1
L0041  b.lt     L0112
L0042  adrp     x23, ext_00241
L0043  ldr      x23, [x23, #0x5f8]
L0044  mov      x21, x0
L0045  mov      w22, wzr
L0046  cbz      x21, L0117
L0047  ldr      x2, [x23]
L0048  ldr      w24, [x21, #0x20]
L0049  mov      x0, x20
L0050  mov      w1, w22
L0051  bl       ext_00284
L0052  cmp      w24, w1, uxtb
L0053  b.eq     L0067
L0054  ldr      x2, [x23]
L0055  mov      x0, x20
L0056  mov      w1, w22
L0057  bl       ext_00284
L0058  tst      w1, #0xff
L0059  b.eq     L0067
L0060  ldr      x2, [x23]
L0061  mov      x0, x20
L0062  mov      w1, w22
L0063  bl       ext_00284
L0064  and      x8, x1, #0xff
L0065  cmp      x8, #8
L0066  b.ne     L0098
L0067  ldr      x2, [x23]
L0068  ldr      w24, [x19, #0x28c]
L0069  mov      x0, x20
L0070  mov      w1, w22
L0071  bl       ext_00284
L0072  cmp      w24, w0
L0073  b.hs     L0079
L0074  ldr      x2, [x23]
L0075  mov      x0, x20
L0076  mov      w1, w22
L0077  bl       ext_00284
L0078  str      w0, [x19, #0x28c]
L0079  ldr      x2, [x23]
L0080  ldr      w24, [x19, #0x29c]
L0081  mov      x0, x20
L0082  mov      w1, w22
L0083  bl       ext_00284
L0084  lsr      x8, x0, #0x20
L0085  cmp      w24, w8
L0086  b.ge     L0093
L0087  ldr      x2, [x23]
L0088  mov      x0, x20
L0089  mov      w1, w22
L0090  bl       ext_00284
L0091  lsr      x8, x0, #0x20
L0092  str      w8, [x19, #0x29c]
L0093  ldr      w8, [x20, #0x18]
L0094  add      w22, w22, #1
L0095  cmp      w22, w8
L0096  b.lt     L0046
L0097  b        L0112
L0098  ldr      x2, [x23]
L0099  mov      x0, x20
L0100  mov      w1, w22
L0101  bl       ext_00284
L0102  and      x8, x1, #0xff
L0103  cmp      x8, #7
L0104  b.ne     L0093
L0105  ldr      x8, [x19]
L0106  mov      x0, x19
L0107  ldr      x9, [x8, #0x2a8]
L0108  ldr      x1, [x8, #0x2b0]
L0109  blr      x9
L0110  tbnz     w0, #0, L0067
L0111  b        L0093
L0112  ldp      x19, x30, [sp, #0x30]
L0113  ldp      x21, x20, [sp, #0x20]
L0114  ldp      x23, x22, [sp, #0x10]
L0115  ldr      x24, [sp], #0x40
L0116  ret
L0117  bl       ext_00011

; 99358  HeroEntity::ProcessHeroLvBuff()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe5a]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0xe70]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xe5a]
L0012  ldr      w8, [x19, #0x29c]
L0013  adrp     x21, ext_00191
L0014  ldr      x21, [x21, #0xe70]
L0015  cmp      w8, #2
L0016  b.lt     L0067
L0017  ldr      x0, [x21]
L0018  bl       ext_00030
L0019  cbz      x0, L0130
L0020  ldr      w8, [x19, #0x29c]
L0021  ldr      w4, [x19, #0x2ac]
L0022  ldr      w2, [x19, #0x28c]
L0023  ldr      w1, [x19, #0x258]
L0024  sub      w3, w8, #1
L0025  mov      x5, xzr
L0026  bl       HeroConfigMgr::GetHeroCompositeCfg
L0027  cbz      x0, L0067
L0028  mov      x20, x0
L0029  mov      w22, #8
L0030  ldr      x8, [x20, #0x38]
L0031  cbz      x8, L0130
L0032  ldr      w9, [x8, #0x18]
L0033  sub      x10, x22, #8
L0034  cmp      x10, x9
L0035  b.hs     L0131
L0036  ldr      w1, [x8, x22, lsl #2]
L0037  cbz      w1, L0042
L0038  ldr      x0, [x19, #0xa0]
L0039  cbz      x0, L0130
L0040  mov      x2, xzr
L0041  bl       BuffManger::RmvBuff
L0042  add      x22, x22, #1
L0043  cmp      x22, #0x1c
L0044  b.ne     L0030
L0045  ldr      x0, [x19, #0x10]
L0046  cbz      x0, L0130
L0047  mov      x1, xzr
L0048  bl       BattleContext::GetLogicType
L0049  cmp      w0, #4
L0050  b.ne     L0067
L0051  mov      x22, xzr
L0052  ldr      x8, [x20, #0x40]
L0053  cbz      x8, L0130
L0054  ldr      w9, [x8, #0x18]
L0055  cmp      x22, x9
L0056  b.hs     L0131
L0057  add      x8, x8, x22, lsl #2
L0058  ldr      w1, [x8, #0x20]
L0059  cbz      w1, L0064
L0060  ldr      x0, [x19, #0xa0]
L0061  cbz      x0, L0130
L0062  mov      x2, xzr
L0063  bl       BuffManger::RmvBuff
L0064  add      x22, x22, #1
L0065  cmp      x22, #6
L0066  b.ne     L0052
L0067  ldr      x0, [x21]
L0068  bl       ext_00030
L0069  cbz      x0, L0130
L0070  ldr      w4, [x19, #0x2ac]
L0071  ldr      w3, [x19, #0x29c]
L0072  ldr      w2, [x19, #0x28c]
L0073  ldr      w1, [x19, #0x258]
L0074  mov      x5, xzr
L0075  bl       HeroConfigMgr::GetHeroCompositeCfg
L0076  cbz      x0, L0126
L0077  mov      x20, x0
L0078  mov      w21, #8
L0079  ldr      x8, [x20, #0x38]
L0080  cbz      x8, L0130
L0081  ldr      w9, [x8, #0x18]
L0082  sub      x10, x21, #8
L0083  cmp      x10, x9
L0084  b.hs     L0131
L0085  ldr      w1, [x8, x21, lsl #2]
L0086  cbz      w1, L0096
L0087  ldr      x0, [x19, #0xa0]
L0088  cbz      x0, L0130
L0089  mov      w6, #1
L0090  mov      x2, x19
L0091  mov      w3, wzr
L0092  mov      w4, wzr
L0093  mov      w5, wzr
L0094  mov      x7, xzr
L0095  bl       BuffManger::AddBuff
L0096  add      x21, x21, #1
L0097  cmp      x21, #0x1c
L0098  b.ne     L0079
L0099  ldr      x0, [x19, #0x10]
L0100  cbz      x0, L0130
L0101  mov      x1, xzr
L0102  bl       BattleContext::GetLogicType
L0103  cmp      w0, #4
L0104  b.ne     L0126
L0105  mov      x21, xzr
L0106  ldr      x8, [x20, #0x40]
L0107  cbz      x8, L0130
L0108  ldr      w9, [x8, #0x18]
L0109  cmp      x21, x9
L0110  b.hs     L0131
L0111  add      x8, x8, x21, lsl #2
L0112  ldr      w1, [x8, #0x20]
L0113  cbz      w1, L0123
L0114  ldr      x0, [x19, #0xa0]
L0115  cbz      x0, L0130
L0116  mov      w6, #1
L0117  mov      x2, x19
L0118  mov      w3, wzr
L0119  mov      w4, wzr
L0120  mov      w5, wzr
L0121  mov      x7, xzr
L0122  bl       BuffManger::AddBuff
L0123  add      x21, x21, #1
L0124  cmp      x21, #6
L0125  b.ne     L0106
L0126  ldp      x19, x30, [sp, #0x20]
L0127  ldp      x21, x20, [sp, #0x10]
L0128  ldr      x22, [sp], #0x30
L0129  ret
L0130  bl       ext_00011
L0131  bl       ext_00012
