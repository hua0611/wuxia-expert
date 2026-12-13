; 100873  SkillDispConfigHelper::GetSkillDispData(skillDispId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00191
L0004  ldrb     w8, [x20, #0x848]
L0005  ldr      x21, [x21, #0x420]
L0006  mov      w19, w0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0x420]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x848]
L0013  ldr      x0, [x21]
L0014  bl       ext_00030
L0015  cbz      x0, L0020
L0016  mov      w1, w19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldp      x21, x20, [sp], #0x20
L0019  b        SkillDispConfigMgr::GetSkillDispData
L0020  bl       ext_00011
