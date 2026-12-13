; 98197  ActorRangeOverlapInput::Set(center, radius, forward, degree)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_00000
L0006  adrp     x24, ext_00001
L0007  ldrb     w8, [x25, #0x74c]
L0008  ldr      x24, [x24, #0x778]
L0009  mov      x20, x4
L0010  mov      x21, x3
L0011  mov      x22, x2
L0012  mov      x23, x1
L0013  mov      x19, x0
L0014  tbnz     w8, #0, L0026
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xaa0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x778]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x25, #0x74c]
L0026  ldr      x1, [x23]
L0027  ldr      x2, [x23, #0x10]
L0028  adrp     x23, ext_00001
L0029  ldr      x23, [x23, #0x698]
L0030  mov      x0, sp
L0031  mov      x3, xzr
L0032  stp      xzr, xzr, [sp]
L0033  bl       TSVector2::.ctor
L0034  ldr      q0, [sp]
L0035  str      x22, [x19, #0x10]
L0036  mov      x0, sp
L0037  mov      x3, xzr
L0038  str      q0, [x19]
L0039  ldr      x1, [x21]
L0040  ldr      x2, [x21, #0x10]
L0041  stp      xzr, xzr, [sp]
L0042  bl       TSVector2::.ctor
L0043  ldr      q0, [sp]
L0044  add      x21, x19, #0x18
L0045  stur     q0, [x19, #0x18]
L0046  ldr      x0, [x24]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0050
L0049  bl       ext_00016
L0050  adrp     x22, ext_00001
L0051  ldr      x22, [x22, #0xaa0]
L0052  mov      x0, x21
L0053  mov      x1, xzr
L0054  bl       TSVector2::Normalize
L0055  ldr      x0, [x23]
L0056  ldr      w8, [x0, #0xe0]
L0057  cbnz     w8, L0060
L0058  bl       ext_00016
L0059  ldr      x0, [x23]
L0060  ldr      x8, [x0, #0xb8]
L0061  mov      x0, x20
L0062  mov      x2, xzr
L0063  ldr      x1, [x8, #0x28]
L0064  bl       FP::op_Multiply
L0065  ldr      x8, [x22]
L0066  mov      x20, x0
L0067  ldr      w9, [x8, #0xe0]
L0068  cbnz     w9, L0072
L0069  mov      x0, x8
L0070  bl       ext_00016
L0071  ldr      x8, [x22]
L0072  ldr      x8, [x8, #0xb8]
L0073  mov      x0, x20
L0074  mov      x2, xzr
L0075  ldr      x1, [x8, #0x18]
L0076  bl       FP::op_Multiply
L0077  mov      x1, xzr
L0078  bl       TSMath::Cos
L0079  str      x0, [x19, #0x28]
L0080  ldp      x19, x30, [sp, #0x40]
L0081  ldp      x21, x20, [sp, #0x30]
L0082  ldp      x23, x22, [sp, #0x20]
L0083  ldp      x25, x24, [sp, #0x10]
L0084  add      sp, sp, #0x50
L0085  ret
