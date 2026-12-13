; 98299  AIDirMoveType::OnInit()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x40]
L0003  cbz      x0, L0009
L0004  mov      x1, xzr
L0005  bl       MoveCmptParam::ResetParam
L0006  str      xzr, [x19, #0x48]
L0007  ldp      x19, x30, [sp], #0x10
L0008  ret
L0009  bl       ext_00011

; 98300  AIDirMoveType::OnEnter()
L0000  sub      sp, sp, #0x180
L0001  stp      x28, x24, [sp, #0x140]
L0002  stp      x23, x22, [sp, #0x150]
L0003  stp      x21, x20, [sp, #0x160]
L0004  stp      x19, x30, [sp, #0x170]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0x781]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x300]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00018
L0013  ldr      x0, [x0, #0xd90]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x688]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0x781]
L0023  stp      xzr, xzr, [sp, #0x130]
L0024  stp      xzr, xzr, [sp, #0x120]
L0025  stp      xzr, xzr, [sp, #0x110]
L0026  ldr      x8, [x19, #0x18]
L0027  cbz      x8, L0206
L0028  ldr      x8, [x8, #0x20]
L0029  cbz      x8, L0206
L0030  ldr      w9, [x8, #0x18]
L0031  cbz      w9, L0207
L0032  adrp     x23, ext_00001
L0033  ldr      x23, [x23, #0x698]
L0034  ldr      x20, [x8, #0x20]
L0035  ldr      x0, [x23]
L0036  ldr      w9, [x0, #0xe0]
L0037  cbnz     w9, L0039
L0038  bl       ext_00016
L0039  mov      w0, wzr
L0040  mov      x1, xzr
L0041  bl       FP::op_Implicit
L0042  ldr      x8, [x19, #0x18]
L0043  cbz      x8, L0206
L0044  ldr      x8, [x8, #0x20]
L0045  cbz      x8, L0206
L0046  ldr      w9, [x8, #0x18]
L0047  cmp      w9, #1
L0048  b.ls     L0207
L0049  adrp     x24, ext_00001
L0050  ldr      x24, [x24, #0x688]
L0051  mov      x21, x0
L0052  ldr      x22, [x8, #0x28]
L0053  ldr      x0, [x24]
L0054  ldr      w9, [x0, #0xe0]
L0055  cbnz     w9, L0057
L0056  bl       ext_00016
L0057  add      x0, sp, #0x128
L0058  mov      x1, x20
L0059  mov      x2, x21
L0060  mov      x3, x22
L0061  mov      x4, xzr
L0062  bl       TSVector::.ctor
L0063  add      x9, sp, #0x29
L0064  ldr      x8, [sp, #0x138]
L0065  ldur     q0, [x9, #0xff]
L0066  ldr      x9, [x24]
L0067  add      x0, sp, #0xf0
L0068  str      x8, [sp, #0x100]
L0069  str      q0, [sp, #0xf0]
L0070  ldr      x8, [x9, #0xb8]
L0071  add      x1, sp, #0xd0
L0072  mov      x2, xzr
L0073  ldr      x9, [x8, #0x48]
L0074  ldur     q0, [x8, #0x38]
L0075  str      x9, [sp, #0xe0]
L0076  str      q0, [sp, #0xd0]
L0077  bl       TSVector::op_Equality
L0078  tbz      w0, #0, L0088
L0079  ldr      x8, [x19]
L0080  str      wzr, [x19, #0x3c]
L0081  mov      x0, x19
L0082  ldp      x9, x1, [x8, #0x1d8]
L0083  blr      x9
L0084  ldr      x0, [x19, #0x20]
L0085  mov      x1, xzr
L0086  bl       ActorEntityEventHelper::SendActorAITaskExit
L0087  b        L0200
L0088  ldr      x0, [x19, #0x20]
L0089  cbz      x0, L0206
L0090  add      x8, sp, #0x90
L0091  mov      x1, xzr
L0092  bl       ActorEntity::get_Position
L0093  ldr      q0, [sp, #0x90]
L0094  ldr      x8, [sp, #0xa0]
L0095  ldr      x0, [x24]
L0096  str      q0, [sp, #0xb0]
L0097  str      x8, [sp, #0xc0]
L0098  ldr      w8, [x0, #0xe0]
L0099  cbnz     w8, L0101
L0100  bl       ext_00016
L0101  add      x8, sp, #0x78
L0102  add      x0, sp, #0x128
L0103  mov      x1, xzr
L0104  bl       TSVector::get_normalized
L0105  ldur     q0, [sp, #0x78]
L0106  ldr      x8, [sp, #0x88]
L0107  str      q0, [sp, #0x90]
L0108  str      x8, [sp, #0xa0]
L0109  ldr      x8, [x19, #0x18]
L0110  cbz      x8, L0206
L0111  ldr      x8, [x8, #0x20]
L0112  cbz      x8, L0206
L0113  ldr      w9, [x8, #0x18]
L0114  cmp      w9, #2
L0115  b.ls     L0207
L0116  ldr      q0, [sp, #0x90]
L0117  ldr      x9, [sp, #0xa0]
L0118  ldr      x1, [x8, #0x30]
L0119  add      x8, sp, #0x78
L0120  add      x0, sp, #0x60
L0121  mov      x2, xzr
L0122  str      q0, [sp, #0x60]
L0123  str      x9, [sp, #0x70]
L0124  bl       TSVector::op_Multiply
L0125  ldr      x8, [sp, #0x88]
L0126  ldur     q0, [sp, #0x78]
L0127  ldr      q1, [sp, #0xb0]
L0128  ldr      x9, [sp, #0xc0]
L0129  str      x8, [sp, #0x30]
L0130  add      x8, sp, #0x78
L0131  add      x0, sp, #0x40
L0132  add      x1, sp, #0x20
L0133  mov      x2, xzr
L0134  str      q0, [sp, #0x20]
L0135  str      q1, [sp, #0x40]
L0136  str      x9, [sp, #0x50]
L0137  bl       TSVector::op_Addition
L0138  ldur     q0, [sp, #0x78]
L0139  ldr      x8, [sp, #0x88]
L0140  str      q0, [sp, #0x110]
L0141  str      x8, [sp, #0x120]
L0142  ldr      x0, [x19, #0x40]
L0143  cbz      x0, L0206
L0144  mov      w8, #1
L0145  str      wzr, [x0, #0x18]
L0146  strb     w8, [x0, #0x50]
L0147  ldr      q0, [sp, #0x110]
L0148  ldr      x8, [sp, #0x120]
L0149  mov      x1, sp
L0150  mov      x2, xzr
L0151  str      q0, [sp]
L0152  str      x8, [sp, #0x10]
L0153  bl       MoveCmptParam::AddPath
L0154  ldr      x0, [x19, #0x20]
L0155  ldr      x1, [x19, #0x40]
L0156  mov      x2, xzr
L0157  bl       ActorEntityEventHelper::SendCtrlMoveToPos
L0158  ldr      x0, [x19, #0x20]
L0159  cbz      x0, L0206
L0160  adrp     x8, ext_00137
L0161  ldr      x8, [x8, #0x300]
L0162  ldr      x1, [x8]
L0163  bl       ext_00051
L0164  ldr      x8, [x19, #0x18]
L0165  str      x0, [x19, #0x48]
L0166  cbz      x8, L0206
L0167  ldr      x8, [x8, #0x20]
L0168  cbz      x8, L0206
L0169  ldr      w9, [x8, #0x18]
L0170  cmp      w9, #4
L0171  b.ls     L0207
L0172  ldr      x0, [x23]
L0173  ldr      x20, [x8, #0x40]
L0174  ldr      w9, [x0, #0xe0]
L0175  cbnz     w9, L0178
L0176  bl       ext_00016
L0177  ldr      x0, [x23]
L0178  ldr      x8, [x0, #0xb8]
L0179  mov      x0, x20
L0180  mov      x2, xzr
L0181  ldr      x1, [x8, #0x30]
L0182  bl       FP::op_GreaterThan
L0183  tbz      w0, #0, L0200
L0184  adrp     x8, ext_00018
L0185  ldr      x8, [x8, #0xd90]
L0186  ldr      x19, [x19, #0x20]
L0187  add      x1, sp, #0xb0
L0188  ldr      x0, [x8]
L0189  mov      w8, #1
L0190  strb     w8, [sp, #0xb0]
L0191  bl       ext_00040
L0192  cbz      x19, L0206
L0193  mov      x2, x0
L0194  mov      w1, #0x41a
L0195  mov      w3, #1
L0196  mov      x0, x19
L0197  mov      w4, wzr
L0198  mov      x5, xzr
L0199  bl       Entity::SendVisualEvent
L0200  ldp      x19, x30, [sp, #0x170]
L0201  ldp      x21, x20, [sp, #0x160]
L0202  ldp      x23, x22, [sp, #0x150]
L0203  ldp      x28, x24, [sp, #0x140]
L0204  add      sp, sp, #0x180
L0205  ret
L0206  bl       ext_00011
L0207  bl       ext_00012

; 98301  AIDirMoveType::OnExit()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x782]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00018
L0008  ldr      x0, [x0, #0xd90]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0x782]
L0015  ldr      x8, [x19, #0x18]
L0016  cbz      x8, L0055
L0017  ldr      x8, [x8, #0x20]
L0018  cbz      x8, L0055
L0019  ldr      w9, [x8, #0x18]
L0020  cmp      w9, #4
L0021  b.ls     L0056
L0022  adrp     x21, ext_00001
L0023  ldr      x21, [x21, #0x698]
L0024  ldr      x20, [x8, #0x40]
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

; 98302  AIDirMoveType::OnUpdate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x783]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xe20]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x783]
L0014  ldr      x0, [x19, #0x48]
L0015  cbz      x0, L0070
L0016  mov      x1, xzr
L0017  bl       ActorMoveCmpt::IsMoveFinished
L0018  mov      w20, w0
L0019  tbz      w0, #0, L0056
L0020  ldr      x8, [x19, #0x18]
L0021  cbz      x8, L0084
L0022  ldr      x8, [x8, #0x20]
L0023  cbz      x8, L0084
L0024  ldr      w9, [x8, #0x18]
L0025  cmp      w9, #3
L0026  b.ls     L0085
L0027  adrp     x9, ext_00001
L0028  ldr      x9, [x9, #0x698]
L0029  ldr      x21, [x8, #0x38]
L0030  ldr      x0, [x9]
L0031  ldr      w9, [x0, #0xe0]
L0032  cbnz     w9, L0034
L0033  bl       ext_00016
L0034  mov      x0, x21
L0035  mov      x1, xzr
L0036  bl       FP::op_Explicit
L0037  cmp      w0, #1
L0038  b.ne     L0056
L0039  ldr      x0, [x19, #0x20]
L0040  cbz      x0, L0056
L0041  adrp     x8, ext_00001
L0042  ldr      x8, [x8, #0xe20]
L0043  ldr      x9, [x0]
L0044  ldr      x8, [x8]
L0045  ldrb     w11, [x9, #0x130]
L0046  ldrb     w10, [x8, #0x130]
L0047  cmp      w11, w10
L0048  b.lo     L0056
L0049  ldr      x9, [x9, #0xc8]
L0050  add      x9, x9, x10, lsl #3
L0051  ldur     x9, [x9, #-8]
L0052  cmp      x9, x8
L0053  b.ne     L0056
L0054  mov      x1, xzr
L0055  bl       MonsterEntity::ChangeToNextAnimState
L0056  mov      x21, x19
L0057  ldr      x8, [x21, #0x20]!
L0058  cbz      x8, L0084
L0059  ldr      w8, [x8, #0x84]
L0060  cmp      w8, #4
L0061  cset     w8, ne
L0062  bic      w8, w8, w20
L0063  tbnz     w8, #0, L0081
L0064  ldr      x8, [x19]
L0065  str      wzr, [x19, #0x3c]
L0066  mov      x0, x19
L0067  ldp      x9, x1, [x8, #0x1d8]
L0068  blr      x9
L0069  b        L0076
L0070  ldr      x8, [x19]
L0071  str      wzr, [x19, #0x3c]
L0072  mov      x0, x19
L0073  ldp      x9, x1, [x8, #0x1d8]
L0074  blr      x9
L0075  add      x21, x19, #0x20
L0076  ldr      x0, [x21]
L0077  ldp      x19, x30, [sp, #0x10]
L0078  mov      x1, xzr
L0079  ldp      x21, x20, [sp], #0x20
L0080  b        ActorEntityEventHelper::SendActorAITaskExit
L0081  ldp      x19, x30, [sp, #0x10]
L0082  ldp      x21, x20, [sp], #0x20
L0083  ret
L0084  bl       ext_00011
L0085  bl       ext_00012

; 98303  AIDirMoveType::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00137
L0004  ldrb     w8, [x20, #0x784]
L0005  b        ext_00176
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x308]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x784]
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
