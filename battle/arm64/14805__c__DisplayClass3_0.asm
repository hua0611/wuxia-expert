; 99874  <>c__DisplayClass3_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 99875  <>c__DisplayClass3_0::<AddBuff>b__0()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x10]
L0003  cbz      x0, L0016
L0004  mov      x1, xzr
L0005  bl       SkillElementHandle::get_Context
L0006  cbz      x0, L0016
L0007  ldr      x8, [x19, #0x10]
L0008  cbz      x8, L0016
L0009  ldr      x9, [x0, #0x60]
L0010  cbz      x9, L0016
L0011  ldp      x1, x2, [x19, #0x18]
L0012  ldp      w3, w5, [x19, #0x28]
L0013  ldr      w4, [x8, #0x20]
L0014  ldp      x19, x30, [sp], #0x10
L0015  b        SkillDamageHelper::AddBuff
L0016  bl       ext_00011
