; 97705  SkillImpactData::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x681]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x7b0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x681]
L0012  cbz      x19, L0067
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x7b0]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0067
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0067
L0026  ldr      x8, [x19, #0x10]
L0027  ldr      x0, [x20, #0x80]
L0028  str      x8, [x20, #0x10]
L0029  ldrb     w8, [x19, #0x28]
L0030  strb     w8, [x20, #0x28]
L0031  ldur     q0, [x19, #0x2c]
L0032  stur     q0, [x20, #0x2c]
L0033  ldr      x8, [x19, #0x48]
L0034  str      x8, [x20, #0x48]
L0035  ldr      x8, [x19, #0x40]
L0036  str      x8, [x20, #0x40]
L0037  ldr      x8, [x19, #0x50]
L0038  str      x8, [x20, #0x50]
L0039  ldr      x8, [x19, #0x58]
L0040  str      x8, [x20, #0x58]
L0041  ldr      x8, [x19, #0x78]
L0042  str      x8, [x20, #0x78]
L0043  cbz      x0, L0067
L0044  ldr      x8, [x0]
L0045  ldr      x1, [x19, #0x80]
L0046  ldp      x9, x2, [x8, #0x178]
L0047  blr      x9
L0048  ldr      x8, [x19, #0x18]
L0049  ldr      x0, [x20, #0x68]
L0050  str      x8, [x20, #0x18]
L0051  ldr      w8, [x19, #0x74]
L0052  str      w8, [x20, #0x74]
L0053  cbz      x0, L0067
L0054  ldr      x8, [x0]
L0055  ldr      x1, [x19, #0x68]
L0056  ldp      x9, x2, [x8, #0x178]
L0057  blr      x9
L0058  ldrb     w8, [x19, #0x70]
L0059  strb     w8, [x20, #0x70]
L0060  ldr      x8, [x19, #0x60]
L0061  str      x8, [x20, #0x60]
L0062  ldr      x8, [x19, #0x88]
L0063  str      x8, [x20, #0x88]
L0064  ldp      x19, x30, [sp, #0x10]
L0065  ldp      x21, x20, [sp], #0x20
L0066  ret
L0067  bl       ext_00011

; 97706  SkillImpactData::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x20, #0x682]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x7b8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x7c0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0x682]
L0020  mov      w23, #1
L0021  str      w23, [x19, #0x14]
L0022  ldr      x0, [x21]
L0023  adrp     x20, ext_00001
L0024  adrp     x22, ext_00001
L0025  ldr      w8, [x0, #0xe0]
L0026  ldr      x20, [x20, #0x7c0]
L0027  ldr      x22, [x22, #0x7b8]
L0028  cbnz     w8, L0031
L0029  bl       ext_00016
L0030  ldr      x0, [x21]
L0031  ldr      x8, [x0, #0xb8]
L0032  mov      w0, #1
L0033  mov      x1, xzr
L0034  ldr      x8, [x8, #0x50]
L0035  str      w23, [x19, #0x30]
L0036  str      w23, [x19, #0x38]
L0037  str      x8, [x19, #0x20]
L0038  bl       FP::op_Implicit
L0039  ldr      x8, [x21]
L0040  mov      x2, xzr
L0041  ldr      x8, [x8, #0xb8]
L0042  ldr      x1, [x8, #0x50]
L0043  bl       FP::op_Multiply
L0044  str      x0, [x19, #0x48]
L0045  mov      w0, #2
L0046  mov      x1, xzr
L0047  bl       FP::op_Implicit
L0048  ldr      x8, [x21]
L0049  mov      x2, xzr
L0050  ldr      x8, [x8, #0xb8]
L0051  ldr      x1, [x8, #0x50]
L0052  bl       FP::op_Multiply
L0053  str      x0, [x19, #0x50]
L0054  ldr      x8, [x21]
L0055  mov      w0, #2
L0056  mov      x1, xzr
L0057  ldr      x8, [x8, #0xb8]
L0058  ldr      x8, [x8, #0x30]
L0059  str      x8, [x19, #0x58]
L0060  bl       FP::op_Implicit
L0061  ldr      x8, [x21]
L0062  mov      x2, xzr
L0063  ldr      x8, [x8, #0xb8]
L0064  ldr      x1, [x8, #0x50]
L0065  bl       FP::op_Multiply
L0066  str      x0, [x19, #0x60]
L0067  ldr      x0, [x20]
L0068  bl       ext_00004
L0069  mov      x20, x0
L0070  bl       SkillImpactMoveData::.ctor
L0071  str      x20, [x19, #0x68]
L0072  ldr      x8, [x21]
L0073  ldr      x8, [x8, #0xb8]
L0074  ldr      x8, [x8, #0x18]
L0075  str      x8, [x19, #0x78]
L0076  ldr      x0, [x22]
L0077  bl       ext_00004
L0078  mov      w8, #0xa
L0079  mov      x1, xzr
L0080  mov      x20, x0
L0081  str      w8, [x0, #0x14]
L0082  bl       ext_00015
L0083  str      x20, [x19, #0x80]
L0084  ldr      x8, [x21]
L0085  mov      x0, x19
L0086  mov      x1, xzr
L0087  ldr      x8, [x8, #0xb8]
L0088  ldr      x8, [x8, #0x30]
L0089  str      x8, [x19, #0x88]
L0090  ldp      x19, x30, [sp, #0x20]
L0091  ldp      x21, x20, [sp, #0x10]
L0092  ldp      x23, x22, [sp], #0x30
L0093  b        ext_00015
