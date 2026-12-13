; 98368  AISettingPropertyTask::OnInit()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x7a8]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x7a8]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0039
L0013  ldr      x20, [x8, #0x20]
L0014  cbz      x20, L0039
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0040
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  str      w0, [x19, #0x40]
L0028  cbz      x8, L0039
L0029  ldr      x8, [x8, #0x20]
L0030  cbz      x8, L0039
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0040
L0034  ldr      x8, [x8, #0x28]
L0035  str      x8, [x19, #0x48]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldr      x20, [sp], #0x20
L0038  ret
L0039  bl       ext_00011
L0040  bl       ext_00012

; 98369  AISettingPropertyTask::OnEnter()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x7a9]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x248]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x7a9]
L0011  ldr      x0, [x19, #0x20]
L0012  cbz      x0, L0031
L0013  adrp     x8, ext_00137
L0014  ldr      x8, [x8, #0x248]
L0015  ldr      x1, [x8]
L0016  bl       ext_00051
L0017  cbz      x0, L0021
L0018  ldr      w1, [x19, #0x40]
L0019  ldr      x2, [x19, #0x48]
L0020  bl       AICmpt::SetProperty
L0021  ldr      x8, [x19]
L0022  str      wzr, [x19, #0x3c]
L0023  mov      x0, x19
L0024  ldp      x9, x1, [x8, #0x1d8]
L0025  blr      x9
L0026  ldr      x0, [x19, #0x20]
L0027  ldp      x19, x30, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x20, [sp], #0x20
L0030  b        ActorEntityEventHelper::SendActorAITaskExit
L0031  bl       ext_00011

; 98370  AISettingPropertyTask::.ctor()
L0000  b        AIBaseTask::.ctor
