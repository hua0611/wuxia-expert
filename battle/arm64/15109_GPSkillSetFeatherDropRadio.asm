; 101725  GPSkillSetFeatherDropRadio::OnInit()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  cbz      x8, L0011
L0003  ldr      x8, [x8, #0x18]
L0004  cbz      x8, L0011
L0005  ldr      w9, [x8, #0x18]
L0006  cbz      w9, L0012
L0007  ldr      x8, [x8, #0x20]
L0008  str      x8, [x0, #0x20]
L0009  ldr      x30, [sp], #0x10
L0010  ret
L0011  bl       ext_00011
L0012  bl       ext_00012

; 101726  GPSkillSetFeatherDropRadio::OnStart()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x9f9]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x9f9]
L0013  ldr      x0, [x21]
L0014  ldr      x20, [x19, #0x20]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_00016
L0018  ldr      x0, [x21]
L0019  ldr      x8, [x0, #0xb8]
L0020  mov      x0, x20
L0021  mov      x2, xzr
L0022  ldr      x1, [x8, #0x30]
L0023  bl       FP::op_Inequality
L0024  tbz      w0, #0, L0033
L0025  ldr      x8, [x19, #0x10]
L0026  cbz      x8, L0036
L0027  ldr      x0, [x8, #0x48]
L0028  cbz      x0, L0036
L0029  ldr      x1, [x19, #0x20]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldp      x21, x20, [sp], #0x20
L0032  b        BattleDropItemMgr::AddFeatherRadio
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldp      x21, x20, [sp], #0x20
L0035  ret
L0036  bl       ext_00011

; 101727  GPSkillSetFeatherDropRadio::.ctor()
L0000  mov      x1, xzr
L0001  b        GamePlaySkillBase::.ctor
