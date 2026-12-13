; 99919  SkillElementHandle::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x10]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 99920  SkillElementHandle::Destroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      w8, [x0, #0x14]
L0002  mov      x19, x0
L0003  cmp      w8, #2
L0004  b.eq     L0015
L0005  cmp      w8, #1
L0006  b.ne     L0015
L0007  mov      w8, #2
L0008  str      w8, [x19, #0x14]
L0009  b.ne     L0015
L0010  ldr      x8, [x19]
L0011  mov      x0, x19
L0012  ldr      x9, [x8, #0x208]
L0013  ldr      x1, [x8, #0x210]
L0014  blr      x9
L0015  ldr      x8, [x19]
L0016  mov      x0, x19
L0017  ldp      x2, x1, [x8, #0x1e8]
L0018  ldp      x19, x30, [sp], #0x10
L0019  br       x2

; 99921  SkillElementHandle::Init(playData, damageAttr, damageRate)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00241
L0006  ldrb     w8, [x24, #0xfbb]
L0007  ldr      x23, [x23, #0xf80]
L0008  mov      x19, x3
L0009  mov      x21, x2
L0010  mov      x22, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xf80]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x24, #0xfbb]
L0018  ldr      x0, [x23]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0023
L0021  bl       ext_00016
L0022  ldr      x0, [x23]
L0023  ldr      x8, [x0, #0xb8]
L0024  ldr      w9, [x8]
L0025  add      w10, w9, #1
L0026  str      w10, [x8]
L0027  str      w9, [x20, #0x10]
L0028  cbz      x22, L0044
L0029  ldr      x8, [x22, #0x70]
L0030  ldr      x9, [x20]
L0031  mov      x0, x20
L0032  str      x8, [x20, #0x18]
L0033  ldr      w8, [x22, #0x14]
L0034  stp      x19, x22, [x20, #0x30]
L0035  str      x21, [x20, #0x28]
L0036  str      wzr, [x20, #0x14]
L0037  str      w8, [x20, #0x20]
L0038  ldp      x2, x1, [x9, #0x1d8]
L0039  ldp      x19, x30, [sp, #0x30]
L0040  ldp      x21, x20, [sp, #0x20]
L0041  ldp      x23, x22, [sp, #0x10]
L0042  ldr      x24, [sp], #0x40
L0043  br       x2
L0044  bl       ext_00011

; 99922  SkillElementHandle::Start(playData, eventType)
L0000  ldr      w8, [x0, #0x14]
L0001  cbz      w8, L0003
L0002  ret
L0003  ldr      x8, [x0]
L0004  mov      w9, #1
L0005  str      w9, [x0, #0x14]
L0006  ldp      x4, x3, [x8, #0x1f8]
L0007  br       x4

; 99923  SkillElementHandle::Stop()
L0000  ldr      w8, [x0, #0x14]
L0001  cmp      w8, #2
L0002  b.eq     L0011
L0003  mov      w9, #2
L0004  cmp      w8, #1
L0005  str      w9, [x0, #0x14]
L0006  b.ne     L0011
L0007  ldr      x8, [x0]
L0008  ldr      x2, [x8, #0x208]
L0009  ldr      x1, [x8, #0x210]
L0010  br       x2
L0011  ret

; 99924  SkillElementHandle::TriggerSelfEvent(eventId)
L0000  ret

; 99925  SkillElementHandle::GetStartTriggleParam()
L0000  mov      x0, xzr
L0001  ret

; 99926  SkillElementHandle::GetStopTriggleParam()
L0000  mov      x0, xzr
L0001  ret

; 99927  SkillElementHandle::GetElemData()
L0000  mov      x0, xzr
L0001  ret

; 99928  SkillElementHandle::GetRepeatTrigger()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  cbz      x8, L0008
L0003  ldr      x8, [x8, #0x228]
L0004  cbz      x8, L0008
L0005  ldr      x0, [x8, #0x38]
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  bl       ext_00011

; 99929  SkillElementHandle::CheckElementConfig(errField)
L0000  mov      x0, xzr
L0001  ret

; 99930  SkillElementHandle::OnInit()
L0000  ret

; 99931  SkillElementHandle::OnDestroy()
L0000  ret

; 99932  SkillElementHandle::OnStart(playData, eventType)
L0000  ret

; 99933  SkillElementHandle::OnStop()
L0000  ret

; 99934  SkillElementHandle::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 99935  SkillElementHandle::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00241
L0004  ldrb     w8, [x19, #0xfbc]
L0005  ldr      x20, [x20, #0xf80]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0xf80]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xfbc]
L0012  ldr      x8, [x20]
L0013  mov      w9, #1
L0014  ldr      x8, [x8, #0xb8]
L0015  str      w9, [x8]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
