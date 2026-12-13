; 101102  BattleDoorMgr::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x10]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        BattlePlayer::get_Context
L0006  bl       ext_00011

; 101103  BattleDoorMgr::get_CurDoorEntity()
L0000  ldr      x0, [x0, #0x20]
L0001  ret

; 101104  BattleDoorMgr::get_DoorData()
L0000  ldr      x0, [x0, #0x28]
L0001  ret

; 101105  BattleDoorMgr::.ctor(ownPlayer)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00191
L0005  adrp     x21, ext_00191
L0006  ldrb     w8, [x22, #0x8bb]
L0007  ldr      x23, [x23, #0xc20]
L0008  ldr      x21, [x21, #0xc28]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xc28]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xc20]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0x8bb]
L0020  ldr      x0, [x23]
L0021  bl       ext_00004
L0022  ldr      x1, [x21]
L0023  mov      x21, x0
L0024  bl       ext_00027
L0025  mov      x0, x20
L0026  mov      x1, xzr
L0027  str      x21, [x20, #0x40]
L0028  bl       ext_00015
L0029  str      x19, [x20, #0x10]
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  ldp      x23, x22, [sp], #0x30
L0033  ret

; 101106  BattleDoorMgr::Init(createParam)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8bc]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x980]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xc30]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xc38]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xc40]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0x8bc]
L0022  ldr      x0, [x19, #0x10]
L0023  cbz      x0, L0113
L0024  ldr      w8, [x0, #0x24]
L0025  str      w8, [x19, #0x18]
L0026  cbz      x20, L0113
L0027  ldr      x8, [x20, #0x120]
L0028  mov      x1, xzr
L0029  str      x8, [x19, #0x28]
L0030  bl       BattlePlayer::get_Context
L0031  cbz      x0, L0113
L0032  adrp     x23, ext_00001
L0033  ldr      x23, [x23, #0x980]
L0034  ldr      x21, [x0, #0x40]
L0035  adrp     x22, ext_00191
L0036  ldr      x0, [x23]
L0037  ldr      x22, [x22, #0xc30]
L0038  bl       ext_00004
L0039  ldr      x2, [x22]
L0040  mov      x1, x19
L0041  mov      x3, xzr
L0042  mov      x22, x0
L0043  bl       ext_00028
L0044  cbz      x21, L0113
L0045  mov      x0, x21
L0046  mov      x1, x22
L0047  mov      x2, xzr
L0048  bl       ActorEntityMgr::add_OnActorCreate
L0049  ldr      x0, [x19, #0x10]
L0050  cbz      x0, L0113
L0051  mov      x1, xzr
L0052  bl       BattlePlayer::get_Context
L0053  cbz      x0, L0113
L0054  ldr      x21, [x0, #0x40]
L0055  ldr      x0, [x23]
L0056  adrp     x22, ext_00191
L0057  ldr      x22, [x22, #0xc40]
L0058  bl       ext_00004
L0059  ldr      x2, [x22]
L0060  mov      x1, x19
L0061  mov      x3, xzr
L0062  mov      x22, x0
L0063  bl       ext_00028
L0064  cbz      x21, L0113
L0065  mov      x0, x21
L0066  mov      x1, x22
L0067  mov      x2, xzr
L0068  bl       ActorEntityMgr::add_OnActorDieAction
L0069  ldr      x0, [x19, #0x10]
L0070  cbz      x0, L0113
L0071  mov      x1, xzr
L0072  bl       BattlePlayer::get_Context
L0073  cbz      x0, L0113
L0074  ldr      x21, [x0, #0x40]
L0075  ldr      x0, [x23]
L0076  adrp     x22, ext_00191
L0077  ldr      x22, [x22, #0xc38]
L0078  bl       ext_00004
L0079  ldr      x2, [x22]
L0080  mov      x1, x19
L0081  mov      x3, xzr
L0082  mov      x22, x0
L0083  bl       ext_00028
L0084  cbz      x21, L0113
L0085  mov      x0, x21
L0086  mov      x1, x22
L0087  mov      x2, xzr
L0088  bl       ActorEntityMgr::add_OnActorDestroy
L0089  ldr      x8, [x20, #0x128]
L0090  cbz      x8, L0113
L0091  ldr      w1, [x8, #0x10]
L0092  cbz      w1, L0108
L0093  ldp      x2, x3, [x8, #0x38]
L0094  mov      x0, x19
L0095  bl       BattleDoorMgr::RecordHp
L0096  ldr      x8, [x20, #0x128]
L0097  cbz      x8, L0113
L0098  ldr      w1, [x8, #0x10]
L0099  ldp      x2, x3, [x8, #0x18]
L0100  mov      x0, x19
L0101  bl       BattleDoorMgr::RecordDamageTaken
L0102  ldr      x8, [x20, #0x128]
L0103  cbz      x8, L0113
L0104  ldr      w1, [x8, #0x10]
L0105  ldp      x2, x3, [x8, #0x28]
L0106  mov      x0, x19
L0107  bl       BattleDoorMgr::RecordDealDamage
L0108  ldp      x19, x30, [sp, #0x20]
L0109  ldp      x21, x20, [sp, #0x10]
L0110  mov      w0, #1
L0111  ldp      x23, x22, [sp], #0x30
L0112  ret
L0113  bl       ext_00011

; 101107  BattleDoorMgr::Destroy()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x8bd]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x980]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xc30]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xc38]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xc40]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x8bd]
L0021  ldr      x0, [x19, #0x10]
L0022  cbz      x0, L0100
L0023  mov      x1, xzr
L0024  bl       BattlePlayer::get_Context
L0025  cbz      x0, L0100
L0026  adrp     x22, ext_00001
L0027  ldr      x22, [x22, #0x980]
L0028  ldr      x20, [x0, #0x40]
L0029  adrp     x21, ext_00191
L0030  ldr      x0, [x22]
L0031  ldr      x21, [x21, #0xc30]
L0032  bl       ext_00004
L0033  ldr      x2, [x21]
L0034  mov      x1, x19
L0035  mov      x3, xzr
L0036  mov      x21, x0
L0037  bl       ext_00028
L0038  cbz      x20, L0100
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  mov      x2, xzr
L0042  bl       ActorEntityMgr::remove_OnActorCreate
L0043  ldr      x0, [x19, #0x10]
L0044  cbz      x0, L0100
L0045  mov      x1, xzr
L0046  bl       BattlePlayer::get_Context
L0047  cbz      x0, L0100
L0048  ldr      x20, [x0, #0x40]
L0049  ldr      x0, [x22]
L0050  adrp     x21, ext_00191
L0051  ldr      x21, [x21, #0xc40]
L0052  bl       ext_00004
L0053  ldr      x2, [x21]
L0054  mov      x1, x19
L0055  mov      x3, xzr
L0056  mov      x21, x0
L0057  bl       ext_00028
L0058  cbz      x20, L0100
L0059  mov      x0, x20
L0060  mov      x1, x21
L0061  mov      x2, xzr
L0062  bl       ActorEntityMgr::remove_OnActorDieAction
L0063  ldr      x0, [x19, #0x10]
L0064  cbz      x0, L0100
L0065  mov      x1, xzr
L0066  bl       BattlePlayer::get_Context
L0067  cbz      x0, L0100
L0068  ldr      x20, [x0, #0x40]
L0069  ldr      x0, [x22]
L0070  adrp     x21, ext_00191
L0071  ldr      x21, [x21, #0xc38]
L0072  bl       ext_00004
L0073  ldr      x2, [x21]
L0074  mov      x1, x19
L0075  mov      x3, xzr
L0076  mov      x21, x0
L0077  bl       ext_00028
L0078  cbz      x20, L0100
L0079  mov      x0, x20
L0080  mov      x1, x21
L0081  mov      x2, xzr
L0082  bl       ActorEntityMgr::remove_OnActorDestroy
L0083  ldr      x0, [x19, #0x10]
L0084  cbz      x0, L0100
L0085  mov      x1, xzr
L0086  bl       BattlePlayer::get_Context
L0087  cbz      x0, L0100
L0088  ldr      x0, [x0, #0x58]
L0089  cbz      x0, L0100
L0090  add      x1, x19, #0x30
L0091  mov      x2, xzr
L0092  bl       FTimerMgr::DestroyTimer
L0093  str      xzr, [x19, #0x20]
L0094  str      xzr, [x19, #0x10]
L0095  strb     wzr, [x19, #0x38]
L0096  ldp      x19, x30, [sp, #0x20]
L0097  ldp      x21, x20, [sp, #0x10]
L0098  ldr      x22, [sp], #0x30
L0099  ret
L0100  bl       ext_00011

; 101108  BattleDoorMgr::OnActorCreate(entity)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x8be]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xef8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x8be]
L0012  cbz      x20, L0052
L0013  ldr      x8, [x20]
L0014  mov      x0, x20
L0015  ldp      x9, x1, [x8, #0x1e8]
L0016  blr      x9
L0017  cmp      w0, #6
L0018  b.ne     L0049
L0019  adrp     x8, ext_00001
L0020  ldr      x8, [x8, #0xef8]
L0021  ldr      x9, [x20]
L0022  ldr      x8, [x8]
L0023  ldrb     w11, [x9, #0x130]
L0024  ldrb     w10, [x8, #0x130]
L0025  cmp      w11, w10
L0026  b.hs     L0029
L0027  mov      x20, xzr
L0028  b        L0034
L0029  ldr      x9, [x9, #0xc8]
L0030  add      x9, x9, x10, lsl #3
L0031  ldur     x9, [x9, #-8]
L0032  cmp      x9, x8
L0033  csel     x20, x20, xzr, eq
L0034  mov      x0, x20
L0035  mov      x1, xzr
L0036  mov      x2, xzr
L0037  bl       ActorEntity::op_Equality
L0038  tbnz     w0, #0, L0049
L0039  cbz      x20, L0052
L0040  ldr      x8, [x20, #0x90]
L0041  cbz      x8, L0052
L0042  ldr      x9, [x19, #0x10]
L0043  cbz      x9, L0052
L0044  ldr      x8, [x8, #0x18]
L0045  ldr      x9, [x9, #0x18]
L0046  cmp      x8, x9
L0047  b.ne     L0049
L0048  str      x20, [x19, #0x20]
L0049  ldp      x19, x30, [sp, #0x10]
L0050  ldp      x21, x20, [sp], #0x20
L0051  ret
L0052  bl       ext_00011

; 101109  BattleDoorMgr::OnActorDied(entity)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x8bf]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xef8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x8bf]
L0011  cbz      x19, L0041
L0012  ldr      x8, [x19]
L0013  mov      x0, x19
L0014  ldp      x9, x1, [x8, #0x1e8]
L0015  blr      x9
L0016  cmp      w0, #6
L0017  b.ne     L0028
L0018  adrp     x8, ext_00001
L0019  ldr      x8, [x8, #0xef8]
L0020  ldr      x9, [x19]
L0021  ldr      x8, [x8]
L0022  ldrb     w11, [x9, #0x130]
L0023  ldrb     w10, [x8, #0x130]
L0024  cmp      w11, w10
L0025  b.hs     L0031
L0026  mov      x0, xzr
L0027  b        L0036
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldr      x20, [sp], #0x20
L0030  ret
L0031  ldr      x9, [x9, #0xc8]
L0032  add      x9, x9, x10, lsl #3
L0033  ldur     x9, [x9, #-8]
L0034  cmp      x9, x8
L0035  csel     x0, x19, xzr, eq
L0036  ldp      x19, x30, [sp, #0x10]
L0037  mov      x1, xzr
L0038  mov      x2, xzr
L0039  ldr      x20, [sp], #0x20
L0040  b        ActorEntity::op_Equality
L0041  bl       ext_00011

; 101110  BattleDoorMgr::OnActorDestroy(entity)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x8c0]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xef8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x8c0]
L0012  cbz      x20, L0042
L0013  ldr      x8, [x20]
L0014  mov      x0, x20
L0015  ldp      x9, x1, [x8, #0x1e8]
L0016  blr      x9
L0017  cmp      w0, #6
L0018  b.ne     L0039
L0019  adrp     x8, ext_00001
L0020  ldr      x8, [x8, #0xef8]
L0021  ldr      x9, [x20]
L0022  ldr      x8, [x8]
L0023  ldrb     w11, [x9, #0x130]
L0024  ldrb     w10, [x8, #0x130]
L0025  cmp      w11, w10
L0026  b.hs     L0029
L0027  mov      x0, xzr
L0028  b        L0034
L0029  ldr      x9, [x9, #0xc8]
L0030  add      x9, x9, x10, lsl #3
L0031  ldur     x9, [x9, #-8]
L0032  cmp      x9, x8
L0033  csel     x0, x20, xzr, eq
L0034  mov      x1, xzr
L0035  mov      x2, xzr
L0036  bl       ActorEntity::op_Equality
L0037  tbnz     w0, #0, L0039
L0038  str      xzr, [x19, #0x20]
L0039  ldp      x19, x30, [sp, #0x10]
L0040  ldp      x21, x20, [sp], #0x20
L0041  ret
L0042  bl       ext_00011

; 101111  BattleDoorMgr::DelayCreateDoor(doorData)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00191
L0005  ldrb     w8, [x20, #0x8c1]
L0006  ldr      x22, [x22, #0xc60]
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x9b8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xc68]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xc60]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00018
L0023  ldr      x0, [x0, #0xc70]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0x8c1]
L0027  ldr      x0, [x22]
L0028  bl       ext_00004
L0029  mov      x1, xzr
L0030  mov      x20, x0
L0031  bl       ext_00015
L0032  cbz      x20, L0094
L0033  stp      x19, x21, [x20, #0x10]
L0034  ldr      x0, [x19, #0x20]
L0035  mov      x1, xzr
L0036  mov      x2, xzr
L0037  bl       ActorEntity::op_Inequality
L0038  tbnz     w0, #0, L0090
L0039  ldrb     w8, [x19, #0x38]
L0040  cbnz     w8, L0090
L0041  adrp     x8, ext_00001
L0042  ldr      x8, [x8, #0x9b8]
L0043  mov      w9, #1
L0044  strb     w9, [x19, #0x38]
L0045  ldr      x0, [x8]
L0046  bl       ext_00030
L0047  cbz      x0, L0094
L0048  mov      w1, #0x236
L0049  bl       ParamConfigMgr::GetFloatParam
L0050  ldr      x8, [x19, #0x10]
L0051  cbz      x8, L0094
L0052  mov      x21, x0
L0053  mov      x0, x8
L0054  mov      x1, xzr
L0055  bl       BattlePlayer::get_Context
L0056  cbz      x0, L0094
L0057  ldr      x0, [x0, #0x58]
L0058  cbz      x0, L0094
L0059  add      x22, x19, #0x30
L0060  mov      x1, x22
L0061  mov      x2, xzr
L0062  bl       FTimerMgr::DestroyTimer
L0063  ldr      x0, [x19, #0x10]
L0064  cbz      x0, L0094
L0065  mov      x1, xzr
L0066  bl       BattlePlayer::get_Context
L0067  cbz      x0, L0094
L0068  adrp     x8, ext_00023
L0069  ldr      x8, [x8, #0xb28]
L0070  ldr      x19, [x0, #0x58]
L0071  adrp     x23, ext_00191
L0072  ldr      x0, [x8]
L0073  ldr      x23, [x23, #0xc68]
L0074  bl       ext_00004
L0075  ldr      x2, [x23]
L0076  mov      x1, x20
L0077  mov      x3, xzr
L0078  mov      x23, x0
L0079  bl       ext_00024
L0080  cbz      x19, L0094
L0081  adrp     x8, ext_00018
L0082  ldr      x8, [x8, #0xc70]
L0083  mov      x0, x19
L0084  mov      x2, x21
L0085  mov      x3, x23
L0086  ldr      x1, [x8]
L0087  mov      x4, xzr
L0088  bl       FTimerMgr::CreateOnceTimer
L0089  str      x0, [x22]
L0090  ldp      x19, x30, [sp, #0x20]
L0091  ldp      x21, x20, [sp, #0x10]
L0092  ldp      x23, x22, [sp], #0x30
L0093  ret
L0094  bl       ext_00011

; 101112  BattleDoorMgr::CreateDoor(doorData)
L0000  sub      sp, sp, #0xc0
L0001  stp      x21, x20, [sp, #0xa0]
L0002  stp      x19, x30, [sp, #0xb0]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8c2]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00018
L0009  ldr      x0, [x0, #0xb50]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xc70]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x688]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xc78]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0x8c2]
L0025  stp      xzr, xzr, [sp, #0x88]
L0026  str      xzr, [sp, #0x80]
L0027  cbz      x20, L0160
L0028  ldr      x0, [x19, #0x20]
L0029  mov      x1, xzr
L0030  mov      x2, xzr
L0031  bl       ActorEntity::op_Inequality
L0032  mov      w8, w0
L0033  mov      x0, xzr
L0034  tbnz     w8, #0, L0161
L0035  adrp     x8, ext_00191
L0036  ldr      x8, [x8, #0xc70]
L0037  ldr      x0, [x8]
L0038  bl       ext_00030
L0039  cbz      x0, L0165
L0040  ldr      w1, [x20, #0x10]
L0041  bl       FenceConfigMgr::GetFenceBasicConfig
L0042  cbz      x0, L0161
L0043  ldr      x0, [x19, #0x10]
L0044  cbz      x0, L0165
L0045  mov      x1, xzr
L0046  bl       BattlePlayer::get_Context
L0047  cbz      x0, L0165
L0048  ldr      x8, [x0, #0x78]
L0049  cbz      x8, L0165
L0050  ldr      x0, [x8, #0x50]
L0051  cbz      x0, L0125
L0052  add      x8, sp, #0x60
L0053  mov      x1, xzr
L0054  bl       MapInfo::GetDoorBornPos
L0055  ldr      q0, [sp, #0x60]
L0056  ldr      x8, [sp, #0x70]
L0057  str      q0, [sp, #0x80]
L0058  str      x8, [sp, #0x90]
L0059  ldr      x1, [x19, #0x10]
L0060  cbz      x1, L0165
L0061  ldr      w2, [x1, #0x24]
L0062  adrp     x21, ext_00001
L0063  ldr      x21, [x21, #0x688]
L0064  mov      x0, x20
L0065  mov      x3, xzr
L0066  bl       ActorEntityCreateData::CreateDoorCreateData
L0067  ldr      x9, [sp, #0x90]
L0068  ldr      q0, [sp, #0x80]
L0069  ldr      x8, [x21]
L0070  mov      x20, x0
L0071  str      x9, [sp, #0x70]
L0072  str      q0, [sp, #0x60]
L0073  ldr      w9, [x8, #0xe0]
L0074  cbnz     w9, L0078
L0075  mov      x0, x8
L0076  bl       ext_00016
L0077  ldr      x8, [x21]
L0078  ldr      x8, [x8, #0xb8]
L0079  ldr      x9, [x8, #0xd8]
L0080  ldur     q0, [x8, #0xc8]
L0081  str      x9, [sp, #0x50]
L0082  str      q0, [sp, #0x40]
L0083  cbz      x20, L0165
L0084  ldr      q0, [sp, #0x60]
L0085  ldr      x8, [sp, #0x70]
L0086  ldr      q1, [sp, #0x40]
L0087  ldr      x9, [sp, #0x50]
L0088  add      x1, sp, #0x20
L0089  mov      x2, sp
L0090  mov      x0, x20
L0091  mov      x3, xzr
L0092  str      q0, [sp, #0x20]
L0093  str      x8, [sp, #0x30]
L0094  str      q1, [sp]
L0095  str      x9, [sp, #0x10]
L0096  bl       ActorEntityCreateData::SetBornPos
L0097  ldr      x0, [x19, #0x10]
L0098  cbz      x0, L0165
L0099  mov      x1, xzr
L0100  bl       BattlePlayer::get_Context
L0101  cbz      x0, L0165
L0102  ldr      x0, [x0, #0x40]
L0103  cbz      x0, L0165
L0104  mov      x1, x20
L0105  mov      x2, xzr
L0106  bl       ActorEntityMgr::CreateActorEntity
L0107  mov      x1, xzr
L0108  mov      x2, xzr
L0109  mov      x19, x0
L0110  bl       ActorEntity::op_Inequality
L0111  mov      w8, w0
L0112  mov      x0, xzr
L0113  tbz      w8, #0, L0161
L0114  mov      w1, #0xb
L0115  mov      x0, x19
L0116  mov      x2, xzr
L0117  mov      x3, xzr
L0118  bl       ActorEntityEventHelper::SendStateEvent
L0119  cbz      x19, L0165
L0120  ldr      x0, [x19, #0x28]
L0121  cbz      x0, L0165
L0122  bl       EntityVisualEventCache::Flush
L0123  mov      x0, x19
L0124  b        L0161
L0125  adrp     x8, ext_00018
L0126  ldr      x8, [x8, #0xb50]
L0127  ldr      x19, [x8]
L0128  ldr      x8, [x19, #0x38]
L0129  cbnz     x8, L0133
L0130  mov      x0, x19
L0131  bl       ext_00068
L0132  ldr      x8, [x19, #0x38]
L0133  ldr      x0, [x8, #0x10]
L0134  ldrb     w8, [x0, #0x135]
L0135  tbnz     w8, #0, L0137
L0136  bl       ext_00069
L0137  ldr      w8, [x0, #0xe0]
L0138  cbnz     w8, L0140
L0139  bl       ext_00016
L0140  ldr      x8, [x19, #0x38]
L0141  adrp     x19, ext_00023
L0142  ldr      x0, [x8, #0x10]
L0143  ldrb     w8, [x0, #0x135]
L0144  ldr      x19, [x19, #0x498]
L0145  tbnz     w8, #0, L0147
L0146  bl       ext_00069
L0147  ldr      x8, [x19]
L0148  ldr      x9, [x0, #0xb8]
L0149  adrp     x20, ext_00191
L0150  ldr      w10, [x8, #0xe0]
L0151  ldr      x19, [x9]
L0152  ldr      x20, [x20, #0xc78]
L0153  cbnz     w10, L0156
L0154  mov      x0, x8
L0155  bl       ext_00016
L0156  ldr      x0, [x20]
L0157  mov      x1, x19
L0158  mov      x2, xzr
L0159  bl       ext_00262
L0160  mov      x0, xzr
L0161  ldp      x19, x30, [sp, #0xb0]
L0162  ldp      x21, x20, [sp, #0xa0]
L0163  add      sp, sp, #0xc0
L0164  ret
L0165  bl       ext_00011

; 101113  BattleDoorMgr::GetDoorRunData(actorConfigId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8c3]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xc58]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8c3]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x40]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_00191
L0017  ldr      x8, [x8, #0xc58]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_00032
L0022  ldr      x8, [sp, #8]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     x0, x8, xzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_00011

; 101114  BattleDoorMgr::RecordHp(actorConfigId, hp)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x8c4]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xc48]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xc50]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xc58]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0x8c4]
L0022  str      xzr, [sp, #8]
L0023  ldr      x0, [x22, #0x40]
L0024  cbz      x0, L0058
L0025  adrp     x8, ext_00191
L0026  ldr      x8, [x8, #0xc58]
L0027  add      x2, sp, #8
L0028  mov      w1, w21
L0029  ldr      x3, [x8]
L0030  bl       ext_00032
L0031  tbnz     w0, #0, L0050
L0032  adrp     x8, ext_00191
L0033  ldr      x8, [x8, #0xc48]
L0034  ldr      x0, [x8]
L0035  bl       ext_00004
L0036  mov      x1, xzr
L0037  mov      x23, x0
L0038  bl       BattleDoorRunData::.ctor
L0039  str      x23, [sp, #8]
L0040  cbz      x23, L0058
L0041  str      w21, [x23, #0x10]
L0042  ldr      x0, [x22, #0x40]
L0043  cbz      x0, L0058
L0044  adrp     x8, ext_00191
L0045  ldr      x8, [x8, #0xc50]
L0046  mov      w1, w21
L0047  mov      x2, x23
L0048  ldr      x3, [x8]
L0049  bl       ext_00033
L0050  ldr      x8, [sp, #8]
L0051  cbz      x8, L0058
L0052  stp      x20, x19, [x8, #0x38]
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x21, x20, [sp, #0x20]
L0055  ldp      x23, x22, [sp, #0x10]
L0056  add      sp, sp, #0x40
L0057  ret
L0058  bl       ext_00011

; 101115  BattleDoorMgr::RecordDamageTaken(actorConfigId, value)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x8c5]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xc48]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xc50]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xc58]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0x8c5]
L0025  str      xzr, [sp, #8]
L0026  ldr      x0, [x22, #0x40]
L0027  cbz      x0, L0074
L0028  adrp     x8, ext_00191
L0029  ldr      x8, [x8, #0xc58]
L0030  add      x2, sp, #8
L0031  mov      w1, w21
L0032  ldr      x3, [x8]
L0033  bl       ext_00032
L0034  tbnz     w0, #0, L0053
L0035  adrp     x8, ext_00191
L0036  ldr      x8, [x8, #0xc48]
L0037  ldr      x0, [x8]
L0038  bl       ext_00004
L0039  mov      x1, xzr
L0040  mov      x23, x0
L0041  bl       BattleDoorRunData::.ctor
L0042  str      x23, [sp, #8]
L0043  cbz      x23, L0074
L0044  str      w21, [x23, #0x10]
L0045  ldr      x0, [x22, #0x40]
L0046  cbz      x0, L0074
L0047  adrp     x8, ext_00191
L0048  ldr      x8, [x8, #0xc50]
L0049  mov      w1, w21
L0050  mov      x2, x23
L0051  ldr      x3, [x8]
L0052  bl       ext_00033
L0053  ldr      x23, [sp, #8]
L0054  cbz      x23, L0074
L0055  adrp     x8, ext_00001
L0056  ldr      x8, [x8, #0xa50]
L0057  ldp      x22, x21, [x23, #0x18]
L0058  ldr      x0, [x8]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0062
L0061  bl       ext_00016
L0062  mov      x0, x22
L0063  mov      x1, x21
L0064  mov      x2, x20
L0065  mov      x3, x19
L0066  mov      x4, xzr
L0067  bl       Int128::op_Addition
L0068  stp      x0, x1, [x23, #0x18]
L0069  ldp      x19, x30, [sp, #0x30]
L0070  ldp      x21, x20, [sp, #0x20]
L0071  ldp      x23, x22, [sp, #0x10]
L0072  add      sp, sp, #0x40
L0073  ret
L0074  bl       ext_00011

; 101116  BattleDoorMgr::RecordDealDamage(actorConfigId, value)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x8c6]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xc48]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xc50]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xc58]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0x8c6]
L0025  str      xzr, [sp, #8]
L0026  ldr      x0, [x22, #0x40]
L0027  cbz      x0, L0074
L0028  adrp     x8, ext_00191
L0029  ldr      x8, [x8, #0xc58]
L0030  add      x2, sp, #8
L0031  mov      w1, w21
L0032  ldr      x3, [x8]
L0033  bl       ext_00032
L0034  tbnz     w0, #0, L0053
L0035  adrp     x8, ext_00191
L0036  ldr      x8, [x8, #0xc48]
L0037  ldr      x0, [x8]
L0038  bl       ext_00004
L0039  mov      x1, xzr
L0040  mov      x23, x0
L0041  bl       BattleDoorRunData::.ctor
L0042  str      x23, [sp, #8]
L0043  cbz      x23, L0074
L0044  str      w21, [x23, #0x10]
L0045  ldr      x0, [x22, #0x40]
L0046  cbz      x0, L0074
L0047  adrp     x8, ext_00191
L0048  ldr      x8, [x8, #0xc50]
L0049  mov      w1, w21
L0050  mov      x2, x23
L0051  ldr      x3, [x8]
L0052  bl       ext_00033
L0053  ldr      x23, [sp, #8]
L0054  cbz      x23, L0074
L0055  adrp     x8, ext_00001
L0056  ldr      x8, [x8, #0xa50]
L0057  ldp      x22, x21, [x23, #0x28]
L0058  ldr      x0, [x8]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0062
L0061  bl       ext_00016
L0062  mov      x0, x22
L0063  mov      x1, x21
L0064  mov      x2, x20
L0065  mov      x3, x19
L0066  mov      x4, xzr
L0067  bl       Int128::op_Addition
L0068  stp      x0, x1, [x23, #0x28]
L0069  ldp      x19, x30, [sp, #0x30]
L0070  ldp      x21, x20, [sp, #0x20]
L0071  ldp      x23, x22, [sp, #0x10]
L0072  add      sp, sp, #0x40
L0073  ret
L0074  bl       ext_00011
