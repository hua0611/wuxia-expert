; 98342  AIMoveBezie::OnInit()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x40]
L0003  cbz      x0, L0064
L0004  mov      x1, xzr
L0005  bl       MoveCmptParam::ResetParam
L0006  ldr      x8, [x19, #0x40]
L0007  cbz      x8, L0064
L0008  mov      w9, #1
L0009  str      w9, [x8, #0x18]
L0010  ldr      x9, [x19, #0x18]
L0011  cbz      x9, L0064
L0012  ldr      x9, [x9, #0x20]
L0013  cbz      x9, L0064
L0014  ldr      w10, [x9, #0x18]
L0015  cbz      w10, L0065
L0016  ldr      x9, [x9, #0x20]
L0017  str      x9, [x8, #0x48]
L0018  ldr      x8, [x19, #0x18]
L0019  cbz      x8, L0064
L0020  ldr      x8, [x8, #0x20]
L0021  cbz      x8, L0064
L0022  ldr      w9, [x8, #0x18]
L0023  cmp      w9, #1
L0024  b.ls     L0065
L0025  ldr      x9, [x19, #0x40]
L0026  cbz      x9, L0064
L0027  ldr      x8, [x8, #0x28]
L0028  str      x8, [x9, #0x28]
L0029  ldr      x8, [x19, #0x18]
L0030  cbz      x8, L0064
L0031  ldr      x8, [x8, #0x20]
L0032  cbz      x8, L0064
L0033  ldr      w9, [x8, #0x18]
L0034  cmp      w9, #2
L0035  b.ls     L0065
L0036  ldr      x9, [x19, #0x40]
L0037  cbz      x9, L0064
L0038  ldr      x8, [x8, #0x30]
L0039  str      x8, [x9, #0x30]
L0040  ldr      x8, [x19, #0x18]
L0041  cbz      x8, L0064
L0042  ldr      x8, [x8, #0x20]
L0043  cbz      x8, L0064
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w9, #3
L0046  b.ls     L0065
L0047  ldr      x9, [x19, #0x40]
L0048  cbz      x9, L0064
L0049  ldr      x8, [x8, #0x38]
L0050  str      x8, [x9, #0x38]
L0051  ldr      x8, [x19, #0x18]
L0052  cbz      x8, L0064
L0053  ldr      x8, [x8, #0x20]
L0054  cbz      x8, L0064
L0055  ldr      w9, [x8, #0x18]
L0056  cmp      w9, #4
L0057  b.ls     L0065
L0058  ldr      x9, [x19, #0x40]
L0059  cbz      x9, L0064
L0060  ldr      x8, [x8, #0x40]
L0061  str      x8, [x9, #0x40]
L0062  ldp      x19, x30, [sp], #0x10
L0063  ret
L0064  bl       ext_00011
L0065  bl       ext_00012

; 98343  AIMoveBezie::OnEnter()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x1, [x0, #0x40]
L0002  cbz      x1, L0008
L0003  mov      x19, x0
L0004  ldr      x0, [x0, #0x20]
L0005  mov      x2, xzr
L0006  bl       ActorEntityEventHelper::SendCtrlMoveToPos
L0007  str      xzr, [x19, #0x40]
L0008  ldp      x19, x30, [sp], #0x10
L0009  ret

; 98344  AIMoveBezie::OnUpdate()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0020
L0003  ldr      w8, [x8, #0x84]
L0004  mov      x19, x0
L0005  cmp      w8, #2
L0006  b.ne     L0011
L0007  ldr      x8, [x19, #0x40]
L0008  cbz      x8, L0011
L0009  ldp      x19, x30, [sp], #0x10
L0010  ret
L0011  ldr      x8, [x19]
L0012  str      wzr, [x19, #0x3c]
L0013  mov      x0, x19
L0014  ldp      x9, x1, [x8, #0x1d8]
L0015  blr      x9
L0016  ldr      x0, [x19, #0x20]
L0017  mov      x1, xzr
L0018  ldp      x19, x30, [sp], #0x10
L0019  b        ActorEntityEventHelper::SendActorAITaskExit
L0020  bl       ext_00011

; 98345  AIMoveBezie::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00137
L0004  ldrb     w8, [x20, #0x79b]
L0005  ldr      x21, [x21, #0x308]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x308]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x79b]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, xzr
L0016  mov      x20, x0
L0017  bl       MoveCmptParam::.ctor
L0018  str      x20, [x19, #0x40]
L0019  mov      x0, x19
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        AIBaseTask::.ctor
