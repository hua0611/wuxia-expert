; 97639  SkillElemLineEffect::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x646]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x860]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x646]
L0012  mov      x0, x20
L0013  mov      x1, x19
L0014  bl       SkillElemData::Clone
L0015  cbz      x19, L0056
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0x860]
L0018  ldr      x9, [x19]
L0019  ldr      x8, [x8]
L0020  ldrb     w11, [x9, #0x130]
L0021  ldrb     w10, [x8, #0x130]
L0022  cmp      w11, w10
L0023  b.lo     L0056
L0024  ldr      x9, [x9, #0xc8]
L0025  add      x9, x9, x10, lsl #3
L0026  ldur     x9, [x9, #-8]
L0027  cmp      x9, x8
L0028  b.ne     L0056
L0029  ldr      x0, [x20, #0x70]
L0030  cbz      x0, L0056
L0031  ldr      x8, [x0]
L0032  ldr      x1, [x19, #0x70]
L0033  ldp      x9, x2, [x8, #0x178]
L0034  blr      x9
L0035  ldr      x0, [x20, #0x58]
L0036  cbz      x0, L0056
L0037  ldr      x8, [x0]
L0038  ldr      x1, [x19, #0x58]
L0039  ldp      x9, x2, [x8, #0x178]
L0040  blr      x9
L0041  ldr      x8, [x19, #0x80]
L0042  str      x8, [x20, #0x80]
L0043  ldr      x8, [x19, #0x68]
L0044  str      x8, [x20, #0x68]
L0045  ldrb     w8, [x19, #0x78]
L0046  strb     w8, [x20, #0x78]
L0047  ldr      w8, [x19, #0x7c]
L0048  str      w8, [x20, #0x7c]
L0049  ldr      x8, [x19, #0x88]
L0050  str      x8, [x20, #0x88]
L0051  ldrb     w8, [x19, #0x60]
L0052  strb     w8, [x20, #0x60]
L0053  ldp      x19, x30, [sp, #0x10]
L0054  ldp      x21, x20, [sp], #0x20
L0055  ret
L0056  bl       ext_00011

; 97640  SkillElemLineEffect::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00001
L0005  adrp     x22, ext_00001
L0006  ldrb     w8, [x21, #0x647]
L0007  ldr      x20, [x20, #0x7e0]
L0008  ldr      x22, [x22, #0x698]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x7a0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x680]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x7e0]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0x647]
L0025  ldr      x0, [x20]
L0026  adrp     x23, ext_00001
L0027  adrp     x21, ext_00001
L0028  ldr      x23, [x23, #0x680]
L0029  ldr      x21, [x21, #0x7a0]
L0030  bl       ext_00004
L0031  mov      x20, x0
L0032  bl       SkillEffectInfo::.ctor
L0033  str      x20, [x19, #0x58]
L0034  ldr      x0, [x22]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0039
L0037  bl       ext_00016
L0038  ldr      x0, [x22]
L0039  ldr      x8, [x0, #0xb8]
L0040  ldr      x8, [x8, #0x30]
L0041  str      x8, [x19, #0x68]
L0042  ldr      x0, [x23]
L0043  bl       ext_00004
L0044  mov      x20, x0
L0045  bl       SkillDummyParam::.ctor
L0046  mov      w8, #1
L0047  mov      w0, wzr
L0048  mov      x1, xzr
L0049  str      x20, [x19, #0x70]
L0050  str      w8, [x19, #0x7c]
L0051  bl       FP::op_Implicit
L0052  str      x0, [x19, #0x80]
L0053  ldr      x0, [x21]
L0054  bl       ext_00004
L0055  mov      w8, #0x1010101
L0056  mov      x1, xzr
L0057  mov      x20, x0
L0058  str      w8, [x0, #0x10]
L0059  strb     w8, [x0, #0x14]
L0060  bl       ext_00015
L0061  str      x20, [x19, #0x88]
L0062  mov      x0, x19
L0063  ldp      x19, x30, [sp, #0x20]
L0064  ldp      x21, x20, [sp, #0x10]
L0065  ldp      x23, x22, [sp], #0x30
L0066  b        SkillElemData::.ctor
