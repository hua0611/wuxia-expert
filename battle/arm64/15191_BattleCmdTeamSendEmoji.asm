; 102290  BattleCmdTeamSendEmoji::OnRun(player)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0009
L0003  mov      x0, x1
L0004  cbz      x1, L0009
L0005  ldr      w1, [x8, #0x10]
L0006  mov      x2, xzr
L0007  ldr      x30, [sp], #0x10
L0008  b        BattlePlayer::TeamSendEmoji
L0009  bl       ext_00011

; 102291  BattleCmdTeamSendEmoji::OnClear()
L0000  ret

; 102292  BattleCmdTeamSendEmoji::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xb3b]
L0005  ldr      x21, [x21, #0x280]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x280]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb3b]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
