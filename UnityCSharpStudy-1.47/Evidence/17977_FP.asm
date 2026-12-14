; 120428  FP::Sign
L0000  cmp      x0, #0
L0001  cset     w8, gt
L0002  csinv    w0, w8, wzr, ge
L0003  ret

; 120429  FP::Abs
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, api_000
L0003  ldrb     w8, [x20, #0x123]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, api_034
L0007  ldr      x0, [x0, #0x698]
L0008  bl       api_002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x123]
L0011  mov      x8, #-0x8000000000000000
L0012  cmp      x19, x8
L0013  b.ne     L0024
L0014  adrp     x19, api_034
L0015  ldr      x19, [x19, #0x698]
L0016  ldr      x0, [x19]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0021
L0019  bl       api_013
L0020  ldr      x0, [x19]
L0021  ldr      x8, [x0, #0xb8]
L0022  ldr      x0, [x8, #8]
L0023  b        L0026
L0024  cmp      x19, #0
L0025  cneg     x0, x19, mi
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldr      x20, [sp], #0x20
L0028  ret

; 120430  FP::FastAbs
L0000  cmp      x0, #0
L0001  cneg     x0, x0, mi
L0002  ret

; 120431  FP::Floor
L0000  and      x0, x0, #0xffffffff00000000
L0001  ret

; 120432  FP::Ceiling
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, api_000
L0003  ldrb     w8, [x20, #0x124]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, api_034
L0007  ldr      x0, [x0, #0x698]
L0008  bl       api_002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x124]
L0011  cbz      w19, L0023
L0012  adrp     x20, api_034
L0013  ldr      x20, [x20, #0x698]
L0014  ldr      x0, [x20]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       api_013
L0018  ldr      x0, [x20]
L0019  ldr      x8, [x0, #0xb8]
L0020  and      x9, x19, #0xffffffff00000000
L0021  ldr      x8, [x8, #0x18]
L0022  add      x19, x8, x9
L0023  mov      x0, x19
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldr      x20, [sp], #0x20
L0026  ret

; 120433  FP::Round
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, api_000
L0004  adrp     x21, api_034
L0005  ldrb     w8, [x19, #0x125]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, api_034
L0010  ldr      x0, [x0, #0x698]
L0011  bl       api_002
L0012  mov      w8, #1
L0013  strb     w8, [x19, #0x125]
L0014  ldr      x0, [x21]
L0015  and      x22, x20, #0xffffffff
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       api_013
L0019  lsr      x8, x22, #0x1f
L0020  and      x19, x20, #0xffffffff00000000
L0021  cbz      x8, L0034
L0022  mov      w8, #-0x80000000
L0023  cmp      x22, x8
L0024  b.ne     L0026
L0025  tbz      x20, #0x20, L0034
L0026  ldr      x0, [x21]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0031
L0029  bl       api_013
L0030  ldr      x0, [x21]
L0031  ldr      x8, [x0, #0xb8]
L0032  ldr      x8, [x8, #0x18]
L0033  add      x19, x8, x19
L0034  mov      x0, x19
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret

; 120434  FP::op_Addition
L0000  add      x0, x1, x0
L0001  ret

; 120435  FP::op_Subtraction
L0000  sub      x0, x0, x1
L0001  ret

; 120436  FP::FastSub
L0000  sub      x0, x0, x1
L0001  ret

; 120437  FP::op_Multiply
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, api_000
L0004  adrp     x22, api_034
L0005  ldrb     w8, [x21, #0x126]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, api_034
L0011  ldr      x0, [x0, #0x698]
L0012  bl       api_002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x126]
L0015  ldr      x0, [x22]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       api_013
L0019  asr      x11, x20, #0x20
L0020  and      x8, x20, #0xffffffff
L0021  and      x9, x19, #0xffffffff
L0022  asr      x10, x19, #0x20
L0023  mul      x11, x11, x19
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  mul      x9, x9, x8
L0027  madd     x8, x10, x8, x11
L0028  add      x0, x8, x9, lsr #32
L0029  ldr      x22, [sp], #0x30
L0030  ret

; 120438  FP::FastMul
L0000  and      x8, x0, #0xffffffff
L0001  and      x9, x1, #0xffffffff
L0002  asr      x10, x1, #0x20
L0003  mul      x9, x9, x8
L0004  mul      x8, x10, x8
L0005  asr      x10, x0, #0x20
L0006  add      x8, x8, x9, lsr #32
L0007  madd     x0, x10, x1, x8
L0008  ret

; 120442  FP::op_UnaryNegation
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, api_000
L0003  ldrb     w8, [x20, #0x129]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, api_034
L0007  ldr      x0, [x0, #0x698]
L0008  bl       api_002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x129]
L0011  mov      x8, #-0x8000000000000000
L0012  cmp      x19, x8
L0013  b.ne     L0024
L0014  adrp     x19, api_034
L0015  ldr      x19, [x19, #0x698]
L0016  ldr      x0, [x19]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0021
L0019  bl       api_013
L0020  ldr      x0, [x19]
L0021  ldr      x8, [x0, #0xb8]
L0022  ldr      x0, [x8, #8]
L0023  b        L0025
L0024  neg      x0, x19
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldr      x20, [sp], #0x20
L0027  ret

; 120443  FP::op_Equality
L0000  cmp      x0, x1
L0001  cset     w0, eq
L0002  ret

; 120444  FP::op_Inequality
L0000  cmp      x0, x1
L0001  cset     w0, ne
L0002  ret

; 120445  FP::op_GreaterThan
L0000  cmp      x0, x1
L0001  cset     w0, gt
L0002  ret

; 120446  FP::op_LessThan
L0000  cmp      x0, x1
L0001  cset     w0, lt
L0002  ret

; 120447  FP::op_GreaterThanOrEqual
L0000  cmp      x0, x1
L0001  cset     w0, ge
L0002  ret

; 120448  FP::op_LessThanOrEqual
L0000  cmp      x0, x1
L0001  cset     w0, le
L0002  ret

; 120462  FP::op_Implicit
L0000  lsl      x0, x0, #0x20
L0001  ret

; 120463  FP::AsFloat
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, api_000
L0003  adrp     x20, api_034
L0004  ldrb     w8, [x21, #0x132]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, api_034
L0009  ldr      x0, [x0, #0x698]
L0010  bl       api_002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x132]
L0013  ldr      x0, [x20]
L0014  ldr      x19, [x19]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0018
L0017  bl       api_013
L0018  scvtf    s0, x19
L0019  ldp      x19, x30, [sp, #0x10]
L0020  mov      w8, #0x2f800000
L0021  fmov     s1, w8
L0022  fmul     s0, s0, s1
L0023  ldp      x21, x20, [sp], #0x20
L0024  ret

; 120464  FP::AsInt
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, api_000
L0003  adrp     x20, api_034
L0004  ldrb     w8, [x21, #0x133]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, api_034
L0009  ldr      x0, [x0, #0x698]
L0010  bl       api_002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x133]
L0013  ldr      x0, [x20]
L0014  ldr      x19, [x19]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0018
L0017  bl       api_013
L0018  lsr      x0, x19, #0x20
L0019  ldp      x19, x30, [sp, #0x10]
L0020  ldp      x21, x20, [sp], #0x20
L0021  ret

; 120465  FP::AsLong
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, api_000
L0003  adrp     x20, api_034
L0004  ldrb     w8, [x21, #0x134]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, api_034
L0009  ldr      x0, [x0, #0x698]
L0010  bl       api_002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x134]
L0013  ldr      x0, [x20]
L0014  ldr      x19, [x19]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0018
L0017  bl       api_013
L0018  asr      x0, x19, #0x20
L0019  ldp      x19, x30, [sp, #0x10]
L0020  ldp      x21, x20, [sp], #0x20
L0021  ret

; 120466  FP::ToFloat
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, api_000
L0003  adrp     x21, api_034
L0004  ldrb     w8, [x20, #0x135]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, api_034
L0009  ldr      x0, [x0, #0x698]
L0010  bl       api_002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x135]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       api_013
L0017  scvtf    s0, x19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      w8, #0x2f800000
L0020  fmov     s1, w8
L0021  fmul     s0, s0, s1
L0022  ldp      x21, x20, [sp], #0x20
L0023  ret

; 120467  FP::ToInt
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, api_000
L0003  adrp     x21, api_034
L0004  ldrb     w8, [x20, #0x136]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, api_034
L0009  ldr      x0, [x0, #0x698]
L0010  bl       api_002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x136]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       api_013
L0017  lsr      x0, x19, #0x20
L0018  ldp      x19, x30, [sp, #0x10]
L0019  ldp      x21, x20, [sp], #0x20
L0020  ret

; 120471  FP::Equals
L0000  ldr      x8, [x0]
L0001  cmp      x8, x1
L0002  cset     w0, eq
L0003  ret

; 120475  FP::FromRaw
L0000  ret

; 120476  FP::get_RawValue
L0000  ldr      x0, [x0]
L0001  ret

; 120477  FP::.ctor
L0000  str      x1, [x0]
L0001  ret

; 120478  FP::.ctor
L0000  lsl      x8, x1, #0x20
L0001  str      x8, [x0]
L0002  ret
