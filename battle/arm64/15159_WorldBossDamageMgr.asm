; 102117  WorldBossDamageMgr::.ctor(logic)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xad6]
L0006  ldr      x21, [x21, #0xa50]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x8e8]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xad6]
L0018  ldr      x0, [x21]
L0019  adrp     x21, ext_00202
L0020  ldr      w8, [x0, #0xe0]
L0021  ldr      x21, [x21, #0x8e8]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  mov      w0, wzr
L0025  mov      x1, xzr
L0026  bl       Int128::op_Implicit
L0027  stp      x0, x1, [x19, #0x30]
L0028  mov      w0, wzr
L0029  mov      x1, xzr
L0030  bl       Int128::op_Implicit
L0031  stp      x0, x1, [x19, #0x40]
L0032  mov      x0, x19
L0033  mov      x1, xzr
L0034  bl       ext_00015
L0035  str      x20, [x19, #0x10]
L0036  ldr      x0, [x21]
L0037  bl       ext_00004
L0038  mov      x1, x20
L0039  mov      x21, x0
L0040  bl       LevelBronHelp::.ctor
L0041  str      x21, [x19, #0x58]
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldr      x22, [sp], #0x30
L0045  ret

; 102118  WorldBossDamageMgr::Init(levelID)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00202
L0005  ldrb     w8, [x21, #0xad7]
L0006  ldr      x22, [x22, #0xa0]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xa0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xad7]
L0015  ldr      x0, [x22]
L0016  bl       ext_00030
L0017  cbz      x0, L0026
L0018  mov      w1, w20
L0019  mov      x2, xzr
L0020  bl       WorldBossConfigMgr::GetWorldBossConfig
L0021  str      x0, [x19, #0x18]
L0022  ldp      x19, x30, [sp, #0x20]
L0023  ldp      x21, x20, [sp, #0x10]
L0024  ldr      x22, [sp], #0x30
L0025  ret
L0026  bl       ext_00011

; 102119  WorldBossDamageMgr::LoadPlayer()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xad8]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0xb28]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xd20]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xd28]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xad8]
L0017  ldr      x8, [x19, #0x10]
L0018  cbz      x8, L0059
L0019  ldr      x8, [x8, #0x10]
L0020  cbz      x8, L0059
L0021  ldr      x0, [x8, #0x38]
L0022  cbz      x0, L0059
L0023  mov      w1, wzr
L0024  bl       PlayerManager::GetPlayerByIdx
L0025  str      x0, [x19, #0x28]
L0026  cbz      x0, L0056
L0027  mov      x0, x19
L0028  bl       WorldBossDamageMgr::UpdateTarget
L0029  ldr      x8, [x19, #0x10]
L0030  cbz      x8, L0059
L0031  ldr      x8, [x8, #0x10]
L0032  cbz      x8, L0059
L0033  adrp     x9, ext_00023
L0034  ldr      x9, [x9, #0xb28]
L0035  adrp     x21, ext_00202
L0036  ldr      x20, [x8, #0x58]
L0037  ldr      x0, [x9]
L0038  ldr      x21, [x21, #0xd20]
L0039  bl       ext_00004
L0040  ldr      x2, [x21]
L0041  mov      x1, x19
L0042  mov      x3, xzr
L0043  mov      x21, x0
L0044  bl       ext_00024
L0045  cbz      x20, L0059
L0046  adrp     x8, ext_00202
L0047  ldr      x8, [x8, #0xd28]
L0048  add      x1, x19, #0x20
L0049  ldp      x19, x30, [sp, #0x10]
L0050  mov      x0, x20
L0051  ldr      x2, [x8]
L0052  mov      x3, x21
L0053  mov      x4, xzr
L0054  ldp      x21, x20, [sp], #0x20
L0055  b        FTimerMgr::CreateLoopFrameTimer
L0056  ldp      x19, x30, [sp, #0x10]
L0057  ldp      x21, x20, [sp], #0x20
L0058  ret
L0059  bl       ext_00011

; 102120  WorldBossDamageMgr::Update()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xad9]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xad9]
L0015  ldr      x8, [x19, #0x28]
L0016  cbz      x8, L0109
L0017  ldr      x0, [x8, #0x28]
L0018  cbz      x0, L0109
L0019  adrp     x22, ext_00001
L0020  ldr      x22, [x22, #0xa50]
L0021  mov      x1, xzr
L0022  bl       BattleHeroMgr::GetAllHeroTotalDamage
L0023  stp      x0, x1, [x19, #0x30]
L0024  ldr      x0, [x22]
L0025  ldp      x21, x20, [x19, #0x40]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      w0, wzr
L0030  mov      x1, xzr
L0031  bl       Int128::op_Implicit
L0032  mov      x2, x0
L0033  mov      x3, x1
L0034  mov      x0, x21
L0035  mov      x1, x20
L0036  mov      x4, xzr
L0037  bl       Int128::op_GreaterThan
L0038  tbz      w0, #0, L0056
L0039  ldr      x0, [x22]
L0040  ldp      x23, x22, [x19, #0x30]
L0041  ldp      x21, x20, [x19, #0x40]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_00016
L0045  mov      x0, x23
L0046  mov      x1, x22
L0047  mov      x2, x21
L0048  mov      x3, x20
L0049  mov      x4, xzr
L0050  bl       Int128::op_GreaterThanOrEqual
L0051  tbz      w0, #0, L0056
L0052  mov      x0, x19
L0053  bl       WorldBossDamageMgr::ProcessWorldBossAddBuffByDamage
L0054  mov      x0, x19
L0055  bl       WorldBossDamageMgr::UpdateAddBuffDamage
L0056  ldr      x8, [x19, #0x10]
L0057  cbz      x8, L0109
L0058  ldr      x8, [x8, #0x10]
L0059  cbz      x8, L0109
L0060  adrp     x22, ext_00001
L0061  ldr      x22, [x22, #0x698]
L0062  ldr      x20, [x8, #0x20]
L0063  ldr      w21, [x19, #0x50]
L0064  ldr      x0, [x22]
L0065  ldr      w8, [x0, #0xe0]
L0066  cbnz     w8, L0068
L0067  bl       ext_00016
L0068  mov      w0, w21
L0069  mov      x1, xzr
L0070  bl       FP::op_Implicit
L0071  mov      x1, x0
L0072  mov      x0, x20
L0073  mov      x2, xzr
L0074  bl       FP::op_GreaterThanOrEqual
L0075  tbz      w0, #0, L0080
L0076  mov      x0, x19
L0077  bl       WorldBossDamageMgr::ProcessWorldBossAddFeather
L0078  mov      x0, x19
L0079  bl       WorldBossDamageMgr::UpdateFeatherTargetTime
L0080  ldr      x8, [x19, #0x10]
L0081  cbz      x8, L0109
L0082  ldr      x8, [x8, #0x10]
L0083  cbz      x8, L0109
L0084  ldr      x0, [x22]
L0085  ldr      x20, [x8, #0x20]
L0086  ldr      w21, [x19, #0x54]
L0087  ldr      w8, [x0, #0xe0]
L0088  cbnz     w8, L0090
L0089  bl       ext_00016
L0090  mov      w0, w21
L0091  mov      x1, xzr
L0092  bl       FP::op_Implicit
L0093  mov      x1, x0
L0094  mov      x0, x20
L0095  mov      x2, xzr
L0096  bl       FP::op_GreaterThanOrEqual
L0097  tbz      w0, #0, L0105
L0098  mov      x0, x19
L0099  bl       WorldBossDamageMgr::ProcessWorldBossAddBuffByTime
L0100  mov      x0, x19
L0101  ldp      x19, x30, [sp, #0x20]
L0102  ldp      x21, x20, [sp, #0x10]
L0103  ldp      x23, x22, [sp], #0x30
L0104  b        WorldBossDamageMgr::UpdateAddBuffTargetTime
L0105  ldp      x19, x30, [sp, #0x20]
L0106  ldp      x21, x20, [sp, #0x10]
L0107  ldp      x23, x22, [sp], #0x30
L0108  ret
L0109  bl       ext_00011

; 102121  WorldBossDamageMgr::OnAchieveTargetDamage()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       WorldBossDamageMgr::ProcessWorldBossAddBuffByDamage
L0003  mov      x0, x19
L0004  ldp      x19, x30, [sp], #0x10
L0005  b        WorldBossDamageMgr::UpdateAddBuffDamage

; 102122  WorldBossDamageMgr::OnAchieveFeatherTargetTime()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       WorldBossDamageMgr::ProcessWorldBossAddFeather
L0003  mov      x0, x19
L0004  ldp      x19, x30, [sp], #0x10
L0005  b        WorldBossDamageMgr::UpdateFeatherTargetTime

; 102123  WorldBossDamageMgr::OnAchieveAddBuffTargetTime()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       WorldBossDamageMgr::ProcessWorldBossAddBuffByTime
L0003  mov      x0, x19
L0004  ldp      x19, x30, [sp], #0x10
L0005  b        WorldBossDamageMgr::UpdateAddBuffTargetTime

; 102124  WorldBossDamageMgr::ProcessWorldBossAddFeather()
L0000  sub      sp, sp, #0x90
L0001  str      x24, [sp, #0x50]
L0002  stp      x23, x22, [sp, #0x60]
L0003  stp      x21, x20, [sp, #0x70]
L0004  stp      x19, x30, [sp, #0x80]
L0005  adrp     x21, ext_00000
L0006  adrp     x20, ext_00001
L0007  ldrb     w8, [x21, #0xada]
L0008  ldr      x20, [x20, #0x9b8]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xb0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xf00]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x9b8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0xa0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0x688]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x21, #0xada]
L0031  ldr      x0, [x20]
L0032  stp      xzr, xzr, [sp, #0x40]
L0033  str      xzr, [sp, #0x38]
L0034  bl       ext_00030
L0035  cbz      x0, L0140
L0036  adrp     x20, ext_00202
L0037  ldr      x20, [x20, #0xb0]
L0038  mov      w1, #0x224
L0039  mov      x2, xzr
L0040  bl       ParamConfigMgr::GetIntParam
L0041  ldr      x8, [x20]
L0042  mov      w20, w0
L0043  mov      x0, x8
L0044  bl       ext_00030
L0045  cbz      x0, L0140
L0046  mov      w1, w20
L0047  mov      x2, xzr
L0048  bl       DropItemConfigMgr::GetDropItemCfg
L0049  cbz      x0, L0134
L0050  adrp     x8, ext_00001
L0051  ldr      x8, [x8, #0x688]
L0052  mov      x20, x0
L0053  adrp     x21, ext_00202
L0054  ldr      x0, [x8]
L0055  ldr      w8, [x0, #0xe0]
L0056  ldr      x21, [x21, #0xa0]
L0057  cbnz     w8, L0059
L0058  bl       ext_00016
L0059  add      x0, sp, #0x38
L0060  mov      w1, #3
L0061  mov      w2, wzr
L0062  mov      w3, wzr
L0063  mov      x4, xzr
L0064  bl       TSVector::.ctor
L0065  ldr      x0, [x21]
L0066  bl       ext_00030
L0067  ldr      x8, [x19, #0x18]
L0068  cbz      x8, L0140
L0069  cbz      x0, L0140
L0070  ldr      w2, [x19, #0x50]
L0071  ldr      w1, [x8, #0x18]
L0072  adrp     x24, ext_00001
L0073  ldr      x24, [x24, #0x698]
L0074  mov      x3, xzr
L0075  bl       WorldBossConfigMgr::GetWorldBossFeatherAwardCfg
L0076  cbz      x0, L0107
L0077  adrp     x8, ext_00191
L0078  ldr      x8, [x8, #0xf00]
L0079  mov      x21, x0
L0080  ldr      x0, [x8]
L0081  bl       ext_00030
L0082  cbz      x0, L0140
L0083  ldr      w1, [x21, #0x1c]
L0084  mov      x2, xzr
L0085  bl       LevelCfgMgr::GetBornAreaCfg
L0086  cbz      x0, L0107
L0087  mov      x22, x0
L0088  ldr      x0, [x24]
L0089  ldr      x23, [x19, #0x58]
L0090  ldr      w21, [x21, #0x18]
L0091  ldr      w8, [x0, #0xe0]
L0092  cbnz     w8, L0094
L0093  bl       ext_00016
L0094  mov      w0, w21
L0095  mov      x1, xzr
L0096  bl       FP::op_Implicit
L0097  cbz      x23, L0140
L0098  mov      x2, x0
L0099  mov      x0, x23
L0100  mov      x1, x22
L0101  bl       LevelBronHelp::Init
L0102  ldr      x0, [x19, #0x58]
L0103  cbz      x0, L0140
L0104  add      x1, sp, #0x38
L0105  mov      w2, wzr
L0106  bl       LevelBronHelp::GetBronVector
L0107  ldr      x8, [x19, #0x28]
L0108  cbz      x8, L0140
L0109  ldur     q0, [sp, #0x38]
L0110  ldr      x9, [sp, #0x48]
L0111  ldr      x0, [x24]
L0112  ldr      x21, [x8, #0x48]
L0113  str      q0, [sp, #0x20]
L0114  str      x9, [sp, #0x30]
L0115  ldr      w9, [x0, #0xe0]
L0116  cbnz     w9, L0121
L0117  bl       ext_00016
L0118  ldr      x8, [x19, #0x28]
L0119  cbz      x8, L0140
L0120  ldr      x0, [x24]
L0121  cbz      x21, L0140
L0122  ldr      x9, [x0, #0xb8]
L0123  ldr      q0, [sp, #0x20]
L0124  ldr      x10, [sp, #0x30]
L0125  ldr      x4, [x8, #0x18]
L0126  ldr      x3, [x9, #0x30]
L0127  mov      x2, sp
L0128  mov      x0, x21
L0129  mov      x1, x20
L0130  mov      x5, xzr
L0131  str      q0, [sp]
L0132  str      x10, [sp, #0x10]
L0133  bl       BattleDropItemMgr::InstanceDropClickItemEntity
L0134  ldp      x19, x30, [sp, #0x80]
L0135  ldp      x21, x20, [sp, #0x70]
L0136  ldp      x23, x22, [sp, #0x60]
L0137  ldr      x24, [sp, #0x50]
L0138  add      sp, sp, #0x90
L0139  ret
L0140  bl       ext_00011

; 102125  WorldBossDamageMgr::ProcessWorldBossAddBuffByTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  ldrb     w8, [x19, #0xadb]
L0004  mov      x20, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0xa0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x19, #0xadb]
L0011  ldr      x8, [x20, #0x10]
L0012  cbz      x8, L0058
L0013  ldr      x8, [x8, #0xa0]
L0014  cbz      x8, L0058
L0015  ldr      x19, [x8, #0x38]
L0016  mov      x1, xzr
L0017  mov      x2, xzr
L0018  mov      x0, x19
L0019  bl       ActorEntity::op_Equality
L0020  tbnz     w0, #0, L0055
L0021  adrp     x8, ext_00202
L0022  ldr      x8, [x8, #0xa0]
L0023  ldr      x0, [x8]
L0024  bl       ext_00030
L0025  ldr      x8, [x20, #0x18]
L0026  cbz      x8, L0058
L0027  cbz      x0, L0058
L0028  ldr      w3, [x20, #0x54]
L0029  ldr      w1, [x8, #0x1c]
L0030  mov      w2, #1
L0031  mov      x4, xzr
L0032  bl       WorldBossConfigMgr::GetWorldBossBuffCfg
L0033  cbz      x0, L0055
L0034  cbz      x19, L0058
L0035  ldr      x8, [x19, #0xa0]
L0036  cbz      x8, L0058
L0037  ldr      w1, [x0, #0x1c]
L0038  mov      x0, x8
L0039  mov      x2, x19
L0040  mov      w3, wzr
L0041  mov      w4, wzr
L0042  mov      w5, wzr
L0043  mov      w6, wzr
L0044  mov      x7, xzr
L0045  bl       BuffManger::AddBuff
L0046  mov      x0, x19
L0047  ldp      x19, x30, [sp, #0x10]
L0048  mov      w1, #0x407
L0049  mov      w3, #1
L0050  mov      x2, xzr
L0051  mov      w4, wzr
L0052  mov      x5, xzr
L0053  ldr      x20, [sp], #0x20
L0054  b        Entity::SendVisualEvent
L0055  ldp      x19, x30, [sp, #0x10]
L0056  ldr      x20, [sp], #0x20
L0057  ret
L0058  bl       ext_00011

; 102126  WorldBossDamageMgr::UpdateAddBuffTargetTime()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xadc]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xa0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0x988]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0x990]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0xadc]
L0022  ldr      x8, [x19, #0x10]
L0023  cbz      x8, L0084
L0024  ldr      x8, [x8, #0x10]
L0025  cbz      x8, L0084
L0026  adrp     x9, ext_00202
L0027  ldr      x9, [x9, #0xa0]
L0028  ldr      x20, [x8, #0x20]
L0029  ldr      x0, [x9]
L0030  bl       ext_00030
L0031  ldr      x8, [x19, #0x18]
L0032  cbz      x8, L0084
L0033  cbz      x0, L0084
L0034  ldr      w1, [x8, #0x1c]
L0035  mov      w2, #1
L0036  mov      x3, xzr
L0037  bl       WorldBossConfigMgr::GetWorldBossBuffCfgList
L0038  cbz      x0, L0070
L0039  ldr      w8, [x0, #0x18]
L0040  mov      x21, x0
L0041  cmp      w8, #1
L0042  b.lt     L0070
L0043  adrp     x24, ext_00191
L0044  adrp     x25, ext_00001
L0045  ldr      x24, [x24, #0x990]
L0046  ldr      x25, [x25, #0x698]
L0047  mov      w22, wzr
L0048  ldr      x2, [x24]
L0049  mov      x0, x21
L0050  mov      w1, w22
L0051  bl       ext_00039
L0052  cbz      x0, L0084
L0053  ldr      x8, [x25]
L0054  ldr      w23, [x0, #0x18]
L0055  ldr      w9, [x8, #0xe0]
L0056  cbnz     w9, L0059
L0057  mov      x0, x8
L0058  bl       ext_00016
L0059  mov      w0, w23
L0060  mov      x1, xzr
L0061  bl       FP::op_Implicit
L0062  mov      x1, x20
L0063  mov      x2, xzr
L0064  bl       FP::op_GreaterThan
L0065  tbnz     w0, #0, L0077
L0066  ldr      w8, [x21, #0x18]
L0067  add      w22, w22, #1
L0068  cmp      w22, w8
L0069  b.lt     L0048
L0070  mov      w8, #0x3e7
L0071  str      w8, [x19, #0x54]
L0072  ldp      x19, x30, [sp, #0x30]
L0073  ldp      x21, x20, [sp, #0x20]
L0074  ldp      x23, x22, [sp, #0x10]
L0075  ldp      x25, x24, [sp], #0x40
L0076  ret
L0077  ldr      x2, [x24]
L0078  mov      x0, x21
L0079  mov      w1, w22
L0080  bl       ext_00039
L0081  cbz      x0, L0084
L0082  ldr      w8, [x0, #0x18]
L0083  b        L0071
L0084  bl       ext_00011

; 102127  WorldBossDamageMgr::UpdateTarget()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       WorldBossDamageMgr::UpdateAddBuffDamage
L0003  mov      x0, x19
L0004  bl       WorldBossDamageMgr::UpdateFeatherTargetTime
L0005  mov      x0, x19
L0006  ldp      x19, x30, [sp], #0x10
L0007  b        WorldBossDamageMgr::UpdateAddBuffTargetTime

; 102128  WorldBossDamageMgr::ProcessWorldBossAddBuffByDamage()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  ldrb     w8, [x19, #0xadd]
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xa0]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x19, #0xadd]
L0015  ldr      x8, [x20, #0x10]
L0016  cbz      x8, L0078
L0017  ldr      x8, [x8, #0xa0]
L0018  cbz      x8, L0078
L0019  ldr      x19, [x8, #0x38]
L0020  mov      x1, xzr
L0021  mov      x2, xzr
L0022  mov      x0, x19
L0023  bl       ActorEntity::op_Equality
L0024  tbnz     w0, #0, L0074
L0025  adrp     x8, ext_00202
L0026  ldr      x8, [x8, #0xa0]
L0027  ldr      x0, [x8]
L0028  bl       ext_00030
L0029  ldr      x8, [x20, #0x18]
L0030  cbz      x8, L0078
L0031  adrp     x9, ext_00001
L0032  ldr      x9, [x9, #0xa50]
L0033  mov      x21, x0
L0034  ldr      w22, [x8, #0x1c]
L0035  ldp      x23, x20, [x20, #0x40]
L0036  ldr      x0, [x9]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  mov      x0, x23
L0041  mov      x1, x20
L0042  mov      x2, xzr
L0043  bl       Int128::op_Explicit
L0044  cbz      x21, L0078
L0045  mov      w3, w0
L0046  mov      w2, #2
L0047  mov      x0, x21
L0048  mov      w1, w22
L0049  mov      x4, xzr
L0050  bl       WorldBossConfigMgr::GetWorldBossBuffCfg
L0051  cbz      x0, L0074
L0052  cbz      x19, L0078
L0053  ldr      x8, [x19, #0xa0]
L0054  cbz      x8, L0078
L0055  ldr      w1, [x0, #0x1c]
L0056  mov      x0, x8
L0057  mov      x2, x19
L0058  mov      w3, wzr
L0059  mov      w4, wzr
L0060  mov      w5, wzr
L0061  mov      w6, wzr
L0062  mov      x7, xzr
L0063  bl       BuffManger::AddBuff
L0064  mov      x0, x19
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  mov      w1, #0x407
L0068  mov      w3, #1
L0069  mov      x2, xzr
L0070  mov      w4, wzr
L0071  mov      x5, xzr
L0072  ldp      x23, x22, [sp], #0x30
L0073  b        Entity::SendVisualEvent
L0074  ldp      x19, x30, [sp, #0x20]
L0075  ldp      x21, x20, [sp, #0x10]
L0076  ldp      x23, x22, [sp], #0x30
L0077  ret
L0078  bl       ext_00011

; 102129  WorldBossDamageMgr::UpdateAddBuffDamage()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  adrp     x21, ext_00202
L0007  ldrb     w8, [x20, #0xade]
L0008  ldr      x21, [x21, #0xa0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xa0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0x988]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0x990]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0xade]
L0025  ldr      x0, [x21]
L0026  bl       ext_00030
L0027  ldr      x8, [x19, #0x18]
L0028  cbz      x8, L0108
L0029  cbz      x0, L0108
L0030  ldr      w1, [x8, #0x1c]
L0031  adrp     x26, ext_00001
L0032  ldr      x26, [x26, #0xa50]
L0033  mov      w2, #2
L0034  mov      x3, xzr
L0035  bl       WorldBossConfigMgr::GetWorldBossBuffCfgList
L0036  cbz      x0, L0081
L0037  ldr      w8, [x0, #0x18]
L0038  mov      x20, x0
L0039  cmp      w8, #1
L0040  b.lt     L0081
L0041  adrp     x27, ext_00191
L0042  ldr      x27, [x27, #0x990]
L0043  mov      w21, wzr
L0044  ldr      x2, [x27]
L0045  mov      x0, x20
L0046  mov      w1, w21
L0047  bl       ext_00039
L0048  cbz      x0, L0108
L0049  ldr      x8, [x26]
L0050  ldr      w22, [x0, #0x18]
L0051  ldr      w9, [x8, #0xe0]
L0052  cbnz     w9, L0055
L0053  mov      x0, x8
L0054  bl       ext_00016
L0055  mov      w0, w22
L0056  mov      x1, xzr
L0057  bl       Int128::op_Implicit
L0058  ldp      x23, x24, [x19, #0x40]
L0059  mov      x22, x0
L0060  mov      x25, x1
L0061  mov      w0, #1
L0062  mov      x1, xzr
L0063  bl       Int128::op_Implicit
L0064  mov      x2, x0
L0065  mov      x3, x1
L0066  mov      x0, x23
L0067  mov      x1, x24
L0068  mov      x4, xzr
L0069  bl       Int128::op_Addition
L0070  mov      x2, x0
L0071  mov      x3, x1
L0072  mov      x0, x22
L0073  mov      x1, x25
L0074  mov      x4, xzr
L0075  bl       Int128::op_GreaterThan
L0076  tbnz     w0, #0, L0095
L0077  ldr      w8, [x20, #0x18]
L0078  add      w21, w21, #1
L0079  cmp      w21, w8
L0080  b.lt     L0044
L0081  ldr      x0, [x26]
L0082  ldr      w8, [x0, #0xe0]
L0083  cbnz     w8, L0085
L0084  bl       ext_00016
L0085  mov      w0, wzr
L0086  mov      x1, xzr
L0087  bl       Int128::op_Implicit
L0088  stp      x0, x1, [x19, #0x40]
L0089  ldp      x19, x30, [sp, #0x40]
L0090  ldp      x21, x20, [sp, #0x30]
L0091  ldp      x23, x22, [sp, #0x20]
L0092  ldp      x25, x24, [sp, #0x10]
L0093  ldp      x27, x26, [sp], #0x50
L0094  ret
L0095  ldr      x2, [x27]
L0096  mov      x0, x20
L0097  mov      w1, w21
L0098  bl       ext_00039
L0099  cbz      x0, L0108
L0100  ldr      x8, [x26]
L0101  ldr      w20, [x0, #0x18]
L0102  ldr      w9, [x8, #0xe0]
L0103  cbnz     w9, L0106
L0104  mov      x0, x8
L0105  bl       ext_00016
L0106  mov      w0, w20
L0107  b        L0086
L0108  bl       ext_00011

; 102130  WorldBossDamageMgr::UpdateFeatherTargetTime()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xadf]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xa0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0x9a8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0x9b0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0xadf]
L0022  ldr      x8, [x19, #0x10]
L0023  cbz      x8, L0083
L0024  ldr      x8, [x8, #0x10]
L0025  cbz      x8, L0083
L0026  adrp     x9, ext_00202
L0027  ldr      x9, [x9, #0xa0]
L0028  ldr      x20, [x8, #0x20]
L0029  ldr      x0, [x9]
L0030  bl       ext_00030
L0031  ldr      x8, [x19, #0x18]
L0032  cbz      x8, L0083
L0033  cbz      x0, L0083
L0034  ldr      w1, [x8, #0x18]
L0035  mov      x2, xzr
L0036  bl       WorldBossConfigMgr::GetWorldBossFeatherAwardCfgList
L0037  cbz      x0, L0083
L0038  ldr      w8, [x0, #0x18]
L0039  mov      x21, x0
L0040  cmp      w8, #1
L0041  b.lt     L0069
L0042  adrp     x24, ext_00191
L0043  adrp     x25, ext_00001
L0044  ldr      x24, [x24, #0x9b0]
L0045  ldr      x25, [x25, #0x698]
L0046  mov      w22, wzr
L0047  ldr      x2, [x24]
L0048  mov      x0, x21
L0049  mov      w1, w22
L0050  bl       ext_00039
L0051  cbz      x0, L0083
L0052  ldr      x8, [x25]
L0053  ldr      w23, [x0, #0x14]
L0054  ldr      w9, [x8, #0xe0]
L0055  cbnz     w9, L0058
L0056  mov      x0, x8
L0057  bl       ext_00016
L0058  mov      w0, w23
L0059  mov      x1, xzr
L0060  bl       FP::op_Implicit
L0061  mov      x1, x20
L0062  mov      x2, xzr
L0063  bl       FP::op_GreaterThan
L0064  tbnz     w0, #0, L0071
L0065  ldr      w8, [x21, #0x18]
L0066  add      w22, w22, #1
L0067  cmp      w22, w8
L0068  b.lt     L0047
L0069  mov      w8, #0x3e7
L0070  b        L0077
L0071  ldr      x2, [x24]
L0072  mov      x0, x21
L0073  mov      w1, w22
L0074  bl       ext_00039
L0075  cbz      x0, L0083
L0076  ldr      w8, [x0, #0x14]
L0077  str      w8, [x19, #0x50]
L0078  ldp      x19, x30, [sp, #0x30]
L0079  ldp      x21, x20, [sp, #0x20]
L0080  ldp      x23, x22, [sp, #0x10]
L0081  ldp      x25, x24, [sp], #0x40
L0082  ret
L0083  bl       ext_00011

; 102131  WorldBossDamageMgr::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  str      xzr, [x0, #0x18]
L0003  cbz      x8, L0020
L0004  ldr      x8, [x8, #0x10]
L0005  cbz      x8, L0020
L0006  mov      x19, x0
L0007  ldr      x0, [x8, #0x58]
L0008  cbz      x0, L0020
L0009  add      x1, x19, #0x20
L0010  mov      x2, xzr
L0011  bl       FTimerMgr::DestroyTimer
L0012  ldr      x0, [x19, #0x58]
L0013  str      xzr, [x19, #0x10]
L0014  str      xzr, [x19, #0x28]
L0015  cbz      x0, L0020
L0016  bl       LevelBronHelp::Destroy
L0017  str      xzr, [x19, #0x58]
L0018  ldp      x19, x30, [sp], #0x10
L0019  ret
L0020  bl       ext_00011
