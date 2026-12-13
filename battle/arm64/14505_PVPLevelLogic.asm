; 97729  PVPLevelLogic::get_IsCrosvrPVP()
L0000  ldrb     w0, [x0, #0xd8]
L0001  ret

; 97730  PVPLevelLogic::.ctor(context)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00001
L0006  adrp     x21, ext_00001
L0007  adrp     x22, ext_00001
L0008  ldrb     w8, [x23, #0x68f]
L0009  ldr      x24, [x24, #0x970]
L0010  ldr      x21, [x21, #0x978]
L0011  ldr      x22, [x22, #0x698]
L0012  mov      x20, x1
L0013  mov      x19, x0
L0014  tbnz     w8, #0, L0026
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x978]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x970]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x698]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0x68f]
L0026  ldr      x0, [x24]
L0027  bl       ext_00004
L0028  ldr      x1, [x21]
L0029  mov      x21, x0
L0030  bl       ext_00027
L0031  str      x21, [x19, #0xa8]
L0032  ldr      x0, [x22]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0037
L0035  bl       ext_00016
L0036  ldr      x0, [x22]
L0037  ldr      x8, [x0, #0xb8]
L0038  mov      x0, x19
L0039  mov      x1, x20
L0040  mov      x2, xzr
L0041  ldr      x8, [x8, #0x30]
L0042  str      x8, [x19, #0xc8]
L0043  bl       BattleLevelLogic::.ctor
L0044  mov      w8, #4
L0045  str      w8, [x19, #0x68]
L0046  ldp      x19, x30, [sp, #0x30]
L0047  ldp      x21, x20, [sp, #0x20]
L0048  ldp      x23, x22, [sp, #0x10]
L0049  ldr      x24, [sp], #0x40
L0050  ret

; 97731  PVPLevelLogic::ProcessBattleFin()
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

; 97732  PVPLevelLogic::IsTimeOver()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x690]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x690]
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0027
L0013  adrp     x9, ext_00001
L0014  ldr      x9, [x9, #0x698]
L0015  ldr      x20, [x8, #0x20]
L0016  ldr      x19, [x19, #0xd0]
L0017  ldr      x0, [x9]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  mov      x1, x19
L0022  ldp      x19, x30, [sp, #0x10]
L0023  mov      x0, x20
L0024  mov      x2, xzr
L0025  ldr      x20, [sp], #0x20
L0026  b        FP::op_GreaterThanOrEqual
L0027  bl       ext_00011

; 97733  PVPLevelLogic::OnStart()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x691]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0034
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x980]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x988]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x990]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x998]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x9a0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0x9a8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0x9b0]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x20, #0x691]
L0034  ldr      x8, [x19, #0x60]
L0035  cbz      x8, L0163
L0036  adrp     x9, ext_00001
L0037  ldr      x9, [x9, #0x9b0]
L0038  ldrb     w20, [x8, #0x20]
L0039  ldr      x0, [x9]
L0040  bl       ext_00004
L0041  mov      x1, x19
L0042  mov      x2, xzr
L0043  mov      x21, x0
L0044  bl       PVPLevelMgr::.ctor
L0045  ldr      x8, [x19, #0x50]
L0046  str      x21, [x19, #0xa0]
L0047  cbz      x8, L0163
L0048  adrp     x21, ext_00000
L0049  ldrb     w8, [x21, #0x6eb]
L0050  cbnz     w8, L0056
L0051  adrp     x0, ext_00001
L0052  ldr      x0, [x0, #0x688]
L0053  bl       ext_00002
L0054  mov      w8, #1
L0055  strb     w8, [x21, #0x6eb]
L0056  adrp     x21, ext_00001
L0057  ldr      x21, [x21, #0x688]
L0058  ldr      x0, [x21]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0063
L0061  bl       ext_00016
L0062  ldr      x0, [x21]
L0063  ldr      x9, [x0, #0xb8]
L0064  ldr      x8, [x19, #0x48]
L0065  ldr      x10, [x9, #0x48]
L0066  ldur     q0, [x9, #0x38]
L0067  str      x10, [x19, #0xc0]
L0068  str      q0, [x19, #0xb0]
L0069  cbz      x8, L0163
L0070  adrp     x23, ext_00001
L0071  ldr      x23, [x23, #0x698]
L0072  ldr      w21, [x8, #0x60]
L0073  ldr      x0, [x23]
L0074  ldr      w9, [x0, #0xe0]
L0075  cbnz     w9, L0077
L0076  bl       ext_00016
L0077  mov      w0, w21
L0078  mov      x1, xzr
L0079  bl       FP::op_Implicit
L0080  ldr      x8, [x19, #0x48]
L0081  str      x0, [x19, #0x70]
L0082  cbz      x8, L0163
L0083  ldr      w0, [x8, #0x64]
L0084  mov      x1, xzr
L0085  bl       FP::op_Implicit
L0086  ldr      x8, [x19, #0x10]
L0087  str      x0, [x19, #0x78]
L0088  cbz      x8, L0163
L0089  adrp     x24, ext_00001
L0090  ldr      x24, [x24, #0x980]
L0091  adrp     x22, ext_00001
L0092  ldr      x21, [x8, #0x40]
L0093  ldr      x0, [x24]
L0094  ldr      x22, [x22, #0x998]
L0095  bl       ext_00004
L0096  ldr      x2, [x22]
L0097  mov      x1, x19
L0098  mov      x3, xzr
L0099  mov      x22, x0
L0100  bl       ext_00028
L0101  cbz      x21, L0163
L0102  mov      x0, x21
L0103  mov      x1, x22
L0104  mov      x2, xzr
L0105  bl       ActorEntityMgr::add_OnActorCreate
L0106  ldr      x8, [x19, #0x10]
L0107  cbz      x8, L0163
L0108  ldr      x0, [x24]
L0109  adrp     x22, ext_00001
L0110  ldr      x21, [x8, #0x40]
L0111  ldr      x22, [x22, #0x9a0]
L0112  bl       ext_00004
L0113  ldr      x2, [x22]
L0114  mov      x1, x19
L0115  mov      x3, xzr
L0116  mov      x22, x0
L0117  bl       ext_00028
L0118  cbz      x21, L0163
L0119  mov      x0, x21
L0120  mov      x1, x22
L0121  mov      x2, xzr
L0122  bl       ActorEntityMgr::add_OnActorDieAction
L0123  ldr      x8, [x19, #0x10]
L0124  cbz      x8, L0163
L0125  adrp     x9, ext_00001
L0126  ldr      x9, [x9, #0x988]
L0127  adrp     x22, ext_00001
L0128  ldr      x21, [x8, #0x40]
L0129  ldr      x0, [x9]
L0130  ldr      x22, [x22, #0x9a8]
L0131  bl       ext_00004
L0132  ldr      x2, [x22]
L0133  mov      x1, x19
L0134  mov      x3, xzr
L0135  mov      x22, x0
L0136  bl       ext_00029
L0137  cbz      x21, L0163
L0138  adrp     x24, ext_00001
L0139  ldr      x24, [x24, #0x990]
L0140  mov      x0, x21
L0141  mov      x1, x22
L0142  mov      x2, xzr
L0143  bl       ActorEntityMgr::add_OnActorKillAction
L0144  ldr      x8, [x23]
L0145  ldr      x8, [x8, #0xb8]
L0146  ldr      x8, [x8, #0x30]
L0147  str      x8, [x19, #0xc8]
L0148  ldr      x0, [x24]
L0149  bl       ext_00030
L0150  cbz      x0, L0163
L0151  mov      w1, #4
L0152  mov      w2, w20
L0153  mov      x3, xzr
L0154  bl       PVPConfigMgr::GetPVPParam
L0155  mov      x8, x0
L0156  str      x8, [x19, #0xd0]
L0157  ldp      x19, x30, [sp, #0x30]
L0158  ldp      x21, x20, [sp, #0x20]
L0159  ldp      x23, x22, [sp, #0x10]
L0160  mov      w0, #1
L0161  ldr      x24, [sp], #0x40
L0162  ret
L0163  bl       ext_00011

; 97734  PVPLevelLogic::OnGameStart()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x692]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x9b8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x9c0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00018
L0017  ldr      x0, [x0, #0xc70]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x692]
L0021  mov      x0, x19
L0022  bl       PVPLevelLogic::InitHero
L0023  mov      x0, x19
L0024  bl       PVPLevelLogic::InitWarPartner
L0025  ldr      x0, [x19, #0xa0]
L0026  cbz      x0, L0082
L0027  mov      x1, xzr
L0028  bl       PVPLevelMgr::LearnJueGongFa
L0029  mov      x0, x19
L0030  mov      x1, xzr
L0031  bl       BattleLevelLogic::HavePVPJueGongFa
L0032  tbz      w0, #0, L0069
L0033  adrp     x8, ext_00001
L0034  ldr      x8, [x8, #0x9b8]
L0035  mov      w9, #1
L0036  strb     w9, [x19, #0x40]
L0037  ldr      x0, [x8]
L0038  bl       ext_00030
L0039  cbz      x0, L0082
L0040  mov      w1, #0x231
L0041  mov      x2, xzr
L0042  bl       ParamConfigMgr::GetFloatParam
L0043  ldr      x8, [x19, #0x10]
L0044  cbz      x8, L0082
L0045  adrp     x9, ext_00023
L0046  ldr      x9, [x9, #0xb28]
L0047  mov      x20, x0
L0048  adrp     x22, ext_00001
L0049  ldr      x21, [x8, #0x58]
L0050  ldr      x0, [x9]
L0051  ldr      x22, [x22, #0x9c0]
L0052  bl       ext_00004
L0053  ldr      x2, [x22]
L0054  mov      x1, x19
L0055  mov      x3, xzr
L0056  mov      x22, x0
L0057  bl       ext_00024
L0058  cbz      x21, L0082
L0059  adrp     x8, ext_00018
L0060  ldr      x8, [x8, #0xc70]
L0061  mov      x0, x21
L0062  mov      x2, x20
L0063  mov      x3, x22
L0064  ldr      x1, [x8]
L0065  mov      x4, xzr
L0066  bl       FTimerMgr::CreateOnceTimer
L0067  str      x0, [x19, #0xe0]
L0068  b        L0077
L0069  ldr      x8, [x19, #0x60]
L0070  cbz      x8, L0082
L0071  ldr      x0, [x19, #0xa0]
L0072  cbz      x0, L0082
L0073  ldrb     w1, [x8, #0x20]
L0074  mov      w2, wzr
L0075  mov      x3, xzr
L0076  bl       PVPLevelMgr::Init
L0077  mov      x0, x19
L0078  ldp      x19, x30, [sp, #0x20]
L0079  ldp      x21, x20, [sp, #0x10]
L0080  ldr      x22, [sp], #0x30
L0081  b        PVPLevelLogic::CheckCreateDoorEntity
L0082  bl       ext_00011

; 97735  PVPLevelLogic::CheckCreateDoorEntity()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x60]
L0002  cbz      x8, L0017
L0003  ldr      x8, [x0, #0x10]
L0004  cbz      x8, L0019
L0005  ldr      x0, [x8, #0x38]
L0006  cbz      x0, L0019
L0007  mov      w1, wzr
L0008  mov      x2, xzr
L0009  bl       PlayerManager::GetPlayerByIdx
L0010  cbz      x0, L0017
L0011  ldr      x0, [x0, #0x40]
L0012  cbz      x0, L0019
L0013  ldr      x1, [x0, #0x28]
L0014  mov      x2, xzr
L0015  ldr      x30, [sp], #0x10
L0016  b        BattleDoorMgr::DelayCreateDoor
L0017  ldr      x30, [sp], #0x10
L0018  ret
L0019  bl       ext_00011

; 97736  PVPLevelLogic::ContinuePvp()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x60]
L0002  strb     wzr, [x0, #0x40]
L0003  cbz      x8, L0022
L0004  mov      x19, x0
L0005  ldr      x0, [x0, #0xa0]
L0006  cbz      x0, L0022
L0007  ldrb     w1, [x8, #0x20]
L0008  mov      w2, #1
L0009  mov      x3, xzr
L0010  bl       PVPLevelMgr::Init
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0022
L0013  ldr      x0, [x8, #0x78]
L0014  cbz      x0, L0022
L0015  mov      w1, #0x408
L0016  mov      w3, #1
L0017  mov      x2, xzr
L0018  mov      w4, wzr
L0019  mov      x5, xzr
L0020  ldp      x19, x30, [sp], #0x10
L0021  b        Entity::SendVisualEvent
L0022  bl       ext_00011

; 97737  PVPLevelLogic::OnDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x693]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa18]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x693]
L0011  ldr      x0, [x19, #0x88]
L0012  cbz      x0, L0034
L0013  mov      x1, xzr
L0014  bl       BattleLogicData::Reset
L0015  ldr      x8, [x19, #0x10]
L0016  cbz      x8, L0034
L0017  ldr      x0, [x8, #0x58]
L0018  cbz      x0, L0034
L0019  add      x1, x19, #0xe0
L0020  mov      x2, xzr
L0021  bl       FTimerMgr::DestroyTimer
L0022  ldr      x0, [x19, #0xa0]
L0023  cbz      x0, L0026
L0024  mov      x1, xzr
L0025  bl       PVPLevelMgr::OnDestroy
L0026  ldr      x0, [x19, #0xa8]
L0027  cbz      x0, L0034
L0028  adrp     x8, ext_00001
L0029  ldr      x8, [x8, #0xa18]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldr      x1, [x8]
L0032  ldr      x20, [sp], #0x20
L0033  b        ext_00031
L0034  bl       ext_00011

; 97738  PVPLevelLogic::RecordHeroDamage(target, caster, damage)
L0000  sub      sp, sp, #0x60
L0001  stp      x25, x24, [sp, #0x20]
L0002  stp      x23, x22, [sp, #0x30]
L0003  stp      x21, x20, [sp, #0x40]
L0004  stp      x19, x30, [sp, #0x50]
L0005  adrp     x24, ext_00000
L0006  ldrb     w8, [x24, #0x694]
L0007  mov      x19, x4
L0008  mov      x20, x3
L0009  mov      x21, x2
L0010  mov      x22, x1
L0011  mov      x23, x0
L0012  tbnz     w8, #0, L0039
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa20]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xa28]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xa30]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xa38]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xa40]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0xa48]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0xa50]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00001
L0035  ldr      x0, [x0, #0xa58]
L0036  bl       ext_00002
L0037  mov      w8, #1
L0038  strb     w8, [x24, #0x694]
L0039  stp      xzr, xzr, [sp, #0x10]
L0040  str      xzr, [sp, #8]
L0041  cbz      x22, L0168
L0042  cbz      x21, L0168
L0043  ldrb     w8, [x22, #0x1a0]
L0044  cbnz     w8, L0168
L0045  ldrb     w8, [x21, #0x1a0]
L0046  cbnz     w8, L0168
L0047  ldr      x8, [x22]
L0048  mov      x0, x22
L0049  ldp      x9, x1, [x8, #0x1e8]
L0050  blr      x9
L0051  cmp      w0, #1
L0052  b.ne     L0168
L0053  ldr      w8, [x22, #0x58]
L0054  ldr      w9, [x21, #0x58]
L0055  cmp      w8, w9
L0056  b.eq     L0168
L0057  adrp     x25, ext_00001
L0058  ldr      x25, [x25, #0xa50]
L0059  ldr      x0, [x25]
L0060  ldr      w8, [x0, #0xe0]
L0061  cbnz     w8, L0063
L0062  bl       ext_00016
L0063  mov      w0, wzr
L0064  mov      x1, xzr
L0065  bl       Int128::op_Implicit
L0066  mov      x2, x0
L0067  mov      x3, x1
L0068  mov      x0, x20
L0069  mov      x1, x19
L0070  mov      x4, xzr
L0071  bl       Int128::op_LessThanOrEqual
L0072  tbnz     w0, #0, L0168
L0073  ldr      x0, [x23, #0xa8]
L0074  cbz      x0, L0174
L0075  adrp     x8, ext_00001
L0076  ldr      x8, [x8, #0xa30]
L0077  ldr      w1, [x22, #0x18]
L0078  add      x2, sp, #0x18
L0079  ldr      x3, [x8]
L0080  bl       ext_00032
L0081  tbnz     w0, #0, L0097
L0082  adrp     x8, ext_00001
L0083  ldr      x8, [x8, #0xa48]
L0084  ldr      x0, [x8]
L0085  bl       ext_00004
L0086  mov      x24, x0
L0087  bl       HeroDamageData::.ctor
L0088  str      x24, [sp, #0x18]
L0089  ldr      x0, [x23, #0xa8]
L0090  cbz      x0, L0174
L0091  adrp     x8, ext_00001
L0092  ldr      x8, [x8, #0xa28]
L0093  ldr      w1, [x22, #0x18]
L0094  mov      x2, x24
L0095  ldr      x3, [x8]
L0096  bl       ext_00033
L0097  ldr      x8, [sp, #0x18]
L0098  cbz      x8, L0174
L0099  ldr      x0, [x8, #0x10]
L0100  cbz      x0, L0174
L0101  adrp     x8, ext_00001
L0102  ldr      x8, [x8, #0xa38]
L0103  ldr      w1, [x21, #0x18]
L0104  add      x2, sp, #8
L0105  ldr      x3, [x8]
L0106  bl       ext_00034
L0107  ldr      x8, [sp, #0x18]
L0108  cbz      x8, L0174
L0109  ldr      x23, [x8, #0x10]
L0110  ldr      w22, [x21, #0x18]
L0111  tbz      w0, #0, L0133
L0112  ldr      x0, [x25]
L0113  ldp      x24, x21, [sp, #8]
L0114  ldr      w8, [x0, #0xe0]
L0115  cbnz     w8, L0117
L0116  bl       ext_00016
L0117  mov      x0, x24
L0118  mov      x1, x21
L0119  mov      x2, x20
L0120  mov      x3, x19
L0121  mov      x4, xzr
L0122  bl       Int128::op_Addition
L0123  cbz      x23, L0174
L0124  adrp     x8, ext_00001
L0125  ldr      x8, [x8, #0xa40]
L0126  mov      x2, x0
L0127  mov      x3, x1
L0128  mov      x0, x23
L0129  ldr      x4, [x8]
L0130  mov      w1, w22
L0131  bl       ext_00035
L0132  b        L0168
L0133  cbz      x23, L0174
L0134  adrp     x8, ext_00001
L0135  ldr      x8, [x8, #0xa20]
L0136  mov      x0, x23
L0137  mov      w1, w22
L0138  mov      x2, x20
L0139  ldr      x4, [x8]
L0140  mov      x3, x19
L0141  bl       ext_00036
L0142  ldr      x8, [sp, #0x18]
L0143  cbz      x8, L0174
L0144  ldr      x0, [x8, #0x18]
L0145  cbz      x0, L0174
L0146  adrp     x9, ext_00001
L0147  ldr      x9, [x9, #0xa58]
L0148  ldr      w10, [x0, #0x1c]
L0149  ldr      w1, [x21, #0x18]
L0150  ldr      x8, [x0, #0x10]
L0151  ldr      x9, [x9]
L0152  add      w10, w10, #1
L0153  str      w10, [x0, #0x1c]
L0154  cbz      x8, L0174
L0155  ldrsw    x10, [x0, #0x18]
L0156  ldr      w11, [x8, #0x18]
L0157  cmp      w10, w11
L0158  b.hs     L0164
L0159  add      w9, w10, #1
L0160  add      x8, x8, x10, lsl #2
L0161  str      w9, [x0, #0x18]
L0162  str      w1, [x8, #0x20]
L0163  b        L0168
L0164  ldr      x8, [x9, #0x20]
L0165  ldr      x8, [x8, #0xc0]
L0166  ldr      x2, [x8, #0x70]
L0167  bl       ext_00037
L0168  ldp      x19, x30, [sp, #0x50]
L0169  ldp      x21, x20, [sp, #0x40]
L0170  ldp      x23, x22, [sp, #0x30]
L0171  ldp      x25, x24, [sp, #0x20]
L0172  add      sp, sp, #0x60
L0173  ret
L0174  bl       ext_00011

; 97739  PVPLevelLogic::GetHighestDamageTarget(owner, timeType, timeParam)
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  adrp     x22, ext_00000
L0008  ldrb     w8, [x22, #0x695]
L0009  mov      w21, w2
L0010  mov      x19, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0030
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa30]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xa38]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xa50]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xa80]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xa88]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x22, #0x695]
L0030  stp      xzr, xzr, [sp, #0x10]
L0031  str      xzr, [sp, #8]
L0032  cbz      x19, L0035
L0033  ldrb     w8, [x19, #0x1a0]
L0034  cbz      w8, L0045
L0035  mov      x21, xzr
L0036  mov      x0, x21
L0037  ldp      x29, x30, [sp, #0x70]
L0038  ldp      x20, x19, [sp, #0x60]
L0039  ldp      x22, x21, [sp, #0x50]
L0040  ldp      x24, x23, [sp, #0x40]
L0041  ldp      x26, x25, [sp, #0x30]
L0042  ldp      x28, x27, [sp, #0x20]
L0043  add      sp, sp, #0x80
L0044  ret
L0045  ldr      x8, [x19]
L0046  mov      x0, x19
L0047  ldp      x9, x1, [x8, #0x1e8]
L0048  blr      x9
L0049  cmp      w21, #1
L0050  mov      x21, xzr
L0051  b.ne     L0036
L0052  cmp      w0, #1
L0053  b.ne     L0036
L0054  ldr      x0, [x20, #0xa8]
L0055  cbz      x0, L0148
L0056  adrp     x8, ext_00001
L0057  ldr      x8, [x8, #0xa30]
L0058  ldr      w1, [x19, #0x18]
L0059  add      x2, sp, #0x18
L0060  ldr      x3, [x8]
L0061  bl       ext_00032
L0062  tbz      w0, #0, L0035
L0063  adrp     x28, ext_00001
L0064  ldr      x28, [x28, #0xa50]
L0065  ldr      x0, [x28]
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0069
L0068  bl       ext_00016
L0069  mov      w0, wzr
L0070  mov      x1, xzr
L0071  bl       Int128::op_Implicit
L0072  ldr      x8, [sp, #0x18]
L0073  cbz      x8, L0148
L0074  adrp     x29, ext_00001
L0075  adrp     x27, ext_00001
L0076  ldr      x29, [x29, #0xa88]
L0077  ldr      x27, [x27, #0xa38]
L0078  mov      x22, x0
L0079  mov      x23, x1
L0080  mov      x21, xzr
L0081  mov      w24, wzr
L0082  ldr      x0, [x8, #0x18]
L0083  cbz      x0, L0148
L0084  ldr      w8, [x0, #0x18]
L0085  cmp      w24, w8
L0086  b.ge     L0036
L0087  ldr      x2, [x29]
L0088  mov      w1, w24
L0089  bl       ext_00038
L0090  ldr      x8, [x20, #0x10]
L0091  cbz      x8, L0148
L0092  mov      w26, w0
L0093  ldr      x0, [x8, #0x40]
L0094  cbz      x0, L0148
L0095  mov      w1, w26
L0096  mov      x2, xzr
L0097  bl       ActorEntityMgr::GetActorByID
L0098  cbz      x0, L0145
L0099  ldrb     w8, [x0, #0x1a0]
L0100  mov      x25, x0
L0101  cbnz     w8, L0145
L0102  ldr      w8, [x25, #0x84]
L0103  cmp      w8, #4
L0104  b.eq     L0145
L0105  ldrb     w8, [x25, #0x89]
L0106  cbz      w8, L0145
L0107  ldr      x8, [x25]
L0108  mov      x0, x25
L0109  ldp      x9, x1, [x8, #0x1e8]
L0110  blr      x9
L0111  cmp      w0, #1
L0112  b.ne     L0145
L0113  ldr      w8, [x25, #0x58]
L0114  ldr      w9, [x19, #0x58]
L0115  cmp      w8, w9
L0116  b.eq     L0145
L0117  ldr      x8, [sp, #0x18]
L0118  cbz      x8, L0148
L0119  ldr      x0, [x8, #0x10]
L0120  cbz      x0, L0148
L0121  ldr      x3, [x27]
L0122  add      x2, sp, #8
L0123  mov      w1, w26
L0124  bl       ext_00034
L0125  tbz      w0, #0, L0145
L0126  cbz      x21, L0143
L0127  ldrb     w8, [x21, #0x1a0]
L0128  cbnz     w8, L0143
L0129  ldr      x0, [x28]
L0130  ldp      x27, x26, [sp, #8]
L0131  ldr      w8, [x0, #0xe0]
L0132  cbnz     w8, L0134
L0133  bl       ext_00016
L0134  mov      x0, x27
L0135  mov      x1, x26
L0136  mov      x2, x22
L0137  mov      x3, x23
L0138  mov      x4, xzr
L0139  bl       Int128::op_GreaterThan
L0140  adrp     x27, ext_00001
L0141  ldr      x27, [x27, #0xa38]
L0142  tbz      w0, #0, L0145
L0143  ldp      x22, x23, [sp, #8]
L0144  mov      x21, x25
L0145  ldr      x8, [sp, #0x18]
L0146  add      w24, w24, #1
L0147  cbnz     x8, L0082
L0148  bl       ext_00011

; 97740  PVPLevelLogic::OnUpdate()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x696]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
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
L0020  adrp     x21, ext_00001
L0021  ldr      x21, [x21, #0x698]
L0022  ldr      x20, [x19, #0xc8]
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
L0033  tbz      w0, #0, L0052
L0034  ldr      x8, [x19, #0x10]
L0035  cbz      x8, L0115
L0036  ldr      x0, [x21]
L0037  ldr      x20, [x8, #0x20]
L0038  ldr      x21, [x19, #0xc8]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_00016
L0042  mov      x0, x20
L0043  mov      x1, x21
L0044  mov      x2, xzr
L0045  bl       FP::op_GreaterThanOrEqual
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
L0072  bl       PlayerManager::GetPlayerCnt
L0073  cmp      w0, #1
L0074  b.lt     L0016
L0075  mov      w21, w0
L0076  mov      w22, wzr
L0077  mov      x0, x20
L0078  mov      w1, w22
L0079  mov      x2, xzr
L0080  bl       PlayerManager::GetPlayerByIdx
L0081  cbz      x0, L0115
L0082  mov      x23, x0
L0083  ldr      x0, [x0, #0x28]
L0084  cbz      x0, L0115
L0085  mov      x1, xzr
L0086  bl       BattleHeroMgr::AllHeroIsDead
L0087  tbz      w0, #0, L0093
L0088  ldr      x0, [x23, #0x30]
L0089  cbz      x0, L0115
L0090  mov      x1, xzr
L0091  bl       BattleWarPartnerMgr::AllWarPartnerIsDead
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
L0114  b        PVPLevelLogic::CreateBattleFinishDelayTime
L0115  bl       ext_00011

; 97741  PVPLevelLogic::BattleFinish(isReVive)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0007
L0003  mov      w9, #1
L0004  strh     w9, [x8, #0xa8]
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  bl       ext_00011

; 97742  PVPLevelLogic::OnStartSpawn()
L0000  ret

; 97743  PVPLevelLogic::StartRandomSkillOperate()
L0000  ret

; 97744  PVPLevelLogic::OnBeforeBattleWin()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0007
L0003  mov      w9, #1
L0004  strb     w9, [x8, #0xa9]
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  bl       ext_00011

; 97745  PVPLevelLogic::OnActorCreate(actor)
L0000  ret

; 97746  PVPLevelLogic::OnActorDie(actor)
L0000  ret

; 97747  PVPLevelLogic::OnActorKill(killer, victim)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0006
L0003  mov      x3, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        PVPLevelMgr::OnActorKill
L0006  bl       ext_00011

; 97748  PVPLevelLogic::CreateBattleFinishDelayTime()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x697]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x990]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x697]
L0014  ldr      x8, [x19, #0x60]
L0015  cbz      x8, L0045
L0016  adrp     x9, ext_00001
L0017  ldr      x9, [x9, #0x990]
L0018  ldrb     w20, [x8, #0x20]
L0019  ldr      x0, [x9]
L0020  bl       ext_00030
L0021  cbz      x0, L0045
L0022  mov      w1, #0x11
L0023  mov      w2, w20
L0024  mov      x3, xzr
L0025  bl       PVPConfigMgr::GetPVPParam
L0026  ldr      x8, [x19, #0x10]
L0027  str      x0, [x19, #0xc8]
L0028  cbz      x8, L0045
L0029  adrp     x9, ext_00001
L0030  ldr      x9, [x9, #0x698]
L0031  mov      x20, x0
L0032  ldr      x21, [x8, #0x20]
L0033  ldr      x0, [x9]
L0034  ldr      w9, [x0, #0xe0]
L0035  cbnz     w9, L0037
L0036  bl       ext_00016
L0037  mov      x0, x20
L0038  mov      x1, x21
L0039  mov      x2, xzr
L0040  bl       FP::op_Addition
L0041  str      x0, [x19, #0xc8]
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldp      x21, x20, [sp], #0x20
L0044  ret
L0045  bl       ext_00011

; 97749  PVPLevelLogic::InitWarPartner()
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0x698]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x990]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa08]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa10]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0x698]
L0025  str      xzr, [sp, #8]
L0026  ldr      x8, [x19, #0x10]
L0027  cbz      x8, L0197
L0028  ldr      x0, [x8, #0x38]
L0029  cbz      x0, L0197
L0030  mov      x1, xzr
L0031  bl       PlayerManager::GetPlayerCnt
L0032  cmp      w0, #1
L0033  str      w0, [sp]
L0034  b.lt     L0189
L0035  ldr      x8, [x19, #0x60]
L0036  cbz      x8, L0197
L0037  adrp     x29, ext_00001
L0038  ldr      x29, [x29, #0x990]
L0039  ldrb     w23, [x8, #0x20]
L0040  ldr      x0, [x29]
L0041  bl       ext_00030
L0042  cbz      x0, L0197
L0043  adrp     x20, ext_00001
L0044  ldr      x20, [x20, #0x698]
L0045  mov      w1, #0x12
L0046  mov      w2, w23
L0047  mov      x3, xzr
L0048  bl       PVPConfigMgr::GetPVPParam
L0049  ldr      x8, [x20]
L0050  str      x0, [sp, #8]
L0051  ldr      w9, [x8, #0xe0]
L0052  cbnz     w9, L0055
L0053  mov      x0, x8
L0054  bl       ext_00016
L0055  add      x0, sp, #8
L0056  mov      x1, xzr
L0057  bl       FP::AsInt
L0058  ldr      x8, [x29]
L0059  mov      w21, w0
L0060  mov      x0, x8
L0061  bl       ext_00030
L0062  cbz      x0, L0197
L0063  mov      w1, #0x13
L0064  mov      w2, w23
L0065  mov      x3, xzr
L0066  bl       PVPConfigMgr::GetPVPParam
L0067  str      x0, [sp, #8]
L0068  add      x0, sp, #8
L0069  mov      x1, xzr
L0070  bl       FP::AsInt
L0071  ldr      x8, [x29]
L0072  mov      w22, w0
L0073  mov      x0, x8
L0074  bl       ext_00030
L0075  cbz      x0, L0197
L0076  adrp     x20, ext_00001
L0077  ldr      x20, [x20, #0xa10]
L0078  mov      w1, #0x19
L0079  mov      w2, w23
L0080  mov      x3, xzr
L0081  bl       PVPConfigMgr::GetPVPParam
L0082  str      x0, [sp, #8]
L0083  add      x0, sp, #8
L0084  mov      x1, xzr
L0085  bl       FP::AsInt
L0086  mov      w23, w0
L0087  mov      w24, wzr
L0088  ldr      x8, [x19, #0x10]
L0089  cbz      x8, L0197
L0090  ldr      x0, [x8, #0x38]
L0091  cbz      x0, L0197
L0092  mov      w1, w24
L0093  mov      x2, xzr
L0094  bl       PlayerManager::GetPlayerByIdx
L0095  cbz      x0, L0197
L0096  mov      x25, x0
L0097  ldr      x0, [x0, #0x30]
L0098  str      w24, [sp, #4]
L0099  cbz      x0, L0197
L0100  mov      x1, xzr
L0101  bl       BattleWarPartnerMgr::OnCreateAllWarPartner
L0102  ldr      x8, [x25, #0x30]
L0103  cbz      x8, L0197
L0104  mov      w26, wzr
L0105  ldr      x0, [x8, #0x30]
L0106  cbz      x0, L0197
L0107  ldr      w8, [x0, #0x18]
L0108  cmp      w26, w8
L0109  b.ge     L0185
L0110  ldr      x2, [x20]
L0111  mov      w1, w26
L0112  bl       ext_00039
L0113  ldr      x8, [x29]
L0114  mov      x27, x0
L0115  mov      x0, x8
L0116  bl       ext_00030
L0117  cbz      x27, L0197
L0118  cbz      x0, L0197
L0119  ldrb     w3, [x19, #0xd8]
L0120  ldr      w2, [x27, #0x27c]
L0121  ldr      w1, [x27, #0x278]
L0122  mov      x4, xzr
L0123  bl       PVPConfigMgr::GetWarPartnerPvpHpRatioConfig
L0124  cbz      x0, L0151
L0125  ldr      x8, [x0, #0x28]
L0126  mov      x28, x0
L0127  cbz      x8, L0197
L0128  mov      x24, xzr
L0129  ldr      w9, [x8, #0x18]
L0130  cmp      x24, w9, sxtw
L0131  b.ge     L0151
L0132  cmp      x24, x9
L0133  b.hs     L0198
L0134  add      x9, x8, x24, lsl #2
L0135  ldr      w1, [x9, #0x20]
L0136  cmp      w1, #1
L0137  b.lt     L0148
L0138  ldr      x0, [x27, #0xa0]
L0139  cbz      x0, L0197
L0140  mov      x2, x27
L0141  mov      w3, wzr
L0142  mov      w4, wzr
L0143  mov      w5, wzr
L0144  mov      w6, wzr
L0145  mov      x7, xzr
L0146  bl       BuffManger::AddBuff
L0147  ldr      x8, [x28, #0x28]
L0148  add      x24, x24, #1
L0149  cbnz     x8, L0129
L0150  b        L0197
L0151  ldr      x0, [x27, #0xa0]
L0152  cbz      x0, L0197
L0153  mov      w1, w23
L0154  mov      x2, x27
L0155  mov      w3, wzr
L0156  mov      w4, wzr
L0157  mov      w5, wzr
L0158  mov      w6, wzr
L0159  mov      x7, xzr
L0160  bl       BuffManger::AddBuff
L0161  ldr      x0, [x27, #0xa0]
L0162  cbz      x0, L0197
L0163  mov      w1, w21
L0164  mov      x2, x27
L0165  mov      w3, wzr
L0166  mov      w4, wzr
L0167  mov      w5, wzr
L0168  mov      w6, wzr
L0169  mov      x7, xzr
L0170  bl       BuffManger::AddBuff
L0171  ldr      x0, [x27, #0xa0]
L0172  cbz      x0, L0197
L0173  mov      w1, w22
L0174  mov      x2, x27
L0175  mov      w3, wzr
L0176  mov      w4, wzr
L0177  mov      w5, wzr
L0178  mov      w6, wzr
L0179  mov      x7, xzr
L0180  bl       BuffManger::AddBuff
L0181  ldr      x8, [x25, #0x30]
L0182  add      w26, w26, #1
L0183  cbnz     x8, L0105
L0184  b        L0197
L0185  ldp      w8, w24, [sp]
L0186  add      w24, w24, #1
L0187  cmp      w24, w8
L0188  b.ne     L0088
L0189  ldp      x29, x30, [sp, #0x60]
L0190  ldp      x20, x19, [sp, #0x50]
L0191  ldp      x22, x21, [sp, #0x40]
L0192  ldp      x24, x23, [sp, #0x30]
L0193  ldp      x26, x25, [sp, #0x20]
L0194  ldp      x28, x27, [sp, #0x10]
L0195  add      sp, sp, #0x70
L0196  ret
L0197  bl       ext_00011
L0198  bl       ext_00012

; 97750  PVPLevelLogic::InitHero()
L0000  sub      sp, sp, #0xa0
L0001  stp      x28, x27, [sp, #0x40]
L0002  stp      x26, x25, [sp, #0x50]
L0003  stp      x24, x23, [sp, #0x60]
L0004  stp      x22, x21, [sp, #0x70]
L0005  stp      x20, x19, [sp, #0x80]
L0006  stp      x29, x30, [sp, #0x90]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0x699]
L0009  str      x0, [sp, #0x20]
L0010  tbnz     w8, #0, L0043
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x990]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x9c8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x9d0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00018
L0024  ldr      x0, [x0, #0xbf0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0x9d8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0x9e0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0x9e8]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00001
L0036  ldr      x0, [x0, #0x9f0]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00001
L0039  ldr      x0, [x0, #0x9f8]
L0040  bl       ext_00002
L0041  mov      w8, #1
L0042  strb     w8, [x20, #0x699]
L0043  ldr      x8, [sp, #0x20]
L0044  str      xzr, [sp, #0x38]
L0045  ldr      x8, [x8, #0x10]
L0046  cbz      x8, L0353
L0047  ldr      x0, [x8, #0x38]
L0048  cbz      x0, L0361
L0049  mov      x1, xzr
L0050  bl       PlayerManager::GetPlayerCnt
L0051  cmp      w0, #1
L0052  b.lt     L0353
L0053  ldr      x8, [sp, #0x20]
L0054  ldr      x8, [x8, #0x60]
L0055  cbz      x8, L0361
L0056  str      w0, [sp, #0x1c]
L0057  adrp     x19, ext_00001
L0058  ldr      x19, [x19, #0x990]
L0059  ldrb     w21, [x8, #0x20]
L0060  ldr      x0, [x19]
L0061  bl       ext_00030
L0062  cbz      x0, L0361
L0063  adrp     x20, ext_00001
L0064  ldr      x20, [x20, #0x698]
L0065  mov      w1, #0x12
L0066  mov      w2, w21
L0067  mov      x3, xzr
L0068  bl       PVPConfigMgr::GetPVPParam
L0069  ldr      x8, [x20]
L0070  str      x0, [sp, #0x38]
L0071  ldr      w9, [x8, #0xe0]
L0072  cbnz     w9, L0075
L0073  mov      x0, x8
L0074  bl       ext_00016
L0075  add      x0, sp, #0x38
L0076  mov      x1, xzr
L0077  bl       FP::AsInt
L0078  ldr      x8, [x19]
L0079  str      w0, [sp, #0x18]
L0080  mov      x0, x8
L0081  bl       ext_00030
L0082  ldr      w20, [sp, #0x1c]
L0083  cbz      x0, L0361
L0084  mov      w1, #0x13
L0085  mov      w2, w21
L0086  mov      x3, xzr
L0087  bl       PVPConfigMgr::GetPVPParam
L0088  str      x0, [sp, #0x38]
L0089  add      x0, sp, #0x38
L0090  mov      x1, xzr
L0091  bl       FP::AsInt
L0092  ldr      x8, [x19]
L0093  str      w0, [sp, #0x14]
L0094  mov      x0, x8
L0095  bl       ext_00030
L0096  cbz      x0, L0361
L0097  adrp     x22, ext_00001
L0098  adrp     x23, ext_00001
L0099  ldr      x22, [x22, #0x9e0]
L0100  ldr      x23, [x23, #0x9c8]
L0101  mov      w1, #0x19
L0102  mov      w2, w21
L0103  mov      x3, xzr
L0104  bl       PVPConfigMgr::GetPVPParam
L0105  str      x0, [sp, #0x38]
L0106  add      x0, sp, #0x38
L0107  mov      x1, xzr
L0108  bl       FP::AsInt
L0109  mov      w24, wzr
L0110  str      w0, [sp, #0x10]
L0111  ldr      x8, [sp, #0x20]
L0112  ldr      x8, [x8, #0x10]
L0113  cbz      x8, L0361
L0114  ldr      x0, [x8, #0x38]
L0115  cbz      x0, L0361
L0116  mov      w1, w24
L0117  mov      x2, xzr
L0118  bl       PlayerManager::GetPlayerByIdx
L0119  cbz      x0, L0361
L0120  ldr      x8, [x0, #0x28]
L0121  mov      x25, x0
L0122  cbz      x8, L0361
L0123  ldr      x9, [x25, #0xd8]
L0124  cbz      x9, L0361
L0125  ldr      x0, [x19]
L0126  ldr      x26, [x8, #0x28]
L0127  ldr      w21, [x9, #0x18]
L0128  bl       ext_00030
L0129  cbz      x0, L0361
L0130  mov      w1, w21
L0131  mov      x2, xzr
L0132  bl       PVPConfigMgr::GetPvpBattleHeroLevelConfigByPlayerLv
L0133  cbz      x0, L0283
L0134  cbz      x26, L0361
L0135  ldr      w8, [x26, #0x18]
L0136  cmp      w8, #1
L0137  b.lt     L0279
L0138  mov      x27, x0
L0139  mov      w28, wzr
L0140  ldr      x2, [x22]
L0141  ldr      x21, [x25, #0x28]
L0142  mov      x0, x26
L0143  mov      w1, w28
L0144  bl       ext_00039
L0145  cbz      x0, L0361
L0146  ldr      x2, [x22]
L0147  ldr      w29, [x0, #0x14]
L0148  mov      x0, x26
L0149  mov      w1, w28
L0150  bl       ext_00039
L0151  cbz      x0, L0361
L0152  cbz      x21, L0361
L0153  ldr      w3, [x25, #0x24]
L0154  ldr      w2, [x0, #0x20]
L0155  mov      w6, #-1
L0156  mov      x0, x21
L0157  mov      w1, w29
L0158  mov      w4, wzr
L0159  mov      w5, wzr
L0160  mov      x7, xzr
L0161  str      xzr, [sp]
L0162  bl       BattleHeroMgr::CreateHero
L0163  cbz      x0, L0275
L0164  ldrb     w8, [x0, #0x1a0]
L0165  mov      x29, x0
L0166  cbnz     w8, L0275
L0167  ldr      x9, [x29]
L0168  ldr      x8, [x23]
L0169  ldrb     w11, [x9, #0x130]
L0170  ldrb     w10, [x8, #0x130]
L0171  cmp      w11, w10
L0172  b.lo     L0275
L0173  ldr      x9, [x9, #0xc8]
L0174  add      x9, x9, x10, lsl #3
L0175  ldur     x9, [x9, #-8]
L0176  cmp      x9, x8
L0177  b.ne     L0275
L0178  ldrb     w8, [x29, #0x1a0]
L0179  cbnz     w8, L0275
L0180  ldr      w8, [x27, #0x14]
L0181  cmp      w8, #1
L0182  b.lt     L0198
L0183  mov      w20, wzr
L0184  ldr      x8, [x29]
L0185  mov      x0, x29
L0186  ldr      x9, [x8, #0x3b8]
L0187  ldr      x1, [x8, #0x3c0]
L0188  blr      x9
L0189  tbnz     w0, #0, L0198
L0190  mov      x0, x29
L0191  mov      w1, wzr
L0192  mov      x2, xzr
L0193  bl       HeroEntity::Upgrade
L0194  ldr      w8, [x27, #0x14]
L0195  add      w20, w20, #1
L0196  cmp      w20, w8
L0197  b.lt     L0184
L0198  ldr      x8, [x29]
L0199  ldr      x21, [x25, #0x28]
L0200  mov      x0, x29
L0201  ldp      x9, x1, [x8, #0x1a8]
L0202  blr      x9
L0203  cbz      x21, L0361
L0204  ldr      w2, [x29, #0x29c]
L0205  mov      w1, w0
L0206  mov      x0, x21
L0207  mov      x3, xzr
L0208  bl       BattleHeroMgr::UpgradeRunData
L0209  ldr      x0, [x19]
L0210  bl       ext_00030
L0211  cbz      x0, L0361
L0212  ldr      x8, [sp, #0x20]
L0213  ldr      w1, [x29, #0x28c]
L0214  mov      x3, xzr
L0215  ldrb     w2, [x8, #0xd8]
L0216  bl       PVPConfigMgr::GetPvpHpRatioConfig
L0217  cbz      x0, L0244
L0218  ldr      x8, [x0, #0x20]
L0219  mov      x21, x0
L0220  cbz      x8, L0361
L0221  mov      x20, xzr
L0222  ldr      w9, [x8, #0x18]
L0223  cmp      x20, w9, sxtw
L0224  b.ge     L0244
L0225  cmp      x20, x9
L0226  b.hs     L0362
L0227  add      x9, x8, x20, lsl #2
L0228  ldr      w1, [x9, #0x20]
L0229  cmp      w1, #1
L0230  b.lt     L0241
L0231  ldr      x0, [x29, #0xa0]
L0232  cbz      x0, L0361
L0233  mov      x2, x29
L0234  mov      w3, wzr
L0235  mov      w4, wzr
L0236  mov      w5, wzr
L0237  mov      w6, wzr
L0238  mov      x7, xzr
L0239  bl       BuffManger::AddBuff
L0240  ldr      x8, [x21, #0x20]
L0241  add      x20, x20, #1
L0242  cbnz     x8, L0222
L0243  b        L0361
L0244  ldr      x0, [x29, #0xa0]
L0245  cbz      x0, L0361
L0246  ldr      w1, [sp, #0x10]
L0247  mov      x2, x29
L0248  mov      w3, wzr
L0249  mov      w4, wzr
L0250  mov      w5, wzr
L0251  mov      w6, wzr
L0252  mov      x7, xzr
L0253  bl       BuffManger::AddBuff
L0254  ldr      x0, [x29, #0xa0]
L0255  ldr      w20, [sp, #0x1c]
L0256  cbz      x0, L0361
L0257  ldr      w1, [sp, #0x18]
L0258  mov      x2, x29
L0259  mov      w3, wzr
L0260  mov      w4, wzr
L0261  mov      w5, wzr
L0262  mov      w6, wzr
L0263  mov      x7, xzr
L0264  bl       BuffManger::AddBuff
L0265  ldr      x0, [x29, #0xa0]
L0266  cbz      x0, L0361
L0267  ldr      w1, [sp, #0x14]
L0268  mov      x2, x29
L0269  mov      w3, wzr
L0270  mov      w4, wzr
L0271  mov      w5, wzr
L0272  mov      w6, wzr
L0273  mov      x7, xzr
L0274  bl       BuffManger::AddBuff
L0275  ldr      w8, [x26, #0x18]
L0276  add      w28, w28, #1
L0277  cmp      w28, w8
L0278  b.lt     L0140
L0279  add      w24, w24, #1
L0280  cmp      w24, w20
L0281  b.ne     L0111
L0282  b        L0353
L0283  adrp     x9, ext_00001
L0284  ldr      x8, [x25, #0x18]
L0285  ldr      x9, [x9, #0x9e8]
L0286  add      x1, sp, #0x30
L0287  str      x8, [sp, #0x30]
L0288  ldr      x0, [x9]
L0289  bl       ext_00040
L0290  adrp     x8, ext_00001
L0291  ldr      x8, [x8, #0x9f8]
L0292  mov      x1, x0
L0293  mov      x2, xzr
L0294  ldr      x8, [x8]
L0295  mov      x0, x8
L0296  bl       ext_00041
L0297  adrp     x8, ext_00018
L0298  ldr      x8, [x8, #0xbf0]
L0299  mov      x19, x0
L0300  add      x1, sp, #0x2c
L0301  str      w21, [sp, #0x2c]
L0302  ldr      x0, [x8]
L0303  bl       ext_00040
L0304  adrp     x8, ext_00001
L0305  ldr      x8, [x8, #0x9f0]
L0306  mov      x1, x0
L0307  mov      x2, xzr
L0308  ldr      x8, [x8]
L0309  mov      x0, x8
L0310  bl       ext_00041
L0311  adrp     x21, ext_00000
L0312  ldrb     w8, [x21, #0x6ec]
L0313  mov      x20, x0
L0314  cbnz     w8, L0320
L0315  adrp     x0, ext_00001
L0316  ldr      x0, [x0, #0xa00]
L0317  bl       ext_00002
L0318  mov      w8, #1
L0319  strb     w8, [x21, #0x6ec]
L0320  adrp     x8, ext_00001
L0321  ldr      x8, [x8, #0xa00]
L0322  ldr      x8, [x8]
L0323  ldr      x8, [x8, #0xb8]
L0324  ldr      x21, [x8]
L0325  cbz      x21, L0361
L0326  ldr      x8, [x21]
L0327  adrp     x10, ext_00001
L0328  ldrh     w9, [x8, #0x12e]
L0329  ldr      x10, [x10, #0x9d0]
L0330  ldr      x1, [x10]
L0331  cbz      x9, L0340
L0332  ldr      x10, [x8, #0xb0]
L0333  add      x10, x10, #8
L0334  ldur     x11, [x10, #-8]
L0335  cmp      x11, x1
L0336  b.eq     L0344
L0337  subs     x9, x9, #1
L0338  add      x10, x10, #0x10
L0339  b.ne     L0334
L0340  mov      w2, #5
L0341  mov      x0, x21
L0342  bl       ext_00042
L0343  b        L0348
L0344  ldr      w9, [x10]
L0345  add      w9, w9, #5
L0346  add      x8, x8, w9, sxtw #4
L0347  add      x0, x8, #0x138
L0348  ldp      x8, x3, [x0]
L0349  mov      x0, x21
L0350  mov      x1, x19
L0351  mov      x2, x20
L0352  blr      x8
L0353  ldp      x29, x30, [sp, #0x90]
L0354  ldp      x20, x19, [sp, #0x80]
L0355  ldp      x22, x21, [sp, #0x70]
L0356  ldp      x24, x23, [sp, #0x60]
L0357  ldp      x26, x25, [sp, #0x50]
L0358  ldp      x28, x27, [sp, #0x40]
L0359  add      sp, sp, #0xa0
L0360  ret
L0361  bl       ext_00011
L0362  bl       ext_00012

; 97751  PVPLevelLogic::LoadVirtualPlayer(playerCreateParams)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0009
L0003  ldr      x0, [x8, #0x38]
L0004  cbz      x0, L0009
L0005  mov      w2, #2
L0006  mov      x3, xzr
L0007  ldr      x30, [sp], #0x10
L0008  b        PlayerManager::CreateBattlePlayer
L0009  bl       ext_00011

; 97752  PVPLevelLogic::SetHpRatioIndex(startParam)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x69a]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa90]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x9d8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa98]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xaa0]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0x69a]
L0025  str      xzr, [sp, #8]
L0026  cbz      x20, L0093
L0027  ldr      x0, [x20, #0x90]
L0028  cbz      x0, L0093
L0029  ldr      w8, [x0, #0x18]
L0030  adrp     x22, ext_00001
L0031  ldr      x22, [x22, #0xa98]
L0032  cmp      w8, #1
L0033  b.lt     L0042
L0034  ldr      x2, [x22]
L0035  mov      w1, wzr
L0036  bl       ext_00039
L0037  cbz      x0, L0093
L0038  ldr      x8, [x0, #0x30]
L0039  cbz      x8, L0093
L0040  ldr      w21, [x8, #0x18]
L0041  b        L0043
L0042  mov      w21, wzr
L0043  ldr      x0, [x20, #0x98]
L0044  cbz      x0, L0093
L0045  ldr      w8, [x0, #0x18]
L0046  cmp      w8, #1
L0047  b.lt     L0056
L0048  ldr      x2, [x22]
L0049  mov      w1, wzr
L0050  bl       ext_00039
L0051  cbz      x0, L0093
L0052  ldr      x8, [x0, #0x30]
L0053  cbz      x8, L0093
L0054  ldr      w20, [x8, #0x18]
L0055  b        L0057
L0056  mov      w20, wzr
L0057  adrp     x8, ext_00001
L0058  ldr      x8, [x8, #0x698]
L0059  adrp     x22, ext_00001
L0060  ldr      x0, [x8]
L0061  ldr      w8, [x0, #0xe0]
L0062  ldr      x22, [x22, #0xaa0]
L0063  cbnz     w8, L0065
L0064  bl       ext_00016
L0065  mov      w0, w21
L0066  mov      x1, xzr
L0067  bl       FP::op_Implicit
L0068  mov      x21, x0
L0069  mov      w0, w20
L0070  mov      x1, xzr
L0071  bl       FP::op_Implicit
L0072  ldr      x8, [x22]
L0073  mov      x20, x0
L0074  ldr      w9, [x8, #0xe0]
L0075  cbnz     w9, L0078
L0076  mov      x0, x8
L0077  bl       ext_00016
L0078  mov      x0, x21
L0079  mov      x1, x20
L0080  mov      x2, xzr
L0081  bl       TSMath::Min
L0082  str      x0, [sp, #8]
L0083  ldr      x19, [x19, #0xa0]
L0084  add      x0, sp, #8
L0085  mov      x1, xzr
L0086  bl       FP::AsInt
L0087  cbz      x19, L0093
L0088  str      w0, [x19, #0x44]
L0089  ldp      x19, x30, [sp, #0x20]
L0090  ldp      x21, x20, [sp, #0x10]
L0091  ldr      x22, [sp], #0x30
L0092  ret
L0093  bl       ext_00011
