; 100121  SkillRepeatClearHandle::.ctor(elemData)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x23, ext_00241
L0005  adrp     x22, ext_00332
L0006  ldrb     w8, [x21, #0x17]
L0007  ldr      x23, [x23, #0xf50]
L0008  ldr      x22, [x22, #0x220]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0xf50]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x220]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0x17]
L0020  ldr      x0, [x23]
L0021  bl       ext_00004
L0022  mov      x1, xzr
L0023  mov      x21, x0
L0024  bl       ext_00015
L0025  str      x21, [x20, #0x68]
L0026  ldr      x2, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldp      x23, x22, [sp], #0x30
L0032  b        ext_00335

; 100122  SkillRepeatClearHandle::OnInit()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0x18]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00332
L0007  ldr      x0, [x0, #0x228]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x18]
L0011  ldr      x8, [x19, #0x68]
L0012  cbz      x8, L0019
L0013  ldr      x9, [x19, #0x10]
L0014  ldr      x10, [x19, #0x60]
L0015  stp      x9, x10, [x8, #0x10]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011

; 100123  SkillRepeatClearHandle::OnHitScene(caster, triggerData, skillGid)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x68]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        SkillClearComm::Trigger
L0005  bl       ext_00011

; 100124  SkillRepeatClearHandle::OnShootTarget(caster, shootData, skillGid)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x68]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        SkillClearComm::Trigger
L0005  bl       ext_00011

; 100125  SkillRepeatClearHandle::OnTranslateFinish(caster, transId, skillGid)
L0000  ldr      x8, [x0]
L0001  mov      w2, w3
L0002  ldr      x4, [x8, #0x258]
L0003  ldr      x3, [x8, #0x260]
L0004  br       x4

; 100126  SkillRepeatClearHandle::OnSelfTrigger(caster, skillGid)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x68]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        SkillClearComm::Trigger
L0005  bl       ext_00011
