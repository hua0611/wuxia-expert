; 98354  AIRandomSelectTask::OnInit()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x22, ext_00001
L0006  ldrb     w8, [x20, #0x7a0]
L0007  ldr      x22, [x22, #0x698]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x3e0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x168]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x7a0]
L0021  ldr      x0, [x22]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  mov      w0, wzr
L0026  mov      x1, xzr
L0027  bl       FP::op_Implicit
L0028  ldr      x8, [x19, #0x10]
L0029  str      x0, [x19, #0x40]
L0030  str      wzr, [x19, #0x50]
L0031  cbz      x8, L0083
L0032  adrp     x24, ext_00137
L0033  ldr      x24, [x24, #0x3e0]
L0034  mov      x23, xzr
L0035  ldrsw    x8, [x8, #0x18]
L0036  cmp      x23, x8
L0037  b.ge     L0084
L0038  ldr      x8, [x19, #0x18]
L0039  cbz      x8, L0083
L0040  ldr      x8, [x8, #0x20]
L0041  cbz      x8, L0083
L0042  ldr      w9, [x8, #0x18]
L0043  cmp      x23, x9
L0044  b.hs     L0089
L0045  ldr      x0, [x22]
L0046  add      x8, x8, x23, lsl #3
L0047  ldr      x20, [x8, #0x20]
L0048  ldr      x21, [x19, #0x40]
L0049  ldr      w8, [x0, #0xe0]
L0050  cbnz     w8, L0052
L0051  bl       ext_00016
L0052  mov      x0, x21
L0053  mov      x1, x20
L0054  mov      x2, xzr
L0055  bl       FP::op_Addition
L0056  ldr      x8, [x19, #0x48]
L0057  str      x0, [x19, #0x40]
L0058  cbz      x8, L0083
L0059  ldr      w11, [x8, #0x1c]
L0060  ldr      x9, [x8, #0x10]
L0061  ldr      x10, [x24]
L0062  add      w11, w11, #1
L0063  str      w11, [x8, #0x1c]
L0064  cbz      x9, L0083
L0065  ldrsw    x11, [x8, #0x18]
L0066  ldr      w12, [x9, #0x18]
L0067  mov      x1, x0
L0068  cmp      w11, w12
L0069  b.hs     L0075
L0070  add      w10, w11, #1
L0071  add      x9, x9, x11, lsl #3
L0072  str      w10, [x8, #0x18]
L0073  str      x1, [x9, #0x20]
L0074  b        L0080
L0075  ldr      x9, [x10, #0x20]
L0076  mov      x0, x8
L0077  ldr      x9, [x9, #0xc0]
L0078  ldr      x2, [x9, #0x70]
L0079  bl       ext_00181
L0080  ldr      x8, [x19, #0x10]
L0081  add      x23, x23, #1
L0082  cbnz     x8, L0035
L0083  bl       ext_00011
L0084  ldp      x19, x30, [sp, #0x30]
L0085  ldp      x21, x20, [sp, #0x20]
L0086  ldp      x23, x22, [sp, #0x10]
L0087  ldr      x24, [sp], #0x40
L0088  ret
L0089  bl       ext_00012

; 98355  AIRandomSelectTask::OnDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x7a1]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x3e8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x7a1]
L0011  ldr      x8, [x19, #0x48]
L0012  cbz      x8, L0019
L0013  ldr      w9, [x8, #0x1c]
L0014  add      w9, w9, #1
L0015  stp      wzr, w9, [x8, #0x18]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011

; 98356  AIRandomSelectTask::OnEnter()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x7a2]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x3f0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x170]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0x3f8]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x7a2]
L0022  ldr      x8, [x19, #0x20]
L0023  cbz      x8, L0072
L0024  ldr      x8, [x8, #0x10]
L0025  cbz      x8, L0072
L0026  adrp     x23, ext_00001
L0027  ldr      x23, [x23, #0x698]
L0028  ldr      x20, [x8, #0x30]
L0029  ldr      x0, [x23]
L0030  ldr      w9, [x0, #0xe0]
L0031  cbnz     w9, L0033
L0032  bl       ext_00016
L0033  mov      w0, wzr
L0034  mov      x1, xzr
L0035  bl       FP::op_Implicit
L0036  cbz      x20, L0072
L0037  ldr      x2, [x19, #0x40]
L0038  mov      x1, x0
L0039  mov      x0, x20
L0040  mov      x3, xzr
L0041  bl       TSRandom::Next
L0042  mov      x21, x0
L0043  ldr      x0, [x19, #0x48]
L0044  mov      w8, #-1
L0045  str      w8, [x19, #0x50]
L0046  cbz      x0, L0072
L0047  adrp     x25, ext_00137
L0048  adrp     x24, ext_00137
L0049  ldr      x25, [x25, #0x3f8]
L0050  ldr      x24, [x24, #0x170]
L0051  mov      w20, wzr
L0052  ldr      w8, [x0, #0x18]
L0053  cmp      w20, w8
L0054  b.ge     L0073
L0055  ldr      x2, [x25]
L0056  mov      w1, w20
L0057  bl       ext_00182
L0058  ldr      x8, [x23]
L0059  mov      x22, x0
L0060  ldr      w9, [x8, #0xe0]
L0061  cbnz     w9, L0064
L0062  mov      x0, x8
L0063  bl       ext_00016
L0064  mov      x0, x22
L0065  mov      x1, x21
L0066  mov      x2, xzr
L0067  bl       FP::op_GreaterThanOrEqual
L0068  tbnz     w0, #0, L0085
L0069  ldr      x0, [x19, #0x48]
L0070  add      w20, w20, #1
L0071  cbnz     x0, L0052
L0072  bl       ext_00011
L0073  ldr      x8, [x19]
L0074  str      wzr, [x19, #0x3c]
L0075  mov      x0, x19
L0076  ldp      x9, x1, [x8, #0x1d8]
L0077  blr      x9
L0078  ldr      x0, [x19, #0x20]
L0079  ldp      x19, x30, [sp, #0x30]
L0080  ldp      x21, x20, [sp, #0x20]
L0081  ldp      x23, x22, [sp, #0x10]
L0082  mov      x1, xzr
L0083  ldp      x25, x24, [sp], #0x40
L0084  b        ActorEntityEventHelper::SendActorAITaskExit
L0085  ldr      x0, [x19, #0x10]
L0086  str      w20, [x19, #0x50]
L0087  cbz      x0, L0072
L0088  ldr      x2, [x24]
L0089  mov      w1, w20
L0090  bl       ext_00039
L0091  ldr      x8, [x19, #0x18]
L0092  cbz      x8, L0072
L0093  mov      x19, x0
L0094  cbz      x0, L0072
L0095  ldr      w20, [x8, #0x10]
L0096  mov      x0, x19
L0097  bl       AIBaseTask::CheckCondition
L0098  tbz      w0, #0, L0109
L0099  ldr      x8, [x19]
L0100  mov      w9, #1
L0101  stp      w20, w9, [x19, #0x38]
L0102  mov      x0, x19
L0103  ldp      x2, x1, [x8, #0x1b8]
L0104  ldp      x19, x30, [sp, #0x30]
L0105  ldp      x21, x20, [sp, #0x20]
L0106  ldp      x23, x22, [sp, #0x10]
L0107  ldp      x25, x24, [sp], #0x40
L0108  br       x2
L0109  ldp      x19, x30, [sp, #0x30]
L0110  ldp      x21, x20, [sp, #0x20]
L0111  ldp      x23, x22, [sp, #0x10]
L0112  ldp      x25, x24, [sp], #0x40
L0113  ret

; 98357  AIRandomSelectTask::OnUpdate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x7a3]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x170]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x7a3]
L0011  ldr      w1, [x19, #0x50]
L0012  cmn      w1, #1
L0013  b.eq     L0035
L0014  ldr      x0, [x19, #0x10]
L0015  cbz      x0, L0045
L0016  adrp     x20, ext_00137
L0017  ldr      x20, [x20, #0x170]
L0018  ldr      x2, [x20]
L0019  bl       ext_00039
L0020  cbz      x0, L0045
L0021  ldr      w8, [x0, #0x3c]
L0022  cmp      w8, #1
L0023  b.ne     L0035
L0024  ldr      x0, [x19, #0x10]
L0025  cbz      x0, L0045
L0026  ldr      w1, [x19, #0x50]
L0027  ldr      x2, [x20]
L0028  bl       ext_00039
L0029  cbz      x0, L0045
L0030  ldr      x8, [x0]
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldp      x2, x1, [x8, #0x1c8]
L0033  ldr      x20, [sp], #0x20
L0034  br       x2
L0035  ldr      x8, [x19]
L0036  str      wzr, [x19, #0x3c]
L0037  mov      x0, x19
L0038  ldp      x9, x1, [x8, #0x1d8]
L0039  blr      x9
L0040  ldr      x0, [x19, #0x20]
L0041  ldp      x19, x30, [sp, #0x10]
L0042  mov      x1, xzr
L0043  ldr      x20, [sp], #0x20
L0044  b        ActorEntityEventHelper::SendActorAITaskExit
L0045  bl       ext_00011

; 98358  AIRandomSelectTask::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00137
L0005  adrp     x20, ext_00137
L0006  ldrb     w8, [x21, #0x7a4]
L0007  ldr      x22, [x22, #0x400]
L0008  ldr      x20, [x20, #0x408]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x408]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x400]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x7a4]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00183
L0024  str      x20, [x19, #0x48]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  ldr      x22, [sp], #0x30
L0029  b        AIBaseTask::.ctor
