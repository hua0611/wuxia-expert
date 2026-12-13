; 98364  AISequeneceTask::OnInit()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x7a6]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x7a6]
L0011  ldr      x8, [x19, #0x18]
L0012  str      wzr, [x19, #0x40]
L0013  cbz      x8, L0037
L0014  ldr      x8, [x8, #0x20]
L0015  cbz      x8, L0037
L0016  ldr      w9, [x8, #0x18]
L0017  cbz      w9, L0038
L0018  adrp     x9, ext_00001
L0019  ldr      x9, [x9, #0x698]
L0020  ldr      x20, [x8, #0x20]
L0021  ldr      x0, [x9]
L0022  ldr      w9, [x0, #0xe0]
L0023  cbnz     w9, L0025
L0024  bl       ext_00016
L0025  mov      w0, wzr
L0026  mov      x1, xzr
L0027  bl       FP::op_Implicit
L0028  mov      x1, x0
L0029  mov      x0, x20
L0030  mov      x2, xzr
L0031  bl       FP::op_Inequality
L0032  and      w8, w0, #1
L0033  strb     w8, [x19, #0x44]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldr      x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011
L0038  bl       ext_00012

; 98365  AISequeneceTask::OnUpdate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x7a7]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x168]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x170]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x7a7]
L0014  ldr      x0, [x19, #0x10]
L0015  cbz      x0, L0073
L0016  ldr      w1, [x19, #0x40]
L0017  ldr      w8, [x0, #0x18]
L0018  cmp      w1, w8
L0019  b.lt     L0024
L0020  ldrb     w9, [x19, #0x44]
L0021  cbz      w9, L0063
L0022  mov      w1, wzr
L0023  str      wzr, [x19, #0x40]
L0024  cmp      w1, w8
L0025  b.ge     L0063
L0026  adrp     x8, ext_00137
L0027  ldr      x8, [x8, #0x170]
L0028  ldr      x2, [x8]
L0029  bl       ext_00039
L0030  cbz      x0, L0073
L0031  ldr      w8, [x0, #0x3c]
L0032  mov      x20, x0
L0033  cmp      w8, #1
L0034  b.eq     L0050
L0035  ldr      x8, [x19, #0x18]
L0036  cbz      x8, L0073
L0037  ldr      w21, [x8, #0x10]
L0038  mov      x0, x20
L0039  bl       AIBaseTask::CheckCondition
L0040  tbz      w0, #0, L0047
L0041  ldr      x8, [x20]
L0042  mov      w9, #1
L0043  stp      w21, w9, [x20, #0x38]
L0044  mov      x0, x20
L0045  ldp      x9, x1, [x8, #0x1b8]
L0046  blr      x9
L0047  ldr      w8, [x20, #0x3c]
L0048  cmp      w8, #1
L0049  b.ne     L0057
L0050  ldr      x8, [x20]
L0051  mov      x0, x20
L0052  ldp      x9, x1, [x8, #0x1c8]
L0053  blr      x9
L0054  ldr      w8, [x20, #0x3c]
L0055  cmp      w8, #1
L0056  b.eq     L0060
L0057  ldr      w8, [x19, #0x40]
L0058  add      w8, w8, #1
L0059  str      w8, [x19, #0x40]
L0060  ldp      x19, x30, [sp, #0x10]
L0061  ldp      x21, x20, [sp], #0x20
L0062  ret
L0063  ldr      x8, [x19]
L0064  str      wzr, [x19, #0x3c]
L0065  mov      x0, x19
L0066  ldp      x9, x1, [x8, #0x1d8]
L0067  blr      x9
L0068  ldr      x0, [x19, #0x20]
L0069  ldp      x19, x30, [sp, #0x10]
L0070  mov      x1, xzr
L0071  ldp      x21, x20, [sp], #0x20
L0072  b        ActorEntityEventHelper::SendActorAITaskExit
L0073  bl       ext_00011

; 98366  AISequeneceTask::OnEnter()
L0000  str      wzr, [x0, #0x40]
L0001  ret

; 98367  AISequeneceTask::.ctor()
L0000  b        AIBaseTask::.ctor
