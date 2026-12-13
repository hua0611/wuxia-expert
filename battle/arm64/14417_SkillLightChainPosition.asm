; 97633  SkillLightChainPosition::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x640]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x848]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x640]
L0012  cbz      x19, L0045
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x848]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0045
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0045
L0026  ldr      x8, [x19, #0x10]
L0027  str      x8, [x20, #0x10]
L0028  ldr      w8, [x19, #0x18]
L0029  str      w8, [x20, #0x18]
L0030  ldr      x8, [x19, #0x30]
L0031  ldr      q0, [x19, #0x20]
L0032  str      x8, [x20, #0x30]
L0033  str      q0, [x20, #0x20]
L0034  ldr      x8, [x19, #0x50]
L0035  str      x8, [x20, #0x50]
L0036  ldr      w8, [x19, #0x38]
L0037  str      w8, [x20, #0x38]
L0038  ldr      x8, [x19, #0x48]
L0039  str      x8, [x20, #0x48]
L0040  ldur     x8, [x19, #0x3c]
L0041  stur     x8, [x20, #0x3c]
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldp      x21, x20, [sp], #0x20
L0044  ret
L0045  bl       ext_00011

; 97634  SkillLightChainPosition::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x641]
L0005  ldr      x20, [x20, #0x688]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x641]
L0016  mov      w8, #1
L0017  str      w8, [x19, #0x18]
L0018  ldr      x0, [x20]
L0019  adrp     x21, ext_00001
L0020  ldr      w8, [x0, #0xe0]
L0021  ldr      x21, [x21, #0x698]
L0022  cbnz     w8, L0025
L0023  bl       ext_00016
L0024  ldr      x0, [x20]
L0025  ldr      x8, [x0, #0xb8]
L0026  ldr      x9, [x8, #0x48]
L0027  ldur     q0, [x8, #0x38]
L0028  mov      w8, #-1
L0029  str      w8, [x19, #0x40]
L0030  str      x9, [x19, #0x30]
L0031  str      q0, [x19, #0x20]
L0032  ldr      x0, [x21]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0036
L0035  bl       ext_00016
L0036  mov      w0, #-1
L0037  mov      x1, xzr
L0038  bl       FP::op_Implicit
L0039  str      x0, [x19, #0x48]
L0040  mov      w0, #-1
L0041  mov      x1, xzr
L0042  bl       FP::op_Implicit
L0043  str      x0, [x19, #0x50]
L0044  mov      x0, x19
L0045  ldp      x19, x30, [sp, #0x10]
L0046  mov      x1, xzr
L0047  ldp      x21, x20, [sp], #0x20
L0048  b        ext_00015
