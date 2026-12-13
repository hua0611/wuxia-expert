; 97609  SkillEffectInfo::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x629]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x7e0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x629]
L0012  cbz      x19, L0061
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x7e0]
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
L0026  ldr      x8, [x19, #0x10]
L0027  str      x8, [x20, #0x10]
L0028  ldr      x8, [x19, #0x40]
L0029  str      x8, [x20, #0x40]
L0030  ldr      x8, [x19, #0x58]
L0031  str      x8, [x20, #0x58]
L0032  ldrb     w8, [x19, #0x68]
L0033  strb     w8, [x20, #0x68]
L0034  ldr      x8, [x19, #0x50]
L0035  str      x8, [x20, #0x50]
L0036  ldr      w8, [x19, #0x1c]
L0037  str      w8, [x20, #0x1c]
L0038  ldr      x8, [x19, #0x20]
L0039  str      x8, [x20, #0x20]
L0040  ldr      x8, [x19, #0x28]
L0041  str      x8, [x20, #0x28]
L0042  ldr      x8, [x19, #0x30]
L0043  str      x8, [x20, #0x30]
L0044  ldr      x8, [x19, #0x38]
L0045  str      x8, [x20, #0x38]
L0046  ldr      w8, [x19, #0x6c]
L0047  str      w8, [x20, #0x6c]
L0048  ldr      x8, [x19, #0x60]
L0049  str      x8, [x20, #0x60]
L0050  ldrb     w8, [x19, #0x18]
L0051  strb     w8, [x20, #0x18]
L0052  ldrb     w8, [x19, #0x19]
L0053  strb     w8, [x20, #0x19]
L0054  ldrb     w8, [x19, #0x1a]
L0055  strb     w8, [x20, #0x1a]
L0056  ldrb     w8, [x19, #0x48]
L0057  strb     w8, [x20, #0x48]
L0058  ldp      x19, x30, [sp, #0x10]
L0059  ldp      x21, x20, [sp], #0x20
L0060  ret
L0061  bl       ext_00011

; 97610  SkillEffectInfo::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x62a]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x62a]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      x1, xzr
L0020  ldr      x8, [x8, #0x18]
L0021  str      x8, [x19, #0x20]
L0022  ldr      x8, [x0, #0xb8]
L0023  ldr      x8, [x8, #0x18]
L0024  str      x8, [x19, #0x28]
L0025  ldr      x8, [x0, #0xb8]
L0026  ldr      x8, [x8, #0x18]
L0027  str      x8, [x19, #0x30]
L0028  ldr      x8, [x0, #0xb8]
L0029  ldr      x8, [x8, #0x18]
L0030  str      x8, [x19, #0x38]
L0031  ldr      x8, [x0, #0xb8]
L0032  mov      w0, wzr
L0033  ldr      x8, [x8, #0x30]
L0034  str      x8, [x19, #0x40]
L0035  bl       FP::op_Implicit
L0036  str      x0, [x19, #0x50]
L0037  mov      w0, wzr
L0038  mov      x1, xzr
L0039  bl       FP::op_Implicit
L0040  str      x0, [x19, #0x58]
L0041  mov      w0, wzr
L0042  mov      x1, xzr
L0043  bl       FP::op_Implicit
L0044  str      x0, [x19, #0x60]
L0045  mov      x0, x19
L0046  ldp      x19, x30, [sp, #0x10]
L0047  mov      x1, xzr
L0048  ldp      x21, x20, [sp], #0x20
L0049  b        ext_00015
