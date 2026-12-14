; 102084  WaveFuncByMonsterPlaySkill::Init()
L0000  strb     wzr, [x0, #0x24]
L0001  ret

; 102085  WaveFuncByMonsterPlaySkill::Trigger(time)
L0000  ldrb     w0, [x0, #0x24]
L0001  ret

; 102086  WaveFuncByMonsterPlaySkill::TriggerSkillEvent(actror, skill)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x10]
L0003  cbz      x8, L0033
L0004  cbz      x1, L0037
L0005  ldr      x8, [x1]
L0006  mov      x19, x0
L0007  mov      x0, x1
L0008  mov      w20, w2
L0009  ldp      x9, x8, [x8, #0x1a8]
L0010  mov      x1, x8
L0011  blr      x9
L0012  ldr      x8, [x19, #0x10]
L0013  cbz      x8, L0037
L0014  ldr      x8, [x8, #0x48]
L0015  cbz      x8, L0037
L0016  ldr      w9, [x8, #0x18]
L0017  cbz      w9, L0038
L0018  ldrsw    x10, [x8, #0x20]
L0019  mov      w11, w0
L0020  cmp      x11, x10
L0021  b.ne     L0033
L0022  cmp      w9, #1
L0023  b.ls     L0038
L0024  ldrsw    x8, [x8, #0x24]
L0025  mov      w9, w20
L0026  cmp      x9, x8
L0027  b.ne     L0033
L0028  mov      w0, #1
L0029  mov      w8, #2
L0030  strb     w0, [x19, #0x24]
L0031  str      w8, [x19, #0x20]
L0032  b        L0034
L0033  mov      w0, wzr
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldr      x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011
L0038  bl       ext_00012

; 102087  WaveFuncByMonsterPlaySkill::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
