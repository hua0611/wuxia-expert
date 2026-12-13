; 98240  <>c::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00137
L0004  ldrb     w8, [x19, #0x762]
L0005  ldr      x20, [x20, #0x1a0]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00137
L0008  ldr      x0, [x0, #0x1a0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x762]
L0012  ldr      x0, [x20]
L0013  bl       ext_00004
L0014  mov      x1, xzr
L0015  mov      x19, x0
L0016  bl       ext_00015
L0017  ldr      x8, [x20]
L0018  ldr      x8, [x8, #0xb8]
L0019  str      x19, [x8]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldr      x20, [sp], #0x20
L0022  ret

; 98241  <>c::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 98242  <>c::<.ctor>b__3_0(v1, v2)
L0000  mov      w0, wzr
L0001  ret

; 98243  <>c::<.ctor>b__3_1(v1, v2)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #0x763]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x2
L0008  mov      x20, x1
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x763]
L0015  ldr      x0, [x22]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      x0, x20
L0020  mov      x1, x19
L0021  ldp      x19, x30, [sp, #0x20]
L0022  ldp      x21, x20, [sp, #0x10]
L0023  mov      x2, xzr
L0024  ldr      x22, [sp], #0x30
L0025  b        FP::op_Equality

; 98244  <>c::<.ctor>b__3_2(v1, v2)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #0x764]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x2
L0008  mov      x20, x1
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x764]
L0015  ldr      x0, [x22]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      x0, x20
L0020  mov      x1, x19
L0021  ldp      x19, x30, [sp, #0x20]
L0022  ldp      x21, x20, [sp, #0x10]
L0023  mov      x2, xzr
L0024  ldr      x22, [sp], #0x30
L0025  b        FP::op_LessThan

; 98245  <>c::<.ctor>b__3_3(v1, v2)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #0x765]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x2
L0008  mov      x20, x1
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x765]
L0015  ldr      x0, [x22]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      x0, x20
L0020  mov      x1, x19
L0021  ldp      x19, x30, [sp, #0x20]
L0022  ldp      x21, x20, [sp, #0x10]
L0023  mov      x2, xzr
L0024  ldr      x22, [sp], #0x30
L0025  b        FP::op_LessThanOrEqual

; 98246  <>c::<.ctor>b__3_4(v1, v2)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #0x766]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x2
L0008  mov      x20, x1
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x766]
L0015  ldr      x0, [x22]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      x0, x20
L0020  mov      x1, x19
L0021  ldp      x19, x30, [sp, #0x20]
L0022  ldp      x21, x20, [sp, #0x10]
L0023  mov      x2, xzr
L0024  ldr      x22, [sp], #0x30
L0025  b        FP::op_GreaterThan

; 98247  <>c::<.ctor>b__3_5(v1, v2)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #0x767]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x2
L0008  mov      x20, x1
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x767]
L0015  ldr      x0, [x22]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      x0, x20
L0020  mov      x1, x19
L0021  ldp      x19, x30, [sp, #0x20]
L0022  ldp      x21, x20, [sp, #0x10]
L0023  mov      x2, xzr
L0024  ldr      x22, [sp], #0x30
L0025  b        FP::op_GreaterThanOrEqual

; 98248  <>c::<.ctor>b__3_6(v1, v2)
L0000  mov      w0, wzr
L0001  ret

; 98249  <>c::<.ctor>b__3_7(v1, v2)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x24, #0x768]
L0007  ldr      x23, [x23, #0xa50]
L0008  mov      x19, x4
L0009  mov      x20, x3
L0010  mov      x21, x2
L0011  mov      x22, x1
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x24, #0x768]
L0018  ldr      x0, [x23]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      x0, x22
L0023  mov      x1, x21
L0024  mov      x2, x20
L0025  mov      x3, x19
L0026  ldp      x19, x30, [sp, #0x30]
L0027  ldp      x21, x20, [sp, #0x20]
L0028  ldp      x23, x22, [sp, #0x10]
L0029  mov      x4, xzr
L0030  ldr      x24, [sp], #0x40
L0031  b        Int128::op_Equality

; 98250  <>c::<.ctor>b__3_8(v1, v2)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x24, #0x769]
L0007  ldr      x23, [x23, #0xa50]
L0008  mov      x19, x4
L0009  mov      x20, x3
L0010  mov      x21, x2
L0011  mov      x22, x1
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x24, #0x769]
L0018  ldr      x0, [x23]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      x0, x22
L0023  mov      x1, x21
L0024  mov      x2, x20
L0025  mov      x3, x19
L0026  ldp      x19, x30, [sp, #0x30]
L0027  ldp      x21, x20, [sp, #0x20]
L0028  ldp      x23, x22, [sp, #0x10]
L0029  mov      x4, xzr
L0030  ldr      x24, [sp], #0x40
L0031  b        Int128::op_LessThan

; 98251  <>c::<.ctor>b__3_9(v1, v2)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x24, #0x76a]
L0007  ldr      x23, [x23, #0xa50]
L0008  mov      x19, x4
L0009  mov      x20, x3
L0010  mov      x21, x2
L0011  mov      x22, x1
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x24, #0x76a]
L0018  ldr      x0, [x23]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      x0, x22
L0023  mov      x1, x21
L0024  mov      x2, x20
L0025  mov      x3, x19
L0026  ldp      x19, x30, [sp, #0x30]
L0027  ldp      x21, x20, [sp, #0x20]
L0028  ldp      x23, x22, [sp, #0x10]
L0029  mov      x4, xzr
L0030  ldr      x24, [sp], #0x40
L0031  b        Int128::op_LessThanOrEqual

; 98252  <>c::<.ctor>b__3_10(v1, v2)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x24, #0x76b]
L0007  ldr      x23, [x23, #0xa50]
L0008  mov      x19, x4
L0009  mov      x20, x3
L0010  mov      x21, x2
L0011  mov      x22, x1
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x24, #0x76b]
L0018  ldr      x0, [x23]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      x0, x22
L0023  mov      x1, x21
L0024  mov      x2, x20
L0025  mov      x3, x19
L0026  ldp      x19, x30, [sp, #0x30]
L0027  ldp      x21, x20, [sp, #0x20]
L0028  ldp      x23, x22, [sp, #0x10]
L0029  mov      x4, xzr
L0030  ldr      x24, [sp], #0x40
L0031  b        Int128::op_GreaterThan

; 98253  <>c::<.ctor>b__3_11(v1, v2)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x24, #0x76c]
L0007  ldr      x23, [x23, #0xa50]
L0008  mov      x19, x4
L0009  mov      x20, x3
L0010  mov      x21, x2
L0011  mov      x22, x1
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x24, #0x76c]
L0018  ldr      x0, [x23]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      x0, x22
L0023  mov      x1, x21
L0024  mov      x2, x20
L0025  mov      x3, x19
L0026  ldp      x19, x30, [sp, #0x30]
L0027  ldp      x21, x20, [sp, #0x20]
L0028  ldp      x23, x22, [sp, #0x10]
L0029  mov      x4, xzr
L0030  ldr      x24, [sp], #0x40
L0031  b        Int128::op_GreaterThanOrEqual
