; 100160  <>c__DisplayClass16_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 100161  <>c__DisplayClass16_0::<OnSelfTrigger>b__0()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0x35]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00332
L0007  ldr      x0, [x0, #0x288]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x35]
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0030
L0013  ldr      x9, [x8, #0x10]
L0014  cbz      x9, L0030
L0015  ldr      x0, [x9, #0x58]
L0016  cbz      x0, L0030
L0017  add      x1, x8, #0x70
L0018  mov      x2, xzr
L0019  bl       FTimerMgr::DestroyTimer
L0020  ldr      x8, [x19, #0x10]
L0021  cbz      x8, L0030
L0022  ldr      x0, [x8, #0x68]
L0023  cbz      x0, L0030
L0024  ldr      x3, [x8, #0x60]
L0025  ldr      x1, [x19, #0x18]
L0026  ldp      x19, x30, [sp, #0x10]
L0027  mov      x2, xzr
L0028  ldr      x20, [sp], #0x20
L0029  b        SkillRuleEventHandleComm::Trigger
L0030  bl       ext_00011
