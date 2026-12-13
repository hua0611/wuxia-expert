; 98734  BuffFuncChangeTargetHPJudge::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcd4]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xcd4]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0069
L0013  ldr      x8, [x8, #0x18]
L0014  cbz      x8, L0069
L0015  ldr      w9, [x8, #0x18]
L0016  cbz      w9, L0070
L0017  adrp     x21, ext_00001
L0018  ldr      x21, [x21, #0x698]
L0019  ldr      x20, [x8, #0x20]
L0020  ldr      x0, [x21]
L0021  ldr      w9, [x0, #0xe0]
L0022  cbnz     w9, L0024
L0023  bl       ext_00016
L0024  mov      w0, #0x2710
L0025  mov      x1, xzr
L0026  bl       FP::op_Implicit
L0027  mov      x1, x0
L0028  mov      x0, x20
L0029  mov      x2, xzr
L0030  bl       FP::op_Division
L0031  ldr      x8, [x19, #0x18]
L0032  str      x0, [x19, #0x38]
L0033  cbz      x8, L0069
L0034  ldr      x8, [x8, #0x18]
L0035  cbz      x8, L0069
L0036  ldr      w9, [x8, #0x18]
L0037  cmp      w9, #1
L0038  b.ls     L0070
L0039  add      x0, x8, #0x28
L0040  mov      x1, xzr
L0041  bl       FP::AsInt
L0042  cmp      w0, #1
L0043  str      w0, [x19, #0x40]
L0044  b.ne     L0066
L0045  ldr      x0, [x21]
L0046  ldr      x20, [x19, #0x38]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0051
L0049  bl       ext_00016
L0050  ldr      x0, [x21]
L0051  ldr      x8, [x0, #0xb8]
L0052  mov      x0, x20
L0053  mov      x2, xzr
L0054  ldr      x1, [x8, #0x30]
L0055  bl       FP::op_GreaterThan
L0056  tbz      w0, #0, L0066
L0057  ldr      x8, [x19, #0x20]
L0058  cbz      x8, L0069
L0059  ldr      x0, [x8, #0xa0]
L0060  cbz      x0, L0069
L0061  ldr      x1, [x19, #0x38]
L0062  ldp      x19, x30, [sp, #0x10]
L0063  mov      x2, xzr
L0064  ldp      x21, x20, [sp], #0x20
L0065  b        BuffManger::AddTargetFullHPJudgeCondition
L0066  ldp      x19, x30, [sp, #0x10]
L0067  ldp      x21, x20, [sp], #0x20
L0068  ret
L0069  bl       ext_00011
L0070  bl       ext_00012

; 98735  BuffFuncChangeTargetHPJudge::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcd5]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xcd5]
L0011  ldr      w8, [x19, #0x40]
L0012  cmp      w8, #1
L0013  b.ne     L0037
L0014  adrp     x21, ext_00001
L0015  ldr      x21, [x21, #0x698]
L0016  ldr      x20, [x19, #0x38]
L0017  ldr      x0, [x21]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0022
L0020  bl       ext_00016
L0021  ldr      x0, [x21]
L0022  ldr      x8, [x0, #0xb8]
L0023  mov      x0, x20
L0024  mov      x2, xzr
L0025  ldr      x1, [x8, #0x30]
L0026  bl       FP::op_GreaterThan
L0027  tbz      w0, #0, L0037
L0028  ldr      x8, [x19, #0x20]
L0029  cbz      x8, L0040
L0030  ldr      x0, [x8, #0xa0]
L0031  cbz      x0, L0040
L0032  ldr      x1, [x19, #0x38]
L0033  ldp      x19, x30, [sp, #0x10]
L0034  mov      x2, xzr
L0035  ldp      x21, x20, [sp], #0x20
L0036  b        BuffManger::RemoveTargetFullHPJudgeCondition
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldp      x21, x20, [sp], #0x20
L0039  ret
L0040  bl       ext_00011

; 98736  BuffFuncChangeTargetHPJudge::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
