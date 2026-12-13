; 99996  SkillOrderTriggerData::GetIndex(actorEntity, triggerDataArr)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xfdf]
L0005  mov      x20, x2
L0006  mov      x19, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x10]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x18]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0xfdf]
L0020  str      xzr, [sp, #8]
L0021  cbz      x19, L0075
L0022  ldr      x22, [x21, #0x10]
L0023  mov      x0, x19
L0024  mov      x1, xzr
L0025  bl       ActorEntity::get_ActorID
L0026  cbz      x22, L0075
L0027  adrp     x8, ext_00332
L0028  ldr      x8, [x8, #0x10]
L0029  mov      w1, w0
L0030  add      x2, sp, #8
L0031  mov      x0, x22
L0032  ldr      x3, [x8]
L0033  bl       ext_00032
L0034  ldrb     w8, [x19, #0xea]
L0035  tbz      w0, #0, L0041
L0036  ldr      x0, [sp, #8]
L0037  cbz      x0, L0075
L0038  cbz      w8, L0070
L0039  ldr      w0, [x0, #0x10]
L0040  b        L0071
L0041  cbz      w8, L0044
L0042  mov      w0, wzr
L0043  b        L0071
L0044  adrp     x8, ext_00332
L0045  ldr      x8, [x8, #0x18]
L0046  ldr      x0, [x8]
L0047  bl       ext_00004
L0048  mov      x1, xzr
L0049  mov      x22, x0
L0050  bl       ext_00015
L0051  cbz      x22, L0075
L0052  str      wzr, [x22, #0x10]
L0053  cbz      x20, L0075
L0054  ldr      x8, [x20, #0x18]
L0055  str      x20, [x22, #0x18]
L0056  mov      x0, x19
L0057  mov      x1, xzr
L0058  str      w8, [x22, #0x14]
L0059  ldr      x20, [x21, #0x10]
L0060  bl       ActorEntity::get_ActorID
L0061  cbz      x20, L0075
L0062  adrp     x8, ext_00332
L0063  ldr      x8, [x8, #8]
L0064  mov      w1, w0
L0065  mov      x0, x20
L0066  mov      x2, x22
L0067  ldr      x3, [x8]
L0068  bl       ext_00033
L0069  mov      x0, x22
L0070  bl       SkillOrderTriggerInfo::GetNext
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldp      x21, x20, [sp, #0x10]
L0073  ldr      x22, [sp], #0x30
L0074  ret
L0075  bl       ext_00011

; 99997  SkillOrderTriggerData::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00332
L0005  adrp     x20, ext_00332
L0006  ldrb     w8, [x21, #0xfe0]
L0007  ldr      x22, [x22, #0x78]
L0008  ldr      x20, [x20, #0x80]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x80]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x78]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xfe0]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00027
L0024  str      x20, [x19, #0x10]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ext_00015
