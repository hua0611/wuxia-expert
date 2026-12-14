; 2731  C4Game.ActivityDataMgr.<>c::<GetActTaskGroupCfgByActId>b__40_0
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0010
L0002  cbz      x2, L0010
L0003  ldr      w8, [x1, #0x14]
L0004  ldr      w9, [x2, #0x14]
L0005  cmp      w8, w9
L0006  mov      w8, #-1
L0007  cneg     w0, w8, ge
L0008  ldr      x30, [sp], #0x10
L0009  ret
L0010  bl       ext_0000
