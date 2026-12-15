; 4014  C4Game.ChallengeDataMgr::GetChallengeActivityEntryByChapterType
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_0000
L0004  ldrb     w8, [x21, #0xaa3]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x6a0]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x6a8]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xaa3]
L0016  ldr      x0, [x20, #0x20]
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_0001
L0019  ldr      x22, [x22, #0x6a8]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0035
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_0003
L0027  cbz      x0, L0034
L0028  ldr      w8, [x0, #0x28]
L0029  cmp      w8, w19
L0030  b.eq     L0036
L0031  ldr      x0, [x20, #0x20]
L0032  add      w21, w21, #1
L0033  cbnz     x0, L0021
L0034  bl       ext_0004
L0035  mov      x0, xzr
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldr      x22, [sp], #0x30
L0039  ret

; 4018  C4Game.ChallengeDataMgr::GetChallengeTimeDataByID
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x9, [x0, #0x18]
L0002  cbz      x9, L0021
L0003  ldr      w8, [x9, #0x10]
L0004  cmp      w8, #1
L0005  b.lt     L0021
L0006  ldr      x11, [x9, #0x18]
L0007  cbz      x11, L0025
L0008  ldr      w10, [x11, #0x18]
L0009  mov      x9, xzr
L0010  add      x11, x11, #0x20
L0011  cmp      w9, w10
L0012  b.hs     L0024
L0013  ldr      x0, [x11, x9, lsl #3]
L0014  cbz      x0, L0025
L0015  ldr      w12, [x0, #0x10]
L0016  cmp      w12, w1
L0017  b.eq     L0022
L0018  add      x9, x9, #1
L0019  cmp      w9, w8
L0020  b.lt     L0011
L0021  mov      x0, xzr
L0022  ldr      x30, [sp], #0x10
L0023  ret
L0024  bl       ext_0000
L0025  bl       ext_0001
