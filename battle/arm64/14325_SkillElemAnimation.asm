; 97574  SkillElemAnimation::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x609]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x6d8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x609]
L0012  mov      x0, x20
L0013  mov      x1, x19
L0014  bl       SkillElemData::Clone
L0015  cbz      x19, L0067
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0x6d8]
L0018  ldr      x9, [x19]
L0019  ldr      x8, [x8]
L0020  ldrb     w11, [x9, #0x130]
L0021  ldrb     w10, [x8, #0x130]
L0022  cmp      w11, w10
L0023  b.lo     L0067
L0024  ldr      x9, [x9, #0xc8]
L0025  add      x9, x9, x10, lsl #3
L0026  ldur     x9, [x9, #-8]
L0027  cmp      x9, x8
L0028  b.ne     L0067
L0029  ldr      w8, [x19, #0x58]
L0030  ldr      x0, [x20, #0x70]
L0031  str      w8, [x20, #0x58]
L0032  ldrb     w8, [x19, #0x5c]
L0033  strb     w8, [x20, #0x5c]
L0034  ldr      w8, [x19, #0x60]
L0035  str      w8, [x20, #0x60]
L0036  ldrb     w8, [x19, #0x5d]
L0037  strb     w8, [x20, #0x5d]
L0038  ldr      x8, [x19, #0x68]
L0039  str      x8, [x20, #0x68]
L0040  ldrb     w8, [x19, #0x64]
L0041  strb     w8, [x20, #0x64]
L0042  cbz      x0, L0067
L0043  ldr      x8, [x0]
L0044  ldr      x1, [x19, #0x70]
L0045  ldp      x9, x2, [x8, #0x178]
L0046  blr      x9
L0047  ldr      x0, [x20, #0x78]
L0048  cbz      x0, L0067
L0049  ldr      x8, [x0]
L0050  ldr      x1, [x19, #0x78]
L0051  ldp      x9, x2, [x8, #0x178]
L0052  blr      x9
L0053  ldr      x0, [x20, #0x80]
L0054  cbz      x0, L0067
L0055  ldr      x8, [x0]
L0056  ldr      x1, [x19, #0x80]
L0057  ldp      x9, x2, [x8, #0x178]
L0058  blr      x9
L0059  ldr      x0, [x20, #0x88]
L0060  cbz      x0, L0067
L0061  ldr      x8, [x0]
L0062  ldr      x1, [x19, #0x88]
L0063  ldp      x19, x30, [sp, #0x10]
L0064  ldp      x3, x2, [x8, #0x178]
L0065  ldp      x21, x20, [sp], #0x20
L0066  br       x3
L0067  bl       ext_00011

; 97575  SkillElemAnimation::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x20, ext_00001
L0006  adrp     x23, ext_00001
L0007  adrp     x22, ext_00001
L0008  adrp     x21, ext_00001
L0009  ldrb     w8, [x24, #0x60a]
L0010  ldr      x20, [x20, #0x6a0]
L0011  ldr      x23, [x23, #0x6a8]
L0012  ldr      x22, [x22, #0x6b8]
L0013  ldr      x21, [x21, #0x6c8]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x6a0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x6a8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x6b8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0x6c8]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x24, #0x60a]
L0030  mov      w8, #1
L0031  strb     w8, [x19, #0x64]
L0032  ldr      x0, [x20]
L0033  bl       ext_00004
L0034  mov      x20, x0
L0035  bl       Skill1AnimTriggerInfo::.ctor
L0036  str      x20, [x19, #0x70]
L0037  ldr      x0, [x23]
L0038  bl       ext_00004
L0039  mov      x20, x0
L0040  bl       Skill2AnimTriggerInfo::.ctor
L0041  str      x20, [x19, #0x78]
L0042  ldr      x0, [x22]
L0043  bl       ext_00004
L0044  mov      x20, x0
L0045  bl       Skill3AnimTriggerInfo::.ctor
L0046  str      x20, [x19, #0x80]
L0047  ldr      x0, [x21]
L0048  bl       ext_00004
L0049  mov      x20, x0
L0050  bl       SkillXuliAnimTriggerInfo::.ctor
L0051  str      x20, [x19, #0x88]
L0052  mov      x0, x19
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x21, x20, [sp, #0x20]
L0055  ldp      x23, x22, [sp, #0x10]
L0056  ldr      x24, [sp], #0x40
L0057  b        SkillElemData::.ctor
