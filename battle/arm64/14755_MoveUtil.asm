; 99500  MoveUtil::GetXZForward(pos1, pos2)
L0000  sub      sp, sp, #0xc0
L0001  stp      x23, x22, [sp, #0x90]
L0002  stp      x21, x20, [sp, #0xa0]
L0003  stp      x19, x30, [sp, #0xb0]
L0004  adrp     x23, ext_00000
L0005  adrp     x22, ext_00001
L0006  mov      x19, x8
L0007  ldrb     w8, [x23, #0xeb9]
L0008  ldr      x22, [x22, #0x688]
L0009  mov      x20, x1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x688]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0xeb9]
L0020  ldr      x8, [x21, #0x10]
L0021  ldr      q0, [x21]
L0022  ldr      x0, [x22]
L0023  str      x8, [sp, #0x80]
L0024  str      q0, [sp, #0x70]
L0025  ldr      x8, [x20, #0x10]
L0026  ldr      q0, [x20]
L0027  adrp     x20, ext_00001
L0028  str      x8, [sp, #0x60]
L0029  str      q0, [sp, #0x50]
L0030  ldr      w8, [x0, #0xe0]
L0031  ldr      x20, [x20, #0x698]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  ldr      x8, [sp, #0x80]
L0035  ldr      q0, [sp, #0x70]
L0036  ldr      q1, [sp, #0x50]
L0037  ldr      x9, [sp, #0x60]
L0038  str      x8, [sp, #0x30]
L0039  add      x8, sp, #0x38
L0040  add      x0, sp, #0x20
L0041  mov      x1, sp
L0042  mov      x2, xzr
L0043  str      q0, [sp, #0x20]
L0044  str      q1, [sp]
L0045  str      x9, [sp, #0x10]
L0046  bl       TSVector::op_Subtraction
L0047  ldr      x0, [x20]
L0048  ldr      x20, [sp, #0x48]
L0049  ldr      x21, [sp, #0x38]
L0050  ldr      w8, [x0, #0xe0]
L0051  cbnz     w8, L0053
L0052  bl       ext_00016
L0053  mov      w0, wzr
L0054  mov      x1, xzr
L0055  bl       FP::op_Implicit
L0056  mov      x2, x0
L0057  mov      x0, x19
L0058  mov      x1, x21
L0059  mov      x3, x20
L0060  mov      x4, xzr
L0061  stp      xzr, xzr, [x19, #8]
L0062  str      xzr, [x19]
L0063  bl       TSVector::.ctor
L0064  ldp      x19, x30, [sp, #0xb0]
L0065  ldp      x21, x20, [sp, #0xa0]
L0066  ldp      x23, x22, [sp, #0x90]
L0067  add      sp, sp, #0xc0
L0068  ret

; 99501  MoveUtil::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x19, ext_00001
L0004  ldrb     w8, [x20, #0xeba]
L0005  ldr      x19, [x19, #0x698]
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x828]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xeba]
L0015  ldr      x0, [x19]
L0016  adrp     x20, ext_00241
L0017  ldr      w8, [x0, #0xe0]
L0018  b        ext_00294
L0019  cbnz     w8, L0022
L0020  bl       ext_00016
L0021  ldr      x0, [x19]
L0022  ldr      x8, [x0, #0xb8]
L0023  ldr      x9, [x20]
L0024  ldr      x8, [x8, #0x30]
L0025  ldr      x9, [x9, #0xb8]
L0026  str      x8, [x9]
L0027  ldr      x8, [x19]
L0028  ldr      x9, [x20]
L0029  ldr      x8, [x8, #0xb8]
L0030  ldr      x9, [x9, #0xb8]
L0031  ldr      x8, [x8, #0x30]
L0032  str      x8, [x9, #8]
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldr      x20, [sp], #0x20
L0035  ret
