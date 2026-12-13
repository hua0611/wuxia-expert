; 102235  BattleCmdClickDropItem::OnRun(player)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  cbz      x1, L0012
L0002  ldr      x0, [x1, #0x48]
L0003  mov      x19, x1
L0004  cbz      x0, L0012
L0005  mov      x1, xzr
L0006  bl       BattleDropItemMgr::AddCollectScrollNum
L0007  ldr      x0, [x19, #0x48]
L0008  cbz      x0, L0012
L0009  mov      x1, xzr
L0010  ldp      x19, x30, [sp], #0x10
L0011  b        BattleDropItemMgr::ClickDropItem
L0012  bl       ext_00011

; 102236  BattleCmdClickDropItem::OnClear()
L0000  ret

; 102237  BattleCmdClickDropItem::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00202
L0004  ldrb     w8, [x20, #0xb25]
L0005  ldr      x21, [x21, #0xf38]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xf38]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb25]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
