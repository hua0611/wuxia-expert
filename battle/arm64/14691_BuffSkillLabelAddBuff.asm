; 98941  BuffSkillLabelAddBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd6e]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x78]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xd6e]
L0015  str      xzr, [sp, #8]
L0016  ldr      x8, [x19, #0x18]
L0017  cbz      x8, L0070
L0018  ldr      x20, [x8, #0x18]
L0019  cbz      x20, L0070
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0x698]
L0022  ldr      x0, [x8]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  ldr      w8, [x20, #0x18]
L0027  cbz      w8, L0071
L0028  add      x0, x20, #0x20
L0029  mov      x1, xzr
L0030  bl       FP::AsInt
L0031  ldr      x8, [x19, #0x18]
L0032  cbz      x8, L0070
L0033  ldr      x8, [x8, #0x18]
L0034  cbz      x8, L0070
L0035  ldr      w9, [x8, #0x18]
L0036  cmp      w9, #1
L0037  b.ls     L0071
L0038  ldr      x10, [x8, #0x28]
L0039  cmp      w9, #2
L0040  str      x10, [sp, #8]
L0041  b.eq     L0071
L0042  adrp     x21, ext_00241
L0043  ldr      x21, [x21, #0x78]
L0044  mov      w20, w0
L0045  add      x0, x8, #0x30
L0046  mov      x1, xzr
L0047  bl       FP::AsInt
L0048  ldr      x8, [x21]
L0049  mov      w22, w0
L0050  mov      x0, x8
L0051  bl       ext_00004
L0052  mov      x1, xzr
L0053  mov      x21, x0
L0054  bl       GongFaTagAddBuffData::.ctor
L0055  add      x0, sp, #8
L0056  mov      x1, xzr
L0057  bl       FP::AsInt
L0058  cbz      x21, L0070
L0059  stp      w0, w22, [x21, #0x10]
L0060  ldr      x0, [x19, #0x20]
L0061  cbz      x0, L0070
L0062  mov      w1, w20
L0063  mov      x2, x21
L0064  mov      x3, xzr
L0065  bl       ActorEntity::AddTagBuff
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  ldr      x22, [sp], #0x30
L0069  ret
L0070  bl       ext_00011
L0071  bl       ext_00012

; 98942  BuffSkillLabelAddBuff::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
