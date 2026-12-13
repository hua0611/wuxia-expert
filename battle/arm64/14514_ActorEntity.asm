; 97811  ActorEntity::get_CreateData()
L0000  ldr      x0, [x0, #0x50]
L0001  ret

; 97812  ActorEntity::set_CreateData(value)
L0000  str      x1, [x0, #0x50]
L0001  ret

; 97813  ActorEntity::get_ActorID()
L0000  ldr      w0, [x0, #0x18]
L0001  ret

; 97814  ActorEntity::get_ActorEntitySide()
L0000  ldr      w0, [x0, #0x58]
L0001  ret

; 97815  ActorEntity::set_ActorEntitySide(value)
L0000  str      w1, [x0, #0x58]
L0001  ret

; 97816  ActorEntity::OnPhysicsPositionChanged(displacement)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      w8, [x0, #0x5c]
L0003  tbnz     w8, #0x1f, L0023
L0004  ldr      x8, [x0]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  ldp      x9, x1, [x8, #0x1e8]
L0008  blr      x9
L0009  cmp      w0, #2
L0010  b.ne     L0023
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0023
L0013  ldr      x8, [x8, #0x40]
L0014  cbz      x8, L0023
L0015  ldr      x0, [x8, #0x40]
L0016  cbz      x0, L0026
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      x2, x20
L0020  mov      x3, xzr
L0021  ldr      x20, [sp], #0x20
L0022  b        ActorPhysics::MarkActorBoundsDirty
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldr      x20, [sp], #0x20
L0025  ret
L0026  bl       ext_00011

; 97817  ActorEntity::get_Summoner()
L0000  ldr      x0, [x0, #0x78]
L0001  ret

; 97818  ActorEntity::set_Summoner(value)
L0000  str      x1, [x0, #0x78]
L0001  ret

; 97819  ActorEntity::get_IsDieBySummoner()
L0000  ldrb     w0, [x0, #0x81]
L0001  ret

; 97820  ActorEntity::set_IsDieBySummoner(value)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x81]
L0002  ret

; 97822  ActorEntity::get_IsCreateFinish()
L0000  ldrb     w0, [x0, #0x82]
L0001  ret

; 97823  ActorEntity::set_IsCreateFinish(value)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x82]
L0002  ret

; 97824  ActorEntity::get_CurrState()
L0000  ldr      w0, [x0, #0x84]
L0001  ret

; 97825  ActorEntity::set_CurrState(value)
L0000  ldr      w8, [x0, #0x84]
L0001  cmp      w8, w1
L0002  b.ne     L0004
L0003  ret
L0004  mov      w2, w1
L0005  str      w1, [x0, #0x84]
L0006  mov      w1, w8
L0007  b        ActorEntity::OnEntityStateChg

; 97826  ActorEntity::get_IsSlaveTeam()
L0000  ldrb     w0, [x0, #0x88]
L0001  ret

; 97827  ActorEntity::set_IsSlaveTeam(value)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x88]
L0002  ret

; 97828  ActorEntity::get_IsInBattle()
L0000  ldrb     w0, [x0, #0x89]
L0001  ret

; 97829  ActorEntity::set_IsInBattle(value)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x89]
L0002  ret

; 97830  ActorEntity::get_ActorAttrID()
L0000  ldr      w0, [x0, #0x8c]
L0001  ret

; 97831  ActorEntity::get_CurStageEnum()
L0000  mov      w0, wzr
L0001  ret

; 97832  ActorEntity::get_OwnPlayer()
L0000  ldr      x0, [x0, #0x90]
L0001  ret

; 97833  ActorEntity::set_OwnPlayer(value)
L0000  str      x1, [x0, #0x90]
L0001  ret

; 97834  ActorEntity::OnEntityStateChg(oldVal, newVal)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      w19, w2
L0003  mov      w20, w1
L0004  mov      x21, x0
L0005  bl       ActorEntityEventHelper::SendStateChanged
L0006  mov      x0, x21
L0007  mov      w1, w20
L0008  mov      w2, w19
L0009  bl       ActorEntityEventHelper::SendStateChanged2
L0010  mov      w1, #0x66
L0011  mov      w3, #1
L0012  mov      w4, #1
L0013  mov      x0, x21
L0014  mov      x2, xzr
L0015  mov      x5, xzr
L0016  bl       Entity::SendVisualEvent
L0017  ldr      x8, [x21]
L0018  mov      w2, w19
L0019  ldp      x19, x30, [sp, #0x10]
L0020  mov      x0, x21
L0021  ldp      x4, x3, [x8, #0x1d8]
L0022  mov      w1, w20
L0023  ldp      x21, x20, [sp], #0x20
L0024  br       x4

; 97835  ActorEntity::OnActorStateChange(oldVal, newVal)
L0000  ret

; 97837  ActorEntity::get_SM()
L0000  ldr      x0, [x0, #0x98]
L0001  ret

; 97838  ActorEntity::set_SM(value)
L0000  str      x1, [x0, #0x98]
L0001  ret

; 97839  ActorEntity::get_BuffMgr()
L0000  ldr      x0, [x0, #0xa0]
L0001  ret

; 97840  ActorEntity::set_BuffMgr(value)
L0000  str      x1, [x0, #0xa0]
L0001  ret

; 97841  ActorEntity::get_MoveCmpt()
L0000  ldr      x0, [x0, #0xa8]
L0001  ret

; 97842  ActorEntity::set_MoveCmpt(value)
L0000  str      x1, [x0, #0xa8]
L0001  ret

; 97843  ActorEntity::get_DmPoint()
L0000  ldr      x0, [x0, #0xb0]
L0001  ret

; 97844  ActorEntity::set_DmPoint(value)
L0000  str      x1, [x0, #0xb0]
L0001  ret

; 97845  ActorEntity::ClearCopySKillData()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x6a2]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x6a2]
L0013  str      wzr, [x19, #0xf8]
L0014  ldr      x0, [x20]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0018
L0017  bl       ext_00016
L0018  mov      w0, wzr
L0019  mov      x1, xzr
L0020  bl       FP::op_Implicit
L0021  str      x0, [x19, #0x100]
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldp      x21, x20, [sp], #0x20
L0024  ret

; 97846  ActorEntity::RecordAttackedTarget(target)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x6a3]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xab0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6a3]
L0012  cbz      x19, L0015
L0013  ldrb     w8, [x19, #0x1a0]
L0014  cbz      w8, L0018
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  ret
L0018  ldr      x0, [x20, #0x118]
L0019  cbz      x0, L0028
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0xab0]
L0022  ldr      w1, [x19, #0x18]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  mov      w2, #1
L0025  ldr      x3, [x8]
L0026  ldp      x21, x20, [sp], #0x20
L0027  b        ext_00045
L0028  bl       ext_00011

; 97847  ActorEntity::HasAttackedTarget(target)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x6a4]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xab8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6a4]
L0012  cbz      x19, L0015
L0013  ldrb     w8, [x19, #0x1a0]
L0014  cbz      w8, L0019
L0015  ldp      x19, x30, [sp, #0x10]
L0016  mov      w0, wzr
L0017  ldp      x21, x20, [sp], #0x20
L0018  ret
L0019  ldr      x0, [x20, #0x118]
L0020  cbz      x0, L0028
L0021  adrp     x8, ext_00001
L0022  ldr      x8, [x8, #0xab8]
L0023  ldr      w1, [x19, #0x18]
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldr      x2, [x8]
L0026  ldp      x21, x20, [sp], #0x20
L0027  b        ext_00046
L0028  bl       ext_00011

; 97848  ActorEntity::SomeTimeAddBuff58InCDOKBuff(time, buffId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x21, #0x6a5]
L0006  ldr      x23, [x23, #0xac0]
L0007  mov      w22, w2
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0xb28]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xac8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xac0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xad0]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0x6a5]
L0025  ldr      x0, [x23]
L0026  bl       ext_00004
L0027  mov      x1, xzr
L0028  mov      x21, x0
L0029  bl       ext_00015
L0030  cbz      x21, L0069
L0031  str      x20, [x21, #0x10]
L0032  str      w22, [x21, #0x18]
L0033  ldr      x8, [x20, #0x10]
L0034  cbz      x8, L0069
L0035  ldr      x0, [x8, #0x58]
L0036  cbz      x0, L0069
L0037  add      x22, x20, #0x120
L0038  mov      x1, x22
L0039  mov      x2, xzr
L0040  bl       FTimerMgr::DestroyTimer
L0041  ldr      x8, [x20, #0x10]
L0042  cbz      x8, L0069
L0043  adrp     x9, ext_00023
L0044  ldr      x9, [x9, #0xb28]
L0045  adrp     x23, ext_00001
L0046  ldr      x20, [x8, #0x58]
L0047  ldr      x0, [x9]
L0048  ldr      x23, [x23, #0xac8]
L0049  bl       ext_00004
L0050  ldr      x2, [x23]
L0051  mov      x1, x21
L0052  mov      x3, xzr
L0053  mov      x23, x0
L0054  bl       ext_00024
L0055  cbz      x20, L0069
L0056  adrp     x8, ext_00001
L0057  ldr      x8, [x8, #0xad0]
L0058  mov      x0, x20
L0059  mov      x2, x19
L0060  mov      x3, x23
L0061  ldr      x1, [x8]
L0062  mov      x4, xzr
L0063  bl       FTimerMgr::CreateOnceTimer
L0064  str      x0, [x22]
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  ldp      x23, x22, [sp], #0x30
L0068  ret
L0069  bl       ext_00011

; 97849  ActorEntity::getLiveAndDieTogetherState(buffId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x6a6]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xad8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x6a6]
L0013  str      wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0x138]
L0015  cbz      x0, L0025
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0xad8]
L0018  add      x2, sp, #0xc
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_00047
L0022  ldr      w8, [sp, #0xc]
L0023  tst      w0, #1
L0024  csel     w0, w8, wzr, ne
L0025  ldp      x19, x30, [sp, #0x20]
L0026  ldp      x21, x20, [sp, #0x10]
L0027  add      sp, sp, #0x30
L0028  ret

; 97850  ActorEntity::SetLiveAndDieTogetherState(buffId, state)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0x6a7]
L0006  mov      w19, w2
L0007  mov      w20, w1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xad8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xae0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xae8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xaf0]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0x6a7]
L0024  str      wzr, [sp, #0xc]
L0025  ldr      x22, [x21, #0x138]
L0026  cbnz     x22, L0039
L0027  adrp     x8, ext_00001
L0028  ldr      x8, [x8, #0xaf0]
L0029  adrp     x22, ext_00001
L0030  ldr      x0, [x8]
L0031  ldr      x22, [x22, #0xae0]
L0032  bl       ext_00004
L0033  ldr      x2, [x22]
L0034  mov      w1, #2
L0035  mov      x22, x0
L0036  bl       ext_00048
L0037  str      x22, [x21, #0x138]
L0038  cbz      x22, L0076
L0039  adrp     x8, ext_00001
L0040  ldr      x8, [x8, #0xad8]
L0041  adrp     x23, ext_00001
L0042  add      x2, sp, #0xc
L0043  mov      x0, x22
L0044  ldr      x3, [x8]
L0045  ldr      x23, [x23, #0xae8]
L0046  mov      w1, w20
L0047  bl       ext_00047
L0048  tbz      w0, #0, L0060
L0049  ldr      w8, [sp, #0xc]
L0050  cmp      w8, w19
L0051  b.eq     L0071
L0052  ldr      x0, [x21, #0x138]
L0053  cbz      x0, L0076
L0054  ldr      x3, [x23]
L0055  mov      w1, w20
L0056  mov      w2, w19
L0057  bl       ext_00049
L0058  ldr      w2, [sp, #0xc]
L0059  b        L0067
L0060  ldr      x0, [x21, #0x138]
L0061  cbz      x0, L0076
L0062  ldr      x3, [x23]
L0063  mov      w1, w20
L0064  mov      w2, w19
L0065  bl       ext_00049
L0066  mov      w2, wzr
L0067  mov      x0, x21
L0068  mov      w1, w20
L0069  mov      w3, w19
L0070  bl       ActorEntityEventHelper::LiveAndDieTogetherStateChange
L0071  ldp      x19, x30, [sp, #0x30]
L0072  ldp      x21, x20, [sp, #0x20]
L0073  ldp      x23, x22, [sp, #0x10]
L0074  add      sp, sp, #0x40
L0075  ret
L0076  bl       ext_00011

; 97851  ActorEntity::RemoveLiveAndDieTogetherState(buffId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x6a8]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xb00]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6a8]
L0012  ldr      x0, [x20, #0x138]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_00001
L0015  ldr      x8, [x8, #0xb00]
L0016  mov      w1, w19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_00050
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldp      x21, x20, [sp], #0x20
L0023  ret

; 97852  ActorEntity::get_CurDestroyType()
L0000  ldr      w0, [x0, #0x148]
L0001  ret

; 97853  ActorEntity::get_BornType()
L0000  ldr      w0, [x0, #0x14c]
L0001  ret

; 97854  ActorEntity::set_BornType(value)
L0000  str      w1, [x0, #0x14c]
L0001  ret

; 97855  ActorEntity::get_BornIdx()
L0000  ldr      w0, [x0, #0x150]
L0001  ret

; 97856  ActorEntity::set_BornIdx(value)
L0000  str      w1, [x0, #0x150]
L0001  ret

; 97857  ActorEntity::get_IsDied()
L0000  ldr      w8, [x0, #0x84]
L0001  cmp      w8, #4
L0002  cset     w0, eq
L0003  ret

; 97858  ActorEntity::get_Target()
L0000  ldr      x0, [x0, #0x158]
L0001  ret

; 97859  ActorEntity::set_Target(value)
L0000  ldr      x9, [x0, #0x158]
L0001  cmp      x9, x1
L0002  b.eq     L0014
L0003  mov      x8, x1
L0004  cbz      x9, L0009
L0005  ldrb     w9, [x9, #0x1a0]
L0006  cbz      x8, L0011
L0007  ldrb     w10, [x8, #0x1a0]
L0008  b        L0012
L0009  mov      w9, #1
L0010  cbnz     x8, L0007
L0011  mov      w10, #1
L0012  tst      w10, w9
L0013  b.eq     L0015
L0014  ret
L0015  mov      w1, #0x6b
L0016  mov      w3, #1
L0017  mov      x2, xzr
L0018  mov      w4, wzr
L0019  mov      x5, xzr
L0020  str      x8, [x0, #0x158]
L0021  b        Entity::SendVisualEvent

; 97860  ActorEntity::CanBeBackOff()
L0000  mov      w0, wzr
L0001  ret

; 97861  ActorEntity::get_IsFrozen()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0xa0]
L0002  cbz      x0, L0007
L0003  mov      w1, #0xc
L0004  mov      x2, xzr
L0005  ldr      x30, [sp], #0x10
L0006  b        BuffManger::IsBuffStateSet
L0007  bl       ext_00011

; 97862  ActorEntity::set_IsFrozen(value)
L0000  ldrb     w9, [x0, #0x160]
L0001  and      w8, w1, #1
L0002  cmp      w9, w8
L0003  b.ne     L0005
L0004  ret
L0005  strb     w8, [x0, #0x160]
L0006  b        ActorEntity::UpdateHeroFrozenState

; 97863  ActorEntity::get_IsDontConsumeBullets()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xa0]
L0002  cbz      x8, L0006
L0003  ldrb     w0, [x8, #0x84]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 97864  ActorEntity::get_IsLossOfBarrier()
L0000  ldr      x8, [x0, #0xa0]
L0001  cbz      x8, L0006
L0002  ldrb     w8, [x8, #0xa8]
L0003  cmp      w8, #0
L0004  cset     w0, ne
L0005  ret
L0006  mov      w0, wzr
L0007  ret

; 97865  ActorEntity::get_IsInvincible()
L0000  ldr      x8, [x0, #0xa0]
L0001  cbz      x8, L0006
L0002  ldrb     w8, [x8, #0xaa]
L0003  cmp      w8, #0
L0004  cset     w0, ne
L0005  ret
L0006  mov      w0, wzr
L0007  ret

; 97866  ActorEntity::get_IsNotToBeSelected()
L0000  ldr      x8, [x0, #0xa0]
L0001  cbz      x8, L0006
L0002  ldrb     w8, [x8, #0xab]
L0003  cmp      w8, #0
L0004  cset     w0, ne
L0005  ret
L0006  mov      w0, wzr
L0007  ret

; 97867  ActorEntity::get_Position()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x9, [x0, #0x30]
L0002  cbz      x9, L0009
L0003  ldr      x10, [x9, #0x48]
L0004  ldur     q0, [x9, #0x38]
L0005  str      x10, [x8, #0x10]
L0006  str      q0, [x8]
L0007  ldr      x30, [sp], #0x10
L0008  ret
L0009  bl       ext_00011

; 97868  ActorEntity::set_Position(value)
L0000  sub      sp, sp, #0x50
L0001  str      x30, [sp, #0x40]
L0002  ldr      x0, [x0, #0x30]
L0003  ldr      x8, [x1, #0x10]
L0004  ldr      q0, [x1]
L0005  str      x8, [sp, #0x30]
L0006  str      q0, [sp, #0x20]
L0007  cbz      x0, L0018
L0008  ldr      q0, [sp, #0x20]
L0009  ldr      x8, [sp, #0x30]
L0010  mov      x1, sp
L0011  mov      x2, xzr
L0012  str      q0, [sp]
L0013  str      x8, [sp, #0x10]
L0014  bl       EntityTransform::set_position
L0015  ldr      x30, [sp, #0x40]
L0016  add      sp, sp, #0x50
L0017  ret
L0018  bl       ext_00011

; 97869  ActorEntity::get_Forward()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x9, [x0, #0x30]
L0002  cbz      x9, L0009
L0003  ldr      x10, [x9, #0x88]
L0004  ldur     q0, [x9, #0x78]
L0005  str      x10, [x8, #0x10]
L0006  str      q0, [x8]
L0007  ldr      x30, [sp], #0x10
L0008  ret
L0009  bl       ext_00011

; 97870  ActorEntity::set_Forward(value)
L0000  sub      sp, sp, #0x80
L0001  str      x22, [sp, #0x50]
L0002  stp      x21, x20, [sp, #0x60]
L0003  stp      x19, x30, [sp, #0x70]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x22, #0x6a9]
L0007  ldr      x21, [x21, #0x688]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0x6a9]
L0016  ldr      x0, [x21]
L0017  ldr      x19, [x19, #0x30]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  add      x8, sp, #0x18
L0022  mov      x0, x20
L0023  mov      x1, xzr
L0024  bl       TSVector::get_normalized
L0025  ldur     q0, [sp, #0x18]
L0026  ldr      x8, [sp, #0x28]
L0027  str      q0, [sp, #0x30]
L0028  str      x8, [sp, #0x40]
L0029  cbz      x19, L0043
L0030  ldr      q0, [sp, #0x30]
L0031  ldr      x8, [sp, #0x40]
L0032  mov      x1, sp
L0033  mov      x0, x19
L0034  mov      x2, xzr
L0035  str      q0, [sp]
L0036  str      x8, [sp, #0x10]
L0037  bl       EntityTransform::SetForwardNormal
L0038  ldp      x19, x30, [sp, #0x70]
L0039  ldp      x21, x20, [sp, #0x60]
L0040  ldr      x22, [sp, #0x50]
L0041  add      sp, sp, #0x80
L0042  ret
L0043  bl       ext_00011

; 97871  ActorEntity::get_IsDieDestroy()
L0000  mov      w0, #1
L0001  ret

; 97872  ActorEntity::get_CanRelive()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x6aa]
L0005  ldr      x21, [x21, #0xb08]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xb08]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x6aa]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  bl       ext_00051
L0016  cbz      x0, L0021
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      x1, xzr
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ActorReliveCmpt::get_CanRelive
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldp      x21, x20, [sp], #0x20
L0023  ret

; 97873  ActorEntity::GetSkillByIdx(idx)
L0000  mov      w0, wzr
L0001  ret

; 97874  ActorEntity::GetAITaskID()
L0000  mov      w0, wzr
L0001  ret

; 97875  ActorEntity::get_IsBoss()
L0000  mov      w0, wzr
L0001  ret

; 97876  ActorEntity::get_IsNormalMonster()
L0000  mov      w0, wzr
L0001  ret

; 97877  ActorEntity::get_ActorData()
L0000  ldr      x0, [x0, #0x188]
L0001  ret

; 97878  ActorEntity::set_ActorData(value)
L0000  str      x1, [x0, #0x188]
L0001  ret

; 97879  ActorEntity::get_ConfigData()
L0000  ldr      x0, [x0, #0x190]
L0001  ret

; 97880  ActorEntity::set_ConfigData(value)
L0000  str      x1, [x0, #0x190]
L0001  ret

; 97881  ActorEntity::get_VisualRuntime()
L0000  ldr      x0, [x0, #0x198]
L0001  ret

; 97882  ActorEntity::set_VisualRuntime(value)
L0000  str      x1, [x0, #0x198]
L0001  ret

; 97883  ActorEntity::get_name()
L0000  ldr      x8, [x0]
L0001  ldr      x2, [x8, #0x2c8]
L0002  ldr      x1, [x8, #0x2d0]
L0003  br       x2

; 97884  ActorEntity::get_IsAICanAttackState()
L0000  ldrb     w0, [x0, #0x1a3]
L0001  ret

; 97885  ActorEntity::set_IsAICanAttackState(value)
L0000  ldrb     w9, [x0, #0x1a2]
L0001  and      w8, w1, #1
L0002  strb     w8, [x0, #0x1a3]
L0003  cmp      w9, w8
L0004  b.ne     L0006
L0005  ret
L0006  mov      w1, #0x6d
L0007  mov      w3, #1
L0008  mov      x2, xzr
L0009  mov      w4, wzr
L0010  mov      x5, xzr
L0011  strb     w8, [x0, #0x1a2]
L0012  b        Entity::SendVisualEvent

; 97886  ActorEntity::get_IsHero()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0]
L0002  ldp      x9, x1, [x8, #0x1e8]
L0003  blr      x9
L0004  cmp      w0, #1
L0005  cset     w0, eq
L0006  ldr      x30, [sp], #0x10
L0007  ret

; 97887  ActorEntity::get_IsInBattleHero()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0]
L0002  mov      x19, x0
L0003  ldp      x9, x1, [x8, #0x1e8]
L0004  blr      x9
L0005  cmp      w0, #1
L0006  b.ne     L0011
L0007  ldrb     w8, [x19, #0x89]
L0008  cmp      w8, #0
L0009  cset     w0, ne
L0010  b        L0012
L0011  mov      w0, wzr
L0012  ldp      x19, x30, [sp], #0x10
L0013  ret

; 97888  ActorEntity::get_IsDoor()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0]
L0002  ldp      x9, x1, [x8, #0x1e8]
L0003  blr      x9
L0004  cmp      w0, #6
L0005  cset     w0, eq
L0006  ldr      x30, [sp], #0x10
L0007  ret

; 97889  ActorEntity::get_IsWarPartner()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0]
L0002  ldp      x9, x1, [x8, #0x1e8]
L0003  blr      x9
L0004  cmp      w0, #5
L0005  cset     w0, eq
L0006  ldr      x30, [sp], #0x10
L0007  ret

; 97890  ActorEntity::get_IsWarSoul()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0]
L0002  ldp      x9, x1, [x8, #0x1e8]
L0003  blr      x9
L0004  cmp      w0, #4
L0005  cset     w0, eq
L0006  ldr      x30, [sp], #0x10
L0007  ret

; 97891  ActorEntity::get_IsMonster()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0]
L0002  ldp      x9, x1, [x8, #0x1e8]
L0003  blr      x9
L0004  cmp      w0, #2
L0005  cset     w0, eq
L0006  ldr      x30, [sp], #0x10
L0007  ret

; 97892  ActorEntity::get_AtkDir()
L0000  add      x9, x0, #0x1a8
L0001  ldr      x10, [x9, #0x10]
L0002  ldr      q0, [x9]
L0003  str      x10, [x8, #0x10]
L0004  str      q0, [x8]
L0005  ret

; 97893  ActorEntity::set_AtkDir(value)
L0000  ldr      x8, [x1, #0x10]
L0001  ldr      q0, [x1]
L0002  add      x9, x0, #0x1a8
L0003  str      x8, [x9, #0x10]
L0004  str      q0, [x9]
L0005  ret

; 97894  ActorEntity::get_LastClickPos()
L0000  ldr      x9, [x0, #0x1d0]
L0001  ldr      q0, [x0, #0x1c0]
L0002  str      x9, [x8, #0x10]
L0003  str      q0, [x8]
L0004  ret

; 97895  ActorEntity::set_LastClickPos(value)
L0000  ldr      x8, [x1, #0x10]
L0001  ldr      q0, [x1]
L0002  str      x8, [x0, #0x1d0]
L0003  str      q0, [x0, #0x1c0]
L0004  ret

; 97896  ActorEntity::get_IsCaptain()
L0000  ldrb     w0, [x0, #0x1d8]
L0001  ret

; 97897  ActorEntity::set_IsCaptain(value)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0x1d8]
L0002  ret

; 97898  ActorEntity::CheckBuffMuteAttack()
L0000  ldr      x8, [x0, #0xa0]
L0001  cbz      x8, L0006
L0002  ldrb     w8, [x8, #0x83]
L0003  cmp      w8, #0
L0004  cset     w0, ne
L0005  ret
L0006  mov      w0, wzr
L0007  ret

; 97899  ActorEntity::set_TranslatePos(value)
L0000  ldr      x8, [x1, #0x10]
L0001  ldr      q0, [x1]
L0002  str      x8, [x0, #0x1f0]
L0003  str      q0, [x0, #0x1e0]
L0004  ret

; 97900  ActorEntity::get_SkillDispSwitchLevel()
L0000  ldr      w0, [x0, #0x1f8]
L0001  ret

; 97901  ActorEntity::op_Equality(obj1, obj2)
L0000  cmp      x0, x1
L0001  b.eq     L0007
L0002  cbz      x0, L0009
L0003  ldrb     w8, [x0, #0x1a0]
L0004  cbz      x1, L0011
L0005  ldrb     w9, [x1, #0x1a0]
L0006  b        L0012
L0007  mov      w0, #1
L0008  ret
L0009  mov      w8, #1
L0010  cbnz     x1, L0005
L0011  mov      w9, #1
L0012  tst      w9, w8
L0013  cset     w0, ne
L0014  ret

; 97902  ActorEntity::op_Inequality(obj1, obj2)
L0000  cmp      x0, x1
L0001  b.eq     L0007
L0002  cbz      x0, L0009
L0003  ldrb     w8, [x0, #0x1a0]
L0004  cbz      x1, L0011
L0005  ldrb     w9, [x1, #0x1a0]
L0006  b        L0012
L0007  mov      w0, wzr
L0008  ret
L0009  mov      w8, #1
L0010  cbnz     x1, L0005
L0011  mov      w9, #1
L0012  tst      w9, w8
L0013  cset     w0, eq
L0014  ret

; 97903  ActorEntity::Equals(obj2)
L0000  ldrb     w8, [x0, #0x1a0]
L0001  cmp      x1, #0
L0002  cset     w9, eq
L0003  tst      w8, w9
L0004  cset     w8, ne
L0005  cmp      x0, x1
L0006  cset     w9, eq
L0007  orr      w0, w9, w8
L0008  ret

; 97904  ActorEntity::get_Event()
L0000  ldr      x0, [x0, #0x200]
L0001  ret

; 97905  ActorEntity::set_Event(value)
L0000  str      x1, [x0, #0x200]
L0001  ret

; 97906  ActorEntity::.ctor(context)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x24, ext_00000
L0007  adrp     x23, ext_00018
L0008  adrp     x29, ext_00001
L0009  adrp     x21, ext_00001
L0010  adrp     x28, ext_00001
L0011  adrp     x27, ext_00001
L0012  adrp     x26, ext_00001
L0013  adrp     x22, ext_00001
L0014  adrp     x25, ext_00001
L0015  ldr      x23, [x23, #0xf98]
L0016  ldr      x29, [x29, #0xb10]
L0017  ldr      x21, [x21, #0xb18]
L0018  ldr      x28, [x28, #0xb20]
L0019  ldr      x27, [x27, #0xb28]
L0020  ldrb     w8, [x24, #0x6ab]
L0021  ldr      x26, [x26, #0xb30]
L0022  ldr      x22, [x22, #0xb38]
L0023  ldr      x25, [x25, #0x698]
L0024  mov      x20, x1
L0025  mov      x19, x0
L0026  tbnz     w8, #0, L0092
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xb40]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xb18]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0xb48]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0xb50]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00001
L0040  ldr      x0, [x0, #0xb38]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00001
L0043  ldr      x0, [x0, #0xb28]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00001
L0046  ldr      x0, [x0, #0xb58]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00001
L0049  ldr      x0, [x0, #0xb20]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00001
L0052  ldr      x0, [x0, #0xb30]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00001
L0055  ldr      x0, [x0, #0xb60]
L0056  bl       ext_00002
L0057  adrp     x0, ext_00001
L0058  ldr      x0, [x0, #0xb68]
L0059  bl       ext_00002
L0060  adrp     x0, ext_00001
L0061  ldr      x0, [x0, #0xb10]
L0062  bl       ext_00002
L0063  adrp     x0, ext_00001
L0064  ldr      x0, [x0, #0xb70]
L0065  bl       ext_00002
L0066  adrp     x0, ext_00001
L0067  ldr      x0, [x0, #0xb78]
L0068  bl       ext_00002
L0069  adrp     x0, ext_00001
L0070  ldr      x0, [x0, #0x698]
L0071  bl       ext_00002
L0072  adrp     x0, ext_00001
L0073  ldr      x0, [x0, #0xb80]
L0074  bl       ext_00002
L0075  adrp     x0, ext_00001
L0076  ldr      x0, [x0, #0xb88]
L0077  bl       ext_00002
L0078  adrp     x0, ext_00001
L0079  ldr      x0, [x0, #0xb90]
L0080  bl       ext_00002
L0081  adrp     x0, ext_00001
L0082  ldr      x0, [x0, #0xb98]
L0083  bl       ext_00002
L0084  adrp     x0, ext_00018
L0085  ldr      x0, [x0, #0xf98]
L0086  bl       ext_00002
L0087  adrp     x0, ext_00001
L0088  ldr      x0, [x0, #0x688]
L0089  bl       ext_00002
L0090  mov      w8, #1
L0091  strb     w8, [x24, #0x6ab]
L0092  ldr      x8, [x23]
L0093  mov      w9, #1
L0094  mov      w10, #-1
L0095  adrp     x23, ext_00001
L0096  ldr      x8, [x8, #0xb8]
L0097  ldr      x8, [x8]
L0098  strb     w9, [x19, #0x48]
L0099  str      w10, [x19, #0x5c]
L0100  str      w9, [x19, #0x84]
L0101  str      x8, [x19, #0x40]
L0102  strb     w9, [x19, #0x89]
L0103  ldr      x0, [x29]
L0104  ldr      x23, [x23, #0x688]
L0105  bl       ext_00004
L0106  ldr      x1, [x21]
L0107  mov      x21, x0
L0108  bl       ext_00052
L0109  str      x21, [x19, #0x108]
L0110  ldr      x0, [x28]
L0111  bl       ext_00004
L0112  ldr      x1, [x27]
L0113  mov      x21, x0
L0114  bl       ext_00053
L0115  str      x21, [x19, #0x110]
L0116  ldr      x0, [x26]
L0117  bl       ext_00004
L0118  ldr      x1, [x22]
L0119  mov      x21, x0
L0120  bl       ext_00054
L0121  str      x21, [x19, #0x118]
L0122  adrp     x8, ext_00001
L0123  ldr      x8, [x8, #0xb68]
L0124  ldr      x0, [x8]
L0125  bl       ext_00004
L0126  adrp     x8, ext_00001
L0127  ldr      x8, [x8, #0xb50]
L0128  mov      x21, x0
L0129  ldr      x1, [x8]
L0130  bl       ext_00027
L0131  str      x21, [x19, #0x140]
L0132  ldr      x0, [x25]
L0133  ldr      w8, [x0, #0xe0]
L0134  cbz      w8, L0137
L0135  mov      x22, x20
L0136  b        L0140
L0137  mov      x22, x20
L0138  bl       ext_00016
L0139  ldr      x0, [x25]
L0140  ldr      x8, [x0, #0xb8]
L0141  adrp     x20, ext_00001
L0142  adrp     x21, ext_00001
L0143  adrp     x29, ext_00001
L0144  ldr      x8, [x8, #0x30]
L0145  ldr      x20, [x20, #0xb90]
L0146  ldr      x21, [x21, #0xb88]
L0147  adrp     x28, ext_00001
L0148  str      x8, [x19, #0x168]
L0149  ldr      x0, [x23]
L0150  adrp     x27, ext_00001
L0151  adrp     x26, ext_00001
L0152  adrp     x25, ext_00001
L0153  adrp     x24, ext_00001
L0154  ldr      x29, [x29, #0xb60]
L0155  ldr      x28, [x28, #0xb58]
L0156  ldr      x27, [x27, #0xb98]
L0157  ldr      w8, [x0, #0xe0]
L0158  ldr      x26, [x26, #0xb70]
L0159  ldr      x25, [x25, #0xb48]
L0160  ldr      x24, [x24, #0xb40]
L0161  cbnz     w8, L0164
L0162  bl       ext_00016
L0163  ldr      x0, [x23]
L0164  ldr      x8, [x0, #0xb8]
L0165  ldr      x9, [x8, #0xd8]
L0166  ldur     q0, [x8, #0xc8]
L0167  str      x9, [x19, #0x180]
L0168  str      q0, [x19, #0x170]
L0169  ldr      x0, [x20]
L0170  bl       ext_00004
L0171  ldr      x1, [x21]
L0172  mov      x21, x0
L0173  bl       ext_00055
L0174  str      x21, [x19, #0x208]
L0175  ldr      x0, [x29]
L0176  bl       ext_00004
L0177  ldr      x1, [x28]
L0178  mov      x21, x0
L0179  bl       ext_00056
L0180  str      x21, [x19, #0x210]
L0181  ldr      x0, [x27]
L0182  bl       ext_00004
L0183  mov      x1, xzr
L0184  mov      x21, x0
L0185  bl       SkillOrderTriggerData::.ctor
L0186  str      x21, [x19, #0x220]
L0187  ldr      x0, [x26]
L0188  bl       ext_00004
L0189  ldr      x1, [x25]
L0190  mov      x21, x0
L0191  bl       ext_00057
L0192  mov      x0, x19
L0193  mov      x1, x22
L0194  mov      x2, xzr
L0195  str      x21, [x19, #0x240]
L0196  bl       Entity::.ctor
L0197  ldr      x0, [x24]
L0198  bl       ext_00004
L0199  mov      x1, xzr
L0200  mov      x20, x0
L0201  bl       ActorConfigData::.ctor
L0202  str      x20, [x19, #0x190]
L0203  adrp     x8, ext_00001
L0204  ldr      x8, [x8, #0xb80]
L0205  ldr      x0, [x8]
L0206  bl       ext_00030
L0207  cbz      x0, L0220
L0208  adrp     x8, ext_00001
L0209  ldr      x8, [x8, #0xb78]
L0210  ldr      x1, [x8]
L0211  bl       ext_00058
L0212  str      x0, [x19, #0x200]
L0213  ldp      x29, x30, [sp, #0x50]
L0214  ldp      x20, x19, [sp, #0x40]
L0215  ldp      x22, x21, [sp, #0x30]
L0216  ldp      x24, x23, [sp, #0x20]
L0217  ldp      x26, x25, [sp, #0x10]
L0218  ldp      x28, x27, [sp], #0x60
L0219  ret
L0220  bl       ext_00011

; 97910  ActorEntity::FreeCmpt(cmpt)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0008
L0002  ldrb     w8, [x1, #0x1a]
L0003  cbnz     w8, L0006
L0004  mov      w8, #1
L0005  strb     w8, [x1, #0x1a]
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  bl       ext_00011

; 97912  ActorEntity::BeforeDestroyAllCmpt()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x6ac]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xba0]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xba8]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0x6ac]
L0015  ldr      x19, [x19, #0x208]
L0016  cbz      x19, L0046
L0017  ldr      w8, [x19, #0x18]
L0018  subs     w20, w8, #1
L0019  b.mi     L0042
L0020  adrp     x21, ext_00001
L0021  ldr      x21, [x21, #0xba8]
L0022  mov      w22, #1
L0023  ldr      x2, [x21]
L0024  mov      x0, x19
L0025  mov      w1, w20
L0026  bl       ext_00039
L0027  cbz      x0, L0046
L0028  ldrb     w8, [x0, #0x19]
L0029  cbz      w8, L0033
L0030  subs     w20, w20, #1
L0031  b.pl     L0023
L0032  b        L0042
L0033  ldr      x8, [x0, #0x10]
L0034  strb     w22, [x0, #0x19]
L0035  cbz      x8, L0030
L0036  ldrb     w8, [x8, #0x1a0]
L0037  cbnz     w8, L0030
L0038  ldr      x8, [x0]
L0039  ldp      x9, x1, [x8, #0x1b8]
L0040  blr      x9
L0041  b        L0030
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldr      x22, [sp], #0x30
L0045  ret
L0046  bl       ext_00011

; 97913  ActorEntity::DestroyAllCmpt()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x6ad]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xbb0]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xbb8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xba0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xba8]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x6ad]
L0021  ldr      x20, [x19, #0x208]
L0022  cbz      x20, L0059
L0023  ldr      w8, [x20, #0x18]
L0024  subs     w21, w8, #1
L0025  b.mi     L0041
L0026  adrp     x22, ext_00001
L0027  ldr      x22, [x22, #0xba8]
L0028  mov      w23, #1
L0029  ldr      x2, [x22]
L0030  mov      x0, x20
L0031  mov      w1, w21
L0032  bl       ext_00039
L0033  cbz      x0, L0059
L0034  ldrb     w8, [x0, #0x1a]
L0035  cbnz     w8, L0037
L0036  strb     w23, [x0, #0x1a]
L0037  subs     w21, w21, #1
L0038  b.pl     L0029
L0039  ldr      x20, [x19, #0x208]
L0040  cbz      x20, L0059
L0041  ldp      w2, w8, [x20, #0x18]
L0042  add      w8, w8, #1
L0043  cmp      w2, #1
L0044  stp      wzr, w8, [x20, #0x18]
L0045  b.lt     L0050
L0046  ldr      x0, [x20, #0x10]
L0047  mov      w1, wzr
L0048  mov      x3, xzr
L0049  bl       ext_00059
L0050  ldr      x0, [x19, #0x210]
L0051  cbz      x0, L0059
L0052  adrp     x8, ext_00001
L0053  ldr      x8, [x8, #0xbb0]
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldr      x1, [x8]
L0057  ldp      x23, x22, [sp], #0x30
L0058  b        ext_00060
L0059  bl       ext_00011

; 97914  ActorEntity::GetActorName()
L0000  ldr      x0, [x0, #0x40]
L0001  ret

; 97915  ActorEntity::GetOwnerEntity()
L0000  ret

; 97916  ActorEntity::SetBaseData(side, ownPlayer, summoner, isDieBySummoner)
L0000  and      w8, w4, #1
L0001  str      w1, [x0, #0x58]
L0002  str      x2, [x0, #0x90]
L0003  str      x3, [x0, #0x78]
L0004  strb     w8, [x0, #0x81]
L0005  cbz      x3, L0009
L0006  ldrb     w8, [x3, #0x1a0]
L0007  eor      w8, w8, #1
L0008  b        L0010
L0009  mov      w8, wzr
L0010  strb     w8, [x0, #0x80]
L0011  ret

; 97917  ActorEntity::Create(createData)
L0000  sub      sp, sp, #0xc0
L0001  str      x24, [sp, #0x80]
L0002  stp      x23, x22, [sp, #0x90]
L0003  stp      x21, x20, [sp, #0xa0]
L0004  stp      x19, x30, [sp, #0xb0]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0x6ae]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xbc0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xbc8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xbd0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xbd8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xba0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xba8]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x21, #0x6ae]
L0030  ldr      x0, [x19, #0x140]
L0031  strb     wzr, [x19, #0x82]
L0032  cbz      x0, L0134
L0033  adrp     x8, ext_00001
L0034  ldr      x8, [x8, #0xbc0]
L0035  ldr      x1, [x8]
L0036  bl       ext_00031
L0037  str      x20, [x19, #0x50]
L0038  cbz      x20, L0134
L0039  ldr      x8, [x20, #0x38]
L0040  ldur     q0, [x20, #0x28]
L0041  ldr      x0, [x19, #0x30]
L0042  str      x8, [sp, #0x70]
L0043  str      q0, [sp, #0x60]
L0044  ldr      x8, [x20, #0x50]
L0045  ldr      q0, [x20, #0x40]
L0046  str      x8, [sp, #0x50]
L0047  str      q0, [sp, #0x40]
L0048  cbz      x0, L0134
L0049  ldr      q0, [sp, #0x60]
L0050  ldr      x8, [sp, #0x70]
L0051  ldr      q1, [sp, #0x40]
L0052  ldr      x9, [sp, #0x50]
L0053  add      x1, sp, #0x20
L0054  mov      x2, sp
L0055  mov      x3, xzr
L0056  str      q0, [sp, #0x20]
L0057  str      x8, [sp, #0x30]
L0058  str      q1, [sp]
L0059  str      x9, [sp, #0x10]
L0060  bl       EntityTransform::SetInitPos
L0061  mov      x0, x19
L0062  bl       ActorEntity::BaseInit
L0063  ldr      x8, [x19]
L0064  mov      x0, x19
L0065  mov      x1, x20
L0066  ldr      x9, [x8, #0x318]
L0067  ldr      x2, [x8, #0x320]
L0068  blr      x9
L0069  tbz      w0, #0, L0101
L0070  mov      x0, x19
L0071  bl       ActorEntity::BaseAfterInit
L0072  tbz      w0, #0, L0101
L0073  mov      x0, x19
L0074  mov      x1, xzr
L0075  bl       Entity::CreateVisual
L0076  ldr      x0, [x19, #0x208]
L0077  cbz      x0, L0134
L0078  adrp     x24, ext_00001
L0079  adrp     x23, ext_00001
L0080  adrp     x22, ext_00001
L0081  adrp     x21, ext_00001
L0082  ldr      x24, [x24, #0xba8]
L0083  ldr      x23, [x23, #0xbc8]
L0084  ldr      x22, [x22, #0xbd0]
L0085  ldr      x21, [x21, #0xbd8]
L0086  mov      w20, wzr
L0087  ldr      w8, [x0, #0x18]
L0088  cmp      w20, w8
L0089  b.ge     L0103
L0090  ldr      x2, [x24]
L0091  mov      w1, w20
L0092  bl       ext_00039
L0093  cbz      x0, L0134
L0094  ldr      x8, [x0]
L0095  ldp      x9, x1, [x8, #0x1c8]
L0096  blr      x9
L0097  ldr      x0, [x19, #0x208]
L0098  add      w20, w20, #1
L0099  cbnz     x0, L0087
L0100  b        L0134
L0101  mov      w0, wzr
L0102  b        L0128
L0103  ldr      x8, [x19]
L0104  mov      x0, x19
L0105  ldr      x9, [x8, #0x2e8]
L0106  ldr      x1, [x8, #0x2f0]
L0107  blr      x9
L0108  ldrb     w8, [x19, #0x160]
L0109  cbz      w8, L0112
L0110  mov      x0, x19
L0111  bl       ActorEntity::UpdateHeroFrozenState
L0112  ldr      x0, [x19, #0x108]
L0113  mov      w8, #1
L0114  strb     w8, [x19, #0x82]
L0115  cbz      x0, L0134
L0116  ldr      x1, [x23]
L0117  bl       ext_00061
L0118  ldr      x0, [x19, #0x110]
L0119  cbz      x0, L0134
L0120  ldr      x1, [x22]
L0121  bl       ext_00062
L0122  ldr      x0, [x19, #0x118]
L0123  cbz      x0, L0134
L0124  ldr      x1, [x21]
L0125  bl       ext_00063
L0126  mov      w0, #1
L0127  strb     wzr, [x19, #0x130]
L0128  ldp      x19, x30, [sp, #0xb0]
L0129  ldp      x21, x20, [sp, #0xa0]
L0130  ldp      x23, x22, [sp, #0x90]
L0131  ldr      x24, [sp, #0x80]
L0132  add      sp, sp, #0xc0
L0133  ret
L0134  bl       ext_00011

; 97918  ActorEntity::AfterCreated()
L0000  ret

; 97919  ActorEntity::BaseInit()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x20, ext_00001
L0006  ldrb     w8, [x21, #0x6af]
L0007  ldr      x22, [x22, #0xbe0]
L0008  ldr      x20, [x20, #0xbe8]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xbe0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xbe8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0x6af]
L0022  ldr      x1, [x22]
L0023  mov      x0, x19
L0024  bl       ext_00064
L0025  str      x0, [x19, #0x188]
L0026  ldr      x0, [x20]
L0027  bl       ext_00004
L0028  mov      x1, x19
L0029  mov      x2, xzr
L0030  mov      x20, x0
L0031  bl       ActorVisualRuntime::.ctor
L0032  ldr      x8, [x19, #0x10]
L0033  str      x20, [x19, #0x198]
L0034  cbz      x8, L0055
L0035  ldr      x8, [x8, #0x20]
L0036  adrp     x20, ext_00001
L0037  ldr      x20, [x20, #0x698]
L0038  str      x8, [x19, #0xb8]
L0039  ldr      x0, [x20]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0044
L0042  bl       ext_00016
L0043  ldr      x0, [x20]
L0044  ldr      x8, [x0, #0xb8]
L0045  ldr      x8, [x8, #0x30]
L0046  str      x8, [x19, #0x230]
L0047  ldr      x8, [x0, #0xb8]
L0048  mov      x0, x19
L0049  ldr      x8, [x8, #0x30]
L0050  str      x8, [x19, #0x238]
L0051  ldp      x19, x30, [sp, #0x20]
L0052  ldp      x21, x20, [sp, #0x10]
L0053  ldr      x22, [sp], #0x30
L0054  b        ActorEntity::InitInnerCmpt
L0055  bl       ext_00011

; 97920  ActorEntity::BaseAfterInit()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x20, ext_00001
L0006  ldrb     w8, [x21, #0x6b0]
L0007  ldr      x22, [x22, #0xbf0]
L0008  ldr      x20, [x20, #0xbf8]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xbf0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xbf8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x6b0]
L0019  ldr      x1, [x22]
L0020  mov      x0, x19
L0021  bl       ext_00064
L0022  str      x0, [x19, #0x98]
L0023  ldr      x1, [x20]
L0024  mov      x0, x19
L0025  bl       ext_00064
L0026  ldr      x8, [x19]
L0027  mov      x0, x19
L0028  ldr      x9, [x8, #0x338]
L0029  ldr      x1, [x8, #0x340]
L0030  blr      x9
L0031  tbz      w0, #0, L0061
L0032  ldr      x8, [x19]
L0033  mov      x0, x19
L0034  ldr      x9, [x8, #0x348]
L0035  ldr      x1, [x8, #0x350]
L0036  blr      x9
L0037  ldr      x0, [x19, #0x188]
L0038  cbz      x0, L0066
L0039  mov      x1, xzr
L0040  bl       ActorData::RefreshAttr
L0041  ldr      x8, [x19, #0x188]
L0042  cbz      x8, L0066
L0043  ldr      w8, [x8, #0xa0]
L0044  cbnz     w8, L0053
L0045  ldr      w8, [x19, #0x84]
L0046  cmp      w8, #4
L0047  b.eq     L0053
L0048  ldr      x8, [x19]
L0049  mov      x0, x19
L0050  ldr      x9, [x8, #0x2f8]
L0051  ldr      x1, [x8, #0x300]
L0052  blr      x9
L0053  ldr      x8, [x19]
L0054  mov      x0, x19
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  ldr      x2, [x8, #0x328]
L0058  ldr      x1, [x8, #0x330]
L0059  ldr      x22, [sp], #0x30
L0060  br       x2
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  mov      w0, wzr
L0064  ldr      x22, [sp], #0x30
L0065  ret
L0066  bl       ext_00011

; 97921  ActorEntity::SetInitHP()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x6b1]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa50]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x6b1]
L0011  ldr      x0, [x19, #0x188]
L0012  cbz      x0, L0048
L0013  ldr      x8, [x0, #0x28]
L0014  cbz      x8, L0048
L0015  ldr      w8, [x8, #0x30]
L0016  mov      x2, xzr
L0017  cmp      w8, #0
L0018  csinc    w1, w8, wzr, ne
L0019  bl       ActorData::set_HpCount
L0020  ldr      x8, [x19]
L0021  mov      x0, x19
L0022  ldr      x9, [x8, #0x308]
L0023  ldr      x1, [x8, #0x310]
L0024  blr      x9
L0025  ldr      x19, [x19, #0x188]
L0026  cbz      x19, L0048
L0027  ldr      x8, [x19, #0x28]
L0028  cbz      x8, L0048
L0029  adrp     x9, ext_00001
L0030  ldr      x9, [x9, #0xa50]
L0031  ldr      w20, [x8, #0x98]
L0032  ldr      x0, [x9]
L0033  ldr      w9, [x0, #0xe0]
L0034  cbnz     w9, L0036
L0035  bl       ext_00016
L0036  mov      w0, w20
L0037  mov      x1, xzr
L0038  bl       Int128::op_Implicit
L0039  mov      x2, x0
L0040  mov      x0, x19
L0041  ldp      x19, x30, [sp, #0x10]
L0042  mov      x3, x1
L0043  mov      x1, x2
L0044  mov      x2, x3
L0045  mov      x3, xzr
L0046  ldr      x20, [sp], #0x20
L0047  b        ActorData::set_Shield
L0048  bl       ext_00011

; 97922  ActorEntity::OnSetInitHP()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x188]
L0002  cbz      x0, L0009
L0003  ldr      x8, [x0, #0x28]
L0004  cbz      x8, L0009
L0005  ldp      x1, x2, [x8, #0x20]
L0006  mov      x3, xzr
L0007  ldr      x30, [sp], #0x10
L0008  b        ActorData::set_HP
L0009  bl       ext_00011

; 97923  ActorEntity::InitInnerCmpt()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x20, ext_00001
L0006  ldrb     w8, [x21, #0x6b2]
L0007  ldr      x22, [x22, #0xc00]
L0008  ldr      x20, [x20, #0xc08]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xc00]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xc08]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x6b2]
L0019  ldr      x1, [x22]
L0020  mov      x0, x19
L0021  bl       ext_00064
L0022  str      x0, [x19, #0xa0]
L0023  ldr      x1, [x20]
L0024  mov      x0, x19
L0025  bl       ext_00064
L0026  str      x0, [x19, #0xb0]
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  ldr      x22, [sp], #0x30
L0030  ret

; 97924  ActorEntity::InitOtherState()
L0000  ldrb     w8, [x0, #0x160]
L0001  cbz      w8, L0003
L0002  b        ActorEntity::UpdateHeroFrozenState
L0003  ret

; 97925  ActorEntity::AddSkillCaster()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x6b3]
L0005  ldr      x21, [x21, #0xc10]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xc10]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x6b3]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  bl       ext_00064
L0016  str      x0, [x19, #0x228]
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldp      x21, x20, [sp], #0x20
L0019  ret

; 97926  ActorEntity::Destroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x6b4]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0029
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xbc8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xbd0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xbd8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xc18]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xc20]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xc28]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xb80]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x20, #0x6b4]
L0029  ldrb     w8, [x19, #0x1a0]
L0030  cbnz     w8, L0110
L0031  ldrb     w8, [x19, #0x218]
L0032  cbnz     w8, L0110
L0033  ldr      x8, [x19]
L0034  mov      w9, #1
L0035  strb     w9, [x19, #0x218]
L0036  adrp     x20, ext_00001
L0037  ldr      x9, [x8, #0x368]
L0038  ldr      x1, [x8, #0x370]
L0039  ldr      x20, [x20, #0xb80]
L0040  mov      x0, x19
L0041  blr      x9
L0042  mov      x0, x19
L0043  bl       ActorEntity::BeforeDestroyAllCmpt
L0044  mov      x0, x19
L0045  bl       ActorEntity::DestroyAllCmpt
L0046  ldr      x0, [x20]
L0047  bl       ext_00030
L0048  cbz      x0, L0113
L0049  adrp     x8, ext_00001
L0050  ldr      x8, [x8, #0xc18]
L0051  ldr      x1, [x19, #0x200]
L0052  adrp     x20, ext_00001
L0053  ldr      x2, [x8]
L0054  ldr      x20, [x20, #0xc28]
L0055  bl       ext_00065
L0056  mov      x0, x19
L0057  mov      x1, xzr
L0058  str      xzr, [x19, #0x200]
L0059  bl       Entity::ClearWhenInPool
L0060  ldr      x0, [x20]
L0061  bl       ext_00030
L0062  cbz      x0, L0113
L0063  adrp     x8, ext_00001
L0064  ldr      x8, [x8, #0xc20]
L0065  ldr      x1, [x19, #0x50]
L0066  ldr      x2, [x8]
L0067  bl       ext_00065
L0068  ldrb     w8, [x19, #0x160]
L0069  mov      w9, #1
L0070  strb     w9, [x19, #0x1a0]
L0071  strb     wzr, [x19, #0x218]
L0072  cbz      w8, L0076
L0073  mov      x0, x19
L0074  strb     wzr, [x19, #0x160]
L0075  bl       ActorEntity::UpdateHeroFrozenState
L0076  ldr      x8, [x19, #0x78]
L0077  strb     wzr, [x19, #0x161]
L0078  cbz      x8, L0082
L0079  ldrb     w8, [x8, #0x1a0]
L0080  cbnz     w8, L0082
L0081  str      xzr, [x19, #0x78]
L0082  ldr      x0, [x19, #0x108]
L0083  str      xzr, [x19, #0x50]
L0084  cbz      x0, L0113
L0085  adrp     x8, ext_00001
L0086  ldr      x8, [x8, #0xbc8]
L0087  ldr      x1, [x8]
L0088  bl       ext_00061
L0089  ldr      x0, [x19, #0x110]
L0090  cbz      x0, L0113
L0091  adrp     x8, ext_00001
L0092  ldr      x8, [x8, #0xbd0]
L0093  ldr      x1, [x8]
L0094  bl       ext_00062
L0095  ldr      x0, [x19, #0x118]
L0096  cbz      x0, L0113
L0097  adrp     x8, ext_00001
L0098  ldr      x8, [x8, #0xbd8]
L0099  ldr      x1, [x8]
L0100  bl       ext_00063
L0101  ldr      x8, [x19, #0x10]
L0102  strb     wzr, [x19, #0x130]
L0103  cbz      x8, L0113
L0104  ldr      x0, [x8, #0x58]
L0105  cbz      x0, L0113
L0106  add      x1, x19, #0x120
L0107  mov      x2, xzr
L0108  bl       FTimerMgr::DestroyTimer
L0109  str      xzr, [x19, #0x128]
L0110  ldp      x19, x30, [sp, #0x10]
L0111  ldr      x20, [sp], #0x20
L0112  ret
L0113  bl       ext_00011

; 97927  ActorEntity::CallFixedUpdate(deltaTime)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x6b5]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xb08]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xba0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xba8]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0x6b5]
L0020  ldrb     w8, [x20, #0x1a0]
L0021  cbnz     w8, L0024
L0022  ldrb     w8, [x20, #0x218]
L0023  cbz      w8, L0029
L0024  ldp      x19, x30, [sp, #0x30]
L0025  ldp      x21, x20, [sp, #0x20]
L0026  ldp      x23, x22, [sp, #0x10]
L0027  ldr      x24, [sp], #0x40
L0028  ret
L0029  ldr      w8, [x20, #0x84]
L0030  cmp      w8, #4
L0031  b.ne     L0059
L0032  ldr      w8, [x20, #0x84]
L0033  cmp      w8, #4
L0034  b.ne     L0024
L0035  adrp     x8, ext_00001
L0036  ldr      x8, [x8, #0xb08]
L0037  mov      x0, x20
L0038  ldr      x1, [x8]
L0039  bl       ext_00051
L0040  cbz      x0, L0024
L0041  ldrb     w8, [x0, #0x18]
L0042  mov      x20, x0
L0043  cbnz     w8, L0050
L0044  ldr      x8, [x20]
L0045  mov      x0, x20
L0046  ldp      x9, x1, [x8, #0x198]
L0047  blr      x9
L0048  mov      w8, #1
L0049  strb     w8, [x20, #0x18]
L0050  ldr      x8, [x20]
L0051  mov      x0, x20
L0052  mov      x1, x19
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x3, x2, [x8, #0x1a8]
L0055  ldp      x21, x20, [sp, #0x20]
L0056  ldp      x23, x22, [sp, #0x10]
L0057  ldr      x24, [sp], #0x40
L0058  br       x3
L0059  ldr      x0, [x20, #0x208]
L0060  cbz      x0, L0088
L0061  adrp     x23, ext_00001
L0062  ldr      x23, [x23, #0xba8]
L0063  mov      w21, wzr
L0064  mov      w24, #1
L0065  ldr      w8, [x0, #0x18]
L0066  cmp      w21, w8
L0067  b.ge     L0089
L0068  ldr      x2, [x23]
L0069  mov      w1, w21
L0070  bl       ext_00039
L0071  cbz      x0, L0088
L0072  ldrb     w8, [x0, #0x18]
L0073  mov      x22, x0
L0074  cbnz     w8, L0080
L0075  ldr      x8, [x22]
L0076  mov      x0, x22
L0077  ldp      x9, x1, [x8, #0x198]
L0078  blr      x9
L0079  strb     w24, [x22, #0x18]
L0080  ldr      x8, [x22]
L0081  mov      x0, x22
L0082  mov      x1, x19
L0083  ldp      x9, x2, [x8, #0x1a8]
L0084  blr      x9
L0085  ldr      x0, [x20, #0x208]
L0086  add      w21, w21, #1
L0087  cbnz     x0, L0065
L0088  bl       ext_00011
L0089  ldr      x8, [x20]
L0090  mov      x0, x20
L0091  ldp      x19, x30, [sp, #0x30]
L0092  ldp      x21, x20, [sp, #0x20]
L0093  ldr      x2, [x8, #0x358]
L0094  ldr      x1, [x8, #0x360]
L0095  ldp      x23, x22, [sp, #0x10]
L0096  ldr      x24, [sp], #0x40
L0097  br       x2

; 97928  ActorEntity::OnCreate(createData)
L0000  mov      w0, #1
L0001  ret

; 97929  ActorEntity::OnEnterMap()
L0000  mov      w0, #1
L0001  ret

; 97930  ActorEntity::OnInitActorAttr()
L0000  mov      w0, #1
L0001  ret

; 97931  ActorEntity::InitModelAttr()
L0000  ret

; 97932  ActorEntity::OnUpdate()
L0000  ret

; 97933  ActorEntity::OnDestroy()
L0000  ret

; 97934  ActorEntity::RecordDamage(damage)
L0000  ret

; 97935  ActorEntity::RecordShield(damage)
L0000  ret

; 97936  ActorEntity::RecordHealing(damage)
L0000  ret

; 97937  ActorEntity::RecordDamageTaken(damage)
L0000  ret

; 97938  ActorEntity::get_SkillCaster()
L0000  ldr      x0, [x0, #0x228]
L0001  ret

; 97939  ActorEntity::set_SkillCaster(value)
L0000  str      x1, [x0, #0x228]
L0001  ret

; 97940  ActorEntity::GetCurTarget(skillId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x6b6]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xc30]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x6b6]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x140]
L0015  cbz      x0, L0027
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0xc30]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_00032
L0022  ldr      x0, [sp, #8]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  add      sp, sp, #0x30
L0026  ret
L0027  bl       ext_00011

; 97941  ActorEntity::ProcessLibrarySkill(skillId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x6b7]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  str      w1, [sp, #0xc]
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xc38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00018
L0013  ldr      x0, [x0, #0xb50]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0x498]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xc40]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xc48]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0x6b7]
L0026  ldr      x8, [x20, #0x228]
L0027  cbz      x8, L0118
L0028  adrp     x8, ext_00001
L0029  ldr      x8, [x8, #0xc40]
L0030  ldr      x0, [x8]
L0031  bl       ext_00030
L0032  cbz      x0, L0122
L0033  mov      w1, w19
L0034  mov      x2, xzr
L0035  bl       SkillConfigMgr::GetSkillBaseConfig
L0036  cbz      x0, L0074
L0037  adrp     x21, ext_00001
L0038  ldrb     w8, [x0, #0x24]
L0039  ldr      x21, [x21, #0xc38]
L0040  cbz      w8, L0052
L0041  cmp      w8, #1
L0042  b.ne     L0118
L0043  ldr      x0, [x20, #0x228]
L0044  cbz      x0, L0122
L0045  mov      w3, #1
L0046  mov      w1, w19
L0047  mov      x2, xzr
L0048  mov      w4, wzr
L0049  mov      x5, xzr
L0050  mov      x6, xzr
L0051  bl       SkillCaster::PlaySkill
L0052  ldr      x8, [x20]
L0053  mov      x0, x20
L0054  ldp      x9, x1, [x8, #0x1e8]
L0055  blr      x9
L0056  cmp      w0, #1
L0057  b.eq     L0064
L0058  ldr      x8, [x20]
L0059  mov      x0, x20
L0060  ldp      x9, x1, [x8, #0x1e8]
L0061  blr      x9
L0062  cmp      w0, #5
L0063  b.ne     L0118
L0064  ldr      x1, [x21]
L0065  mov      x0, x20
L0066  bl       ext_00051
L0067  cbz      x0, L0122
L0068  mov      w1, w19
L0069  ldp      x19, x30, [sp, #0x20]
L0070  ldp      x21, x20, [sp, #0x10]
L0071  mov      x2, xzr
L0072  add      sp, sp, #0x30
L0073  b        HeroAttackCmpt::set_MainSkillID
L0074  adrp     x19, ext_00001
L0075  adrp     x20, ext_00018
L0076  ldr      x19, [x19, #0xc48]
L0077  ldr      x20, [x20, #0xb50]
L0078  add      x0, sp, #0xc
L0079  mov      x1, xzr
L0080  bl       ext_00066
L0081  ldr      x8, [x19]
L0082  mov      x1, x0
L0083  mov      x2, xzr
L0084  mov      x0, x8
L0085  bl       ext_00067
L0086  ldr      x20, [x20]
L0087  mov      x19, x0
L0088  ldr      x8, [x20, #0x38]
L0089  cbnz     x8, L0093
L0090  mov      x0, x20
L0091  bl       ext_00068
L0092  ldr      x8, [x20, #0x38]
L0093  ldr      x0, [x8, #0x10]
L0094  ldrb     w8, [x0, #0x135]
L0095  tbnz     w8, #0, L0097
L0096  bl       ext_00069
L0097  ldr      w8, [x0, #0xe0]
L0098  cbnz     w8, L0100
L0099  bl       ext_00016
L0100  ldr      x8, [x20, #0x38]
L0101  adrp     x20, ext_00023
L0102  ldr      x0, [x8, #0x10]
L0103  ldrb     w8, [x0, #0x135]
L0104  ldr      x20, [x20, #0x498]
L0105  tbnz     w8, #0, L0107
L0106  bl       ext_00069
L0107  ldr      x8, [x20]
L0108  ldr      x9, [x0, #0xb8]
L0109  ldr      w10, [x8, #0xe0]
L0110  ldr      x20, [x9]
L0111  cbnz     w10, L0114
L0112  mov      x0, x8
L0113  bl       ext_00016
L0114  mov      x0, x19
L0115  mov      x1, x20
L0116  mov      x2, xzr
L0117  bl       ext_00070
L0118  ldp      x19, x30, [sp, #0x20]
L0119  ldp      x21, x20, [sp, #0x10]
L0120  add      sp, sp, #0x30
L0121  ret
L0122  bl       ext_00011

; 97942  ActorEntity::RemoversLibrarySkill(skillId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x6b8]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  str      w1, [sp, #0xc]
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00018
L0010  ldr      x0, [x0, #0xb50]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x498]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xc40]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xc48]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0x6b8]
L0023  ldr      x8, [x20, #0x228]
L0024  cbz      x8, L0089
L0025  adrp     x8, ext_00001
L0026  ldr      x8, [x8, #0xc40]
L0027  ldr      x0, [x8]
L0028  bl       ext_00030
L0029  cbz      x0, L0093
L0030  mov      w1, w19
L0031  mov      x2, xzr
L0032  bl       SkillConfigMgr::GetSkillBaseConfig
L0033  cbz      x0, L0045
L0034  ldrb     w8, [x0, #0x24]
L0035  cmp      w8, #1
L0036  b.ne     L0089
L0037  ldr      x0, [x20, #0x228]
L0038  cbz      x0, L0093
L0039  mov      w1, w19
L0040  ldp      x19, x30, [sp, #0x20]
L0041  ldp      x21, x20, [sp, #0x10]
L0042  mov      x2, xzr
L0043  add      sp, sp, #0x30
L0044  b        SkillCaster::StopAttachSkill
L0045  adrp     x19, ext_00001
L0046  adrp     x20, ext_00018
L0047  ldr      x19, [x19, #0xc48]
L0048  ldr      x20, [x20, #0xb50]
L0049  add      x0, sp, #0xc
L0050  mov      x1, xzr
L0051  bl       ext_00066
L0052  ldr      x8, [x19]
L0053  mov      x1, x0
L0054  mov      x2, xzr
L0055  mov      x0, x8
L0056  bl       ext_00067
L0057  ldr      x20, [x20]
L0058  mov      x19, x0
L0059  ldr      x8, [x20, #0x38]
L0060  cbnz     x8, L0064
L0061  mov      x0, x20
L0062  bl       ext_00068
L0063  ldr      x8, [x20, #0x38]
L0064  ldr      x0, [x8, #0x10]
L0065  ldrb     w8, [x0, #0x135]
L0066  tbnz     w8, #0, L0068
L0067  bl       ext_00069
L0068  ldr      w8, [x0, #0xe0]
L0069  cbnz     w8, L0071
L0070  bl       ext_00016
L0071  ldr      x8, [x20, #0x38]
L0072  adrp     x20, ext_00023
L0073  ldr      x0, [x8, #0x10]
L0074  ldrb     w8, [x0, #0x135]
L0075  ldr      x20, [x20, #0x498]
L0076  tbnz     w8, #0, L0078
L0077  bl       ext_00069
L0078  ldr      x8, [x20]
L0079  ldr      x9, [x0, #0xb8]
L0080  ldr      w10, [x8, #0xe0]
L0081  ldr      x20, [x9]
L0082  cbnz     w10, L0085
L0083  mov      x0, x8
L0084  bl       ext_00016
L0085  mov      x0, x19
L0086  mov      x1, x20
L0087  mov      x2, xzr
L0088  bl       ext_00070
L0089  ldp      x19, x30, [sp, #0x20]
L0090  ldp      x21, x20, [sp, #0x10]
L0091  add      sp, sp, #0x30
L0092  ret
L0093  bl       ext_00011

; 97943  ActorEntity::UpdateHeroFrozenState()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x6b9]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x9b8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x6b9]
L0011  ldr      x8, [x19, #0xa0]
L0012  cbz      x8, L0036
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x9b8]
L0015  ldr      x0, [x8]
L0016  bl       ext_00030
L0017  cbz      x0, L0044
L0018  mov      w1, #0x212
L0019  mov      x2, xzr
L0020  bl       ParamConfigMgr::GetIntParam
L0021  ldr      x8, [x19, #0xa0]
L0022  cbz      x8, L0044
L0023  ldrb     w9, [x19, #0x160]
L0024  mov      w1, w0
L0025  cbz      w9, L0039
L0026  mov      x2, x19
L0027  ldp      x19, x30, [sp, #0x10]
L0028  mov      x0, x8
L0029  mov      w3, wzr
L0030  mov      w4, wzr
L0031  mov      w5, wzr
L0032  mov      w6, wzr
L0033  mov      x7, xzr
L0034  ldr      x20, [sp], #0x20
L0035  b        BuffManger::AddBuff
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldr      x20, [sp], #0x20
L0038  ret
L0039  ldp      x19, x30, [sp, #0x10]
L0040  mov      x0, x8
L0041  mov      x2, xzr
L0042  ldr      x20, [sp], #0x20
L0043  b        BuffManger::RmvBuff
L0044  bl       ext_00011

; 97944  ActorEntity::IsMaxComposeLv()
L0000  mov      w0, #1
L0001  ret

; 97945  ActorEntity::CheckSetBuffStateId(buffStateId)
L0000  ldr      x0, [x0, #0xa0]
L0001  cbz      x0, L0004
L0002  mov      x2, xzr
L0003  b        BuffManger::IsBuffStateSet
L0004  ret

; 97946  ActorEntity::CanHit()
L0000  ldr      w8, [x0, #0x84]
L0001  cmp      w8, #7
L0002  b.ne     L0005
L0003  mov      w0, wzr
L0004  ret
L0005  ldr      x8, [x0, #0xa0]
L0006  cbz      x8, L0011
L0007  ldrb     w8, [x8, #0xa8]
L0008  cmp      w8, #0
L0009  cset     w0, eq
L0010  ret
L0011  mov      w0, #1
L0012  ret

; 97947  ActorEntity::CheckDieBySummoner()
L0000  ldrb     w8, [x0, #0x81]
L0001  cbz      w8, L0011
L0002  ldr      x8, [x0, #0x78]
L0003  cbz      x8, L0009
L0004  ldrb     w9, [x8, #0x1a0]
L0005  cbnz     w9, L0009
L0006  ldr      w8, [x8, #0x84]
L0007  cmp      w8, #4
L0008  b.ne     L0011
L0009  mov      w0, #1
L0010  ret
L0011  mov      w0, wzr
L0012  ret

; 97948  ActorEntity::TriggerDie(isCheckLockHp)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x6ba]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xa50]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x6ba]
L0013  adrp     x22, ext_00001
L0014  ldr      x22, [x22, #0xa50]
L0015  strb     wzr, [sp, #0xc]
L0016  tbz      w20, #0, L0088
L0017  ldr      x0, [x19, #0xa0]
L0018  cbz      x0, L0088
L0019  add      x1, sp, #0xc
L0020  mov      x2, xzr
L0021  bl       BuffManger::LiveAndDieTogetherCanLockHp
L0022  tbz      w0, #0, L0088
L0023  ldr      x20, [x19, #0x188]
L0024  cbz      x20, L0168
L0025  mov      x0, x20
L0026  mov      x1, xzr
L0027  bl       ActorData::FixMaxHpForLockHp
L0028  mov      x2, x0
L0029  mov      x3, x1
L0030  mov      x0, x20
L0031  mov      x1, x2
L0032  mov      x2, x3
L0033  mov      x3, xzr
L0034  bl       ActorData::set_HP
L0035  ldr      x0, [x19, #0x188]
L0036  cbz      x0, L0168
L0037  mov      w1, #1
L0038  mov      x2, xzr
L0039  bl       ActorData::set_HpCount
L0040  ldr      x0, [x22]
L0041  ldr      x20, [x19, #0x188]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_00016
L0045  mov      w0, wzr
L0046  mov      x1, xzr
L0047  bl       Int128::op_Implicit
L0048  cbz      x20, L0168
L0049  mov      x2, x0
L0050  mov      x3, x1
L0051  mov      x0, x20
L0052  mov      x1, x2
L0053  mov      x2, x3
L0054  mov      x3, xzr
L0055  bl       ActorData::set_Shield
L0056  ldr      x8, [x19, #0x188]
L0057  cbz      x8, L0168
L0058  ldp      x20, x21, [x8, #0x58]
L0059  mov      w0, wzr
L0060  mov      x1, xzr
L0061  bl       Int128::op_Implicit
L0062  mov      x2, x0
L0063  mov      x3, x1
L0064  mov      x0, x20
L0065  mov      x1, x21
L0066  mov      x4, xzr
L0067  bl       Int128::op_GreaterThan
L0068  mov      w8, w0
L0069  mov      w0, wzr
L0070  tbz      w8, #0, L0164
L0071  ldr      x0, [x22]
L0072  ldr      x19, [x19, #0x188]
L0073  ldr      w8, [x0, #0xe0]
L0074  cbnz     w8, L0076
L0075  bl       ext_00016
L0076  mov      w0, wzr
L0077  mov      x1, xzr
L0078  bl       Int128::op_Implicit
L0079  cbz      x19, L0168
L0080  mov      x2, x0
L0081  mov      x3, x1
L0082  mov      x0, x19
L0083  mov      x1, x2
L0084  mov      x2, x3
L0085  mov      x3, xzr
L0086  bl       ActorData::set_TempHp
L0087  b        L0163
L0088  ldr      w8, [x19, #0x84]
L0089  cmp      w8, #4
L0090  b.ne     L0093
L0091  mov      w0, #1
L0092  b        L0164
L0093  ldrb     w8, [sp, #0xc]
L0094  cbnz     w8, L0163
L0095  mov      w1, #0xa
L0096  mov      x0, x19
L0097  mov      x2, xzr
L0098  bl       ActorEntityEventHelper::SendStateEvent
L0099  tbz      w0, #0, L0163
L0100  ldr      x0, [x22]
L0101  ldr      x20, [x19, #0x188]
L0102  ldr      w8, [x0, #0xe0]
L0103  cbnz     w8, L0105
L0104  bl       ext_00016
L0105  mov      w0, wzr
L0106  mov      x1, xzr
L0107  bl       Int128::op_Implicit
L0108  cbz      x20, L0168
L0109  mov      x2, x0
L0110  mov      x3, x1
L0111  mov      x0, x20
L0112  mov      x1, x2
L0113  mov      x2, x3
L0114  mov      x3, xzr
L0115  bl       ActorData::set_HP
L0116  ldr      x0, [x19, #0x188]
L0117  cbz      x0, L0168
L0118  mov      w1, wzr
L0119  mov      x2, xzr
L0120  bl       ActorData::set_HpCount
L0121  ldr      x20, [x19, #0x188]
L0122  mov      w0, wzr
L0123  mov      x1, xzr
L0124  bl       Int128::op_Implicit
L0125  cbz      x20, L0168
L0126  mov      x2, x0
L0127  mov      x3, x1
L0128  mov      x0, x20
L0129  mov      x1, x2
L0130  mov      x2, x3
L0131  mov      x3, xzr
L0132  bl       ActorData::set_Shield
L0133  ldr      x8, [x19, #0x188]
L0134  cbz      x8, L0168
L0135  ldp      x20, x21, [x8, #0x58]
L0136  mov      w0, wzr
L0137  mov      x1, xzr
L0138  bl       Int128::op_Implicit
L0139  mov      x2, x0
L0140  mov      x3, x1
L0141  mov      x0, x20
L0142  mov      x1, x21
L0143  mov      x4, xzr
L0144  bl       Int128::op_GreaterThan
L0145  tbz      w0, #0, L0091
L0146  ldr      x0, [x22]
L0147  ldr      x19, [x19, #0x188]
L0148  ldr      w8, [x0, #0xe0]
L0149  cbnz     w8, L0151
L0150  bl       ext_00016
L0151  mov      w0, wzr
L0152  mov      x1, xzr
L0153  bl       Int128::op_Implicit
L0154  cbz      x19, L0168
L0155  mov      x2, x0
L0156  mov      x3, x1
L0157  mov      x0, x19
L0158  mov      x1, x2
L0159  mov      x2, x3
L0160  mov      x3, xzr
L0161  bl       ActorData::set_TempHp
L0162  b        L0091
L0163  mov      w0, wzr
L0164  ldp      x19, x30, [sp, #0x20]
L0165  ldp      x21, x20, [sp, #0x10]
L0166  ldr      x22, [sp], #0x30
L0167  ret
L0168  bl       ext_00011

; 97949  ActorEntity::DebugAttrData(attrSource, actorConfigId)
L0000  ret

; 97950  ActorEntity::DebugAttrData(attrSource, actorConfigId, dataType, addType, value)
L0000  ret

; 97951  ActorEntity::get_TagBuffDic()
L0000  ldr      x0, [x0, #0x240]
L0001  ret

; 97952  ActorEntity::AddTagBuff(tag, addBuffData)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0x6bb]
L0006  mov      x19, x2
L0007  mov      w21, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0042
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xc60]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xc68]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xc70]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xc78]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xc80]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xc88]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0xc90]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0xc98]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00001
L0035  ldr      x0, [x0, #0xca0]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00001
L0038  ldr      x0, [x0, #0xca8]
L0039  bl       ext_00002
L0040  mov      w8, #1
L0041  strb     w8, [x22, #0x6bb]
L0042  str      xzr, [sp, #8]
L0043  ldr      x8, [x20, #0x90]
L0044  cbz      x8, L0196
L0045  ldr      x8, [x8, #0x58]
L0046  cbz      x8, L0196
L0047  ldr      x0, [x20, #0x240]
L0048  cbz      x0, L0201
L0049  adrp     x8, ext_00001
L0050  ldr      x8, [x8, #0xc68]
L0051  add      x2, sp, #8
L0052  mov      w1, w21
L0053  ldr      x3, [x8]
L0054  bl       ext_00071
L0055  tbz      w0, #0, L0065
L0056  ldr      x0, [sp, #8]
L0057  cbz      x0, L0201
L0058  adrp     x8, ext_00001
L0059  ldr      x8, [x8, #0xc88]
L0060  mov      x1, x19
L0061  ldr      x2, [x8]
L0062  bl       ext_00072
L0063  tbz      w0, #0, L0084
L0064  b        L0196
L0065  adrp     x8, ext_00001
L0066  ldr      x8, [x8, #0xca8]
L0067  adrp     x22, ext_00001
L0068  ldr      x0, [x8]
L0069  ldr      x22, [x22, #0xc90]
L0070  bl       ext_00004
L0071  ldr      x2, [x22]
L0072  mov      w1, #1
L0073  mov      x22, x0
L0074  bl       ext_00073
L0075  str      x22, [sp, #8]
L0076  ldr      x0, [x20, #0x240]
L0077  cbz      x0, L0201
L0078  adrp     x8, ext_00001
L0079  ldr      x8, [x8, #0xc60]
L0080  mov      w1, w21
L0081  mov      x2, x22
L0082  ldr      x3, [x8]
L0083  bl       ext_00074
L0084  ldr      x0, [sp, #8]
L0085  cbz      x0, L0201
L0086  adrp     x9, ext_00001
L0087  ldr      x9, [x9, #0xc80]
L0088  ldr      w10, [x0, #0x1c]
L0089  ldr      x8, [x0, #0x10]
L0090  ldr      x9, [x9]
L0091  add      w10, w10, #1
L0092  str      w10, [x0, #0x1c]
L0093  cbz      x8, L0201
L0094  ldrsw    x10, [x0, #0x18]
L0095  ldr      w11, [x8, #0x18]
L0096  cmp      w10, w11
L0097  b.hs     L0103
L0098  add      w9, w10, #1
L0099  add      x8, x8, x10, lsl #3
L0100  str      w9, [x0, #0x18]
L0101  str      x19, [x8, #0x20]
L0102  b        L0108
L0103  ldr      x8, [x9, #0x20]
L0104  mov      x1, x19
L0105  ldr      x8, [x8, #0xc0]
L0106  ldr      x2, [x8, #0x70]
L0107  bl       ext_00075
L0108  adrp     x8, ext_00001
L0109  adrp     x22, ext_00001
L0110  adrp     x24, ext_00001
L0111  ldr      x8, [x8, #0xc70]
L0112  ldr      x22, [x22, #0xc78]
L0113  ldr      x24, [x24, #0xca0]
L0114  and      w9, w21, #0xff
L0115  cmp      w9, #6
L0116  b.eq     L0130
L0117  cbnz     w9, L0160
L0118  ldr      x8, [x20, #0x90]
L0119  cbz      x8, L0201
L0120  ldr      x8, [x8, #0x58]
L0121  cbz      x8, L0201
L0122  ldr      w3, [x8, #0x98]
L0123  cmp      w3, #1
L0124  b.lt     L0196
L0125  mov      x0, x20
L0126  mov      x1, x20
L0127  mov      x2, x19
L0128  bl       ActorEntity::AddBuffByGongFaCount
L0129  b        L0196
L0130  ldr      x9, [x20, #0x90]
L0131  cbz      x9, L0201
L0132  ldr      x9, [x9, #0x58]
L0133  cbz      x9, L0201
L0134  ldr      x0, [x9, #0x88]
L0135  cbz      x0, L0201
L0136  ldr      x1, [x8]
L0137  bl       ext_00076
L0138  ldr      x1, [x22]
L0139  bl       ext_00077
L0140  cbz      x0, L0201
L0141  ldr      w8, [x0, #0x18]
L0142  mov      x21, x0
L0143  cmp      w8, #1
L0144  b.lt     L0196
L0145  mov      w22, wzr
L0146  ldr      x2, [x24]
L0147  mov      x0, x21
L0148  mov      w1, w22
L0149  bl       ext_00078
L0150  mov      w2, w0
L0151  mov      x0, x20
L0152  mov      x1, x20
L0153  mov      x3, x19
L0154  bl       ActorEntity::AddBuffByGongFaTag
L0155  ldr      w8, [x21, #0x18]
L0156  add      w22, w22, #1
L0157  cmp      w22, w8
L0158  b.lt     L0146
L0159  b        L0196
L0160  ldr      x9, [x20, #0x90]
L0161  cbz      x9, L0201
L0162  ldr      x9, [x9, #0x58]
L0163  cbz      x9, L0201
L0164  ldr      x0, [x9, #0x88]
L0165  cbz      x0, L0201
L0166  ldr      x1, [x8]
L0167  bl       ext_00076
L0168  ldr      x1, [x22]
L0169  bl       ext_00077
L0170  cbz      x0, L0201
L0171  ldr      w8, [x0, #0x18]
L0172  mov      x22, x0
L0173  cmp      w8, #1
L0174  b.lt     L0196
L0175  mov      w23, wzr
L0176  ldr      x2, [x24]
L0177  mov      x0, x22
L0178  mov      w1, w23
L0179  bl       ext_00078
L0180  and      w8, w0, #0xff
L0181  cmp      w8, w21, uxtb
L0182  b.ne     L0192
L0183  ldr      x2, [x24]
L0184  mov      x0, x22
L0185  mov      w1, w23
L0186  bl       ext_00078
L0187  mov      w2, w0
L0188  mov      x0, x20
L0189  mov      x1, x20
L0190  mov      x3, x19
L0191  bl       ActorEntity::AddBuffByGongFaTag
L0192  ldr      w8, [x22, #0x18]
L0193  add      w23, w23, #1
L0194  cmp      w23, w8
L0195  b.lt     L0176
L0196  ldp      x19, x30, [sp, #0x30]
L0197  ldp      x21, x20, [sp, #0x20]
L0198  ldp      x23, x22, [sp, #0x10]
L0199  ldr      x24, [sp], #0x40
L0200  ret
L0201  bl       ext_00011

; 97953  ActorEntity::AddBuffByGongFaTag(actorEntity, gongFaTag, addBuffData)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x6bc]
L0006  mov      x20, x3
L0007  mov      w19, w2
L0008  mov      x22, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xcb0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xcb8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0x6bc]
L0019  cbz      x20, L0075
L0020  ldr      w8, [x20, #0x14]
L0021  cmp      w8, #1
L0022  b.eq     L0033
L0023  cbnz     w8, L0070
L0024  ldr      w3, [x20, #0x10]
L0025  mov      x0, x21
L0026  mov      x1, x22
L0027  mov      w2, w19
L0028  ldp      x19, x30, [sp, #0x30]
L0029  ldp      x21, x20, [sp, #0x20]
L0030  ldp      x23, x22, [sp, #0x10]
L0031  ldr      x24, [sp], #0x40
L0032  b        ActorEntity::AddBuffByGongFaTag
L0033  cbz      x22, L0075
L0034  ldr      x8, [x22, #0x10]
L0035  cbz      x8, L0075
L0036  ldr      x0, [x8, #0x40]
L0037  cbz      x0, L0075
L0038  ldrb     w5, [x22, #0x89]
L0039  ldr      w1, [x22, #0x58]
L0040  mov      w2, wzr
L0041  mov      w3, wzr
L0042  mov      w4, wzr
L0043  mov      x6, xzr
L0044  bl       ActorEntityMgr::GetAllActorsBySide
L0045  ldrb     w2, [x22, #0x89]
L0046  mov      x1, x22
L0047  mov      x3, xzr
L0048  bl       BuffFuncHelper::GetSamePlayerActors
L0049  cbz      x0, L0075
L0050  ldr      w8, [x0, #0x18]
L0051  mov      x22, x0
L0052  cmp      w8, #1
L0053  b.lt     L0070
L0054  adrp     x24, ext_00001
L0055  ldr      x24, [x24, #0xcb8]
L0056  mov      w23, wzr
L0057  ldr      x2, [x24]
L0058  mov      x0, x22
L0059  mov      w1, w23
L0060  bl       ext_00039
L0061  ldr      w3, [x20, #0x10]
L0062  mov      x1, x0
L0063  mov      x0, x21
L0064  mov      w2, w19
L0065  bl       ActorEntity::AddBuffByGongFaTag
L0066  ldr      w8, [x22, #0x18]
L0067  add      w23, w23, #1
L0068  cmp      w23, w8
L0069  b.lt     L0057
L0070  ldp      x19, x30, [sp, #0x30]
L0071  ldp      x21, x20, [sp, #0x20]
L0072  ldp      x23, x22, [sp, #0x10]
L0073  ldr      x24, [sp], #0x40
L0074  ret
L0075  bl       ext_00011

; 97954  ActorEntity::AddBuffByGongFaCount(actorEntity, addBuffData, gongFaCount)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x6bd]
L0006  mov      w19, w3
L0007  mov      x20, x2
L0008  mov      x22, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xcb0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xcb8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0x6bd]
L0019  cbz      x20, L0075
L0020  ldr      w8, [x20, #0x14]
L0021  cmp      w8, #1
L0022  b.eq     L0033
L0023  cbnz     w8, L0070
L0024  ldr      w2, [x20, #0x10]
L0025  mov      x0, x21
L0026  mov      x1, x22
L0027  mov      w3, w19
L0028  ldp      x19, x30, [sp, #0x30]
L0029  ldp      x21, x20, [sp, #0x20]
L0030  ldp      x23, x22, [sp, #0x10]
L0031  ldr      x24, [sp], #0x40
L0032  b        ActorEntity::AddBuffByGongFaCount
L0033  cbz      x22, L0075
L0034  ldr      x8, [x22, #0x10]
L0035  cbz      x8, L0075
L0036  ldr      x0, [x8, #0x40]
L0037  cbz      x0, L0075
L0038  ldr      w1, [x22, #0x58]
L0039  mov      w5, #1
L0040  mov      w2, wzr
L0041  mov      w3, wzr
L0042  mov      w4, wzr
L0043  mov      x6, xzr
L0044  bl       ActorEntityMgr::GetAllActorsBySide
L0045  mov      w2, #1
L0046  mov      x1, x22
L0047  mov      x3, xzr
L0048  bl       BuffFuncHelper::GetSamePlayerActors
L0049  cbz      x0, L0075
L0050  ldr      w8, [x0, #0x18]
L0051  mov      x22, x0
L0052  cmp      w8, #1
L0053  b.lt     L0070
L0054  adrp     x24, ext_00001
L0055  ldr      x24, [x24, #0xcb8]
L0056  mov      w23, wzr
L0057  ldr      x2, [x24]
L0058  mov      x0, x22
L0059  mov      w1, w23
L0060  bl       ext_00039
L0061  ldr      w2, [x20, #0x10]
L0062  mov      x1, x0
L0063  mov      x0, x21
L0064  mov      w3, w19
L0065  bl       ActorEntity::AddBuffByGongFaCount
L0066  ldr      w8, [x22, #0x18]
L0067  add      w23, w23, #1
L0068  cmp      w23, w8
L0069  b.lt     L0057
L0070  ldp      x19, x30, [sp, #0x30]
L0071  ldp      x21, x20, [sp, #0x20]
L0072  ldp      x23, x22, [sp, #0x10]
L0073  ldr      x24, [sp], #0x40
L0074  ret
L0075  bl       ext_00011

; 97955  ActorEntity::AddBuffByGongFaTag(actorEntity, gongFaTag, buffID)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0x6be]
L0005  mov      w19, w3
L0006  mov      w22, w2
L0007  mov      x20, x1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xcc0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0x6be]
L0015  ldr      x8, [x21, #0x90]
L0016  cbz      x8, L0034
L0017  ldr      x8, [x8, #0x58]
L0018  cbz      x8, L0034
L0019  ldr      x0, [x8, #0x88]
L0020  cbz      x0, L0034
L0021  adrp     x8, ext_00001
L0022  ldr      x8, [x8, #0xcc0]
L0023  mov      w1, w22
L0024  ldr      x2, [x8]
L0025  bl       ext_00079
L0026  mov      w3, w0
L0027  mov      x0, x21
L0028  mov      x1, x20
L0029  mov      w2, w19
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  ldp      x23, x22, [sp], #0x30
L0033  b        ActorEntity::AddBuffByGongFaCount
L0034  bl       ext_00011

; 97956  ActorEntity::AddBuffByGongFaCount(actorEntity, buffID, gongFaCount)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0036
L0004  mov      x21, x0
L0005  ldr      x0, [x1, #0xa0]
L0006  mov      x22, x1
L0007  cbz      x0, L0036
L0008  mov      w20, w2
L0009  mov      w1, w2
L0010  mov      x2, xzr
L0011  mov      w19, w3
L0012  bl       BuffManger::GetBuffItem
L0013  ldr      x8, [x22, #0xa0]
L0014  cbz      x8, L0036
L0015  cbz      x0, L0024
L0016  mov      w4, #1
L0017  mov      w6, #1
L0018  mov      x0, x8
L0019  mov      w1, w20
L0020  mov      x2, x21
L0021  mov      w3, wzr
L0022  mov      w5, w19
L0023  b        L0031
L0024  mov      w6, #1
L0025  mov      x0, x8
L0026  mov      w1, w20
L0027  mov      x2, x21
L0028  mov      w3, wzr
L0029  mov      w4, w19
L0030  mov      w5, wzr
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  mov      x7, xzr
L0034  ldr      x22, [sp], #0x30
L0035  b        BuffManger::AddBuff
L0036  bl       ext_00011

; 97957  ActorEntity::AddAttr(attrList)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x6bf]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xcc8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xcd0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xcd8]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0x6bf]
L0020  cbz      x20, L0068
L0021  ldr      x8, [x20, #0x18]
L0022  cbz      x8, L0068
L0023  adrp     x8, ext_00001
L0024  ldr      x8, [x8, #0xcc8]
L0025  adrp     x21, ext_00001
L0026  ldr      x0, [x8]
L0027  ldr      x21, [x21, #0xcd8]
L0028  bl       ext_00004
L0029  ldr      x1, [x21]
L0030  mov      x2, xzr
L0031  mov      x21, x0
L0032  bl       ActorAttrImpactMgr::.ctor
L0033  ldr      w8, [x20, #0x18]
L0034  cmp      w8, #1
L0035  b.lt     L0055
L0036  mov      x23, xzr
L0037  add      x24, x20, #0x20
L0038  cmp      w23, w8
L0039  b.hs     L0074
L0040  cbz      x21, L0073
L0041  ldr      x22, [x24, x23, lsl #3]
L0042  mov      x0, x21
L0043  mov      x2, xzr
L0044  mov      x1, x22
L0045  bl       ActorAttrImpactMgr::AddAttrImpact
L0046  ldr      x8, [x19]
L0047  mov      x0, x19
L0048  ldp      x9, x1, [x8, #0x1a8]
L0049  blr      x9
L0050  cbz      x22, L0073
L0051  ldr      w8, [x20, #0x18]
L0052  add      x23, x23, #1
L0053  cmp      w23, w8
L0054  b.lt     L0038
L0055  ldr      x0, [x19, #0x188]
L0056  cbz      x0, L0073
L0057  mov      x1, x21
L0058  mov      x2, xzr
L0059  bl       ActorData::RegAttrImpact
L0060  ldr      x0, [x19, #0x188]
L0061  cbz      x0, L0073
L0062  ldp      x19, x30, [sp, #0x30]
L0063  ldp      x21, x20, [sp, #0x20]
L0064  ldp      x23, x22, [sp, #0x10]
L0065  mov      x1, xzr
L0066  ldr      x24, [sp], #0x40
L0067  b        ActorData::RefreshAttr
L0068  ldp      x19, x30, [sp, #0x30]
L0069  ldp      x21, x20, [sp, #0x20]
L0070  ldp      x23, x22, [sp, #0x10]
L0071  ldr      x24, [sp], #0x40
L0072  ret
L0073  bl       ext_00011
L0074  bl       ext_00012

; 97958  ActorEntity::AddAttr(attrList)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x6c0]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xcc8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xce0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xce8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xcd0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xcd8]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0x6c0]
L0026  cbz      x20, L0078
L0027  ldr      w8, [x20, #0x18]
L0028  cmp      w8, #1
L0029  b.lt     L0078
L0030  adrp     x8, ext_00001
L0031  ldr      x8, [x8, #0xcc8]
L0032  adrp     x21, ext_00001
L0033  ldr      x0, [x8]
L0034  ldr      x21, [x21, #0xcd8]
L0035  bl       ext_00004
L0036  ldr      x1, [x21]
L0037  mov      x2, xzr
L0038  mov      x21, x0
L0039  bl       ActorAttrImpactMgr::.ctor
L0040  ldr      w8, [x20, #0x18]
L0041  cmp      w8, #1
L0042  b.lt     L0065
L0043  adrp     x24, ext_00001
L0044  ldr      x24, [x24, #0xce8]
L0045  mov      w22, wzr
L0046  ldr      x2, [x24]
L0047  mov      x0, x20
L0048  mov      w1, w22
L0049  bl       ext_00039
L0050  cbz      x21, L0083
L0051  mov      x23, x0
L0052  mov      x0, x21
L0053  mov      x1, x23
L0054  mov      x2, xzr
L0055  bl       ActorAttrImpactMgr::AddAttrImpact
L0056  ldr      x8, [x19]
L0057  mov      x0, x19
L0058  ldp      x9, x1, [x8, #0x1a8]
L0059  blr      x9
L0060  cbz      x23, L0083
L0061  ldr      w8, [x20, #0x18]
L0062  add      w22, w22, #1
L0063  cmp      w22, w8
L0064  b.lt     L0046
L0065  ldr      x0, [x19, #0x188]
L0066  cbz      x0, L0083
L0067  mov      x1, x21
L0068  mov      x2, xzr
L0069  bl       ActorData::RegAttrImpact
L0070  ldr      x0, [x19, #0x188]
L0071  cbz      x0, L0083
L0072  ldp      x19, x30, [sp, #0x30]
L0073  ldp      x21, x20, [sp, #0x20]
L0074  ldp      x23, x22, [sp, #0x10]
L0075  mov      x1, xzr
L0076  ldr      x24, [sp], #0x40
L0077  b        ActorData::RefreshAttr
L0078  ldp      x19, x30, [sp, #0x30]
L0079  ldp      x21, x20, [sp, #0x20]
L0080  ldp      x23, x22, [sp, #0x10]
L0081  ldr      x24, [sp], #0x40
L0082  ret
L0083  bl       ext_00011
