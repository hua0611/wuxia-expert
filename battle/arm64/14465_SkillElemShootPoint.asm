; 97681  SkillElemShootPoint::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x66c]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x8f0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x66c]
L0012  mov      x0, x20
L0013  mov      x1, x19
L0014  bl       SkillElemData::Clone
L0015  cbz      x19, L0088
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0x8f0]
L0018  ldr      x9, [x19]
L0019  ldr      x8, [x8]
L0020  ldrb     w11, [x9, #0x130]
L0021  ldrb     w10, [x8, #0x130]
L0022  cmp      w11, w10
L0023  b.lo     L0088
L0024  ldr      x9, [x9, #0xc8]
L0025  add      x9, x9, x10, lsl #3
L0026  ldur     x9, [x9, #-8]
L0027  cmp      x9, x8
L0028  b.ne     L0088
L0029  ldr      w8, [x19, #0x58]
L0030  ldr      x0, [x20, #0x60]
L0031  str      w8, [x20, #0x58]
L0032  cbz      x0, L0088
L0033  ldr      x8, [x0]
L0034  ldr      x1, [x19, #0x60]
L0035  ldp      x9, x2, [x8, #0x178]
L0036  blr      x9
L0037  ldr      x0, [x20, #0x68]
L0038  cbz      x0, L0088
L0039  ldr      x8, [x0]
L0040  ldr      x1, [x19, #0x68]
L0041  ldp      x9, x2, [x8, #0x178]
L0042  blr      x9
L0043  ldr      x0, [x20, #0x70]
L0044  cbz      x0, L0088
L0045  ldr      x8, [x0]
L0046  ldr      x1, [x19, #0x70]
L0047  ldp      x9, x2, [x8, #0x178]
L0048  blr      x9
L0049  ldr      x0, [x20, #0x78]
L0050  cbz      x0, L0088
L0051  ldr      x8, [x0]
L0052  ldr      x1, [x19, #0x78]
L0053  ldp      x9, x2, [x8, #0x178]
L0054  blr      x9
L0055  ldr      x0, [x20, #0x80]
L0056  cbz      x0, L0088
L0057  ldr      x8, [x0]
L0058  ldr      x1, [x19, #0x80]
L0059  ldp      x9, x2, [x8, #0x178]
L0060  blr      x9
L0061  ldr      x0, [x20, #0xc0]
L0062  cbz      x0, L0088
L0063  ldr      x8, [x0]
L0064  ldr      x1, [x19, #0xc0]
L0065  ldp      x9, x2, [x8, #0x178]
L0066  blr      x9
L0067  ldrb     w8, [x19, #0x88]
L0068  strb     w8, [x20, #0x88]
L0069  ldr      w8, [x19, #0x8c]
L0070  str      w8, [x20, #0x8c]
L0071  ldr      x8, [x19, #0x90]
L0072  str      x8, [x20, #0x90]
L0073  ldr      x8, [x19, #0x98]
L0074  str      x8, [x20, #0x98]
L0075  ldr      x8, [x19, #0xa0]
L0076  str      x8, [x20, #0xa0]
L0077  ldr      x8, [x19, #0xb8]
L0078  ldur     q0, [x19, #0xa8]
L0079  str      x8, [x20, #0xb8]
L0080  stur     q0, [x20, #0xa8]
L0081  ldr      w8, [x19, #0x5c]
L0082  str      w8, [x20, #0x5c]
L0083  ldr      w8, [x19, #0xc8]
L0084  str      w8, [x20, #0xc8]
L0085  ldp      x19, x30, [sp, #0x10]
L0086  ldp      x21, x20, [sp], #0x20
L0087  ret
L0088  bl       ext_00011

; 97682  SkillElemShootPoint::.ctor()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00000
L0006  adrp     x20, ext_00001
L0007  adrp     x26, ext_00001
L0008  adrp     x25, ext_00001
L0009  adrp     x24, ext_00001
L0010  adrp     x22, ext_00001
L0011  adrp     x21, ext_00001
L0012  ldr      x20, [x20, #0x8e0]
L0013  ldrb     w8, [x23, #0x66d]
L0014  ldr      x26, [x26, #0x8e8]
L0015  ldr      x25, [x25, #0x728]
L0016  ldr      x24, [x24, #0x790]
L0017  ldr      x22, [x22, #0x7e0]
L0018  ldr      x21, [x21, #0x698]
L0019  mov      x19, x0
L0020  tbnz     w8, #0, L0047
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x698]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x7e0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0x7b0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0x790]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0x8e8]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0x8e0]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00001
L0040  ldr      x0, [x0, #0x728]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00001
L0043  ldr      x0, [x0, #0x688]
L0044  bl       ext_00002
L0045  mov      w8, #1
L0046  strb     w8, [x23, #0x66d]
L0047  ldr      x0, [x20]
L0048  adrp     x23, ext_00001
L0049  ldr      x23, [x23, #0x688]
L0050  bl       ext_00004
L0051  mov      x20, x0
L0052  bl       SkillShootPointPosition::.ctor
L0053  str      x20, [x19, #0x60]
L0054  ldr      x0, [x26]
L0055  bl       ext_00004
L0056  mov      x20, x0
L0057  bl       SkillShootPointLife::.ctor
L0058  str      x20, [x19, #0x68]
L0059  ldr      x0, [x25]
L0060  bl       ext_00004
L0061  mov      x20, x0
L0062  bl       SkillShootTestParam::.ctor
L0063  str      x20, [x19, #0x70]
L0064  ldr      x0, [x24]
L0065  bl       ext_00004
L0066  mov      x20, x0
L0067  bl       SkillShootPointFireCount::.ctor
L0068  str      x20, [x19, #0x78]
L0069  ldr      x0, [x22]
L0070  bl       ext_00004
L0071  mov      x20, x0
L0072  bl       SkillEffectInfo::.ctor
L0073  str      x20, [x19, #0x80]
L0074  ldr      x0, [x21]
L0075  ldr      w8, [x0, #0xe0]
L0076  cbnz     w8, L0079
L0077  bl       ext_00016
L0078  ldr      x0, [x21]
L0079  ldr      x8, [x0, #0xb8]
L0080  adrp     x20, ext_00001
L0081  ldr      x8, [x8, #0x18]
L0082  str      x8, [x19, #0x98]
L0083  ldr      x8, [x0, #0xb8]
L0084  ldr      x8, [x8, #0x18]
L0085  str      x8, [x19, #0xa0]
L0086  ldr      x0, [x23]
L0087  ldr      w8, [x0, #0xe0]
L0088  ldr      x20, [x20, #0x7b0]
L0089  cbnz     w8, L0092
L0090  bl       ext_00016
L0091  ldr      x0, [x23]
L0092  ldr      x8, [x0, #0xb8]
L0093  ldr      x9, [x8, #0x48]
L0094  ldur     q0, [x8, #0x38]
L0095  str      x9, [x19, #0xb8]
L0096  stur     q0, [x19, #0xa8]
L0097  ldr      x0, [x20]
L0098  bl       ext_00004
L0099  mov      x20, x0
L0100  bl       SkillImpactData::.ctor
L0101  str      x20, [x19, #0xc0]
L0102  mov      x0, x19
L0103  ldp      x19, x30, [sp, #0x40]
L0104  ldp      x21, x20, [sp, #0x30]
L0105  ldp      x23, x22, [sp, #0x20]
L0106  ldp      x25, x24, [sp, #0x10]
L0107  ldr      x26, [sp], #0x50
L0108  b        SkillElemData::.ctor
