; 98939  BuffRelive::OnCreate()
L0000  sub      sp, sp, #0x60
L0001  stp      x23, x22, [sp, #0x30]
L0002  stp      x21, x20, [sp, #0x40]
L0003  stp      x19, x30, [sp, #0x50]
L0004  adrp     x19, ext_00000
L0005  ldrb     w8, [x19, #0xd6d]
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x70]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x19, #0xd6d]
L0016  stur     wzr, [sp, #0x2b]
L0017  str      wzr, [sp, #0x28]
L0018  ldr      x0, [x20, #0x20]
L0019  cbz      x0, L0087
L0020  adrp     x8, ext_00241
L0021  ldr      x8, [x8, #0x70]
L0022  ldr      x1, [x8]
L0023  bl       ext_00064
L0024  str      wzr, [sp, #0x28]
L0025  stur     wzr, [sp, #0x2b]
L0026  ldr      x8, [x20, #0x10]
L0027  cbz      x8, L0087
L0028  ldr      x9, [x20, #0x18]
L0029  cbz      x9, L0087
L0030  ldr      x21, [x9, #0x18]
L0031  cbz      x21, L0087
L0032  adrp     x9, ext_00001
L0033  ldr      x9, [x9, #0x698]
L0034  mov      x19, x0
L0035  ldr      w22, [x8, #0x14]
L0036  ldr      x0, [x9]
L0037  ldr      w9, [x0, #0xe0]
L0038  cbnz     w9, L0040
L0039  bl       ext_00016
L0040  ldr      w8, [x21, #0x18]
L0041  cbz      w8, L0088
L0042  add      x0, x21, #0x20
L0043  mov      x1, xzr
L0044  bl       FP::AsInt
L0045  mov      x1, xzr
L0046  bl       FP::op_Implicit
L0047  ldr      x8, [x20, #0x18]
L0048  cbz      x8, L0087
L0049  ldr      x8, [x8, #0x18]
L0050  cbz      x8, L0087
L0051  ldr      w9, [x8, #0x18]
L0052  cmp      w9, #1
L0053  b.ls     L0088
L0054  cmp      w9, #2
L0055  b.eq     L0088
L0056  ldp      x23, x21, [x8, #0x28]
L0057  mov      x20, x0
L0058  mov      w0, wzr
L0059  mov      x1, xzr
L0060  bl       FP::op_Implicit
L0061  mov      x1, x0
L0062  mov      x0, x21
L0063  mov      x2, xzr
L0064  bl       FP::op_GreaterThan
L0065  ldr      w8, [sp, #0x28]
L0066  ldur     w9, [sp, #0x2b]
L0067  str      w8, [sp, #0x20]
L0068  stur     w9, [sp, #0x23]
L0069  cbz      x19, L0087
L0070  ldr      w9, [sp, #0x20]
L0071  ldur     w10, [sp, #0x23]
L0072  and      w8, w0, #1
L0073  mov      x1, sp
L0074  mov      x0, x19
L0075  mov      x2, xzr
L0076  stp      w22, wzr, [sp]
L0077  stp      x20, x23, [sp, #8]
L0078  strb     w8, [sp, #0x18]
L0079  stur     w9, [sp, #0x19]
L0080  str      w10, [sp, #0x1c]
L0081  bl       ActorReliveCmpt::CreateRelive
L0082  ldp      x19, x30, [sp, #0x50]
L0083  ldp      x21, x20, [sp, #0x40]
L0084  ldp      x23, x22, [sp, #0x30]
L0085  add      sp, sp, #0x60
L0086  ret
L0087  bl       ext_00011
L0088  bl       ext_00012

; 98940  BuffRelive::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
