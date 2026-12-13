; 98346  AIMoveEndTask::OnInit()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0023
L0003  ldr      x8, [x8, #0x50]
L0004  cbz      x8, L0023
L0005  ldur     q0, [x8, #0x58]
L0006  ldr      x9, [x8, #0x68]
L0007  ldr      x8, [x0, #0x18]
L0008  str      q0, [x0, #0x40]
L0009  str      x9, [x0, #0x50]
L0010  cbz      x8, L0023
L0011  ldr      x8, [x8, #0x20]
L0012  cbz      x8, L0023
L0013  ldr      w9, [x8, #0x18]
L0014  cbz      w9, L0024
L0015  ldr      x9, [x8, #0x20]
L0016  ldr      x8, [x0, #0x60]
L0017  str      x9, [x0, #0x58]
L0018  cbz      x8, L0023
L0019  mov      x0, x8
L0020  mov      x1, xzr
L0021  ldr      x30, [sp], #0x10
L0022  b        MoveCmptParam::ResetParam
L0023  bl       ext_00011
L0024  bl       ext_00012

; 98347  AIMoveEndTask::OnEnter()
L0000  sub      sp, sp, #0x90
L0001  str      x20, [sp, #0x70]
L0002  stp      x19, x30, [sp, #0x80]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x79c]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x79c]
L0012  stp      xzr, xzr, [sp, #0x60]
L0013  ldr      x8, [x19, #0x60]
L0014  cbz      x8, L0071
L0015  mov      w9, #1
L0016  str      wzr, [x8, #0x18]
L0017  strb     w9, [x8, #0x50]
L0018  ldr      x0, [x19, #0x20]
L0019  cbz      x0, L0071
L0020  ldr      x9, [x0, #0x10]
L0021  cbz      x9, L0071
L0022  ldrb     w9, [x9, #0x50]
L0023  cbz      w9, L0048
L0024  adrp     x20, ext_00001
L0025  ldr      x20, [x20, #0x698]
L0026  add      x8, sp, #0x40
L0027  mov      x1, xzr
L0028  bl       ActorEntity::get_Position
L0029  ldr      q0, [sp, #0x40]
L0030  ldr      x0, [x20]
L0031  str      q0, [sp, #0x60]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  mov      w0, #-6
L0036  mov      x1, xzr
L0037  bl       FP::op_Implicit
L0038  mov      x8, x0
L0039  ldr      x0, [x19, #0x60]
L0040  ldr      q0, [sp, #0x60]
L0041  str      q0, [sp, #0x40]
L0042  cbz      x0, L0071
L0043  ldr      q0, [sp, #0x40]
L0044  str      x8, [sp, #0x30]
L0045  add      x1, sp, #0x20
L0046  str      q0, [sp, #0x20]
L0047  b        L0061
L0048  ldr      x9, [x19, #0x58]
L0049  str      x9, [x8, #0x20]
L0050  ldr      x0, [x19, #0x60]
L0051  ldr      x8, [x19, #0x50]
L0052  ldr      q0, [x19, #0x40]
L0053  str      x8, [sp, #0x50]
L0054  str      q0, [sp, #0x40]
L0055  cbz      x0, L0071
L0056  ldr      q0, [sp, #0x40]
L0057  ldr      x8, [sp, #0x50]
L0058  mov      x1, sp
L0059  str      q0, [sp]
L0060  str      x8, [sp, #0x10]
L0061  mov      x2, xzr
L0062  bl       MoveCmptParam::AddPath
L0063  ldr      x0, [x19, #0x20]
L0064  ldr      x1, [x19, #0x60]
L0065  mov      x2, xzr
L0066  bl       ActorEntityEventHelper::SendCtrlMoveToPos
L0067  ldp      x19, x30, [sp, #0x80]
L0068  ldr      x20, [sp, #0x70]
L0069  add      sp, sp, #0x90
L0070  ret
L0071  bl       ext_00011

; 98348  AIMoveEndTask::OnUpdate()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x20]
L0003  cbz      x0, L0021
L0004  ldr      w8, [x0, #0x84]
L0005  cmp      w8, #1
L0006  b.ne     L0010
L0007  mov      x1, xzr
L0008  bl       ActorEntity::get_IsDied
L0009  tbz      w0, #0, L0019
L0010  ldr      x8, [x19]
L0011  str      wzr, [x19, #0x3c]
L0012  mov      x0, x19
L0013  ldp      x9, x1, [x8, #0x1d8]
L0014  blr      x9
L0015  ldr      x0, [x19, #0x20]
L0016  mov      x1, xzr
L0017  ldp      x19, x30, [sp], #0x10
L0018  b        ActorEntityEventHelper::SendActorAITaskExit
L0019  ldp      x19, x30, [sp], #0x10
L0020  ret
L0021  bl       ext_00011

; 98349  AIMoveEndTask::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00137
L0004  ldrb     w8, [x20, #0x79d]
L0005  ldr      x21, [x21, #0x308]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x308]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x79d]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, xzr
L0016  mov      x20, x0
L0017  bl       MoveCmptParam::.ctor
L0018  str      x20, [x19, #0x60]
L0019  mov      x0, x19
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  b        AIBaseTask::.ctor
