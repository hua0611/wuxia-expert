; 97732  PVPLevelLogic::IsTimeOver
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x690]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x690]
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0027
L0013  adrp     x9, ext_0001
L0014  ldr      x9, [x9, #0x698]
L0015  ldr      x20, [x8, #0x20]
L0016  ldr      x19, [x19, #0xd0]
L0017  ldr      x0, [x9]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_0003
L0021  mov      x1, x19
L0022  ldp      x19, x30, [sp, #0x10]
L0023  mov      x0, x20
L0024  mov      x2, xzr
L0025  ldr      x20, [sp], #0x20
L0026  b        ext_0004
L0027  bl       ext_0005

; 97733  PVPLevelLogic::OnStart
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_0000
L0005  ldrb     w8, [x20, #0x691]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0034
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x980]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x988]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x990]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0x998]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0001
L0024  ldr      x0, [x0, #0x9a0]
L0025  bl       ext_0002
L0026  adrp     x0, ext_0001
L0027  ldr      x0, [x0, #0x9a8]
L0028  bl       ext_0002
L0029  adrp     x0, ext_0001
L0030  ldr      x0, [x0, #0x9b0]
L0031  bl       ext_0002
L0032  mov      w8, #1
L0033  strb     w8, [x20, #0x691]
L0034  ldr      x8, [x19, #0x60]
L0035  cbz      x8, L0163
L0036  adrp     x9, ext_0001
L0037  ldr      x9, [x9, #0x9b0]
L0038  ldrb     w20, [x8, #0x20]
L0039  ldr      x0, [x9]
L0040  bl       ext_0003
L0041  mov      x1, x19
L0042  mov      x2, xzr
L0043  mov      x21, x0
L0044  bl       PVPLevelMgr::.ctor@M102144
L0045  ldr      x8, [x19, #0x50]
L0046  str      x21, [x19, #0xa0]
L0047  cbz      x8, L0163
L0048  adrp     x21, ext_0000
L0049  ldrb     w8, [x21, #0x6eb]
L0050  cbnz     w8, L0056
L0051  adrp     x0, ext_0001
L0052  ldr      x0, [x0, #0x688]
L0053  bl       ext_0002
L0054  mov      w8, #1
L0055  strb     w8, [x21, #0x6eb]
L0056  adrp     x21, ext_0001
L0057  ldr      x21, [x21, #0x688]
L0058  ldr      x0, [x21]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0063
L0061  bl       ext_0004
L0062  ldr      x0, [x21]
L0063  ldr      x9, [x0, #0xb8]
L0064  ldr      x8, [x19, #0x48]
L0065  ldr      x10, [x9, #0x48]
L0066  ldur     q0, [x9, #0x38]
L0067  str      x10, [x19, #0xc0]
L0068  str      q0, [x19, #0xb0]
L0069  cbz      x8, L0163
L0070  adrp     x23, ext_0001
L0071  ldr      x23, [x23, #0x698]
L0072  ldr      w21, [x8, #0x60]
L0073  ldr      x0, [x23]
L0074  ldr      w9, [x0, #0xe0]
L0075  cbnz     w9, L0077
L0076  bl       ext_0004
L0077  mov      w0, w21
L0078  mov      x1, xzr
L0079  bl       ext_0005
L0080  ldr      x8, [x19, #0x48]
L0081  str      x0, [x19, #0x70]
L0082  cbz      x8, L0163
L0083  ldr      w0, [x8, #0x64]
L0084  mov      x1, xzr
L0085  bl       ext_0005
L0086  ldr      x8, [x19, #0x10]
L0087  str      x0, [x19, #0x78]
L0088  cbz      x8, L0163
L0089  adrp     x24, ext_0001
L0090  ldr      x24, [x24, #0x980]
L0091  adrp     x22, ext_0001
L0092  ldr      x21, [x8, #0x40]
L0093  ldr      x0, [x24]
L0094  ldr      x22, [x22, #0x998]
L0095  bl       ext_0003
L0096  ldr      x2, [x22]
L0097  mov      x1, x19
L0098  mov      x3, xzr
L0099  mov      x22, x0
L0100  bl       ext_0006
L0101  cbz      x21, L0163
L0102  mov      x0, x21
L0103  mov      x1, x22
L0104  mov      x2, xzr
L0105  bl       ActorEntityMgr::add_OnActorCreate@M98078
L0106  ldr      x8, [x19, #0x10]
L0107  cbz      x8, L0163
L0108  ldr      x0, [x24]
L0109  adrp     x22, ext_0001
L0110  ldr      x21, [x8, #0x40]
L0111  ldr      x22, [x22, #0x9a0]
L0112  bl       ext_0003
L0113  ldr      x2, [x22]
L0114  mov      x1, x19
L0115  mov      x3, xzr
L0116  mov      x22, x0
L0117  bl       ext_0006
L0118  cbz      x21, L0163
L0119  mov      x0, x21
L0120  mov      x1, x22
L0121  mov      x2, xzr
L0122  bl       ActorEntityMgr::add_OnActorDieAction@M98082
L0123  ldr      x8, [x19, #0x10]
L0124  cbz      x8, L0163
L0125  adrp     x9, ext_0001
L0126  ldr      x9, [x9, #0x988]
L0127  adrp     x22, ext_0001
L0128  ldr      x21, [x8, #0x40]
L0129  ldr      x0, [x9]
L0130  ldr      x22, [x22, #0x9a8]
L0131  bl       ext_0003
L0132  ldr      x2, [x22]
L0133  mov      x1, x19
L0134  mov      x3, xzr
L0135  mov      x22, x0
L0136  bl       ext_0007
L0137  cbz      x21, L0163
L0138  adrp     x24, ext_0001
L0139  ldr      x24, [x24, #0x990]
L0140  mov      x0, x21
L0141  mov      x1, x22
L0142  mov      x2, xzr
L0143  bl       ActorEntityMgr::add_OnActorKillAction@M98086
L0144  ldr      x8, [x23]
L0145  ldr      x8, [x8, #0xb8]
L0146  ldr      x8, [x8, #0x30]
L0147  str      x8, [x19, #0xc8]
L0148  ldr      x0, [x24]
L0149  bl       ext_0008
L0150  cbz      x0, L0163
L0151  mov      w1, #4
L0152  mov      w2, w20
L0153  mov      x3, xzr
L0154  bl       PVPConfigMgr::GetPVPParam@M100844
L0155  mov      x8, x0
L0156  str      x8, [x19, #0xd0]
L0157  ldp      x19, x30, [sp, #0x30]
L0158  ldp      x21, x20, [sp, #0x20]
L0159  ldp      x23, x22, [sp, #0x10]
L0160  mov      w0, #1
L0161  ldr      x24, [sp], #0x40
L0162  ret
L0163  bl       ext_0009

; 97734  PVPLevelLogic::OnGameStart
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0x692]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0x9b8]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0x9c0]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0xc70]
L0018  bl       ext_0002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x692]
L0021  mov      x0, x19
L0022  bl       PVPLevelLogic::InitHero@M97750
L0023  mov      x0, x19
L0024  bl       PVPLevelLogic::InitWarPartner@M97749
L0025  ldr      x0, [x19, #0xa0]
L0026  cbz      x0, L0082
L0027  mov      x1, xzr
L0028  bl       PVPLevelMgr::LearnJueGongFa@M102149
L0029  mov      x0, x19
L0030  mov      x1, xzr
L0031  bl       BattleLevelLogic::HavePVPJueGongFa@M101330
L0032  tbz      w0, #0, L0069
L0033  adrp     x8, ext_0003
L0034  ldr      x8, [x8, #0x9b8]
L0035  mov      w9, #1
L0036  strb     w9, [x19, #0x40]
L0037  ldr      x0, [x8]
L0038  bl       ext_0005
L0039  cbz      x0, L0082
L0040  mov      w1, #0x231
L0041  mov      x2, xzr
L0042  bl       ParamConfigMgr::GetFloatParam@M100841
L0043  ldr      x8, [x19, #0x10]
L0044  cbz      x8, L0082
L0045  adrp     x9, ext_0001
L0046  ldr      x9, [x9, #0xb28]
L0047  mov      x20, x0
L0048  adrp     x22, ext_0003
L0049  ldr      x21, [x8, #0x58]
L0050  ldr      x0, [x9]
L0051  ldr      x22, [x22, #0x9c0]
L0052  bl       ext_0006
L0053  ldr      x2, [x22]
L0054  mov      x1, x19
L0055  mov      x3, xzr
L0056  mov      x22, x0
L0057  bl       ext_0007
L0058  cbz      x21, L0082
L0059  adrp     x8, ext_0004
L0060  ldr      x8, [x8, #0xc70]
L0061  mov      x0, x21
L0062  mov      x2, x20
L0063  mov      x3, x22
L0064  ldr      x1, [x8]
L0065  mov      x4, xzr
L0066  bl       FTimerMgr::CreateOnceTimer@M100505
L0067  str      x0, [x19, #0xe0]
L0068  b        L0077
L0069  ldr      x8, [x19, #0x60]
L0070  cbz      x8, L0082
L0071  ldr      x0, [x19, #0xa0]
L0072  cbz      x0, L0082
L0073  ldrb     w1, [x8, #0x20]
L0074  mov      w2, wzr
L0075  mov      x3, xzr
L0076  bl       PVPLevelMgr::Init@M102145
L0077  mov      x0, x19
L0078  ldp      x19, x30, [sp, #0x20]
L0079  ldp      x21, x20, [sp, #0x10]
L0080  ldr      x22, [sp], #0x30
L0081  b        PVPLevelLogic::CheckCreateDoorEntity@M97735
L0082  bl       ext_0008

; 97740  PVPLevelLogic::OnUpdate
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0x696]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x696]
L0012  ldr      x8, [x19, #0x10]
L0013  cbz      x8, L0115
L0014  ldrb     w8, [x8, #0xa8]
L0015  cbz      w8, L0020
L0016  ldp      x19, x30, [sp, #0x20]
L0017  ldp      x21, x20, [sp, #0x10]
L0018  ldp      x23, x22, [sp], #0x30
L0019  ret
L0020  adrp     x21, ext_0001
L0021  ldr      x21, [x21, #0x698]
L0022  ldr      x20, [x19, #0xc8]
L0023  ldr      x0, [x21]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0028
L0026  bl       ext_0003
L0027  ldr      x0, [x21]
L0028  ldr      x8, [x0, #0xb8]
L0029  mov      x0, x20
L0030  mov      x2, xzr
L0031  ldr      x1, [x8, #0x30]
L0032  bl       ext_0004
L0033  tbz      w0, #0, L0052
L0034  ldr      x8, [x19, #0x10]
L0035  cbz      x8, L0115
L0036  ldr      x0, [x21]
L0037  ldr      x20, [x8, #0x20]
L0038  ldr      x21, [x19, #0xc8]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_0003
L0042  mov      x0, x20
L0043  mov      x1, x21
L0044  mov      x2, xzr
L0045  bl       ext_0005
L0046  tbz      w0, #0, L0016
L0047  ldr      x8, [x19, #0x10]
L0048  cbz      x8, L0115
L0049  mov      w9, #1
L0050  strb     w9, [x8, #0xa8]
L0051  b        L0016
L0052  ldr      x8, [x19]
L0053  mov      x0, x19
L0054  ldp      x9, x1, [x8, #0x1b8]
L0055  blr      x9
L0056  tbz      w0, #0, L0066
L0057  ldr      x8, [x19]
L0058  mov      x0, x19
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  ldr      x3, [x8, #0x238]
L0062  ldr      x2, [x8, #0x240]
L0063  mov      w1, wzr
L0064  ldp      x23, x22, [sp], #0x30
L0065  br       x3
L0066  ldr      x8, [x19, #0x10]
L0067  cbz      x8, L0115
L0068  ldr      x20, [x8, #0x38]
L0069  cbz      x20, L0115
L0070  mov      x0, x20
L0071  mov      x1, xzr
L0072  bl       PlayerManager::GetPlayerCnt@M102135
L0073  cmp      w0, #1
L0074  b.lt     L0016
L0075  mov      w21, w0
L0076  mov      w22, wzr
L0077  mov      x0, x20
L0078  mov      w1, w22
L0079  mov      x2, xzr
L0080  bl       PlayerManager::GetPlayerByIdx@M102137
L0081  cbz      x0, L0115
L0082  mov      x23, x0
L0083  ldr      x0, [x0, #0x28]
L0084  cbz      x0, L0115
L0085  mov      x1, xzr
L0086  bl       BattleHeroMgr::AllHeroIsDead@M101234
L0087  tbz      w0, #0, L0093
L0088  ldr      x0, [x23, #0x30]
L0089  cbz      x0, L0115
L0090  mov      x1, xzr
L0091  bl       BattleWarPartnerMgr::AllWarPartnerIsDead@M101875
L0092  tbnz     w0, #0, L0097
L0093  add      w22, w22, #1
L0094  cmp      w21, w22
L0095  b.ne     L0077
L0096  b        L0016
L0097  ldr      w8, [x23, #0x24]
L0098  cmp      w8, #2
L0099  b.eq     L0106
L0100  cmp      w8, #1
L0101  b.ne     L0110
L0102  ldr      x8, [x19, #0x10]
L0103  cbz      x8, L0115
L0104  mov      w9, wzr
L0105  b        L0109
L0106  ldr      x8, [x19, #0x10]
L0107  cbz      x8, L0115
L0108  mov      w9, #1
L0109  strb     w9, [x8, #0xa9]
L0110  mov      x0, x19
L0111  ldp      x19, x30, [sp, #0x20]
L0112  ldp      x21, x20, [sp, #0x10]
L0113  ldp      x23, x22, [sp], #0x30
L0114  b        PVPLevelLogic::CreateBattleFinishDelayTime@M97748
L0115  bl       ext_0006

; 97741  PVPLevelLogic::BattleFinish
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0007
L0003  mov      w9, #1
L0004  strh     w9, [x8, #0xa8]
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  bl       ext_0000

; 97748  PVPLevelLogic::CreateBattleFinishDelayTime
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x697]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x990]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x697]
L0014  ldr      x8, [x19, #0x60]
L0015  cbz      x8, L0045
L0016  adrp     x9, ext_0001
L0017  ldr      x9, [x9, #0x990]
L0018  ldrb     w20, [x8, #0x20]
L0019  ldr      x0, [x9]
L0020  bl       ext_0003
L0021  cbz      x0, L0045
L0022  mov      w1, #0x11
L0023  mov      w2, w20
L0024  mov      x3, xzr
L0025  bl       PVPConfigMgr::GetPVPParam@M100844
L0026  ldr      x8, [x19, #0x10]
L0027  str      x0, [x19, #0xc8]
L0028  cbz      x8, L0045
L0029  adrp     x9, ext_0001
L0030  ldr      x9, [x9, #0x698]
L0031  mov      x20, x0
L0032  ldr      x21, [x8, #0x20]
L0033  ldr      x0, [x9]
L0034  ldr      w9, [x0, #0xe0]
L0035  cbnz     w9, L0037
L0036  bl       ext_0004
L0037  mov      x0, x20
L0038  mov      x1, x21
L0039  mov      x2, xzr
L0040  bl       ext_0005
L0041  str      x0, [x19, #0xc8]
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldp      x21, x20, [sp], #0x20
L0044  ret
L0045  bl       ext_0006
