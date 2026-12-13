; 102229  BattleCmdAutoPlaySuperSkill::OnRun(player)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0012
L0003  ldrb     w8, [x8, #0x10]
L0004  cmp      w8, #0
L0005  cset     w8, ne
L0006  cbz      x1, L0012
L0007  ldr      x9, [x1, #0x28]
L0008  cbz      x9, L0012
L0009  strb     w8, [x9, #0xa1]
L0010  ldr      x30, [sp], #0x10
L0011  ret
L0012  bl       ext_00011

; 102230  BattleCmdAutoPlaySuperSkill::OnClear()
L0000  ret

; 102231  BattleCmdAutoPlaySuperSkill::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00202
L0004  ldrb     w8, [x20, #0xb23]
L0005  ldr      x21, [x21, #0xf28]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xf28]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb23]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
