; 99831  DamageInfo::Reset()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xf80]
L0005  ldr      x21, [x21, #0xa50]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xf80]
L0016  ldr      x0, [x21]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      w0, wzr
L0021  mov      x1, xzr
L0022  bl       Int128::op_Implicit
L0023  stp      x0, x1, [x19, #0x10]
L0024  mov      w0, wzr
L0025  mov      x1, xzr
L0026  bl       Int128::op_Implicit
L0027  ldr      x8, [x19, #0x98]
L0028  stp      x0, x1, [x19, #0x68]
L0029  str      wzr, [x19, #0x54]
L0030  str      xzr, [x19, #0x20]
L0031  cbz      x8, L0062
L0032  adrp     x20, ext_00001
L0033  ldr      x20, [x20, #0x698]
L0034  ldr      x0, [x20]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0039
L0037  bl       ext_00016
L0038  ldr      x0, [x20]
L0039  ldr      x8, [x0, #0xb8]
L0040  mov      x1, xzr
L0041  ldr      x8, [x8, #0x18]
L0042  str      x8, [x19, #0x78]
L0043  ldr      x8, [x0, #0xb8]
L0044  mov      w0, wzr
L0045  ldr      x8, [x8, #0x18]
L0046  strh     wzr, [x19, #0x88]
L0047  str      wzr, [x19, #0x90]
L0048  str      xzr, [x19, #0xa0]
L0049  str      x8, [x19, #0x80]
L0050  bl       Int128::op_Implicit
L0051  stp      x0, x1, [x19, #0x58]
L0052  mov      w0, wzr
L0053  mov      x1, xzr
L0054  str      wzr, [x19, #0xa8]
L0055  strb     wzr, [x19, #0xac]
L0056  bl       Int128::op_Implicit
L0057  stp      x0, x1, [x19, #0xb0]
L0058  strb     wzr, [x19, #0xad]
L0059  ldp      x19, x30, [sp, #0x10]
L0060  ldp      x21, x20, [sp], #0x20
L0061  ret
L0062  bl       ext_00011

; 99832  DamageInfo::ResetAll()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xf81]
L0005  ldr      x21, [x21, #0x688]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xf81]
L0016  adrp     x20, ext_00001
L0017  ldr      x20, [x20, #0x698]
L0018  mov      x0, x19
L0019  bl       DamageInfo::Reset
L0020  strb     wzr, [x19, #0x28]
L0021  ldr      x0, [x21]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0026
L0024  bl       ext_00016
L0025  ldr      x0, [x21]
L0026  ldr      x8, [x0, #0xb8]
L0027  ldr      x9, [x8, #0x48]
L0028  ldur     q0, [x8, #0x38]
L0029  str      x9, [x19, #0x40]
L0030  str      q0, [x19, #0x30]
L0031  ldr      x0, [x20]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0036
L0034  bl       ext_00016
L0035  ldr      x0, [x20]
L0036  ldr      x8, [x0, #0xb8]
L0037  ldr      x8, [x8, #0x30]
L0038  strb     wzr, [x19, #0x50]
L0039  str      wzr, [x19, #0x8c]
L0040  str      x8, [x19, #0x48]
L0041  ldp      x19, x30, [sp, #0x10]
L0042  ldp      x21, x20, [sp], #0x20
L0043  ret

; 99833  DamageInfo::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xf82]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0xba8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xf82]
L0016  ldr      x0, [x20]
L0017  adrp     x21, ext_00241
L0018  ldr      w8, [x0, #0xe0]
L0019  ldr      x21, [x21, #0xba8]
L0020  cbnz     w8, L0023
L0021  bl       ext_00016
L0022  ldr      x0, [x20]
L0023  ldr      x8, [x0, #0xb8]
L0024  ldr      x8, [x8, #0x18]
L0025  str      x8, [x19, #0x78]
L0026  ldr      x8, [x0, #0xb8]
L0027  ldr      x8, [x8, #0x18]
L0028  str      x8, [x19, #0x80]
L0029  ldr      x0, [x21]
L0030  bl       ext_00004
L0031  mov      x1, xzr
L0032  mov      x20, x0
L0033  bl       ext_00015
L0034  str      x20, [x19, #0x98]
L0035  mov      x0, x19
L0036  ldp      x19, x30, [sp, #0x10]
L0037  mov      x1, xzr
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        ext_00015
