; 102232  BattleCmdChangeHero::OnRun(player)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0027
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  mov      x0, x1
L0006  mov      x1, xzr
L0007  bl       BattlePlayer::get_Context
L0008  cbz      x0, L0027
L0009  ldr      x0, [x0, #0x78]
L0010  cbz      x0, L0027
L0011  mov      x1, xzr
L0012  bl       BattleLevelLogic::GetChapterType
L0013  cmp      w0, #0x12
L0014  b.ne     L0018
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x20, [sp], #0x20
L0017  ret
L0018  ldr      x8, [x20, #0x20]
L0019  cbz      x8, L0027
L0020  ldr      x0, [x19, #0x28]
L0021  cbz      x0, L0027
L0022  ldr      w1, [x8, #0x10]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  mov      x2, xzr
L0025  ldr      x20, [sp], #0x20
L0026  b        BattleHeroMgr::ChangeHero
L0027  bl       ext_00011

; 102233  BattleCmdChangeHero::OnClear()
L0000  ret

; 102234  BattleCmdChangeHero::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00202
L0004  ldrb     w8, [x20, #0xb24]
L0005  ldr      x21, [x21, #0xf30]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xf30]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb24]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
