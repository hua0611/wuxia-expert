; 102226  BattleCmdAutoAttack::OnRun(player)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0012
L0002  ldr      x8, [x0, #0x20]
L0003  cbz      x8, L0012
L0004  ldr      x0, [x1, #0x28]
L0005  cbz      x0, L0012
L0006  ldrb     w8, [x8, #0x10]
L0007  mov      x2, xzr
L0008  cmp      w8, #0
L0009  cset     w1, ne
L0010  ldr      x30, [sp], #0x10
L0011  b        BattleHeroMgr::SetAutoAtkState
L0012  bl       ext_00011

; 102227  BattleCmdAutoAttack::OnClear()
L0000  ret

; 102228  BattleCmdAutoAttack::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00202
L0004  ldrb     w8, [x20, #0xb22]
L0005  ldr      x21, [x21, #0xf20]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xf20]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb22]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
