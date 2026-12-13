; 100065  SkillRepeatAnimationHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00332
L0005  ldrb     w8, [x21, #0xff7]
L0006  ldr      x22, [x22, #0x128]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x128]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xff7]
L0015  ldr      x2, [x22]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x20]
L0019  ldp      x21, x20, [sp, #0x10]
L0020  ldr      x22, [sp], #0x30
L0021  b        ext_00335

; 100066  SkillRepeatAnimationHandle::OnTranslateFinish(caster, transId, skillGid)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xff8]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x130]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xff8]
L0015  ldr      x8, [x20, #0x60]
L0016  cbz      x8, L0054
L0017  ldr      w9, [x8, #0x58]
L0018  cbnz     w9, L0036
L0019  ldr      x8, [x8, #0x68]
L0020  cbz      x8, L0054
L0021  adrp     x9, ext_00001
L0022  ldr      x9, [x9, #0x698]
L0023  ldr      x21, [x8, #0x10]
L0024  ldr      x0, [x9]
L0025  ldr      w9, [x0, #0xe0]
L0026  cbnz     w9, L0028
L0027  bl       ext_00016
L0028  mov      w0, wzr
L0029  mov      x1, xzr
L0030  bl       FP::op_Implicit
L0031  mov      x1, x0
L0032  mov      x0, x21
L0033  mov      x2, xzr
L0034  bl       FP::op_LessThanOrEqual
L0035  tbz      w0, #0, L0039
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldp      x21, x20, [sp], #0x20
L0038  ret
L0039  ldr      x8, [x20, #0x60]
L0040  cbz      x8, L0054
L0041  ldrb     w9, [x8, #0x5c]
L0042  cbz      w9, L0045
L0043  mov      w1, #0x64
L0044  b        L0046
L0045  ldr      w1, [x8, #0x60]
L0046  str      w1, [x20, #0x68]
L0047  cbz      x19, L0054
L0048  ldr      x0, [x19, #0x198]
L0049  cbz      x0, L0054
L0050  ldp      x19, x30, [sp, #0x10]
L0051  mov      x2, xzr
L0052  ldp      x21, x20, [sp], #0x20
L0053  b        ActorVisualRuntime::set_SkillAnimIndex
L0054  bl       ext_00011

; 100067  SkillRepeatAnimationHandle::OnSelfTrigger(caster, skillGid)
L0000  cbz      x1, L0008
L0001  mov      x0, x1
L0002  mov      w1, #0x71
L0003  mov      w3, #1
L0004  mov      x2, xzr
L0005  mov      w4, wzr
L0006  mov      x5, xzr
L0007  b        Entity::SendVisualEvent
L0008  str      x30, [sp, #-0x10]!
L0009  bl       ext_00011
