; 100119  <>c__DisplayClass13_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 100120  <>c__DisplayClass13_0::<TriggerChooseTarget>b__0()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0007
L0003  ldr      w1, [x0, #0x18]
L0004  mov      x0, x8
L0005  ldr      x30, [sp], #0x10
L0006  b        SkillRepeatChooseTargetHandle::UpdateTriggerTimer
L0007  bl       ext_00011
