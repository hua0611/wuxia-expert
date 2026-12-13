; 99259  HeroAttackCmpt::get_MainSkill()
L0000  ldr      x0, [x0, #0x20]
L0001  ret

; 99260  HeroAttackCmpt::get_SecondSkill()
L0000  ldr      x0, [x0, #0x28]
L0001  ret

; 99261  HeroAttackCmpt::get_MainSkillID()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x20]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 99262  HeroAttackCmpt::set_MainSkillID(value)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xe3a]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x148]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xe3a]
L0013  ldrb     w8, [x19, #0x31]
L0014  cbnz     w8, L0045
L0015  ldr      x0, [x19, #0x20]
L0016  cbz      x0, L0049
L0017  str      w20, [x0, #0x20]
L0018  bl       HeroSkill::OnSkillChange
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       ActorEntityCmpt::get_Context
L0022  cbz      x0, L0045
L0023  ldr      x8, [x19, #0x10]
L0024  cbz      x8, L0049
L0025  ldr      x9, [x8]
L0026  adrp     x20, ext_00137
L0027  ldr      x19, [x0, #0x78]
L0028  mov      x0, x8
L0029  ldp      x10, x1, [x9, #0x1a8]
L0030  ldr      x20, [x20, #0x148]
L0031  blr      x10
L0032  ldr      x8, [x20]
L0033  str      w0, [sp, #0xc]
L0034  add      x1, sp, #0xc
L0035  mov      x0, x8
L0036  bl       ext_00040
L0037  cbz      x19, L0049
L0038  mov      x2, x0
L0039  mov      w1, #0x416
L0040  mov      x0, x19
L0041  mov      w3, wzr
L0042  mov      w4, wzr
L0043  mov      x5, xzr
L0044  bl       Entity::SendVisualEvent
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldp      x21, x20, [sp, #0x10]
L0047  add      sp, sp, #0x30
L0048  ret
L0049  bl       ext_00011

; 99263  HeroAttackCmpt::get_SecondSkillID()
L0000  ldr      x8, [x0, #0x28]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x20]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 99264  HeroAttackCmpt::set_SecondSkillID(value)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xe3b]
L0006  mov      w20, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x4d8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x148]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0xe3b]
L0017  ldr      x21, [x19, #0x28]
L0018  cbnz     x21, L0037
L0019  adrp     x21, ext_00241
L0020  ldr      x22, [x19, #0x10]
L0021  ldr      x21, [x21, #0x4d8]
L0022  mov      x0, x19
L0023  mov      x1, xzr
L0024  bl       ActorEntityCmpt::get_Context
L0025  ldr      x8, [x21]
L0026  mov      x23, x0
L0027  mov      x0, x8
L0028  bl       ext_00004
L0029  mov      x1, x22
L0030  mov      x2, x23
L0031  mov      w3, wzr
L0032  mov      x4, x19
L0033  mov      x21, x0
L0034  bl       HeroSkill::.ctor
L0035  str      x21, [x19, #0x28]
L0036  cbz      x21, L0071
L0037  mov      x0, x21
L0038  str      w20, [x21, #0x20]
L0039  bl       HeroSkill::OnSkillChange
L0040  mov      x0, x19
L0041  mov      x1, xzr
L0042  bl       ActorEntityCmpt::get_Context
L0043  cbz      x0, L0071
L0044  ldr      x8, [x19, #0x10]
L0045  cbz      x8, L0071
L0046  ldr      x9, [x8]
L0047  adrp     x20, ext_00137
L0048  ldr      x19, [x0, #0x78]
L0049  mov      x0, x8
L0050  ldp      x10, x1, [x9, #0x1a8]
L0051  ldr      x20, [x20, #0x148]
L0052  blr      x10
L0053  ldr      x8, [x20]
L0054  str      w0, [sp, #0xc]
L0055  add      x1, sp, #0xc
L0056  mov      x0, x8
L0057  bl       ext_00040
L0058  cbz      x19, L0071
L0059  mov      x2, x0
L0060  mov      w1, #0x416
L0061  mov      w3, #1
L0062  mov      x0, x19
L0063  mov      w4, wzr
L0064  mov      x5, xzr
L0065  bl       Entity::SendVisualEvent
L0066  ldp      x19, x30, [sp, #0x30]
L0067  ldp      x21, x20, [sp, #0x20]
L0068  ldp      x23, x22, [sp, #0x10]
L0069  add      sp, sp, #0x40
L0070  ret
L0071  bl       ext_00011

; 99265  HeroAttackCmpt::Awake()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00241
L0005  ldrb     w8, [x20, #0xe3c]
L0006  ldr      x21, [x21, #0x4d8]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x4d8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe3c]
L0014  ldr      x20, [x19, #0x10]
L0015  mov      x0, x19
L0016  mov      x1, xzr
L0017  bl       ActorEntityCmpt::get_Context
L0018  ldr      x8, [x21]
L0019  mov      x21, x0
L0020  mov      x0, x8
L0021  bl       ext_00004
L0022  mov      w3, #1
L0023  mov      x1, x20
L0024  mov      x2, x21
L0025  mov      x4, x19
L0026  mov      x22, x0
L0027  bl       HeroSkill::.ctor
L0028  str      x22, [x19, #0x20]
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldr      x22, [sp], #0x30
L0032  ret

; 99266  HeroAttackCmpt::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       ActorEntityCmpt::OnDestroy
L0004  ldr      x0, [x19, #0x20]
L0005  str      wzr, [x19, #0x34]
L0006  strb     wzr, [x19, #0x30]
L0007  cbz      x0, L0009
L0008  bl       HeroSkill::OnDestroy
L0009  ldr      x0, [x19, #0x28]
L0010  cbz      x0, L0013
L0011  ldp      x19, x30, [sp], #0x10
L0012  b        HeroSkill::OnDestroy
L0013  ldp      x19, x30, [sp], #0x10
L0014  ret

; 99267  HeroAttackCmpt::FixedUpdate(deltaTime)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0009
L0003  ldrb     w8, [x8, #0x89]
L0004  cbz      w8, L0007
L0005  ldr      x30, [sp], #0x10
L0006  b        HeroAttackCmpt::HeroAttack
L0007  ldr      x30, [sp], #0x10
L0008  ret
L0009  bl       ext_00011

; 99268  HeroAttackCmpt::IsBanFire()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       ActorEntityCmpt::get_Context
L0004  cbz      x0, L0033
L0005  ldr      x8, [x0, #0x78]
L0006  cbz      x8, L0033
L0007  ldrb     w8, [x8, #0x40]
L0008  cbnz     w8, L0016
L0009  ldr      x0, [x19, #0x10]
L0010  cbz      x0, L0033
L0011  mov      x1, xzr
L0012  bl       ActorEntity::get_IsFrozen
L0013  tbnz     w0, #0, L0016
L0014  ldrb     w8, [x19, #0x32]
L0015  cbz      w8, L0019
L0016  mov      w0, #1
L0017  ldp      x19, x30, [sp], #0x10
L0018  ret
L0019  ldrb     w8, [x19, #0x33]
L0020  cbz      w8, L0025
L0021  ldr      x8, [x19, #0x20]
L0022  cbz      x8, L0033
L0023  ldrb     w8, [x8, #0x90]
L0024  cbz      w8, L0027
L0025  mov      w0, wzr
L0026  b        L0017
L0027  ldr      x8, [x19, #0x10]
L0028  cbz      x8, L0033
L0029  ldr      w8, [x8, #0x84]
L0030  cmp      w8, #8
L0031  cset     w0, ne
L0032  b        L0017
L0033  bl       ext_00011

; 99269  HeroAttackCmpt::CheckCanPlaySuperSkill()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x10]
L0003  cbz      x0, L0018
L0004  mov      x1, xzr
L0005  bl       ActorEntity::get_IsFrozen
L0006  tbnz     w0, #0, L0009
L0007  ldrb     w8, [x19, #0x32]
L0008  cbz      w8, L0012
L0009  mov      w0, wzr
L0010  ldp      x19, x30, [sp], #0x10
L0011  ret
L0012  ldr      x0, [x19, #0x20]
L0013  cbz      x0, L0018
L0014  mov      w1, #1
L0015  mov      w2, wzr
L0016  ldp      x19, x30, [sp], #0x10
L0017  b        HeroSkill::CanAttack
L0018  bl       ext_00011

; 99270  HeroAttackCmpt::HeroAttack()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       HeroAttackCmpt::IsBanFire
L0003  tbnz     w0, #0, L0015
L0004  mov      x0, x19
L0005  bl       HeroAttackCmpt::CheckCanReplaceMainSkillID
L0006  ldr      x0, [x19, #0x20]
L0007  cbz      x0, L0017
L0008  mov      w1, wzr
L0009  bl       HeroSkill::SkillAttack
L0010  ldr      x0, [x19, #0x28]
L0011  cbz      x0, L0015
L0012  mov      w1, wzr
L0013  ldp      x19, x30, [sp], #0x10
L0014  b        HeroSkill::SkillAttack
L0015  ldp      x19, x30, [sp], #0x10
L0016  ret
L0017  bl       ext_00011

; 99271  HeroAttackCmpt::GetOriginalActorSkill()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe3d]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x9c8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xf08]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe3d]
L0014  ldr      x0, [x19, #0x10]
L0015  cbz      x0, L0093
L0016  ldr      x8, [x0]
L0017  ldp      x9, x1, [x8, #0x1e8]
L0018  blr      x9
L0019  ldr      x8, [x19, #0x10]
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
L0039  b.ne     L0087
L0040  ldr      x8, [x19, #0x10]
L0041  cbz      x8, L0050
L0042  adrp     x9, ext_00001
L0043  ldr      x9, [x9, #0xf08]
L0044  ldr      x10, [x8]
L0045  ldr      x9, [x9]
L0046  ldrb     w12, [x10, #0x130]
L0047  ldrb     w11, [x9, #0x130]
L0048  cmp      w12, w11
L0049  b.hs     L0071
L0050  mov      x20, xzr
L0051  b        L0076
L0052  ldr      x10, [x10, #0xc8]
L0053  add      x10, x10, x11, lsl #3
L0054  ldur     x10, [x10, #-8]
L0055  cmp      x10, x9
L0056  csel     x20, x8, xzr, eq
L0057  mov      x0, x20
L0058  mov      x1, xzr
L0059  mov      x2, xzr
L0060  bl       ActorEntity::op_Inequality
L0061  tbz      w0, #0, L0087
L0062  cbz      x20, L0093
L0063  ldrb     w8, [x20, #0x298]
L0064  cbz      w8, L0067
L0065  mov      w0, wzr
L0066  b        L0090
L0067  ldr      x8, [x20, #0x268]
L0068  cbz      x8, L0093
L0069  ldr      w0, [x8, #0x28]
L0070  b        L0090
L0071  ldr      x10, [x10, #0xc8]
L0072  add      x10, x10, x11, lsl #3
L0073  ldur     x10, [x10, #-8]
L0074  cmp      x10, x9
L0075  csel     x20, x8, xzr, eq
L0076  mov      x0, x20
L0077  mov      x1, xzr
L0078  mov      x2, xzr
L0079  bl       ActorEntity::op_Inequality
L0080  tbz      w0, #0, L0087
L0081  cbz      x20, L0093
L0082  ldp      x19, x30, [sp, #0x10]
L0083  mov      x0, x20
L0084  mov      x1, xzr
L0085  ldr      x20, [sp], #0x20
L0086  b        WarPartnerEntity::GetMainHeroSkill
L0087  ldr      x8, [x19, #0x20]
L0088  cbz      x8, L0093
L0089  ldr      w0, [x8, #0x20]
L0090  ldp      x19, x30, [sp, #0x10]
L0091  ldr      x20, [sp], #0x20
L0092  ret
L0093  bl       ext_00011

; 99272  HeroAttackCmpt::MainSkillResetAttack()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x20]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        HeroSkill::ResetAttack
L0005  bl       ext_00011

; 99273  HeroAttackCmpt::CheckCanReplaceMainSkillID()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe3e]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xe3e]
L0012  ldr      w8, [x19, #0x34]
L0013  cbz      w8, L0101
L0014  ldr      x0, [x19, #0x20]
L0015  cbz      x0, L0105
L0016  ldr      w9, [x0, #0x20]
L0017  adrp     x20, ext_00001
L0018  ldr      x20, [x20, #0x698]
L0019  cmp      w9, w8
L0020  b.eq     L0054
L0021  mov      w1, #1
L0022  mov      w2, #1
L0023  bl       HeroSkill::CanAttack
L0024  tbz      w0, #0, L0054
L0025  ldr      x8, [x19, #0x20]
L0026  cbz      x8, L0105
L0027  strb     wzr, [x8, #0xb0]
L0028  ldr      w1, [x19, #0x34]
L0029  mov      x0, x19
L0030  bl       HeroAttackCmpt::set_MainSkillID
L0031  ldr      x22, [x19, #0x20]
L0032  mov      x0, x19
L0033  mov      x1, xzr
L0034  bl       ActorEntityCmpt::get_Context
L0035  cbz      x0, L0105
L0036  ldr      x9, [x19, #0x20]
L0037  cbz      x9, L0105
L0038  ldr      x8, [x20]
L0039  ldr      x20, [x0, #0x20]
L0040  ldr      x21, [x9, #0x30]
L0041  ldr      w10, [x8, #0xe0]
L0042  cbnz     w10, L0045
L0043  mov      x0, x8
L0044  bl       ext_00016
L0045  mov      x0, x20
L0046  mov      x1, x21
L0047  mov      x2, xzr
L0048  bl       FP::op_Subtraction
L0049  cbz      x22, L0105
L0050  mov      w8, #1
L0051  str      x0, [x22, #0x38]
L0052  strb     w8, [x19, #0x31]
L0053  b        L0101
L0054  ldrb     w8, [x19, #0x30]
L0055  cbz      w8, L0101
L0056  ldr      x0, [x19, #0x20]
L0057  cbz      x0, L0105
L0058  ldr      w8, [x0, #0x20]
L0059  ldr      w9, [x19, #0x34]
L0060  cmp      w8, w9
L0061  b.ne     L0101
L0062  mov      w1, #1
L0063  mov      w2, #1
L0064  bl       HeroSkill::CanAttack
L0065  tbz      w0, #0, L0101
L0066  ldr      x8, [x19, #0x20]
L0067  strb     wzr, [x19, #0x31]
L0068  cbz      x8, L0105
L0069  mov      x0, x19
L0070  strb     wzr, [x8, #0xb0]
L0071  bl       HeroAttackCmpt::GetOriginalActorSkill
L0072  mov      w1, w0
L0073  mov      x0, x19
L0074  bl       HeroAttackCmpt::set_MainSkillID
L0075  ldr      x22, [x19, #0x20]
L0076  mov      x0, x19
L0077  mov      x1, xzr
L0078  bl       ActorEntityCmpt::get_Context
L0079  cbz      x0, L0105
L0080  ldr      x9, [x19, #0x20]
L0081  cbz      x9, L0105
L0082  ldr      x8, [x20]
L0083  ldr      x20, [x0, #0x20]
L0084  ldr      x21, [x9, #0x30]
L0085  ldr      w10, [x8, #0xe0]
L0086  cbnz     w10, L0089
L0087  mov      x0, x8
L0088  bl       ext_00016
L0089  mov      x0, x20
L0090  mov      x1, x21
L0091  mov      x2, xzr
L0092  bl       FP::op_Subtraction
L0093  cbz      x22, L0105
L0094  str      x0, [x22, #0x38]
L0095  ldr      x8, [x19, #0x20]
L0096  str      wzr, [x19, #0x34]
L0097  strb     wzr, [x19, #0x30]
L0098  cbz      x8, L0105
L0099  mov      w9, #1
L0100  strb     w9, [x8, #0xb0]
L0101  ldp      x19, x30, [sp, #0x20]
L0102  ldp      x21, x20, [sp, #0x10]
L0103  ldr      x22, [sp], #0x30
L0104  ret
L0105  bl       ext_00011

; 99274  HeroAttackCmpt::GetSkillLeftCd()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x20]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        HeroSkill::get_LeftCd
L0005  bl       ext_00011

; 99275  HeroAttackCmpt::CanAttack()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x0
L0003  bl       HeroAttackCmpt::IsBanFire
L0004  tbz      w0, #0, L0010
L0005  mov      w8, wzr
L0006  ldp      x19, x30, [sp, #0x10]
L0007  and      w0, w8, #1
L0008  ldp      x21, x20, [sp], #0x20
L0009  ret
L0010  ldr      x0, [x19, #0x20]
L0011  cbz      x0, L0028
L0012  ldr      x20, [x19, #0x28]
L0013  mov      w1, #1
L0014  mov      w2, #1
L0015  cmp      x20, #0
L0016  cset     w21, ne
L0017  bl       HeroSkill::CanAttack
L0018  orr      w8, w0, w21
L0019  cbz      x20, L0006
L0020  tbnz     w0, #0, L0006
L0021  ldr      x0, [x19, #0x28]
L0022  cbz      x0, L0028
L0023  ldp      x19, x30, [sp, #0x10]
L0024  mov      w1, #1
L0025  mov      w2, #1
L0026  ldp      x21, x20, [sp], #0x20
L0027  b        HeroSkill::CanAttack
L0028  bl       ext_00011

; 99276  HeroAttackCmpt::.ctor()
L0000  mov      x1, xzr
L0001  b        ActorEntityCmpt::.ctor
