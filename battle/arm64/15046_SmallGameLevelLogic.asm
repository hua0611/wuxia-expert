; 101428  SmallGameLevelLogic::.ctor(context)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0x966]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0x966]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x21]
L0020  ldr      x8, [x0, #0xb8]
L0021  mov      x1, x20
L0022  ldr      x8, [x8, #0x30]
L0023  str      x8, [x19, #0xb8]
L0024  ldr      x8, [x0, #0xb8]
L0025  mov      x0, x19
L0026  ldr      x8, [x8, #0x30]
L0027  str      x8, [x19, #0xc0]
L0028  bl       BattleLevelLogic::.ctor
L0029  mov      w8, #2
L0030  str      w8, [x19, #0x68]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  ldr      x22, [sp], #0x30
L0034  ret

; 101429  SmallGameLevelLogic::GetMonsterMgr()
L0000  ldr      x0, [x0, #0xa0]
L0001  ret

; 101430  SmallGameLevelLogic::ProcessBattleFin()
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

; 101431  SmallGameLevelLogic::IsTimeOver()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x967]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x967]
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

; 101432  SmallGameLevelLogic::OnStart()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00202
L0005  ldrb     w8, [x20, #0x968]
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
L0025  ldr      x0, [x0, #0x120]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0x128]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00202
L0031  ldr      x0, [x0, #0x130]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0x968]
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
L0075  ldr      x21, [x21, #0x120]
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
L0092  ldr      x21, [x21, #0x128]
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
L0111  ldr      x21, [x21, #0x130]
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
L0131  str      x0, [x19, #0xc0]
L0132  ldr      x8, [x22]
L0133  mov      w0, #1
L0134  ldr      x8, [x8, #0xb8]
L0135  ldr      x8, [x8, #0x30]
L0136  str      x8, [x19, #0xb8]
L0137  ldp      x19, x30, [sp, #0x20]
L0138  ldp      x21, x20, [sp, #0x10]
L0139  ldp      x23, x22, [sp], #0x30
L0140  ret
L0141  bl       ext_00011

; 101433  SmallGameLevelLogic::GetLevelTotalTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x969]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x969]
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

; 101434  SmallGameLevelLogic::OnSmallGameMoveWeapon(gid, isMoveToSelectArea, selectGridIDList)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0x96a]
L0005  mov      x20, x3
L0006  mov      w22, w2
L0007  mov      w19, w1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x538]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x548]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x23, #0x96a]
L0018  ldr      x21, [x21, #0xa8]
L0019  tbz      w22, #0, L0033
L0020  cbz      x20, L0051
L0021  ldr      w8, [x20, #0x18]
L0022  cmp      w8, #1
L0023  b.lt     L0042
L0024  adrp     x8, ext_00023
L0025  ldr      x8, [x8, #0x548]
L0026  mov      x0, x20
L0027  mov      w1, wzr
L0028  ldr      x2, [x8]
L0029  bl       ext_00193
L0030  mov      w2, w0
L0031  cbnz     x21, L0044
L0032  b        L0051
L0033  cbz      x21, L0051
L0034  mov      x0, x21
L0035  mov      w1, w19
L0036  mov      x2, x20
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  mov      x3, xzr
L0040  ldp      x23, x22, [sp], #0x30
L0041  b        SmallGameEquipComposeMgr::UnloadRepeatPosEquipAndAdd
L0042  mov      w2, wzr
L0043  cbz      x21, L0051
L0044  mov      x0, x21
L0045  mov      w1, w19
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  mov      x3, xzr
L0049  ldp      x23, x22, [sp], #0x30
L0050  b        SmallGameEquipComposeMgr::CheckIsCanUpdateInSelectArea
L0051  bl       ext_00011

; 101435  SmallGameLevelLogic::OnSmallGameReRandomWeapon()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x10]
L0003  cbz      x8, L0030
L0004  mov      x19, x0
L0005  ldr      x0, [x8, #0x38]
L0006  cbz      x0, L0030
L0007  mov      w1, wzr
L0008  mov      x2, xzr
L0009  bl       PlayerManager::GetPlayerByIdx
L0010  cbz      x0, L0019
L0011  mov      x20, x0
L0012  ldr      x0, [x19, #0xa8]
L0013  cbz      x0, L0030
L0014  mov      x1, xzr
L0015  bl       SmallGameEquipComposeMgr::GetRefreshNeed
L0016  ldr      w8, [x20, #0x70]
L0017  subs     w1, w8, w0
L0018  b.ge     L0022
L0019  ldp      x19, x30, [sp, #0x10]
L0020  ldr      x20, [sp], #0x20
L0021  ret
L0022  mov      x0, x20
L0023  bl       BattlePlayer::set_SmallGameCurrencyCount
L0024  ldr      x0, [x19, #0xa8]
L0025  cbz      x0, L0030
L0026  ldp      x19, x30, [sp, #0x10]
L0027  mov      x1, xzr
L0028  ldr      x20, [sp], #0x20
L0029  b        SmallGameEquipComposeMgr::ReRandomSelectAreaEquips
L0030  bl       ext_00011

; 101436  SmallGameLevelLogic::OnGameStart()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00202
L0005  ldrb     w8, [x21, #0x96b]
L0006  ldr      x20, [x20, #0x138]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0x138]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x140]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0x96b]
L0017  mov      x0, x19
L0018  bl       SmallGameLevelLogic::InitHero
L0019  ldr      x0, [x20]
L0020  bl       ext_00004
L0021  mov      x1, x19
L0022  mov      x2, xzr
L0023  mov      x20, x0
L0024  bl       SmallGameEquipComposeMgr::.ctor
L0025  str      x20, [x19, #0xa8]
L0026  cbz      x20, L0051
L0027  adrp     x22, ext_00202
L0028  ldr      x22, [x22, #0x140]
L0029  mov      x0, x20
L0030  mov      x1, xzr
L0031  bl       SmallGameEquipComposeMgr::Init
L0032  ldr      x8, [x19]
L0033  mov      x0, x19
L0034  ldr      x9, [x8, #0x268]
L0035  ldr      x1, [x8, #0x270]
L0036  blr      x9
L0037  ldr      x0, [x22]
L0038  ldp      x20, x21, [x19, #0xa0]
L0039  bl       ext_00004
L0040  mov      x1, x19
L0041  mov      x2, x21
L0042  mov      x3, x20
L0043  mov      x4, xzr
L0044  mov      x22, x0
L0045  bl       SmallGameHeroSkillMgr::.ctor
L0046  str      x22, [x19, #0xb0]
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  ldr      x22, [sp], #0x30
L0050  ret
L0051  bl       ext_00011

; 101437  SmallGameLevelLogic::InitHero()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  ldrb     w8, [x19, #0x96c]
L0004  mov      x20, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0x148]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xd70]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x19, #0x96c]
L0014  ldr      x8, [x20, #0x10]
L0015  cbz      x8, L0060
L0016  ldr      x0, [x8, #0x38]
L0017  cbz      x0, L0060
L0018  mov      w1, wzr
L0019  mov      x2, xzr
L0020  bl       PlayerManager::GetPlayerByIdx
L0021  cbz      x0, L0057
L0022  ldr      x8, [x20, #0x60]
L0023  cbz      x8, L0057
L0024  adrp     x8, ext_00202
L0025  ldr      x8, [x8, #0x148]
L0026  mov      x19, x0
L0027  ldr      x0, [x8]
L0028  bl       ext_00030
L0029  ldr      x8, [x20, #0x60]
L0030  cbz      x8, L0060
L0031  cbz      x0, L0060
L0032  ldr      w1, [x8, #0x10]
L0033  mov      x2, xzr
L0034  bl       SmallGameConfigMgr::GetLevelConfig
L0035  cbz      x0, L0057
L0036  adrp     x8, ext_00191
L0037  ldr      x8, [x8, #0xd70]
L0038  mov      x21, x0
L0039  ldr      x0, [x8]
L0040  bl       ext_00004
L0041  mov      x20, x0
L0042  bl       HeroBaseData::.ctor
L0043  cbz      x20, L0060
L0044  ldr      w8, [x21, #0x14]
L0045  movi     v0.2s, #1
L0046  mov      w9, #1
L0047  str      d0, [x20, #0x20]
L0048  str      w8, [x20, #0x14]
L0049  strb     w9, [x20, #0x50]
L0050  ldr      x0, [x19, #0x28]
L0051  cbz      x0, L0060
L0052  ldp      x19, x30, [sp, #0x10]
L0053  mov      x1, x20
L0054  mov      x2, xzr
L0055  ldp      x21, x20, [sp], #0x20
L0056  b        BattleHeroMgr::SmallGameAddHero
L0057  ldp      x19, x30, [sp, #0x10]
L0058  ldp      x21, x20, [sp], #0x20
L0059  ret
L0060  bl       ext_00011

; 101438  SmallGameLevelLogic::OnDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x20, x0
L0003  ldr      x8, [x20, #0xc8]!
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

; 101439  SmallGameLevelLogic::OnUpdate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x96d]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x96d]
L0012  ldr      x8, [x19, #0x10]
L0013  cbz      x8, L0108
L0014  ldrb     w8, [x8, #0xa8]
L0015  cbz      w8, L0020
L0016  ldp      x19, x30, [sp, #0x20]
L0017  ldp      x21, x20, [sp, #0x10]
L0018  ldr      x22, [sp], #0x30
L0019  ret
L0020  adrp     x21, ext_00001
L0021  ldr      x21, [x21, #0x698]
L0022  ldr      x20, [x19, #0xb8]
L0023  ldr      x0, [x21]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0028
L0026  bl       ext_00016
L0027  ldr      x0, [x21]
L0028  ldr      x8, [x0, #0xb8]
L0029  mov      x0, x20
L0030  mov      x2, xzr
L0031  ldr      x1, [x8, #0x30]
L0032  bl       FP::op_GreaterThan
L0033  ldr      x8, [x19, #0x10]
L0034  cbz      x8, L0108
L0035  tbz      w0, #0, L0056
L0036  ldr      x0, [x21]
L0037  ldr      x20, [x8, #0x20]
L0038  ldr      x21, [x19, #0xb8]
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
L0054  ldr      x22, [sp], #0x30
L0055  br       x3
L0056  ldr      x20, [x8, #0x38]
L0057  cbz      x20, L0108
L0058  mov      x0, x20
L0059  mov      x1, xzr
L0060  bl       PlayerManager::GetPlayerCnt
L0061  cmp      w0, #1
L0062  b.lt     L0078
L0063  mov      w21, w0
L0064  mov      w22, wzr
L0065  mov      x0, x20
L0066  mov      w1, w22
L0067  mov      x2, xzr
L0068  bl       PlayerManager::GetPlayerByIdx
L0069  cbz      x0, L0108
L0070  ldr      x0, [x0, #0x28]
L0071  cbz      x0, L0108
L0072  mov      x1, xzr
L0073  bl       BattleHeroMgr::AllHeroIsDead
L0074  tbz      w0, #0, L0083
L0075  add      w22, w22, #1
L0076  cmp      w21, w22
L0077  b.ne     L0065
L0078  ldr      x8, [x19, #0x10]
L0079  cbz      x8, L0108
L0080  mov      w9, #1
L0081  strb     w9, [x8, #0xa8]
L0082  b        L0016
L0083  mov      x0, x19
L0084  mov      w1, wzr
L0085  bl       SmallGameLevelLogic::IsAllEnemyKilledToWin
L0086  tbz      w0, #0, L0097
L0087  ldr      x8, [x19]
L0088  mov      x0, x19
L0089  ldr      x9, [x8, #0x218]
L0090  ldr      x1, [x8, #0x220]
L0091  blr      x9
L0092  mov      x0, x19
L0093  ldp      x19, x30, [sp, #0x20]
L0094  ldp      x21, x20, [sp, #0x10]
L0095  ldr      x22, [sp], #0x30
L0096  b        SmallGameLevelLogic::CreateBattleFinishDelayTime
L0097  ldr      x0, [x19, #0xa0]
L0098  cbz      x0, L0108
L0099  mov      x1, xzr
L0100  bl       LevelMonsterMgr::OnUpdate
L0101  ldr      x0, [x19, #0xb0]
L0102  cbz      x0, L0108
L0103  ldp      x19, x30, [sp, #0x20]
L0104  ldp      x21, x20, [sp, #0x10]
L0105  mov      x1, xzr
L0106  ldr      x22, [sp], #0x30
L0107  b        SmallGameHeroSkillMgr::OnUpdate
L0108  bl       ext_00011

; 101440  SmallGameLevelLogic::BattleFinish(isReVive)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0007
L0003  mov      w9, #0x101
L0004  strh     w9, [x8, #0xa8]
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  bl       ext_00011

; 101441  SmallGameLevelLogic::CreateBattleFinishDelayTime()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x96e]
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
L0015  strb     w8, [x20, #0x96e]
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
L0045  str      x20, [x19, #0xb8]
L0046  ldr      x0, [x21]
L0047  ldr      x21, [x19, #0xc0]
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0051
L0050  bl       ext_00016
L0051  mov      x0, x20
L0052  mov      x1, x21
L0053  mov      x2, xzr
L0054  bl       FP::op_Addition
L0055  ldr      x8, [x19, #0x10]
L0056  str      x0, [x19, #0xb8]
L0057  cbz      x8, L0065
L0058  ldr      x1, [x8, #0x20]
L0059  mov      x2, xzr
L0060  bl       FP::op_Addition
L0061  str      x0, [x19, #0xb8]
L0062  ldp      x19, x30, [sp, #0x10]
L0063  ldp      x21, x20, [sp], #0x20
L0064  ret
L0065  bl       ext_00011

; 101442  SmallGameLevelLogic::OnStartSpawn()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0007
L0003  mov      w1, #1
L0004  mov      x2, xzr
L0005  ldr      x30, [sp], #0x10
L0006  b        LevelMonsterMgr::StartSpawn
L0007  bl       ext_00011

; 101443  SmallGameLevelLogic::OnBeforeBattleWin()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0007
L0003  mov      w9, #1
L0004  strb     w9, [x8, #0xa9]
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  bl       ext_00011

; 101444  SmallGameLevelLogic::OnActorCreate(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::OnActorCreate
L0006  bl       ext_00011

; 101445  SmallGameLevelLogic::OnActorDie(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::OnActorDie
L0006  bl       ext_00011

; 101446  SmallGameLevelLogic::OnActorKill(killer, victim)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x3, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::OnActorKill
L0006  bl       ext_00011

; 101447  SmallGameLevelLogic::IsAllEnemyKilledToWin(ignoreWaitDrop)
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

; 101448  SmallGameLevelLogic::SummonWave(waveID)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::SummonSpawn
L0006  bl       ext_00011

; 101449  SmallGameLevelLogic::GetRefreshMonsterTime()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x60]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101450  SmallGameLevelLogic::GetShowWaveTotalNum()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::get_ShowTotalWaveNum
L0006  bl       ext_00011

; 101451  SmallGameLevelLogic::GetCurShowWaveNum()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x54]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101452  SmallGameLevelLogic::GetKillMonsterNumber()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x68]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101453  SmallGameLevelLogic::GetKillBossNumber()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0xf8]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101454  SmallGameLevelLogic::TriggerSkillEvent(actror, skill)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x3, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::TriggerSkillEvent
L0006  bl       ext_00011

; 101455  SmallGameLevelLogic::GetCurIntroduceMonsterID()
L0000  ldr      x8, [x0, #0xa0]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x94]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 101456  SmallGameLevelLogic::GetMonsterList()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x18]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101457  SmallGameLevelLogic::GetCurMonsterNum()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x96f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xcb0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x96f]
L0011  ldr      x8, [x19, #0xa0]
L0012  cbz      x8, L0019
L0013  ldr      x8, [x8, #0x18]
L0014  cbz      x8, L0019
L0015  ldr      w0, [x8, #0x18]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011

; 101458  SmallGameLevelLogic::GetSmallGameEquipLeftCD(equipGID)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa8]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        SmallGameEquipComposeMgr::GetSmallGameEquipLeftCD
L0006  bl       ext_00011
