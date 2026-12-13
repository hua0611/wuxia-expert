; 99989  SkillRuleEventHandle::.ctor(elemData)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x23, ext_00332
L0005  adrp     x22, ext_00332
L0006  ldrb     w8, [x21, #0xfdd]
L0007  ldr      x23, [x23, #0x60]
L0008  ldr      x22, [x22, #0x68]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x60]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x68]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xfdd]
L0020  ldr      x0, [x23]
L0021  bl       ext_00004
L0022  mov      x21, x0
L0023  bl       SkillRuleEventHandleComm::.ctor
L0024  str      x21, [x20, #0x48]
L0025  ldr      x2, [x22]
L0026  mov      x0, x20
L0027  mov      x1, x19
L0028  ldp      x19, x30, [sp, #0x20]
L0029  ldp      x21, x20, [sp, #0x10]
L0030  ldp      x23, x22, [sp], #0x30
L0031  b        ext_00022

; 99990  SkillRuleEventHandle::OnInit()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x9, [x0, #0x18]
L0002  cbz      x9, L0010
L0003  ldr      x8, [x0, #0x48]
L0004  cbz      x8, L0010
L0005  ldr      w2, [x0, #0x20]
L0006  ldr      x1, [x9, #0x10]
L0007  mov      x0, x8
L0008  ldr      x30, [sp], #0x10
L0009  b        SkillRuleEventHandleComm::Init
L0010  bl       ext_00011

; 99991  SkillRuleEventHandle::OnStart(playData, eventType)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xfde]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00332
L0008  ldr      x0, [x0, #0x70]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xfde]
L0012  ldr      x0, [x20, #0x48]
L0013  cbz      x0, L0020
L0014  ldr      x3, [x20, #0x40]
L0015  ldr      x1, [x20, #0x18]
L0016  mov      x2, x19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldp      x21, x20, [sp], #0x20
L0019  b        SkillRuleEventHandleComm::TriggerStartEvent
L0020  bl       ext_00011

; 99992  SkillRuleEventHandle::OnStop()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x48]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        SkillRuleEventHandleComm::StopTimer
L0005  bl       ext_00011

; 99993  SkillRuleEventHandle::OnDestroy()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x48]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        SkillRuleEventHandleComm::StopTimer
L0005  bl       ext_00011
