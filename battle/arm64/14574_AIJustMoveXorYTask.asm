; 98338  AIJustMoveXorYTask::OnInit()
L0000  sub      sp, sp, #0xd0
L0001  str      x24, [sp, #0x90]
L0002  stp      x23, x22, [sp, #0xa0]
L0003  stp      x21, x20, [sp, #0xb0]
L0004  stp      x19, x30, [sp, #0xc0]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0x799]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x688]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x799]
L0017  stp      xzr, xzr, [sp, #0x80]
L0018  stp      xzr, xzr, [sp, #0x70]
L0019  stp      xzr, xzr, [sp, #0x60]
L0020  ldr      x0, [x19, #0x40]
L0021  cbz      x0, L0172
L0022  mov      x1, xzr
L0023  bl       MoveCmptParam::ResetParam
L0024  ldr      x8, [x19, #0x40]
L0025  cbz      x8, L0172
L0026  str      wzr, [x8, #0x18]
L0027  ldr      x8, [x19, #0x18]
L0028  cbz      x8, L0172
L0029  ldr      x20, [x8, #0x20]
L0030  cbz      x20, L0172
L0031  adrp     x23, ext_00001
L0032  ldr      x23, [x23, #0x698]
L0033  ldr      x0, [x23]
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  ldr      w8, [x20, #0x18]
L0038  cbz      w8, L0173
L0039  adrp     x24, ext_00001
L0040  ldr      x24, [x24, #0x688]
L0041  add      x0, x20, #0x20
L0042  mov      x1, xzr
L0043  bl       FP::AsInt
L0044  cmp      w0, #1
L0045  b.eq     L0095
L0046  cbnz     w0, L0147
L0047  ldr      x8, [x19, #0x18]
L0048  cbz      x8, L0172
L0049  ldr      x20, [x8, #0x20]
L0050  cbz      x20, L0172
L0051  ldr      x0, [x23]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  ldr      w8, [x20, #0x18]
L0056  cmp      w8, #1
L0057  b.ls     L0173
L0058  add      x0, x20, #0x28
L0059  mov      x1, xzr
L0060  bl       FP::AsInt
L0061  mov      x1, xzr
L0062  bl       FP::op_Implicit
L0063  mov      x20, x0
L0064  mov      w0, wzr
L0065  mov      x1, xzr
L0066  bl       FP::op_Implicit
L0067  ldr      x8, [x19, #0x20]
L0068  cbz      x8, L0172
L0069  ldr      x8, [x8, #0x50]
L0070  cbz      x8, L0172
L0071  mov      x21, x0
L0072  ldr      x0, [x24]
L0073  ldr      x22, [x8, #0x38]
L0074  ldr      w9, [x0, #0xe0]
L0075  cbnz     w9, L0077
L0076  bl       ext_00016
L0077  add      x0, sp, #0x78
L0078  mov      x1, x20
L0079  mov      x2, x21
L0080  mov      x3, x22
L0081  mov      x4, xzr
L0082  bl       TSVector::.ctor
L0083  ldr      x0, [x19, #0x40]
L0084  ldur     q0, [sp, #0x78]
L0085  ldr      x8, [sp, #0x88]
L0086  str      q0, [sp, #0x40]
L0087  str      x8, [sp, #0x50]
L0088  cbz      x0, L0172
L0089  ldr      q0, [sp, #0x40]
L0090  ldr      x8, [sp, #0x50]
L0091  add      x1, sp, #0x20
L0092  str      q0, [sp, #0x20]
L0093  str      x8, [sp, #0x30]
L0094  b        L0145
L0095  ldr      x8, [x19, #0x18]
L0096  cbz      x8, L0172
L0097  ldr      x20, [x8, #0x20]
L0098  cbz      x20, L0172
L0099  ldr      x0, [x23]
L0100  ldr      w8, [x0, #0xe0]
L0101  cbnz     w8, L0103
L0102  bl       ext_00016
L0103  ldr      w8, [x20, #0x18]
L0104  cmp      w8, #1
L0105  b.ls     L0173
L0106  add      x0, x20, #0x28
L0107  mov      x1, xzr
L0108  bl       FP::AsInt
L0109  ldr      x8, [x19, #0x20]
L0110  cbz      x8, L0172
L0111  ldr      x8, [x8, #0x50]
L0112  cbz      x8, L0172
L0113  ldr      x20, [x8, #0x28]
L0114  mov      w22, w0
L0115  mov      w0, wzr
L0116  mov      x1, xzr
L0117  bl       FP::op_Implicit
L0118  mov      x21, x0
L0119  mov      w0, w22
L0120  mov      x1, xzr
L0121  bl       FP::op_Implicit
L0122  ldr      x8, [x24]
L0123  mov      x22, x0
L0124  ldr      w9, [x8, #0xe0]
L0125  cbnz     w9, L0128
L0126  mov      x0, x8
L0127  bl       ext_00016
L0128  add      x0, sp, #0x60
L0129  mov      x1, x20
L0130  mov      x2, x21
L0131  mov      x3, x22
L0132  mov      x4, xzr
L0133  bl       TSVector::.ctor
L0134  ldr      x0, [x19, #0x40]
L0135  ldr      q0, [sp, #0x60]
L0136  ldr      x8, [sp, #0x70]
L0137  str      q0, [sp, #0x40]
L0138  str      x8, [sp, #0x50]
L0139  cbz      x0, L0172
L0140  ldr      q0, [sp, #0x40]
L0141  ldr      x8, [sp, #0x50]
L0142  mov      x1, sp
L0143  str      q0, [sp]
L0144  str      x8, [sp, #0x10]
L0145  mov      x2, xzr
L0146  bl       MoveCmptParam::AddPath
L0147  ldr      x8, [x19, #0x18]
L0148  cbz      x8, L0172
L0149  ldr      x20, [x8, #0x20]
L0150  cbz      x20, L0172
L0151  ldr      x0, [x23]
L0152  ldr      x19, [x19, #0x40]
L0153  ldr      w8, [x0, #0xe0]
L0154  cbnz     w8, L0156
L0155  bl       ext_00016
L0156  ldr      w8, [x20, #0x18]
L0157  cmp      w8, #2
L0158  b.ls     L0173
L0159  add      x0, x20, #0x30
L0160  mov      x1, xzr
L0161  bl       FP::AsInt
L0162  cbz      x19, L0172
L0163  cmp      w0, #0
L0164  cset     w8, gt
L0165  strb     w8, [x19, #0x50]
L0166  ldp      x19, x30, [sp, #0xc0]
L0167  ldp      x21, x20, [sp, #0xb0]
L0168  ldp      x23, x22, [sp, #0xa0]
L0169  ldr      x24, [sp, #0x90]
L0170  add      sp, sp, #0xd0
L0171  ret
L0172  bl       ext_00011
L0173  bl       ext_00012

; 98339  AIJustMoveXorYTask::OnEnter()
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

; 98340  AIJustMoveXorYTask::OnUpdate()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0017
L0003  ldr      w8, [x8, #0x84]
L0004  cmp      w8, #2
L0005  b.ne     L0008
L0006  ldp      x19, x30, [sp], #0x10
L0007  ret
L0008  ldr      x8, [x0]
L0009  str      wzr, [x0, #0x3c]
L0010  mov      x19, x0
L0011  ldp      x9, x1, [x8, #0x1d8]
L0012  blr      x9
L0013  ldr      x0, [x19, #0x20]
L0014  mov      x1, xzr
L0015  ldp      x19, x30, [sp], #0x10
L0016  b        ActorEntityEventHelper::SendActorAITaskExit
L0017  bl       ext_00011

; 98341  AIJustMoveXorYTask::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00137
L0004  ldrb     w8, [x20, #0x79a]
L0005  ldr      x21, [x21, #0x308]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x308]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x79a]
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
