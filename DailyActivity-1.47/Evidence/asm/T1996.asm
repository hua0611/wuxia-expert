; 19901  C4Game.AssociationConvoyTaskUI::OnClickBoxBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x899]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xae8]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0xb30]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x899]
L0014  ldr      w8, [x19, #0xf8]
L0015  orr      w8, w8, #2
L0016  cmp      w8, #2
L0017  b.ne     L0029
L0018  ldr      x8, [x19, #0x108]
L0019  cbz      x8, L0054
L0020  ldr      x8, [x19, #0x110]
L0021  cbz      x8, L0054
L0022  ldr      x0, [x19, #0x100]
L0023  cbz      x0, L0057
L0024  ldp      x19, x30, [sp, #0x10]
L0025  mov      w1, #1
L0026  mov      x2, xzr
L0027  ldr      x20, [sp], #0x20
L0028  b        UIWindowBase::Show@M22530
L0029  adrp     x8, ext_0003
L0030  ldr      x8, [x8, #0xb30]
L0031  ldr      x0, [x8]
L0032  bl       ext_0004
L0033  cbz      x0, L0057
L0034  mov      w1, #0x15f
L0035  mov      x2, xzr
L0036  bl       ActivityDataMgr::GetActivityEntry@M2704
L0037  cbz      x0, L0054
L0038  ldr      x8, [x19, #0x110]
L0039  cbz      x8, L0054
L0040  adrp     x8, ext_0001
L0041  ldr      x8, [x8, #0xae8]
L0042  mov      x20, x0
L0043  ldr      x0, [x8]
L0044  bl       ext_0005
L0045  ldr      x8, [x19, #0x110]
L0046  cbz      x8, L0057
L0047  cbz      x0, L0057
L0048  ldr      w1, [x20, #0x10]
L0049  ldr      w2, [x8, #0x14]
L0050  ldp      x19, x30, [sp, #0x10]
L0051  mov      x3, xzr
L0052  ldr      x20, [sp], #0x20
L0053  b        WelfareNetMgr::ActTaskGroupAwardReq@M14734
L0054  ldp      x19, x30, [sp, #0x10]
L0055  ldr      x20, [sp], #0x20
L0056  ret
L0057  bl       ext_0006
