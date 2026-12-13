; 97657  SkillElemRuleEvent::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x655]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x8b0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x655]
L0012  mov      x0, x20
L0013  mov      x1, x19
L0014  bl       SkillElemData::Clone
L0015  cbz      x19, L0066
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0x8b0]
L0018  ldr      x9, [x19]
L0019  ldr      x8, [x8]
L0020  ldrb     w11, [x9, #0x130]
L0021  ldrb     w10, [x8, #0x130]
L0022  cmp      w11, w10
L0023  b.lo     L0066
L0024  ldr      x9, [x9, #0xc8]
L0025  add      x9, x9, x10, lsl #3
L0026  ldur     x9, [x9, #-8]
L0027  cmp      x9, x8
L0028  b.ne     L0066
L0029  ldr      w8, [x19, #0x60]
L0030  ldr      x0, [x20, #0x58]
L0031  str      w8, [x20, #0x60]
L0032  cbz      x0, L0066
L0033  ldr      x8, [x0]
L0034  ldr      x1, [x19, #0x58]
L0035  ldp      x9, x2, [x8, #0x178]
L0036  blr      x9
L0037  ldr      x0, [x20, #0x68]
L0038  cbz      x0, L0066
L0039  ldr      x8, [x0]
L0040  ldr      x1, [x19, #0x68]
L0041  ldp      x9, x2, [x8, #0x178]
L0042  blr      x9
L0043  ldr      x0, [x20, #0x70]
L0044  cbz      x0, L0066
L0045  ldr      x8, [x0]
L0046  ldr      x1, [x19, #0x70]
L0047  ldp      x9, x2, [x8, #0x178]
L0048  blr      x9
L0049  ldr      x0, [x20, #0x80]
L0050  cbz      x0, L0066
L0051  ldr      x8, [x0]
L0052  ldr      x1, [x19, #0x80]
L0053  ldp      x9, x2, [x8, #0x178]
L0054  blr      x9
L0055  ldr      x0, [x20, #0x88]
L0056  cbz      x0, L0066
L0057  ldr      x8, [x0]
L0058  ldr      x1, [x19, #0x88]
L0059  ldp      x9, x2, [x8, #0x178]
L0060  blr      x9
L0061  ldr      x8, [x19, #0x78]
L0062  str      x8, [x20, #0x78]
L0063  ldp      x19, x30, [sp, #0x10]
L0064  ldp      x21, x20, [sp], #0x20
L0065  ret
L0066  bl       ext_00011

; 97658  SkillElemRuleEvent::.ctor()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x20, ext_00001
L0006  adrp     x23, ext_00001
L0007  adrp     x22, ext_00001
L0008  ldrb     w8, [x21, #0x656]
L0009  ldr      x20, [x20, #0x890]
L0010  ldr      x23, [x23, #0x878]
L0011  ldr      x22, [x22, #0x698]
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0034
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x878]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x888]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x898]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0x7d0]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0x890]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x21, #0x656]
L0034  ldr      x0, [x20]
L0035  adrp     x25, ext_00001
L0036  adrp     x24, ext_00001
L0037  adrp     x21, ext_00001
L0038  ldr      x25, [x25, #0x888]
L0039  ldr      x24, [x24, #0x898]
L0040  ldr      x21, [x21, #0x7d0]
L0041  bl       ext_00004
L0042  mov      x1, xzr
L0043  mov      x20, x0
L0044  bl       ext_00015
L0045  str      x20, [x19, #0x68]
L0046  ldr      x0, [x23]
L0047  bl       ext_00004
L0048  mov      x20, x0
L0049  bl       SkillRuleEventHitRandomTriggerHit::.ctor
L0050  str      x20, [x19, #0x70]
L0051  ldr      x0, [x22]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  mov      w0, wzr
L0056  mov      x1, xzr
L0057  bl       FP::op_Implicit
L0058  str      x0, [x19, #0x78]
L0059  ldr      x0, [x25]
L0060  bl       ext_00004
L0061  mov      x20, x0
L0062  bl       SkillRuleEventSelectRandomEnemy::.ctor
L0063  str      x20, [x19, #0x80]
L0064  ldr      x0, [x24]
L0065  bl       ext_00004
L0066  mov      x20, x0
L0067  bl       SkillRuleEventSelfTrigger::.ctor
L0068  str      x20, [x19, #0x88]
L0069  ldr      x0, [x21]
L0070  bl       ext_00004
L0071  mov      x20, x0
L0072  bl       SkillRuleEventTriggerHitScene::.ctor
L0073  str      x20, [x19, #0x90]
L0074  mov      x0, x19
L0075  ldp      x19, x30, [sp, #0x30]
L0076  ldp      x21, x20, [sp, #0x20]
L0077  ldp      x23, x22, [sp, #0x10]
L0078  ldp      x25, x24, [sp], #0x40
L0079  b        SkillElemData::.ctor
