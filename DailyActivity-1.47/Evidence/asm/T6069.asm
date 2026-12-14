; 51742  C4Game.SpringFestivalActPreviewItem::OnClickClickBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x8e3]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xae8]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x8e3]
L0011  ldrb     w8, [x19, #0x11c]
L0012  cbz      w8, L0017
L0013  mov      x0, x19
L0014  ldp      x19, x30, [sp, #0x10]
L0015  ldr      x20, [sp], #0x20
L0016  b        SpringFestivalActPreviewItem::PlayAnim@M51747
L0017  ldrb     w8, [x19, #0x109]
L0018  cbz      w8, L0021
L0019  ldrb     w8, [x19, #0x108]
L0020  cbz      w8, L0024
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldr      x20, [sp], #0x20
L0023  ret
L0024  adrp     x8, ext_0001
L0025  ldr      x8, [x8, #0xae8]
L0026  ldr      x0, [x8]
L0027  bl       ext_0003
L0028  cbz      x0, L0034
L0029  ldr      w1, [x19, #0x10c]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  mov      x2, xzr
L0032  ldr      x20, [sp], #0x20
L0033  b        WelfareNetMgr::ActivityPreviewGetAwardReq@M14693
L0034  bl       ext_0004
