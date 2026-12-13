; 102254  BattleCmdReRandomSmallGameWeapon::OnRun(player)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0010
L0003  ldr      x0, [x8, #0x78]
L0004  cbz      x0, L0012
L0005  ldr      x8, [x0]
L0006  ldr      x2, [x8, #0x368]
L0007  ldr      x1, [x8, #0x370]
L0008  ldr      x30, [sp], #0x10
L0009  br       x2
L0010  ldr      x30, [sp], #0x10
L0011  ret
L0012  bl       ext_00011

; 102255  BattleCmdReRandomSmallGameWeapon::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xb32]
L0005  ldr      x21, [x21, #0x250]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x250]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb32]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
