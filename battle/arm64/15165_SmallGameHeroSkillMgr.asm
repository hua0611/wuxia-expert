; 102194  SmallGameHeroSkillMgr::.ctor(logic, equipComposeMgr, monsterMgr)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  mov      x20, x1
L0004  mov      x1, xzr
L0005  mov      x21, x3
L0006  mov      x22, x2
L0007  mov      x19, x0
L0008  bl       ext_00015
L0009  stp      x22, x21, [x19, #0x10]
L0010  str      x20, [x19, #0x28]
L0011  cbz      x20, L0027
L0012  ldr      x8, [x20, #0x10]
L0013  cbz      x8, L0027
L0014  ldr      x0, [x8, #0x38]
L0015  cbz      x0, L0027
L0016  mov      w1, wzr
L0017  bl       PlayerManager::GetPlayerByIdx
L0018  ldr      x8, [x19, #0x28]
L0019  str      x0, [x19, #0x30]
L0020  cbz      x8, L0027
L0021  ldr      x8, [x8, #0x10]
L0022  str      x8, [x19, #0x38]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  ldr      x22, [sp], #0x30
L0026  ret
L0027  bl       ext_00011

; 102195  SmallGameHeroSkillMgr::OnUpdate()
L0000  ldr      x8, [x0, #0x38]
L0001  cbz      x8, L0005
L0002  ldr      x8, [x0, #0x30]
L0003  cbz      x8, L0005
L0004  b        SmallGameHeroSkillMgr::CheckEquipCD
L0005  ret

; 102196  SmallGameHeroSkillMgr::CheckEquipCD()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xb0d]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x148]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xe08]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0xe10]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xb0d]
L0023  ldr      x8, [x19, #0x10]
L0024  cbz      x8, L0092
L0025  ldr      x0, [x8, #0x38]
L0026  str      x0, [x19, #0x20]
L0027  cbz      x0, L0092
L0028  adrp     x25, ext_00202
L0029  adrp     x26, ext_00001
L0030  adrp     x27, ext_00202
L0031  ldr      x25, [x25, #0xe10]
L0032  ldr      x26, [x26, #0x698]
L0033  ldr      x27, [x27, #0x148]
L0034  mov      w20, wzr
L0035  ldr      w8, [x0, #0x18]
L0036  cmp      w20, w8
L0037  b.ge     L0093
L0038  ldr      x2, [x25]
L0039  mov      w1, w20
L0040  bl       ext_00039
L0041  cbz      x0, L0092
L0042  ldr      x8, [x19, #0x38]
L0043  cbz      x8, L0092
L0044  mov      x21, x0
L0045  ldr      x0, [x26]
L0046  ldr      x22, [x21, #0x20]
L0047  ldr      x23, [x8, #0x10]
L0048  ldr      w9, [x0, #0xe0]
L0049  cbnz     w9, L0051
L0050  bl       ext_00016
L0051  mov      x0, x22
L0052  mov      x1, x23
L0053  mov      x2, xzr
L0054  bl       FP::op_Addition
L0055  str      x0, [x21, #0x20]
L0056  ldr      x0, [x27]
L0057  bl       ext_00030
L0058  cbz      x0, L0092
L0059  ldp      w1, w2, [x21, #0x14]
L0060  mov      x3, xzr
L0061  bl       SmallGameConfigMgr::GetEquipComposeConfig
L0062  cbz      x0, L0093
L0063  mov      x22, x0
L0064  ldr      x0, [x26]
L0065  ldr      x23, [x21, #0x20]
L0066  ldr      x24, [x22, #0x18]
L0067  ldr      w8, [x0, #0xe0]
L0068  cbnz     w8, L0070
L0069  bl       ext_00016
L0070  mov      x0, x23
L0071  mov      x1, x24
L0072  mov      x2, xzr
L0073  bl       FP::op_GreaterThanOrEqual
L0074  tbz      w0, #0, L0089
L0075  ldr      x0, [x26]
L0076  ldr      x23, [x21, #0x20]
L0077  ldr      x24, [x22, #0x18]
L0078  ldr      w8, [x0, #0xe0]
L0079  cbnz     w8, L0081
L0080  bl       ext_00016
L0081  mov      x0, x23
L0082  mov      x1, x24
L0083  mov      x2, xzr
L0084  bl       FP::op_Subtraction
L0085  str      x0, [x21, #0x20]
L0086  ldr      w1, [x22, #0x20]
L0087  mov      x0, x19
L0088  bl       SmallGameHeroSkillMgr::TryTriggerPlaySkill
L0089  ldr      x0, [x19, #0x20]
L0090  add      w20, w20, #1
L0091  cbnz     x0, L0035
L0092  bl       ext_00011
L0093  ldp      x19, x30, [sp, #0x40]
L0094  ldp      x21, x20, [sp, #0x30]
L0095  ldp      x23, x22, [sp, #0x20]
L0096  ldp      x25, x24, [sp, #0x10]
L0097  ldp      x27, x26, [sp], #0x50
L0098  ret

; 102197  SmallGameHeroSkillMgr::TryTriggerPlaySkill(skillId)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xb0e]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xd60]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xcb0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xe68]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xb0e]
L0020  ldr      x0, [x20, #0x30]
L0021  cbz      x0, L0075
L0022  mov      x1, xzr
L0023  bl       BattlePlayer::GetHeroList
L0024  cbz      x0, L0075
L0025  ldr      w8, [x0, #0x18]
L0026  mov      x21, x0
L0027  cmp      w8, #1
L0028  b.lt     L0070
L0029  adrp     x24, ext_00191
L0030  ldr      x24, [x24, #0xe68]
L0031  mov      w22, wzr
L0032  ldr      x2, [x24]
L0033  mov      x0, x21
L0034  mov      w1, w22
L0035  bl       ext_00039
L0036  ldr      x8, [x20, #0x18]
L0037  cbz      x8, L0075
L0038  ldr      x8, [x8, #0x18]
L0039  cbz      x8, L0075
L0040  ldr      w8, [x8, #0x18]
L0041  cmp      w8, #1
L0042  b.lt     L0066
L0043  mov      x23, x0
L0044  cbz      x0, L0075
L0045  ldr      x0, [x23, #0x228]
L0046  cbz      x0, L0075
L0047  mov      w1, w19
L0048  mov      x2, xzr
L0049  bl       SkillCaster::StopAttachSkill
L0050  ldr      x0, [x23, #0x228]
L0051  cbz      x0, L0075
L0052  mov      w3, #1
L0053  mov      w1, w19
L0054  mov      x2, xzr
L0055  mov      w4, wzr
L0056  mov      x5, xzr
L0057  mov      x6, xzr
L0058  bl       SkillCaster::PlaySkill
L0059  mov      w1, #0x41e
L0060  mov      w3, #1
L0061  mov      x0, x23
L0062  mov      x2, xzr
L0063  mov      w4, wzr
L0064  mov      x5, xzr
L0065  bl       Entity::SendVisualEvent
L0066  ldr      w8, [x21, #0x18]
L0067  add      w22, w22, #1
L0068  cmp      w22, w8
L0069  b.lt     L0032
L0070  ldp      x19, x30, [sp, #0x30]
L0071  ldp      x21, x20, [sp, #0x20]
L0072  ldp      x23, x22, [sp, #0x10]
L0073  ldr      x24, [sp], #0x40
L0074  ret
L0075  bl       ext_00011
