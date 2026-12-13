; 97635  SkillLightChainData::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x642]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x850]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x642]
L0012  cbz      x19, L0061
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x850]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0061
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0061
L0026  ldr      x0, [x20, #0x10]
L0027  cbz      x0, L0061
L0028  ldr      x8, [x0]
L0029  ldr      x1, [x19, #0x10]
L0030  ldp      x9, x2, [x8, #0x178]
L0031  blr      x9
L0032  ldr      x0, [x20, #0x18]
L0033  cbz      x0, L0061
L0034  ldr      x8, [x0]
L0035  ldr      x1, [x19, #0x18]
L0036  ldp      x9, x2, [x8, #0x178]
L0037  blr      x9
L0038  ldr      x0, [x20, #0x20]
L0039  cbz      x0, L0061
L0040  ldr      x8, [x0]
L0041  ldr      x1, [x19, #0x20]
L0042  ldp      x9, x2, [x8, #0x178]
L0043  blr      x9
L0044  ldr      w8, [x19, #0x28]
L0045  str      w8, [x20, #0x28]
L0046  ldr      x8, [x19, #0x30]
L0047  str      x8, [x20, #0x30]
L0048  ldr      x8, [x19, #0x48]
L0049  str      x8, [x20, #0x48]
L0050  ldr      x8, [x19, #0x50]
L0051  str      x8, [x20, #0x50]
L0052  ldr      x8, [x19, #0x58]
L0053  str      x8, [x20, #0x58]
L0054  ldr      x8, [x19, #0x38]
L0055  str      x8, [x20, #0x38]
L0056  ldr      x8, [x19, #0x40]
L0057  str      x8, [x20, #0x40]
L0058  ldp      x19, x30, [sp, #0x10]
L0059  ldp      x21, x20, [sp], #0x20
L0060  ret
L0061  bl       ext_00011

; 97636  SkillLightChainData::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x23, ext_00001
L0005  adrp     x22, ext_00001
L0006  adrp     x21, ext_00001
L0007  ldrb     w8, [x20, #0x643]
L0008  ldr      x23, [x23, #0x708]
L0009  ldr      x22, [x22, #0x848]
L0010  ldr      x21, [x21, #0x698]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x708]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x848]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0x643]
L0024  ldr      x0, [x23]
L0025  bl       ext_00004
L0026  mov      x20, x0
L0027  bl       SkillBulletEffect::.ctor
L0028  str      x20, [x19, #0x10]
L0029  ldr      x0, [x23]
L0030  bl       ext_00004
L0031  mov      x20, x0
L0032  bl       SkillBulletEffect::.ctor
L0033  str      x20, [x19, #0x18]
L0034  ldr      x0, [x22]
L0035  bl       ext_00004
L0036  mov      x20, x0
L0037  bl       SkillLightChainPosition::.ctor
L0038  str      x20, [x19, #0x20]
L0039  ldr      x0, [x21]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0044
L0042  bl       ext_00016
L0043  ldr      x0, [x21]
L0044  ldr      x8, [x0, #0xb8]
L0045  mov      w0, wzr
L0046  mov      x1, xzr
L0047  ldr      x8, [x8, #0x50]
L0048  str      x8, [x19, #0x30]
L0049  bl       FP::op_Implicit
L0050  str      x0, [x19, #0x38]
L0051  mov      w0, #1
L0052  mov      x1, xzr
L0053  bl       FP::op_Implicit
L0054  str      x0, [x19, #0x40]
L0055  mov      w0, #2
L0056  mov      x1, xzr
L0057  bl       FP::op_Implicit
L0058  ldr      x8, [x21]
L0059  mov      x2, xzr
L0060  ldr      x8, [x8, #0xb8]
L0061  ldr      x1, [x8, #0x50]
L0062  bl       FP::op_Multiply
L0063  str      x0, [x19, #0x48]
L0064  ldr      x8, [x21]
L0065  mov      x0, x19
L0066  mov      x1, xzr
L0067  ldr      x9, [x8, #0xb8]
L0068  ldr      x9, [x9, #0x18]
L0069  str      x9, [x19, #0x50]
L0070  ldr      x8, [x8, #0xb8]
L0071  ldr      x8, [x8, #0x18]
L0072  str      x8, [x19, #0x58]
L0073  ldp      x19, x30, [sp, #0x20]
L0074  ldp      x21, x20, [sp, #0x10]
L0075  ldp      x23, x22, [sp], #0x30
L0076  b        ext_00015
