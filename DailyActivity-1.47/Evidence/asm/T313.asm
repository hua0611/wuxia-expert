; 2469  C4Game.DodUtil::CheckTaskIsComplete
L0000  mov      x8, x0
L0001  mov      w0, wzr
L0002  cbz      x8, L0008
L0003  cbz      x1, L0008
L0004  ldr      w9, [x1, #0x14]
L0005  ldr      w8, [x8, #0x40]
L0006  cmp      w9, w8
L0007  cset     w0, hs
L0008  ret
