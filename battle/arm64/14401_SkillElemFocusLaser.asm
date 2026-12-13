; 97627  SkillElemFocusLaser::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x63a]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x828]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x63a]
L0012  mov      x0, x20
L0013  mov      x1, x19
L0014  bl       SkillElemData::Clone
L0015  cbz      x19, L0076
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0x828]
L0018  ldr      x9, [x19]
L0019  ldr      x8, [x8]
L0020  ldrb     w11, [x9, #0x130]
L0021  ldrb     w10, [x8, #0x130]
L0022  cmp      w11, w10
L0023  b.lo     L0076
L0024  ldr      x9, [x9, #0xc8]
L0025  add      x9, x9, x10, lsl #3
L0026  ldur     x9, [x9, #-8]
L0027  cmp      x9, x8
L0028  b.ne     L0076
L0029  ldr      x0, [x20, #0x58]
L0030  cbz      x0, L0076
L0031  ldr      x8, [x0]
L0032  ldr      x1, [x19, #0x58]
L0033  ldp      x9, x2, [x8, #0x178]
L0034  blr      x9
L0035  ldr      x0, [x20, #0x70]
L0036  cbz      x0, L0076
L0037  ldr      x8, [x0]
L0038  ldr      x1, [x19, #0x70]
L0039  ldp      x9, x2, [x8, #0x178]
L0040  blr      x9
L0041  ldr      x0, [x20, #0x78]
L0042  cbz      x0, L0076
L0043  ldr      x8, [x0]
L0044  ldr      x1, [x19, #0x78]
L0045  ldp      x9, x2, [x8, #0x178]
L0046  blr      x9
L0047  ldr      x0, [x20, #0x80]
L0048  cbz      x0, L0076
L0049  ldr      x8, [x0]
L0050  ldr      x1, [x19, #0x80]
L0051  ldp      x9, x2, [x8, #0x178]
L0052  blr      x9
L0053  ldr      x0, [x20, #0x88]
L0054  cbz      x0, L0076
L0055  ldr      x8, [x0]
L0056  ldr      x1, [x19, #0x88]
L0057  ldp      x9, x2, [x8, #0x178]
L0058  blr      x9
L0059  ldr      x0, [x20, #0x90]
L0060  cbz      x0, L0076
L0061  ldr      x8, [x0]
L0062  ldr      x1, [x19, #0x90]
L0063  ldp      x9, x2, [x8, #0x178]
L0064  blr      x9
L0065  ldrb     w8, [x19, #0x60]
L0066  strb     w8, [x20, #0x60]
L0067  ldr      x8, [x19, #0x68]
L0068  str      x8, [x20, #0x68]
L0069  ldrb     w8, [x19, #0x98]
L0070  strb     w8, [x20, #0x98]
L0071  ldur     q0, [x19, #0x9c]
L0072  stur     q0, [x20, #0x9c]
L0073  ldp      x19, x30, [sp, #0x10]
L0074  ldp      x21, x20, [sp], #0x20
L0075  ret
L0076  bl       ext_00011

; 97628  SkillElemFocusLaser::.ctor()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x20, ext_00001
L0006  adrp     x23, ext_00001
L0007  ldrb     w8, [x21, #0x63b]
L0008  ldr      x20, [x20, #0x820]
L0009  ldr      x23, [x23, #0x698]
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x820]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x830]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x7b0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x790]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0x728]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x21, #0x63b]
L0032  adrp     x24, ext_00001
L0033  ldr      x24, [x24, #0x7b0]
L0034  ldr      x0, [x20]
L0035  adrp     x25, ext_00001
L0036  adrp     x22, ext_00001
L0037  adrp     x21, ext_00001
L0038  ldr      x25, [x25, #0x830]
L0039  ldr      x22, [x22, #0x728]
L0040  ldr      x21, [x21, #0x790]
L0041  bl       ext_00004
L0042  mov      x20, x0
L0043  bl       SkillFocusLaserData::.ctor
L0044  str      x20, [x19, #0x58]
L0045  ldr      x0, [x23]
L0046  ldr      w8, [x0, #0xe0]
L0047  cbnz     w8, L0050
L0048  bl       ext_00016
L0049  ldr      x0, [x23]
L0050  ldr      x8, [x0, #0xb8]
L0051  ldr      x8, [x8, #0x30]
L0052  str      x8, [x19, #0x68]
L0053  ldr      x0, [x24]
L0054  bl       ext_00004
L0055  mov      x20, x0
L0056  bl       SkillImpactData::.ctor
L0057  str      x20, [x19, #0x70]
L0058  ldr      x0, [x25]
L0059  bl       ext_00004
L0060  mov      x20, x0
L0061  bl       SkillFocusLaserFireCountData::.ctor
L0062  str      x20, [x19, #0x78]
L0063  ldr      x0, [x24]
L0064  bl       ext_00004
L0065  mov      x20, x0
L0066  bl       SkillImpactData::.ctor
L0067  str      x20, [x19, #0x80]
L0068  ldr      x0, [x22]
L0069  bl       ext_00004
L0070  mov      x20, x0
L0071  bl       SkillShootTestParam::.ctor
L0072  str      x20, [x19, #0x88]
L0073  ldr      x0, [x21]
L0074  bl       ext_00004
L0075  mov      x20, x0
L0076  bl       SkillShootPointFireCount::.ctor
L0077  str      x20, [x19, #0x90]
L0078  mov      x0, x19
L0079  ldp      x19, x30, [sp, #0x30]
L0080  ldp      x21, x20, [sp, #0x20]
L0081  ldp      x23, x22, [sp, #0x10]
L0082  ldp      x25, x24, [sp], #0x40
L0083  b        SkillElemData::.ctor
