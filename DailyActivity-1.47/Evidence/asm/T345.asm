; 2620  C4Game.TimeUtil::InitServerTimeZone
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  adrp     x19, ext_0002
L0005  ldrb     w8, [x20, #0xc72]
L0006  ldr      x21, [x21, #0x318]
L0007  ldr      x19, [x19, #0xff0]
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0x318]
L0011  bl       ext_0003
L0012  adrp     x0, ext_0002
L0013  ldr      x0, [x0, #0xff0]
L0014  bl       ext_0003
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xc72]
L0017  ldr      x8, [x21]
L0018  ldr      x0, [x19]
L0019  ldr      x8, [x8, #0xb8]
L0020  ldr      w9, [x8, #0x2c]
L0021  ldr      w8, [x0, #0xe0]
L0022  and      w9, w9, #0xfffffffe
L0023  cmp      w9, #6
L0024  b.ne     L0030
L0025  cbnz     w8, L0028
L0026  bl       ext_0004
L0027  ldr      x0, [x19]
L0028  mov      w8, #9
L0029  b        L0034
L0030  cbnz     w8, L0033
L0031  bl       ext_0004
L0032  ldr      x0, [x19]
L0033  mov      w8, #8
L0034  ldr      x9, [x0, #0xb8]
L0035  str      w8, [x9, #0x24]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  ret

; 2621  C4Game.TimeUtil::SetServerTime
L0000  str      d8, [sp, #-0x30]!
L0001  str      x22, [sp, #8]
L0002  stp      x21, x20, [sp, #0x10]
L0003  stp      x19, x30, [sp, #0x20]
L0004  adrp     x22, ext_0000
L0005  adrp     x21, ext_0001
L0006  ldrb     w8, [x22, #0xc73]
L0007  ldr      x21, [x21, #0xff0]
L0008  mov      w19, w1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0xff0]
L0013  bl       ext_0002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0xc73]
L0016  mov      x0, xzr
L0017  bl       Time::get_realtimeSinceStartup@M107661
L0018  ldr      x0, [x21]
L0019  mov      v8.16b, v0.16b
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0024
L0022  bl       ext_0003
L0023  ldr      x0, [x21]
L0024  ldr      x8, [x0, #0xb8]
L0025  ldr      x22, [sp, #8]
L0026  str      s8, [x8, #0x14]
L0027  str      x20, [x8, #8]
L0028  str      w19, [x8, #0x10]
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldr      d8, [sp], #0x30
L0032  ret

; 2622  C4Game.TimeUtil::GetServerSeconds
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x19, ext_0001
L0004  ldrb     w8, [x20, #0xc74]
L0005  ldr      x19, [x19, #0xff0]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xff0]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xc74]
L0012  ldr      x0, [x19]
L0013  ldr      w8, [x0, #0xe0]
L0014  cbnz     w8, L0017
L0015  bl       ext_0003
L0016  ldr      x0, [x19]
L0017  ldr      x8, [x0, #0xb8]
L0018  mov      x0, xzr
L0019  ldr      w20, [x8, #8]
L0020  bl       Time::get_realtimeSinceStartup@M107661
L0021  ldr      x8, [x19]
L0022  mov      w9, #0x7f800000
L0023  fmov     s1, w9
L0024  fcvtzs   w9, s0
L0025  ldr      x8, [x8, #0xb8]
L0026  fcmp     s0, s1
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldr      s2, [x8, #0x14]
L0029  mov      w8, #-0x80000000
L0030  csel     w9, w8, w9, eq
L0031  add      w9, w9, w20
L0032  fcvtzs   w10, s2
L0033  fcmp     s2, s1
L0034  csneg    w8, w8, w10, eq
L0035  add      w0, w9, w8
L0036  ldr      x20, [sp], #0x20
L0037  ret

; 2623  C4Game.TimeUtil::GetServerDetailSeconds
L0000  str      d8, [sp, #-0x20]!
L0001  str      x20, [sp, #8]
L0002  stp      x19, x30, [sp, #0x10]
L0003  adrp     x20, ext_0000
L0004  adrp     x19, ext_0001
L0005  ldrb     w8, [x20, #0xc75]
L0006  ldr      x19, [x19, #0xff0]
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xff0]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xc75]
L0013  ldr      x0, [x19]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_0003
L0017  ldr      x0, [x19]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      x0, xzr
L0020  ldr      d8, [x8, #8]
L0021  bl       Time::get_realtimeSinceStartup@M107661
L0022  ldr      x8, [x19]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldr      x20, [sp, #8]
L0025  scvtf    d2, d8
L0026  ldr      x8, [x8, #0xb8]
L0027  fcvt     d0, s0
L0028  fadd     d0, d2, d0
L0029  ldr      s1, [x8, #0x14]
L0030  fcvt     d1, s1
L0031  fsub     d0, d0, d1
L0032  ldr      d8, [sp], #0x20
L0033  ret

; 2624  C4Game.TimeUtil::GetSvrLocalSec
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x19, ext_0001
L0004  ldrb     w8, [x20, #0xc76]
L0005  ldr      x19, [x19, #0xff0]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xff0]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xc76]
L0012  ldr      x0, [x19]
L0013  ldr      w8, [x0, #0xe0]
L0014  cbnz     w8, L0016
L0015  bl       ext_0003
L0016  bl       TimeUtil::GetServerSeconds@M2622
L0017  ldr      x8, [x19]
L0018  ldp      x19, x30, [sp, #0x10]
L0019  ldr      x8, [x8, #0xb8]
L0020  ldr      w8, [x8, #0x10]
L0021  add      w0, w8, w0
L0022  ldr      x20, [sp], #0x20
L0023  ret

; 2625  C4Game.TimeUtil::GetSvrDateTime
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  ldrb     w8, [x20, #0xc77]
L0005  mov      w19, w0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x6f0]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0xff0]
L0012  bl       ext_0002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xc77]
L0015  adrp     x20, ext_0003
L0016  ldr      x20, [x20, #0xff0]
L0017  str      xzr, [sp, #0x18]
L0018  tbz      w19, #0, L0026
L0019  ldr      x0, [x20]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_0004
L0023  bl       TimeUtil::GetServerDetailSeconds@M2623
L0024  bl       TimeUtil::UTCToSvrLocalDateTime@M2630
L0025  b        L0054
L0026  adrp     x8, ext_0001
L0027  ldr      x8, [x8, #0x6f0]
L0028  ldr      x0, [x8]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_0004
L0032  mov      w8, #1
L0033  add      x0, sp, #0x18
L0034  mov      w1, #0x7b2
L0035  mov      w2, #1
L0036  mov      w3, #1
L0037  mov      w4, wzr
L0038  mov      w5, wzr
L0039  mov      w6, wzr
L0040  mov      w7, wzr
L0041  str      xzr, [sp, #8]
L0042  str      w8, [sp]
L0043  bl       DateTime::.ctor@M72253
L0044  ldr      x0, [x20]
L0045  ldr      w8, [x0, #0xe0]
L0046  cbnz     w8, L0048
L0047  bl       ext_0004
L0048  bl       TimeUtil::GetSvrLocalSec@M2624
L0049  scvtf    d0, w0
L0050  add      x0, sp, #0x18
L0051  mov      x1, xzr
L0052  bl       DateTime::AddSeconds@M72262
L0053  str      x0, [sp, #0x18]
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldr      x20, [sp, #0x10]
L0056  add      sp, sp, #0x30
L0057  ret

; 2629  C4Game.TimeUtil::UTCToSvrLocalSec
L0000  str      d8, [sp, #-0x20]!
L0001  str      x20, [sp, #8]
L0002  stp      x19, x30, [sp, #0x10]
L0003  adrp     x20, ext_0000
L0004  adrp     x19, ext_0001
L0005  ldrb     w8, [x20, #0xc7b]
L0006  ldr      x19, [x19, #0xff0]
L0007  mov      v8.16b, v0.16b
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0xff0]
L0011  bl       ext_0002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xc7b]
L0014  ldr      x0, [x19]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_0003
L0018  ldr      x0, [x19]
L0019  ldr      x8, [x0, #0xb8]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldr      x20, [sp, #8]
L0022  ldr      w8, [x8, #0x10]
L0023  scvtf    d0, w8
L0024  fadd     d0, d0, d8
L0025  ldr      d8, [sp], #0x20
L0026  ret

; 2632  C4Game.TimeUtil::GetTodayWeekDay
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x19, ext_0001
L0004  ldrb     w8, [x20, #0xc7e]
L0005  ldr      x19, [x19, #0xff0]
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_0002
L0008  ldr      x0, [x0, #0x6f0]
L0009  bl       ext_0003
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0xff0]
L0012  bl       ext_0003
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xc7e]
L0015  ldr      x0, [x19]
L0016  str      xzr, [sp, #8]
L0017  adrp     x19, ext_0002
L0018  ldr      w8, [x0, #0xe0]
L0019  ldr      x19, [x19, #0x6f0]
L0020  cbnz     w8, L0022
L0021  bl       ext_0004
L0022  mov      w0, wzr
L0023  bl       TimeUtil::GetSvrDateTime@M2625
L0024  ldr      x8, [x19]
L0025  str      x0, [sp, #8]
L0026  ldr      w9, [x8, #0xe0]
L0027  cbnz     w9, L0030
L0028  mov      x0, x8
L0029  bl       ext_0004
L0030  add      x0, sp, #8
L0031  mov      x1, xzr
L0032  bl       DateTime::get_DayOfWeek@M72281
L0033  cmp      w0, #6
L0034  b.hi     L0039
L0035  adrp     x8, ext_0005
L0036  add      x8, x8, #0x76c
L0037  ldr      w0, [x8, w0, sxtw #2]
L0038  b        L0040
L0039  mov      w0, wzr
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldr      x20, [sp], #0x20
L0042  ret

; 2633  C4Game.TimeUtil::GetInitDayTime
L0000  mov      w9, #0x4507
L0001  add      w8, w1, w0
L0002  movk     w9, #0xc22e, lsl #16
L0003  mov      w10, #0x5180
L0004  umull    x8, w8, w9
L0005  movk     w10, #1, lsl #16
L0006  lsr      x8, x8, #0x30
L0007  neg      w9, w1
L0008  madd     w0, w8, w10, w9
L0009  ret

; 2634  C4Game.TimeUtil::GetCrossTime
L0000  mov      w8, #0x4507
L0001  movk     w8, #0xc22e, lsl #16
L0002  umull    x8, w0, w8
L0003  mov      w9, #0x5180
L0004  lsr      x8, x8, #0x30
L0005  movk     w9, #1, lsl #16
L0006  msub     w9, w8, w9, w0
L0007  cmp      w9, #0
L0008  cinc     w0, w8, ne
L0009  ret

; 2640  C4Game.TimeUtil::GetSpanDay
L0000  sub      sp, sp, #0x50
L0001  stp      x23, x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x23, ext_0000
L0005  adrp     x22, ext_0001
L0006  ldrb     w8, [x23, #0xc82]
L0007  ldr      x22, [x22, #0x6f0]
L0008  mov      w19, w2
L0009  mov      w20, w1
L0010  mov      w21, w0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0x6f0]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x918]
L0017  bl       ext_0002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0xc82]
L0020  ldr      x0, [x22]
L0021  stp      xzr, xzr, [sp, #0x10]
L0022  str      xzr, [sp, #8]
L0023  adrp     x22, ext_0001
L0024  ldr      w8, [x0, #0xe0]
L0025  ldr      x22, [x22, #0x918]
L0026  sub      w21, w21, w19
L0027  cbnz     w8, L0029
L0028  bl       ext_0003
L0029  add      x0, sp, #0x18
L0030  mov      w1, #0x7b2
L0031  mov      w2, #1
L0032  mov      w3, #1
L0033  mov      x4, xzr
L0034  sub      w20, w20, w19
L0035  bl       ext_0004
L0036  scvtf    d0, w21
L0037  add      x0, sp, #0x18
L0038  mov      x1, xzr
L0039  bl       DateTime::AddSeconds@M72262
L0040  str      x0, [sp, #8]
L0041  add      x0, sp, #8
L0042  mov      x1, xzr
L0043  bl       ext_0005
L0044  str      x0, [sp, #8]
L0045  add      x0, sp, #8
L0046  mov      x1, xzr
L0047  bl       ext_0006
L0048  ldr      x8, [x22]
L0049  mov      x19, x0
L0050  ldr      w9, [x8, #0xe0]
L0051  cbnz     w9, L0054
L0052  mov      x0, x8
L0053  bl       ext_0003
L0054  mov      x0, x19
L0055  mov      x1, xzr
L0056  bl       ext_0007
L0057  str      x0, [sp, #0x10]
L0058  add      x0, sp, #0x10
L0059  mov      x1, xzr
L0060  bl       ext_0008
L0061  mov      w19, w0
L0062  scvtf    d0, w20
L0063  add      x0, sp, #0x18
L0064  mov      x1, xzr
L0065  bl       DateTime::AddSeconds@M72262
L0066  str      x0, [sp, #8]
L0067  add      x0, sp, #8
L0068  mov      x1, xzr
L0069  bl       ext_0005
L0070  str      x0, [sp, #8]
L0071  add      x0, sp, #8
L0072  mov      x1, xzr
L0073  bl       ext_0006
L0074  mov      x1, xzr
L0075  bl       ext_0007
L0076  str      x0, [sp, #0x10]
L0077  add      x0, sp, #0x10
L0078  mov      x1, xzr
L0079  bl       ext_0008
L0080  sub      w0, w0, w19
L0081  ldp      x19, x30, [sp, #0x40]
L0082  ldp      x21, x20, [sp, #0x30]
L0083  ldp      x23, x22, [sp, #0x20]
L0084  add      sp, sp, #0x50
L0085  ret

; 2649  C4Game.TimeUtil::FormatTimeToZeroClock
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0xc8b]
L0005  ldr      x21, [x21, #0xff0]
L0006  mov      w19, w0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xff0]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xc8b]
L0013  ldr      x0, [x21]
L0014  mov      w20, w19
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_0003
L0018  ldr      x0, [x21]
L0019  ldr      x8, [x0, #0xb8]
L0020  mov      x10, #0x2957
L0021  mov      w9, #0xe10
L0022  movk     x10, #0xce51, lsl #16
L0023  ldr      w8, [x8, #0x24]
L0024  movk     x10, #0xc8a0, lsl #32
L0025  movk     x10, #0x1845, lsl #48
L0026  mov      w11, #0x5180
L0027  mul      w8, w8, w9
L0028  add      x8, x20, w8, sxtw
L0029  smulh    x9, x8, x10
L0030  lsr      x10, x9, #0x3f
L0031  lsr      x9, x9, #0xd
L0032  movk     w11, #1, lsl #16
L0033  add      w9, w9, w10
L0034  neg      w8, w8
L0035  madd     w8, w9, w11, w8
L0036  add      w0, w19, w8
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldp      x21, x20, [sp], #0x20
L0039  ret

; 2650  C4Game.TimeUtil::GetWeekZero
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x19, #0xc8c]
L0005  ldr      x20, [x20, #0xff0]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xff0]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xc8c]
L0012  ldr      x0, [x20]
L0013  ldr      w8, [x0, #0xe0]
L0014  cbnz     w8, L0016
L0015  bl       ext_0003
L0016  bl       TimeUtil::GetServerSeconds@M2622
L0017  bl       TimeUtil::FormatTimeToZeroClock@M2649
L0018  mov      w19, w0
L0019  bl       TimeUtil::GetTodayWeekDay@M2632
L0020  mov      w8, #0xae80
L0021  movk     w8, #0xfffe, lsl #16
L0022  madd     w8, w0, w8, w19
L0023  ldp      x19, x30, [sp, #0x10]
L0024  mov      w9, #0x5180
L0025  movk     w9, #1, lsl #16
L0026  add      w0, w8, w9
L0027  ldr      x20, [sp], #0x20
L0028  ret

; 2654  C4Game.TimeUtil::.cctor
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x19, ext_0001
L0004  ldrb     w8, [x20, #0xc90]
L0005  ldr      x19, [x19, #0xff0]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xff0]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xc90]
L0012  add      x0, sp, #8
L0013  mov      w1, #0x7b2
L0014  mov      w2, #1
L0015  mov      w3, #1
L0016  mov      x4, xzr
L0017  str      xzr, [sp, #8]
L0018  bl       ext_0003
L0019  ldr      x8, [x19]
L0020  ldr      x9, [sp, #8]
L0021  mov      x10, #0x800000000
L0022  ldr      x8, [x8, #0xb8]
L0023  stp      x9, xzr, [x8]
L0024  stp      xzr, xzr, [x8, #0x10]
L0025  str      x10, [x8, #0x20]
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldr      x20, [sp], #0x20
L0028  ret
