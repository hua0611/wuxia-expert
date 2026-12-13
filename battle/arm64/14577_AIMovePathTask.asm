; 98350  AIMovePathTask::OnInit()
L0000  sub      sp, sp, #0xa0
L0001  str      x26, [sp, #0x50]
L0002  stp      x25, x24, [sp, #0x60]
L0003  stp      x23, x22, [sp, #0x70]
L0004  stp      x21, x20, [sp, #0x80]
L0005  stp      x19, x30, [sp, #0x90]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0x79e]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x688]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0x79e]
L0018  stp      xzr, xzr, [sp, #0x40]
L0019  str      xzr, [sp, #0x38]
L0020  ldr      x0, [x19, #0x40]
L0021  cbz      x0, L0108
L0022  mov      x1, xzr
L0023  bl       MoveCmptParam::ResetParam
L0024  ldr      x8, [x19, #0x40]
L0025  cbz      x8, L0108
L0026  str      wzr, [x8, #0x18]
L0027  ldr      x8, [x19, #0x18]
L0028  cbz      x8, L0108
L0029  ldr      x20, [x8, #0x20]
L0030  cbz      x20, L0108
L0031  adrp     x24, ext_00001
L0032  ldr      x24, [x24, #0x698]
L0033  ldr      x0, [x24]
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  ldr      w8, [x20, #0x18]
L0038  cbz      w8, L0109
L0039  add      x0, x20, #0x20
L0040  mov      x1, xzr
L0041  bl       FP::AsInt
L0042  cmp      w0, #1
L0043  b.lt     L0101
L0044  adrp     x25, ext_00001
L0045  ldr      x25, [x25, #0x688]
L0046  mov      w20, w0
L0047  mov      w23, #1
L0048  ldr      x8, [x19, #0x18]
L0049  cbz      x8, L0108
L0050  ldr      x8, [x8, #0x20]
L0051  cbz      x8, L0108
L0052  ldr      w9, [x8, #0x18]
L0053  cmp      w23, w9
L0054  b.hs     L0109
L0055  ldr      x0, [x24]
L0056  add      x8, x8, w23, sxtw #3
L0057  ldr      x21, [x8, #0x20]
L0058  ldr      w9, [x0, #0xe0]
L0059  cbnz     w9, L0061
L0060  bl       ext_00016
L0061  mov      w0, wzr
L0062  mov      x1, xzr
L0063  bl       FP::op_Implicit
L0064  ldr      x8, [x19, #0x18]
L0065  cbz      x8, L0108
L0066  ldr      x8, [x8, #0x20]
L0067  cbz      x8, L0108
L0068  ldr      w9, [x8, #0x18]
L0069  add      w26, w23, #1
L0070  cmp      w26, w9
L0071  b.hs     L0109
L0072  mov      x22, x0
L0073  ldr      x0, [x25]
L0074  add      x8, x8, w26, sxtw #3
L0075  ldr      x23, [x8, #0x20]
L0076  ldr      w9, [x0, #0xe0]
L0077  cbnz     w9, L0079
L0078  bl       ext_00016
L0079  add      x0, sp, #0x38
L0080  mov      x1, x21
L0081  mov      x2, x22
L0082  mov      x3, x23
L0083  mov      x4, xzr
L0084  bl       TSVector::.ctor
L0085  ldr      x0, [x19, #0x40]
L0086  ldur     q0, [sp, #0x38]
L0087  ldr      x8, [sp, #0x48]
L0088  str      q0, [sp, #0x20]
L0089  str      x8, [sp, #0x30]
L0090  cbz      x0, L0108
L0091  ldr      q0, [sp, #0x20]
L0092  ldr      x8, [sp, #0x30]
L0093  mov      x1, sp
L0094  mov      x2, xzr
L0095  str      q0, [sp]
L0096  str      x8, [sp, #0x10]
L0097  bl       MoveCmptParam::AddPath
L0098  subs     w20, w20, #1
L0099  add      w23, w26, #1
L0100  b.ne     L0048
L0101  ldp      x19, x30, [sp, #0x90]
L0102  ldp      x21, x20, [sp, #0x80]
L0103  ldp      x23, x22, [sp, #0x70]
L0104  ldp      x25, x24, [sp, #0x60]
L0105  ldr      x26, [sp, #0x50]
L0106  add      sp, sp, #0xa0
L0107  ret
L0108  bl       ext_00011
L0109  bl       ext_00012

; 98351  AIMovePathTask::OnEnter()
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

; 98352  AIMovePathTask::OnUpdate()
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

; 98353  AIMovePathTask::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00137
L0004  ldrb     w8, [x20, #0x79f]
L0005  ldr      x21, [x21, #0x308]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x308]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x79f]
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
