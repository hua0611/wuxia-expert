; 97600  SkillElemChooseTargetEvent::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x622]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x7c8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x622]
L0012  mov      x0, x20
L0013  mov      x1, x19
L0014  bl       SkillElemData::Clone
L0015  cbz      x19, L0054
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0x7c8]
L0018  ldr      x9, [x19]
L0019  ldr      x8, [x8]
L0020  ldrb     w11, [x9, #0x130]
L0021  ldrb     w10, [x8, #0x130]
L0022  cmp      w11, w10
L0023  b.lo     L0054
L0024  ldr      x9, [x9, #0xc8]
L0025  add      x9, x9, x10, lsl #3
L0026  ldur     x9, [x9, #-8]
L0027  cmp      x9, x8
L0028  b.ne     L0054
L0029  ldr      w8, [x19, #0x58]
L0030  ldr      x0, [x20, #0x60]
L0031  str      w8, [x20, #0x58]
L0032  cbz      x0, L0054
L0033  ldr      x8, [x0]
L0034  ldr      x1, [x19, #0x60]
L0035  ldp      x9, x2, [x8, #0x178]
L0036  blr      x9
L0037  ldr      w8, [x19, #0x68]
L0038  ldr      x0, [x20, #0x70]
L0039  str      w8, [x20, #0x68]
L0040  ldrb     w8, [x19, #0x6c]
L0041  strb     w8, [x20, #0x6c]
L0042  cbz      x0, L0054
L0043  ldr      x8, [x0]
L0044  ldr      x1, [x19, #0x70]
L0045  ldp      x9, x2, [x8, #0x178]
L0046  blr      x9
L0047  ldrb     w8, [x19, #0x78]
L0048  strb     w8, [x20, #0x78]
L0049  ldr      x8, [x19, #0x80]
L0050  str      x8, [x20, #0x80]
L0051  ldp      x19, x30, [sp, #0x10]
L0052  ldp      x21, x20, [sp], #0x20
L0053  ret
L0054  bl       ext_00011

; 97601  SkillElemChooseTargetEvent::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x23, ext_00001
L0005  adrp     x22, ext_00001
L0006  adrp     x21, ext_00001
L0007  ldrb     w8, [x20, #0x623]
L0008  ldr      x23, [x23, #0x728]
L0009  ldr      x22, [x22, #0x7d0]
L0010  ldr      x21, [x21, #0x698]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x7d0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x728]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0x623]
L0024  ldr      x0, [x23]
L0025  bl       ext_00004
L0026  mov      x20, x0
L0027  bl       SkillShootTestParam::.ctor
L0028  str      x20, [x19, #0x60]
L0029  ldr      x0, [x22]
L0030  bl       ext_00004
L0031  mov      x20, x0
L0032  bl       SkillRuleEventTriggerHitScene::.ctor
L0033  str      x20, [x19, #0x70]
L0034  ldr      x0, [x21]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0039
L0037  bl       ext_00016
L0038  ldr      x0, [x21]
L0039  ldr      x8, [x0, #0xb8]
L0040  mov      x0, x19
L0041  ldr      x8, [x8, #0x50]
L0042  str      x8, [x19, #0x80]
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldp      x23, x22, [sp], #0x30
L0046  b        SkillElemData::.ctor
