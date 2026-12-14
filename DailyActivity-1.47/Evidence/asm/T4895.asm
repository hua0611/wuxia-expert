; 42630  C4Game.WeeklyMissionPageBoxItem::OnClickBoxkBtn
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x21, #0xe74]
L0005  ldr      x20, [x20, #0x4d0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x4d0]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x5e8]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xe74]
L0016  ldr      x0, [x20]
L0017  bl       ext_0003
L0018  ldr      x8, [x19, #0xf0]
L0019  cbz      x8, L0064
L0020  cbz      x0, L0064
L0021  ldr      w1, [x8, #0x14]
L0022  mov      x2, xzr
L0023  bl       MissionDataMgr::IsRecordWeeklyMissionLivenessBox@M8827
L0024  ldr      x8, [x20]
L0025  mov      w20, w0
L0026  mov      x0, x8
L0027  bl       ext_0003
L0028  cbz      x0, L0064
L0029  ldr      x8, [x19, #0xf0]
L0030  cbz      x8, L0064
L0031  ldr      w9, [x0, #0x48]
L0032  ldr      w8, [x8, #0x14]
L0033  cmp      w9, w8
L0034  cset     w8, lo
L0035  orr      w8, w20, w8
L0036  tbz      w8, #0, L0049
L0037  ldr      x0, [x19, #0xe0]
L0038  cbz      x0, L0061
L0039  mov      w1, #1
L0040  mov      x2, xzr
L0041  bl       UIWindowBase::Show@M22530
L0042  ldr      x0, [x19, #0xe0]
L0043  cbz      x0, L0064
L0044  ldr      w2, [x19, #0xe8]
L0045  ldr      x1, [x19, #0xf0]
L0046  ldp      x19, x30, [sp, #0x10]
L0047  ldp      x21, x20, [sp], #0x20
L0048  b        WeeklyMissionUIBoxTip::SetValue@M42635
L0049  adrp     x8, ext_0001
L0050  ldr      x8, [x8, #0x5e8]
L0051  ldr      x0, [x8]
L0052  bl       ext_0004
L0053  ldr      x8, [x19, #0xf0]
L0054  cbz      x8, L0064
L0055  cbz      x0, L0064
L0056  ldr      w1, [x8, #0x14]
L0057  ldp      x19, x30, [sp, #0x10]
L0058  mov      x2, xzr
L0059  ldp      x21, x20, [sp], #0x20
L0060  b        MissionNetMgr::DrawnWeekActiveAwardReq@M8862
L0061  ldp      x19, x30, [sp, #0x10]
L0062  ldp      x21, x20, [sp], #0x20
L0063  ret
L0064  bl       ext_0005
