; 5220  C4Game.PlayerExpConfigMgr::GetPlayerExpConfig
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0x2d8]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xa18]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xa20]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x2d8]
L0016  str      xzr, [sp, #8]
L0017  ldr      x0, [x20, #0x10]
L0018  cbz      x0, L0037
L0019  adrp     x8, ext_0001
L0020  ldr      x8, [x8, #0xa20]
L0021  ldr      x1, [x8]
L0022  bl       ext_0003
L0023  cbz      x0, L0037
L0024  adrp     x8, ext_0001
L0025  ldr      x8, [x8, #0xa18]
L0026  add      x2, sp, #8
L0027  mov      w1, w19
L0028  ldr      x3, [x8]
L0029  bl       ext_0004
L0030  ldr      x8, [sp, #8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  tst      w0, #1
L0034  csel     x0, x8, xzr, ne
L0035  add      sp, sp, #0x30
L0036  ret
L0037  bl       ext_0005

; 5222  C4Game.PlayerExpConfigMgr::IsHeroStmaMax
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x19, #0x2da]
L0005  ldr      x20, [x20, #0xd8]
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xd8]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0xb60]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0x160]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x19, #0x2da]
L0018  ldr      x0, [x20]
L0019  bl       ext_0004
L0020  cbz      x0, L0058
L0021  ldr      x19, [x0, #0x48]
L0022  cbz      x19, L0052
L0023  adrp     x20, ext_0003
L0024  ldr      x20, [x20, #0x160]
L0025  ldr      x0, [x20]
L0026  bl       ext_0005
L0027  cbz      x0, L0058
L0028  ldr      w1, [x19, #0x30]
L0029  bl       PlayerExpConfigMgr::GetPlayerExpConfig@M5220
L0030  cbnz     x0, L0038
L0031  ldr      x0, [x20]
L0032  bl       ext_0005
L0033  cbz      x0, L0058
L0034  ldr      w8, [x19, #0x30]
L0035  sub      w1, w8, #1
L0036  bl       PlayerExpConfigMgr::GetPlayerExpConfig@M5220
L0037  cbz      x0, L0056
L0038  adrp     x8, ext_0003
L0039  ldr      x8, [x8, #0xb60]
L0040  ldr      w20, [x0, #0x18]
L0041  ldr      x0, [x8]
L0042  bl       ext_0006
L0043  cbz      x0, L0058
L0044  mov      w1, #6
L0045  mov      x2, xzr
L0046  bl       PrivilegeDataMgr::GetPrivilegeUIntVal@M9531
L0047  add      w8, w0, w20
L0048  ldr      w9, [x19, #0x44]
L0049  cmp      w9, w8
L0050  cset     w0, hs
L0051  b        L0053
L0052  mov      w0, wzr
L0053  ldp      x19, x30, [sp, #0x10]
L0054  ldr      x20, [sp], #0x20
L0055  ret
L0056  mov      w8, #0x1e
L0057  b        L0048
L0058  bl       ext_0007
