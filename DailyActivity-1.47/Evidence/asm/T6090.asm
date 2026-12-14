; 51912  C4Game.ComingBackMissionPageBoxItem::OnClickBoxkBtn
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0xa20]
L0005  ldr      x21, [x21, #0xfe8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xfe8]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0xe0]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xa20]
L0016  ldr      x0, [x21]
L0017  bl       ext_0004
L0018  cbz      x0, L0054
L0019  ldr      x8, [x19, #0xf0]
L0020  cbz      x8, L0054
L0021  ldrb     w9, [x8, #0x18]
L0022  cbnz     w9, L0027
L0023  ldr      w9, [x0, #0x48]
L0024  ldr      w8, [x8, #0x10]
L0025  cmp      w9, w8
L0026  b.hs     L0042
L0027  ldr      x0, [x19, #0xe0]
L0028  cbz      x0, L0039
L0029  mov      w1, #1
L0030  mov      x2, xzr
L0031  bl       UIWindowBase::Show@M22530
L0032  ldr      x0, [x19, #0xe0]
L0033  cbz      x0, L0054
L0034  ldr      w2, [x19, #0xe8]
L0035  ldr      x1, [x19, #0xf0]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  b        ComingBackDailyMissionUIBoxTip::SetValue@M51917
L0039  ldp      x19, x30, [sp, #0x10]
L0040  ldp      x21, x20, [sp], #0x20
L0041  ret
L0042  adrp     x8, ext_0003
L0043  ldr      x8, [x8, #0xe0]
L0044  ldr      x0, [x8]
L0045  bl       ext_0005
L0046  ldr      x8, [x19, #0xf0]
L0047  cbz      x8, L0054
L0048  cbz      x0, L0054
L0049  ldr      w1, [x8, #0x10]
L0050  ldp      x19, x30, [sp, #0x10]
L0051  mov      x2, xzr
L0052  ldp      x21, x20, [sp], #0x20
L0053  b        ComingBackNetMgr::RequestDailyMissionActiveAward@M13161
L0054  bl       ext_0006
