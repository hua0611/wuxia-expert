; 102256  BattleCmdReRandSkillRun::OnRun(player)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0018
L0003  cbz      x1, L0016
L0004  ldr      x8, [x8, #0x78]
L0005  cbz      x8, L0016
L0006  ldr      x8, [x0, #0x20]
L0007  cbz      x8, L0018
L0008  ldr      x0, [x1, #0x50]
L0009  cbz      x0, L0018
L0010  ldp      w3, w4, [x8, #0x18]
L0011  ldr      w2, [x8, #0x10]
L0012  ldrb     w1, [x8, #0x14]
L0013  mov      x5, xzr
L0014  ldr      x30, [sp], #0x10
L0015  b        RandomSkillCtrl::RequestReRandSkill
L0016  ldr      x30, [sp], #0x10
L0017  ret
L0018  bl       ext_00011

; 102257  BattleCmdReRandSkillRun::OnClear()
L0000  ret

; 102258  BattleCmdReRandSkillRun::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xb33]
L0005  b        ext_00518
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x258]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb33]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
