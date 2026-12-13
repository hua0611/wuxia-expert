; 102238  BattleCmdGetDummyPointRun::OnRun(player)
L0000  sub      sp, sp, #0xe0
L0001  stp      x23, x22, [sp, #0xb0]
L0002  stp      x21, x20, [sp, #0xc0]
L0003  stp      x19, x30, [sp, #0xd0]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xb26]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xb26]
L0016  stp      xzr, xzr, [sp, #0xa0]
L0017  stp      xzr, xzr, [sp, #0x90]
L0018  stp      xzr, xzr, [sp, #0x80]
L0019  ldr      x8, [x19, #0x20]
L0020  cbz      x8, L0138
L0021  adrp     x23, ext_00001
L0022  ldr      x23, [x23, #0x698]
L0023  ldr      x20, [x8, #0x18]
L0024  ldr      x0, [x23]
L0025  ldr      w9, [x0, #0xe0]
L0026  cbnz     w9, L0028
L0027  bl       ext_00016
L0028  mov      x0, x20
L0029  mov      x1, xzr
L0030  bl       FP::FromRaw
L0031  ldr      x8, [x19, #0x20]
L0032  cbz      x8, L0138
L0033  ldr      x9, [x23]
L0034  mov      x20, x0
L0035  ldr      x0, [x8, #0x20]
L0036  adrp     x22, ext_00001
L0037  ldr      x9, [x9, #0xb8]
L0038  mov      x1, xzr
L0039  ldr      x21, [x9, #0x30]
L0040  ldr      x22, [x22, #0x688]
L0041  bl       FP::FromRaw
L0042  ldr      x8, [x22]
L0043  mov      x22, x0
L0044  ldr      w9, [x8, #0xe0]
L0045  cbnz     w9, L0048
L0046  mov      x0, x8
L0047  bl       ext_00016
L0048  add      x0, sp, #0x98
L0049  mov      x1, x20
L0050  mov      x2, x21
L0051  mov      x3, x22
L0052  mov      x4, xzr
L0053  bl       TSVector::.ctor
L0054  ldr      x8, [x19, #0x20]
L0055  cbz      x8, L0138
L0056  ldr      x0, [x8, #0x28]
L0057  mov      x1, xzr
L0058  bl       FP::FromRaw
L0059  ldr      x8, [x19, #0x20]
L0060  cbz      x8, L0138
L0061  ldr      x9, [x23]
L0062  mov      x20, x0
L0063  ldr      x0, [x8, #0x30]
L0064  mov      x1, xzr
L0065  ldr      x9, [x9, #0xb8]
L0066  ldr      x21, [x9, #0x30]
L0067  bl       FP::FromRaw
L0068  mov      x3, x0
L0069  add      x0, sp, #0x80
L0070  mov      x1, x20
L0071  mov      x2, x21
L0072  mov      x4, xzr
L0073  bl       TSVector::.ctor
L0074  ldr      x0, [sp, #0x90]
L0075  mov      x1, xzr
L0076  bl       FP::Abs
L0077  mov      x20, x0
L0078  mov      w0, wzr
L0079  mov      x1, xzr
L0080  bl       FP::op_Implicit
L0081  mov      x1, x0
L0082  mov      x0, x20
L0083  mov      x2, xzr
L0084  bl       FP::op_GreaterThanOrEqual
L0085  tbz      w0, #0, L0105
L0086  ldr      x0, [x23]
L0087  ldr      w8, [x0, #0xe0]
L0088  cbnz     w8, L0091
L0089  bl       ext_00016
L0090  ldr      x0, [x23]
L0091  ldr      x8, [x0, #0xb8]
L0092  mov      x0, x20
L0093  mov      x2, xzr
L0094  ldr      x1, [x8, #0x58]
L0095  bl       FP::op_LessThanOrEqual
L0096  tbz      w0, #0, L0105
L0097  ldr      x0, [x23]
L0098  ldr      w8, [x0, #0xe0]
L0099  cbnz     w8, L0102
L0100  bl       ext_00016
L0101  ldr      x0, [x23]
L0102  ldr      x8, [x0, #0xb8]
L0103  ldr      x8, [x8, #0x58]
L0104  str      x8, [sp, #0x90]
L0105  ldr      x8, [x19, #0x10]
L0106  cbz      x8, L0138
L0107  ldr      x9, [x19, #0x20]
L0108  cbz      x9, L0138
L0109  ldr      x0, [x8, #0x78]
L0110  ldr      w1, [x9, #0x10]
L0111  ldrb     w2, [x9, #0x14]
L0112  ldur     q0, [sp, #0x98]
L0113  ldr      x8, [sp, #0xa8]
L0114  ldr      q1, [sp, #0x80]
L0115  ldr      x9, [sp, #0x90]
L0116  str      q0, [sp, #0x60]
L0117  str      x8, [sp, #0x70]
L0118  str      q1, [sp, #0x40]
L0119  str      x9, [sp, #0x50]
L0120  cbz      x0, L0138
L0121  ldr      q0, [sp, #0x60]
L0122  ldr      x8, [sp, #0x70]
L0123  ldr      q1, [sp, #0x40]
L0124  ldr      x9, [sp, #0x50]
L0125  add      x3, sp, #0x20
L0126  mov      x4, sp
L0127  mov      x5, xzr
L0128  str      q0, [sp, #0x20]
L0129  str      x8, [sp, #0x30]
L0130  str      q1, [sp]
L0131  str      x9, [sp, #0x10]
L0132  bl       BattleLevelLogic::GetActorById
L0133  ldp      x19, x30, [sp, #0xd0]
L0134  ldp      x21, x20, [sp, #0xc0]
L0135  ldp      x23, x22, [sp, #0xb0]
L0136  add      sp, sp, #0xe0
L0137  ret
L0138  bl       ext_00011

; 102239  BattleCmdGetDummyPointRun::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00202
L0004  ldrb     w8, [x20, #0xb27]
L0005  ldr      x21, [x21, #0xf40]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xf40]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb27]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
