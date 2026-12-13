; 98269  AIBasedPlayerDistanceTask::OnInit()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x775]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x775]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0068
L0013  ldr      x9, [x8, #0x20]
L0014  cbz      x9, L0068
L0015  ldr      w10, [x9, #0x18]
L0016  cbz      w10, L0069
L0017  ldr      x9, [x9, #0x20]
L0018  str      x9, [x19, #0x48]
L0019  ldr      x9, [x8, #0x20]
L0020  cbz      x9, L0068
L0021  ldr      w10, [x9, #0x18]
L0022  cmp      w10, #1
L0023  b.ls     L0069
L0024  ldr      x9, [x9, #0x28]
L0025  str      x9, [x19, #0x50]
L0026  ldr      x20, [x8, #0x20]
L0027  cbz      x20, L0068
L0028  adrp     x8, ext_00001
L0029  ldr      x8, [x8, #0x698]
L0030  ldr      x0, [x8]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  ldr      w8, [x20, #0x18]
L0035  cmp      w8, #2
L0036  b.ls     L0069
L0037  add      x0, x20, #0x30
L0038  mov      x1, xzr
L0039  bl       FP::AsInt
L0040  ldr      x8, [x19, #0x18]
L0041  str      w0, [x19, #0x58]
L0042  cbz      x8, L0068
L0043  ldr      x9, [x8, #0x20]
L0044  cbz      x9, L0068
L0045  ldr      w10, [x9, #0x18]
L0046  cmp      w10, #3
L0047  b.ls     L0069
L0048  ldr      x9, [x9, #0x38]
L0049  str      x9, [x19, #0x60]
L0050  ldr      x8, [x8, #0x20]
L0051  cbz      x8, L0068
L0052  ldr      w9, [x8, #0x18]
L0053  cmp      w9, #4
L0054  b.ls     L0069
L0055  add      x0, x8, #0x40
L0056  mov      x1, xzr
L0057  bl       FP::AsInt
L0058  str      w0, [x19, #0x74]
L0059  mov      w8, #-1
L0060  mov      w0, wzr
L0061  mov      x1, xzr
L0062  str      w8, [x19, #0x40]
L0063  bl       FP::op_Implicit
L0064  stp      x0, xzr, [x19, #0x68]
L0065  ldp      x19, x30, [sp, #0x10]
L0066  ldr      x20, [sp], #0x20
L0067  ret
L0068  bl       ext_00011
L0069  bl       ext_00012

; 98270  AIBasedPlayerDistanceTask::GetSubSkillIndex(targetDistance)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #0x776]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x776]
L0015  ldr      x0, [x22]
L0016  ldr      x21, [x20, #0x48]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      x0, x21
L0021  mov      x1, x21
L0022  mov      x2, xzr
L0023  bl       FP::op_Multiply
L0024  mov      x1, x0
L0025  mov      x0, x19
L0026  mov      x2, xzr
L0027  bl       FP::op_LessThanOrEqual
L0028  tbz      w0, #0, L0031
L0029  mov      w0, wzr
L0030  b        L0062
L0031  ldr      x0, [x22]
L0032  ldr      x21, [x20, #0x48]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0036
L0035  bl       ext_00016
L0036  mov      x0, x21
L0037  mov      x1, x21
L0038  mov      x2, xzr
L0039  bl       FP::op_Multiply
L0040  mov      x1, x0
L0041  mov      x0, x19
L0042  mov      x2, xzr
L0043  bl       FP::op_GreaterThan
L0044  tbz      w0, #0, L0061
L0045  ldr      x0, [x22]
L0046  ldr      x20, [x20, #0x50]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0050
L0049  bl       ext_00016
L0050  mov      x0, x20
L0051  mov      x1, x20
L0052  mov      x2, xzr
L0053  bl       FP::op_Multiply
L0054  mov      x1, x0
L0055  mov      x0, x19
L0056  mov      x2, xzr
L0057  bl       FP::op_LessThan
L0058  tbz      w0, #0, L0061
L0059  mov      w0, #1
L0060  b        L0062
L0061  mov      w0, #2
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldr      x22, [sp], #0x30
L0065  ret

; 98271  AIBasedPlayerDistanceTask::get_ElapsedTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x777]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x777]
L0011  ldr      x8, [x19, #0x20]
L0012  cbz      x8, L0029
L0013  ldr      x8, [x8, #0x10]
L0014  cbz      x8, L0029
L0015  adrp     x9, ext_00001
L0016  ldr      x9, [x9, #0x698]
L0017  ldr      x20, [x8, #0x20]
L0018  ldr      x19, [x19, #0x68]
L0019  ldr      x0, [x9]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      x1, x19
L0024  ldp      x19, x30, [sp, #0x10]
L0025  mov      x0, x20
L0026  mov      x2, xzr
L0027  ldr      x20, [sp], #0x20
L0028  b        FP::op_Subtraction
L0029  bl       ext_00011

; 98272  AIBasedPlayerDistanceTask::OnEnter()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0010
L0003  ldr      x8, [x8, #0x10]
L0004  cbz      x8, L0010
L0005  ldr      x8, [x8, #0x20]
L0006  str      wzr, [x0, #0x70]
L0007  str      x8, [x0, #0x68]
L0008  ldr      x30, [sp], #0x10
L0009  b        AIBasedPlayerDistanceTask::ReStarSubAI
L0010  bl       ext_00011

; 98273  AIBasedPlayerDistanceTask::ReStarSubAI()
L0000  sub      sp, sp, #0xb0
L0001  stp      x21, x20, [sp, #0x90]
L0002  stp      x19, x30, [sp, #0xa0]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x778]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x168]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x170]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x688]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x778]
L0021  ldr      x8, [x19, #0x20]
L0022  cbz      x8, L0172
L0023  ldr      x0, [x8, #0x158]
L0024  mov      x1, xzr
L0025  mov      x2, xzr
L0026  bl       ActorEntity::op_Equality
L0027  tbnz     w0, #0, L0035
L0028  ldr      x8, [x19, #0x20]
L0029  cbz      x8, L0172
L0030  ldr      x0, [x8, #0x158]
L0031  cbz      x0, L0172
L0032  mov      x1, xzr
L0033  bl       ActorEntity::get_IsDied
L0034  tbz      w0, #0, L0058
L0035  ldr      x20, [x19, #0x20]
L0036  cbz      x20, L0172
L0037  ldr      x8, [x20, #0x10]
L0038  cbz      x8, L0172
L0039  adrp     x9, ext_00001
L0040  ldr      x9, [x9, #0x698]
L0041  ldr      x21, [x8, #0x40]
L0042  ldr      x0, [x9]
L0043  ldr      w9, [x0, #0xe0]
L0044  cbnz     w9, L0046
L0045  bl       ext_00016
L0046  mov      w0, #0x3e8
L0047  mov      x1, xzr
L0048  bl       FP::op_Implicit
L0049  cbz      x21, L0172
L0050  mov      x2, x0
L0051  mov      x0, x21
L0052  mov      x1, x20
L0053  bl       ActorEntityMgr::GetNearestTarget
L0054  mov      x1, x0
L0055  mov      x0, x20
L0056  mov      x2, xzr
L0057  bl       ActorEntity::set_Target
L0058  ldr      x8, [x19, #0x20]
L0059  cbz      x8, L0172
L0060  ldr      x0, [x8, #0x158]
L0061  mov      x1, xzr
L0062  mov      x2, xzr
L0063  bl       ActorEntity::op_Inequality
L0064  tbz      w0, #0, L0120
L0065  ldr      w8, [x19, #0x70]
L0066  ldr      x0, [x19, #0x20]
L0067  add      w8, w8, #1
L0068  str      w8, [x19, #0x70]
L0069  cbz      x0, L0172
L0070  add      x8, sp, #0x50
L0071  mov      x1, xzr
L0072  bl       ActorEntity::get_Position
L0073  ldr      q0, [sp, #0x50]
L0074  ldr      x8, [sp, #0x60]
L0075  str      q0, [sp, #0x70]
L0076  str      x8, [sp, #0x80]
L0077  ldr      x8, [x19, #0x20]
L0078  cbz      x8, L0172
L0079  ldr      x0, [x8, #0x158]
L0080  cbz      x0, L0172
L0081  adrp     x20, ext_00001
L0082  ldr      x20, [x20, #0x688]
L0083  add      x8, sp, #0x38
L0084  mov      x1, xzr
L0085  bl       ActorEntity::get_Position
L0086  ldur     q0, [sp, #0x38]
L0087  ldr      x8, [sp, #0x48]
L0088  ldr      x0, [x20]
L0089  str      q0, [sp, #0x50]
L0090  str      x8, [sp, #0x60]
L0091  ldr      w8, [x0, #0xe0]
L0092  cbnz     w8, L0094
L0093  bl       ext_00016
L0094  ldr      q0, [sp, #0x70]
L0095  ldr      x8, [sp, #0x80]
L0096  ldr      q1, [sp, #0x50]
L0097  ldr      x9, [sp, #0x60]
L0098  add      x0, sp, #0x20
L0099  mov      x1, sp
L0100  mov      x2, xzr
L0101  str      q0, [sp, #0x20]
L0102  str      x8, [sp, #0x30]
L0103  str      q1, [sp]
L0104  str      x9, [sp, #0x10]
L0105  bl       TSVector::DistanceSquare
L0106  ldr      w8, [x19, #0x74]
L0107  mov      x20, x0
L0108  cmp      w8, #1
L0109  b.lt     L0131
L0110  ldr      x8, [x19, #0x20]
L0111  cbz      x8, L0172
L0112  ldr      x0, [x8, #0x158]
L0113  cbz      x0, L0172
L0114  mov      x1, xzr
L0115  bl       ActorEntity::get_IsDied
L0116  tbz      w0, #0, L0131
L0117  ldr      w8, [x19, #0x74]
L0118  sub      w1, w8, #1
L0119  b        L0135
L0120  ldr      x8, [x19]
L0121  str      wzr, [x19, #0x3c]
L0122  mov      x0, x19
L0123  ldp      x9, x1, [x8, #0x1d8]
L0124  blr      x9
L0125  ldr      x0, [x19, #0x20]
L0126  ldp      x19, x30, [sp, #0xa0]
L0127  ldp      x21, x20, [sp, #0x90]
L0128  mov      x1, xzr
L0129  add      sp, sp, #0xb0
L0130  b        ActorEntityEventHelper::SendActorAITaskExit
L0131  mov      x0, x19
L0132  mov      x1, x20
L0133  bl       AIBasedPlayerDistanceTask::GetSubSkillIndex
L0134  mov      w1, w0
L0135  ldr      x0, [x19, #0x10]
L0136  str      w1, [x19, #0x40]
L0137  cbz      x0, L0172
L0138  ldr      w8, [x0, #0x18]
L0139  cmp      w8, w1
L0140  b.le     L0160
L0141  adrp     x8, ext_00137
L0142  ldr      x8, [x8, #0x170]
L0143  ldr      x2, [x8]
L0144  bl       ext_00039
L0145  ldr      x8, [x19, #0x18]
L0146  cbz      x8, L0172
L0147  mov      x19, x0
L0148  cbz      x0, L0172
L0149  ldr      w20, [x8, #0x10]
L0150  mov      x0, x19
L0151  bl       AIBaseTask::CheckCondition
L0152  tbz      w0, #0, L0168
L0153  ldr      x8, [x19]
L0154  mov      w9, #1
L0155  stp      w20, w9, [x19, #0x38]
L0156  mov      x0, x19
L0157  ldp      x9, x1, [x8, #0x1b8]
L0158  blr      x9
L0159  b        L0168
L0160  ldr      x8, [x19]
L0161  str      wzr, [x19, #0x3c]
L0162  mov      x0, x19
L0163  ldp      x9, x1, [x8, #0x1d8]
L0164  blr      x9
L0165  ldr      x0, [x19, #0x20]
L0166  mov      x1, xzr
L0167  bl       ActorEntityEventHelper::SendActorAITaskExit
L0168  ldp      x19, x30, [sp, #0xa0]
L0169  ldp      x21, x20, [sp, #0x90]
L0170  add      sp, sp, #0xb0
L0171  ret
L0172  bl       ext_00011

; 98274  AIBasedPlayerDistanceTask::CanReStar()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x779]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x779]
L0012  adrp     x22, ext_00001
L0013  ldr      w8, [x19, #0x58]
L0014  ldr      x22, [x22, #0x698]
L0015  cbnz     w8, L0031
L0016  mov      x0, x19
L0017  bl       AIBasedPlayerDistanceTask::get_ElapsedTime
L0018  ldr      x8, [x22]
L0019  ldr      x20, [x19, #0x60]
L0020  mov      x21, x0
L0021  ldr      w9, [x8, #0xe0]
L0022  cbnz     w9, L0025
L0023  mov      x0, x8
L0024  bl       ext_00016
L0025  mov      x0, x21
L0026  mov      x1, x20
L0027  mov      x2, xzr
L0028  bl       FP::op_LessThan
L0029  tbnz     w0, #0, L0045
L0030  ldr      w8, [x19, #0x58]
L0031  cmp      w8, #1
L0032  b.ne     L0047
L0033  ldr      x0, [x22]
L0034  ldr      w20, [x19, #0x70]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0038
L0037  bl       ext_00016
L0038  mov      w0, w20
L0039  mov      x1, xzr
L0040  bl       FP::op_Implicit
L0041  ldr      x1, [x19, #0x60]
L0042  mov      x2, xzr
L0043  bl       FP::op_LessThan
L0044  tbz      w0, #0, L0047
L0045  mov      w0, #1
L0046  b        L0048
L0047  mov      w0, wzr
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldr      x22, [sp], #0x30
L0051  ret

; 98275  AIBasedPlayerDistanceTask::OnExit()
L0000  ret

; 98276  AIBasedPlayerDistanceTask::OnUpdate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x77a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x168]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x170]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x77a]
L0014  ldr      w1, [x19, #0x40]
L0015  cmn      w1, #1
L0016  b.eq     L0048
L0017  ldr      x0, [x19, #0x10]
L0018  cbz      x0, L0058
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w8, w1
L0021  b.le     L0048
L0022  adrp     x20, ext_00137
L0023  ldr      x20, [x20, #0x170]
L0024  ldr      x2, [x20]
L0025  bl       ext_00039
L0026  cbz      x0, L0058
L0027  ldr      w8, [x0, #0x3c]
L0028  cmp      w8, #1
L0029  b.ne     L0041
L0030  ldr      x0, [x19, #0x10]
L0031  cbz      x0, L0058
L0032  ldr      w1, [x19, #0x40]
L0033  ldr      x2, [x20]
L0034  bl       ext_00039
L0035  cbz      x0, L0058
L0036  ldr      x8, [x0]
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldp      x2, x1, [x8, #0x1c8]
L0039  ldr      x20, [sp], #0x20
L0040  br       x2
L0041  mov      x0, x19
L0042  bl       AIBasedPlayerDistanceTask::CanReStar
L0043  tbz      w0, #0, L0048
L0044  mov      x0, x19
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldr      x20, [sp], #0x20
L0047  b        AIBasedPlayerDistanceTask::ReStarSubAI
L0048  ldr      x8, [x19]
L0049  str      wzr, [x19, #0x3c]
L0050  mov      x0, x19
L0051  ldp      x9, x1, [x8, #0x1d8]
L0052  blr      x9
L0053  ldr      x0, [x19, #0x20]
L0054  ldp      x19, x30, [sp, #0x10]
L0055  mov      x1, xzr
L0056  ldr      x20, [sp], #0x20
L0057  b        ActorEntityEventHelper::SendActorAITaskExit
L0058  bl       ext_00011

; 98277  AIBasedPlayerDistanceTask::.ctor()
L0000  mov      w8, #-1
L0001  str      w8, [x0, #0x40]
L0002  b        AIBaseTask::.ctor
