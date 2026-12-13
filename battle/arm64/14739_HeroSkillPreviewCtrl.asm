; 99378  HeroSkillPreviewCtrl::DoSkill(uiSkillId, nSkillDispId)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0006
L0003  str      w1, [x8, #0x10]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011
