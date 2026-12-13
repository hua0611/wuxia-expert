; 97687  SkillElemSummonNpc::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x671]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x908]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x671]
L0012  cbz      x19, L0053
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x908]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0053
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0053
L0026  ldur     q0, [x19, #0x58]
L0027  stur     q0, [x20, #0x58]
L0028  ldrb     w8, [x19, #0x68]
L0029  strb     w8, [x20, #0x68]
L0030  ldr      x8, [x19, #0x70]
L0031  str      x8, [x20, #0x70]
L0032  ldr      x8, [x19, #0x78]
L0033  str      x8, [x20, #0x78]
L0034  ldr      x8, [x19, #0x80]
L0035  str      x8, [x20, #0x80]
L0036  ldr      w8, [x19, #0x88]
L0037  str      w8, [x20, #0x88]
L0038  ldr      x8, [x19, #0x98]
L0039  str      x8, [x20, #0x98]
L0040  ldr      x8, [x19, #0x90]
L0041  str      x8, [x20, #0x90]
L0042  ldr      x8, [x19, #0xb0]
L0043  ldr      q0, [x19, #0xa0]
L0044  str      x8, [x20, #0xb0]
L0045  str      q0, [x20, #0xa0]
L0046  ldr      x8, [x19, #0xc8]
L0047  ldur     q0, [x19, #0xb8]
L0048  str      x8, [x20, #0xc8]
L0049  stur     q0, [x20, #0xb8]
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldp      x21, x20, [sp], #0x20
L0052  ret
L0053  bl       ext_00011

; 97688  SkillElemSummonNpc::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x672]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x672]
L0016  ldr      x0, [x20]
L0017  adrp     x20, ext_00001
L0018  ldr      w8, [x0, #0xe0]
L0019  ldr      x20, [x20, #0x688]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      w0, wzr
L0023  mov      x1, xzr
L0024  bl       FP::op_Implicit
L0025  str      x0, [x19, #0x90]
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  bl       FP::op_Implicit
L0029  str      x0, [x19, #0x98]
L0030  ldr      x0, [x20]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0035
L0033  bl       ext_00016
L0034  ldr      x0, [x20]
L0035  ldr      x8, [x0, #0xb8]
L0036  mov      x0, x19
L0037  ldr      x9, [x8, #0x48]
L0038  ldur     q0, [x8, #0x38]
L0039  str      x9, [x19, #0xb0]
L0040  str      q0, [x19, #0xa0]
L0041  ldp      x19, x30, [sp, #0x10]
L0042  ldp      x21, x20, [sp], #0x20
L0043  b        SkillElemData::.ctor
