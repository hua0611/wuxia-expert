; 97709  SkillRepeatTriggleParam::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x684]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x6f8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x684]
L0012  cbz      x19, L0057
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x6f8]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0057
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0057
L0026  ldrb     w8, [x19, #0x24]
L0027  strb     w8, [x20, #0x24]
L0028  ldrb     w8, [x19, #0x25]
L0029  strb     w8, [x20, #0x25]
L0030  ldrb     w8, [x19, #0x26]
L0031  strb     w8, [x20, #0x26]
L0032  ldr      x8, [x19, #0x28]
L0033  str      x8, [x20, #0x28]
L0034  ldrb     w8, [x19, #0x30]
L0035  strb     w8, [x20, #0x30]
L0036  ldrb     w8, [x19, #0x31]
L0037  strb     w8, [x20, #0x31]
L0038  ldrb     w8, [x19, #0x32]
L0039  strb     w8, [x20, #0x32]
L0040  ldr      q0, [x19, #0x10]
L0041  str      q0, [x20, #0x10]
L0042  ldr      x8, [x19, #0x38]
L0043  str      x8, [x20, #0x38]
L0044  ldr      x8, [x19, #0x40]
L0045  str      x8, [x20, #0x40]
L0046  ldrb     w8, [x19, #0x48]
L0047  strb     w8, [x20, #0x48]
L0048  ldrb     w8, [x19, #0x49]
L0049  strb     w8, [x20, #0x49]
L0050  ldrb     w8, [x19, #0x4a]
L0051  strb     w8, [x20, #0x4a]
L0052  ldr      w8, [x19, #0x4c]
L0053  str      w8, [x20, #0x4c]
L0054  ldp      x19, x30, [sp, #0x10]
L0055  ldp      x21, x20, [sp], #0x20
L0056  ret
L0057  bl       ext_00011

; 97710  SkillRepeatTriggleParam::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x685]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x685]
L0013  mov      w8, #0x101
L0014  mov      w9, #1
L0015  strh     w8, [x19, #0x24]
L0016  strh     w8, [x19, #0x30]
L0017  strb     w9, [x19, #0x32]
L0018  ldr      x0, [x20]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0023
L0021  bl       ext_00016
L0022  ldr      x0, [x20]
L0023  ldr      x8, [x0, #0xb8]
L0024  mov      x1, xzr
L0025  ldr      x8, [x8, #0x30]
L0026  str      x8, [x19, #0x38]
L0027  ldr      x8, [x0, #0xb8]
L0028  mov      x0, x19
L0029  ldr      x8, [x8, #0x18]
L0030  str      x8, [x19, #0x40]
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldp      x21, x20, [sp], #0x20
L0033  b        ext_00015
