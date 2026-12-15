; 9618  C4Game.AreaPvpNetMgr::AreaPvpActivityNotify
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xd06]
L0007  ldr      x21, [x21, #0xa50]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xa50]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0xbf0]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xd06]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0005
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0006
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0007
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0006
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbz      w0, #0, L0052
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldp      x23, x22, [sp], #0x30
L0051  ret
L0052  adrp     x8, ext_0004
L0053  ldr      x8, [x8, #0xbf0]
L0054  ldr      x0, [x8]
L0055  bl       ext_0008
L0056  cbz      x19, L0065
L0057  ldr      x8, [x19, #0x18]
L0058  cbz      x8, L0065
L0059  cbz      x0, L0065
L0060  ldr      x1, [x8, #0x3528]
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  ldp      x23, x22, [sp], #0x30
L0064  b        AreaPvpDataMgr::UpdateActivityData@M9610
L0065  bl       ext_0009

; 9621  C4Game.AreaPvpNetMgr::AreaPvpGuessShopConfigNotify
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x21, ext_0001
L0005  adrp     x22, ext_0002
L0006  ldrb     w8, [x23, #0xd09]
L0007  ldr      x21, [x21, #0xa68]
L0008  ldr      x22, [x22, #0xe08]
L0009  mov      x19, x2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xa68]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0004
L0016  ldr      x0, [x0, #0xbf0]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0x998]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0002
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xd09]
L0026  ldr      x0, [x22]
L0027  adrp     x22, ext_0005
L0028  ldr      x21, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x22, [x22, #0x998]
L0031  cbnz     w8, L0033
L0032  bl       ext_0006
L0033  mov      x0, x21
L0034  mov      x1, xzr
L0035  bl       ext_0007
L0036  ldr      x8, [x22]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_0006
L0042  mov      w0, w20
L0043  mov      x1, x19
L0044  mov      x2, x21
L0045  mov      x3, xzr
L0046  bl       DodUtil::CheckHaveError@M2462
L0047  tbz      w0, #0, L0052
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldp      x23, x22, [sp], #0x30
L0051  ret
L0052  adrp     x8, ext_0004
L0053  ldr      x8, [x8, #0xbf0]
L0054  ldr      x0, [x8]
L0055  bl       ext_0008
L0056  cbz      x19, L0065
L0057  ldr      x8, [x19, #0x18]
L0058  cbz      x8, L0065
L0059  cbz      x0, L0065
L0060  ldr      x1, [x8, #0x3540]
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  ldp      x23, x22, [sp], #0x30
L0064  b        AreaPvpDataMgr::UpdateGuessShopConfig@M9613
L0065  bl       ext_0009
