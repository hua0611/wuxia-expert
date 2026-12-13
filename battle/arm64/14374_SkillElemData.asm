; 97607  SkillElemData::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x627]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x6e0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x627]
L0012  cbz      x19, L0069
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x6e0]
L0015  ldr      x9, [x19]
L0016  ldr      x8, [x8]
L0017  ldrb     w11, [x9, #0x130]
L0018  ldrb     w10, [x8, #0x130]
L0019  cmp      w11, w10
L0020  b.lo     L0069
L0021  ldr      x9, [x9, #0xc8]
L0022  add      x9, x9, x10, lsl #3
L0023  ldur     x9, [x9, #-8]
L0024  cmp      x9, x8
L0025  b.ne     L0069
L0026  ldrb     w8, [x19, #0x10]
L0027  ldr      x0, [x20, #0x18]
L0028  strb     w8, [x20, #0x10]
L0029  cbz      x0, L0069
L0030  ldr      x8, [x0]
L0031  ldr      x1, [x19, #0x18]
L0032  ldp      x9, x2, [x8, #0x178]
L0033  blr      x9
L0034  ldr      w8, [x19, #0x20]
L0035  ldr      x0, [x20, #0x30]
L0036  str      w8, [x20, #0x20]
L0037  ldrb     w8, [x19, #0x24]
L0038  strb     w8, [x20, #0x24]
L0039  ldr      w8, [x19, #0x28]
L0040  str      w8, [x20, #0x28]
L0041  cbz      x0, L0069
L0042  ldr      x8, [x0]
L0043  ldr      x1, [x19, #0x30]
L0044  ldp      x9, x2, [x8, #0x178]
L0045  blr      x9
L0046  ldr      x0, [x20, #0x38]
L0047  cbz      x0, L0069
L0048  ldr      x8, [x0]
L0049  ldr      x1, [x19, #0x38]
L0050  ldp      x9, x2, [x8, #0x178]
L0051  blr      x9
L0052  ldr      x0, [x20, #0x40]
L0053  cbz      x0, L0069
L0054  ldr      x8, [x0]
L0055  ldr      x1, [x19, #0x40]
L0056  ldp      x9, x2, [x8, #0x178]
L0057  blr      x9
L0058  ldr      x0, [x20, #0x48]
L0059  cbz      x0, L0069
L0060  ldr      x8, [x0]
L0061  ldr      x1, [x19, #0x48]
L0062  ldp      x9, x2, [x8, #0x178]
L0063  blr      x9
L0064  ldr      x8, [x19, #0x50]
L0065  str      x8, [x20, #0x50]
L0066  ldp      x19, x30, [sp, #0x10]
L0067  ldp      x21, x20, [sp], #0x20
L0068  ret
L0069  bl       ext_00011

; 97608  SkillElemData::.ctor()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x25, ext_00001
L0006  adrp     x24, ext_00001
L0007  adrp     x23, ext_00001
L0008  adrp     x22, ext_00001
L0009  adrp     x21, ext_00018
L0010  ldrb     w8, [x20, #0x628]
L0011  ldr      x25, [x25, #0x678]
L0012  ldr      x24, [x24, #0x6e8]
L0013  ldr      x23, [x23, #0x6f0]
L0014  ldr      x22, [x22, #0x6f8]
L0015  ldr      x21, [x21, #0xc70]
L0016  mov      x19, x0
L0017  tbnz     w8, #0, L0035
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x678]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x6f8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x6e8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0x6f0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00018
L0031  ldr      x0, [x0, #0xc70]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0x628]
L0035  ldr      x0, [x25]
L0036  bl       ext_00004
L0037  mov      x1, xzr
L0038  mov      x20, x0
L0039  bl       ext_00015
L0040  mov      w8, #-1
L0041  str      x20, [x19, #0x18]
L0042  str      w8, [x19, #0x20]
L0043  ldr      x0, [x24]
L0044  bl       ext_00004
L0045  mov      x20, x0
L0046  bl       SkillTriggerExtraData::.ctor
L0047  str      x20, [x19, #0x30]
L0048  ldr      x0, [x23]
L0049  bl       ext_00004
L0050  mov      x1, xzr
L0051  mov      x20, x0
L0052  bl       ext_00015
L0053  str      x20, [x19, #0x38]
L0054  ldr      x0, [x23]
L0055  bl       ext_00004
L0056  mov      x1, xzr
L0057  mov      x20, x0
L0058  bl       ext_00015
L0059  str      x20, [x19, #0x40]
L0060  ldr      x0, [x22]
L0061  bl       ext_00004
L0062  mov      x20, x0
L0063  bl       SkillRepeatTriggleParam::.ctor
L0064  ldr      x8, [x21]
L0065  mov      x0, x19
L0066  mov      x1, xzr
L0067  stp      x20, x8, [x19, #0x48]
L0068  ldp      x19, x30, [sp, #0x30]
L0069  ldp      x21, x20, [sp, #0x20]
L0070  ldp      x23, x22, [sp, #0x10]
L0071  ldp      x25, x24, [sp], #0x40
L0072  b        ext_00015
