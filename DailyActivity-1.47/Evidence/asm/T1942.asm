; 19512  C4Game.RedNoteMgr::OnLoginSuccess
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x78f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x928]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x78f]
L0011  ldrb     w8, [x19, #0x18]
L0012  cbnz     w8, L0034
L0013  ldr      x0, [x19, #0x10]
L0014  cbz      x0, L0038
L0015  adrp     x20, ext_0001
L0016  ldr      x20, [x20, #0x928]
L0017  ldr      x1, [x20]
L0018  bl       ext_0003
L0019  cmp      w0, #1
L0020  b.lt     L0025
L0021  ldr      x8, [x19]
L0022  mov      x0, x19
L0023  ldp      x9, x1, [x8, #0x1b8]
L0024  blr      x9
L0025  ldrb     w8, [x19, #0x18]
L0026  cbnz     w8, L0034
L0027  ldr      x0, [x19, #0x10]
L0028  cbz      x0, L0038
L0029  ldr      x1, [x20]
L0030  bl       ext_0003
L0031  cbnz     w0, L0034
L0032  mov      x0, x19
L0033  bl       RedNoteMgr::InitRelation@M19519
L0034  mov      x0, x19
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x20, [sp], #0x20
L0037  b        RedNoteMgr::Cook@M19518
L0038  bl       ext_0004

; 19515  C4Game.RedNoteMgr::SetNotifyValue
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      w19, w2
L0002  bl       RedNoteMgr::GetRedNoteItem@M19514
L0003  cbz      x0, L0007
L0004  and      w1, w19, #1
L0005  ldp      x19, x30, [sp], #0x10
L0006  b        RedNoteBaseItem::set_SelfNote@M19475
L0007  bl       ext_0000

; 19516  C4Game.RedNoteMgr::Register
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_0000
L0004  adrp     x22, ext_0001
L0005  ldrb     w8, [x23, #0x792]
L0006  ldr      x22, [x22, #0x918]
L0007  mov      x20, x2
L0008  mov      w19, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x910]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x918]
L0016  bl       ext_0002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0x792]
L0019  ldr      x0, [x22]
L0020  ldr      x21, [x21, #0x10]
L0021  bl       ext_0003
L0022  mov      w1, w19
L0023  mov      x2, x20
L0024  mov      x22, x0
L0025  bl       RedNoteItem::.ctor@M19505
L0026  cbz      x21, L0037
L0027  adrp     x8, ext_0001
L0028  ldr      x8, [x8, #0x910]
L0029  mov      x0, x21
L0030  mov      w1, w19
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldr      x3, [x8]
L0033  ldp      x21, x20, [sp, #0x10]
L0034  mov      x2, x22
L0035  ldp      x23, x22, [sp], #0x30
L0036  b        ext_0004
L0037  bl       ext_0005

; 19518  C4Game.RedNoteMgr::Cook
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x794]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0023
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x950]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x958]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x900]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x908]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0x8d0]
L0020  bl       ext_0002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0x794]
L0023  ldr      x0, [x19, #0x10]
L0024  cbz      x0, L0061
L0025  adrp     x8, ext_0001
L0026  ldr      x8, [x8, #0x950]
L0027  adrp     x19, ext_0001
L0028  adrp     x21, ext_0001
L0029  ldr      x1, [x8]
L0030  ldr      x19, [x19, #0x8d0]
L0031  ldr      x21, [x21, #0x958]
L0032  bl       ext_0003
L0033  ldr      x8, [x19]
L0034  mov      x20, x0
L0035  mov      x0, x8
L0036  bl       ext_0004
L0037  ldr      x2, [x21]
L0038  mov      x1, x20
L0039  mov      x19, x0
L0040  bl       ext_0005
L0041  cbz      x19, L0061
L0042  ldr      w8, [x19, #0x18]
L0043  cmp      w8, #1
L0044  b.lt     L0058
L0045  adrp     x21, ext_0001
L0046  ldr      x21, [x21, #0x908]
L0047  mov      w20, wzr
L0048  ldr      x2, [x21]
L0049  mov      x0, x19
L0050  mov      w1, w20
L0051  bl       ext_0006
L0052  cbz      x0, L0061
L0053  bl       RedNoteItem::Cook@M19506
L0054  ldr      w8, [x19, #0x18]
L0055  add      w20, w20, #1
L0056  cmp      w20, w8
L0057  b.lt     L0048
L0058  ldp      x19, x30, [sp, #0x10]
L0059  ldp      x21, x20, [sp], #0x20
L0060  ret
L0061  bl       ext_0007
