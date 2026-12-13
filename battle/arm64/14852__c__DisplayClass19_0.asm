; 100162  <>c__DisplayClass19_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 100163  <>c__DisplayClass19_0::<OnHitRandomHitEvent>b__0()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0025
L0003  ldr      x9, [x8, #0x10]
L0004  cbz      x9, L0025
L0005  mov      x19, x0
L0006  ldr      x0, [x9, #0x58]
L0007  cbz      x0, L0025
L0008  add      x1, x8, #0x78
L0009  mov      x2, xzr
L0010  bl       FTimerMgr::DestroyTimer
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0025
L0013  ldr      x9, [x8, #0x228]
L0014  cbz      x9, L0025
L0015  ldr      x8, [x19, #0x10]
L0016  cbz      x8, L0025
L0017  ldr      x0, [x9, #0x38]
L0018  cbz      x0, L0025
L0019  ldr      w3, [x19, #0x28]
L0020  ldr      x2, [x19, #0x20]
L0021  ldr      w1, [x8, #0x28]
L0022  mov      x4, xzr
L0023  ldp      x19, x30, [sp], #0x10
L0024  b        SkillRepeatMgr::TriggerShootEvent
L0025  bl       ext_00011
