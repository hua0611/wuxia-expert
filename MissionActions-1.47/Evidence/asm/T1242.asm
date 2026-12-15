; 14216  C4Game.WelfareDataMgr::CheckLevelLimitRedPoint
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  cbz      x1, L0023
L0002  mov      x19, x1
L0003  ldr      w1, [x1, #0x24]
L0004  bl       WelfareDataMgr::GetFestLimitBuyCntByDangwei@M14217
L0005  ldr      w9, [x19, #0x38]
L0006  ldr      w10, [x19, #0x14]
L0007  mov      w8, w0
L0008  cmp      w0, w9
L0009  cset     w0, lo
L0010  cbz      w10, L0013
L0011  mov      w0, wzr
L0012  b        L0021
L0013  ldr      w10, [x19, #0x28]
L0014  cbz      w10, L0021
L0015  ldr      w10, [x19, #0x2c]
L0016  cmp      w8, w9
L0017  cset     w8, lo
L0018  cmp      w10, #0
L0019  cset     w9, eq
L0020  and      w0, w8, w9
L0021  ldp      x19, x30, [sp], #0x10
L0022  ret
L0023  bl       ext_0000

; 14221  C4Game.WelfareDataMgr::GetLimitGiftCfgEntry
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_0000
L0005  ldrb     w8, [x22, #0xa81]
L0006  mov      w19, w2
L0007  mov      w20, w1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x310]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x338]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xa81]
L0018  ldr      x0, [x21, #0xa8]
L0019  cbz      x0, L0041
L0020  ldr      w23, [x0, #0x18]
L0021  cmp      w23, #1
L0022  b.lt     L0042
L0023  adrp     x24, ext_0001
L0024  ldr      x24, [x24, #0x338]
L0025  mov      w22, wzr
L0026  ldr      x2, [x24]
L0027  mov      w1, w22
L0028  bl       ext_0003
L0029  cbz      x0, L0041
L0030  ldr      w8, [x0, #0x18]
L0031  cmp      w8, w20
L0032  b.ne     L0036
L0033  ldr      w8, [x0, #0x24]
L0034  cmp      w8, w19
L0035  b.eq     L0043
L0036  add      w22, w22, #1
L0037  cmp      w23, w22
L0038  b.eq     L0042
L0039  ldr      x0, [x21, #0xa8]
L0040  cbnz     x0, L0026
L0041  bl       ext_0004
L0042  mov      x0, xzr
L0043  ldp      x19, x30, [sp, #0x30]
L0044  ldp      x21, x20, [sp, #0x20]
L0045  ldp      x23, x22, [sp, #0x10]
L0046  ldr      x24, [sp], #0x40
L0047  ret

; 14222  C4Game.WelfareDataMgr::GetBuyCntByGoodsID
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xa82]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x3c8]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xa82]
L0013  str      wzr, [sp, #0xc]
L0014  ldr      x0, [x20, #0xb0]
L0015  cbz      x0, L0027
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0x3c8]
L0018  add      x2, sp, #0xc
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_0003
L0022  ldr      w0, [sp, #0xc]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  add      sp, sp, #0x30
L0026  ret
L0027  bl       ext_0004

; 14225  C4Game.WelfareDataMgr::GetGiftTypeByActivityType
L0000  cmp      w1, #8
L0001  b.eq     L0006
L0002  cmp      w1, #0x29
L0003  b.ne     L0008
L0004  mov      w0, #2
L0005  ret
L0006  mov      w0, #1
L0007  ret
L0008  cmp      w1, #0x2a
L0009  mov      w8, #3
L0010  csel     w0, w8, wzr, eq
L0011  ret

; 14226  C4Game.WelfareDataMgr::GetActivityTypeByGiftType
L0000  sub      w8, w1, #1
L0001  cmp      w8, #3
L0002  b.hi     L0007
L0003  adrp     x9, ext_0000
L0004  add      x9, x9, #0x420
L0005  ldr      w0, [x9, w8, sxtw #2]
L0006  ret
L0007  mov      w0, #0x19f
L0008  ret
