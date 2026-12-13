; 98039  ActorEntityHelper::GetEnemySides(side)
L0000  cmp      w0, #2
L0001  mov      w8, #1
L0002  cinc     w0, w8, ne
L0003  ret

; 98040  ActorEntityHelper::TryMoveState(actor)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  cbz      x0, L0017
L0002  ldr      w8, [x0, #0x84]
L0003  mov      x19, x0
L0004  cmp      w8, #2
L0005  b.ne     L0008
L0006  mov      w0, #1
L0007  b        L0015
L0008  mov      w1, #1
L0009  mov      x0, x19
L0010  mov      x2, xzr
L0011  bl       ActorEntityEventHelper::SendStateEvent
L0012  ldr      w8, [x19, #0x84]
L0013  cmp      w8, #2
L0014  cset     w0, eq
L0015  ldp      x19, x30, [sp], #0x10
L0016  ret
L0017  bl       ext_00011

; 98041  ActorEntityHelper::GetEnemySide(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0007
L0002  ldr      w8, [x0, #0x58]
L0003  mov      w1, #1
L0004  lsl      x0, x8, #0x20
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  bl       ext_00011

; 98042  ActorEntityHelper::GetSelfSide(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0007
L0002  ldr      w8, [x0, #0x58]
L0003  mov      x1, xzr
L0004  lsl      x0, x8, #0x20
L0005  ldr      x30, [sp], #0x10
L0006  ret
L0007  bl       ext_00011

; 98043  ActorEntityHelper::IsMonsterActor(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x0, L0011
L0002  ldrb     w8, [x0, #0x1a0]
L0003  cbz      w8, L0006
L0004  mov      w0, wzr
L0005  b        L0011
L0006  ldr      x8, [x0]
L0007  ldp      x9, x1, [x8, #0x1e8]
L0008  blr      x9
L0009  cmp      w0, #2
L0010  cset     w0, eq
L0011  ldr      x30, [sp], #0x10
L0012  ret

; 98044  ActorEntityHelper::IsBossMonsterActor(actor)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x6dd]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xe20]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x6dd]
L0011  cbz      x19, L0039
L0012  ldrb     w8, [x19, #0x1a0]
L0013  cbnz     w8, L0039
L0014  ldr      x8, [x19]
L0015  mov      x0, x19
L0016  ldp      x9, x1, [x8, #0x1e8]
L0017  blr      x9
L0018  cmp      w0, #2
L0019  b.ne     L0039
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0xe20]
L0022  ldr      x9, [x19]
L0023  ldr      x8, [x8]
L0024  ldrb     w11, [x9, #0x130]
L0025  ldrb     w10, [x8, #0x130]
L0026  cmp      w11, w10
L0027  b.lo     L0043
L0028  ldr      x9, [x9, #0xc8]
L0029  add      x9, x9, x10, lsl #3
L0030  ldur     x9, [x9, #-8]
L0031  cmp      x9, x8
L0032  b.ne     L0043
L0033  ldr      x8, [x19, #0x248]
L0034  cbz      x8, L0043
L0035  ldrb     w8, [x8, #0x28]
L0036  cmp      w8, #2
L0037  cset     w0, eq
L0038  b        L0040
L0039  mov      w0, wzr
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldr      x20, [sp], #0x20
L0042  ret
L0043  bl       ext_00011

; 98045  ActorEntityHelper::IsBossMonsterActor(cfg)
L0000  cbz      x0, L0004
L0001  ldrb     w8, [x0, #0x28]
L0002  cmp      w8, #2
L0003  cset     w0, eq
L0004  ret

; 98046  ActorEntityHelper::IsDied(actor)
L0000  cbz      x0, L0003
L0001  ldrb     w8, [x0, #0x1a0]
L0002  cbz      w8, L0005
L0003  mov      w0, #1
L0004  ret
L0005  ldr      w8, [x0, #0x84]
L0006  cmp      w8, #4
L0007  cset     w0, eq
L0008  ret

; 98047  ActorEntityHelper::CanBeSelectAsTarget(entity)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  cbz      x0, L0018
L0002  ldrb     w8, [x0, #0x1a0]
L0003  mov      x19, x0
L0004  cbnz     w8, L0018
L0005  ldr      w8, [x19, #0x84]
L0006  cmp      w8, #4
L0007  b.eq     L0018
L0008  ldrb     w9, [x19, #0x1a1]
L0009  cbnz     w9, L0018
L0010  cmp      w8, #7
L0011  b.eq     L0018
L0012  ldr      x8, [x19]
L0013  mov      x0, x19
L0014  ldr      x9, [x8, #0x208]
L0015  ldr      x1, [x8, #0x210]
L0016  blr      x9
L0017  tbz      w0, #0, L0021
L0018  mov      w0, wzr
L0019  ldp      x19, x30, [sp], #0x10
L0020  ret
L0021  ldrb     w0, [x19, #0x89]
L0022  b        L0019

; 98048  ActorEntityHelper::ActorDie(actor)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  cbz      x0, L0022
L0002  ldr      x8, [x0, #0x10]
L0003  mov      x19, x0
L0004  cbz      x8, L0022
L0005  ldr      x0, [x8, #0x40]
L0006  cbz      x0, L0022
L0007  mov      x1, x19
L0008  mov      x2, xzr
L0009  bl       ActorEntityMgr::OnActorDied
L0010  ldr      x0, [x19, #0xa0]
L0011  cbz      x0, L0022
L0012  mov      x1, xzr
L0013  bl       BuffManger::OnDied
L0014  mov      w1, #0x7d
L0015  mov      w4, #1
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  mov      w3, wzr
L0019  mov      x5, xzr
L0020  ldp      x19, x30, [sp], #0x10
L0021  b        Entity::SendVisualEvent
L0022  bl       ext_00011

; 98049  ActorEntityHelper::TriggerActorDie(actor)
L0000  cbz      x0, L0003
L0001  mov      w1, #1
L0002  b        ActorEntity::TriggerDie
L0003  str      x30, [sp, #-0x10]!
L0004  bl       ext_00011
