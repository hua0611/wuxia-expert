; 31152  C4Game.RedNoteIcon::Bind
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_0000
L0004  adrp     x23, ext_0001
L0005  ldrb     w8, [x22, #0x6f1]
L0006  ldr      x23, [x23, #0xaf8]
L0007  mov      w19, w2
L0008  mov      w21, w1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xaf8]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0x6f1]
L0016  ldr      x0, [x23]
L0017  bl       ext_0003
L0018  cbz      x0, L0029
L0019  mov      w1, w21
L0020  mov      x2, xzr
L0021  bl       RedNoteMgr::GetRedNoteItem@M19514
L0022  mov      x1, x0
L0023  mov      x0, x20
L0024  mov      w2, w19
L0025  ldp      x19, x30, [sp, #0x20]
L0026  ldp      x21, x20, [sp, #0x10]
L0027  ldp      x23, x22, [sp], #0x30
L0028  b        RedNoteIcon::Bind@M31153
L0029  bl       ext_0004

; 31153  C4Game.RedNoteIcon::Bind
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0x6f2]
L0006  mov      w22, w2
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x328]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0xb18]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0x6f2]
L0018  ldr      x21, [x19, #0xf8]
L0019  str      w22, [x19, #0x100]
L0020  cmp      x21, x20
L0021  b.eq     L0054
L0022  adrp     x24, ext_0001
L0023  adrp     x23, ext_0003
L0024  ldr      x24, [x24, #0x328]
L0025  ldr      x23, [x23, #0xb18]
L0026  cbz      x21, L0038
L0027  ldr      x0, [x24]
L0028  bl       ext_0004
L0029  ldr      x2, [x23]
L0030  mov      x1, x19
L0031  mov      x3, xzr
L0032  mov      x22, x0
L0033  bl       ext_0005
L0034  mov      x0, x21
L0035  mov      x1, x22
L0036  mov      x2, xzr
L0037  bl       RedNoteBaseItem::remove_OnValueChanged@M19480
L0038  str      x20, [x19, #0xf8]
L0039  cbz      x20, L0062
L0040  ldr      x0, [x24]
L0041  bl       ext_0004
L0042  ldr      x2, [x23]
L0043  mov      x1, x19
L0044  mov      x3, xzr
L0045  mov      x21, x0
L0046  bl       ext_0005
L0047  mov      x0, x20
L0048  mov      x1, x21
L0049  mov      x2, xzr
L0050  bl       RedNoteBaseItem::add_OnValueChanged@M19479
L0051  ldr      x1, [x19, #0xf8]
L0052  mov      x0, x19
L0053  b        L0057
L0054  mov      x0, x19
L0055  mov      x1, x21
L0056  cbz      x21, L0064
L0057  ldp      x19, x30, [sp, #0x30]
L0058  ldp      x21, x20, [sp, #0x20]
L0059  ldp      x23, x22, [sp, #0x10]
L0060  ldr      x24, [sp], #0x40
L0061  b        RedNoteIcon::OnValueChanged@M31155
L0062  mov      x0, x19
L0063  mov      x1, xzr
L0064  ldp      x19, x30, [sp, #0x30]
L0065  ldp      x21, x20, [sp, #0x20]
L0066  ldp      x23, x22, [sp, #0x10]
L0067  mov      w2, wzr
L0068  mov      w3, wzr
L0069  ldr      x24, [sp], #0x40
L0070  b        RedNoteIcon::SetNoteState@M31156
