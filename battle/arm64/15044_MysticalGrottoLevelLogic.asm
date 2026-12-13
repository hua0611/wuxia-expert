; 101366  MysticalGrottoLevelLogic::.ctor(context)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0x94e]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0x94e]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x21]
L0020  ldr      x8, [x0, #0xb8]
L0021  mov      x1, x20
L0022  ldr      x8, [x8, #0x30]
L0023  str      x8, [x19, #0xa8]
L0024  ldr      x8, [x0, #0xb8]
L0025  mov      x0, x19
L0026  ldr      x8, [x8, #0x30]
L0027  str      x8, [x19, #0xb0]
L0028  bl       BattleLevelLogic::.ctor
L0029  mov      w8, #5
L0030  str      w8, [x19, #0x68]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  ldr      x22, [sp], #0x30
L0034  ret

; 101367  MysticalGrottoLevelLogic::ProcessBattleFin()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      w1, #0x3ee
L0002  mov      x2, xzr
L0003  mov      w3, wzr
L0004  mov      w4, wzr
L0005  mov      x5, xzr
L0006  mov      x19, x0
L0007  bl       Entity::SendVisualEvent
L0008  mov      x0, x19
L0009  mov      x1, xzr
L0010  ldp      x19, x30, [sp], #0x10
L0011  b        Entity::FlushVisualEvent

; 101368  MysticalGrottoLevelLogic::IsTimeOver()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x94f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x94f]
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0029
L0013  adrp     x20, ext_00001
L0014  ldr      x19, [x8, #0x20]
L0015  ldr      x20, [x20, #0x698]
L0016  bl       BattleLevelLogic::GetBattleMaxTime
L0017  ldr      x8, [x20]
L0018  mov      x20, x0
L0019  ldr      w9, [x8, #0xe0]
L0020  cbnz     w9, L0023
L0021  mov      x0, x8
L0022  bl       ext_00016
L0023  mov      x0, x19
L0024  ldp      x19, x30, [sp, #0x10]
L0025  mov      x1, x20
L0026  mov      x2, xzr
L0027  ldr      x20, [sp], #0x20
L0028  b        FP::op_GreaterThanOrEqual
L0029  bl       ext_00011

; 101369  MysticalGrottoLevelLogic::GetMonsterMgr()
L0000  ldr      x0, [x0, #0xa0]
L0001  ret

; 101370  MysticalGrottoLevelLogic::OnStart()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00202
L0005  ldrb     w8, [x20, #0x950]
L0006  ldr      x21, [x21, #0x78]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0035
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x980]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x988]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x9b8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0x78]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0xd0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0xd8]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00202
L0031  ldr      x0, [x0, #0xe0]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0x950]
L0035  ldr      x0, [x21]
L0036  bl       ext_00004
L0037  mov      x1, x19
L0038  mov      x2, xzr
L0039  mov      x20, x0
L0040  bl       LevelMonsterMgr::.ctor
L0041  ldr      x8, [x19, #0x48]
L0042  str      x20, [x19, #0xa0]
L0043  cbz      x8, L0141
L0044  cbz      x20, L0141
L0045  ldr      w1, [x8, #0x18]
L0046  mov      x0, x20
L0047  mov      x2, xzr
L0048  bl       LevelMonsterMgr::Init
L0049  ldr      x8, [x19, #0x48]
L0050  cbz      x8, L0141
L0051  adrp     x22, ext_00001
L0052  ldr      x22, [x22, #0x698]
L0053  ldr      w20, [x8, #0x60]
L0054  ldr      x0, [x22]
L0055  ldr      w9, [x0, #0xe0]
L0056  cbnz     w9, L0058
L0057  bl       ext_00016
L0058  mov      w0, w20
L0059  mov      x1, xzr
L0060  bl       FP::op_Implicit
L0061  ldr      x8, [x19, #0x48]
L0062  str      x0, [x19, #0x70]
L0063  cbz      x8, L0141
L0064  ldr      w0, [x8, #0x64]
L0065  mov      x1, xzr
L0066  bl       FP::op_Implicit
L0067  ldr      x8, [x19, #0x10]
L0068  str      x0, [x19, #0x78]
L0069  cbz      x8, L0141
L0070  adrp     x23, ext_00001
L0071  ldr      x23, [x23, #0x980]
L0072  adrp     x21, ext_00202
L0073  ldr      x20, [x8, #0x40]
L0074  ldr      x0, [x23]
L0075  ldr      x21, [x21, #0xd0]
L0076  bl       ext_00004
L0077  ldr      x2, [x21]
L0078  mov      x1, x19
L0079  mov      x3, xzr
L0080  mov      x21, x0
L0081  bl       ext_00028
L0082  cbz      x20, L0141
L0083  mov      x0, x20
L0084  mov      x1, x21
L0085  mov      x2, xzr
L0086  bl       ActorEntityMgr::add_OnActorCreate
L0087  ldr      x8, [x19, #0x10]
L0088  cbz      x8, L0141
L0089  ldr      x0, [x23]
L0090  adrp     x21, ext_00202
L0091  ldr      x20, [x8, #0x40]
L0092  ldr      x21, [x21, #0xd8]
L0093  bl       ext_00004
L0094  ldr      x2, [x21]
L0095  mov      x1, x19
L0096  mov      x3, xzr
L0097  mov      x21, x0
L0098  bl       ext_00028
L0099  cbz      x20, L0141
L0100  mov      x0, x20
L0101  mov      x1, x21
L0102  mov      x2, xzr
L0103  bl       ActorEntityMgr::add_OnActorDieAction
L0104  ldr      x8, [x19, #0x10]
L0105  cbz      x8, L0141
L0106  adrp     x9, ext_00001
L0107  ldr      x9, [x9, #0x988]
L0108  adrp     x21, ext_00202
L0109  ldr      x20, [x8, #0x40]
L0110  ldr      x0, [x9]
L0111  ldr      x21, [x21, #0xe0]
L0112  bl       ext_00004
L0113  ldr      x2, [x21]
L0114  mov      x1, x19
L0115  mov      x3, xzr
L0116  mov      x21, x0
L0117  bl       ext_00029
L0118  cbz      x20, L0141
L0119  adrp     x23, ext_00001
L0120  ldr      x23, [x23, #0x9b8]
L0121  mov      x0, x20
L0122  mov      x1, x21
L0123  mov      x2, xzr
L0124  bl       ActorEntityMgr::add_OnActorKillAction
L0125  ldr      x0, [x23]
L0126  bl       ext_00030
L0127  cbz      x0, L0141
L0128  mov      w1, #0x20d
L0129  mov      x2, xzr
L0130  bl       ParamConfigMgr::GetFloatParam
L0131  str      x0, [x19, #0xb0]
L0132  ldr      x8, [x22]
L0133  mov      w0, #1
L0134  ldr      x8, [x8, #0xb8]
L0135  ldr      x8, [x8, #0x30]
L0136  str      x8, [x19, #0xa8]
L0137  ldp      x19, x30, [sp, #0x20]
L0138  ldp      x21, x20, [sp, #0x10]
L0139  ldp      x23, x22, [sp], #0x30
L0140  ret
L0141  bl       ext_00011

; 101371  MysticalGrottoLevelLogic::OnGameStart()
L0000  ret

; 101372  MysticalGrottoLevelLogic::OnAfterCreateBattlePlayer()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x951]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa80]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa88]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0x951]
L0015  ldr      x8, [x19, #0x48]
L0016  cbz      x8, L0049
L0017  ldr      x22, [x8, #0xb8]
L0018  cbz      x22, L0049
L0019  ldr      x8, [x19, #0x10]
L0020  cbz      x8, L0048
L0021  ldr      x0, [x8, #0x38]
L0022  cbz      x0, L0048
L0023  mov      w1, wzr
L0024  mov      x2, xzr
L0025  bl       PlayerManager::GetPlayerByIdx
L0026  cbz      x0, L0049
L0027  mov      x19, x0
L0028  ldr      x0, [x22, #0x18]
L0029  cbz      x0, L0048
L0030  adrp     x23, ext_00001
L0031  ldr      x23, [x23, #0xa88]
L0032  mov      w20, wzr
L0033  ldr      w8, [x0, #0x18]
L0034  cmp      w20, w8
L0035  b.ge     L0049
L0036  ldr      x2, [x23]
L0037  ldr      x21, [x19, #0x58]
L0038  mov      w1, w20
L0039  bl       ext_00038
L0040  cbz      x21, L0048
L0041  mov      w1, w0
L0042  mov      x0, x21
L0043  mov      w2, wzr
L0044  bl       GamePlaySkillCtrl::LearnGongFa
L0045  ldr      x0, [x22, #0x18]
L0046  add      w20, w20, #1
L0047  cbnz     x0, L0033
L0048  bl       ext_00011
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  ldp      x23, x22, [sp], #0x30
L0052  ret

; 101373  MysticalGrottoLevelLogic::OnHeroSelected()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0x952]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xd60]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa80]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xe68]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xa88]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0x952]
L0023  mov      x0, x19
L0024  bl       BattleLevelLogic::AddSeasonPveBuff
L0025  ldr      x8, [x19, #0x48]
L0026  cbz      x8, L0058
L0027  ldr      x25, [x8, #0xb8]
L0028  cbz      x25, L0058
L0029  ldr      x8, [x19, #0x10]
L0030  cbz      x8, L0125
L0031  ldr      x0, [x8, #0x38]
L0032  cbz      x0, L0125
L0033  mov      w1, wzr
L0034  mov      x2, xzr
L0035  bl       PlayerManager::GetPlayerByIdx
L0036  cbz      x0, L0058
L0037  mov      x20, x0
L0038  ldr      x0, [x25, #0x20]
L0039  cbz      x0, L0125
L0040  adrp     x26, ext_00001
L0041  adrp     x27, ext_00191
L0042  ldr      x26, [x26, #0xa88]
L0043  ldr      x27, [x27, #0xe68]
L0044  mov      w21, wzr
L0045  ldr      w8, [x0, #0x18]
L0046  cmp      w21, w8
L0047  b.ge     L0064
L0048  ldr      x2, [x26]
L0049  mov      w1, w21
L0050  bl       ext_00038
L0051  mov      w1, w0
L0052  mov      x2, x20
L0053  bl       BattleLevelLogic::AddPlaySkillCfg
L0054  ldr      x0, [x25, #0x20]
L0055  add      w21, w21, #1
L0056  cbnz     x0, L0045
L0057  b        L0125
L0058  ldp      x19, x30, [sp, #0x40]
L0059  ldp      x21, x20, [sp, #0x30]
L0060  ldp      x23, x22, [sp, #0x20]
L0061  ldp      x25, x24, [sp, #0x10]
L0062  ldp      x27, x26, [sp], #0x50
L0063  ret
L0064  ldr      x8, [x20, #0x28]
L0065  cbz      x8, L0125
L0066  ldr      x21, [x8, #0x40]
L0067  cbz      x21, L0117
L0068  ldr      w8, [x21, #0x18]
L0069  cmp      w8, #1
L0070  b.lt     L0117
L0071  mov      w22, wzr
L0072  ldr      x2, [x27]
L0073  mov      x0, x21
L0074  mov      w1, w22
L0075  bl       ext_00039
L0076  mov      x1, xzr
L0077  mov      x2, xzr
L0078  mov      x23, x0
L0079  bl       ActorEntity::op_Equality
L0080  tbnz     w0, #0, L0113
L0081  ldr      x0, [x25, #0x28]
L0082  cbz      x0, L0125
L0083  mov      w24, wzr
L0084  ldr      w8, [x0, #0x18]
L0085  cmp      w24, w8
L0086  b.ge     L0105
L0087  ldr      x2, [x26]
L0088  mov      w1, w24
L0089  bl       ext_00038
L0090  cbz      x23, L0125
L0091  mov      w1, w0
L0092  ldr      x0, [x23, #0xa0]
L0093  cbz      x0, L0125
L0094  mov      x2, x23
L0095  mov      w3, wzr
L0096  mov      w4, wzr
L0097  mov      w5, wzr
L0098  mov      w6, wzr
L0099  mov      x7, xzr
L0100  bl       BuffManger::AddBuff
L0101  ldr      x0, [x25, #0x28]
L0102  add      w24, w24, #1
L0103  cbnz     x0, L0084
L0104  b        L0125
L0105  cbz      x23, L0125
L0106  ldr      x0, [x23, #0x188]
L0107  cbz      x0, L0125
L0108  ldr      x8, [x0, #0x28]
L0109  cbz      x8, L0125
L0110  ldp      x1, x2, [x8, #0x20]
L0111  mov      x3, xzr
L0112  bl       ActorData::set_HP
L0113  ldr      w8, [x21, #0x18]
L0114  add      w22, w22, #1
L0115  cmp      w22, w8
L0116  b.lt     L0072
L0117  mov      x0, x19
L0118  mov      x1, x20
L0119  ldp      x19, x30, [sp, #0x40]
L0120  ldp      x21, x20, [sp, #0x30]
L0121  ldp      x23, x22, [sp, #0x20]
L0122  ldp      x25, x24, [sp, #0x10]
L0123  ldp      x27, x26, [sp], #0x50
L0124  b        MysticalGrottoLevelLogic::SeasonPveAddMiJi
L0125  bl       ext_00011

; 101374  MysticalGrottoLevelLogic::SeasonPveAddMiJi(player)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x953]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xb8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa80]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xc0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xa88]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0x953]
L0023  ldr      x8, [x20, #0x60]
L0024  cbz      x8, L0090
L0025  ldrb     w23, [x8, #0x20]
L0026  cmp      w23, #0x18
L0027  b.hi     L0090
L0028  mov      w8, #1
L0029  lsl      w8, w8, w23
L0030  mov      w9, #0x1610000
L0031  tst      w8, w9
L0032  b.eq     L0090
L0033  cbz      x19, L0095
L0034  ldr      x8, [x19, #0x50]
L0035  cbz      x8, L0095
L0036  ldr      x20, [x8, #0x40]
L0037  cbz      x20, L0095
L0038  ldr      w8, [x20, #0x18]
L0039  cmp      w8, #1
L0040  b.lt     L0059
L0041  adrp     x24, ext_00202
L0042  ldr      x24, [x24, #0xc0]
L0043  mov      w21, wzr
L0044  ldr      x2, [x24]
L0045  ldr      x22, [x19, #0x58]
L0046  mov      x0, x20
L0047  mov      w1, w21
L0048  bl       ext_00039
L0049  cbz      x0, L0095
L0050  cbz      x22, L0095
L0051  ldr      w1, [x0, #0x28]
L0052  mov      w2, #1
L0053  mov      x0, x22
L0054  bl       GamePlaySkillCtrl::LearnGongFa
L0055  ldr      w8, [x20, #0x18]
L0056  add      w21, w21, #1
L0057  cmp      w21, w8
L0058  b.lt     L0044
L0059  cmp      w23, #0x18
L0060  b.hi     L0090
L0061  mov      w8, #1
L0062  lsl      w8, w8, w23
L0063  mov      w9, #0x1610000
L0064  tst      w8, w9
L0065  b.eq     L0090
L0066  ldr      x8, [x19, #0xd8]
L0067  cbz      x8, L0095
L0068  ldr      x20, [x8, #0x98]
L0069  cbz      x20, L0095
L0070  ldr      w8, [x20, #0x18]
L0071  cmp      w8, #1
L0072  b.lt     L0090
L0073  adrp     x22, ext_00001
L0074  ldr      x22, [x22, #0xa88]
L0075  mov      w21, wzr
L0076  ldr      x2, [x22]
L0077  mov      x0, x20
L0078  mov      w1, w21
L0079  bl       ext_00038
L0080  ldr      x8, [x19, #0x58]
L0081  cbz      x8, L0095
L0082  mov      w1, w0
L0083  mov      w2, #1
L0084  mov      x0, x8
L0085  bl       GamePlaySkillCtrl::LearnGongFa
L0086  ldr      w8, [x20, #0x18]
L0087  add      w21, w21, #1
L0088  cmp      w21, w8
L0089  b.lt     L0076
L0090  ldp      x19, x30, [sp, #0x30]
L0091  ldp      x21, x20, [sp, #0x20]
L0092  ldp      x23, x22, [sp, #0x10]
L0093  ldr      x24, [sp], #0x40
L0094  ret
L0095  bl       ext_00011

; 101375  MysticalGrottoLevelLogic::OnDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x20, x0
L0003  ldr      x8, [x20, #0xb8]!
L0004  mov      x19, x0
L0005  cbz      x8, L0014
L0006  ldr      x8, [x19, #0x10]
L0007  cbz      x8, L0026
L0008  ldr      x0, [x8, #0x58]
L0009  cbz      x0, L0026
L0010  mov      x1, x20
L0011  mov      x2, xzr
L0012  bl       FTimerMgr::DestroyTimer
L0013  str      xzr, [x20]
L0014  ldr      x8, [x19, #0x88]
L0015  cbz      x8, L0026
L0016  adrp     x9, ext_00160
L0017  ldr      d0, [x9, #0xb38]
L0018  str      wzr, [x8, #0x18]
L0019  str      d0, [x8, #0x10]
L0020  ldr      x0, [x19, #0xa0]
L0021  cbz      x0, L0026
L0022  ldp      x19, x30, [sp, #0x10]
L0023  mov      x1, xzr
L0024  ldr      x20, [sp], #0x20
L0025  b        LevelMonsterMgr::DestroyAll
L0026  bl       ext_00011

; 101376  MysticalGrottoLevelLogic::OnUpdate()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x954]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x954]
L0012  ldr      x8, [x19, #0x10]
L0013  cbz      x8, L0147
L0014  ldrb     w8, [x8, #0xa8]
L0015  cbz      w8, L0020
L0016  ldp      x19, x30, [sp, #0x20]
L0017  ldp      x21, x20, [sp, #0x10]
L0018  ldp      x23, x22, [sp], #0x30
L0019  ret
L0020  adrp     x22, ext_00001
L0021  ldr      x22, [x22, #0x698]
L0022  ldr      x20, [x19, #0xa8]
L0023  ldr      x0, [x22]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0028
L0026  bl       ext_00016
L0027  ldr      x0, [x22]
L0028  ldr      x8, [x0, #0xb8]
L0029  mov      x0, x20
L0030  mov      x2, xzr
L0031  ldr      x1, [x8, #0x30]
L0032  bl       FP::op_GreaterThan
L0033  tbz      w0, #0, L0056
L0034  ldr      x8, [x19, #0x10]
L0035  cbz      x8, L0147
L0036  ldr      x0, [x22]
L0037  ldr      x20, [x8, #0x20]
L0038  ldr      x21, [x19, #0xa8]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_00016
L0042  mov      x0, x20
L0043  mov      x1, x21
L0044  mov      x2, xzr
L0045  bl       FP::op_GreaterThanOrEqual
L0046  tbz      w0, #0, L0016
L0047  ldr      x8, [x19]
L0048  mov      x0, x19
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  ldr      x3, [x8, #0x238]
L0052  ldr      x2, [x8, #0x240]
L0053  mov      w1, wzr
L0054  ldp      x23, x22, [sp], #0x30
L0055  br       x3
L0056  ldr      x8, [x19, #0x60]
L0057  cbz      x8, L0091
L0058  ldrb     w8, [x8, #0x20]
L0059  cmp      w8, #0x16
L0060  b.ne     L0091
L0061  ldr      x8, [x19, #0x10]
L0062  cbz      x8, L0147
L0063  ldr      x0, [x8, #0x28]
L0064  cbz      x0, L0091
L0065  mov      x1, xzr
L0066  bl       Battle::GetBattleTimeByIllusion
L0067  ldr      x8, [x19, #0x48]
L0068  mov      x20, x0
L0069  cbz      x8, L0072
L0070  ldr      w21, [x8, #0x88]
L0071  b        L0073
L0072  mov      x21, xzr
L0073  ldr      x0, [x22]
L0074  ldr      w8, [x0, #0xe0]
L0075  cbnz     w8, L0077
L0076  bl       ext_00016
L0077  mov      x0, x21
L0078  mov      x1, xzr
L0079  bl       FP::op_Implicit
L0080  mov      x1, x0
L0081  mov      x0, x20
L0082  mov      x2, xzr
L0083  bl       FP::op_GreaterThanOrEqual
L0084  tbz      w0, #0, L0091
L0085  ldr      x8, [x19]
L0086  mov      x0, x19
L0087  mov      w1, wzr
L0088  ldr      x9, [x8, #0x238]
L0089  ldr      x2, [x8, #0x240]
L0090  blr      x9
L0091  ldr      x8, [x19, #0x10]
L0092  cbz      x8, L0147
L0093  ldr      x20, [x8, #0x38]
L0094  cbz      x20, L0147
L0095  mov      x0, x20
L0096  mov      x1, xzr
L0097  bl       PlayerManager::GetPlayerCnt
L0098  cmp      w0, #1
L0099  b.lt     L0121
L0100  mov      w21, w0
L0101  mov      w22, wzr
L0102  mov      x0, x20
L0103  mov      w1, w22
L0104  mov      x2, xzr
L0105  bl       PlayerManager::GetPlayerByIdx
L0106  cbz      x0, L0147
L0107  mov      x23, x0
L0108  ldr      x0, [x0, #0x28]
L0109  cbz      x0, L0147
L0110  mov      x1, xzr
L0111  bl       BattleHeroMgr::AllHeroIsDead
L0112  tbz      w0, #0, L0126
L0113  ldr      x0, [x23, #0x30]
L0114  cbz      x0, L0147
L0115  mov      x1, xzr
L0116  bl       BattleWarPartnerMgr::AllWarPartnerIsDead
L0117  tbz      w0, #0, L0126
L0118  add      w22, w22, #1
L0119  cmp      w21, w22
L0120  b.ne     L0102
L0121  ldr      x8, [x19, #0x10]
L0122  cbz      x8, L0147
L0123  mov      w9, #1
L0124  strb     w9, [x8, #0xa8]
L0125  b        L0016
L0126  mov      x0, x19
L0127  mov      w1, wzr
L0128  bl       MysticalGrottoLevelLogic::IsAllEnemyKilledToWin
L0129  tbz      w0, #0, L0140
L0130  ldr      x8, [x19]
L0131  mov      x0, x19
L0132  ldr      x9, [x8, #0x218]
L0133  ldr      x1, [x8, #0x220]
L0134  blr      x9
L0135  mov      x0, x19
L0136  ldp      x19, x30, [sp, #0x20]
L0137  ldp      x21, x20, [sp, #0x10]
L0138  ldp      x23, x22, [sp], #0x30
L0139  b        MysticalGrottoLevelLogic::CreateBattleFinishDelayTime
L0140  ldr      x0, [x19, #0xa0]
L0141  cbz      x0, L0147
L0142  ldp      x19, x30, [sp, #0x20]
L0143  ldp      x21, x20, [sp, #0x10]
L0144  mov      x1, xzr
L0145  ldp      x23, x22, [sp], #0x30
L0146  b        LevelMonsterMgr::OnUpdate
L0147  bl       ext_00011

; 101377  MysticalGrottoLevelLogic::BattleFinish(isReVive)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0007
L0003  mov      w9, #0x101
L0004  strh     w9, [x8, #0xa8]
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  bl       ext_00011

; 101378  MysticalGrottoLevelLogic::CreateBattleFinishDelayTime()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x955]
L0005  ldr      x21, [x21, #0x9b8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9b8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0x955]
L0016  ldr      x0, [x21]
L0017  bl       ext_00030
L0018  cbz      x0, L0065
L0019  adrp     x21, ext_00001
L0020  ldr      x21, [x21, #0x698]
L0021  mov      w1, #0x20b
L0022  mov      x2, xzr
L0023  bl       ParamConfigMgr::GetFloatParam
L0024  ldr      x8, [x21]
L0025  mov      x20, x0
L0026  ldr      w9, [x8, #0xe0]
L0027  cbnz     w9, L0031
L0028  mov      x0, x8
L0029  bl       ext_00016
L0030  ldr      x8, [x21]
L0031  ldr      x8, [x8, #0xb8]
L0032  mov      x0, x20
L0033  mov      x2, xzr
L0034  ldr      x1, [x8, #0x30]
L0035  bl       FP::op_LessThanOrEqual
L0036  tbz      w0, #0, L0044
L0037  ldr      x0, [x21]
L0038  ldr      w8, [x0, #0xe0]
L0039  cbnz     w8, L0042
L0040  bl       ext_00016
L0041  ldr      x0, [x21]
L0042  ldr      x8, [x0, #0xb8]
L0043  ldr      x20, [x8, #0x18]
L0044  cbz      x19, L0065
L0045  str      x20, [x19, #0xa8]
L0046  ldr      x0, [x21]
L0047  ldr      x21, [x19, #0xb0]
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0051
L0050  bl       ext_00016
L0051  mov      x0, x20
L0052  mov      x1, x21
L0053  mov      x2, xzr
L0054  bl       FP::op_Addition
L0055  ldr      x8, [x19, #0x10]
L0056  str      x0, [x19, #0xa8]
L0057  cbz      x8, L0065
L0058  ldr      x1, [x8, #0x20]
L0059  mov      x2, xzr
L0060  bl       FP::op_Addition
L0061  str      x0, [x19, #0xa8]
L0062  ldp      x19, x30, [sp, #0x10]
L0063  ldp      x21, x20, [sp], #0x20
L0064  ret
L0065  bl       ext_00011

; 101379  MysticalGrottoLevelLogic::OnStartSpawn()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0007
L0003  mov      w1, #1
L0004  mov      x2, xzr
L0005  ldr      x30, [sp], #0x10
L0006  b        LevelMonsterMgr::StartSpawn
L0007  bl       ext_00011

; 101380  MysticalGrottoLevelLogic::OnBeforeBattleWin()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0007
L0003  mov      w9, #1
L0004  strb     w9, [x8, #0xa9]
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  bl       ext_00011

; 101381  MysticalGrottoLevelLogic::OnActorCreate(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::OnActorCreate
L0006  bl       ext_00011

; 101382  MysticalGrottoLevelLogic::OnActorDie(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::OnActorDie
L0006  bl       ext_00011

; 101383  MysticalGrottoLevelLogic::OnActorKill(killer, victim)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x3, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::OnActorKill
L0006  bl       ext_00011

; 101384  MysticalGrottoLevelLogic::IsAllEnemyKilledToWin(ignoreWaitDrop)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x60]
L0002  cbz      x8, L0011
L0003  ldr      x0, [x0, #0xa0]
L0004  cbz      x0, L0011
L0005  ldr      w8, [x8, #0x10]
L0006  and      w2, w1, #1
L0007  mov      x3, xzr
L0008  mov      w1, w8
L0009  ldr      x30, [sp], #0x10
L0010  b        LevelMonsterMgr::CehckCurLevelMonsterAllKill
L0011  bl       ext_00011

; 101385  MysticalGrottoLevelLogic::SummonWave(waveID)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::SummonSpawn
L0006  bl       ext_00011

; 101386  MysticalGrottoLevelLogic::GetRefreshMonsterTime()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x60]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101387  MysticalGrottoLevelLogic::GetShowWaveTotalNum()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::get_ShowTotalWaveNum
L0006  bl       ext_00011

; 101388  MysticalGrottoLevelLogic::GetCurShowWaveNum()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x54]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101389  MysticalGrottoLevelLogic::GetKillMonsterNumber()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x68]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101390  MysticalGrottoLevelLogic::GetKillBossNumber()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0xf8]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101391  MysticalGrottoLevelLogic::GetLevelTotalTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x956]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x956]
L0011  ldr      x0, [x19, #0xa0]
L0012  cbz      x0, L0017
L0013  ldp      x19, x30, [sp, #0x10]
L0014  mov      x1, xzr
L0015  ldr      x20, [sp], #0x20
L0016  b        LevelMonsterMgr::GetLevelTotalTime
L0017  adrp     x8, ext_00001
L0018  ldr      x8, [x8, #0x698]
L0019  ldr      x0, [x8]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  ldp      x19, x30, [sp, #0x10]
L0024  mov      w0, wzr
L0025  mov      x1, xzr
L0026  ldr      x20, [sp], #0x20
L0027  b        FP::op_Implicit

; 101392  MysticalGrottoLevelLogic::TriggerSkillEvent(actror, skill)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x3, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::TriggerSkillEvent
L0006  bl       ext_00011

; 101393  MysticalGrottoLevelLogic::GetCurIntroduceMonsterID()
L0000  ldr      x8, [x0, #0xa0]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x94]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 101394  MysticalGrottoLevelLogic::GetMonsterList()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x18]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101395  MysticalGrottoLevelLogic::GetCurMonsterNum()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x957]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xcb0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x957]
L0011  ldr      x8, [x19, #0xa0]
L0012  cbz      x8, L0019
L0013  ldr      x8, [x8, #0x18]
L0014  cbz      x8, L0019
L0015  ldr      w0, [x8, #0x18]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011
