; 100517  Int128::.ctor(upper, lower)
L0000  stp      x2, x1, [x0]
L0001  ret

; 100518  Int128::.ctor(rawLower, rawUpper, unused)
L0000  stp      x1, x2, [x0]
L0001  ret

; 100519  Int128::get_Upper()
L0000  ldr      x0, [x0, #8]
L0001  ret

; 100520  Int128::get_Lower()
L0000  ldr      x0, [x0]
L0001  ret

; 100521  Int128::get_IsZero()
L0000  ldr      x8, [x0, #8]
L0001  cbz      x8, L0004
L0002  mov      w0, wzr
L0003  ret
L0004  ldr      x8, [x0]
L0005  cmp      x8, #0
L0006  cset     w0, eq
L0007  ret

; 100522  Int128::get_IsNegative()
L0000  ldr      x8, [x0, #8]
L0001  lsr      x0, x8, #0x3f
L0002  ret

; 100523  Int128::Abs(value)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xf9]
L0006  ldr      x21, [x21, #0xa50]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xf9]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x21]
L0020  ldr      x8, [x0, #0xb8]
L0021  ldr      x9, [x8, #0x30]
L0022  cmp      x20, x9
L0023  b.ne     L0027
L0024  ldr      x8, [x8, #0x38]
L0025  cmp      x19, x8
L0026  b.eq     L0048
L0027  ldr      w8, [x0, #0xe0]
L0028  cbz      w8, L0031
L0029  tbz      x19, #0x3f, L0042
L0030  b        L0033
L0031  bl       ext_00016
L0032  tbz      x19, #0x3f, L0042
L0033  ldr      x0, [x21]
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  mov      x0, x20
L0038  mov      x1, x19
L0039  bl       Int128::op_UnaryNegation
L0040  mov      x20, x0
L0041  mov      x19, x1
L0042  mov      x0, x20
L0043  mov      x1, x19
L0044  ldp      x19, x30, [sp, #0x20]
L0045  ldp      x21, x20, [sp, #0x10]
L0046  ldr      x22, [sp], #0x30
L0047  ret
L0048  adrp     x0, ext_00332
L0049  ldr      x0, [x0, #0x888]
L0050  bl       ext_00025
L0051  bl       ext_00004
L0052  mov      x19, x0
L0053  adrp     x0, ext_00332
L0054  ldr      x0, [x0, #0x890]
L0055  bl       ext_00025
L0056  mov      x1, x0
L0057  mov      x0, x19
L0058  mov      x2, xzr
L0059  bl       ext_00354
L0060  adrp     x0, ext_00332
L0061  ldr      x0, [x0, #0x898]
L0062  bl       ext_00025
L0063  mov      x1, x0
L0064  mov      x0, x19
L0065  bl       ext_00021

; 100524  Int128::Max(x, y)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00336
L0005  adrp     x24, ext_00001
L0006  ldrb     w8, [x23, #0xfa]
L0007  ldr      x24, [x24, #0xa50]
L0008  mov      x19, x3
L0009  mov      x21, x2
L0010  mov      x20, x1
L0011  mov      x22, x0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x23, #0xfa]
L0018  ldr      x0, [x24]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  cmp      x22, x21
L0023  cset     w8, hs
L0024  cmp      x20, x19
L0025  cset     w9, gt
L0026  csel     w8, w8, w9, eq
L0027  cmp      w8, #0
L0028  csel     x0, x22, x21, ne
L0029  csel     x1, x20, x19, ne
L0030  ldp      x19, x30, [sp, #0x30]
L0031  ldp      x21, x20, [sp, #0x20]
L0032  ldp      x23, x22, [sp, #0x10]
L0033  ldr      x24, [sp], #0x40
L0034  ret

; 100525  Int128::Min(x, y)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00336
L0005  adrp     x24, ext_00001
L0006  ldrb     w8, [x23, #0xfb]
L0007  ldr      x24, [x24, #0xa50]
L0008  mov      x19, x3
L0009  mov      x21, x2
L0010  mov      x20, x1
L0011  mov      x22, x0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x23, #0xfb]
L0018  ldr      x0, [x24]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  cmp      x22, x21
L0023  cset     w8, ls
L0024  cmp      x20, x19
L0025  cset     w9, lt
L0026  csel     w8, w8, w9, eq
L0027  cmp      w8, #0
L0028  csel     x0, x22, x21, ne
L0029  csel     x1, x20, x19, ne
L0030  ldp      x19, x30, [sp, #0x30]
L0031  ldp      x21, x20, [sp, #0x20]
L0032  ldp      x23, x22, [sp, #0x10]
L0033  ldr      x24, [sp], #0x40
L0034  ret

; 100526  Int128::Clamp(value, min, max)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x26, ext_00336
L0006  adrp     x25, ext_00001
L0007  ldrb     w8, [x26, #0xfc]
L0008  ldr      x25, [x25, #0xa50]
L0009  mov      x19, x5
L0010  mov      x20, x4
L0011  mov      x24, x3
L0012  mov      x23, x2
L0013  mov      x21, x1
L0014  mov      x22, x0
L0015  tbnz     w8, #0, L0021
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xa50]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x26, #0xfc]
L0021  ldr      x0, [x25]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  cmp      x22, x23
L0026  cset     w8, lo
L0027  cmp      x21, x24
L0028  cset     w9, lt
L0029  csel     w8, w8, w9, eq
L0030  tbnz     w8, #0, L0043
L0031  ldr      x0, [x25]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  cmp      x22, x20
L0036  cset     w8, hi
L0037  cmp      x21, x19
L0038  cset     w9, gt
L0039  csel     w8, w8, w9, eq
L0040  cmp      w8, #0
L0041  csel     x23, x20, x22, ne
L0042  csel     x24, x19, x21, ne
L0043  mov      x0, x23
L0044  mov      x1, x24
L0045  ldp      x19, x30, [sp, #0x40]
L0046  ldp      x21, x20, [sp, #0x30]
L0047  ldp      x23, x22, [sp, #0x20]
L0048  ldp      x25, x24, [sp, #0x10]
L0049  ldr      x26, [sp], #0x50
L0050  ret

; 100527  Int128::Lerp(a, b, t)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x25, ext_00336
L0005  adrp     x24, ext_00001
L0006  ldrb     w8, [x25, #0xfd]
L0007  ldr      x24, [x24, #0xa50]
L0008  mov      x21, x4
L0009  mov      x22, x3
L0010  mov      x23, x2
L0011  mov      x19, x1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0019
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x25, #0xfd]
L0019  ldr      x0, [x24]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      x0, x23
L0024  mov      x1, x22
L0025  mov      x2, x20
L0026  mov      x3, x19
L0027  bl       Int128::op_Subtraction
L0028  mov      x2, x21
L0029  bl       Int128::op_Multiply
L0030  adds     x0, x0, x20
L0031  add      x8, x1, x19
L0032  ldp      x19, x30, [sp, #0x30]
L0033  ldp      x21, x20, [sp, #0x20]
L0034  ldp      x23, x22, [sp, #0x10]
L0035  cinc     x1, x8, hs
L0036  ldp      x25, x24, [sp], #0x40
L0037  ret

; 100528  Int128::ToLongClamped()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0xfe]
L0006  ldr      x20, [x20, #0xa50]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xa50]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xfe]
L0014  ldr      x0, [x20]
L0015  ldp      x22, x21, [x19]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  cmp      x22, #0
L0020  cset     w8, lt
L0021  cmp      x21, #0
L0022  cset     w9, gt
L0023  csel     w8, w8, w9, eq
L0024  tbz      w8, #0, L0027
L0025  mov      x0, #0x7fffffffffffffff
L0026  b        L0039
L0027  ldr      x0, [x20]
L0028  ldp      x22, x21, [x19]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  cmp      x22, #0
L0033  cset     w8, ge
L0034  cmn      x21, #1
L0035  cset     w9, lt
L0036  csel     w8, w8, w9, eq
L0037  tbz      w8, #0, L0043
L0038  mov      x0, #-0x8000000000000000
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  ldr      x22, [sp], #0x30
L0042  ret
L0043  ldr      x0, [x20]
L0044  ldp      x20, x19, [x19]
L0045  ldr      w8, [x0, #0xe0]
L0046  cbnz     w8, L0048
L0047  bl       ext_00016
L0048  mov      x0, x20
L0049  mov      x1, x19
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldr      x22, [sp], #0x30
L0053  b        Int128::op_Explicit

; 100529  Int128::ClampToFP()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0xff]
L0006  ldr      x20, [x20, #0xa50]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa50]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0xff]
L0017  ldr      x0, [x20]
L0018  ldp      x22, x21, [x19]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  lsr      x8, x22, #0x1f
L0023  cmp      x8, #0
L0024  cset     w8, ne
L0025  cmp      x21, #0
L0026  adrp     x21, ext_00001
L0027  ldr      x21, [x21, #0x698]
L0028  cset     w9, gt
L0029  csel     w8, w8, w9, eq
L0030  cmp      w8, #1
L0031  b.ne     L0040
L0032  ldr      x0, [x21]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0037
L0035  bl       ext_00016
L0036  ldr      x0, [x21]
L0037  ldr      x8, [x0, #0xb8]
L0038  ldr      x0, [x8, #8]
L0039  b        L0060
L0040  ldr      x0, [x20]
L0041  ldp      x23, x22, [x19]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_00016
L0045  mov      x8, #-0x80000000
L0046  cmp      x23, x8
L0047  cset     w8, lo
L0048  cmn      x22, #1
L0049  cset     w9, lt
L0050  csel     w8, w8, w9, eq
L0051  cmp      w8, #1
L0052  b.ne     L0064
L0053  ldr      x0, [x21]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0058
L0056  bl       ext_00016
L0057  ldr      x0, [x21]
L0058  ldr      x8, [x0, #0xb8]
L0059  ldr      x0, [x8, #0x10]
L0060  ldp      x19, x30, [sp, #0x20]
L0061  ldp      x21, x20, [sp, #0x10]
L0062  ldp      x23, x22, [sp], #0x30
L0063  ret
L0064  ldr      x0, [x20]
L0065  ldp      x20, x19, [x19]
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0069
L0068  bl       ext_00016
L0069  mov      x0, x20
L0070  mov      x1, x19
L0071  bl       Int128::op_Explicit
L0072  ldr      x8, [x21]
L0073  mov      x19, x0
L0074  ldr      w9, [x8, #0xe0]
L0075  cbnz     w9, L0078
L0076  mov      x0, x8
L0077  bl       ext_00016
L0078  mov      x0, x19
L0079  ldp      x19, x30, [sp, #0x20]
L0080  ldp      x21, x20, [sp, #0x10]
L0081  mov      x1, xzr
L0082  ldp      x23, x22, [sp], #0x30
L0083  b        FP::op_Implicit

; 100530  Int128::op_Addition(left, right)
L0000  adds     x0, x2, x0
L0001  add      x8, x3, x1
L0002  cinc     x1, x8, hs
L0003  ret

; 100531  Int128::op_Subtraction(left, right)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00336
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x24, #0x100]
L0007  ldr      x23, [x23, #0xa50]
L0008  mov      x21, x3
L0009  mov      x22, x2
L0010  mov      x19, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x24, #0x100]
L0018  ldr      x0, [x23]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      x0, x22
L0023  mov      x1, x21
L0024  bl       Int128::op_UnaryNegation
L0025  adds     x0, x0, x20
L0026  add      x8, x1, x19
L0027  ldp      x19, x30, [sp, #0x30]
L0028  ldp      x21, x20, [sp, #0x20]
L0029  ldp      x23, x22, [sp, #0x10]
L0030  cinc     x1, x8, hs
L0031  ldr      x24, [sp], #0x40
L0032  ret

; 100532  Int128::op_UnaryNegation(value)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0x101]
L0006  ldr      x21, [x21, #0xa50]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0x101]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  orr      x8, x19, x20
L0020  cbz      x8, L0026
L0021  neg      x8, x19
L0022  cmp      x20, #0
L0023  neg      x0, x20
L0024  csinv    x1, x8, x19, eq
L0025  b        L0033
L0026  ldr      x0, [x21]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0031
L0029  bl       ext_00016
L0030  ldr      x0, [x21]
L0031  ldr      x8, [x0, #0xb8]
L0032  ldp      x0, x1, [x8]
L0033  ldp      x19, x30, [sp, #0x20]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  ldr      x22, [sp], #0x30
L0036  ret

; 100533  Int128::op_Multiply(left, right)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00336
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x23, #0x102]
L0006  ldr      x22, [x22, #0xa50]
L0007  mov      w20, w2
L0008  mov      x19, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x23, #0x102]
L0016  ldr      x0, [x22]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  sbfx     x3, x20, #0x1f, #1
L0021  sxtw     x2, w20
L0022  mov      x0, x21
L0023  mov      x1, x19
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  ldp      x23, x22, [sp], #0x30
L0027  b        Int128::op_Multiply

; 100534  Int128::op_Multiply(left, right)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00336
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x23, #0x103]
L0006  ldr      x22, [x22, #0xa50]
L0007  mov      x19, x2
L0008  mov      x20, x1
L0009  mov      w21, w0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x23, #0x103]
L0016  ldr      x0, [x22]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  sbfx     x1, x21, #0x1f, #1
L0021  sxtw     x0, w21
L0022  mov      x2, x20
L0023  mov      x3, x19
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  ldp      x23, x22, [sp], #0x30
L0027  b        Int128::op_Multiply

; 100535  Int128::op_Multiply(left, right)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00336
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x23, #0x104]
L0006  ldr      x22, [x22, #0xa50]
L0007  mov      x19, x2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x23, #0x104]
L0016  ldr      x0, [x22]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  asr      x3, x19, #0x3f
L0021  mov      x0, x21
L0022  mov      x1, x20
L0023  mov      x2, x19
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  ldp      x23, x22, [sp], #0x30
L0027  b        Int128::op_Multiply

; 100536  Int128::op_Multiply(left, right)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00336
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x23, #0x105]
L0006  ldr      x22, [x22, #0xa50]
L0007  mov      x19, x2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x23, #0x105]
L0016  ldr      x0, [x22]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  asr      x1, x21, #0x3f
L0021  mov      x0, x21
L0022  mov      x2, x20
L0023  mov      x3, x19
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  ldp      x23, x22, [sp], #0x30
L0027  b        Int128::op_Multiply

; 100537  Int128::op_Division(left, right)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00336
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x23, #0x106]
L0006  ldr      x22, [x22, #0xa50]
L0007  mov      w20, w2
L0008  mov      x19, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x23, #0x106]
L0016  ldr      x0, [x22]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  sbfx     x3, x20, #0x1f, #1
L0021  sxtw     x2, w20
L0022  mov      x0, x21
L0023  mov      x1, x19
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  ldp      x23, x22, [sp], #0x30
L0027  b        Int128::op_Division

; 100538  Int128::op_Division(left, right)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00336
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x23, #0x107]
L0006  ldr      x22, [x22, #0xa50]
L0007  mov      x19, x2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x23, #0x107]
L0016  ldr      x0, [x22]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  asr      x3, x19, #0x3f
L0021  mov      x0, x21
L0022  mov      x1, x20
L0023  mov      x2, x19
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  ldp      x23, x22, [sp], #0x30
L0027  b        Int128::op_Division

; 100539  Int128::op_Multiply(left, right)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00336
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x24, #0x108]
L0007  ldr      x23, [x23, #0xa50]
L0008  mov      x21, x3
L0009  mov      x19, x2
L0010  mov      x20, x1
L0011  mov      x22, x0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x24, #0x108]
L0018  ldr      x0, [x23]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbz      w8, L0024
L0021  tbnz     x20, #0x3f, L0026
L0022  mov      w24, wzr
L0023  b        L0036
L0024  bl       ext_00016
L0025  tbz      x20, #0x3f, L0022
L0026  ldr      x0, [x23]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  mov      x0, x22
L0031  mov      x1, x20
L0032  bl       Int128::op_UnaryNegation
L0033  mov      x22, x0
L0034  mov      x20, x1
L0035  mov      w24, #1
L0036  ldr      x0, [x23]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbz      w8, L0041
L0039  tbz      x21, #0x3f, L0053
L0040  b        L0043
L0041  bl       ext_00016
L0042  tbz      x21, #0x3f, L0053
L0043  ldr      x0, [x23]
L0044  ldr      w8, [x0, #0xe0]
L0045  cbnz     w8, L0047
L0046  bl       ext_00016
L0047  mov      x0, x19
L0048  mov      x1, x21
L0049  bl       Int128::op_UnaryNegation
L0050  mov      x19, x0
L0051  mov      x21, x1
L0052  eor      w24, w24, #1
L0053  and      x10, x22, #0xffffffff
L0054  and      x11, x19, #0xffffffff
L0055  ldr      x0, [x23]
L0056  lsr      x9, x19, #0x20
L0057  mul      x12, x21, x22
L0058  mul      x21, x11, x10
L0059  lsr      x8, x22, #0x20
L0060  mul      x10, x9, x10
L0061  lsr      x13, x21, #0x20
L0062  mul      x11, x11, x8
L0063  madd     x12, x19, x20, x12
L0064  add      x13, x13, w10, uxtw
L0065  add      x20, x13, w11, uxtw
L0066  ldr      w13, [x0, #0xe0]
L0067  nop
L0068  madd     x8, x9, x8, x12
L0069  add      x8, x8, x10, lsr #32
L0070  add      x8, x8, x11, lsr #32
L0071  add      x19, x8, x20, lsr #32
L0072  cbnz     w13, L0074
L0073  bl       ext_00016
L0074  bfi      x21, x20, #0x20, #0x20
L0075  cbz      w24, L0085
L0076  ldr      x0, [x23]
L0077  ldr      w8, [x0, #0xe0]
L0078  cbnz     w8, L0080
L0079  bl       ext_00016
L0080  mov      x0, x21
L0081  mov      x1, x19
L0082  bl       Int128::op_UnaryNegation
L0083  mov      x21, x0
L0084  mov      x19, x1
L0085  mov      x0, x21
L0086  mov      x1, x19
L0087  ldp      x19, x30, [sp, #0x30]
L0088  ldp      x21, x20, [sp, #0x20]
L0089  ldp      x23, x22, [sp, #0x10]
L0090  ldr      x24, [sp], #0x40
L0091  ret

; 100540  Int128::op_Multiply(x, y)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00336
L0005  str      x2, [sp, #8]
L0006  adrp     x21, ext_00001
L0007  ldrb     w8, [x22, #0x109]
L0008  ldr      x21, [x21, #0x698]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0x109]
L0020  ldr      x0, [x21]
L0021  str      xzr, [sp]
L0022  adrp     x21, ext_00001
L0023  ldr      w8, [x0, #0xe0]
L0024  ldr      x21, [x21, #0xa50]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  add      x0, sp, #8
L0028  mov      x1, xzr
L0029  bl       FP::AsLong
L0030  ldr      w9, [sp, #8]
L0031  ldr      x8, [x21]
L0032  mov      x21, x0
L0033  str      x9, [sp, #8]
L0034  ldr      w9, [x8, #0xe0]
L0035  cbnz     w9, L0038
L0036  mov      x0, x8
L0037  bl       ext_00016
L0038  asr      x3, x21, #0x3f
L0039  mov      x0, x20
L0040  mov      x1, x19
L0041  mov      x2, x21
L0042  bl       Int128::op_Multiply
L0043  ldr      x22, [sp, #8]
L0044  mov      x21, x0
L0045  mov      w0, #0x4240
L0046  mov      x23, x1
L0047  movk     w0, #0xf, lsl #16
L0048  mov      x1, xzr
L0049  bl       FP::op_Implicit
L0050  mov      x1, x0
L0051  mov      x0, x22
L0052  mov      x2, xzr
L0053  bl       FP::op_Multiply
L0054  str      x0, [sp]
L0055  mov      x0, sp
L0056  mov      x1, xzr
L0057  bl       FP::AsLong
L0058  mov      x2, x0
L0059  asr      x3, x0, #0x3f
L0060  mov      x0, x20
L0061  mov      x1, x19
L0062  bl       Int128::op_Multiply
L0063  mov      w2, #0x4240
L0064  movk     w2, #0xf, lsl #16
L0065  mov      x3, xzr
L0066  bl       Int128::op_Division
L0067  adds     x0, x0, x21
L0068  add      x8, x1, x23
L0069  ldp      x19, x30, [sp, #0x30]
L0070  ldp      x21, x20, [sp, #0x20]
L0071  ldp      x23, x22, [sp, #0x10]
L0072  cinc     x1, x8, hs
L0073  add      sp, sp, #0x40
L0074  ret

; 100541  Int128::op_Division(left, right)
L0000  sub      sp, sp, #0x50
L0001  str      x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x24, ext_00336
L0006  adrp     x23, ext_00001
L0007  ldrb     w8, [x24, #0x10a]
L0008  ldr      x23, [x23, #0xa50]
L0009  mov      x19, x3
L0010  mov      x20, x2
L0011  mov      x21, x1
L0012  mov      x22, x0
L0013  tbnz     w8, #0, L0019
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x24, #0x10a]
L0019  ldr      x0, [x23]
L0020  stp      xzr, xzr, [sp]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  orr      x8, x19, x20
L0025  cbz      x8, L0042
L0026  ldr      x0, [x23]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  mov      x4, sp
L0031  mov      x0, x22
L0032  mov      x1, x21
L0033  mov      x2, x20
L0034  mov      x3, x19
L0035  bl       Int128::Divide
L0036  ldp      x19, x30, [sp, #0x40]
L0037  ldp      x21, x20, [sp, #0x30]
L0038  ldp      x23, x22, [sp, #0x20]
L0039  ldr      x24, [sp, #0x10]
L0040  add      sp, sp, #0x50
L0041  ret
L0042  adrp     x0, ext_00332
L0043  ldr      x0, [x0, #0x8a0]
L0044  bl       ext_00025
L0045  bl       ext_00004
L0046  mov      x1, xzr
L0047  mov      x19, x0
L0048  bl       ext_00355
L0049  adrp     x0, ext_00332
L0050  ldr      x0, [x0, #0x8a8]
L0051  bl       ext_00025
L0052  mov      x1, x0
L0053  mov      x0, x19
L0054  bl       ext_00021

; 100542  Int128::op_Modulus(left, right)
L0000  sub      sp, sp, #0x50
L0001  str      x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x24, ext_00336
L0006  adrp     x23, ext_00001
L0007  ldrb     w8, [x24, #0x10b]
L0008  ldr      x23, [x23, #0xa50]
L0009  mov      x19, x3
L0010  mov      x20, x2
L0011  mov      x21, x1
L0012  mov      x22, x0
L0013  tbnz     w8, #0, L0019
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x24, #0x10b]
L0019  ldr      x0, [x23]
L0020  stp      xzr, xzr, [sp]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  orr      x8, x19, x20
L0025  cbz      x8, L0043
L0026  ldr      x0, [x23]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  mov      x4, sp
L0031  mov      x0, x22
L0032  mov      x1, x21
L0033  mov      x2, x20
L0034  mov      x3, x19
L0035  bl       Int128::Divide
L0036  ldp      x0, x1, [sp]
L0037  ldp      x19, x30, [sp, #0x40]
L0038  ldp      x21, x20, [sp, #0x30]
L0039  ldp      x23, x22, [sp, #0x20]
L0040  ldr      x24, [sp, #0x10]
L0041  add      sp, sp, #0x50
L0042  ret
L0043  adrp     x0, ext_00332
L0044  ldr      x0, [x0, #0x8a0]
L0045  bl       ext_00025
L0046  bl       ext_00004
L0047  mov      x1, xzr
L0048  mov      x19, x0
L0049  bl       ext_00355
L0050  adrp     x0, ext_00332
L0051  ldr      x0, [x0, #0x8b8]
L0052  bl       ext_00025
L0053  mov      x1, x0
L0054  mov      x0, x19
L0055  bl       ext_00021

; 100543  Int128::GetPercent(x, y)
L0000  sub      sp, sp, #0x40
L0001  stp      x1, x22, [sp, #8]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00336
L0005  str      x0, [sp]
L0006  adrp     x21, ext_00001
L0007  ldrb     w8, [x22, #0x10c]
L0008  ldr      x21, [x21, #0xa50]
L0009  mov      x19, x3
L0010  mov      x20, x2
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0x10c]
L0020  ldr      x0, [x21]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0025
L0023  bl       ext_00016
L0024  ldr      x0, [x21]
L0025  ldr      x8, [x0, #0xb8]
L0026  ldr      x9, [x8]
L0027  cmp      x20, x9
L0028  b.ne     L0042
L0029  ldr      x8, [x8, #8]
L0030  cmp      x19, x8
L0031  b.ne     L0042
L0032  adrp     x19, ext_00001
L0033  ldr      x19, [x19, #0x698]
L0034  ldr      x0, [x19]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0039
L0037  bl       ext_00016
L0038  ldr      x0, [x19]
L0039  ldr      x8, [x0, #0xb8]
L0040  ldr      x0, [x8, #0x18]
L0041  b        L0049
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_00016
L0045  mov      x0, sp
L0046  mov      x1, x20
L0047  mov      x2, x19
L0048  bl       Int128::DivideToFP
L0049  ldp      x19, x30, [sp, #0x30]
L0050  ldp      x21, x20, [sp, #0x20]
L0051  ldr      x22, [sp, #0x10]
L0052  add      sp, sp, #0x40
L0053  ret

; 100544  Int128::DivideToFP(divisor)
L0000  sub      sp, sp, #0x60
L0001  stp      x25, x24, [sp, #0x20]
L0002  stp      x23, x22, [sp, #0x30]
L0003  stp      x21, x20, [sp, #0x40]
L0004  stp      x19, x30, [sp, #0x50]
L0005  adrp     x22, ext_00336
L0006  adrp     x25, ext_00001
L0007  ldrb     w8, [x22, #0x10d]
L0008  ldr      x25, [x25, #0xa50]
L0009  mov      x19, x2
L0010  mov      x20, x1
L0011  mov      x21, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xb48]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xa50]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0x10d]
L0024  ldr      x0, [x25]
L0025  stp      xzr, xzr, [sp, #0x10]
L0026  stp      xzr, xzr, [sp]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  adrp     x24, ext_00001
L0031  ldr      x24, [x24, #0x698]
L0032  orr      x8, x19, x20
L0033  cbz      x8, L0062
L0034  ldr      x0, [x25]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0038
L0037  bl       ext_00016
L0038  ldp      x0, x22, [x21]
L0039  mov      x4, sp
L0040  mov      x2, x20
L0041  mov      x3, x19
L0042  mov      x1, x22
L0043  bl       Int128::Divide
L0044  ldr      x21, [sp, #8]
L0045  stp      x0, x1, [sp, #0x10]
L0046  tbz      x21, #0x3f, L0057
L0047  ldr      x0, [x25]
L0048  ldr      x23, [sp]
L0049  ldr      w8, [x0, #0xe0]
L0050  cbnz     w8, L0052
L0051  bl       ext_00016
L0052  mov      x0, x23
L0053  mov      x1, x21
L0054  bl       Int128::op_UnaryNegation
L0055  mov      x21, x1
L0056  stp      x0, x1, [sp]
L0057  ldr      x0, [x25]
L0058  ldr      w8, [x0, #0xe0]
L0059  cbz      w8, L0070
L0060  cbnz     x21, L0074
L0061  b        L0072
L0062  ldr      x0, [x24]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0067
L0065  bl       ext_00016
L0066  ldr      x0, [x24]
L0067  ldr      x8, [x0, #0xb8]
L0068  ldr      x0, [x8, #0x30]
L0069  b        L0213
L0070  bl       ext_00016
L0071  cbnz     x21, L0074
L0072  ldr      x8, [sp]
L0073  cbz      x8, L0207
L0074  ldr      x0, [x25]
L0075  ldr      w8, [x0, #0xe0]
L0076  cbnz     w8, L0079
L0077  bl       ext_00016
L0078  ldr      x0, [x25]
L0079  ldr      x8, [x0, #0xb8]
L0080  adrp     x23, ext_00191
L0081  eor      x22, x22, x19
L0082  ldr      x9, [x8, #0x30]
L0083  ldr      x23, [x23, #0xb48]
L0084  cmp      x20, x9
L0085  b.ne     L0142
L0086  ldr      x8, [x8, #0x38]
L0087  cmp      x19, x8
L0088  b.ne     L0142
L0089  ldr      w8, [x0, #0xe0]
L0090  ldr      x19, [sp]
L0091  cbnz     w8, L0093
L0092  bl       ext_00016
L0093  mov      w2, #0x2710
L0094  mov      x0, x19
L0095  mov      x1, x21
L0096  bl       Int128::DivideRemainderByMinValueMagnitude
L0097  ldr      x8, [x23]
L0098  mov      x19, x0
L0099  ldr      w9, [x8, #0xe0]
L0100  cbnz     w9, L0103
L0101  mov      x0, x8
L0102  bl       ext_00016
L0103  mov      x0, x19
L0104  mov      x1, xzr
L0105  bl       ext_00356
L0106  mov      x19, x0
L0107  ldr      x0, [x24]
L0108  mov      x20, x1
L0109  ldr      w8, [x0, #0xe0]
L0110  cbnz     w8, L0112
L0111  bl       ext_00016
L0112  mov      x0, x19
L0113  mov      x1, x20
L0114  mov      x2, xzr
L0115  bl       FP::op_Explicit
L0116  mov      x19, x0
L0117  mov      w0, #0x2710
L0118  mov      x1, xzr
L0119  bl       FP::op_Implicit
L0120  mov      x1, x0
L0121  mov      x0, x19
L0122  mov      x2, xzr
L0123  bl       FP::op_Division
L0124  ldr      x8, [x25]
L0125  mov      x19, x0
L0126  ldr      w9, [x8, #0xe0]
L0127  cbnz     w9, L0130
L0128  mov      x0, x8
L0129  bl       ext_00016
L0130  add      x0, sp, #0x10
L0131  bl       Int128::ClampToFP
L0132  ldr      x8, [x24]
L0133  mov      x20, x0
L0134  ldr      w9, [x8, #0xe0]
L0135  cbz      w9, L0203
L0136  tbnz     x22, #0x3f, L0198
L0137  mov      x0, x20
L0138  mov      x1, x19
L0139  mov      x2, xzr
L0140  bl       FP::op_Addition
L0141  b        L0213
L0142  ldr      w8, [x0, #0xe0]
L0143  cbnz     w8, L0145
L0144  bl       ext_00016
L0145  mov      x0, x20
L0146  mov      x1, x19
L0147  bl       Int128::Abs
L0148  ldr      x2, [sp]
L0149  mov      x19, x0
L0150  mov      x20, x1
L0151  mov      w0, #0x2710
L0152  mov      x1, xzr
L0153  mov      x3, x21
L0154  bl       Int128::op_Multiply
L0155  mov      x2, x19
L0156  mov      x3, x20
L0157  bl       Int128::op_Division
L0158  ldr      x8, [x23]
L0159  mov      x19, x0
L0160  ldr      w9, [x8, #0xe0]
L0161  cbnz     w9, L0164
L0162  mov      x0, x8
L0163  bl       ext_00016
L0164  mov      x0, x19
L0165  mov      x1, xzr
L0166  bl       ext_00356
L0167  mov      x19, x0
L0168  ldr      x0, [x24]
L0169  mov      x20, x1
L0170  ldr      w8, [x0, #0xe0]
L0171  cbnz     w8, L0173
L0172  bl       ext_00016
L0173  mov      x0, x19
L0174  mov      x1, x20
L0175  mov      x2, xzr
L0176  bl       FP::op_Explicit
L0177  mov      x19, x0
L0178  mov      w0, #0x2710
L0179  mov      x1, xzr
L0180  bl       FP::op_Implicit
L0181  mov      x1, x0
L0182  mov      x0, x19
L0183  mov      x2, xzr
L0184  bl       FP::op_Division
L0185  ldr      x8, [x25]
L0186  mov      x19, x0
L0187  ldr      w9, [x8, #0xe0]
L0188  cbnz     w9, L0191
L0189  mov      x0, x8
L0190  bl       ext_00016
L0191  add      x0, sp, #0x10
L0192  bl       Int128::ClampToFP
L0193  ldr      x8, [x24]
L0194  mov      x20, x0
L0195  ldr      w9, [x8, #0xe0]
L0196  cbz      w9, L0203
L0197  tbz      x22, #0x3f, L0137
L0198  mov      x0, x20
L0199  mov      x1, x19
L0200  mov      x2, xzr
L0201  bl       FP::op_Subtraction
L0202  b        L0213
L0203  mov      x0, x8
L0204  bl       ext_00016
L0205  tbz      x22, #0x3f, L0137
L0206  b        L0198
L0207  ldr      x0, [x25]
L0208  ldr      w8, [x0, #0xe0]
L0209  cbnz     w8, L0211
L0210  bl       ext_00016
L0211  add      x0, sp, #0x10
L0212  bl       Int128::ClampToFP
L0213  ldp      x19, x30, [sp, #0x50]
L0214  ldp      x21, x20, [sp, #0x40]
L0215  ldp      x23, x22, [sp, #0x30]
L0216  ldp      x25, x24, [sp, #0x20]
L0217  add      sp, sp, #0x60
L0218  ret

; 100545  Int128::DivideRemainderByMinValueMagnitude(remainder, scale)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00336
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x22, #0x10e]
L0007  ldr      x23, [x23, #0xa50]
L0008  mov      x19, x2
L0009  mov      x20, x1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa50]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0x10e]
L0017  ldr      x0, [x23]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0023
L0020  bl       ext_00016
L0021  ldr      x0, [x23]
L0022  ldr      w8, [x0, #0xe0]
L0023  cmp      w8, #0
L0024  cset     w8, eq
L0025  cmp      x19, #1
L0026  b.lt     L0058
L0027  ldr      x9, [x0, #0xb8]
L0028  mov      x22, xzr
L0029  ldp      x25, x24, [x9]
L0030  tbz      w8, #0, L0032
L0031  bl       ext_00016
L0032  cmn      x21, x25
L0033  add      x8, x24, x20
L0034  cinc     x24, x8, hs
L0035  add      x25, x25, x21
L0036  tbz      x24, #0x3f, L0043
L0037  ldr      x0, [x23]
L0038  ldr      w8, [x0, #0xe0]
L0039  cbnz     w8, L0041
L0040  bl       ext_00016
L0041  and      x24, x24, #0x7fffffffffffffff
L0042  add      x22, x22, #1
L0043  ldr      x0, [x23]
L0044  ldr      w8, [x0, #0xe0]
L0045  cmp      w8, #0
L0046  cset     w8, eq
L0047  subs     x19, x19, #1
L0048  b.ne     L0030
L0049  cbz      w8, L0051
L0050  bl       ext_00016
L0051  asr      x1, x22, #0x3f
L0052  mov      x0, x22
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x21, x20, [sp, #0x20]
L0055  ldp      x23, x22, [sp, #0x10]
L0056  ldp      x25, x24, [sp], #0x40
L0057  ret
L0058  mov      x22, xzr
L0059  cbnz     w8, L0050
L0060  b        L0051

; 100546  Int128::Divide(dividend, divisor, remainder)
L0000  sub      sp, sp, #0x70
L0001  str      x26, [sp, #0x20]
L0002  stp      x25, x24, [sp, #0x30]
L0003  stp      x23, x22, [sp, #0x40]
L0004  stp      x21, x20, [sp, #0x50]
L0005  stp      x19, x30, [sp, #0x60]
L0006  adrp     x25, ext_00336
L0007  adrp     x24, ext_00001
L0008  ldrb     w8, [x25, #0x10f]
L0009  ldr      x24, [x24, #0xa50]
L0010  mov      x19, x4
L0011  mov      x23, x3
L0012  mov      x22, x2
L0013  mov      x20, x1
L0014  mov      x21, x0
L0015  tbnz     w8, #0, L0021
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xa50]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x25, #0x10f]
L0021  ldr      x0, [x24]
L0022  str      xzr, [sp, #0x28]
L0023  stp      xzr, xzr, [sp, #0x10]
L0024  str      xzr, [sp, #8]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  orr      x8, x23, x22
L0029  cbz      x8, L0215
L0030  ldr      x0, [x24]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0035
L0033  bl       ext_00016
L0034  ldr      x0, [x24]
L0035  ldr      x8, [x0, #0xb8]
L0036  ldr      x9, [x8, #0x30]
L0037  cmp      x21, x9
L0038  b.ne     L0054
L0039  ldr      x9, [x8, #0x38]
L0040  cmp      x20, x9
L0041  b.ne     L0054
L0042  ldr      w9, [x0, #0xe0]
L0043  cbnz     w9, L0047
L0044  bl       ext_00016
L0045  ldr      x8, [x24]
L0046  ldr      x8, [x8, #0xb8]
L0047  ldp      x0, x1, [x8, #0x10]
L0048  bl       Int128::op_UnaryNegation
L0049  cmp      x23, x1
L0050  b.ne     L0053
L0051  cmp      x22, x0
L0052  b.eq     L0223
L0053  ldr      x0, [x24]
L0054  ldr      w10, [x0, #0xe0]
L0055  cbnz     w10, L0059
L0056  bl       ext_00016
L0057  ldr      x0, [x24]
L0058  ldr      w10, [x0, #0xe0]
L0059  ldr      x8, [x0, #0xb8]
L0060  ldp      x9, x8, [x8, #0x30]
L0061  cmp      x21, x9
L0062  b.ne     L0076
L0063  cmp      x20, x8
L0064  b.ne     L0076
L0065  cbnz     w10, L0067
L0066  bl       ext_00016
L0067  mov      x0, x21
L0068  mov      x1, x20
L0069  mov      x2, x22
L0070  mov      x3, x23
L0071  mov      x4, x19
L0072  bl       Int128::DivideMinValue
L0073  mov      x20, x0
L0074  mov      x22, x1
L0075  b        L0206
L0076  cbnz     w10, L0081
L0077  bl       ext_00016
L0078  ldr      x0, [x24]
L0079  ldr      x8, [x0, #0xb8]
L0080  ldp      x9, x8, [x8, #0x30]
L0081  cmp      x22, x9
L0082  b.ne     L0094
L0083  cmp      x23, x8
L0084  b.ne     L0094
L0085  stp      x21, x20, [x19]
L0086  ldr      x0, [x24]
L0087  ldr      w8, [x0, #0xe0]
L0088  cbnz     w8, L0091
L0089  bl       ext_00016
L0090  ldr      x0, [x24]
L0091  ldr      x8, [x0, #0xb8]
L0092  ldp      x20, x22, [x8]
L0093  b        L0206
L0094  ldr      w8, [x0, #0xe0]
L0095  cbz      w8, L0099
L0096  tbnz     x20, #0x3f, L0101
L0097  mov      w25, wzr
L0098  b        L0111
L0099  bl       ext_00016
L0100  tbz      x20, #0x3f, L0097
L0101  ldr      x0, [x24]
L0102  ldr      w8, [x0, #0xe0]
L0103  cbnz     w8, L0105
L0104  bl       ext_00016
L0105  mov      x0, x21
L0106  mov      x1, x20
L0107  bl       Int128::op_UnaryNegation
L0108  mov      x21, x0
L0109  mov      x20, x1
L0110  mov      w25, #1
L0111  ldr      x0, [x24]
L0112  ldr      w8, [x0, #0xe0]
L0113  cbnz     w8, L0115
L0114  bl       ext_00016
L0115  mov      w26, w25
L0116  tbz      x23, #0x3f, L0127
L0117  ldr      x0, [x24]
L0118  ldr      w8, [x0, #0xe0]
L0119  cbnz     w8, L0121
L0120  bl       ext_00016
L0121  mov      x0, x22
L0122  mov      x1, x23
L0123  bl       Int128::op_UnaryNegation
L0124  mov      x22, x0
L0125  mov      x23, x1
L0126  eor      w26, w25, #1
L0127  ldr      x0, [x24]
L0128  ldr      w8, [x0, #0xe0]
L0129  cbz      w8, L0157
L0130  cbz      x23, L0159
L0131  cmp      x20, x23
L0132  b.ne     L0141
L0133  cmp      x21, x22
L0134  b.ne     L0141
L0135  mov      w8, #1
L0136  mov      x22, xzr
L0137  str      xzr, [sp, #0x28]
L0138  stp      xzr, x8, [sp, #0x10]
L0139  str      xzr, [sp, #8]
L0140  b        L0173
L0141  b.ls     L0169
L0142  ldr      x0, [x24]
L0143  ldr      w8, [x0, #0xe0]
L0144  cbnz     w8, L0146
L0145  bl       ext_00016
L0146  add      x4, sp, #0x18
L0147  add      x5, sp, #0x10
L0148  add      x6, sp, #8
L0149  mov      x0, x20
L0150  mov      x1, x21
L0151  mov      x2, x23
L0152  mov      x3, x22
L0153  bl       Int128::DivideUnsigned128By128
L0154  mov      x22, xzr
L0155  str      xzr, [sp, #0x28]
L0156  b        L0173
L0157  bl       ext_00016
L0158  cbnz     x23, L0131
L0159  add      x3, sp, #0x28
L0160  add      x4, sp, #0x18
L0161  add      x5, sp, #8
L0162  mov      x0, x20
L0163  mov      x1, x21
L0164  mov      x2, x22
L0165  bl       Int128::DivideUnsigned128By64
L0166  ldr      x22, [sp, #0x28]
L0167  str      xzr, [sp, #0x10]
L0168  b        L0173
L0169  mov      x22, xzr
L0170  str      xzr, [sp, #0x28]
L0171  stp      x20, xzr, [sp, #0x10]
L0172  str      x21, [sp, #8]
L0173  ldr      x0, [x24]
L0174  ldr      x20, [sp, #0x18]
L0175  ldr      w8, [x0, #0xe0]
L0176  cbnz     w8, L0178
L0177  bl       ext_00016
L0178  ldp      x8, x9, [sp, #8]
L0179  stp      x8, x9, [x19]
L0180  cbz      w26, L0190
L0181  ldr      x0, [x24]
L0182  ldr      w8, [x0, #0xe0]
L0183  cbnz     w8, L0185
L0184  bl       ext_00016
L0185  mov      x0, x20
L0186  mov      x1, x22
L0187  bl       Int128::op_UnaryNegation
L0188  mov      x20, x0
L0189  mov      x22, x1
L0190  cbz      w25, L0206
L0191  ldr      x0, [x24]
L0192  ldr      w8, [x0, #0xe0]
L0193  cbnz     w8, L0195
L0194  bl       ext_00016
L0195  ldp      x23, x21, [x19]
L0196  orr      x8, x21, x23
L0197  cbz      x8, L0206
L0198  ldr      x0, [x24]
L0199  ldr      w8, [x0, #0xe0]
L0200  cbnz     w8, L0202
L0201  bl       ext_00016
L0202  mov      x0, x23
L0203  mov      x1, x21
L0204  bl       Int128::op_UnaryNegation
L0205  stp      x0, x1, [x19]
L0206  mov      x0, x20
L0207  mov      x1, x22
L0208  ldp      x19, x30, [sp, #0x60]
L0209  ldp      x21, x20, [sp, #0x50]
L0210  ldp      x23, x22, [sp, #0x40]
L0211  ldp      x25, x24, [sp, #0x30]
L0212  ldr      x26, [sp, #0x20]
L0213  add      sp, sp, #0x70
L0214  ret
L0215  adrp     x0, ext_00332
L0216  ldr      x0, [x0, #0x8a0]
L0217  bl       ext_00025
L0218  bl       ext_00004
L0219  mov      x1, xzr
L0220  mov      x19, x0
L0221  bl       ext_00355
L0222  b        L0235
L0223  adrp     x0, ext_00332
L0224  ldr      x0, [x0, #0x888]
L0225  bl       ext_00025
L0226  bl       ext_00004
L0227  mov      x19, x0
L0228  adrp     x0, ext_00332
L0229  ldr      x0, [x0, #0x890]
L0230  bl       ext_00025
L0231  mov      x1, x0
L0232  mov      x0, x19
L0233  mov      x2, xzr
L0234  bl       ext_00354
L0235  adrp     x0, ext_00332
L0236  ldr      x0, [x0, #0x8b0]
L0237  bl       ext_00025
L0238  mov      x1, x0
L0239  mov      x0, x19
L0240  bl       ext_00021

; 100547  Int128::DivideMinValue(dividend, divisor, remainder)
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x24, ext_00336
L0007  adrp     x27, ext_00001
L0008  ldrb     w8, [x24, #0x110]
L0009  ldr      x27, [x27, #0xa50]
L0010  mov      x21, x4
L0011  mov      x22, x3
L0012  mov      x23, x2
L0013  mov      x20, x1
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0021
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xa50]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x24, #0x110]
L0021  ldr      x0, [x27]
L0022  stp      xzr, xzr, [sp]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0027
L0025  bl       ext_00016
L0026  ldr      x0, [x27]
L0027  ldr      x8, [x0, #0xb8]
L0028  ldp      x0, x1, [x8, #0x10]
L0029  bl       Int128::op_UnaryNegation
L0030  cmp      x22, x1
L0031  b.ne     L0034
L0032  cmp      x23, x0
L0033  b.eq     L0156
L0034  ldr      x0, [x27]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0040
L0037  bl       ext_00016
L0038  ldr      x0, [x27]
L0039  ldr      w8, [x0, #0xe0]
L0040  ldr      x9, [x0, #0xb8]
L0041  ldp      x9, x10, [x9, #0x30]
L0042  cmp      x22, x10
L0043  cset     w10, eq
L0044  cmp      x23, x9
L0045  cset     w9, eq
L0046  and      w24, w9, w10
L0047  cbz      w8, L0057
L0048  cbz      w24, L0059
L0049  ldr      x8, [x27]
L0050  ldr      x8, [x8, #0xb8]
L0051  ldr      q0, [x8]
L0052  str      q0, [x21]
L0053  ldr      x8, [x27]
L0054  ldr      x8, [x8, #0xb8]
L0055  ldp      x19, x20, [x8, #0x10]
L0056  b        L0147
L0057  bl       ext_00016
L0058  cbnz     w24, L0049
L0059  mov      x24, x22
L0060  tbz      x22, #0x3f, L0070
L0061  ldr      x0, [x27]
L0062  ldr      w8, [x0, #0xe0]
L0063  cbnz     w8, L0065
L0064  bl       ext_00016
L0065  mov      x0, x23
L0066  mov      x1, x22
L0067  bl       Int128::op_UnaryNegation
L0068  mov      x23, x0
L0069  mov      x24, x1
L0070  ldr      x0, [x27]
L0071  ldr      w8, [x0, #0xe0]
L0072  cbnz     w8, L0076
L0073  bl       ext_00016
L0074  ldr      x0, [x27]
L0075  ldr      w8, [x0, #0xe0]
L0076  ldr      x9, [x0, #0xb8]
L0077  ldp      x9, x10, [x9, #0x10]
L0078  cmp      x24, x10
L0079  cset     w10, eq
L0080  cmp      x23, x9
L0081  cset     w9, eq
L0082  and      w25, w9, w10
L0083  cbnz     w8, L0085
L0084  bl       ext_00016
L0085  ldr      x8, [x27]
L0086  ldr      x8, [x8, #0xb8]
L0087  cbz      w25, L0090
L0088  ldr      q0, [x8]
L0089  b        L0136
L0090  ldp      x9, x8, [x8, #0x10]
L0091  mov      x4, sp
L0092  mov      x2, x23
L0093  mov      x3, x24
L0094  adds     x0, x9, x19
L0095  add      x8, x8, x20
L0096  cinc     x1, x8, hs
L0097  bl       Int128::Divide
L0098  ldr      x8, [x27]
L0099  mov      x19, x0
L0100  mov      x20, x1
L0101  ldr      x9, [x8, #0xb8]
L0102  ldp      x0, x8, [sp]
L0103  ldp      x2, x3, [x9, #0x10]
L0104  mov      x1, x8
L0105  bl       Int128::op_Subtraction
L0106  mov      x25, x0
L0107  mov      x26, x1
L0108  stp      x0, x1, [sp]
L0109  mov      x0, x23
L0110  mov      x1, x24
L0111  bl       Int128::op_UnaryNegation
L0112  cmp      x25, x0
L0113  cset     w8, ls
L0114  cmp      x26, x1
L0115  cset     w9, lt
L0116  csel     w8, w8, w9, eq
L0117  cmp      w8, #1
L0118  b.ne     L0135
L0119  ldr      x0, [x27]
L0120  ldr      w8, [x0, #0xe0]
L0121  cbnz     w8, L0124
L0122  bl       ext_00016
L0123  ldr      x0, [x27]
L0124  adds     x8, x25, x23
L0125  add      x9, x26, x24
L0126  cinc     x9, x9, hs
L0127  stp      x8, x9, [sp]
L0128  ldr      x8, [x0, #0xb8]
L0129  mov      x0, x19
L0130  mov      x1, x20
L0131  ldp      x2, x3, [x8, #0x10]
L0132  bl       Int128::op_Subtraction
L0133  mov      x19, x0
L0134  mov      x20, x1
L0135  ldr      q0, [sp]
L0136  str      q0, [x21]
L0137  tbz      x22, #0x3f, L0147
L0138  ldr      x0, [x27]
L0139  ldr      w8, [x0, #0xe0]
L0140  cbnz     w8, L0142
L0141  bl       ext_00016
L0142  mov      x0, x19
L0143  mov      x1, x20
L0144  bl       Int128::op_UnaryNegation
L0145  mov      x19, x0
L0146  mov      x20, x1
L0147  mov      x0, x19
L0148  mov      x1, x20
L0149  ldp      x19, x30, [sp, #0x50]
L0150  ldp      x21, x20, [sp, #0x40]
L0151  ldp      x23, x22, [sp, #0x30]
L0152  ldp      x25, x24, [sp, #0x20]
L0153  ldp      x27, x26, [sp, #0x10]
L0154  add      sp, sp, #0x60
L0155  ret
L0156  adrp     x0, ext_00332
L0157  ldr      x0, [x0, #0x888]
L0158  bl       ext_00025
L0159  bl       ext_00004
L0160  mov      x19, x0
L0161  adrp     x0, ext_00332
L0162  ldr      x0, [x0, #0x890]
L0163  bl       ext_00025
L0164  mov      x1, x0
L0165  mov      x0, x19
L0166  mov      x2, xzr
L0167  bl       ext_00354
L0168  adrp     x0, ext_00332
L0169  ldr      x0, [x0, #0x8c0]
L0170  bl       ext_00025
L0171  mov      x1, x0
L0172  mov      x0, x19
L0173  bl       ext_00021

; 100548  Int128::DivideUnsigned128By64(leftUpper, leftLower, divisor, quotientUpper, quotientLower, remainder)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_00336
L0006  ldrb     w8, [x25, #0x111]
L0007  mov      x19, x5
L0008  mov      x21, x4
L0009  mov      x20, x3
L0010  mov      x22, x2
L0011  mov      x23, x1
L0012  mov      x24, x0
L0013  tbnz     w8, #0, L0019
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x25, #0x111]
L0019  cbz      x22, L0072
L0020  cmp      x24, x22
L0021  b.hs     L0025
L0022  cbz      x24, L0060
L0023  mov      x26, xzr
L0024  b        L0027
L0025  udiv     x26, x24, x22
L0026  msub     x24, x26, x22, x24
L0027  adrp     x27, ext_00001
L0028  ldr      x27, [x27, #0xa50]
L0029  ldr      x0, [x27]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  mov      x0, x22
L0034  bl       Int128::LeadingZeroCountUlong
L0035  mov      w25, w0
L0036  cmp      w0, #1
L0037  b.lt     L0044
L0038  neg      w8, w25
L0039  lsl      x9, x24, x25
L0040  lsr      x8, x23, x8
L0041  lsl      x22, x22, x25
L0042  orr      x24, x9, x8
L0043  lsl      x23, x23, x25
L0044  ldr      x0, [x27]
L0045  ldr      w8, [x0, #0xe0]
L0046  cbnz     w8, L0048
L0047  bl       ext_00016
L0048  mov      x0, x24
L0049  mov      x1, x23
L0050  mov      x2, x22
L0051  mov      x3, x21
L0052  mov      x4, x19
L0053  bl       Int128::Divide128BitsBy64BitsCore
L0054  cmp      w25, #1
L0055  str      x26, [x20]
L0056  b.lt     L0066
L0057  ldr      x8, [x19]
L0058  lsr      x8, x8, x25
L0059  b        L0065
L0060  udiv     x8, x23, x22
L0061  str      xzr, [x20]
L0062  str      x8, [x21]
L0063  nop
L0064  msub     x8, x8, x22, x23
L0065  str      x8, [x19]
L0066  ldp      x19, x30, [sp, #0x40]
L0067  ldp      x21, x20, [sp, #0x30]
L0068  ldp      x23, x22, [sp, #0x20]
L0069  ldp      x25, x24, [sp, #0x10]
L0070  ldp      x27, x26, [sp], #0x50
L0071  ret
L0072  adrp     x0, ext_00332
L0073  ldr      x0, [x0, #0x8a0]
L0074  bl       ext_00025
L0075  bl       ext_00004
L0076  mov      x1, xzr
L0077  mov      x19, x0
L0078  bl       ext_00355
L0079  adrp     x0, ext_00332
L0080  ldr      x0, [x0, #0x8c8]
L0081  bl       ext_00025
L0082  mov      x1, x0
L0083  mov      x0, x19
L0084  bl       ext_00021

; 100549  Int128::Divide128BitsBy64BitsCore(hi, lo, divisor, quotient, remainder)
L0000  sub      sp, sp, #0x50
L0001  str      x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x24, ext_00336
L0006  ldrb     w8, [x24, #0x112]
L0007  mov      x19, x4
L0008  mov      x20, x3
L0009  mov      x21, x2
L0010  mov      x22, x1
L0011  mov      x23, x0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x24, #0x112]
L0018  str      xzr, [sp, #0x18]
L0019  stp      xzr, xzr, [sp]
L0020  cbz      x23, L0044
L0021  adrp     x8, ext_00001
L0022  ldr      x8, [x8, #0xa50]
L0023  ldr      x0, [x8]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  lsr      x1, x22, #0x20
L0028  add      x3, sp, #0x1c
L0029  add      x4, sp, #8
L0030  mov      x0, x23
L0031  mov      x2, x21
L0032  bl       Int128::Divide96BitsBy64Bits
L0033  ldr      x0, [sp, #8]
L0034  add      x3, sp, #0x18
L0035  mov      x4, sp
L0036  mov      w1, w22
L0037  mov      x2, x21
L0038  bl       Int128::Divide96BitsBy64Bits
L0039  ldp      w8, w9, [sp, #0x18]
L0040  bfi      x8, x9, #0x20, #0x20
L0041  str      x8, [x20]
L0042  ldr      x8, [sp]
L0043  b        L0048
L0044  udiv     x8, x22, x21
L0045  str      x8, [x20]
L0046  nop
L0047  msub     x8, x8, x21, x22
L0048  str      x8, [x19]
L0049  ldp      x19, x30, [sp, #0x40]
L0050  ldp      x21, x20, [sp, #0x30]
L0051  ldp      x23, x22, [sp, #0x20]
L0052  ldr      x24, [sp, #0x10]
L0053  add      sp, sp, #0x50
L0054  ret

; 100550  Int128::Divide96BitsBy64Bits(hiMi, lo, divisor, quotient, remainder)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_00336
L0006  adrp     x24, ext_00001
L0007  ldrb     w8, [x25, #0x113]
L0008  ldr      x24, [x24, #0xa50]
L0009  mov      x20, x4
L0010  mov      x19, x3
L0011  mov      x21, x2
L0012  mov      w23, w1
L0013  mov      x22, x0
L0014  tbnz     w8, #0, L0020
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x25, #0x113]
L0020  ldr      x0, [x24]
L0021  lsr      x26, x21, #0x20
L0022  udiv     x8, x22, x26
L0023  lsr      x9, x8, #0x20
L0024  ldr      w10, [x0, #0xe0]
L0025  cmp      x9, #0
L0026  csinv    w24, w8, wzr, eq
L0027  lsr      x25, x22, #0x20
L0028  mov      w23, w23
L0029  cbnz     w10, L0031
L0030  bl       ext_00016
L0031  mov      w9, w24
L0032  and      x8, x21, #0xffffffff
L0033  mul      x8, x8, x9
L0034  mul      x9, x26, x9
L0035  lsr      x10, x8, #0x20
L0036  add      x10, x10, w9, uxtw
L0037  lsr      x11, x9, #0x20
L0038  lsr      x9, x10, #0x20
L0039  bfi      x23, x22, #0x20, #0x20
L0040  add      w9, w9, w11
L0041  bfi      x8, x10, #0x20, #0x20
L0042  cmp      w9, w25
L0043  b.hi     L0048
L0044  subs     x10, x23, x8
L0045  b.hs     L0053
L0046  cmp      w9, w25
L0047  b.ne     L0053
L0048  subs     x8, x8, x21
L0049  cset     w10, lo
L0050  sub      w24, w24, #1
L0051  sub      w9, w9, w10
L0052  b        L0042
L0053  str      x10, [x20]
L0054  str      w24, [x19]
L0055  ldp      x19, x30, [sp, #0x40]
L0056  ldp      x21, x20, [sp, #0x30]
L0057  ldp      x23, x22, [sp, #0x20]
L0058  ldp      x25, x24, [sp, #0x10]
L0059  ldr      x26, [sp], #0x50
L0060  ret

; 100551  Int128::DivideUnsigned128By128(leftUpper, leftLower, rightUpper, rightLower, quotient, remUpper, remLower)
L0000  sub      sp, sp, #0x90
L0001  stp      x28, x27, [sp, #0x30]
L0002  stp      x26, x25, [sp, #0x40]
L0003  stp      x24, x23, [sp, #0x50]
L0004  stp      x22, x21, [sp, #0x60]
L0005  stp      x20, x19, [sp, #0x70]
L0006  stp      x29, x30, [sp, #0x80]
L0007  adrp     x19, ext_00336
L0008  adrp     x28, ext_00001
L0009  ldrb     w8, [x19, #0x114]
L0010  ldr      x28, [x28, #0xa50]
L0011  mov      x27, x6
L0012  mov      x21, x5
L0013  mov      x20, x4
L0014  mov      x24, x3
L0015  mov      x26, x2
L0016  mov      x23, x1
L0017  mov      x22, x0
L0018  tbnz     w8, #0, L0024
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xa50]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x19, #0x114]
L0024  ldr      x0, [x28]
L0025  stp      xzr, xzr, [sp, #0x20]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      x0, x26
L0030  bl       Int128::LeadingZeroCountUlong
L0031  mov      w25, w0
L0032  cmp      w0, #1
L0033  stp      x21, x20, [sp, #0x10]
L0034  str      x27, [sp, #8]
L0035  b.lt     L0047
L0036  neg      w8, w25
L0037  lsl      x9, x26, x25
L0038  lsl      x10, x22, x25
L0039  lsr      x11, x24, x8
L0040  lsr      x27, x22, x8
L0041  lsr      x8, x23, x8
L0042  lsl      x24, x24, x25
L0043  orr      x26, x9, x11
L0044  orr      x22, x10, x8
L0045  lsl      x23, x23, x25
L0046  b        L0048
L0047  mov      x27, xzr
L0048  cmp      x27, x26
L0049  b.hs     L0062
L0050  ldr      x0, [x28]
L0051  ldr      w8, [x0, #0xe0]
L0052  cbnz     w8, L0054
L0053  bl       ext_00016
L0054  add      x3, sp, #0x28
L0055  add      x4, sp, #0x20
L0056  mov      x0, x27
L0057  mov      x1, x22
L0058  mov      x2, x26
L0059  bl       Int128::Divide128BitsBy64BitsCore
L0060  ldr      x29, [sp, #0x28]
L0061  b        L0064
L0062  mov      x29, #-1
L0063  str      x29, [sp, #0x28]
L0064  ldr      x0, [x28]
L0065  ldr      w8, [x0, #0xe0]
L0066  cbnz     w8, L0068
L0067  bl       ext_00016
L0068  and      x10, x26, #0xffffffff
L0069  and      x11, x29, #0xffffffff
L0070  lsr      x8, x26, #0x20
L0071  lsr      x9, x29, #0x20
L0072  lsr      x12, x24, #0x20
L0073  and      x13, x24, #0xffffffff
L0074  mul      x14, x11, x10
L0075  mul      x10, x9, x10
L0076  mul      x15, x11, x8
L0077  mul      x8, x9, x8
L0078  mul      x19, x11, x13
L0079  mul      x13, x9, x13
L0080  mul      x11, x11, x12
L0081  mul      x9, x9, x12
L0082  lsr      x12, x14, #0x20
L0083  add      x8, x8, x10, lsr #32
L0084  add      x10, x12, w10, uxtw
L0085  lsr      x12, x19, #0x20
L0086  add      x9, x9, x13, lsr #32
L0087  add      x12, x12, w13, uxtw
L0088  add      x10, x10, w15, uxtw
L0089  add      x9, x9, x11, lsr #32
L0090  add      x11, x12, w11, uxtw
L0091  add      x8, x8, x15, lsr #32
L0092  bfi      x14, x10, #0x20, #0x20
L0093  add      x9, x9, x11, lsr #32
L0094  add      x8, x8, x10, lsr #32
L0095  adds     x21, x9, x14
L0096  bfi      x19, x11, #0x20, #0x20
L0097  cinc     x20, x8, hs
L0098  cmp      x20, x27
L0099  b.hi     L0111
L0100  b.ne     L0130
L0101  ldr      x0, [x28]
L0102  ldr      w8, [x0, #0xe0]
L0103  cbnz     w8, L0105
L0104  bl       ext_00016
L0105  cmp      x23, x19
L0106  cset     w8, lo
L0107  cmp      x22, x21
L0108  cset     w9, lo
L0109  csel     w8, w8, w9, eq
L0110  tbz      w8, #0, L0130
L0111  ldr      x0, [x28]
L0112  ldr      w8, [x0, #0xe0]
L0113  cbnz     w8, L0117
L0114  bl       ext_00016
L0115  ldr      x0, [x28]
L0116  ldr      w8, [x0, #0xe0]
L0117  cmp      x19, x24
L0118  cset     w9, lo
L0119  subs     x21, x21, x26
L0120  cset     w10, lo
L0121  csel     w9, w9, w10, eq
L0122  sub      x29, x29, #1
L0123  sub      x20, x20, x9
L0124  cbnz     w8, L0126
L0125  bl       ext_00016
L0126  subs     x19, x19, x24
L0127  cset     w8, lo
L0128  sub      x21, x21, x8
L0129  b        L0098
L0130  ldr      x0, [x28]
L0131  str      x29, [sp, #0x28]
L0132  ldr      w8, [x0, #0xe0]
L0133  cbnz     w8, L0135
L0134  bl       ext_00016
L0135  ldp      x13, x12, [sp, #8]
L0136  ldr      x11, [sp, #0x18]
L0137  subs     x8, x23, x19
L0138  sub      x9, x22, x21
L0139  str      x8, [x13]
L0140  cset     w8, lo
L0141  sub      x8, x9, x8
L0142  cmp      w25, #1
L0143  str      x8, [x12]
L0144  b.lt     L0154
L0145  ldr      x9, [x13]
L0146  neg      w10, w25
L0147  lsl      x8, x8, x10
L0148  lsr      x9, x9, x25
L0149  orr      x8, x9, x8
L0150  str      x8, [x13]
L0151  ldr      x8, [x12]
L0152  lsr      x8, x8, x25
L0153  str      x8, [x12]
L0154  str      x29, [x11]
L0155  ldp      x29, x30, [sp, #0x80]
L0156  ldp      x20, x19, [sp, #0x70]
L0157  ldp      x22, x21, [sp, #0x60]
L0158  ldp      x24, x23, [sp, #0x50]
L0159  ldp      x26, x25, [sp, #0x40]
L0160  ldp      x28, x27, [sp, #0x30]
L0161  add      sp, sp, #0x90
L0162  ret

; 100552  Int128::UnsignedCompare(aU, aL, bU, bL)
L0000  cmp      x0, x2
L0001  b.ne     L0007
L0002  cmp      x1, x3
L0003  mov      w8, #1
L0004  cneg     w8, w8, ls
L0005  csel     w0, wzr, w8, eq
L0006  ret
L0007  mov      w8, #1
L0008  cneg     w0, w8, ls
L0009  ret

; 100553  Int128::UnsignedLessThan(aU, aL, bU, bL)
L0000  cmp      x1, x3
L0001  cset     w8, lo
L0002  cmp      x0, x2
L0003  cset     w9, lo
L0004  csel     w0, w8, w9, eq
L0005  ret

; 100554  Int128::UnsignedGreaterThan(aU, aL, bU, bL)
L0000  cmp      x1, x3
L0001  cset     w8, hi
L0002  cmp      x0, x2
L0003  cset     w9, hi
L0004  csel     w0, w8, w9, eq
L0005  ret

; 100555  Int128::UnsignedSubtract(aU, aL, bU, bL, rU, rL)
L0000  subs     x8, x1, x3
L0001  str      x8, [x5]
L0002  cset     w8, lo
L0003  sub      x9, x0, x2
L0004  sub      x8, x9, x8
L0005  str      x8, [x4]
L0006  ret

; 100556  Int128::BigMulUlong(a, b, hi, lo)
L0000  and      x10, x0, #0xffffffff
L0001  and      x11, x1, #0xffffffff
L0002  lsr      x8, x0, #0x20
L0003  lsr      x9, x1, #0x20
L0004  mul      x12, x11, x10
L0005  mul      x10, x9, x10
L0006  mul      x11, x11, x8
L0007  mul      x8, x9, x8
L0008  lsr      x9, x12, #0x20
L0009  add      x8, x8, x10, lsr #32
L0010  add      x9, x9, w10, uxtw
L0011  add      x8, x8, x11, lsr #32
L0012  add      x9, x9, w11, uxtw
L0013  add      x8, x8, x9, lsr #32
L0014  bfi      x12, x9, #0x20, #0x20
L0015  str      x8, [x2]
L0016  str      x12, [x3]
L0017  ret

; 100557  Int128::LeadingZeroCountUlong(value)
L0000  cbz      x0, L0036
L0001  lsr      x9, x0, #0x20
L0002  lsl      x8, x0, #0x20
L0003  cmp      x9, #0
L0004  csel     x8, x0, x8, ne
L0005  mov      w10, #0x10
L0006  cset     w9, eq
L0007  lsr      x12, x8, #0x30
L0008  lsl      w11, w9, #5
L0009  bfi      w10, w9, #5, #1
L0010  lsl      x9, x8, #0x10
L0011  cmp      x12, #0
L0012  csel     x8, x8, x9, ne
L0013  lsr      x12, x8, #0x38
L0014  csel     w10, w11, w10, ne
L0015  lsl      x11, x8, #8
L0016  cmp      x12, #0
L0017  csel     x8, x8, x11, ne
L0018  orr      w9, w10, #8
L0019  lsr      x12, x8, #0x3c
L0020  csel     w9, w10, w9, ne
L0021  lsl      x11, x8, #4
L0022  cmp      x12, #0
L0023  csel     x8, x8, x11, ne
L0024  orr      w10, w9, #4
L0025  lsr      x12, x8, #0x3e
L0026  csel     w9, w9, w10, ne
L0027  lsl      x11, x8, #2
L0028  cmp      x12, #0
L0029  csel     x8, x8, x11, ne
L0030  add      w10, w9, #2
L0031  lsr      x8, x8, #0x3f
L0032  csel     w9, w9, w10, ne
L0033  eor      w8, w8, #1
L0034  add      w0, w8, w9
L0035  ret
L0036  mov      w0, #0x40
L0037  ret

; 100558  Int128::op_Equality(left, right)
L0000  cmp      x1, x3
L0001  cset     w8, eq
L0002  cmp      x0, x2
L0003  cset     w9, eq
L0004  and      w0, w8, w9
L0005  ret

; 100559  Int128::op_Inequality(left, right)
L0000  cmp      x1, x3
L0001  cset     w8, ne
L0002  cmp      x0, x2
L0003  cset     w9, ne
L0004  orr      w0, w9, w8
L0005  ret

; 100560  Int128::op_GreaterThan(left, right)
L0000  cmp      x0, x2
L0001  cset     w8, hi
L0002  cmp      x1, x3
L0003  cset     w9, gt
L0004  csel     w0, w8, w9, eq
L0005  ret

; 100561  Int128::op_LessThan(left, right)
L0000  cmp      x0, x2
L0001  cset     w8, lo
L0002  cmp      x1, x3
L0003  cset     w9, lt
L0004  csel     w0, w8, w9, eq
L0005  ret

; 100562  Int128::op_GreaterThanOrEqual(left, right)
L0000  cmp      x0, x2
L0001  cset     w8, hs
L0002  cmp      x1, x3
L0003  cset     w9, gt
L0004  csel     w0, w8, w9, eq
L0005  ret

; 100563  Int128::op_LessThanOrEqual(left, right)
L0000  cmp      x0, x2
L0001  cset     w8, ls
L0002  cmp      x1, x3
L0003  cset     w9, lt
L0004  csel     w0, w8, w9, eq
L0005  ret

; 100564  Int128::op_Explicit(value)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  str      x0, [sp, #8]
L0004  adrp     x19, ext_00001
L0005  ldrb     w8, [x20, #0x115]
L0006  ldr      x19, [x19, #0x698]
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0x115]
L0016  ldr      x0, [x19]
L0017  adrp     x19, ext_00001
L0018  ldr      w8, [x0, #0xe0]
L0019  ldr      x19, [x19, #0xa50]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  add      x0, sp, #8
L0023  mov      x1, xzr
L0024  bl       FP::AsLong
L0025  ldr      x8, [x19]
L0026  mov      x19, x0
L0027  ldr      w9, [x8, #0xe0]
L0028  cbnz     w9, L0031
L0029  mov      x0, x8
L0030  bl       ext_00016
L0031  asr      x1, x19, #0x3f
L0032  mov      x0, x19
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldr      x20, [sp], #0x20
L0035  ret

; 100565  Int128::op_Implicit(value)
L0000  sbfx     x1, x0, #0x1f, #1
L0001  sxtw     x0, w0
L0002  ret

; 100566  Int128::op_Implicit(value)
L0000  mov      w0, w0
L0001  mov      x1, xzr
L0002  ret

; 100567  Int128::op_Implicit(value)
L0000  asr      x1, x0, #0x3f
L0001  ret

; 100568  Int128::op_Implicit(value)
L0000  mov      x1, xzr
L0001  ret

; 100569  Int128::op_Explicit(value)
L0000  ret

; 100570  Int128::op_Explicit(value)
L0000  ret

; 100571  Int128::op_Explicit(value)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0x116]
L0006  ldr      x21, [x21, #0xa50]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0x116]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  cmp      x19, #0
L0020  cset     w8, lt
L0021  cmp      x20, #0
L0022  cset     w9, gt
L0023  csel     w8, w8, w9, eq
L0024  tbz      w8, #0, L0027
L0025  mov      x0, #0x7fffffffffffffff
L0026  b        L0039
L0027  ldr      x0, [x21]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  cmp      x19, #0
L0032  cset     w8, ge
L0033  cmn      x20, #1
L0034  cset     w9, lt
L0035  csel     w8, w8, w9, eq
L0036  cmp      w8, #0
L0037  mov      x8, #-0x8000000000000000
L0038  csel     x0, x8, x19, ne
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  ldr      x22, [sp], #0x30
L0042  ret

; 100572  Int128::op_Explicit(value)
L0000  ret

; 100573  Int128::op_Explicit(value)
L0000  sub      sp, sp, #0x30
L0001  stp      x1, x20, [sp, #8]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00336
L0004  str      x0, [sp]
L0005  adrp     x20, ext_00001
L0006  ldrb     w8, [x19, #0x117]
L0007  ldr      x20, [x20, #0xa50]
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xa50]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x19, #0x117]
L0014  ldr      x0, [x20]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0018
L0017  bl       ext_00016
L0018  mov      x0, sp
L0019  bl       Int128::ClampToFP
L0020  ldp      x19, x30, [sp, #0x20]
L0021  ldr      x20, [sp, #0x10]
L0022  add      sp, sp, #0x30
L0023  ret

; 100574  Int128::CompareTo(other)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00336
L0005  adrp     x22, ext_00001
L0006  ldrb     w8, [x23, #0x118]
L0007  ldr      x22, [x22, #0xa50]
L0008  mov      x19, x2
L0009  mov      x20, x1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa50]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x23, #0x118]
L0017  ldr      x0, [x22]
L0018  ldp      x24, x23, [x21]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  cmp      x24, x20
L0023  cset     w8, lo
L0024  cmp      x23, x19
L0025  cset     w9, lt
L0026  csel     w8, w8, w9, eq
L0027  tbz      w8, #0, L0030
L0028  mov      w0, #-1
L0029  b        L0040
L0030  ldr      x0, [x22]
L0031  ldp      x22, x21, [x21]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  cmp      x22, x20
L0036  cset     w8, hi
L0037  cmp      x21, x19
L0038  cset     w9, gt
L0039  csel     w0, w8, w9, eq
L0040  ldp      x19, x30, [sp, #0x30]
L0041  ldp      x21, x20, [sp, #0x20]
L0042  ldp      x23, x22, [sp, #0x10]
L0043  ldr      x24, [sp], #0x40
L0044  ret

; 100575  Int128::CompareTo(obj)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x119]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x119]
L0012  cbz      x20, L0023
L0013  adrp     x21, ext_00001
L0014  ldr      x21, [x21, #0xa50]
L0015  ldr      x8, [x20]
L0016  ldr      x0, [x21]
L0017  cmp      x8, x0
L0018  b.ne     L0041
L0019  ldr      w8, [x0, #0xe0]
L0020  cbz      w8, L0027
L0021  mov      x1, x0
L0022  b        L0030
L0023  ldp      x19, x30, [sp, #0x10]
L0024  mov      w0, #1
L0025  ldp      x21, x20, [sp], #0x20
L0026  ret
L0027  bl       ext_00016
L0028  ldr      x1, [x21]
L0029  ldr      x0, [x20]
L0030  ldr      x8, [x0, #0x40]
L0031  ldr      x9, [x1, #0x40]
L0032  mov      x0, x20
L0033  cmp      x8, x9
L0034  b.ne     L0059
L0035  bl       ext_00347
L0036  ldp      x1, x2, [x0]
L0037  mov      x0, x19
L0038  ldp      x19, x30, [sp, #0x10]
L0039  ldp      x21, x20, [sp], #0x20
L0040  b        Int128::CompareTo
L0041  adrp     x0, ext_00023
L0042  ldr      x0, [x0, #0x3e0]
L0043  bl       ext_00025
L0044  bl       ext_00004
L0045  mov      x19, x0
L0046  adrp     x0, ext_00332
L0047  ldr      x0, [x0, #0x8d0]
L0048  bl       ext_00025
L0049  mov      x1, x0
L0050  mov      x0, x19
L0051  mov      x2, xzr
L0052  bl       ext_00350
L0053  adrp     x0, ext_00332
L0054  ldr      x0, [x0, #0x8d8]
L0055  bl       ext_00025
L0056  mov      x1, x0
L0057  mov      x0, x19
L0058  bl       ext_00021
L0059  bl       ext_00111

; 100576  Int128::Equals(other)
L0000  ldr      x8, [x0, #8]
L0001  cmp      x8, x2
L0002  b.ne     L0007
L0003  ldr      x8, [x0]
L0004  cmp      x8, x1
L0005  cset     w0, eq
L0006  ret
L0007  mov      w0, wzr
L0008  ret

; 100577  Int128::Equals(obj)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0x11a]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x11a]
L0012  cbz      x20, L0041
L0013  adrp     x21, ext_00001
L0014  ldr      x21, [x21, #0xa50]
L0015  ldr      x8, [x20]
L0016  ldr      x0, [x21]
L0017  cmp      x8, x0
L0018  b.ne     L0041
L0019  ldr      w8, [x0, #0xe0]
L0020  cbz      w8, L0023
L0021  mov      x1, x0
L0022  b        L0026
L0023  bl       ext_00016
L0024  ldr      x1, [x21]
L0025  ldr      x0, [x20]
L0026  ldr      x8, [x0, #0x40]
L0027  ldr      x9, [x1, #0x40]
L0028  mov      x0, x20
L0029  cmp      x8, x9
L0030  b.ne     L0045
L0031  bl       ext_00347
L0032  ldr      x8, [x0, #8]
L0033  ldr      x9, [x19, #8]
L0034  cmp      x9, x8
L0035  b.ne     L0041
L0036  ldr      x8, [x0]
L0037  ldr      x9, [x19]
L0038  cmp      x9, x8
L0039  cset     w0, eq
L0040  b        L0042
L0041  mov      w0, wzr
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldp      x21, x20, [sp], #0x20
L0044  ret
L0045  bl       ext_00111

; 100578  Int128::GetHashCode()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x0
L0003  add      x0, x0, #8
L0004  mov      x1, xzr
L0005  bl       ext_00357
L0006  mov      w20, w0
L0007  mov      x0, x19
L0008  mov      x1, xzr
L0009  bl       ext_00358
L0010  ldp      x19, x30, [sp, #0x10]
L0011  eor      w0, w0, w20
L0012  ldr      x20, [sp], #0x20
L0013  ret

; 100579  Int128::ToString()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0x11b]
L0005  ldr      x21, [x21, #0xa50]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xa50]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x11b]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       ext_00016
L0017  mov      x0, x19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      x1, xzr
L0020  ldp      x21, x20, [sp], #0x20
L0021  b        Int128::ToString

; 100580  Int128::ToString(format, formatProvider)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00336
L0006  ldrb     w8, [x21, #0x11c]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x920]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x8e0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x8e8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00332
L0023  ldr      x0, [x0, #0x8f0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00359
L0026  ldr      x0, [x0, #0x3a8]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x21, #0x11c]
L0030  mov      x0, x20
L0031  mov      x1, xzr
L0032  stp      xzr, xzr, [sp]
L0033  bl       ext_00326
L0034  tbnz     w0, #0, L0049
L0035  adrp     x8, ext_00332
L0036  ldr      x8, [x8, #0x8e8]
L0037  mov      x0, x20
L0038  mov      x2, xzr
L0039  ldr      x1, [x8]
L0040  bl       ext_00360
L0041  tbz      w0, #0, L0049
L0042  adrp     x8, ext_00332
L0043  ldr      x8, [x8, #0x8f0]
L0044  mov      x0, x20
L0045  mov      x2, xzr
L0046  ldr      x1, [x8]
L0047  bl       ext_00360
L0048  tbnz     w0, #0, L0153
L0049  adrp     x24, ext_00001
L0050  ldr      x24, [x24, #0xa50]
L0051  ldr      x0, [x24]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  ldp      x21, x20, [x19]
L0056  orr      x8, x20, x21
L0057  cbz      x8, L0073
L0058  ldr      x0, [x24]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0063
L0061  bl       ext_00016
L0062  ldr      x0, [x24]
L0063  ldr      x8, [x0, #0xb8]
L0064  ldr      x9, [x8, #0x30]
L0065  cmp      x21, x9
L0066  b.ne     L0077
L0067  ldr      x8, [x8, #0x38]
L0068  cmp      x20, x8
L0069  b.ne     L0077
L0070  adrp     x8, ext_00332
L0071  ldr      x8, [x8, #0x8e0]
L0072  b        L0075
L0073  adrp     x8, ext_00359
L0074  ldr      x8, [x8, #0x3a8]
L0075  ldr      x0, [x8]
L0076  b        L0145
L0077  ldr      w8, [x0, #0xe0]
L0078  cbnz     w8, L0080
L0079  bl       ext_00016
L0080  adrp     x21, ext_00023
L0081  ldp      x19, x20, [x19]
L0082  ldr      x21, [x21, #0x920]
L0083  tbnz     x20, #0x3f, L0086
L0084  mov      x23, x20
L0085  b        L0095
L0086  ldr      x0, [x24]
L0087  ldr      w8, [x0, #0xe0]
L0088  cbnz     w8, L0090
L0089  bl       ext_00016
L0090  mov      x0, x19
L0091  mov      x1, x20
L0092  bl       Int128::op_UnaryNegation
L0093  mov      x19, x0
L0094  mov      x23, x1
L0095  ldr      x0, [x21]
L0096  mov      w1, #0x28
L0097  bl       ext_00007
L0098  mov      x21, x0
L0099  mov      w22, #0x26
L0100  ldr      x0, [x24]
L0101  ldr      w8, [x0, #0xe0]
L0102  cbnz     w8, L0104
L0103  bl       ext_00016
L0104  orr      x8, x23, x19
L0105  add      x25, x21, w22, sxtw #1
L0106  cbz      x8, L0129
L0107  ldr      x0, [x24]
L0108  ldr      w8, [x0, #0xe0]
L0109  cbnz     w8, L0112
L0110  bl       ext_00016
L0111  ldr      x0, [x24]
L0112  ldr      x8, [x0, #0xb8]
L0113  mov      x4, sp
L0114  mov      x0, x19
L0115  mov      x1, x23
L0116  ldp      x2, x3, [x8, #0x20]
L0117  bl       Int128::Divide
L0118  cbz      x21, L0151
L0119  ldr      w8, [x21, #0x18]
L0120  cmp      w22, w8
L0121  b.hs     L0152
L0122  ldrh     w8, [sp]
L0123  mov      x19, x0
L0124  mov      x23, x1
L0125  sub      w22, w22, #1
L0126  add      w8, w8, #0x30
L0127  strh     w8, [x25, #0x20]
L0128  b        L0100
L0129  tbnz     x20, #0x3f, L0132
L0130  add      w22, w22, #1
L0131  b        L0138
L0132  cbz      x21, L0151
L0133  ldr      w8, [x21, #0x18]
L0134  cmp      w22, w8
L0135  b.hs     L0152
L0136  mov      w8, #0x2d
L0137  strh     w8, [x25, #0x20]
L0138  mov      w8, #0x27
L0139  sub      w3, w8, w22
L0140  mov      x0, xzr
L0141  mov      x1, x21
L0142  mov      w2, w22
L0143  mov      x4, xzr
L0144  bl       ext_00361
L0145  ldp      x19, x30, [sp, #0x40]
L0146  ldp      x21, x20, [sp, #0x30]
L0147  ldp      x23, x22, [sp, #0x20]
L0148  ldp      x25, x24, [sp, #0x10]
L0149  add      sp, sp, #0x50
L0150  ret
L0151  bl       ext_00011
L0152  bl       ext_00012
L0153  adrp     x0, ext_00332
L0154  ldr      x0, [x0, #0x8f8]
L0155  bl       ext_00025
L0156  bl       ext_00004
L0157  mov      x19, x0
L0158  adrp     x0, ext_00332
L0159  ldr      x0, [x0, #0x900]
L0160  bl       ext_00025
L0161  mov      x1, x0
L0162  mov      x0, x19
L0163  mov      x2, xzr
L0164  bl       ext_00362
L0165  adrp     x0, ext_00332
L0166  ldr      x0, [x0, #0x908]
L0167  bl       ext_00025
L0168  mov      x1, x0
L0169  mov      x0, x19
L0170  bl       ext_00021

; 100581  Int128::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x19, ext_00001
L0004  ldrb     w8, [x20, #0x11d]
L0005  ldr      x19, [x19, #0xa50]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x11d]
L0012  ldr      x8, [x19]
L0013  adrp     x9, ext_00325
L0014  ldr      q0, [x9, #0x7b0]
L0015  adrp     x10, ext_00325
L0016  ldr      x8, [x8, #0xb8]
L0017  stp      xzr, xzr, [x8]
L0018  ldr      x8, [x19]
L0019  ldr      x9, [x8, #0xb8]
L0020  str      q0, [x9, #0x10]
L0021  ldr      q0, [x10, #0x3d0]
L0022  ldr      x9, [x8, #0xb8]
L0023  adrp     x10, ext_00325
L0024  str      q0, [x9, #0x20]
L0025  ldr      q0, [x10, #0xc20]
L0026  ldr      x9, [x8, #0xb8]
L0027  adrp     x10, ext_00325
L0028  str      q0, [x9, #0x30]
L0029  ldr      x8, [x8, #0xb8]
L0030  ldr      q0, [x10, #0x3e0]
L0031  str      q0, [x8, #0x40]
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldr      x20, [sp], #0x20
L0034  ret
