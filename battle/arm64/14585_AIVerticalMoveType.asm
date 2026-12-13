; 98391  AIVerticalMoveType::OnInit()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x40]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        MoveCmptParam::ResetParam
L0006  bl       ext_00011

; 98392  AIVerticalMoveType::OnEnter()
L0000  sub      sp, sp, #0x80
L0001  stp      x23, x22, [sp, #0x50]
L0002  stp      x21, x20, [sp, #0x60]
L0003  stp      x19, x30, [sp, #0x70]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x7bc]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00018
L0009  ldr      x0, [x0, #0xd90]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x688]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x7bc]
L0019  stp      xzr, xzr, [sp, #0x40]
L0020  str      xzr, [sp, #0x38]
L0021  ldr      x8, [x19, #0x40]
L0022  cbz      x8, L0152
L0023  adrp     x23, ext_00001
L0024  ldr      x23, [x23, #0x698]
L0025  mov      w9, #1
L0026  str      wzr, [x8, #0x18]
L0027  strb     w9, [x8, #0x50]
L0028  ldr      x0, [x23]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  mov      w0, #0xa
L0033  mov      x1, xzr
L0034  bl       FP::op_Implicit
L0035  ldr      x8, [x19, #0x18]
L0036  cbz      x8, L0152
L0037  ldr      x8, [x8, #0x20]
L0038  cbz      x8, L0152
L0039  ldr      w9, [x8, #0x18]
L0040  cmp      w9, #1
L0041  b.eq     L0153
L0042  cbz      w9, L0153
L0043  ldp      x0, x1, [x8, #0x20]
L0044  mov      x2, xzr
L0045  bl       FP::op_Equality
L0046  tbz      w0, #0, L0055
L0047  ldr      x8, [x19, #0x18]
L0048  cbz      x8, L0152
L0049  ldr      x8, [x8, #0x20]
L0050  cbz      x8, L0152
L0051  ldr      w9, [x8, #0x18]
L0052  cbz      w9, L0153
L0053  ldr      x20, [x8, #0x20]
L0054  b        L0073
L0055  ldr      x8, [x19, #0x20]
L0056  cbz      x8, L0152
L0057  ldr      x8, [x8, #0x10]
L0058  cbz      x8, L0152
L0059  ldr      x9, [x19, #0x18]
L0060  cbz      x9, L0152
L0061  ldr      x9, [x9, #0x20]
L0062  cbz      x9, L0152
L0063  ldr      w10, [x9, #0x18]
L0064  cbz      w10, L0153
L0065  cmp      w10, #1
L0066  b.eq     L0153
L0067  ldr      x0, [x8, #0x30]
L0068  cbz      x0, L0152
L0069  ldp      x1, x2, [x9, #0x20]
L0070  mov      x3, xzr
L0071  bl       TSRandom::Next
L0072  mov      x20, x0
L0073  ldr      x0, [x19, #0x20]
L0074  cbz      x0, L0152
L0075  add      x8, sp, #0x20
L0076  mov      x1, xzr
L0077  bl       ActorEntity::get_Position
L0078  ldr      x0, [x19, #0x20]
L0079  cbz      x0, L0152
L0080  adrp     x22, ext_00001
L0081  ldr      x21, [sp, #0x20]
L0082  ldr      x22, [x22, #0x688]
L0083  add      x8, sp, #0x20
L0084  mov      x1, xzr
L0085  bl       ActorEntity::get_Position
L0086  ldr      x0, [x22]
L0087  ldr      x22, [sp, #0x28]
L0088  ldr      w8, [x0, #0xe0]
L0089  cbnz     w8, L0091
L0090  bl       ext_00016
L0091  add      x0, sp, #0x38
L0092  mov      x1, x21
L0093  mov      x2, x22
L0094  mov      x3, x20
L0095  mov      x4, xzr
L0096  bl       TSVector::.ctor
L0097  ldr      x0, [x19, #0x40]
L0098  cbz      x0, L0152
L0099  mov      w8, #1
L0100  strb     w8, [x0, #0x50]
L0101  ldur     q0, [sp, #0x38]
L0102  ldr      x8, [sp, #0x48]
L0103  mov      x1, sp
L0104  mov      x2, xzr
L0105  str      q0, [sp]
L0106  str      x8, [sp, #0x10]
L0107  bl       MoveCmptParam::AddPath
L0108  ldr      x0, [x19, #0x20]
L0109  ldr      x1, [x19, #0x40]
L0110  mov      x2, xzr
L0111  bl       ActorEntityEventHelper::SendCtrlMoveToPos
L0112  ldr      x8, [x19, #0x18]
L0113  cbz      x8, L0152
L0114  ldr      x8, [x8, #0x20]
L0115  cbz      x8, L0152
L0116  ldr      w9, [x8, #0x18]
L0117  cmp      w9, #3
L0118  b.ls     L0153
L0119  ldr      x0, [x23]
L0120  ldr      x20, [x8, #0x38]
L0121  ldr      w9, [x0, #0xe0]
L0122  cbnz     w9, L0125
L0123  bl       ext_00016
L0124  ldr      x0, [x23]
L0125  ldr      x8, [x0, #0xb8]
L0126  mov      x0, x20
L0127  mov      x2, xzr
L0128  ldr      x1, [x8, #0x30]
L0129  bl       FP::op_GreaterThan
L0130  tbz      w0, #0, L0147
L0131  adrp     x8, ext_00018
L0132  ldr      x8, [x8, #0xd90]
L0133  ldr      x19, [x19, #0x20]
L0134  add      x1, sp, #0x20
L0135  ldr      x0, [x8]
L0136  mov      w8, #1
L0137  strb     w8, [sp, #0x20]
L0138  bl       ext_00040
L0139  cbz      x19, L0152
L0140  mov      x2, x0
L0141  mov      w1, #0x41a
L0142  mov      w3, #1
L0143  mov      x0, x19
L0144  mov      w4, wzr
L0145  mov      x5, xzr
L0146  bl       Entity::SendVisualEvent
L0147  ldp      x19, x30, [sp, #0x70]
L0148  ldp      x21, x20, [sp, #0x60]
L0149  ldp      x23, x22, [sp, #0x50]
L0150  add      sp, sp, #0x80
L0151  ret
L0152  bl       ext_00011
L0153  bl       ext_00012

; 98393  AIVerticalMoveType::OnExit()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x7bd]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00018
L0008  ldr      x0, [x0, #0xd90]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0x7bd]
L0015  ldr      x8, [x19, #0x18]
L0016  cbz      x8, L0055
L0017  ldr      x8, [x8, #0x20]
L0018  cbz      x8, L0055
L0019  ldr      w9, [x8, #0x18]
L0020  cmp      w9, #3
L0021  b.ls     L0056
L0022  adrp     x21, ext_00001
L0023  ldr      x21, [x21, #0x698]
L0024  ldr      x20, [x8, #0x38]
L0025  ldr      x0, [x21]
L0026  ldr      w9, [x0, #0xe0]
L0027  cbnz     w9, L0030
L0028  bl       ext_00016
L0029  ldr      x0, [x21]
L0030  ldr      x8, [x0, #0xb8]
L0031  mov      x0, x20
L0032  mov      x2, xzr
L0033  ldr      x1, [x8, #0x30]
L0034  bl       FP::op_GreaterThan
L0035  tbz      w0, #0, L0051
L0036  adrp     x8, ext_00018
L0037  ldr      x8, [x8, #0xd90]
L0038  ldr      x19, [x19, #0x20]
L0039  add      x1, sp, #0xc
L0040  strb     wzr, [sp, #0xc]
L0041  ldr      x0, [x8]
L0042  bl       ext_00040
L0043  cbz      x19, L0055
L0044  mov      x2, x0
L0045  mov      w1, #0x41a
L0046  mov      w3, #1
L0047  mov      x0, x19
L0048  mov      w4, wzr
L0049  mov      x5, xzr
L0050  bl       Entity::SendVisualEvent
L0051  ldp      x19, x30, [sp, #0x20]
L0052  ldp      x21, x20, [sp, #0x10]
L0053  add      sp, sp, #0x30
L0054  ret
L0055  bl       ext_00011
L0056  bl       ext_00012

; 98394  AIVerticalMoveType::OnUpdate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x7be]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x300]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xe20]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x7be]
L0017  ldr      x0, [x19, #0x20]
L0018  cbz      x0, L0084
L0019  adrp     x8, ext_00137
L0020  ldr      x8, [x8, #0x300]
L0021  ldr      x1, [x8]
L0022  bl       ext_00051
L0023  cbz      x0, L0084
L0024  mov      x1, xzr
L0025  bl       ActorMoveCmpt::IsMoveFinished
L0026  mov      w20, w0
L0027  tbz      w0, #0, L0064
L0028  ldr      x8, [x19, #0x18]
L0029  cbz      x8, L0084
L0030  ldr      x8, [x8, #0x20]
L0031  cbz      x8, L0084
L0032  ldr      w9, [x8, #0x18]
L0033  cmp      w9, #2
L0034  b.ls     L0085
L0035  adrp     x9, ext_00001
L0036  ldr      x9, [x9, #0x698]
L0037  ldr      x21, [x8, #0x30]
L0038  ldr      x0, [x9]
L0039  ldr      w9, [x0, #0xe0]
L0040  cbnz     w9, L0042
L0041  bl       ext_00016
L0042  mov      x0, x21
L0043  mov      x1, xzr
L0044  bl       FP::op_Explicit
L0045  cmp      w0, #1
L0046  b.ne     L0064
L0047  ldr      x0, [x19, #0x20]
L0048  cbz      x0, L0065
L0049  adrp     x8, ext_00001
L0050  ldr      x8, [x8, #0xe20]
L0051  ldr      x9, [x0]
L0052  ldr      x8, [x8]
L0053  ldrb     w11, [x9, #0x130]
L0054  ldrb     w10, [x8, #0x130]
L0055  cmp      w11, w10
L0056  b.lo     L0064
L0057  ldr      x9, [x9, #0xc8]
L0058  add      x9, x9, x10, lsl #3
L0059  ldur     x9, [x9, #-8]
L0060  cmp      x9, x8
L0061  b.ne     L0064
L0062  mov      x1, xzr
L0063  bl       MonsterEntity::ChangeToNextAnimState
L0064  ldr      x0, [x19, #0x20]
L0065  cbz      x0, L0084
L0066  ldr      w8, [x0, #0x84]
L0067  cmp      w8, #4
L0068  cset     w8, ne
L0069  bic      w8, w8, w20
L0070  tbnz     w8, #0, L0081
L0071  ldr      x8, [x19]
L0072  str      wzr, [x19, #0x3c]
L0073  mov      x0, x19
L0074  ldp      x9, x1, [x8, #0x1d8]
L0075  blr      x9
L0076  ldr      x0, [x19, #0x20]
L0077  ldp      x19, x30, [sp, #0x10]
L0078  mov      x1, xzr
L0079  ldp      x21, x20, [sp], #0x20
L0080  b        ActorEntityEventHelper::SendActorAITaskExit
L0081  ldp      x19, x30, [sp, #0x10]
L0082  ldp      x21, x20, [sp], #0x20
L0083  ret
L0084  bl       ext_00011
L0085  bl       ext_00012

; 98395  AIVerticalMoveType::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00137
L0004  ldrb     w8, [x20, #0x7bf]
L0005  ldr      x21, [x21, #0x308]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x308]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x7bf]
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
