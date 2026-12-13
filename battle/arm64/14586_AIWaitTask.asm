; 98396  AIWaitTask::OnInit()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x7c0]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x7c0]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0039
L0013  ldr      x9, [x8, #0x20]
L0014  cbz      x9, L0039
L0015  ldr      w10, [x9, #0x18]
L0016  cbz      w10, L0040
L0017  ldr      x9, [x9, #0x20]
L0018  str      x9, [x19, #0x40]
L0019  ldr      x8, [x8, #0x20]
L0020  cbz      x8, L0039
L0021  ldr      w9, [x8, #0x18]
L0022  cmp      w9, #1
L0023  b.ls     L0040
L0024  ldr      x8, [x8, #0x28]
L0025  adrp     x9, ext_00001
L0026  ldr      x9, [x9, #0x698]
L0027  str      x8, [x19, #0x48]
L0028  ldr      x0, [x9]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  mov      w0, wzr
L0033  mov      x1, xzr
L0034  bl       FP::op_Implicit
L0035  str      x0, [x19, #0x50]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldr      x20, [sp], #0x20
L0038  ret
L0039  bl       ext_00011
L0040  bl       ext_00012

; 98397  AIWaitTask::OnEnter()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x7c1]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x7c1]
L0011  ldr      x8, [x19, #0x20]
L0012  cbz      x8, L0055
L0013  ldr      x8, [x8, #0x10]
L0014  cbz      x8, L0055
L0015  ldr      x0, [x8, #0x30]
L0016  cbz      x0, L0055
L0017  ldp      x1, x2, [x19, #0x40]
L0018  mov      x3, xzr
L0019  bl       TSRandom::Next
L0020  ldr      x8, [x19, #0x20]
L0021  cbz      x8, L0055
L0022  mov      x20, x0
L0023  ldr      x0, [x8, #0xa0]
L0024  cbz      x0, L0055
L0025  adrp     x21, ext_00001
L0026  ldr      x21, [x21, #0x698]
L0027  mov      x1, xzr
L0028  bl       BuffManger::GetRevertIdleAITimeRate
L0029  ldr      x8, [x21]
L0030  mov      x21, x0
L0031  ldr      w9, [x8, #0xe0]
L0032  cbnz     w9, L0035
L0033  mov      x0, x8
L0034  bl       ext_00016
L0035  mov      x0, x20
L0036  mov      x1, x21
L0037  mov      x2, xzr
L0038  bl       FP::op_Multiply
L0039  mov      x1, x0
L0040  mov      x0, x20
L0041  mov      x2, xzr
L0042  bl       FP::op_Addition
L0043  ldr      x8, [x19, #0x20]
L0044  cbz      x8, L0055
L0045  ldr      x8, [x8, #0x10]
L0046  cbz      x8, L0055
L0047  mov      x1, x0
L0048  ldr      x0, [x8, #0x20]
L0049  mov      x2, xzr
L0050  bl       FP::op_Addition
L0051  str      x0, [x19, #0x50]
L0052  ldp      x19, x30, [sp, #0x10]
L0053  ldp      x21, x20, [sp], #0x20
L0054  ret
L0055  bl       ext_00011

; 98398  AIWaitTask::OnUpdate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x7c2]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x7c2]
L0011  ldr      x8, [x19, #0x20]
L0012  cbz      x8, L0041
L0013  ldr      x8, [x8, #0x10]
L0014  cbz      x8, L0041
L0015  adrp     x9, ext_00001
L0016  ldr      x9, [x9, #0x698]
L0017  ldr      x20, [x8, #0x20]
L0018  ldr      x21, [x19, #0x50]
L0019  ldr      x0, [x9]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      x0, x20
L0024  mov      x1, x21
L0025  mov      x2, xzr
L0026  bl       FP::op_GreaterThanOrEqual
L0027  tbz      w0, #0, L0038
L0028  ldr      x8, [x19]
L0029  str      wzr, [x19, #0x3c]
L0030  mov      x0, x19
L0031  ldp      x9, x1, [x8, #0x1d8]
L0032  blr      x9
L0033  ldr      x0, [x19, #0x20]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      x1, xzr
L0036  ldp      x21, x20, [sp], #0x20
L0037  b        ActorEntityEventHelper::SendActorAITaskExit
L0038  ldp      x19, x30, [sp, #0x10]
L0039  ldp      x21, x20, [sp], #0x20
L0040  ret
L0041  bl       ext_00011

; 98399  AIWaitTask::.ctor()
L0000  b        AIBaseTask::.ctor
