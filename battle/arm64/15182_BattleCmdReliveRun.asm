; 102251  BattleCmdReliveRun::OnRun(player)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0030
L0003  mov      x19, x1
L0004  cbz      x1, L0028
L0005  ldr      x8, [x8, #0x78]
L0006  cbz      x8, L0028
L0007  ldr      x8, [x0, #0x20]
L0008  cbz      x8, L0030
L0009  ldrb     w9, [x8, #0x10]
L0010  cmp      w9, #2
L0011  b.eq     L0020
L0012  cmp      w9, #1
L0013  b.ne     L0025
L0014  ldr      x0, [x19, #0x28]
L0015  cbz      x0, L0030
L0016  ldr      w1, [x8, #0x14]
L0017  mov      x2, xzr
L0018  bl       BattleHeroMgr::ReliveHero
L0019  b        L0025
L0020  ldr      x0, [x19, #0x30]
L0021  cbz      x0, L0030
L0022  ldr      w1, [x8, #0x14]
L0023  mov      x2, xzr
L0024  bl       BattleWarPartnerMgr::ReliveWarPartner
L0025  ldr      w8, [x19, #0xac]
L0026  add      w8, w8, #1
L0027  str      w8, [x19, #0xac]
L0028  ldp      x19, x30, [sp], #0x10
L0029  ret
L0030  bl       ext_00011

; 102252  BattleCmdReliveRun::OnClear()
L0000  ret

; 102253  BattleCmdReliveRun::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xb31]
L0005  ldr      x21, [x21, #0x248]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x248]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb31]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
