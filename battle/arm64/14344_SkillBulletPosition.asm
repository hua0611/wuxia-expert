; 97584  SkillBulletPosition::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x613]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x720]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x613]
L0012  cbz      x19, L0066
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x720]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0066
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0066
L0026  ldr      x8, [x19, #0x10]
L0027  ldr      x0, [x20, #0x60]
L0028  str      x8, [x20, #0x10]
L0029  ldr      x8, [x19, #0x28]
L0030  ldur     q0, [x19, #0x18]
L0031  str      x8, [x20, #0x28]
L0032  stur     q0, [x20, #0x18]
L0033  ldr      x8, [x19, #0x30]
L0034  str      x8, [x20, #0x30]
L0035  ldr      w8, [x19, #0x38]
L0036  str      w8, [x20, #0x38]
L0037  ldr      x8, [x19, #0x50]
L0038  ldr      q0, [x19, #0x40]
L0039  str      x8, [x20, #0x50]
L0040  str      q0, [x20, #0x40]
L0041  ldrb     w8, [x19, #0x58]
L0042  strb     w8, [x20, #0x58]
L0043  ldrb     w8, [x19, #0x59]
L0044  strb     w8, [x20, #0x59]
L0045  ldrb     w8, [x19, #0x5a]
L0046  strb     w8, [x20, #0x5a]
L0047  ldr      x8, [x19, #0x88]
L0048  str      x8, [x20, #0x88]
L0049  ldrb     w8, [x19, #0x80]
L0050  strb     w8, [x20, #0x80]
L0051  ldr      w8, [x19, #0x68]
L0052  str      w8, [x20, #0x68]
L0053  ldr      x8, [x19, #0x78]
L0054  str      x8, [x20, #0x78]
L0055  ldr      x8, [x19, #0x70]
L0056  str      x8, [x20, #0x70]
L0057  ldrb     w8, [x19, #0x90]
L0058  strb     w8, [x20, #0x90]
L0059  cbz      x0, L0066
L0060  ldr      x8, [x0]
L0061  ldr      x1, [x19, #0x60]
L0062  ldp      x19, x30, [sp, #0x10]
L0063  ldp      x3, x2, [x8, #0x178]
L0064  ldp      x21, x20, [sp], #0x20
L0065  br       x3
L0066  bl       ext_00011

; 97585  SkillBulletPosition::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x614]
L0005  ldr      x20, [x20, #0x688]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x728]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x688]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x614]
L0019  mov      w8, #1
L0020  str      w8, [x19, #0x14]
L0021  ldr      x0, [x20]
L0022  adrp     x21, ext_00001
L0023  ldr      w8, [x0, #0xe0]
L0024  ldr      x21, [x21, #0x698]
L0025  cbnz     w8, L0028
L0026  bl       ext_00016
L0027  ldr      x0, [x20]
L0028  ldr      x8, [x0, #0xb8]
L0029  ldr      x9, [x8, #0x48]
L0030  ldur     q0, [x8, #0x38]
L0031  str      x9, [x19, #0x28]
L0032  stur     q0, [x19, #0x18]
L0033  ldr      x0, [x21]
L0034  adrp     x21, ext_00001
L0035  ldr      w8, [x0, #0xe0]
L0036  ldr      x21, [x21, #0x728]
L0037  cbnz     w8, L0039
L0038  bl       ext_00016
L0039  mov      w0, wzr
L0040  mov      x1, xzr
L0041  bl       FP::op_Implicit
L0042  str      x0, [x19, #0x30]
L0043  ldr      x8, [x20]
L0044  ldr      x8, [x8, #0xb8]
L0045  ldr      x9, [x8, #0x48]
L0046  ldur     q0, [x8, #0x38]
L0047  str      x9, [x19, #0x50]
L0048  str      q0, [x19, #0x40]
L0049  ldr      x0, [x21]
L0050  bl       ext_00004
L0051  mov      x20, x0
L0052  bl       SkillShootTestParam::.ctor
L0053  mov      w0, #-1
L0054  mov      x1, xzr
L0055  str      x20, [x19, #0x60]
L0056  bl       FP::op_Implicit
L0057  str      x0, [x19, #0x88]
L0058  mov      x0, x19
L0059  ldp      x19, x30, [sp, #0x10]
L0060  mov      x1, xzr
L0061  ldp      x21, x20, [sp], #0x20
L0062  b        ext_00015
