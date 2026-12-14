; 51091  C4Game.AnnversaryFlipSignAwardItem::OnClickTryGetBtn
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0x738]
L0005  ldr      x21, [x21, #0xb30]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_0002
L0009  ldr      x0, [x0, #0xfa8]
L0010  bl       ext_0003
L0011  adrp     x0, ext_0004
L0012  ldr      x0, [x0, #0xae8]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xb30]
L0016  bl       ext_0003
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x738]
L0019  ldr      x0, [x21]
L0020  bl       ext_0005
L0021  cbz      x0, L0048
L0022  mov      w1, #0x10c
L0023  mov      x2, xzr
L0024  bl       ActivityDataMgr::GetActivityEntry@M2704
L0025  cbz      x0, L0045
L0026  adrp     x8, ext_0004
L0027  ldr      x8, [x8, #0xae8]
L0028  adrp     x20, ext_0002
L0029  ldr      x0, [x8]
L0030  ldr      x20, [x20, #0xfa8]
L0031  bl       ext_0006
L0032  ldr      x8, [x20]
L0033  mov      x20, x0
L0034  mov      x0, x8
L0035  bl       ext_0007
L0036  cbz      x0, L0048
L0037  cbz      x20, L0048
L0038  ldr      w2, [x19, #0xf8]
L0039  ldr      w1, [x0, #0x60]
L0040  ldp      x19, x30, [sp, #0x10]
L0041  mov      x0, x20
L0042  mov      x3, xzr
L0043  ldp      x21, x20, [sp], #0x20
L0044  b        WelfareNetMgr::ActTaskGroupAwardReq@M14734
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldp      x21, x20, [sp], #0x20
L0047  ret
L0048  bl       ext_0008
