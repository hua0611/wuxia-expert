; 98359  AISequeneceSelectTask::OnInit()
L0000  ret

; 98360  AISequeneceSelectTask::OnDestroy()
L0000  str      xzr, [x0, #0x40]
L0001  ret

; 98361  AISequeneceSelectTask::OnUpdate()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x7a5]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x168]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x170]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0x7a5]
L0016  ldr      x0, [x19, #0x40]
L0017  cbz      x0, L0027
L0018  ldr      x8, [x0]
L0019  ldp      x9, x1, [x8, #0x1c8]
L0020  blr      x9
L0021  ldr      x8, [x19, #0x40]
L0022  cbz      x8, L0076
L0023  ldr      w8, [x8, #0x3c]
L0024  cmp      w8, #1
L0025  b.eq     L0071
L0026  str      xzr, [x19, #0x40]
L0027  ldr      x0, [x19, #0x10]
L0028  cbz      x0, L0076
L0029  adrp     x22, ext_00137
L0030  ldr      x22, [x22, #0x170]
L0031  mov      w20, wzr
L0032  mov      w23, #1
L0033  ldr      w8, [x0, #0x18]
L0034  cmp      w20, w8
L0035  b.ge     L0071
L0036  ldr      x2, [x22]
L0037  mov      w1, w20
L0038  bl       ext_00039
L0039  ldr      x8, [x19, #0x18]
L0040  cbz      x8, L0076
L0041  mov      x21, x0
L0042  cbz      x0, L0076
L0043  ldr      w24, [x8, #0x10]
L0044  mov      x0, x21
L0045  bl       AIBaseTask::CheckCondition
L0046  tbz      w0, #0, L0052
L0047  ldr      x8, [x21]
L0048  stp      w24, w23, [x21, #0x38]
L0049  mov      x0, x21
L0050  ldp      x9, x1, [x8, #0x1b8]
L0051  blr      x9
L0052  ldr      x0, [x19, #0x10]
L0053  cbz      x0, L0076
L0054  ldr      x2, [x22]
L0055  mov      w1, w20
L0056  bl       ext_00039
L0057  cbz      x0, L0076
L0058  ldr      w8, [x0, #0x3c]
L0059  cmp      w8, #1
L0060  b.eq     L0065
L0061  ldr      x0, [x19, #0x10]
L0062  add      w20, w20, #1
L0063  cbnz     x0, L0033
L0064  b        L0076
L0065  ldr      x0, [x19, #0x10]
L0066  cbz      x0, L0076
L0067  ldr      x2, [x22]
L0068  mov      w1, w20
L0069  bl       ext_00039
L0070  str      x0, [x19, #0x40]
L0071  ldp      x19, x30, [sp, #0x30]
L0072  ldp      x21, x20, [sp, #0x20]
L0073  ldp      x23, x22, [sp, #0x10]
L0074  ldr      x24, [sp], #0x40
L0075  ret
L0076  bl       ext_00011

; 98362  AISequeneceSelectTask::OnEnter()
L0000  str      xzr, [x0, #0x40]
L0001  ret

; 98363  AISequeneceSelectTask::.ctor()
L0000  b        AIBaseTask::.ctor
