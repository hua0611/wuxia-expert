; 97723  SkillSubElemBullet::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x68d]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x940]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x68d]
L0012  cbz      x19, L0057
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x940]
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
L0026  ldrb     w8, [x19, #0x10]
L0027  ldr      x0, [x20, #0x18]
L0028  strb     w8, [x20, #0x10]
L0029  cbz      x0, L0057
L0030  ldr      x8, [x0]
L0031  ldr      x1, [x19, #0x18]
L0032  ldp      x9, x2, [x8, #0x178]
L0033  blr      x9
L0034  ldr      w8, [x19, #0x20]
L0035  ldr      x0, [x20, #0x28]
L0036  str      w8, [x20, #0x20]
L0037  cbz      x0, L0057
L0038  ldr      x8, [x0]
L0039  ldr      x1, [x19, #0x28]
L0040  ldp      x9, x2, [x8, #0x178]
L0041  blr      x9
L0042  ldr      x0, [x20, #0x30]
L0043  cbz      x0, L0057
L0044  ldr      x8, [x0]
L0045  ldr      x1, [x19, #0x30]
L0046  ldp      x9, x2, [x8, #0x178]
L0047  blr      x9
L0048  ldr      x8, [x19, #0x38]
L0049  str      x8, [x20, #0x38]
L0050  ldr      x8, [x19, #0x40]
L0051  str      x8, [x20, #0x40]
L0052  ldr      w8, [x19, #0x48]
L0053  str      w8, [x20, #0x48]
L0054  ldp      x19, x30, [sp, #0x10]
L0055  ldp      x21, x20, [sp], #0x20
L0056  ret
L0057  bl       ext_00011

; 97724  SkillSubElemBullet::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x23, ext_00001
L0005  adrp     x22, ext_00001
L0006  adrp     x21, ext_00001
L0007  ldrb     w8, [x20, #0x68e]
L0008  ldr      x23, [x23, #0x678]
L0009  ldr      x22, [x22, #0x948]
L0010  ldr      x21, [x21, #0x950]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x678]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x948]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x950]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0x68e]
L0024  ldr      x0, [x23]
L0025  bl       ext_00004
L0026  mov      x1, xzr
L0027  mov      x20, x0
L0028  bl       ext_00015
L0029  str      x20, [x19, #0x18]
L0030  ldr      x0, [x22]
L0031  bl       ext_00004
L0032  mov      w8, #1
L0033  mov      x1, xzr
L0034  mov      x20, x0
L0035  str      w8, [x0, #0x14]
L0036  bl       ext_00015
L0037  str      x20, [x19, #0x28]
L0038  ldr      x0, [x21]
L0039  bl       ext_00004
L0040  mov      x20, x0
L0041  bl       SkillModifyAddBulletEffect::.ctor
L0042  str      x20, [x19, #0x30]
L0043  mov      x0, x19
L0044  ldp      x19, x30, [sp, #0x20]
L0045  ldp      x21, x20, [sp, #0x10]
L0046  mov      x1, xzr
L0047  ldp      x23, x22, [sp], #0x30
L0048  b        ext_00015
