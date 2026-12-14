; 31992  C4Game.SevenDayLoginPageDayItem::OnClickGetAwardBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0x8fe]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xc0]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x8fe]
L0011  ldr      x8, [x19, #0xe8]
L0012  cbz      x8, L0026
L0013  adrp     x8, ext_0001
L0014  ldr      x8, [x8, #0xc0]
L0015  ldr      x0, [x8]
L0016  bl       ext_0003
L0017  ldr      x8, [x19, #0xe8]
L0018  cbz      x8, L0029
L0019  cbz      x0, L0029
L0020  ldr      w2, [x8, #0x14]
L0021  ldp      x19, x30, [sp, #0x10]
L0022  mov      w1, #0x38
L0023  mov      x3, xzr
L0024  ldr      x20, [sp], #0x20
L0025  b        UpPoolNetMgr::LoginActSignReq@M12284
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldr      x20, [sp], #0x20
L0028  ret
L0029  bl       ext_0004

; 31995  C4Game.SevenDayLoginPageDayItem::UpdateItem
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0x901]
L0005  ldr      x21, [x21, #0xbb8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xbb8]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x901]
L0013  ldr      x0, [x21]
L0014  bl       ext_0003
L0015  ldr      x8, [x19, #0xe8]
L0016  cbz      x8, L0052
L0017  cbz      x0, L0052
L0018  ldr      w1, [x8, #0x14]
L0019  mov      x2, xzr
L0020  bl       WelfareDataMgr::GetSevenDayloginStatu@M14300
L0021  ldr      x8, [x19, #0xc0]
L0022  and      w9, w0, #0xff
L0023  str      w9, [x19, #0xf0]
L0024  cbz      x8, L0052
L0025  cmp      w9, #3
L0026  cset     w1, eq
L0027  mov      x0, x8
L0028  mov      x2, xzr
L0029  bl       ext_0004
L0030  ldr      x0, [x19, #0xd0]
L0031  cbz      x0, L0052
L0032  mov      x1, xzr
L0033  bl       ext_0005
L0034  cbz      x0, L0052
L0035  ldr      w8, [x19, #0xf0]
L0036  mov      x2, xzr
L0037  cmp      w8, #2
L0038  cset     w1, eq
L0039  bl       ext_0004
L0040  ldr      x0, [x19, #0xd8]
L0041  cbz      x0, L0052
L0042  mov      x1, xzr
L0043  bl       ext_0005
L0044  cbz      x0, L0052
L0045  ldr      w8, [x19, #0xf0]
L0046  ldp      x19, x30, [sp, #0x10]
L0047  mov      x2, xzr
L0048  cmp      w8, #2
L0049  cset     w1, eq
L0050  ldp      x21, x20, [sp], #0x20
L0051  b        ext_0004
L0052  bl       ext_0006
