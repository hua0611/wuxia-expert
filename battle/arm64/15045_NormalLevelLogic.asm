; 101396  NormalLevelLogic::.ctor(context)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0x958]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0x958]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x21]
L0020  ldr      x8, [x0, #0xb8]
L0021  mov      x1, x20
L0022  ldr      x8, [x8, #0x30]
L0023  str      x8, [x19, #0xb0]
L0024  ldr      x8, [x0, #0xb8]
L0025  mov      x0, x19
L0026  ldr      x8, [x8, #0x30]
L0027  str      x8, [x19, #0xb8]
L0028  bl       BattleLevelLogic::.ctor
L0029  mov      w8, #2
L0030  str      w8, [x19, #0x68]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  ldr      x22, [sp], #0x30
L0034  ret

; 101397  NormalLevelLogic::GetMonsterMgr()
L0000  ldr      x0, [x0, #0xa0]
L0001  ret

; 101398  NormalLevelLogic::ProcessBattleFin()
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

; 101399  NormalLevelLogic::IsTimeOver()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x959]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x959]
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

; 101400  NormalLevelLogic::GetLevelTotalTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x95a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x95a]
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

; 101401  NormalLevelLogic::GetShowWaveNum()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x58]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101402  NormalLevelLogic::OnStart()
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x21, ext_00202
L0006  ldrb     w8, [x20, #0x95b]
L0007  ldr      x21, [x21, #0x78]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0057
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x980]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x988]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x9b8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x78]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0xe8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00202
L0029  ldr      x0, [x0, #0xf0]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00202
L0032  ldr      x0, [x0, #0xf8]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00017
L0035  ldr      x0, [x0, #0x958]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00191
L0038  ldr      x0, [x0, #0xed0]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00017
L0041  ldr      x0, [x0, #0x980]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00191
L0044  ldr      x0, [x0, #0xed8]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00191
L0047  ldr      x0, [x0, #0xee0]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00017
L0050  ldr      x0, [x0, #0x960]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00202
L0053  ldr      x0, [x0, #0x100]
L0054  bl       ext_00002
L0055  mov      w8, #1
L0056  strb     w8, [x20, #0x95b]
L0057  ldr      x0, [x21]
L0058  bl       ext_00004
L0059  mov      x1, x19
L0060  mov      x2, xzr
L0061  mov      x20, x0
L0062  bl       LevelMonsterMgr::.ctor
L0063  ldr      x8, [x19, #0x48]
L0064  str      x20, [x19, #0xa0]
L0065  cbz      x8, L0205
L0066  cbz      x20, L0205
L0067  ldr      w1, [x8, #0x18]
L0068  mov      x0, x20
L0069  mov      x2, xzr
L0070  bl       LevelMonsterMgr::Init
L0071  ldr      x8, [x19, #0x48]
L0072  cbz      x8, L0205
L0073  adrp     x22, ext_00001
L0074  ldr      x22, [x22, #0x698]
L0075  ldr      w20, [x8, #0x60]
L0076  ldr      x0, [x22]
L0077  ldr      w9, [x0, #0xe0]
L0078  cbnz     w9, L0080
L0079  bl       ext_00016
L0080  mov      w0, w20
L0081  mov      x1, xzr
L0082  bl       FP::op_Implicit
L0083  ldr      x8, [x19, #0x48]
L0084  str      x0, [x19, #0x70]
L0085  cbz      x8, L0205
L0086  ldr      w0, [x8, #0x64]
L0087  mov      x1, xzr
L0088  bl       FP::op_Implicit
L0089  ldr      x8, [x19, #0x10]
L0090  str      x0, [x19, #0x78]
L0091  cbz      x8, L0205
L0092  adrp     x23, ext_00001
L0093  ldr      x23, [x23, #0x980]
L0094  adrp     x21, ext_00202
L0095  ldr      x20, [x8, #0x40]
L0096  ldr      x0, [x23]
L0097  ldr      x21, [x21, #0xe8]
L0098  bl       ext_00004
L0099  ldr      x2, [x21]
L0100  mov      x1, x19
L0101  mov      x3, xzr
L0102  mov      x21, x0
L0103  bl       ext_00028
L0104  cbz      x20, L0205
L0105  mov      x0, x20
L0106  mov      x1, x21
L0107  mov      x2, xzr
L0108  bl       ActorEntityMgr::add_OnActorCreate
L0109  ldr      x8, [x19, #0x10]
L0110  cbz      x8, L0205
L0111  ldr      x0, [x23]
L0112  adrp     x21, ext_00202
L0113  ldr      x20, [x8, #0x40]
L0114  ldr      x21, [x21, #0xf0]
L0115  bl       ext_00004
L0116  ldr      x2, [x21]
L0117  mov      x1, x19
L0118  mov      x3, xzr
L0119  mov      x21, x0
L0120  bl       ext_00028
L0121  cbz      x20, L0205
L0122  mov      x0, x20
L0123  mov      x1, x21
L0124  mov      x2, xzr
L0125  bl       ActorEntityMgr::add_OnActorDieAction
L0126  ldr      x8, [x19, #0x10]
L0127  cbz      x8, L0205
L0128  adrp     x9, ext_00001
L0129  ldr      x9, [x9, #0x988]
L0130  adrp     x21, ext_00202
L0131  ldr      x20, [x8, #0x40]
L0132  ldr      x0, [x9]
L0133  ldr      x21, [x21, #0xf8]
L0134  bl       ext_00004
L0135  ldr      x2, [x21]
L0136  mov      x1, x19
L0137  mov      x3, xzr
L0138  mov      x21, x0
L0139  bl       ext_00029
L0140  cbz      x20, L0205
L0141  adrp     x23, ext_00001
L0142  ldr      x23, [x23, #0x9b8]
L0143  mov      x0, x20
L0144  mov      x1, x21
L0145  mov      x2, xzr
L0146  bl       ActorEntityMgr::add_OnActorKillAction
L0147  ldr      x0, [x23]
L0148  bl       ext_00030
L0149  cbz      x0, L0205
L0150  mov      w1, #0x20d
L0151  mov      x2, xzr
L0152  bl       ParamConfigMgr::GetFloatParam
L0153  str      x0, [x19, #0xb8]
L0154  ldr      x8, [x22]
L0155  ldr      x8, [x8, #0xb8]
L0156  ldr      x9, [x8, #0x30]
L0157  ldr      x8, [x19, #0x60]
L0158  str      x9, [x19, #0xb0]
L0159  cbz      x8, L0199
L0160  adrp     x9, ext_00191
L0161  ldr      x9, [x9, #0xed8]
L0162  ldrb     w1, [x8, #0x20]
L0163  add      x0, sp, #0xc
L0164  strh     wzr, [sp, #0xc]
L0165  ldr      x2, [x9]
L0166  bl       ext_00256
L0167  ldrh     w8, [sp, #0xc]
L0168  tst      w8, #0xff
L0169  b.eq     L0199
L0170  adrp     x9, ext_00017
L0171  ldr      x9, [x9, #0x980]
L0172  lsr      w1, w8, #8
L0173  mov      x0, sp
L0174  str      xzr, [sp]
L0175  ldr      x2, [x9]
L0176  bl       ext_00227
L0177  ldr      x8, [sp]
L0178  lsr      x9, x8, #0x20
L0179  cmp      x9, #0x1a
L0180  b.ne     L0199
L0181  tst      w8, #0xff
L0182  b.eq     L0199
L0183  adrp     x8, ext_00202
L0184  ldr      x8, [x8, #0x100]
L0185  ldr      x0, [x8]
L0186  bl       ext_00004
L0187  mov      x1, x19
L0188  mov      x2, xzr
L0189  mov      x20, x0
L0190  bl       TeachLevelHelper::.ctor
L0191  ldr      x8, [x19, #0x48]
L0192  str      x20, [x19, #0xa8]
L0193  cbz      x8, L0205
L0194  cbz      x20, L0205
L0195  ldr      w1, [x8, #0x18]
L0196  mov      x0, x20
L0197  mov      x2, xzr
L0198  bl       TeachLevelHelper::Init
L0199  ldp      x19, x30, [sp, #0x30]
L0200  ldp      x21, x20, [sp, #0x20]
L0201  ldp      x23, x22, [sp, #0x10]
L0202  mov      w0, #1
L0203  add      sp, sp, #0x40
L0204  ret
L0205  bl       ext_00011

; 101403  NormalLevelLogic::OnGameStart()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x95c]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0045
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x108]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xf48]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x110]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00017
L0023  ldr      x0, [x0, #0x958]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00191
L0026  ldr      x0, [x0, #0xed0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00017
L0029  ldr      x0, [x0, #0x980]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00191
L0032  ldr      x0, [x0, #0xed8]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00191
L0035  ldr      x0, [x0, #0xee0]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00017
L0038  ldr      x0, [x0, #0x960]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00202
L0041  ldr      x0, [x0, #0x118]
L0042  bl       ext_00002
L0043  mov      w8, #1
L0044  strb     w8, [x20, #0x95c]
L0045  ldr      x8, [x19, #0x60]
L0046  cbz      x8, L0184
L0047  adrp     x21, ext_00191
L0048  ldr      x21, [x21, #0xed8]
L0049  ldrb     w1, [x8, #0x20]
L0050  adrp     x20, ext_00017
L0051  add      x0, sp, #8
L0052  ldr      x2, [x21]
L0053  ldr      x20, [x20, #0x980]
L0054  strh     wzr, [sp, #8]
L0055  bl       ext_00256
L0056  ldrh     w8, [sp, #8]
L0057  tst      w8, #0xff
L0058  b.eq     L0095
L0059  ldr      x2, [x20]
L0060  lsr      w1, w8, #8
L0061  add      x0, sp, #8
L0062  str      xzr, [sp, #8]
L0063  bl       ext_00227
L0064  ldr      x8, [sp, #8]
L0065  lsr      x9, x8, #0x20
L0066  cmp      x9, #0x12
L0067  b.ne     L0095
L0068  tst      w8, #0xff
L0069  b.eq     L0095
L0070  ldr      x8, [x19, #0x10]
L0071  cbz      x8, L0188
L0072  ldr      x0, [x8, #0x38]
L0073  cbz      x0, L0188
L0074  mov      x1, xzr
L0075  bl       PlayerManager::GetPlayerCnt
L0076  cmp      w0, #1
L0077  b.lt     L0184
L0078  mov      w20, w0
L0079  mov      w21, wzr
L0080  ldr      x8, [x19, #0x10]
L0081  cbz      x8, L0188
L0082  ldr      x0, [x8, #0x38]
L0083  cbz      x0, L0188
L0084  mov      w1, w21
L0085  mov      x2, xzr
L0086  bl       PlayerManager::GetPlayerByIdx
L0087  cbz      x0, L0188
L0088  ldr      x8, [x0, #0x50]
L0089  cbz      x8, L0188
L0090  add      w21, w21, #1
L0091  cmp      w20, w21
L0092  strb     wzr, [x8, #0x98]
L0093  b.ne     L0080
L0094  b        L0184
L0095  ldr      x8, [x19, #0x60]
L0096  cbz      x8, L0184
L0097  ldrb     w1, [x8, #0x20]
L0098  ldr      x2, [x21]
L0099  add      x0, sp, #8
L0100  strh     wzr, [sp, #8]
L0101  bl       ext_00256
L0102  ldrh     w8, [sp, #8]
L0103  tst      w8, #0xff
L0104  b.eq     L0184
L0105  ldr      x2, [x20]
L0106  lsr      w1, w8, #8
L0107  add      x0, sp, #8
L0108  str      xzr, [sp, #8]
L0109  bl       ext_00227
L0110  ldr      x8, [sp, #8]
L0111  lsr      x9, x8, #0x20
L0112  cmp      x9, #5
L0113  b.ne     L0184
L0114  tst      w8, #0xff
L0115  b.eq     L0184
L0116  adrp     x8, ext_00202
L0117  ldr      x8, [x8, #0x108]
L0118  ldr      x0, [x8]
L0119  bl       ext_00030
L0120  cbz      x0, L0188
L0121  adrp     x21, ext_00191
L0122  ldr      x21, [x21, #0xf48]
L0123  mov      w1, #7
L0124  mov      x2, xzr
L0125  bl       TeamChallengeConfigMgr::GetTeamChallengeParam
L0126  mov      w20, w0
L0127  mov      x0, x19
L0128  bl       BattleLevelLogic::GetShowIllusionEquipID
L0129  ldr      x8, [x21]
L0130  mov      w21, w0
L0131  mov      x0, x8
L0132  bl       ext_00030
L0133  cbz      x0, L0188
L0134  adrp     x22, ext_00001
L0135  ldr      x22, [x22, #0x698]
L0136  mov      w1, w21
L0137  mov      x2, xzr
L0138  bl       IllusionConfigMgr::GetOpenAnimTime
L0139  ldr      x8, [x22]
L0140  mov      x21, x0
L0141  ldr      w9, [x8, #0xe0]
L0142  cbnz     w9, L0145
L0143  mov      x0, x8
L0144  bl       ext_00016
L0145  mov      w0, w20
L0146  mov      x1, xzr
L0147  bl       FP::op_Implicit
L0148  mov      x1, x21
L0149  mov      x2, xzr
L0150  bl       FP::op_Addition
L0151  mov      x20, x0
L0152  mov      w0, #2
L0153  mov      x1, xzr
L0154  bl       FP::op_Implicit
L0155  mov      x1, x0
L0156  mov      x0, x20
L0157  mov      x2, xzr
L0158  bl       FP::op_Addition
L0159  ldr      x8, [x19, #0x10]
L0160  cbz      x8, L0188
L0161  adrp     x9, ext_00023
L0162  ldr      x9, [x9, #0xb28]
L0163  mov      x20, x0
L0164  adrp     x22, ext_00202
L0165  ldr      x21, [x8, #0x58]
L0166  ldr      x0, [x9]
L0167  ldr      x22, [x22, #0x110]
L0168  bl       ext_00004
L0169  ldr      x2, [x22]
L0170  mov      x1, x19
L0171  mov      x3, xzr
L0172  mov      x22, x0
L0173  bl       ext_00024
L0174  cbz      x21, L0188
L0175  adrp     x8, ext_00202
L0176  ldr      x8, [x8, #0x118]
L0177  mov      x0, x21
L0178  mov      x2, x20
L0179  mov      x3, x22
L0180  ldr      x1, [x8]
L0181  mov      x4, xzr
L0182  bl       FTimerMgr::CreateOnceTimer
L0183  str      x0, [x19, #0xc8]
L0184  ldp      x19, x30, [sp, #0x20]
L0185  ldp      x21, x20, [sp, #0x10]
L0186  ldr      x22, [sp], #0x30
L0187  ret
L0188  bl       ext_00011

; 101404  NormalLevelLogic::OnAfterCreateBattlePlayer()
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x95d]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0027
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
L0022  adrp     x0, ext_00017
L0023  ldr      x0, [x0, #0x960]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0x95d]
L0027  ldr      x8, [x19, #0x60]
L0028  cbz      x8, L0056
L0029  adrp     x9, ext_00191
L0030  ldr      x9, [x9, #0xed8]
L0031  ldrb     w1, [x8, #0x20]
L0032  add      x0, sp, #0x1c
L0033  strh     wzr, [sp, #0x1c]
L0034  ldr      x2, [x9]
L0035  bl       ext_00256
L0036  ldrh     w8, [sp, #0x1c]
L0037  tst      w8, #0xff
L0038  b.eq     L0056
L0039  adrp     x9, ext_00017
L0040  ldr      x9, [x9, #0x980]
L0041  lsr      w1, w8, #8
L0042  add      x0, sp, #8
L0043  str      xzr, [sp, #8]
L0044  ldr      x2, [x9]
L0045  bl       ext_00227
L0046  ldr      x8, [sp, #8]
L0047  lsr      x9, x8, #0x20
L0048  cmp      x9, #0x1a
L0049  b.ne     L0056
L0050  tst      w8, #0xff
L0051  b.eq     L0056
L0052  ldr      x0, [x19, #0xa8]
L0053  cbz      x0, L0056
L0054  mov      x1, xzr
L0055  bl       TeachLevelHelper::CheckRecoveredTargetState
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldr      x20, [sp, #0x10]
L0058  add      sp, sp, #0x30
L0059  ret

; 101405  NormalLevelLogic::CheckOtherPlayerEnter()
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x95e]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0027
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
L0022  adrp     x0, ext_00017
L0023  ldr      x0, [x0, #0x960]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0x95e]
L0027  ldr      x8, [x19, #0x60]
L0028  cbz      x8, L0080
L0029  adrp     x9, ext_00191
L0030  ldr      x9, [x9, #0xed8]
L0031  ldrb     w1, [x8, #0x20]
L0032  add      x0, sp, #0x1c
L0033  strh     wzr, [sp, #0x1c]
L0034  ldr      x2, [x9]
L0035  bl       ext_00256
L0036  ldrh     w8, [sp, #0x1c]
L0037  tst      w8, #0xff
L0038  b.eq     L0080
L0039  adrp     x9, ext_00017
L0040  ldr      x9, [x9, #0x980]
L0041  lsr      w1, w8, #8
L0042  add      x0, sp, #8
L0043  str      xzr, [sp, #8]
L0044  ldr      x2, [x9]
L0045  bl       ext_00227
L0046  ldr      x8, [sp, #8]
L0047  lsr      x9, x8, #0x20
L0048  cmp      x9, #5
L0049  b.ne     L0080
L0050  tst      w8, #0xff
L0051  b.eq     L0080
L0052  ldr      x8, [x19, #0x10]
L0053  cbz      x8, L0084
L0054  ldr      x0, [x8, #0x38]
L0055  cbz      x0, L0084
L0056  mov      x1, xzr
L0057  bl       PlayerManager::GetPlayerCnt
L0058  cmp      w0, #2
L0059  b.lt     L0080
L0060  ldr      x8, [x19, #0x10]
L0061  cbz      x8, L0084
L0062  ldr      x0, [x8, #0x38]
L0063  cbz      x0, L0084
L0064  mov      w1, wzr
L0065  mov      x2, xzr
L0066  bl       PlayerManager::GetPlayerByIdx
L0067  mov      x1, x0
L0068  mov      x0, x19
L0069  bl       NormalLevelLogic::TryAddOtherPlayer
L0070  ldr      x8, [x19, #0x10]
L0071  cbz      x8, L0084
L0072  ldr      x0, [x8, #0x38]
L0073  cbz      x0, L0084
L0074  mov      w1, #1
L0075  mov      x2, xzr
L0076  bl       PlayerManager::GetPlayerByIdx
L0077  mov      x1, x0
L0078  mov      x0, x19
L0079  bl       NormalLevelLogic::TryAddOtherPlayer
L0080  ldp      x19, x30, [sp, #0x20]
L0081  ldr      x20, [sp, #0x10]
L0082  add      sp, sp, #0x30
L0083  ret
L0084  bl       ext_00011

; 101406  NormalLevelLogic::TryAddOtherPlayer(otherPlayer)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x95f]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0xd60]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x95f]
L0012  cbz      x19, L0047
L0013  ldr      x0, [x19, #0x28]
L0014  cbz      x0, L0050
L0015  ldr      x8, [x0, #0x40]
L0016  cbz      x8, L0050
L0017  ldr      w8, [x8, #0x18]
L0018  cmp      w8, #0
L0019  b.gt     L0047
L0020  mov      x1, xzr
L0021  bl       BattleHeroMgr::GetOneHeroId
L0022  cbz      w0, L0047
L0023  mov      w1, w0
L0024  ldr      x0, [x19, #0x28]
L0025  cbz      x0, L0050
L0026  mov      x2, xzr
L0027  bl       BattleHeroMgr::OnSelectHero
L0028  ldr      x0, [x19, #0x28]
L0029  cbz      x0, L0050
L0030  mov      w1, #1
L0031  mov      x2, xzr
L0032  bl       BattleHeroMgr::SetAutoAtkState
L0033  ldr      x0, [x20, #0x10]
L0034  cbz      x0, L0050
L0035  mov      x1, xzr
L0036  bl       BattleContext::GetChapterType
L0037  cmp      w0, #5
L0038  b.ne     L0043
L0039  ldr      x0, [x19, #0x50]
L0040  cbz      x0, L0050
L0041  mov      x1, xzr
L0042  bl       RandomSkillCtrl::AutoRandomSelectHero
L0043  ldr      x8, [x19, #0x50]
L0044  cbz      x8, L0050
L0045  mov      w9, #1
L0046  strb     w9, [x8, #0x98]
L0047  ldp      x19, x30, [sp, #0x10]
L0048  ldp      x21, x20, [sp], #0x20
L0049  ret
L0050  bl       ext_00011

; 101407  NormalLevelLogic::GetLastFinishTargetID()
L0000  ldr      x8, [x0, #0xa8]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x3c]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 101408  NormalLevelLogic::OnDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x20, x0
L0003  ldr      x8, [x20, #0xc0]!
L0004  mov      x19, x0
L0005  cbz      x8, L0014
L0006  ldr      x8, [x19, #0x10]
L0007  cbz      x8, L0039
L0008  ldr      x0, [x8, #0x58]
L0009  cbz      x0, L0039
L0010  mov      x1, x20
L0011  mov      x2, xzr
L0012  bl       FTimerMgr::DestroyTimer
L0013  str      xzr, [x20]
L0014  ldr      x8, [x19, #0x10]
L0015  cbz      x8, L0039
L0016  ldr      x0, [x8, #0x58]
L0017  cbz      x0, L0039
L0018  add      x1, x19, #0xc8
L0019  mov      x2, xzr
L0020  bl       FTimerMgr::DestroyTimer
L0021  ldr      x8, [x19, #0x88]
L0022  cbz      x8, L0039
L0023  adrp     x9, ext_00160
L0024  ldr      d0, [x9, #0xb38]
L0025  str      wzr, [x8, #0x18]
L0026  str      d0, [x8, #0x10]
L0027  ldr      x0, [x19, #0xa0]
L0028  cbz      x0, L0039
L0029  mov      x1, xzr
L0030  bl       LevelMonsterMgr::DestroyAll
L0031  ldr      x0, [x19, #0xa8]
L0032  cbz      x0, L0035
L0033  mov      x1, xzr
L0034  bl       TeachLevelHelper::DestoryAll
L0035  str      xzr, [x19, #0xa8]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldr      x20, [sp], #0x20
L0038  ret
L0039  bl       ext_00011

; 101409  NormalLevelLogic::OnUpdate()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x960]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x960]
L0012  ldr      x8, [x19, #0x10]
L0013  cbz      x8, L0112
L0014  ldrb     w8, [x8, #0xa8]
L0015  cbz      w8, L0020
L0016  ldp      x19, x30, [sp, #0x20]
L0017  ldp      x21, x20, [sp, #0x10]
L0018  ldp      x23, x22, [sp], #0x30
L0019  ret
L0020  adrp     x21, ext_00001
L0021  ldr      x21, [x21, #0x698]
L0022  ldr      x20, [x19, #0xb0]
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
L0034  cbz      x8, L0112
L0035  tbz      w0, #0, L0056
L0036  ldr      x0, [x21]
L0037  ldr      x20, [x8, #0x20]
L0038  ldr      x21, [x19, #0xb0]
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
L0056  ldr      x20, [x8, #0x38]
L0057  cbz      x20, L0112
L0058  mov      x0, x20
L0059  mov      x1, xzr
L0060  bl       PlayerManager::GetPlayerCnt
L0061  cmp      w0, #1
L0062  b.lt     L0091
L0063  mov      w21, w0
L0064  mov      w22, wzr
L0065  mov      x0, x20
L0066  mov      w1, w22
L0067  mov      x2, xzr
L0068  bl       PlayerManager::GetPlayerByIdx
L0069  cbz      x0, L0112
L0070  mov      x23, x0
L0071  ldr      x0, [x0, #0x28]
L0072  cbz      x0, L0112
L0073  mov      x1, xzr
L0074  bl       BattleHeroMgr::AllHeroIsDead
L0075  tbz      w0, #0, L0091
L0076  ldr      x0, [x23, #0x30]
L0077  cbz      x0, L0112
L0078  mov      x1, xzr
L0079  bl       BattleWarPartnerMgr::AllWarPartnerIsDead
L0080  tbz      w0, #0, L0091
L0081  add      w22, w22, #1
L0082  cmp      w21, w22
L0083  b.ne     L0065
L0084  cmp      w21, #1
L0085  b.lt     L0091
L0086  ldr      x8, [x19, #0x10]
L0087  cbz      x8, L0112
L0088  mov      w9, #1
L0089  strb     w9, [x8, #0xa8]
L0090  b        L0016
L0091  mov      x0, x19
L0092  mov      w1, wzr
L0093  bl       NormalLevelLogic::IsAllEnemyKilledToWin
L0094  tbz      w0, #0, L0105
L0095  ldr      x8, [x19]
L0096  mov      x0, x19
L0097  ldr      x9, [x8, #0x218]
L0098  ldr      x1, [x8, #0x220]
L0099  blr      x9
L0100  mov      x0, x19
L0101  ldp      x19, x30, [sp, #0x20]
L0102  ldp      x21, x20, [sp, #0x10]
L0103  ldp      x23, x22, [sp], #0x30
L0104  b        NormalLevelLogic::CreateBattleFinishDelayTime
L0105  ldr      x0, [x19, #0xa0]
L0106  cbz      x0, L0112
L0107  ldp      x19, x30, [sp, #0x20]
L0108  ldp      x21, x20, [sp, #0x10]
L0109  mov      x1, xzr
L0110  ldp      x23, x22, [sp], #0x30
L0111  b        LevelMonsterMgr::OnUpdate
L0112  bl       ext_00011

; 101410  NormalLevelLogic::BattleFinish(isReVive)
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x961]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0027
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
L0022  adrp     x0, ext_00017
L0023  ldr      x0, [x0, #0x960]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0x961]
L0027  ldr      x8, [x19, #0x10]
L0028  cbz      x8, L0074
L0029  mov      w9, #1
L0030  strb     w9, [x8, #0xa8]
L0031  ldr      x8, [x19, #0x60]
L0032  cbz      x8, L0064
L0033  adrp     x9, ext_00191
L0034  ldr      x9, [x9, #0xed8]
L0035  ldrb     w1, [x8, #0x20]
L0036  add      x0, sp, #0x1c
L0037  strh     wzr, [sp, #0x1c]
L0038  ldr      x2, [x9]
L0039  bl       ext_00256
L0040  ldrh     w8, [sp, #0x1c]
L0041  tst      w8, #0xff
L0042  b.eq     L0064
L0043  adrp     x9, ext_00017
L0044  ldr      x9, [x9, #0x980]
L0045  lsr      w1, w8, #8
L0046  add      x0, sp, #8
L0047  str      xzr, [sp, #8]
L0048  ldr      x2, [x9]
L0049  bl       ext_00227
L0050  ldr      x8, [sp, #8]
L0051  ldr      x20, [x19, #0x10]
L0052  lsr      x9, x8, #0x20
L0053  cmp      x9, #0x1a
L0054  b.ne     L0065
L0055  tst      w8, #0xff
L0056  b.eq     L0065
L0057  ldr      x0, [x19, #0xa8]
L0058  cbz      x0, L0072
L0059  mov      x1, xzr
L0060  bl       TeachLevelHelper::CheckFinsihTargetTask
L0061  and      w8, w0, #1
L0062  cbnz     x20, L0067
L0063  b        L0074
L0064  ldr      x20, [x19, #0x10]
L0065  cbz      x20, L0074
L0066  mov      w8, #1
L0067  strb     w8, [x20, #0xa9]
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldr      x20, [sp, #0x10]
L0070  add      sp, sp, #0x30
L0071  ret
L0072  mov      w8, #1
L0073  cbnz     x20, L0067
L0074  bl       ext_00011

; 101411  NormalLevelLogic::CreateBattleFinishDelayTime()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x962]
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
L0015  strb     w8, [x20, #0x962]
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
L0045  str      x20, [x19, #0xb0]
L0046  ldr      x0, [x21]
L0047  ldr      x21, [x19, #0xb8]
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0051
L0050  bl       ext_00016
L0051  mov      x0, x20
L0052  mov      x1, x21
L0053  mov      x2, xzr
L0054  bl       FP::op_Addition
L0055  ldr      x8, [x19, #0x10]
L0056  str      x0, [x19, #0xb0]
L0057  cbz      x8, L0065
L0058  ldr      x1, [x8, #0x20]
L0059  mov      x2, xzr
L0060  bl       FP::op_Addition
L0061  str      x0, [x19, #0xb0]
L0062  ldp      x19, x30, [sp, #0x10]
L0063  ldp      x21, x20, [sp], #0x20
L0064  ret
L0065  bl       ext_00011

; 101412  NormalLevelLogic::OnStartSpawn()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x20, #0x963]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0032
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00017
L0013  ldr      x0, [x0, #0x958]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xed0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00017
L0019  ldr      x0, [x0, #0x980]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0xed8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00191
L0025  ldr      x0, [x0, #0xee0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00017
L0028  ldr      x0, [x0, #0x960]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x20, #0x963]
L0032  ldr      x8, [x19]
L0033  mov      x0, x19
L0034  ldr      x9, [x8, #0x278]
L0035  ldr      x1, [x8, #0x280]
L0036  blr      x9
L0037  ldr      x8, [x21]
L0038  mov      x20, x0
L0039  ldr      w9, [x8, #0xe0]
L0040  cbnz     w9, L0044
L0041  mov      x0, x8
L0042  bl       ext_00016
L0043  ldr      x8, [x21]
L0044  ldr      x8, [x8, #0xb8]
L0045  mov      x0, x20
L0046  mov      x2, xzr
L0047  ldr      x1, [x8, #0x30]
L0048  bl       FP::op_GreaterThan
L0049  tbz      w0, #0, L0076
L0050  ldr      x8, [x19, #0x60]
L0051  cbz      x8, L0076
L0052  adrp     x9, ext_00191
L0053  ldr      x9, [x9, #0xed8]
L0054  ldrb     w1, [x8, #0x20]
L0055  add      x0, sp, #0xc
L0056  strh     wzr, [sp, #0xc]
L0057  ldr      x2, [x9]
L0058  bl       ext_00256
L0059  ldrh     w8, [sp, #0xc]
L0060  tst      w8, #0xff
L0061  b.eq     L0076
L0062  adrp     x9, ext_00017
L0063  ldr      x9, [x9, #0x980]
L0064  lsr      w1, w8, #8
L0065  mov      x0, sp
L0066  str      xzr, [sp]
L0067  ldr      x2, [x9]
L0068  bl       ext_00227
L0069  ldr      x8, [sp]
L0070  tst      w8, #0xff
L0071  b.eq     L0076
L0072  and      x8, x8, #0xffffffff00000000
L0073  mov      x9, #0x1200000000
L0074  cmp      x8, x9
L0075  b.eq     L0081
L0076  ldr      x0, [x19, #0xa0]
L0077  cbz      x0, L0085
L0078  mov      w1, #1
L0079  mov      x2, xzr
L0080  bl       LevelMonsterMgr::StartSpawn
L0081  ldp      x19, x30, [sp, #0x20]
L0082  ldp      x21, x20, [sp, #0x10]
L0083  add      sp, sp, #0x30
L0084  ret
L0085  bl       ext_00011

; 101413  NormalLevelLogic::OnBeforeBattleWin()
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x964]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0027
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
L0022  adrp     x0, ext_00017
L0023  ldr      x0, [x0, #0x960]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0x964]
L0027  ldr      x8, [x19, #0x60]
L0028  cbz      x8, L0064
L0029  adrp     x9, ext_00191
L0030  ldr      x9, [x9, #0xed8]
L0031  ldrb     w1, [x8, #0x20]
L0032  add      x0, sp, #0x1c
L0033  strh     wzr, [sp, #0x1c]
L0034  ldr      x2, [x9]
L0035  bl       ext_00256
L0036  ldrh     w8, [sp, #0x1c]
L0037  tst      w8, #0xff
L0038  b.eq     L0064
L0039  adrp     x9, ext_00017
L0040  ldr      x9, [x9, #0x980]
L0041  lsr      w1, w8, #8
L0042  add      x0, sp, #8
L0043  str      xzr, [sp, #8]
L0044  ldr      x2, [x9]
L0045  bl       ext_00227
L0046  ldr      x8, [sp, #8]
L0047  lsr      x9, x8, #0x20
L0048  cmp      x9, #0x1a
L0049  b.ne     L0064
L0050  tst      w8, #0xff
L0051  b.eq     L0064
L0052  ldr      x0, [x19, #0xa8]
L0053  cbz      x0, L0074
L0054  mov      x1, xzr
L0055  bl       TeachLevelHelper::CheckKillAllMonster
L0056  ldr      x0, [x19, #0xa8]
L0057  ldr      x19, [x19, #0x10]
L0058  cbz      x0, L0072
L0059  mov      x1, xzr
L0060  bl       TeachLevelHelper::CheckFinsihTargetTask
L0061  and      w8, w0, #1
L0062  cbnz     x19, L0067
L0063  b        L0074
L0064  ldr      x19, [x19, #0x10]
L0065  cbz      x19, L0074
L0066  mov      w8, #1
L0067  strb     w8, [x19, #0xa9]
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldr      x20, [sp, #0x10]
L0070  add      sp, sp, #0x30
L0071  ret
L0072  mov      w8, #1
L0073  cbnz     x19, L0067
L0074  bl       ext_00011

; 101414  NormalLevelLogic::OnActorCreate(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::OnActorCreate
L0006  bl       ext_00011

; 101415  NormalLevelLogic::OnActorDie(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::OnActorDie
L0006  bl       ext_00011

; 101416  NormalLevelLogic::OnActorKill(killer, victim)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x3, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::OnActorKill
L0006  bl       ext_00011

; 101417  NormalLevelLogic::IsAllEnemyKilledToWin(ignoreWaitDrop)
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

; 101418  NormalLevelLogic::SummonWave(waveID)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::SummonSpawn
L0006  bl       ext_00011

; 101419  NormalLevelLogic::GetRefreshMonsterTime()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x60]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101420  NormalLevelLogic::GetShowWaveTotalNum()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::get_ShowTotalWaveNum
L0006  bl       ext_00011

; 101421  NormalLevelLogic::GetCurShowWaveNum()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x58]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101422  NormalLevelLogic::GetKillMonsterNumber()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x68]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101423  NormalLevelLogic::GetKillBossNumber()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0xf8]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101424  NormalLevelLogic::TriggerSkillEvent(actror, skill)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x3, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        LevelMonsterMgr::TriggerSkillEvent
L0006  bl       ext_00011

; 101425  NormalLevelLogic::GetCurIntroduceMonsterID()
L0000  ldr      x8, [x0, #0xa0]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x94]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 101426  NormalLevelLogic::GetMonsterList()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x18]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101427  NormalLevelLogic::GetCurMonsterNum()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x965]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xcb0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x965]
L0011  ldr      x8, [x19, #0xa0]
L0012  cbz      x8, L0019
L0013  ldr      x8, [x8, #0x18]
L0014  cbz      x8, L0019
L0015  ldr      w0, [x8, #0x18]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011
