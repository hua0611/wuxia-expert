; 101337  BattleWorldBossLogic::get_m_worldBossMonsterAtkRatio()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0xe8]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101338  BattleWorldBossLogic::get_m_worldBossMonsterHpRatio()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0xf0]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101339  BattleWorldBossLogic::.ctor(context)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0x945]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0x945]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x21]
L0020  ldr      x8, [x0, #0xb8]
L0021  mov      x1, x20
L0022  ldr      x8, [x8, #0x30]
L0023  str      x8, [x19, #0xc8]
L0024  ldr      x8, [x0, #0xb8]
L0025  ldr      x8, [x8, #0x30]
L0026  str      x8, [x19, #0xd0]
L0027  ldr      x8, [x0, #0xb8]
L0028  ldr      x8, [x8, #0x30]
L0029  str      x8, [x19, #0xd8]
L0030  ldr      x8, [x0, #0xb8]
L0031  mov      x0, x19
L0032  ldr      x8, [x8, #0x30]
L0033  str      x8, [x19, #0xe0]
L0034  bl       BattleLevelLogic::.ctor
L0035  mov      w8, #3
L0036  str      w8, [x19, #0x68]
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  ldr      x22, [sp], #0x30
L0040  ret

; 101340  BattleWorldBossLogic::GetMonsterMgr()
L0000  ldr      x0, [x0, #0xa0]
L0001  ret

; 101341  BattleWorldBossLogic::ProcessBattleFin()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      w1, #0x419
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

; 101342  BattleWorldBossLogic::IsTimeOver()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x946]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x946]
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

; 101343  BattleWorldBossLogic::OnStart()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00202
L0005  ldrb     w8, [x20, #0x947]
L0006  ldr      x21, [x21, #0x78]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0038
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x980]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x988]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x80]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x88]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0x90]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x698]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0x9b8]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00202
L0031  ldr      x0, [x0, #0x78]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00202
L0034  ldr      x0, [x0, #0x98]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x20, #0x947]
L0038  ldr      x0, [x21]
L0039  bl       ext_00004
L0040  mov      x1, x19
L0041  mov      x2, xzr
L0042  mov      x20, x0
L0043  bl       LevelMonsterMgr::.ctor
L0044  ldr      x8, [x19, #0x50]
L0045  str      x20, [x19, #0xa0]
L0046  cbz      x8, L0194
L0047  adrp     x20, ext_00000
L0048  ldrb     w8, [x20, #0x6eb]
L0049  cbnz     w8, L0055
L0050  adrp     x0, ext_00001
L0051  ldr      x0, [x0, #0x688]
L0052  bl       ext_00002
L0053  mov      w8, #1
L0054  strb     w8, [x20, #0x6eb]
L0055  adrp     x20, ext_00001
L0056  ldr      x20, [x20, #0x688]
L0057  ldr      x0, [x20]
L0058  ldr      w8, [x0, #0xe0]
L0059  cbnz     w8, L0062
L0060  bl       ext_00016
L0061  ldr      x0, [x20]
L0062  ldr      x9, [x0, #0xb8]
L0063  ldr      x8, [x19, #0x48]
L0064  ldr      x10, [x9, #0x48]
L0065  ldur     q0, [x9, #0x38]
L0066  str      x10, [x19, #0xc0]
L0067  str      q0, [x19, #0xb0]
L0068  cbz      x8, L0194
L0069  ldr      x0, [x19, #0xa0]
L0070  cbz      x0, L0194
L0071  ldr      w1, [x8, #0x18]
L0072  adrp     x20, ext_00202
L0073  ldr      x20, [x20, #0x98]
L0074  mov      x2, xzr
L0075  bl       LevelMonsterMgr::Init
L0076  ldr      x0, [x20]
L0077  bl       ext_00004
L0078  mov      x1, x19
L0079  mov      x2, xzr
L0080  mov      x20, x0
L0081  bl       WorldBossDamageMgr::.ctor
L0082  ldr      x8, [x19, #0x48]
L0083  str      x20, [x19, #0xa8]
L0084  cbz      x8, L0194
L0085  cbz      x20, L0194
L0086  ldr      w1, [x8, #0x18]
L0087  mov      x0, x20
L0088  mov      x2, xzr
L0089  bl       WorldBossDamageMgr::Init
L0090  ldr      x8, [x19, #0x48]
L0091  cbz      x8, L0194
L0092  adrp     x22, ext_00001
L0093  ldr      x22, [x22, #0x698]
L0094  ldr      w20, [x8, #0x60]
L0095  ldr      x0, [x22]
L0096  ldr      w9, [x0, #0xe0]
L0097  cbnz     w9, L0099
L0098  bl       ext_00016
L0099  mov      w0, w20
L0100  mov      x1, xzr
L0101  bl       FP::op_Implicit
L0102  ldr      x8, [x19, #0x48]
L0103  str      x0, [x19, #0x70]
L0104  cbz      x8, L0194
L0105  ldr      w0, [x8, #0x64]
L0106  mov      x1, xzr
L0107  bl       FP::op_Implicit
L0108  ldr      x8, [x19, #0x10]
L0109  str      x0, [x19, #0x78]
L0110  cbz      x8, L0194
L0111  adrp     x23, ext_00001
L0112  ldr      x23, [x23, #0x980]
L0113  adrp     x21, ext_00202
L0114  ldr      x20, [x8, #0x40]
L0115  ldr      x0, [x23]
L0116  ldr      x21, [x21, #0x80]
L0117  bl       ext_00004
L0118  ldr      x2, [x21]
L0119  mov      x1, x19
L0120  mov      x3, xzr
L0121  mov      x21, x0
L0122  bl       ext_00028
L0123  cbz      x20, L0194
L0124  mov      x0, x20
L0125  mov      x1, x21
L0126  mov      x2, xzr
L0127  bl       ActorEntityMgr::add_OnActorCreate
L0128  ldr      x8, [x19, #0x10]
L0129  cbz      x8, L0194
L0130  ldr      x0, [x23]
L0131  adrp     x21, ext_00202
L0132  ldr      x20, [x8, #0x40]
L0133  ldr      x21, [x21, #0x88]
L0134  bl       ext_00004
L0135  ldr      x2, [x21]
L0136  mov      x1, x19
L0137  mov      x3, xzr
L0138  mov      x21, x0
L0139  bl       ext_00028
L0140  cbz      x20, L0194
L0141  mov      x0, x20
L0142  mov      x1, x21
L0143  mov      x2, xzr
L0144  bl       ActorEntityMgr::add_OnActorDieAction
L0145  ldr      x8, [x19, #0x10]
L0146  cbz      x8, L0194
L0147  adrp     x9, ext_00001
L0148  ldr      x9, [x9, #0x988]
L0149  adrp     x21, ext_00202
L0150  ldr      x20, [x8, #0x40]
L0151  ldr      x0, [x9]
L0152  ldr      x21, [x21, #0x90]
L0153  bl       ext_00004
L0154  ldr      x2, [x21]
L0155  mov      x1, x19
L0156  mov      x3, xzr
L0157  mov      x21, x0
L0158  bl       ext_00029
L0159  cbz      x20, L0194
L0160  adrp     x23, ext_00001
L0161  ldr      x23, [x23, #0x9b8]
L0162  mov      x0, x20
L0163  mov      x1, x21
L0164  mov      x2, xzr
L0165  bl       ActorEntityMgr::add_OnActorKillAction
L0166  ldr      x0, [x23]
L0167  bl       ext_00030
L0168  cbz      x0, L0194
L0169  mov      w1, #0x20d
L0170  mov      x2, xzr
L0171  bl       ParamConfigMgr::GetFloatParam
L0172  str      x0, [x19, #0xd0]
L0173  ldr      x8, [x22]
L0174  ldr      x8, [x8, #0xb8]
L0175  ldr      x9, [x8, #0x30]
L0176  ldr      x8, [x19, #0x48]
L0177  str      x9, [x19, #0xc8]
L0178  cbz      x8, L0194
L0179  ldr      w0, [x8, #0x58]
L0180  mov      x1, xzr
L0181  bl       FP::op_Implicit
L0182  ldr      x8, [x22]
L0183  mov      x2, xzr
L0184  ldr      x8, [x8, #0xb8]
L0185  ldr      x1, [x8, #0x18]
L0186  bl       FP::op_Multiply
L0187  mov      x8, x0
L0188  str      x8, [x19, #0xe0]
L0189  ldp      x19, x30, [sp, #0x20]
L0190  ldp      x21, x20, [sp, #0x10]
L0191  mov      w0, #1
L0192  ldp      x23, x22, [sp], #0x30
L0193  ret
L0194  bl       ext_00011

; 101344  BattleWorldBossLogic::OnGameStart()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00202
L0005  ldrb     w8, [x20, #0x948]
L0006  ldr      x21, [x21, #0xa0]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xa8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0x9b8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xa0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0x948]
L0020  ldr      x0, [x21]
L0021  bl       ext_00030
L0022  ldr      x8, [x19, #0x48]
L0023  cbz      x8, L0061
L0024  cbz      x0, L0061
L0025  ldr      w1, [x8, #0x18]
L0026  mov      x2, xzr
L0027  bl       WorldBossConfigMgr::GetWorldBossConfig
L0028  cbz      x0, L0057
L0029  adrp     x22, ext_00191
L0030  adrp     x21, ext_00202
L0031  ldr      x22, [x22, #0x9b8]
L0032  ldr      x21, [x21, #0xa8]
L0033  mov      x20, x0
L0034  mov      x0, x19
L0035  mov      x1, x20
L0036  bl       BattleWorldBossLogic::DropInit
L0037  ldr      x0, [x22]
L0038  ldr      w8, [x0, #0xe0]
L0039  cbnz     w8, L0041
L0040  bl       ext_00016
L0041  ldr      x1, [x21]
L0042  mov      w0, #0x418
L0043  bl       ext_00258
L0044  cbz      x0, L0061
L0045  ldr      w8, [x20, #0x24]
L0046  mov      x2, x0
L0047  mov      w1, #0x418
L0048  mov      w3, #1
L0049  str      w8, [x0, #0x10]
L0050  mov      x0, x19
L0051  ldp      x19, x30, [sp, #0x20]
L0052  ldp      x21, x20, [sp, #0x10]
L0053  mov      w4, wzr
L0054  mov      x5, xzr
L0055  ldr      x22, [sp], #0x30
L0056  b        Entity::SendVisualEvent
L0057  ldp      x19, x30, [sp, #0x20]
L0058  ldp      x21, x20, [sp, #0x10]
L0059  ldr      x22, [sp], #0x30
L0060  ret
L0061  bl       ext_00011

; 101345  BattleWorldBossLogic::DropInit(cfg)
L0000  sub      sp, sp, #0x70
L0001  str      x26, [sp, #0x20]
L0002  stp      x25, x24, [sp, #0x30]
L0003  stp      x23, x22, [sp, #0x40]
L0004  stp      x21, x20, [sp, #0x50]
L0005  stp      x19, x30, [sp, #0x60]
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0x949]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xb0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x9b8]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0x949]
L0022  cbz      x20, L0113
L0023  ldr      x8, [x19, #0x60]
L0024  cbz      x8, L0028
L0025  ldrb     w8, [x8, #0x20]
L0026  cmp      w8, #0x14
L0027  b.eq     L0113
L0028  adrp     x8, ext_00001
L0029  ldr      x8, [x8, #0x9b8]
L0030  ldr      w24, [x20, #0x28]
L0031  ldr      x0, [x8]
L0032  bl       ext_00030
L0033  cbz      x0, L0112
L0034  adrp     x20, ext_00202
L0035  ldr      x20, [x20, #0xb0]
L0036  mov      w1, #0x224
L0037  mov      x2, xzr
L0038  bl       ParamConfigMgr::GetIntParam
L0039  ldr      x8, [x20]
L0040  mov      w20, w0
L0041  mov      x0, x8
L0042  bl       ext_00030
L0043  cbz      x0, L0112
L0044  mov      w1, w20
L0045  mov      x2, xzr
L0046  bl       DropItemConfigMgr::GetDropItemCfg
L0047  cbz      x0, L0113
L0048  ldr      x8, [x19, #0x10]
L0049  cbz      x8, L0112
L0050  mov      x20, x0
L0051  ldr      x0, [x8, #0x38]
L0052  cbz      x0, L0112
L0053  mov      x1, xzr
L0054  bl       PlayerManager::GetPlayerCnt
L0055  cmp      w0, #1
L0056  b.lt     L0113
L0057  ldr      x8, [x19, #0x10]
L0058  cbz      x8, L0112
L0059  adrp     x25, ext_00001
L0060  ldr      x25, [x25, #0x698]
L0061  mov      w21, wzr
L0062  ldr      x0, [x8, #0x38]
L0063  cbz      x0, L0112
L0064  mov      x1, xzr
L0065  bl       PlayerManager::GetPlayerCnt
L0066  cmp      w21, w0
L0067  b.ge     L0113
L0068  ldr      x8, [x19, #0x10]
L0069  cbz      x8, L0112
L0070  ldr      x0, [x8, #0x38]
L0071  cbz      x0, L0112
L0072  mov      w1, w21
L0073  mov      x2, xzr
L0074  bl       PlayerManager::GetPlayerByIdx
L0075  cmp      w24, #1
L0076  b.lt     L0109
L0077  mov      x22, x0
L0078  mov      w26, wzr
L0079  ldr      x0, [x25]
L0080  ldr      w8, [x0, #0xe0]
L0081  cbnz     w8, L0083
L0082  bl       ext_00016
L0083  lsr      w8, w26, #2
L0084  sub      w0, w8, #1
L0085  mov      x1, xzr
L0086  bl       FP::op_Implicit
L0087  and      w8, w26, #3
L0088  mov      x23, x0
L0089  sub      w0, w8, #2
L0090  mov      x1, xzr
L0091  bl       FP::op_Implicit
L0092  cbz      x22, L0112
L0093  mov      x8, x0
L0094  ldr      x0, [x22, #0x48]
L0095  cbz      x0, L0112
L0096  ldr      x9, [x25]
L0097  ldr      x4, [x22, #0x18]
L0098  add      x2, sp, #8
L0099  mov      x1, x20
L0100  ldr      x9, [x9, #0xb8]
L0101  mov      x5, xzr
L0102  ldr      x3, [x9, #0x30]
L0103  stp      x23, xzr, [sp, #8]
L0104  str      x8, [sp, #0x18]
L0105  bl       BattleDropItemMgr::InstanceDropClickItemEntity
L0106  add      w26, w26, #1
L0107  cmp      w24, w26
L0108  b.ne     L0079
L0109  ldr      x8, [x19, #0x10]
L0110  add      w21, w21, #1
L0111  cbnz     x8, L0062
L0112  bl       ext_00011
L0113  ldp      x19, x30, [sp, #0x60]
L0114  ldp      x21, x20, [sp, #0x50]
L0115  ldp      x23, x22, [sp, #0x40]
L0116  ldp      x25, x24, [sp, #0x30]
L0117  ldr      x26, [sp, #0x20]
L0118  add      sp, sp, #0x70
L0119  ret

; 101346  BattleWorldBossLogic::OnHeroSelected()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       BattleLevelLogic::AddSeasonPveBuff
L0003  ldr      x8, [x19, #0x60]
L0004  cbz      x8, L0011
L0005  ldrb     w8, [x8, #0x20]
L0006  cmp      w8, #0x14
L0007  b.ne     L0011
L0008  mov      x0, x19
L0009  ldp      x19, x30, [sp], #0x10
L0010  b        BattleWorldBossLogic::SeasonPveAddMiJi
L0011  ldp      x19, x30, [sp], #0x10
L0012  ret

; 101347  BattleWorldBossLogic::SeasonPveAddMiJi()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x94a]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xb8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa80]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xc0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xa88]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x94a]
L0021  ldr      x8, [x19, #0x10]
L0022  cbz      x8, L0083
L0023  ldr      x0, [x8, #0x38]
L0024  cbz      x0, L0083
L0025  mov      w1, wzr
L0026  mov      x2, xzr
L0027  bl       PlayerManager::GetPlayerByIdx
L0028  cbz      x0, L0079
L0029  ldr      x8, [x0, #0x50]
L0030  mov      x19, x0
L0031  cbz      x8, L0083
L0032  ldr      x20, [x8, #0x40]
L0033  cbz      x20, L0083
L0034  ldr      w8, [x20, #0x18]
L0035  cmp      w8, #1
L0036  b.lt     L0055
L0037  adrp     x23, ext_00202
L0038  ldr      x23, [x23, #0xc0]
L0039  mov      w21, wzr
L0040  ldr      x2, [x23]
L0041  ldr      x22, [x19, #0x58]
L0042  mov      x0, x20
L0043  mov      w1, w21
L0044  bl       ext_00039
L0045  cbz      x0, L0083
L0046  cbz      x22, L0083
L0047  ldr      w1, [x0, #0x28]
L0048  mov      w2, #1
L0049  mov      x0, x22
L0050  bl       GamePlaySkillCtrl::LearnGongFa
L0051  ldr      w8, [x20, #0x18]
L0052  add      w21, w21, #1
L0053  cmp      w21, w8
L0054  b.lt     L0040
L0055  ldr      x8, [x19, #0xd8]
L0056  cbz      x8, L0083
L0057  ldr      x20, [x8, #0x98]
L0058  cbz      x20, L0083
L0059  ldr      w8, [x20, #0x18]
L0060  cmp      w8, #1
L0061  b.lt     L0079
L0062  adrp     x22, ext_00001
L0063  ldr      x22, [x22, #0xa88]
L0064  mov      w21, wzr
L0065  ldr      x2, [x22]
L0066  mov      x0, x20
L0067  mov      w1, w21
L0068  bl       ext_00038
L0069  ldr      x8, [x19, #0x58]
L0070  cbz      x8, L0083
L0071  mov      w1, w0
L0072  mov      w2, #1
L0073  mov      x0, x8
L0074  bl       GamePlaySkillCtrl::LearnGongFa
L0075  ldr      w8, [x20, #0x18]
L0076  add      w21, w21, #1
L0077  cmp      w21, w8
L0078  b.lt     L0065
L0079  ldp      x19, x30, [sp, #0x20]
L0080  ldp      x21, x20, [sp, #0x10]
L0081  ldp      x23, x22, [sp], #0x30
L0082  ret
L0083  bl       ext_00011

; 101348  BattleWorldBossLogic::OnInit()
L0000  mov      w0, #1
L0001  ret

; 101349  BattleWorldBossLogic::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x88]
L0002  cbz      x8, L0017
L0003  adrp     x9, ext_00160
L0004  ldr      d0, [x9, #0xb38]
L0005  str      wzr, [x8, #0x18]
L0006  mov      x19, x0
L0007  str      d0, [x8, #0x10]
L0008  ldr      x0, [x0, #0xa0]
L0009  cbz      x0, L0017
L0010  mov      x1, xzr
L0011  bl       LevelMonsterMgr::DestroyAll
L0012  ldr      x0, [x19, #0xa8]
L0013  cbz      x0, L0017
L0014  mov      x1, xzr
L0015  ldp      x19, x30, [sp], #0x10
L0016  b        WorldBossDamageMgr::OnDestroy
L0017  bl       ext_00011

; 101350  BattleWorldBossLogic::OnUpdate()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x94b]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x94b]
L0013  ldr      x8, [x19, #0x10]
L0014  cbz      x8, L0111
L0015  ldrb     w8, [x8, #0xa8]
L0016  cbnz     w8, L0040
L0017  ldr      x8, [x19]
L0018  adrp     x22, ext_00001
L0019  ldr      x20, [x19, #0xe0]
L0020  mov      x0, x19
L0021  ldr      x9, [x8, #0x338]
L0022  ldr      x1, [x8, #0x340]
L0023  ldr      x22, [x22, #0x698]
L0024  blr      x9
L0025  ldr      x8, [x22]
L0026  mov      x21, x0
L0027  ldr      w9, [x8, #0xe0]
L0028  cbnz     w9, L0031
L0029  mov      x0, x8
L0030  bl       ext_00016
L0031  mov      x0, x20
L0032  mov      x1, x21
L0033  mov      x2, xzr
L0034  bl       FP::op_LessThan
L0035  tbz      w0, #0, L0045
L0036  ldr      x8, [x19, #0x10]
L0037  cbz      x8, L0111
L0038  mov      w9, #0x101
L0039  strh     w9, [x8, #0xa8]
L0040  ldp      x19, x30, [sp, #0x30]
L0041  ldp      x21, x20, [sp, #0x20]
L0042  ldp      x23, x22, [sp, #0x10]
L0043  ldr      x24, [sp], #0x40
L0044  ret
L0045  ldr      x0, [x22]
L0046  ldr      x20, [x19, #0xc8]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0051
L0049  bl       ext_00016
L0050  ldr      x0, [x22]
L0051  ldr      x8, [x0, #0xb8]
L0052  mov      x0, x20
L0053  mov      x2, xzr
L0054  ldr      x1, [x8, #0x30]
L0055  bl       FP::op_GreaterThan
L0056  ldr      x8, [x19, #0x10]
L0057  cbz      x8, L0111
L0058  tbz      w0, #0, L0071
L0059  ldr      x0, [x22]
L0060  ldr      x20, [x8, #0x20]
L0061  ldr      x21, [x19, #0xc8]
L0062  ldr      w8, [x0, #0xe0]
L0063  cbnz     w8, L0065
L0064  bl       ext_00016
L0065  mov      x0, x20
L0066  mov      x1, x21
L0067  mov      x2, xzr
L0068  bl       FP::op_GreaterThanOrEqual
L0069  tbnz     w0, #0, L0036
L0070  b        L0040
L0071  ldr      x20, [x8, #0x38]
L0072  cbz      x20, L0111
L0073  mov      x0, x20
L0074  mov      x1, xzr
L0075  bl       PlayerManager::GetPlayerCnt
L0076  cmp      w0, #1
L0077  b.lt     L0103
L0078  mov      w21, w0
L0079  mov      w22, wzr
L0080  mov      w24, #1
L0081  mov      x0, x20
L0082  mov      w1, w22
L0083  mov      x2, xzr
L0084  bl       PlayerManager::GetPlayerByIdx
L0085  cbz      x0, L0111
L0086  mov      x23, x0
L0087  ldr      x0, [x0, #0x28]
L0088  cbz      x0, L0111
L0089  mov      x1, xzr
L0090  bl       BattleHeroMgr::AllHeroIsDead
L0091  tbz      w0, #0, L0100
L0092  ldr      x0, [x23, #0x30]
L0093  cbz      x0, L0111
L0094  mov      x1, xzr
L0095  bl       BattleWarPartnerMgr::AllWarPartnerIsDead
L0096  tbz      w0, #0, L0100
L0097  ldr      x8, [x19, #0x10]
L0098  cbz      x8, L0111
L0099  strb     w24, [x8, #0xa8]
L0100  add      w22, w22, #1
L0101  cmp      w21, w22
L0102  b.ne     L0081
L0103  ldr      x0, [x19, #0xa0]
L0104  cbz      x0, L0111
L0105  ldp      x19, x30, [sp, #0x30]
L0106  ldp      x21, x20, [sp, #0x20]
L0107  ldp      x23, x22, [sp, #0x10]
L0108  mov      x1, xzr
L0109  ldr      x24, [sp], #0x40
L0110  b        LevelMonsterMgr::OnUpdate
L0111  bl       ext_00011

; 101351  BattleWorldBossLogic::OnStartSpawn()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0xa0]
L0003  cbz      x0, L0013
L0004  mov      w1, #1
L0005  mov      x2, xzr
L0006  bl       LevelMonsterMgr::StartSpawn
L0007  ldr      x8, [x19, #0x10]
L0008  cbz      x8, L0013
L0009  ldr      x8, [x8, #0x20]
L0010  str      x8, [x19, #0xd8]
L0011  ldp      x19, x30, [sp], #0x10
L0012  ret
L0013  bl       ext_00011

; 101352  BattleWorldBossLogic::GetRefreshMonsterTime()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x60]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101353  BattleWorldBossLogic::GetShowWaveTotalNum()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::get_ShowTotalWaveNum
L0006  bl       ext_00011

; 101354  BattleWorldBossLogic::GetCurShowWaveNum()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x54]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101355  BattleWorldBossLogic::SummonWave(waveID)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::SummonSpawn
L0006  bl       ext_00011

; 101356  BattleWorldBossLogic::StartRandomSkillOperate()
L0000  ret

; 101357  BattleWorldBossLogic::TriggerSkillEvent(actror, skill)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x3, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::TriggerSkillEvent
L0006  bl       ext_00011

; 101358  BattleWorldBossLogic::OnAfterCreateBattlePlayer()
L0000  ret

; 101359  BattleWorldBossLogic::OnActorCreate(actor)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0016
L0003  ldr      x8, [x1]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  ldp      x9, x1, [x8, #0x1e8]
L0008  blr      x9
L0009  ldr      x0, [x20, #0xa0]
L0010  cbz      x0, L0016
L0011  mov      x1, x19
L0012  ldp      x19, x30, [sp, #0x10]
L0013  mov      x2, xzr
L0014  ldr      x20, [sp], #0x20
L0015  b        LevelMonsterMgr::OnActorCreate
L0016  bl       ext_00011

; 101360  BattleWorldBossLogic::OnActorDie(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::OnActorDie
L0006  bl       ext_00011

; 101361  BattleWorldBossLogic::OnActorKill(killer, victim)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x3, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::OnActorKill
L0006  bl       ext_00011

; 101362  BattleWorldBossLogic::GetMonsterList()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x18]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101363  BattleWorldBossLogic::GetCurMonsterNum()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x94c]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xcb0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x94c]
L0011  ldr      x8, [x19, #0xa0]
L0012  cbz      x8, L0019
L0013  ldr      x8, [x8, #0x18]
L0014  cbz      x8, L0019
L0015  ldr      w0, [x8, #0x18]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011

; 101364  BattleWorldBossLogic::GetCurIntroduceMonsterID()
L0000  ldr      x8, [x0, #0xa0]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x94]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 101365  BattleWorldBossLogic::GetBattleFightTime()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x94d]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x94d]
L0013  ldr      x0, [x21]
L0014  ldr      x20, [x19, #0xd8]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0018
L0017  bl       ext_00016
L0018  mov      w0, wzr
L0019  mov      x1, xzr
L0020  bl       FP::op_Implicit
L0021  mov      x1, x0
L0022  mov      x0, x20
L0023  mov      x2, xzr
L0024  bl       FP::op_Equality
L0025  tbz      w0, #0, L0036
L0026  ldr      x0, [x21]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0031
L0029  bl       ext_00016
L0030  ldr      x0, [x21]
L0031  ldr      x8, [x0, #0xb8]
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldr      x0, [x8, #0x30]
L0034  ldp      x21, x20, [sp], #0x20
L0035  ret
L0036  ldr      x8, [x19, #0x10]
L0037  cbz      x8, L0050
L0038  ldr      x0, [x21]
L0039  ldr      x20, [x8, #0x20]
L0040  ldr      x19, [x19, #0xd8]
L0041  ldr      w8, [x0, #0xe0]
L0042  cbnz     w8, L0044
L0043  bl       ext_00016
L0044  mov      x1, x19
L0045  ldp      x19, x30, [sp, #0x10]
L0046  mov      x0, x20
L0047  mov      x2, xzr
L0048  ldp      x21, x20, [sp], #0x20
L0049  b        FP::op_Subtraction
L0050  bl       ext_00011
