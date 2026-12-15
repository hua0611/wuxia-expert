; 9169  C4Game.RetriveInfo::get_IsRetrive
L0000  ldr      x8, [x0, #0x10]
L0001  cbz      x8, L0006
L0002  ldrb     w8, [x8, #0x20]
L0003  cmp      w8, #1
L0004  cset     w0, eq
L0005  ret
L0006  mov      w0, wzr
L0007  ret
