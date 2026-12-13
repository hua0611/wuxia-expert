; 97673  SkillShootPointPosition::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x664]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x8e0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x664]
L0012  cbz      x19, L0064
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x8e0]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0064
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0064
L0026  ldr      x8, [x19, #0x10]
L0027  ldr      x0, [x20, #0x78]
L0028  str      x8, [x20, #0x10]
L0029  ldr      x8, [x19, #0x28]
L0030  ldur     q0, [x19, #0x18]
L0031  str      x8, [x20, #0x28]
L0032  stur     q0, [x20, #0x18]
L0033  ldrb     w8, [x19, #0x30]
L0034  strb     w8, [x20, #0x30]
L0035  ldr      w8, [x19, #0x34]
L0036  str      w8, [x20, #0x34]
L0037  ldr      w8, [x19, #0x70]
L0038  str      w8, [x20, #0x70]
L0039  ldrb     w8, [x19, #0x74]
L0040  strb     w8, [x20, #0x74]
L0041  ldr      x8, [x19, #0x68]
L0042  str      x8, [x20, #0x68]
L0043  cbz      x0, L0064
L0044  ldr      x8, [x0]
L0045  ldr      x1, [x19, #0x78]
L0046  ldp      x9, x2, [x8, #0x178]
L0047  blr      x9
L0048  ldr      x0, [x20, #0x80]
L0049  cbz      x0, L0064
L0050  ldr      x8, [x0]
L0051  ldr      x1, [x19, #0x80]
L0052  ldp      x9, x2, [x8, #0x178]
L0053  blr      x9
L0054  ldrb     w8, [x19, #0x58]
L0055  ldr      x0, [x20, #0x60]
L0056  strb     w8, [x20, #0x58]
L0057  cbz      x0, L0064
L0058  ldr      x8, [x0]
L0059  ldr      x1, [x19, #0x60]
L0060  ldp      x19, x30, [sp, #0x10]
L0061  ldp      x3, x2, [x8, #0x178]
L0062  ldp      x21, x20, [sp], #0x20
L0063  br       x3
L0064  bl       ext_00011

; 97674  SkillShootPointPosition::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0x665]
L0006  ldr      x20, [x20, #0x688]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x8c8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x798]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x728]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x688]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0x665]
L0026  mov      w8, #1
L0027  str      w8, [x19, #0x14]
L0028  ldr      x0, [x20]
L0029  adrp     x21, ext_00001
L0030  adrp     x22, ext_00001
L0031  ldr      w8, [x0, #0xe0]
L0032  ldr      x21, [x21, #0x728]
L0033  ldr      x22, [x22, #0x698]
L0034  cbnz     w8, L0037
L0035  bl       ext_00016
L0036  ldr      x0, [x20]
L0037  ldr      x8, [x0, #0xb8]
L0038  adrp     x23, ext_00001
L0039  ldr      x9, [x8, #0x48]
L0040  ldur     q0, [x8, #0x38]
L0041  str      x9, [x19, #0x28]
L0042  stur     q0, [x19, #0x18]
L0043  ldr      x8, [x0, #0xb8]
L0044  ldr      x9, [x8, #0x48]
L0045  ldur     q0, [x8, #0x38]
L0046  str      x9, [x19, #0x50]
L0047  str      q0, [x19, #0x40]
L0048  ldr      x0, [x21]
L0049  adrp     x21, ext_00001
L0050  ldr      x23, [x23, #0x8c8]
L0051  ldr      x21, [x21, #0x798]
L0052  bl       ext_00004
L0053  mov      x20, x0
L0054  bl       SkillShootTestParam::.ctor
L0055  str      x20, [x19, #0x60]
L0056  ldr      x0, [x22]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0060
L0059  bl       ext_00016
L0060  mov      w0, wzr
L0061  mov      x1, xzr
L0062  bl       FP::op_Implicit
L0063  str      x0, [x19, #0x68]
L0064  ldr      x0, [x23]
L0065  bl       ext_00004
L0066  mov      x20, x0
L0067  bl       SkillShootPointRotateParam::.ctor
L0068  str      x20, [x19, #0x78]
L0069  ldr      x0, [x21]
L0070  bl       ext_00004
L0071  mov      x20, x0
L0072  bl       SkillShootPointScaleParam::.ctor
L0073  str      x20, [x19, #0x80]
L0074  mov      x0, x19
L0075  ldp      x19, x30, [sp, #0x20]
L0076  ldp      x21, x20, [sp, #0x10]
L0077  mov      x1, xzr
L0078  ldp      x23, x22, [sp], #0x30
L0079  b        ext_00015
